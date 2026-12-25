import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/config/shared_consts.g.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/validators.dart';
import '../../l10n/l10n.dart';
import '../local_jobs/local_job_form_parts.dart' show ChipGroup, FieldErrorText, PlaceField, choiceChip;
import '../local_jobs/my_local_jobs_repository.dart' show Place, myLocalJobsRepositoryProvider;
import 'career_repository.dart';

/// One step of the career checklist (CAREER_STEPS in shared): icon and words.
({String icon, String label}) careerStepInfo(AppLocalizations l, String step) => switch (step) {
  'resume' => (icon: QjIcons.file, label: l.cpStepResume),
  'skills' => (icon: QjIcons.star, label: l.cpStepSkills),
  'experience' => (icon: QjIcons.brief, label: l.cpStepExperience),
  'education' => (icon: QjIcons.grad, label: l.cpStepEducation),
  'preference' => (icon: QjIcons.target, label: l.cpStepPreference),
  'salary' => (icon: QjIcons.rupee, label: l.cpStepSalary),
  'notice' => (icon: QjIcons.cal, label: l.cpStepNotice),
  // a step added by a newer API
  _ => (icon: QjIcons.user, label: l.cpFinish),
};

/// "2024-06" as "Jun 2024".
String monthText(String month) {
  final parts = month.split('-');
  final m = parts.length == 2 ? int.tryParse(parts[1]) : null;
  if (m == null || m < 1 || m > 12) return month;
  return '${appL10n.fmtMonths.split(',')[m - 1]} ${parts[0]}';
}

String _thisMonth() {
  final now = DateTime.now();
  return '${now.year}-${now.month.toString().padLeft(2, '0')}';
}

/// Opens one of the add/edit sheets below.
Future<void> openCareerSheet(BuildContext context, Widget sheet) =>
    showModalBottomSheet<void>(context: context, isScrollControlled: true, showDragHandle: true, builder: (_) => sheet);

/// The frame and save step every career sheet shares: on success the whole new profile goes on screen and the sheet
/// closes; an API error stays on the sheet, by field.
mixin _CareerSheet<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  final form = GlobalKey<FormState>();
  var busy = false;
  ApiException? error;

  /// The fields this sheet shows errors for; any other error goes at the top.
  Set<String> get fields;

  String? get topError => error == null || error!.fieldErrors.keys.any(fields.contains) ? null : error!.formMessage;

  Future<void> send(Future<Career> Function(CareerRepository repo) call) async {
    setState(() => error = null);
    if (!form.currentState!.validate()) return;
    setState(() => busy = true);
    try {
      final career = await call(ref.read(careerRepositoryProvider));
      ref.read(careerProvider.notifier).show(career);
      if (!mounted) return;
      showMessage(context, context.l10n.cpSaved);
      Navigator.pop(context);
    } on ApiException catch (e) {
      if (mounted) setState(() => error = e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget frame(String title, List<Widget> children, {required VoidCallback onSave}) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Form(
        key: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(header: true, child: Text(title, style: context.text.titleLarge)),
            const SizedBox(height: 16),
            FormErrorBanner(topError),
            ...children,
            const SizedBox(height: 20),
            BusyButton(label: context.l10n.commonSave, busyLabel: context.l10n.accSaving, busy: busy, onPressed: onSave),
          ],
        ),
      ),
    ),
  );
}

/// A month as two dropdowns (month, year). Sends "YYYY-MM" once both are picked, else null.
class MonthField extends StatefulWidget {
  const MonthField({super.key, required this.label, required this.value, required this.onChanged, this.error});
  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String? error;

  @override
  State<MonthField> createState() => _MonthFieldState();
}

class _MonthFieldState extends State<MonthField> {
  late int? _month = widget.value == null ? null : int.tryParse(widget.value!.split('-').last);
  late int? _year = widget.value == null ? null : int.tryParse(widget.value!.split('-').first);

