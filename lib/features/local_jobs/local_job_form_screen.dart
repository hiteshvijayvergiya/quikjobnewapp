import 'package:flutter/services.dart';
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
import '../auth/session.dart';
import 'local_job_card.dart';
import 'local_job_form_parts.dart';
import 'local_job_form_rules.dart';
import 'local_jobs_repository.dart';
import 'my_local_jobs_repository.dart';

/// Stepper name and the step's heading (simple words, as the web and the old Aasaan Kaam form).
const _stepText = {
  LjStep.kind: ('Kaam', 'What kind of work?'),
  LjStep.details: ('Details', 'Describe the work'),
  LjStep.pay: ('Pay & place', 'Pay and place'),
  LjStep.review: ('Check', 'Check your post'),
};

/// Post a local job (web `/local-jobs/post`), or edit one (web `/local-jobs/my/<id>/edit`): kind of work, details
/// (the category's own fields, timing, openings), pay and place, then a check. Each step runs the shared rules
/// before moving on; the API checks again and its fieldErrors land on the same fields.
class LocalJobFormScreen extends ConsumerWidget {
  const LocalJobFormScreen({super.key, this.editId});

  /// Set to edit the poster's post with this id.
  final int? editId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(localJobCategoriesProvider);
    final id = editId;
    final AsyncValue<(List<LocalJobCategory>, MyLocalJob?)> value = switch ((categories, id == null ? null : ref.watch(myLocalJobProvider(id)))) {
      (AsyncData(value: final c), null) => AsyncData((c, null)),
      (AsyncData(value: final c), AsyncData(value: final j)) => AsyncData((c, j)),
      (AsyncError(:final error, :final stackTrace), _) || (_, AsyncError(:final error, :final stackTrace)) => AsyncError(error, stackTrace),
      _ => const AsyncLoading(),
    };
    if (value case AsyncData(value: (final cats, final job))) return _Form(categories: cats, job: job);
    return Scaffold(
      appBar: AppBar(title: Text(id == null ? 'Post a local job' : 'Edit your post')),
      body: AsyncBody(
        value: value,
        onRetry: () {
          ref.invalidate(localJobCategoriesProvider);
          if (id != null) ref.invalidate(myLocalJobProvider(id));
        },
        data: (_) => const SizedBox.shrink(),
      ),
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.categories, required this.job});
  final List<LocalJobCategory> categories;
  final MyLocalJob? job;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _v = LocalJobFormValues();
  late final _title = TextEditingController();
  late final _description = TextEditingController();
  late final _posterName = TextEditingController();
  late final _vacancies = TextEditingController();
  late final _payMin = TextEditingController();
  late final _payMax = TextEditingController();
  final _scroll = ScrollController();

  var _step = LjStep.kind;
  Place? _city;
  Place? _locality;
  var _errors = <String, String>{};
  String? _formError;
  var _limitHit = false;

  /// 'send' or 'draft' while a request runs: a double tap must not post twice.
  String? _busy;
  MyLocalJob? _done;

  MyLocalJob? get _job => widget.job;
  bool get _editing => _job != null;
  bool get _seek => _v.postType == 'seeking';

  /// Only drafts and posts that were not approved are sent; other edits are saved in place.
  bool get _canSend => _job == null || _job!.status == 'draft' || _job!.status == 'rejected';

  @override
  void initState() {
    super.initState();
    final j = _job;
    if (j != null) {
      final c = j.card;
      _v
        ..postType = c.postType
        ..categoryId = j.categoryId
        ..title = c.title
        ..description = j.description
        ..posterName = c.posterName
        ..attributes = {...j.attributes}
        ..vacancies = '${c.vacancies}'
        ..shifts = [...c.shifts]
        ..urgent = c.urgent
        ..startsOn = c.startsOn == null ? null : _day(c.startsOn!)
        ..payPeriod = c.pay.period
        ..payMin = c.pay.min == null ? '' : '${c.pay.min}'
        ..payMax = c.pay.max == null ? '' : '${c.pay.max}'
        ..cityId = j.cityId
        ..localityId = j.localityId;
      if (j.cityId != null && c.city != null) _city = Place(j.cityId!, c.city!);
      if (j.localityId != null && c.locality != null) _locality = Place(j.localityId!, c.locality!);
      _step = LjStep.details;
    } else {
      _v.posterName = ref.read(sessionProvider).value?.name ?? '';
    }
    _title.text = _v.title;
    _description.text = _v.description;
    _posterName.text = _v.posterName;
    _vacancies.text = _v.vacancies;
    _payMin.text = _v.payMin;
    _payMax.text = _v.payMax;
  }

  @override
  void dispose() {
    for (final c in [_title, _description, _posterName, _vacancies, _payMin, _payMax]) {
      c.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  static String _day(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  LocalJobLimits get _limits => LocalJobLimits.of(ref.read(settingsProvider));

  /// The picked category's fields, or null while they load (or failed).
  List<CategoryField>? get _fields => _v.categoryId == null ? null : ref.read(localJobFieldsProvider(_v.categoryId!)).value;

  void _fixed(String key) {
    if (_errors.containsKey(key) || _formError != null) {
      setState(() {
        _errors = {..._errors}..remove(key);
        _formError = null;
      });
    }
  }

  ({Json body, Map<String, String> errors}) _check({required bool send}) =>
      validateLocalJob(_v, _fields ?? const [], _limits, send: send);

  /// Problems on the given steps only, plus "fields not loaded yet" for the details step.
  Map<String, String> _problems(Set<LjStep> steps, {required bool send}) {
    final out = {
      for (final e in _check(send: send).errors.entries)
        if (steps.contains(stepOfField(e.key))) e.key: e.value,
    };
    if (_v.categoryId != null && _fields == null && steps.contains(LjStep.details)) {
      final failed = ref.read(localJobFieldsProvider(_v.categoryId!)).hasError;
      out[formErrorKey] = failed
          ? 'The questions for this kind of work could not be loaded. Check your connection and try again.'
          : 'Loading the questions for this kind of work…';
    }
    return out;
  }

  void _go(LjStep to) {
    setState(() {
      _errors = {};
      _formError = null;
      _step = to;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _show(Map<String, String> problems) {
    final steps = problems.keys.map(stepOfField).toList()..sort((a, b) => a.index - b.index);
    setState(() {
      if (steps.isNotEmpty && steps.first != _step && problems.keys.any((k) => k != formErrorKey)) _step = steps.first;
      _formError = problems[formErrorKey];
      _errors = {...problems}..remove(formErrorKey);
    });
  }

  void _next() {
    final p = _problems({_step}, send: true);
    if (p.isNotEmpty) return _show(p);
    _go(LjStep.values[_step.index + 1]);
  }

  Future<void> _send({required bool publish}) async {
    if (_busy != null) return;
    final p = _problems(LjStep.values.toSet(), send: publish);
    if (p.isNotEmpty) return _show(p);
    final body = _check(send: publish).body;
    setState(() {
      _busy = publish ? 'send' : 'draft';
      _errors = {};
      _formError = null;
      _limitHit = false;
    });
    final repo = ref.read(myLocalJobsRepositoryProvider);
    try {
      MyLocalJob saved;
      final job = _job;
      if (job != null) {
        // an edit sends the fields only; sending a draft for review is its own call
        saved = await repo.update(job.id, body);
        if (publish && (saved.status == 'draft' || saved.status == 'rejected')) saved = (await repo.run(job.id, PosterAction.submit))!;
      } else {
        saved = await repo.create({...body, 'submit': publish});
        ref.read(trackerProvider).track('post_created', {
          'subject': 'local_job',
          'id': saved.id,
          'vertical': 'local_jobs',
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
    // "Post another job": a fresh, empty form
    _done = null;
    final name = _v.posterName;
    _v
      ..postType = 'hiring'
      ..categoryId = null
      ..title = ''
      ..description = ''
      ..posterName = name
      ..attributes = {}
      ..vacancies = '1'
      ..shifts = []
      ..urgent = false
      ..startsOn = null
      ..payPeriod = 'month'
      ..payMin = ''
      ..payMax = ''
      ..cityId = null
      ..localityId = null;
    for (final (c, t) in [(_title, ''), (_description, ''), (_vacancies, '1'), (_payMin, ''), (_payMax, '')]) {
      c.text = t;
    }
    _city = null;
    _locality = null;
    _step = LjStep.kind;
  });

  @override
  Widget build(BuildContext context) {
    final done = _done;
    if (done != null) {
      return Scaffold(
        appBar: AppBar(title: Text(_editing ? 'Edit your post' : 'Post a local job')),
        body: _PostDone(job: done, edited: _editing, onAgain: _again),
      );
    }
    final enums = ref.watch(enumsProvider);
    if (_v.categoryId != null) ref.watch(localJobFieldsProvider(_v.categoryId!));
    final i = _step.index;
    final last = _step == LjStep.review;

    return PopScope(
      canPop: i == 0 || (_editing && _step == LjStep.details),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _go(LjStep.values[i - 1]);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            onPressed: () => context.canPop() ? context.pop() : context.go(_editing ? '/local-jobs/my' : '/local-jobs'),
            icon: const QjIcon(QjIcons.arrowL, size: 22),
          ),
          title: Text(_editing ? 'Edit your post' : 'Post a local job'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Semantics(
                label: 'Step ${i + 1} of ${LjStep.values.length}: ${_stepText[_step]!.$1}',
                excludeSemantics: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Step ${i + 1} of ${LjStep.values.length} · ${_stepText[_step]!.$1}${_editing ? ' · ${enums.label(Enums.localJobStatus, _job!.status)}' : ' · Free, takes about a minute'}',
                      style: context.text.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(QjRadius.pill),
                      child: LinearProgressIndicator(value: (i + 1) / LjStep.values.length, minHeight: 6),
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
                  if (_formError != null) _FormAlert(message: _formError!, limitHit: _limitHit),
                  ...switch (_step) {
                    LjStep.kind => _kind(enums),
                    LjStep.details => _details(enums),
                    LjStep.pay => _pay(enums),
                    LjStep.review => _review(enums),
                  },
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: context.qj.line))),
                child: Row(
                  children: [
                    if (i > 0)
                      TextButton.icon(
                        onPressed: _busy != null ? null : () => _go(LjStep.values[i - 1]),
                        icon: const QjIcon(QjIcons.left, size: 16),
                        label: const Text('Back'),
                      ),
                    const Spacer(),
                    if (last && _canSend) ...[
                      OutlinedButton(
                        onPressed: _busy != null ? null : () => _send(publish: false),
                        child: _busy == 'draft' ? const _Spin() : Text(_editing ? 'Save changes' : 'Save as draft'),
                      ),
                      const SizedBox(width: 8),
                    ],
                    FilledButton(
                      onPressed: _busy != null || (_step == LjStep.kind && _v.categoryId == null)
                          ? null
                          : last
                          ? () => _send(publish: _canSend)
                          : _next,
                      child: _busy == 'send'
                          ? const _Spin(light: true)
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(last ? (_canSend ? 'Post job' : 'Save changes') : 'Continue'),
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

  List<Widget> _kind(EnumRegistry enums) => [
    ChipGroup(
      label: 'I am posting because *',
      children: [
        for (final o in enums.options(Enums.localJobPostType))
          choiceChip(
            context,
            o.value == 'hiring' ? 'I need a worker' : (o.value == 'seeking' ? 'I need work' : o.label),
            _v.postType == o.value,
            () => setState(() => _v.postType = o.value),
            icon: o.value == 'hiring' ? QjIcons.brief : QjIcons.user,
          ),
      ],
    ),
    const SizedBox(height: 20),
    Text('Kind of work *', style: context.text.titleSmall),
    const SizedBox(height: 8),
    LayoutBuilder(
      builder: (context, box) {
        final w = (box.maxWidth - 8) / 2;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in widget.categories)
              SizedBox(
                width: w,
                child: _CategoryTile(
                  category: c,
                  selected: _v.categoryId == c.id,
                  onTap: () {
                    if (c.id != _v.categoryId) {
                      setState(() {
                        _v.categoryId = c.id;
                        _v.attributes = {};
                      });
                    }
                    _fixed('categoryId');
                  },
                ),
              ),
          ],
        );
      },
    ),
    FieldErrorText(_errors['categoryId']),
  ];

  List<Widget> _details(EnumRegistry enums) {
    final l = _limits;
    final category = widget.categories.where((c) => c.id == _v.categoryId).firstOrNull;
    final fieldsValue = _v.categoryId == null ? null : ref.watch(localJobFieldsProvider(_v.categoryId!));
    return [
      Row(
        children: [
          Expanded(
            child: Text('${enums.label(Enums.localJobPostType, _v.postType)} · ${category?.name ?? '—'}', style: context.text.bodyMedium),
          ),
          TextButton(onPressed: () => _go(LjStep.kind), child: const Text('Change')),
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
        decoration: InputDecoration(
          labelText: 'Job title *',
          hintText: _seek ? 'e.g. Experienced driver looking for full-time work' : 'e.g. Delivery partner with own bike',
          errorText: _errors['title'],
        ),
      ),
      const SizedBox(height: 8),
      TextField(
        controller: _posterName,
        maxLength: posterNameMax,
        textCapitalization: TextCapitalization.words,
        onChanged: (t) {
          _v.posterName = t;
          _fixed('posterName');
        },
        decoration: InputDecoration(
          labelText: _seek ? 'Your name *' : 'Your name or shop name *',
          hintText: _seek ? 'e.g. Ramesh Kumar' : 'e.g. Shree Retail Mart',
          errorText: _errors['posterName'],
        ),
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
          _FormAlert(
            message: 'Check your connection, then try again.',
            title: 'The questions for this kind of work could not be loaded',
            action: TextButton(onPressed: () => ref.invalidate(localJobFieldsProvider(_v.categoryId!)), child: const Text('Try again')),
          ),
        ],
        _ => [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                const _Spin(),
                const SizedBox(width: 10),
                Text('Loading the questions for this kind of work…', style: context.text.bodySmall),
              ],
            ),
          ),
        ],
      },
      ChipGroup(
        label: 'Timing',
        children: [
          for (final o in enums.options(Enums.localJobShift))
            choiceChip(
              context,
              o.label,
              _v.shifts.contains(o.value),
              () => setState(() => _v.shifts = _v.shifts.contains(o.value) ? (_v.shifts.toList()..remove(o.value)) : [..._v.shifts, o.value]),
            ),
        ],
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _vacancies,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (t) {
          _v.vacancies = t;
          _fixed('vacancies');
        },
        decoration: InputDecoration(
          labelText: _seek ? 'How many workers (you and your team)?' : 'How many people?',
          helperText: 'Up to ${l.vacanciesMax}',
          errorText: _errors['vacancies'],
        ),
      ),
      const SizedBox(height: 16),
      InkWell(
        borderRadius: BorderRadius.circular(QjRadius.md),
        onTap: () async {
          final now = DateTime.now();
          final d = await pickDay(context, _v.startsOn, first: DateTime(now.year, now.month, now.day), last: DateTime(now.year + 1, now.month, now.day));
          if (d != null) {
            setState(() => _v.startsOn = d);
            _fixed('startsOn');
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: _seek ? 'Free to start from (optional)' : 'Work starts on (optional)',
            errorText: _errors['startsOn'],
            suffixIcon: _v.startsOn == null
                ? const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.cal, size: 18))
                : IconButton(tooltip: 'Clear the date', onPressed: () => setState(() => _v.startsOn = null), icon: const QjIcon(QjIcons.x, size: 16)),
          ),
          child: Text(_v.startsOn ?? 'Pick a date'),
        ),
      ),
      const SizedBox(height: 8),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: _v.urgent,
        onChanged: (on) => setState(() => _v.urgent = on),
        secondary: QjIcon(QjIcons.zap, size: 18, color: context.qj.ink2),
        title: Text('Urgent: ${_seek ? 'I can start at once' : 'I need someone today or tomorrow'}', style: context.text.bodyMedium),
      ),
      const SizedBox(height: 8),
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
          hintText: _seek ? 'Your experience, the areas you can work in, when you are free…' : 'What the work is, timing, pay day, what you provide (meals, stay)…',
          helperText:
              "${_v.description.trim().length < l.descriptionMin ? 'At least ${l.descriptionMin} characters. ' : ''}Don't add phone numbers: people reach you safely through the Call and WhatsApp buttons.",
          helperMaxLines: 3,
          errorText: _errors['description'],
        ),
      ),
    ];
  }

  String get _currency => _job?.card.pay.currency ?? ref.watch(localJobCurrencyProvider).value ?? 'INR';

  String _payPreview(EnumRegistry enums) {
    final min = num.tryParse(_v.payMin.replaceAll(RegExp(r'[,\s]'), ''));
    final max = num.tryParse(_v.payMax.replaceAll(RegExp(r'[,\s]'), ''));
    return payText(LocalJobPay(min: min, max: max, period: _v.payPeriod, currency: _currency), enums);
  }

  List<Widget> _pay(EnumRegistry enums) {
    final repo = ref.read(myLocalJobsRepositoryProvider);
    final symbol = Fmt.currencySymbol(_currency).trim();
    Widget money(TextEditingController c, String key, String label) => TextField(
      controller: c,
      keyboardType: TextInputType.number,
      onChanged: (t) {
        setState(() => key == 'payMin' ? _v.payMin = t : _v.payMax = t);
        _fixed(key);
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: '0',
        prefixIcon: Padding(padding: const EdgeInsets.fromLTRB(14, 14, 6, 14), child: Text(symbol)),
        prefixIconConstraints: const BoxConstraints(minWidth: 0),
        errorText: _errors[key],
        errorMaxLines: 2,
      ),
    );
    return [
      ChipGroup(
        label: _seek ? 'Pay you expect' : 'Pay',
        children: [
          for (final o in enums.options(Enums.localJobPayPeriod))
            choiceChip(context, o.label, _v.payPeriod == o.value, () {
              setState(() => _v.payPeriod = o.value);
              _fixed('payMin');
            }),
        ],
      ),
      const SizedBox(height: 16),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: money(_payMin, 'payMin', 'From')),
          const SizedBox(width: 12),
          Expanded(child: money(_payMax, 'payMax', 'Up to (optional)')),
        ],
      ),
      const SizedBox(height: 8),
      Text(
        '${_payPreview(enums)}. Leave both empty for "pay on discussion"${_seek ? '' : ', but posts with clear pay get more calls'}.',
        style: context.text.bodySmall,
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
      _Note(icon: QjIcons.shield, text: 'People see the area, never your exact address. Your number stays hidden until a signed-in person taps Call.'),
    ];
  }

  List<Widget> _review(EnumRegistry enums) {
    final s = ref.watch(settingsProvider);
    final me = ref.watch(sessionProvider).value;
    final fields = _fields ?? const <CategoryField>[];
    final category = widget.categories.where((c) => c.id == _v.categoryId).firstOrNull;
    String shown(CategoryField f, Object? v) {
      String label(Object? x) => f.options.where((o) => o.value == x).firstOrNull?.label ?? '$x';
      if (v is List) return v.map(label).join(', ');
      if (v is bool) return v ? 'Yes' : 'No';
      if (v is Map) return [v['min'], v['max']].where((x) => x != null && '$x'.isNotEmpty).join(' – ');
      return '${label(v)}${f.unit != null && f.unit!.isNotEmpty ? ' ${f.unit}' : ''}';
    }

    final rows = <(String, String)>[
      ('Posting', enums.label(Enums.localJobPostType, _v.postType)),
      ('Kind of work', category?.name ?? ''),
      ('Title', _v.title.trim()),
      (_seek ? 'Name' : 'Employer', _v.posterName.trim()),
      ('Pay', _payPreview(enums)),
      ('Place', [_locality?.name, _city?.name].whereType<String>().join(', ')),
      ('Timing', _v.shifts.map((x) => enums.label(Enums.localJobShift, x)).join(', ')),
      (_seek ? 'Workers' : 'Openings', _v.vacancies),
      if (_v.startsOn != null) ('Starts', _v.startsOn!),
      if (_v.urgent) ('Urgent', 'Yes'),
      for (final f in fields)
        if (_v.attributes[f.key] case final v? when !(v is String && v.isEmpty) && !(v is List && v.isEmpty)) (f.label, shown(f, v)),
      ('Description', _v.description.trim()),
    ];
    return [
      if (me != null && me.phone == null) const _NoPhoneNote(),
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
      if (!_editing) ...[
        const SizedBox(height: 12),
        _Note(
          icon: QjIcons.info,
          text:
              'You can post ${s.localJobFreePosts} jobs free every ${s.localJobFreePostsDays} days. '
              '${s.localJobAutoPublish ? 'Most posts go live at once; some are checked first.' : 'Our team checks every post first, usually within 30 minutes.'}',
        ),
      ],
    ];
  }
}

