import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/config/shared_consts.g.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/attributes.dart';
import '../../l10n/l10n.dart';
import '../account/rewards_repository.dart';
import '../local_jobs/local_job_form_parts.dart';
import '../local_jobs/my_local_jobs_repository.dart';
import '../media/media_repository.dart';
import '../notifications/reminders.dart';
import '../auth/session.dart';
import '../onboarding/home_city.dart';
import '../tools/site_page.dart' show openSitePage;
import 'ad_card.dart';
import 'my_ads_repository.dart';
import 'post_ad_rules.dart';

/// Stepper name and the step's heading, as STEP_TEXT on the web; the details heading fits what the vertical offers.
(String, String) _stepText(AdStep step, AppLocalizations t, String? vertical) => switch (step) {
  AdStep.category => (t.adsStepCategory, t.adsStepCategoryHead),
  AdStep.details => (t.adsStepDetails, _offerWords(vertical, t).head),
  AdStep.photos => (t.adsStepPhotos, t.adsAddPhotos),
  AdStep.price => (t.adsStepPrice, t.adsStepPriceHead),
  AdStep.review => (t.adsStepReview, t.adsStepReviewHead),
};

/// Post an ad (web `/post`, the bottom bar's Post tab), or edit one (web `/my-ads/<id>/edit`): category, details
/// (the category's own fields), photos, price and place, then a check. Each step runs the shared rules before moving
/// on; the API checks again and its fieldErrors land on the same fields.
/// listingOffer in shared: property and services ads get their own words, everything else is goods for sale.
({String head, String title, String description}) _offerWords(String? vertical, AppLocalizations t) => switch (vertical) {
  'property' => (head: t.adsStepDetailsHeadProperty, title: t.adsTitleHintProperty, description: t.adsDescriptionHintProperty),
  'services' => (head: t.adsStepDetailsHeadService, title: t.adsTitleHintService, description: t.adsDescriptionHintService),
  _ => (head: t.adsStepDetailsHead, title: t.adsTitleHint, description: t.adsDescriptionHint),
};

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
      appBar: AppBar(title: Text(id == null ? context.l10n.adsPostFree : context.l10n.adsEditYourAd)),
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

  /// A new ad starts in the city the person picked for the app, as most sell where they live.
  void _useHomeCity() {
    final home = ref.read(homeCityProvider);
    _v.cityId = home?.id;
    _city = home == null ? null : Place(home.id, home.name, home.region, home.slug);
  }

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
        // an older ad may carry a kind its vertical no longer offers: leave it unsent so the edit is not refused
        ..sellerKind = SellerKinds.of(a.card.vertical).contains(a.card.sellerKind) ? a.card.sellerKind : null
        ..cityId = a.cityId
        ..localityId = a.localityId;
      if (a.cityId != null && a.card.city != null) _city = Place(a.cityId!, a.card.city!);
      if (a.localityId != null && a.card.locality != null) _locality = Place(a.localityId!, a.card.locality!);
      _step = AdStep.details;
    } else {
      if (widget.trees.containsKey(widget.initialVertical)) _vertical = widget.initialVertical;
      _useHomeCity();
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

  bool _startsPerMonth(List<AdCategory> trail) {
    final monthly = ref.read(settingsProvider).listingMonthlyPriceCategories.split(',').map((x) => x.trim()).where((x) => x.isNotEmpty).toSet();
    return trail.any((c) => monthly.contains(c.slug));
  }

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
      out[formErrorKey] = failed ? appL10n.adsFieldsFailed : appL10n.adsFieldsLoading;
    }
    return out;
  }

  void _go(AdStep to) {
    // past the first step the person has really started; a draft or a sent post clears it
    if (_step.index == 0 && to.index > 0 && _ad == null) unawaited(tellStarted(ref, Started.postAd));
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
      ..localityId = null;
    for (final c in [_title, _description, _price]) {
      c.text = '';
    }
    _trail = [];
    _useHomeCity();
    _locality = null;
    _step = AdStep.category;
  });

  /* ---------- photos ---------- */

  /// Picks photos (or takes one with the [camera]) and uploads each at once (purpose listing_photo), checked first
  /// against the settings' types, size and the photo limit, as PhotoUploader on the web.
  Future<void> _pickPhotos({bool camera = false}) async {
    final s = ref.read(settingsProvider);
    final max = _limits.photosMax;
    final exts = extensionsFor(s.imageTypes);
    final List<PickedFile> files;
    try {
      files = camera ? [?await ref.read(takePhotoProvider)()] : await ref.read(pickFilesProvider)(exts);
    } on Exception {
      return setState(() => _photoProblem = context.l10n.adsPhotosOpenFailed);
    }
    if (!mounted || files.isEmpty) return;
    final room = max - _v.photos.length;
    String? problem = files.length > room ? context.l10n.adsPhotosUpTo(max) : null;
    for (final f in files.take(room < 0 ? 0 : room)) {
      final dot = f.name.lastIndexOf('.');
      final ext = dot < 0 ? '' : f.name.substring(dot + 1).toLowerCase();
      final mime = mimeFor(f.name);
      final size = f.size ?? 0;
      if (!exts.contains(ext) || mime == null) {
        problem = context.l10n.adsPhotoWrongType(f.name, s.imageTypes.join(', '));
        continue;
      }
      if (size > s.imageMaxMb * 1024 * 1024) {
        problem = context.l10n.adsPhotoTooBig(f.name, s.imageMaxMb);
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
      if (bytes.isEmpty) throw ApiException(ApiErrorCode.validation, appL10n.adsFileEmpty);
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
    showMessage(context, to == 0 ? context.l10n.adsSetCover : context.l10n.adsMovedTo(to + 1));
  }

  /* ---------- build ---------- */

  @override
  Widget build(BuildContext context) {
    // opening the Post tab again after a post starts a fresh form, not the old "Your ad is live"
    ref.listen(postTabOpenedProvider, (_, _) {
      if (_done != null && !_editing) _again();
    });
    final done = _done;
    if (done != null) {
      return Scaffold(
        appBar: AppBar(title: Text(_editing ? context.l10n.adsEditYourAd : context.l10n.adsPostFree)),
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
                  tooltip: context.l10n.commonBack,
                  onPressed: () => context.canPop() ? context.pop() : context.go('/my-ads'),
                  icon: const QjIcon(QjIcons.arrowL, size: 22),
                )
              : null,
          automaticallyImplyLeading: false,
          title: IconTitle(_editing ? context.l10n.adsEditYourAd : context.l10n.adsPostFree, icon: 'account/post-ad'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Semantics(
                label: context.l10n.adsStepOf(i + 1, AdStep.values.length, _stepText(_step, context.l10n, _vertical).$1),
                excludeSemantics: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${context.l10n.adsStepShort(i + 1, AdStep.values.length, _stepText(_step, context.l10n, _vertical).$1)} · ${_editing ? enums.label(Enums.listingStatus, _ad!.status) : context.l10n.adsTakesMinute}',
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
                  if (i == 0)
                    SceneBanner(
                      'post',
                      child: Semantics(header: true, child: Text(_stepText(_step, context.l10n, _vertical).$2, style: context.text.headlineSmall)),
                    )
                  else
                    Semantics(header: true, child: Text(_stepText(_step, context.l10n, _vertical).$2, style: context.text.headlineSmall)),
                  const SizedBox(height: 12),
                  if (_formError != null)
                    FormAlert(
                      message: _formError!,
                      title: _limitHit ? context.l10n.adsLimitHit : context.l10n.adsPleaseCheck,
                      action: _limitHit ? TextButton(onPressed: () => context.go('/my-ads'), child: Text(context.l10n.adsGoToMyAds)) : null,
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
                    // Three buttons do not fit a small phone in words: on the last step Back is an icon.
                    if (i > 0 && last && _canPublish)
                      IconButton(
                        tooltip: context.l10n.commonBack,
                        onPressed: _busy != null ? null : () => _go(AdStep.values[i - 1]),
                        icon: const QjIcon(QjIcons.left, size: 16),
                      )
                    else if (i > 0)
                      TextButton.icon(
                        onPressed: _busy != null ? null : () => _go(AdStep.values[i - 1]),
                        icon: const QjIcon(QjIcons.left, size: 16),
                        label: Text(context.l10n.commonBack),
                      ),
                    if (last && _canPublish) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _busy != null ? null : () => _send(publish: false),
                          child: _busy == 'draft' ? const Spin() : Text(_editing ? context.l10n.adsSaveChanges : context.l10n.adsSaveDraft, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ] else
                      const Spacer(),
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
                                Text(last ? (_canPublish ? context.l10n.adsPublishAd : context.l10n.adsSaveChanges) : context.l10n.adsContinue),
                                if (!last) ...[const SizedBox(width: 6), const QjIcon(QjIcons.right, size: 16, color: QjTokensLight.onSky)],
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
        // rent and PG ads are priced per month; a new ad starts there (startsPerMonth in shared)
        if (!_editing) _v.pricePer = _startsPerMonth(_trail) ? 'month' : 'total';
      }
    });
    if (c.leaf) _go(AdStep.details);
  }

  void _trailBack(int keep) => setState(() {
    _trail = _trail.take(keep).toList();
    _v.categoryId = null;
  });

  /// Career jobs are posted on the website by employers (the app has no employer form); a job seeker is told
  /// how to become one, or to post a local job instead (the web /post-job page says the same).
  Future<void> _postJob() async {
    final me = ref.read(sessionProvider).value;
    if (me == null || !me.isSeeker) return openSitePage(context, ref, ['post-job']);
    final l = context.l10n;
    final pick = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.adsNeedEmployer),
        content: Text('${l.adsNeedEmployerBody}\n\n${l.adsEmployerOnWeb}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, 'web'), child: Text(l.adsOpenWebsite)),
          FilledButton(onPressed: () => Navigator.pop(context, 'local'), child: Text(l.ljPostTitle)),
        ],
      ),
    );
    if (!mounted) return;
    if (pick == 'local') unawaited(context.push('/local-jobs/post'));
    if (pick == 'web') await openSitePage(context, ref, ['post-job']);
  }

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
                      art: verticalArt(e.key),
                      count: e.value.length,
                      selected: vertical == e.key,
                      onTap: () => setState(() {
                        _vertical = e.key;
                        if (!SellerKinds.of(e.key).contains(_v.sellerKind)) _v.sellerKind = null;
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
        const SizedBox(height: 8),
        // the Sell screen lists every kind of post: jobs have their own forms
        if (vertical == null && !_editing) ...[
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const QjIcon(QjIcons.brief, size: 20),
                  title: Text(enums.label(Enums.vertical, 'jobs')),
                  subtitle: Text(context.l10n.adsPostJobsSub),
                  trailing: const QjIcon(QjIcons.right, size: 16),
                  onTap: _postJob,
                ),
                ListTile(
                  leading: const QjIcon(QjIcons.hand, size: 20),
                  title: Text(enums.label(Enums.vertical, 'local_jobs')),
                  subtitle: Text(context.l10n.adsPostLocalSub),
                  trailing: const QjIcon(QjIcons.right, size: 16),
                  onTap: () => context.push('/local-jobs/post'),
                ),
              ],
            ),
          ),
        ],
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
              TextButton(onPressed: () => _trailBack(_trail.length - 1), child: Text(context.l10n.adsChange)),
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
          TextButton(onPressed: () => _go(AdStep.category), child: Text(context.l10n.adsChangeCategory)),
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
        decoration: InputDecoration(labelText: context.l10n.adsTitleLabel, hintText: _offerWords(_vertical, context.l10n).title, errorText: _errors['title']),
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
            message: context.l10n.adsCheckConnection,
            title: context.l10n.adsFieldsFailedTitle,
            action: TextButton(onPressed: () => ref.invalidate(localJobFieldsProvider(_v.categoryId!)), child: Text(context.l10n.commonTryAgain)),
          ),
        ],
        _ => [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                const Spin(),
                const SizedBox(width: 10),
                Text(context.l10n.adsDetailsLoading, style: context.text.bodySmall),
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
          labelText: context.l10n.adsDescriptionLabel,
          alignLabelWithHint: true,
          hintText: _offerWords(_vertical, context.l10n).description,
          helperText: _v.description.trim().length < l.descriptionMin
              ? context.l10n.adsDescriptionHelpMin(l.descriptionMin)
              : context.l10n.adsDescriptionHelp,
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
        l.photosMin > 0 ? context.l10n.adsPhotosIntroMin(l.photosMax, l.photosMin) : context.l10n.adsPhotosIntro(l.photosMax),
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
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(QjRadius.md)),
                      ),
                      onPressed: _busy != null ? null : () => _pickPhotos(camera: true),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [const QjIcon(QjIcons.camera, size: 24), const SizedBox(height: 4), Text(context.l10n.adsTakePhoto)],
                      ),
                    ),
                  ),
                ),
              if (photos.length < l.photosMax)
                SizedBox(
                  width: w,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Semantics(
                      button: true,
                      label: context.l10n.adsAddPhotosSemantics(photos.length, l.photosMax),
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
                            const QjIcon(QjIcons.image, size: 24),
                            const SizedBox(height: 4),
                            Text(context.l10n.adsAddPhotos),
                            Text(context.l10n.adsPhotosAdded(photos.length, l.photosMax), style: context.text.bodySmall),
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
      Text(context.l10n.adsPhotosRules(s.imageTypes.join(', ').toUpperCase(), s.imageMaxMb), style: context.text.bodySmall),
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
        label: context.l10n.adsPrice,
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
            labelText: context.l10n.adsAmountLabel,
            hintText: '0',
            prefixIcon: Padding(padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 6, 14), child: Text(Fmt.currencySymbol(_currency).trim())),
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
          decoration: InputDecoration(labelText: context.l10n.adsPriceIsFor),
        ),
      ] else
        FieldErrorText(_errors['price']),
      const SizedBox(height: 20),
      ChipGroup(
        label: context.l10n.adsYouAre,
        hint: context.l10n.adsYouAreHint,
        error: _errors['sellerKind'],
        children: [
          for (final o in enums.options(Enums.listingSellerKind))
            if (SellerKinds.of(_vertical ?? '').contains(o.value))
              choiceChip(context, o.label, _v.sellerKind == o.value, () => setState(() => _v.sellerKind = _v.sellerKind == o.value ? null : o.value)),
        ],
      ),
      const SizedBox(height: 20),
      PlaceField(
        label: context.l10n.adsCity,
        required: true,
        value: _city,
        placeholder: context.l10n.adsCityHint,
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
          label: context.l10n.adsLocality,
          value: _locality,
          placeholder: context.l10n.adsLocalityHint,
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
      FormNote(icon: QjIcons.shield, text: context.l10n.adsAreaNote),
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
      if (v is bool) return v ? context.l10n.adsYes : context.l10n.adsNo;
      if (v is Map) return [v['min'], v['max']].where((x) => x != null && '$x'.isNotEmpty).join(' – ');
      // as the ad page shows them: "1 Jan 2027", "42,000 km"
      if (f.type == 'date' && DateTime.tryParse('$v') != null) return Fmt.date(DateTime.parse('$v'));
      if (f.type == 'number' && num.tryParse('$v') != null) return '${Fmt.grouped(num.parse('$v'))}${f.unit != null && f.unit!.isNotEmpty ? ' ${f.unit}' : ''}';
      return '${label(v)}${f.unit != null && f.unit!.isNotEmpty ? ' ${f.unit}' : ''}';
    }

    final rows = <(String, String)>[
      (context.l10n.adsStepCategory, _trail.map((c) => c.name).join(' › ')),
      (context.l10n.adsTitle, _v.title.trim()),
      (context.l10n.adsPrice, _priceShown(enums)),
      (context.l10n.adsPlace, [_locality?.name, _city?.name].whereType<String>().join(', ')),
      (context.l10n.adsStepPhotos, ready == 0 ? context.l10n.adsNoneYetShort : context.l10n.adsPhotoCount(ready)),
      if (_v.sellerKind != null) (context.l10n.adsYouAre, enums.label(Enums.listingSellerKind, _v.sellerKind)),
      for (final f in fields)
        if (_v.attributes[f.key] case final v? when !(v is String && v.isEmpty) && !(v is List && v.isEmpty)) (f.label, shown(f, v)),
      (context.l10n.adsDescription, _v.description.trim()),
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
        FormNote(icon: QjIcons.info, text: s.listingAutoPublish ? context.l10n.adsAutoPublishNote : context.l10n.adsReviewNote),
      ],
    ];
  }
}