  void _changed() =>
      widget.onChanged(_month == null || _year == null ? null : '${_year.toString().padLeft(4, '0')}-${_month.toString().padLeft(2, '0')}');

  @override
  Widget build(BuildContext context) {
    final months = context.l10n.fmtMonths.split(',');
    final thisYear = DateTime.now().year;
    return Semantics(
      container: true,
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label, style: context.text.titleSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: _month,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: context.l10n.cpMonth),
                  items: [for (var m = 1; m <= 12; m++) DropdownMenuItem(value: m, child: Text(months[m - 1]))],
                  onChanged: (m) {
                    _month = m;
                    _changed();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: _year,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: context.l10n.cpYear),
                  // the oldest year educationSchema takes, and none in the future: work cannot start later than now
                  items: [for (var y = thisYear; y >= 1950; y--) DropdownMenuItem(value: y, child: Text('$y'))],
                  onChanged: (y) {
                    _year = y;
                    _changed();
                  },
                ),
              ),
            ],
          ),
          FieldErrorText(widget.error),
        ],
      ),
    );
  }
}

/// Add or change one work experience (experienceSchema in shared).
class ExperienceSheet extends ConsumerStatefulWidget {
  const ExperienceSheet({super.key, this.entry});
  final CareerExperience? entry;

  @override
  ConsumerState<ExperienceSheet> createState() => _ExperienceSheetState();
}

class _ExperienceSheetState extends ConsumerState<ExperienceSheet> with _CareerSheet {
  late final _title = TextEditingController(text: widget.entry?.title);
  late final _company = TextEditingController(text: widget.entry?.company);
  late final _description = TextEditingController(text: widget.entry?.description);
  late String? _start = widget.entry?.startMonth;
  late String? _end = widget.entry?.endMonth;
  late bool _current = widget.entry?.current ?? false;

  /// Month problems found here, before asking the API.
  String? _startProblem, _endProblem;

  @override
  Set<String> get fields => const {'title', 'company', 'startMonth', 'endMonth', 'current', 'description'};

  @override
  void dispose() {
    _title.dispose();
    _company.dispose();
    _description.dispose();
    super.dispose();
  }

  /// The month rules of experienceSchema; "YYYY-MM" strings compare in order.
  bool _checkMonths() {
    final l = context.l10n;
    final now = _thisMonth();
    final start = _start;
    final end = _end;
    setState(() {
      _startProblem = start == null ? l.cpPickMonth : (start.compareTo(now) > 0 ? l.cpStartFuture : null);
      _endProblem = _current
          ? null
          : end == null
          ? l.cpEndMissing
          : start != null && end.compareTo(start) < 0
          ? l.cpEndBeforeStart
          : end.compareTo(now) > 0
          ? l.cpEndFuture
          : null;
    });
    return _startProblem == null && _endProblem == null;
  }

