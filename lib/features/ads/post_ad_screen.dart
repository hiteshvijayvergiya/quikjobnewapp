import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/attributes.dart';
import '../local_jobs/local_job_form_parts.dart';
import '../local_jobs/my_local_jobs_repository.dart';
import '../media/media_repository.dart';
import 'ad_card.dart';
import 'my_ads_repository.dart';
import 'post_ad_rules.dart';

/// Stepper name and the step's heading, as STEP_TEXT on the web.
const _stepText = {
  AdStep.category: ('Category', 'What are you posting?'),
  AdStep.details: ('Details', 'Describe what you are selling'),
  AdStep.photos: ('Photos', 'Add photos'),
  AdStep.price: ('Price & place', 'Set a price and place'),
  AdStep.review: ('Review', 'Check your ad'),
};

/// Post an ad (web `/post`, the bottom bar's Post tab), or edit one (web `/my-ads/<id>/edit`): category, details
/// (the category's own fields), photos, price and place, then a check. Each step runs the shared rules before moving
/// on; the API checks again and its fieldErrors land on the same fields.
class PostAdScreen extends ConsumerWidget {
  const PostAdScreen({super.key, this.editId, this.initialVertical});

  /// Set to edit the seller's ad with this id.
  final int? editId;

  /// From `/post?vertical=cars`: opens with that vertical picked.
  final String? initialVertical;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trees = ref.watch(adCategoryTreesProvider);
    final id = editId;
    final AsyncValue<(Map<String, List<AdCategory>>, SellerAd?)> value = switch ((trees, id == null ? null : ref.watch(sellerAdProvider(id)))) {
      (AsyncData(value: final t), null) => AsyncData((t, null)),
      (AsyncData(value: final t), AsyncData(value: final a)) => AsyncData((t, a)),
      (AsyncError(:final error, :final stackTrace), _) || (_, AsyncError(:final error, :final stackTrace)) => AsyncError(error, stackTrace),
      _ => const AsyncLoading(),
    };
    if (value case AsyncData(value: (final t, final ad))) return _Form(trees: t, ad: ad, initialVertical: initialVertical);
    return Scaffold(
      appBar: AppBar(title: Text(id == null ? 'Post a free ad' : 'Edit your ad')),
      body: AsyncBody(
        value: value,
        onRetry: () {
          ref.invalidate(adCategoryTreesProvider);
          if (id != null) ref.invalidate(sellerAdProvider(id));
        },
        data: (_) => const SizedBox.shrink(),
      ),
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.trees, required this.ad, this.initialVertical});
  final Map<String, List<AdCategory>> trees;
  final SellerAd? ad;
  final String? initialVertical;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _v = AdFormValues();
  late final _title = TextEditingController();
  late final _description = TextEditingController();
  late final _price = TextEditingController();
  final _scroll = ScrollController();

  var _step = AdStep.category;
  String? _vertical;
  var _trail = <AdCategory>[];
  Place? _city;
  Place? _locality;
  var _errors = <String, String>{};
  String? _formError;
  var _limitHit = false;
  String? _photoProblem;
  var _photoSeq = 0;

  /// 'publish' or 'draft' while a request runs: a double tap must not post twice.
  String? _busy;
  SellerAd? _done;

  SellerAd? get _ad => widget.ad;
  bool get _editing => _ad != null;

  /// Once sent, an ad stays in its vertical (free-ad limits count per vertical), so an edit offers only that one.
  Map<String, List<AdCategory>> get _trees => _editing
      ? {
          for (final e in widget.trees.entries)
            if (e.key == _ad!.card.vertical) e.key: e.value,
        }
      : widget.trees;

  /// Only drafts and rejected ads are published from the form; other edits are saved in place.
  bool get _canPublish => _ad == null || _ad!.status == 'draft' || _ad!.status == 'rejected';

  @override
  void initState() {
    super.initState();
    final a = _ad;
    if (a != null) {
      final price = a.card.price;
      _vertical = a.card.vertical;
      _trail = trailTo(widget.trees[a.card.vertical] ?? const [], a.categoryId ?? 0);
      _v
        ..categoryId = _trail.isNotEmpty && _trail.last.leaf ? _trail.last.id : null
        ..title = a.card.title
        ..description = a.description
        ..attributes = {...a.attributes}
        ..photos = [for (final p in a.photos) AdPhotoItem(key: p.mediaId, mediaId: p.mediaId, url: p.url)]
        ..priceType = price?.type ?? 'negotiable'
        ..price = price?.amount == null ? '' : '${price!.amount}'
        ..pricePer = price?.per ?? 'total'
        ..sellerKind = a.card.sellerKind
        ..cityId = a.cityId
        ..localityId = a.localityId;
      if (a.cityId != null && a.card.city != null) _city = Place(a.cityId!, a.card.city!);
      if (a.localityId != null && a.card.locality != null) _locality = Place(a.localityId!, a.card.locality!);
      _step = AdStep.details;
    } else if (widget.trees.containsKey(widget.initialVertical)) {
      _vertical = widget.initialVertical;
    }
    _title.text = _v.title;
    _description.text = _v.description;
    _price.text = _v.price;
  }

  @override
  void dispose() {
    for (final c in [_title, _description, _price]) {
      c.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  AdLimits get _limits => AdLimits.of(ref.read(settingsProvider));

  /// The picked category's fields (the catalog serves them the same for every vertical), or null while they load.
  List<CategoryField>? get _fields => _v.categoryId == null ? null : ref.read(localJobFieldsProvider(_v.categoryId!)).value;

  void _fixed(String key) {
    if (_errors.containsKey(key) || _formError != null) {
      setState(() {
        _errors = {..._errors}..remove(key);
        _formError = null;
      });
    }
  }

  ({Json body, Map<String, String> errors}) _check({required bool publish}) => validateAd(_v, _fields ?? const [], _limits, publish: publish);

  /// Problems on the given steps only, plus "fields not loaded yet" for the details step.
  Map<String, String> _problems(Set<AdStep> steps, {required bool publish}) {
    final out = {
      for (final e in _check(publish: publish).errors.entries)
        if (steps.contains(stepOfAdField(e.key))) e.key: e.value,
    };
    if (_v.categoryId != null && _fields == null && steps.contains(AdStep.details)) {
      final failed = ref.read(localJobFieldsProvider(_v.categoryId!)).hasError;
      out[formErrorKey] = failed
          ? 'The fields for this category could not be loaded. Check your connection and try again.'
          : 'Loading the fields for this category…';
    }
    return out;
  }

  void _go(AdStep to) {
    setState(() {
      _errors = {};
      _formError = null;
      _step = to;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _show(Map<String, String> problems) {
    final steps = problems.keys.map(stepOfAdField).toList()..sort((a, b) => a.index - b.index);
    setState(() {
      if (steps.isNotEmpty && steps.first != _step && problems.keys.any((k) => k != formErrorKey)) _step = steps.first;
      _formError = problems[formErrorKey];
      _errors = {...problems}..remove(formErrorKey);
    });
  }

  void _next() {
    final p = _problems({_step}, publish: true);
    if (p.isNotEmpty) return _show(p);
    _go(AdStep.values[_step.index + 1]);
  }

  Future<void> _send({required bool publish}) async {
    if (_busy != null) return;
    final p = _problems(AdStep.values.toSet(), publish: publish);
    if (p.isNotEmpty) return _show(p);
    final body = _check(publish: publish).body;
    setState(() {
      _busy = publish ? 'publish' : 'draft';
      _errors = {};
      _formError = null;
      _limitHit = false;
    });
    final repo = ref.read(myAdsRepositoryProvider);
    try {
      SellerAd saved;
      final ad = _ad;
      if (ad != null) {
        // an edit sends the fields only; publishing a draft is its own call
        saved = await repo.update(ad.id, body);
        if (publish && (saved.status == 'draft' || saved.status == 'rejected')) saved = (await repo.run(ad.id, SellerAction.submit))!;
      } else {
        saved = await repo.create({...body, 'submit': publish});
        // as the local-job form: counted when the API has the post, drafts included
        ref.read(trackerProvider).track('post_created', {
          'subject': 'listing',
          'id': saved.id,
          'vertical': saved.card.vertical,
          'category': saved.card.categorySlug,
          'city': saved.card.citySlug,
        });
      }
      if (!mounted) return;
      setState(() => _done = saved);
    } on ApiException catch (e) {
      if (!mounted) return;
      final fields = {
        for (final k in e.fieldErrors.keys)
          if (k != formErrorKey && e.fieldError(k) != null) k: e.fieldError(k)!,
      };
      if (fields.isNotEmpty) {
        _show({...fields, formErrorKey: ?e.fieldError(formErrorKey)});
      } else {
        setState(() {
          _formError = e.formMessage;
          _limitHit = e.code == ApiErrorCode.limitReached;
        });
      }
    } on Object catch (e) {
      if (mounted) setState(() => _formError = errorText(e));
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  void _again() => setState(() {
    // "Post another ad": a fresh form in the same vertical
    _done = null;
    final kind = _v.sellerKind;
    _v
      ..categoryId = null
      ..title = ''
      ..description = ''
      ..attributes = {}
      ..photos = []
      ..priceType = 'negotiable'
      ..price = ''
      ..pricePer = 'total'
      ..sellerKind = kind
      ..cityId = null
      ..localityId = null;
    for (final c in [_title, _description, _price]) {
      c.text = '';
    }
    _trail = [];
    _city = null;
    _locality = null;
    _step = AdStep.category;
  });

  /* ---------- photos ---------- */

  /// Picks photos and uploads each at once (purpose listing_photo), checked first against the settings' types,
  /// size and the photo limit, as PhotoUploader on the web.
  Future<void> _pickPhotos() async {
    final s = ref.read(settingsProvider);
    final max = _limits.photosMax;
    final exts = extensionsFor(s.imageTypes);
    final List<PickedFile> files;
    try {
      files = await ref.read(pickFilesProvider)(exts);
    } on Exception {
      return setState(() => _photoProblem = 'Could not open your photos. Try again.');
    }
    if (!mounted || files.isEmpty) return;
    final room = max - _v.photos.length;
    String? problem = files.length > room ? 'An ad takes up to $max photos.' : null;
    for (final f in files.take(room < 0 ? 0 : room)) {
      final dot = f.name.lastIndexOf('.');
      final ext = dot < 0 ? '' : f.name.substring(dot + 1).toLowerCase();
      final mime = mimeFor(f.name);
      final size = f.size ?? 0;
      if (!exts.contains(ext) || mime == null) {
        problem = '${f.name}: use a ${s.imageTypes.join(', ')} photo.';
        continue;
      }
      if (size > s.imageMaxMb * 1024 * 1024) {
        problem = '${f.name}: a photo can be at most ${s.imageMaxMb} MB.';
        continue;
      }
      unawaited(_upload(f, mime));
    }
    setState(() => _photoProblem = problem);
    _fixed('photoIds');
  }

  Future<void> _upload(PickedFile f, String mime) async {
    final item = AdPhotoItem(key: 'new-${_photoSeq++}', state: PhotoState.uploading, progress: 0);
    setState(() => _v.photos = [..._v.photos, item]);
    void update(void Function() change) {
      if (mounted) setState(change);
    }

    try {
      final Uint8List bytes = await f.read();
      if (bytes.isEmpty) throw const ApiException(ApiErrorCode.validation, 'The file is empty.');
      update(() => item.bytes = bytes);
      final id = await ref
          .read(mediaRepositoryProvider)
          .upload(purpose: 'listing_photo', fileName: f.name, bytes: bytes, mime: mime, onProgress: (p) => update(() => item.progress = p));
      update(() {
        item
          ..mediaId = id
          ..state = PhotoState.done;
      });
    } on Object catch (e) {
      update(() {
        item
          ..state = PhotoState.error
          ..error = errorText(e);
      });
    }
  }

  void _removePhoto(AdPhotoItem p) {
    setState(() => _v.photos = [..._v.photos]..remove(p));
    _fixed('photoIds');
  }

  void _movePhoto(int from, int to) {
    if (to < 0 || to >= _v.photos.length || from == to) return;
    setState(() {
      final list = [..._v.photos];
      list.insert(to, list.removeAt(from));
      _v.photos = list;
    });
    showMessage(context, to == 0 ? 'Set as the cover photo.' : 'Moved to position ${to + 1}.');
  }

  /* ---------- build ---------- */

  @override
  Widget build(BuildContext context) {
    final done = _done;
    if (done != null) {
      return Scaffold(
        appBar: AppBar(title: Text(_editing ? 'Edit your ad' : 'Post a free ad')),
        body: _AdDone(ad: done, edited: _editing, onAgain: _again),
      );
    }
    final enums = ref.watch(enumsProvider);
    if (_v.categoryId != null) ref.watch(localJobFieldsProvider(_v.categoryId!));
    final i = _step.index;
    final last = _step == AdStep.review;
    final canLeave = context.canPop() || _editing;

    return PopScope(
      canPop: i == 0 || (_editing && _step == AdStep.details),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _go(AdStep.values[i - 1]);
      },
      child: Scaffold(
        appBar: AppBar(
          // the Post tab has no back; the edit screen goes back to My ads
          leading: canLeave
              ? IconButton(
                  tooltip: 'Back',
                  onPressed: () => context.canPop() ? context.pop() : context.go('/my-ads'),
                  icon: const QjIcon(QjIcons.arrowL, size: 22),
                )
              : null,
          automaticallyImplyLeading: false,
          title: Text(_editing ? 'Edit your ad' : 'Post a free ad'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Semantics(
                label: 'Step ${i + 1} of ${AdStep.values.length}: ${_stepText[_step]!.$1}',
                excludeSemantics: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Step ${i + 1} of ${AdStep.values.length} · ${_stepText[_step]!.$1}${_editing ? ' · ${enums.label(Enums.listingStatus, _ad!.status)}' : ' · Takes about a minute'}',
                      style: context.text.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(QjRadius.pill),
                      child: LinearProgressIndicator(value: (i + 1) / AdStep.values.length, minHeight: 6),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  Semantics(header: true, child: Text(_stepText[_step]!.$2, style: context.text.headlineSmall)),
                  const SizedBox(height: 12),
                  if (_formError != null)
                    FormAlert(
                      message: _formError!,
                      title: _limitHit ? 'You have reached your free ad limit' : 'Please check your ad',
                      action: _limitHit ? TextButton(onPressed: () => context.go('/my-ads'), child: const Text('Go to my ads')) : null,
                    ),
                  ...switch (_step) {
                    AdStep.category => _category(enums),
                    AdStep.details => _details(),
                    AdStep.photos => _photos(),
                    AdStep.price => _priceStep(enums),
                    AdStep.review => _review(enums),
                  },
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: context.qj.line)),
                ),
                child: Row(
                  children: [
                    if (i > 0)
                      TextButton.icon(
                        onPressed: _busy != null ? null : () => _go(AdStep.values[i - 1]),
                        icon: const QjIcon(QjIcons.left, size: 16),
                        label: const Text('Back'),
                      ),
                    const Spacer(),
                    if (last && _canPublish) ...[
                      OutlinedButton(
                        onPressed: _busy != null ? null : () => _send(publish: false),
                        child: _busy == 'draft' ? const Spin() : Text(_editing ? 'Save changes' : 'Save as draft'),
                      ),
                      const SizedBox(width: 8),
                    ],
                    FilledButton(
                      onPressed: _busy != null || (_step == AdStep.category && _v.categoryId == null)
                          ? null
                          : last
                          ? () => _send(publish: _canPublish)
                          : _next,
                      child: _busy == 'publish'
                          ? const Spin(light: true)
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(last ? (_canPublish ? 'Publish ad' : 'Save changes') : 'Continue'),
                                if (!last) ...[const SizedBox(width: 6), const QjIcon(QjIcons.right, size: 16, color: Colors.white)],
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _pickCategory(AdCategory c) {
    setState(() {
      _trail = [..._trail, c];
      if (c.leaf) {
        if (_v.categoryId != c.id) _v.attributes = {};
        _v.categoryId = c.id;
      }
    });
    if (c.leaf) _go(AdStep.details);
  }

  void _trailBack(int keep) => setState(() {
    _trail = _trail.take(keep).toList();
    _v.categoryId = null;
  });

  List<Widget> _category(EnumRegistry enums) {
    final vertical = _vertical;
    final tree = _trees[vertical] ?? const <AdCategory>[];
    final leaf = _trail.isEmpty ? null : _trail.last;
    return [
      if (vertical == null || _trees.length > 1) ...[
        LayoutBuilder(
          builder: (context, box) {
            final w = (box.maxWidth - 8) / 2;
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final e in _trees.entries)
                  SizedBox(
                    width: w,
                    child: _VerticalTile(
                      label: enums.label(Enums.vertical, e.key),
                      icon: verticalIcons[e.key] ?? QjIcons.grid,
                      count: e.value.length,
                      selected: vertical == e.key,
                      onTap: () => setState(() {
                        _vertical = e.key;
                        _trail = [];
                        _v
                          ..categoryId = null
                          ..attributes = {};
                        _errors = {};
                      }),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
      ],
      if (vertical != null) ...[
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ActionChip(label: Text(enums.label(Enums.vertical, vertical)), onPressed: () => _trailBack(0)),
            for (final (n, c) in _trail.indexed) ...[
              QjIcon(QjIcons.right, size: 14, color: context.qj.ink3),
              ActionChip(label: Text(c.name), onPressed: () => _trailBack(n + 1)),
            ],
          ],
        ),
        const SizedBox(height: 8),
        if (_v.categoryId == null)
          Card(
            child: Column(
              children: [
                for (final c in (leaf == null ? tree : leaf.children))
                  ListTile(title: Text(c.name), trailing: const QjIcon(QjIcons.right, size: 16), onTap: () => _pickCategory(c)),
              ],
            ),
          )
        else
          Row(
            children: [
              QjIcon(QjIcons.check, size: 16, color: context.qj.mint),
              const SizedBox(width: 6),
              Expanded(child: Text(_trail.map((c) => c.name).join(' › '), style: context.text.bodyMedium)),
              TextButton(onPressed: () => _trailBack(_trail.length - 1), child: const Text('Change')),
            ],
          ),
      ],
      FieldErrorText(_errors['categoryId']),
    ];
  }

  List<Widget> _details() {
    final l = _limits;
    final fieldsValue = _v.categoryId == null ? null : ref.watch(localJobFieldsProvider(_v.categoryId!));
    return [
      Row(
        children: [
          Expanded(child: Text(_trail.map((c) => c.name).join(' › '), style: context.text.bodyMedium)),
          TextButton(onPressed: () => _go(AdStep.category), child: const Text('Change category')),
        ],
      ),
      const SizedBox(height: 8),
      TextField(
        controller: _title,
        maxLength: l.titleMax,
        textCapitalization: TextCapitalization.sentences,
        onChanged: (t) {
          _v.title = t;
          _fixed('title');
        },
        decoration: InputDecoration(labelText: 'Ad title *', hintText: 'Brand, model and the one thing buyers look for', errorText: _errors['title']),
      ),
      const SizedBox(height: 8),
      ...switch (fieldsValue) {
        AsyncData(:final value) => [
          for (final f in value) ...[
            AttributeInput(
              key: ValueKey('attr-${_v.categoryId}-${f.key}'),
              field: f,
              value: _v.attributes[f.key],
              error: _errors['attributes.${f.key}'],
              onChanged: (x) {
                setState(() => _v.attributes[f.key] = x);
                _fixed('attributes.${f.key}');
              },
            ),
            const SizedBox(height: 16),
          ],
        ],
        AsyncError() => [
          FormAlert(
            message: 'Check your connection, then try again.',
            title: 'The fields for this category could not be loaded',
            action: TextButton(onPressed: () => ref.invalidate(localJobFieldsProvider(_v.categoryId!)), child: const Text('Try again')),
          ),
        ],
        _ => [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                const Spin(),
                const SizedBox(width: 10),
                Text('Loading the details for this category…', style: context.text.bodySmall),
              ],
            ),
          ),
        ],
      },
      TextField(
        controller: _description,
        minLines: 5,
        maxLines: 10,
        maxLength: l.descriptionMax,
        textCapitalization: TextCapitalization.sentences,
        onChanged: (t) {
          setState(() => _v.description = t);
          _fixed('description');
        },
        decoration: InputDecoration(
          labelText: 'Description *',
          alignLabelWithHint: true,
          hintText: 'Condition, age, what is included, why you are selling',
          helperText:
              "${_v.description.trim().length < l.descriptionMin ? 'At least ${l.descriptionMin} characters. ' : ''}Don't add phone numbers: buyers reach you safely through chat.",
          helperMaxLines: 3,
          errorText: _errors['description'],
        ),
      ),
    ];
  }

  List<Widget> _photos() {
    final s = ref.watch(settingsProvider);
    final l = _limits;
    final message = _errors['photoIds'] ?? _photoProblem;
    return [
      Text(
        'Add up to ${l.photosMax} photos${l.photosMin > 0 ? ', at least ${l.photosMin}' : ''}. The first photo is the cover.',
        style: context.text.bodyMedium,
      ),
      const SizedBox(height: 12),
      LayoutBuilder(
        builder: (context, box) {
          final w = (box.maxWidth - 16) / 3;
          final photos = _v.photos;
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (n, p) in photos.indexed)
                SizedBox(
                  width: w,
                  child: _PhotoTile(
                    key: ValueKey(p.key),
                    photo: p,
                    index: n,
                    count: photos.length,
                    onRemove: () => _removePhoto(p),
                    onMove: (to) => _movePhoto(n, to),
                  ),
                ),
              if (photos.length < l.photosMax)
                SizedBox(
                  width: w,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Semantics(
                      button: true,
                      label: 'Add photos, ${photos.length} of ${l.photosMax} added',
                      excludeSemantics: true,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(QjRadius.md)),
                        ),
                        onPressed: _busy != null ? null : _pickPhotos,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const QjIcon(QjIcons.camera, size: 24),
                            const SizedBox(height: 4),
                            const Text('Add photos'),
                            Text('${photos.length}/${l.photosMax} added', style: context.text.bodySmall),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      const SizedBox(height: 8),
      Text(
        '${s.imageTypes.join(', ').toUpperCase()} · up to ${s.imageMaxMb} MB each. Use the arrows to reorder; the first photo is the cover.',
        style: context.text.bodySmall,
      ),
      FieldErrorText(message),
    ];
  }

  String get _currency => _ad?.card.price?.currency ?? ref.watch(localJobCurrencyProvider).value ?? 'INR';

  List<Widget> _priceStep(EnumRegistry enums) {
    final repo = ref.read(myLocalJobsRepositoryProvider);
    final priced = pricedTypes.contains(_v.priceType);
    final amount = num.tryParse(_v.price.replaceAll(RegExp(r'[,\s]'), ''));
    return [
      ChipGroup(
        label: 'Price',
        children: [
          for (final o in enums.options(Enums.listingPriceType))
            choiceChip(context, o.label, _v.priceType == o.value, () {
              setState(() => _v.priceType = o.value);
              _fixed('price');
            }),
        ],
      ),
      if (priced) ...[
        const SizedBox(height: 16),
        TextField(
          controller: _price,
          keyboardType: TextInputType.number,
          onChanged: (t) {
            setState(() => _v.price = t);
            _fixed('price');
          },
          decoration: InputDecoration(
            labelText: 'Amount *',
            hintText: '0',
            prefixIcon: Padding(padding: const EdgeInsets.fromLTRB(14, 14, 6, 14), child: Text(Fmt.currencySymbol(_currency).trim())),
            prefixIconConstraints: const BoxConstraints(minWidth: 0),
            helperText: amount != null && amount > 0 ? Fmt.money(amount, _currency) : null,
            errorText: _errors['price'],
            errorMaxLines: 2,
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _v.pricePer,
          isExpanded: true,
          items: [for (final o in enums.options(Enums.listingPricePer)) DropdownMenuItem(value: o.value, child: Text(o.label))],
          onChanged: (x) => setState(() => _v.pricePer = x ?? 'total'),
          decoration: const InputDecoration(labelText: 'Price is for'),
        ),
      ] else
        FieldErrorText(_errors['price']),
      const SizedBox(height: 20),
      ChipGroup(
        label: 'You are',
        hint: 'Optional. Left empty, we use your account type.',
        error: _errors['sellerKind'],
        children: [
          for (final o in enums.options(Enums.listingSellerKind))
            choiceChip(context, o.label, _v.sellerKind == o.value, () => setState(() => _v.sellerKind = _v.sellerKind == o.value ? null : o.value)),
        ],
      ),
      const SizedBox(height: 20),
      PlaceField(
        label: 'City',
        required: true,
        value: _city,
        placeholder: 'Type your city',
        error: _errors['cityId'],
        search: repo.cities,
        onPick: (p) {
          setState(() {
            _city = p;
            _v.cityId = p.id;
            _locality = null;
            _v.localityId = null;
          });
          _fixed('cityId');
        },
      ),
      if (_city != null) ...[
        const SizedBox(height: 16),
        PlaceField(
          label: 'Area or locality',
          value: _locality,
          placeholder: 'Optional, e.g. your area',
          error: _errors['localityId'],
          search: (q) => repo.localities(_city!.id, q),
          onPick: (p) {
            setState(() {
              _locality = p;
              _v.localityId = p.id;
            });
            _fixed('localityId');
          },
        ),
      ],
      const SizedBox(height: 12),
      const FormNote(icon: QjIcons.shield, text: 'Buyers see the area, never your exact address.'),
    ];
  }

  String _priceShown(EnumRegistry enums) {
    final amount = num.tryParse(_v.price.replaceAll(RegExp(r'[,\s]'), ''));
    if (!pricedTypes.contains(_v.priceType) || amount == null) return enums.label(Enums.listingPriceType, _v.priceType);
    final per = _v.pricePer == 'total' ? '' : ' ${enums.label(Enums.listingPricePer, _v.pricePer).toLowerCase()}';
    return '${Fmt.money(amount, _currency)}$per · ${enums.label(Enums.listingPriceType, _v.priceType)}';
  }

  List<Widget> _review(EnumRegistry enums) {
    final s = ref.watch(settingsProvider);
    final fields = _fields ?? const <CategoryField>[];
    final ready = _v.readyPhotoIds.length;
    String shown(CategoryField f, Object? v) {
      String label(Object? x) => f.options.where((o) => o.value == x).firstOrNull?.label ?? '$x';
      if (v is List) return v.map(label).join(', ');
      if (v is bool) return v ? 'Yes' : 'No';
      if (v is Map) return [v['min'], v['max']].where((x) => x != null && '$x'.isNotEmpty).join(' – ');
      return '${label(v)}${f.unit != null && f.unit!.isNotEmpty ? ' ${f.unit}' : ''}';
    }

    final rows = <(String, String)>[
      ('Category', _trail.map((c) => c.name).join(' › ')),
      ('Title', _v.title.trim()),
      ('Price', _priceShown(enums)),
      ('Place', [_locality?.name, _city?.name].whereType<String>().join(', ')),
      ('Photos', ready == 0 ? 'None yet' : '$ready photo${ready == 1 ? '' : 's'}'),
      if (_v.sellerKind != null) ('You are', enums.label(Enums.listingSellerKind, _v.sellerKind)),
      for (final f in fields)
        if (_v.attributes[f.key] case final v? when !(v is String && v.isEmpty) && !(v is List && v.isEmpty)) (f.label, shown(f, v)),
      ('Description', _v.description.trim()),
    ];
    return [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (k, v) in rows)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(k, style: context.text.bodySmall),
                        Text(v.isEmpty ? '—' : v, style: context.text.bodyMedium?.copyWith(color: context.qj.ink)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      if (_canPublish) ...[
        const SizedBox(height: 12),
        FormNote(
          icon: QjIcons.info,
          text: s.listingAutoPublish
              ? 'Most ads go live at once; some are checked by our team first.'
              : 'Our team checks every ad first, usually within 30 minutes.',
        ),
      ],
    ];
  }
}

class _VerticalTile extends StatelessWidget {
  const _VerticalTile({required this.label, required this.icon, required this.count, required this.selected, required this.onTap});
  final String label, icon;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: Material(
        color: selected ? c.cobalt50 : c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QjRadius.md),
          side: BorderSide(color: selected ? c.cobalt : c.line, width: selected ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(QjRadius.md),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                QjIcon(icon, size: 20, color: selected ? c.cobalt : c.ink2),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                      Text('$count categories', style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One photo on the form: the picture, Cover on the first, upload progress or the error, remove, and move buttons
/// (the web's PhotoUploader, with buttons rather than drag so it works with a screen reader).
class _PhotoTile extends ConsumerWidget {
  const _PhotoTile({super.key, required this.photo, required this.index, required this.count, required this.onRemove, required this.onMove});
  final AdPhotoItem photo;
  final int index, count;
  final VoidCallback onRemove;
  final ValueChanged<int> onMove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final p = photo;
    final name = 'Photo ${index + 1}${index == 0 ? ', cover' : ''}';
    final picture = p.bytes != null
        ? Image.memory(p.bytes!, fit: BoxFit.cover, excludeFromSemantics: true, errorBuilder: (_, _, _) => const SizedBox.shrink())
        : AdPhoto(p.url);
    Widget small(String icon, String tip, VoidCallback? onTap) => IconButton.filledTonal(
      tooltip: tip,
      visualDensity: VisualDensity.compact,
      iconSize: 14,
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      onPressed: onTap,
      icon: QjIcon(icon, size: 14),
    );
    return Semantics(
      container: true,
      label: switch (p.state) {
        PhotoState.uploading => '$name, uploading',
        PhotoState.error => '$name, failed: ${p.error ?? 'upload failed'}',
        PhotoState.done => name,
      },
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(QjRadius.md),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(color: c.surface2, child: picture),
                  if (index == 0) const Positioned(left: 6, top: 6, child: Tag('Cover', tone: TagTone.brand)),
                  if (p.state == PhotoState.uploading)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: LinearProgressIndicator(value: p.progress, minHeight: 6, semanticsLabel: 'Uploading'),
                    ),
                  if (p.state == PhotoState.error)
                    ColoredBox(
                      color: c.rose50.withValues(alpha: 0.9),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            p.error ?? 'Upload failed',
                            style: context.text.bodySmall?.copyWith(color: c.rose),
                            textAlign: TextAlign.center,
                            maxLines: 3,
                          ),
                        ),
                      ),
                    ),
                  Positioned(right: 2, top: 2, child: small(QjIcons.x, 'Remove photo ${index + 1}', onRemove)),
                ],
              ),
            ),
          ),
          if (p.state == PhotoState.done && count > 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                small(QjIcons.left, 'Move photo ${index + 1} earlier', index == 0 ? null : () => onMove(index - 1)),
                if (index > 0) small(QjIcons.star, 'Make photo ${index + 1} the cover', () => onMove(0)),
                small(QjIcons.right, 'Move photo ${index + 1} later', index == count - 1 ? null : () => onMove(index + 1)),
              ],
            ),
        ],
      ),
    );
  }
}

/// After saving: what happens next, and where to go (PostDone on the web).
class _AdDone extends StatelessWidget {
  const _AdDone({required this.ad, required this.edited, required this.onAgain});
  final SellerAd ad;
  final bool edited;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final live = ad.status == 'active';
    final draft = ad.status == 'draft';
    final title = ad.card.title;
    final head = draft
        ? 'Saved as a draft'
        : live
        ? (edited ? 'Your changes are live' : 'Your ad is live')
        : (edited ? 'Your changes are in review' : 'Your ad is in review');
    final text = draft
        ? '"$title" is saved. Publish it from My ads when you are ready.'
        : live
        ? '"$title" is now visible to buyers.'
        : '"$title" goes live after a quick check. We will let you know.';
    final steps = [
      ('Saved', 'Just now', true),
      ('Review', live ? 'Passed' : (draft ? 'After you publish' : 'Usually within 30 minutes'), live),
      ('Live', live ? 'Buyers can see it' : 'Then buyers can see it', live),
    ];
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Semantics(
          liveRegion: true,
          child: Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(color: live ? c.mint50 : c.cobalt50, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: QjIcon(live ? QjIcons.checkCircle : (draft ? QjIcons.edit : QjIcons.clock), size: 32, color: live ? c.mint : c.cobalt),
              ),
              const SizedBox(height: 16),
              Text(head, style: context.text.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text(text, style: context.text.bodyMedium, textAlign: TextAlign.center),
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (!draft)
          Card(
            child: Column(
              children: [
                for (final (b, s, ok) in steps)
                  ListTile(
                    leading: QjIcon(ok || b == 'Saved' ? QjIcons.checkCircle : QjIcons.clock, size: 20, color: ok || b == 'Saved' ? c.mint : c.ink3),
                    title: Text(b, style: context.text.titleSmall),
                    subtitle: Text(s),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 20),
        if (live) ...[
          FilledButton(onPressed: () => context.push('/ad/${ad.card.slug}'), child: const Text('See your ad')),
          const SizedBox(height: 8),
        ],
        if (live)
          OutlinedButton(onPressed: () => context.go('/my-ads'), child: const Text('My ads'))
        else
          FilledButton(
            onPressed: () => context.go(Uri(path: '/my-ads', queryParameters: {'status': ad.status}).toString()),
            child: const Text('My ads'),
          ),
        if (!edited) ...[const SizedBox(height: 8), TextButton(onPressed: onAgain, child: const Text('Post another ad'))],
      ],
    );
  }
}