class _Spin extends StatelessWidget {
  const _Spin({this.light = false});
  final bool light;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 16,
    child: CircularProgressIndicator(strokeWidth: 2, color: light ? Colors.white : null),
  );
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});
  final String icon, text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(padding: const EdgeInsets.only(top: 2), child: QjIcon(icon, size: 16, color: context.qj.ink3)),
      const SizedBox(width: 8),
      Expanded(child: Text(text, style: context.text.bodySmall)),
    ],
  );
}

/// The box at the top of the form for a problem with no field: the free-post limit, a ban, no phone number.
class _FormAlert extends StatelessWidget {
  const _FormAlert({required this.message, this.limitHit = false, this.title, this.action});
  final String message;
  final bool limitHit;
  final String? title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: context.qj.rose50, borderRadius: BorderRadius.circular(QjRadius.md)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QjIcon(QjIcons.alert, size: 18, color: context.qj.rose),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title ?? (limitHit ? 'You have used your free posts' : 'Please check your post'), style: context.text.titleSmall?.copyWith(color: context.qj.rose)),
                const SizedBox(height: 2),
                Text(message, style: context.text.bodyMedium),
                if (limitHit) TextButton(onPressed: () => context.go('/local-jobs/my'), child: const Text('Go to my posts')),
                ?action,
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Posts go out only with a mobile number on the account (workers call it), as NoPhoneNote on the web.
class _NoPhoneNote extends StatelessWidget {
  const _NoPhoneNote();

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: context.qj.marigold50, borderRadius: BorderRadius.circular(QjRadius.md)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add a mobile number to your account first', style: context.text.titleSmall),
        const SizedBox(height: 2),
        Text(
          'Workers call you on it. You can fill the form and save a draft now, then send it once your number is added.',
          style: context.text.bodyMedium,
        ),
        TextButton(onPressed: () => context.push('/account/contact'), child: const Text('Add your number')),
      ],
    ),
  );
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.selected, required this.onTap});
  final LocalJobCategory category;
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
                QjIcon(categoryIcon(category.icon), size: 20, color: selected ? c.cobalt : c.ink2),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(category.name, style: context.text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                      if (category.hindiName != null) Text(category.hindiName!, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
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

/// After saving: what happens next, and where to go (PostDone on the web).
class _PostDone extends StatelessWidget {
  const _PostDone({required this.job, required this.edited, required this.onAgain});
  final MyLocalJob job;
  final bool edited;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final live = job.status == 'active';
    final draft = job.status == 'draft';
    final title = job.card.title;
    final head = draft
        ? 'Saved as a draft'
        : live
        ? (edited ? 'Your changes are live' : 'Your job is live')
        : (edited ? 'Your changes are in review' : 'Job sent for review');
    final text = draft
        ? '"$title" is saved. Send it from My posts when you are ready.'
        : live
        ? '"$title" is live. People nearby can call or WhatsApp you now.'
        : '"$title" goes live after a quick check, usually within 30 minutes.';
    final steps = [
      ('Sent', 'Just now', true),
      ('Quick check by our team', live ? 'Passed' : (draft ? 'After you send it' : 'About 30 minutes'), live),
      ('Live: people can call you', live ? 'Now' : 'We will let you know', live),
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
                    leading: QjIcon(ok || b == 'Sent' ? QjIcons.checkCircle : QjIcons.clock, size: 20, color: ok || b == 'Sent' ? c.mint : c.ink3),
                    title: Text(b, style: context.text.titleSmall),
                    subtitle: Text(s),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () => context.go(Uri(path: '/local-jobs/my', queryParameters: live ? null : {'status': job.status}).toString()),
          child: Text(live || draft ? 'My posts' : 'See posts in review'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: () => context.push(localJobPath(job.card.slug)), child: Text(live ? 'See your post' : 'Preview your post')),
        if (!edited) ...[const SizedBox(height: 8), TextButton(onPressed: onAgain, child: const Text('Post another job'))],
      ],
    );
  }
}