  Future<void> _save() async {
    final monthsOk = _checkMonths();
    if (!monthsOk) {
      form.currentState!.validate();
      return;
    }
    await send(
      (repo) => repo.save('experiences', id: widget.entry?.id, {
        'title': Validators.collapse(_title.text),
        'company': Validators.collapse(_company.text),
        'startMonth': _start,
        // "" clears, as the web's form sends an empty field
        'endMonth': _current ? '' : _end,
        'current': _current,
        'description': _description.text.trim(),
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final textMax = ref.watch(settingsProvider).careerTextMax;
    return frame(widget.entry == null ? l.cpAddExperience : l.cpEditExperience, onSave: _save, [
      TextFormField(
        controller: _title,
        textCapitalization: TextCapitalization.sentences,
        inputFormatters: [LengthLimitingTextInputFormatter(FieldMax.careerTitle)],
        validator: (v) => Validators.text(v, l.cpValJobTitle, max: FieldMax.careerTitle),
        decoration: InputDecoration(labelText: '${l.cpJobTitle} *', hintText: l.cpJobTitleHint, errorText: error?.fieldError('title')),
      ),
      const SizedBox(height: 16),
      TextFormField(
        controller: _company,
        textCapitalization: TextCapitalization.words,
        inputFormatters: [LengthLimitingTextInputFormatter(FieldMax.businessName)],
        validator: (v) => Validators.text(v, l.cpValCompany, max: FieldMax.businessName),
        decoration: InputDecoration(labelText: '${l.cpCompany} *', errorText: error?.fieldError('company')),
      ),
      const SizedBox(height: 16),
      MonthField(
        label: '${l.cpStarted} *',
        value: _start,
        error: _startProblem ?? error?.fieldError('startMonth'),
        onChanged: (v) => setState(() => _start = v),
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l.cpWorkHereNow),
        value: _current,
        onChanged: (v) => setState(() {
          _current = v;
          _endProblem = null;
        }),
      ),
      if (!_current) ...[
        MonthField(
          label: '${l.cpLeft} *',
          value: _end,
          error: _endProblem ?? error?.fieldError('endMonth'),
          onChanged: (v) => setState(() => _end = v),
        ),
        const SizedBox(height: 16),
      ],
      TextFormField(
        controller: _description,
        minLines: 3,
        maxLines: 6,
        maxLength: textMax,
        // the counter shows past the limit too, so the validator's message explains it
        maxLengthEnforcement: MaxLengthEnforcement.none,
        validator: (v) => (v ?? '').trim().isEmpty ? null : Validators.text(v, l.cpValWhatYouDid, max: textMax),
        decoration: InputDecoration(
          labelText: l.cpWhatYouDid,
          hintText: l.cpWhatYouDidHint,
          alignLabelWithHint: true,
          errorText: error?.fieldError('description'),
        ),
      ),
    ]);
  }
}

/// Add or change one education entry (educationSchema in shared).
class EducationSheet extends ConsumerStatefulWidget {
  const EducationSheet({super.key, this.entry});
  final CareerEducation? entry;

  @override
  ConsumerState<EducationSheet> createState() => _EducationSheetState();
}

class _EducationSheetState extends ConsumerState<EducationSheet> with _CareerSheet {
  late String? _level = widget.entry?.level;
  late final _course = TextEditingController(text: widget.entry?.course);
  late final _institution = TextEditingController(text: widget.entry?.institution);
  late final _year = TextEditingController(text: widget.entry?.endYear?.toString());

  @override
  Set<String> get fields => const {'level', 'course', 'institution', 'endYear'};

  @override
  void dispose() {
    _course.dispose();
    _institution.dispose();
    _year.dispose();
    super.dispose();
  }

  String? _checkYear(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return null;
    final y = int.tryParse(v);
    if (y == null) return context.l10n.cpYearBad;
    if (y < 1950) return context.l10n.cpYearTooOld;
    // still studying: up to a few years ahead, as educationSchema allows
    if (y > DateTime.now().year + 6) return context.l10n.cpYearTooFar;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final levels = ref.watch(enumsProvider).options(Enums.education).where((o) => o.value != 'any');
    return frame(
      widget.entry == null ? l.cpAddEducation : l.cpEditEducation,
      onSave: () => send(
        (repo) => repo.save('education', id: widget.entry?.id, {
          'level': _level,
          'course': Validators.collapse(_course.text),
          'institution': Validators.collapse(_institution.text),
          'endYear': _year.text.trim(),
        }),
      ),
      [
        DropdownButtonFormField<String>(
          initialValue: _level,
          isExpanded: true,
          decoration: InputDecoration(labelText: '${l.cpLevel} *', errorText: error?.fieldError('level')),
          items: [for (final o in levels) DropdownMenuItem(value: o.value, child: Text(o.label))],
          validator: (v) => v == null ? l.cpPickLevel : null,
          onChanged: (v) => setState(() => _level = v),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _course,
          inputFormatters: [LengthLimitingTextInputFormatter(FieldMax.careerTitle)],
          validator: (v) => (v ?? '').trim().isEmpty ? null : Validators.text(v, l.cpValCourse, max: FieldMax.careerTitle),
          decoration: InputDecoration(labelText: l.cpCourse, hintText: l.cpCourseHint, errorText: error?.fieldError('course')),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _institution,
          textCapitalization: TextCapitalization.words,
          inputFormatters: [LengthLimitingTextInputFormatter(FieldMax.businessName)],
          validator: (v) => Validators.text(v, l.cpValInstitution, max: FieldMax.businessName),
          decoration: InputDecoration(labelText: '${l.cpInstitution} *', errorText: error?.fieldError('institution')),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _year,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
          validator: _checkYear,
          decoration: InputDecoration(labelText: l.cpEndYear, helperText: l.cpEndYearHelp, errorText: error?.fieldError('endYear')),
        ),
      ],
    );
  }
}

/// Add or change one job preference (preferenceSchema in shared).
class PreferenceSheet extends ConsumerStatefulWidget {
  const PreferenceSheet({super.key, this.entry});
  final CareerPreference? entry;

  @override
  ConsumerState<PreferenceSheet> createState() => _PreferenceSheetState();
}

class _PreferenceSheetState extends ConsumerState<PreferenceSheet> with _CareerSheet {
  late final _title = TextEditingController(text: widget.entry?.title);
  late String? _type = widget.entry?.employmentType;
  late String? _mode = widget.entry?.workMode;
  late Place? _city = switch (widget.entry?.city) {
    final c? => Place(c.id, c.name),
    null => null,
  };
  late bool _active = widget.entry?.active ?? true;

  @override
  Set<String> get fields => const {'title', 'employmentType', 'workMode', 'cityId', 'active'};

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    // tapping the picked chip again clears it: both are optional
    List<Widget> chips(String name, String? picked, ValueChanged<String?> pick) => [
      for (final o in enums.options(name)) choiceChip(context, o.label, picked == o.value, () => pick(picked == o.value ? null : o.value)),
    ];
    return frame(
      widget.entry == null ? l.cpAddPreference : l.cpEditPreference,
      onSave: () =>
          send((repo) => repo.save('preferences', id: widget.entry?.id, preferenceBody(_title.text, _type, _mode, _city?.id, _active))),
      [
        TextFormField(
          controller: _title,
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [LengthLimitingTextInputFormatter(FieldMax.careerTitle)],
          validator: (v) => Validators.text(v, l.cpValWantedJob, max: FieldMax.careerTitle),
          decoration: InputDecoration(labelText: '${l.cpWantedJob} *', hintText: l.cpWantedJobHint, errorText: error?.fieldError('title')),
        ),
        const SizedBox(height: 16),
        ChipGroup(
          label: l.jobsJobType,
          error: error?.fieldError('employmentType'),
          children: chips(Enums.employmentType, _type, (v) => setState(() => _type = v)),
        ),
        const SizedBox(height: 16),
        ChipGroup(
          label: l.jobsWorkMode,
          error: error?.fieldError('workMode'),
          children: chips(Enums.workMode, _mode, (v) => setState(() => _mode = v)),
        ),
        const SizedBox(height: 16),
        PlaceField(
          label: l.accCity,
          placeholder: l.accTypeYourCity,
          value: _city,
          error: error?.fieldError('cityId'),
          search: (q) => ref.read(myLocalJobsRepositoryProvider).cities(q),
          onPick: (p) => setState(() => _city = p),
        ),
        if (_city != null)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(onPressed: () => setState(() => _city = null), child: Text(l.cpAnyCity)),
          ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.cpPreferenceActive),
          value: _active,
          onChanged: (v) => setState(() => _active = v),
        ),
      ],
    );
  }
}

/// The body of a preference write; "" clears an optional field.
Map<String, Object?> preferenceBody(String title, String? type, String? mode, int? cityId, bool active) => {
  'title': Validators.collapse(title),
  'employmentType': type ?? '',
  'workMode': mode ?? '',
  'cityId': cityId ?? '',
  'active': active,
};