class _VerticalTile extends StatelessWidget {
  const _VerticalTile({required this.label, required this.art, required this.count, required this.selected, required this.onTap});
  final String label, art;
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
                Art(art, size: 44),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                      Text(context.l10n.adsCategoryCount(count), style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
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
    final name = index == 0 ? context.l10n.adsPhotoCover(index + 1) : context.l10n.adsPhotoN(index + 1);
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
        PhotoState.uploading => context.l10n.adsPhotoUploading(name),
        PhotoState.error => context.l10n.adsPhotoFailed(name, p.error ?? context.l10n.adsUploadFailed),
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
                  if (index == 0) PositionedDirectional(start: 6, top: 6, child: Tag(context.l10n.adsCover, tone: TagTone.brand)),
                  if (p.state == PhotoState.uploading)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: LinearProgressIndicator(value: p.progress, minHeight: 6, semanticsLabel: context.l10n.adsUploading),
                    ),
                  if (p.state == PhotoState.error)
                    ColoredBox(
                      color: c.rose50.withValues(alpha: 0.9),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            p.error ?? context.l10n.adsUploadFailed,
                            style: context.text.bodySmall?.copyWith(color: c.roseInk),
                            textAlign: TextAlign.center,
                            maxLines: 3,
                          ),
                        ),
                      ),
                    ),
                  PositionedDirectional(end: 2, top: 2, child: small(QjIcons.x, context.l10n.adsRemovePhoto(index + 1), onRemove)),
                ],
              ),
            ),
          ),
          if (p.state == PhotoState.done && count > 1)
            // Three 48dp tap targets are wider than a third of a small phone: scale down instead of overflowing.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  small(QjIcons.left, context.l10n.adsMovePhotoEarlier(index + 1), index == 0 ? null : () => onMove(index - 1)),
                  if (index > 0) small(QjIcons.star, context.l10n.adsMakeCover(index + 1), () => onMove(0)),
                  small(QjIcons.right, context.l10n.adsMovePhotoLater(index + 1), index == count - 1 ? null : () => onMove(index + 1)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// After saving: what happens next, and where to go (PostDone on the web).
class _AdDone extends ConsumerWidget {
  const _AdDone({required this.ad, required this.edited, required this.onAgain});
  final SellerAd ad;
  final bool edited;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final live = ad.status == 'active';
    // "Sell faster" only when the coin shop sells boosts, as My ads offers them
    final boost = live && !edited && (ref.watch(coinPacksProvider).value?.any((p) => p.boost) ?? false);
    final draft = ad.status == 'draft';
    final title = ad.card.title;
    final t = context.l10n;
    final head = draft
        ? t.adsDoneDraft
        : live
        ? (edited ? t.adsDoneChangesLive : t.adsDoneLive)
        : (edited ? t.adsDoneChangesReview : t.adsDoneReview);
    final text = draft
        ? t.adsDoneDraftBody(title)
        : live
        ? t.adsDoneLiveBody(title)
        : t.adsDoneReviewBody(title);
    final steps = [
      (t.adsDoneSaved, t.fmtJustNow, true),
      (t.adsStepReview, live ? t.adsDonePassed : (draft ? t.adsDoneAfterPublish : t.adsDoneWithin30), live),
      (t.adsDoneLiveStep, live ? t.adsDoneBuyersSee : t.adsDoneThenBuyersSee, live),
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
                    leading: QjIcon(ok ? QjIcons.checkCircle : QjIcons.clock, size: 20, color: ok ? c.mint : c.ink3),
                    title: Text(b, style: context.text.titleSmall),
                    subtitle: Text(s),
                  ),
              ],
            ),
          ),
        if (boost) ...[
          const SizedBox(height: 12),
          Card(
            color: c.cobalt50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      QjIcon(QjIcons.zap, size: 22, color: c.cobalt),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [Text(t.adsSellFaster, style: context.text.titleSmall), Text(t.adsSellFasterBody, style: context.text.bodySmall)],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => context.push('/account/rewards?tab=shop&boost=${ad.id}'),
                    icon: const QjIcon(QjIcons.zap, size: 16),
                    label: Text(t.adsBoostWithCoins),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 20),
        if (live) ...[FilledButton(onPressed: () => context.push('/ad/${ad.card.slug}'), child: Text(t.adsSeeYourAd)), const SizedBox(height: 8)],
        if (live)
          OutlinedButton(onPressed: () => context.go('/my-ads'), child: Text(t.accountMyAds))
        else
          FilledButton(
            onPressed: () => context.go(Uri(path: '/my-ads', queryParameters: {'status': ad.status}).toString()),
            child: Text(t.accountMyAds),
          ),
        if (!edited) ...[const SizedBox(height: 8), TextButton(onPressed: onAgain, child: Text(t.adsPostAnother))],
      ],
    );
  }
}
