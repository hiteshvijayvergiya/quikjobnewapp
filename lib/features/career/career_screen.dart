import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_repository.dart' show preferencesProvider;
import '../account/account_widgets.dart';
import '../account/profile_nudge.dart' show ProfileRing;
import '../auth/session.dart';
import '../local_jobs/local_job_form_parts.dart' show ChipGroup, choiceChip, pickPlace, Spin;
import '../local_jobs/my_local_jobs_repository.dart' show Place;
import '../media/media_repository.dart';
import 'career_forms.dart';
import 'career_repository.dart';

/// The seeker's career profile (web `/employee/profile`): resume, skills, work, education, what they want, pay and
/// notice, and whether employers may find it. Each part saves on its own and the API answers with the whole profile.
class CareerScreen extends ConsumerWidget {
  const CareerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seeker = ref.watch(sessionProvider).value?.isSeeker ?? false;
    return AccountPage(
      title: context.l10n.cpTitle,
      icon: 'resume',
      body: !seeker
          // the career routes are for job seekers only (403 for others)
          ? EmptyState(icon: QjIcons.user, title: context.l10n.cpForSeekers, message: context.l10n.cpForSeekersBody)
          : KeepData(
              value: ref.watch(careerProvider),
              onRetry: () => ref.invalidate(careerProvider),
              data: (c) => ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  CareerCompletenessCard(c.completeness),
                  const SizedBox(height: 16),
                  _ResumeSection(c.resume),
                  _SkillsSection(c.skills),
                  _ExperienceSection(c),
                  _EducationSection(c.education),
                  _PreferencesSection(c.preferences),
                  // keyed by the saved values, so a save elsewhere does not drop what is being typed here
                  _PayNoticeSection(key: ValueKey(('pay', c.expectedSalary, c.noticePeriod)), career: c),
                  _VisibilitySection(c.visibleToEmployers),
                ],
              ),
            ),
    );
  }
}

/// How complete the career profile is, with the steps still to do (dashboard and profile page alike).
class CareerCompletenessCard extends StatelessWidget {
  const CareerCompletenessCard(this.completeness, {super.key, this.onOpen});
  final CareerCompleteness completeness;

  /// Set on the dashboard: the whole card opens the profile.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final done = completeness.missing.isEmpty;
    return InkCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ProfileRing(completeness.percent),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.cpPercent(completeness.percent), style: context.text.titleLarge?.copyWith(color: QjTokensLight.white)),
                    const SizedBox(height: 2),
                    Text(done ? l.cpCompleteBody : l.cpIncompleteBody, style: context.text.bodyMedium?.copyWith(color: QjTokensDark.ink2)),
                  ],
                ),
              ),
            ],
          ),
          if (!done) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final step in completeness.missing)
                  Builder(
                    builder: (context) {
                      final s = careerStepInfo(l, step);
                      return Tag(s.label, icon: s.icon, tone: TagTone.warn);
                    },
                  ),
              ],
            ),
          ],
          if (onOpen != null) ...[
            const SizedBox(height: 14),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilledButton(onPressed: onOpen, child: Text(done ? l.cpEditProfile : l.cpCompleteProfile)),
            ),
          ],
        ],
      ),
    );
  }
}

/// Saves one change to the profile and puts the answer on screen; an error shows as a message.
Future<bool> _write(BuildContext context, WidgetRef ref, Future<Career> Function(CareerRepository repo) call) async {
  try {
    final career = await call(ref.read(careerRepositoryProvider));
    ref.read(careerProvider.notifier).show(career);
    return true;
  } on ApiException catch (e) {
    if (context.mounted) showMessage(context, e.formMessage);
    return false;
  }
}

String _fileSize(int bytes) => bytes >= 1024 * 1024 ? '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB' : '${(bytes / 1024).ceil()} KB';

class _ResumeSection extends ConsumerStatefulWidget {
  const _ResumeSection(this.resume);
  final CareerResume? resume;

  @override
  ConsumerState<_ResumeSection> createState() => _ResumeSectionState();
}

class _ResumeSectionState extends ConsumerState<_ResumeSection> {
  var _busy = false;
  String? _problem;

  /// Picking a file uploads it (purpose resume) and keeps it on the profile, replacing the one before.
  Future<void> _upload() async {
    final picked = await pickResumeFile(ref.read(settingsProvider), context.l10n);
    if (!mounted) return;
    final file = picked.file;
    if (file == null) return setState(() => _problem = picked.problem);
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      final bytes = await file.read();
      final id = await ref.read(mediaRepositoryProvider).upload(purpose: 'resume', fileName: file.name, bytes: bytes, mime: file.mime);
      final career = await ref.read(careerRepositoryProvider).setResume(id);
      ref.read(careerProvider.notifier).show(career);
      if (mounted) showMessage(context, context.l10n.cpResumeSaved);
    } on ApiException catch (e) {
      if (mounted) setState(() => _problem = e.fieldError('mediaId') ?? e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final yes = await confirmAction(context, title: l.cpResumeDeleteQ, text: l.cpResumeDeleteBody, ok: l.commonDelete, danger: true);
    if (!yes || !mounted) return;
    setState(() => _busy = true);
    final ok = await _write(context, ref, (repo) => repo.removeResume());
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) showMessage(context, l.cpResumeDeleted);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final r = widget.resume;
    return SettingsSection(
      title: l.cpResume,
      icon: QjIcons.file,
      children: [
        if (r == null)
          Text(l.cpResumeNone, style: context.text.bodyMedium)
        else
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: QjIcon(QjIcons.file, size: 22, color: context.qj.cobalt),
            title: Text(r.fileName, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text([_fileSize(r.sizeBytes), if (r.uploadedAt != null) Fmt.date(r.uploadedAt!)].join(' · ')),
          ),
        const SizedBox(height: 8),
        Text(l.cpResumeRules(s.resumeTypes.join(', '), s.resumeMaxMb), style: context.text.bodySmall),
        if (_problem != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Semantics(
              liveRegion: true,
              child: Text(_problem!, style: context.text.bodySmall?.copyWith(color: context.qj.roseInk)),
            ),
          ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _busy ? null : _upload,
              icon: _busy ? const Spin() : const QjIcon(QjIcons.upload, size: 18),
              label: Text(r == null ? l.cpUploadResume : l.cpResumeReplace),
            ),
            if (r != null)
              TextButton.icon(
                onPressed: _busy ? null : _delete,
                icon: QjIcon(QjIcons.trash, size: 16, color: context.qj.rose),
                label: Text(l.commonDelete, style: TextStyle(color: context.qj.roseInk)),
              ),
          ],
        ),
      ],
    );
  }
}

class _SkillsSection extends ConsumerStatefulWidget {
  const _SkillsSection(this.skills);
  final List<Skill> skills;

  @override
  ConsumerState<_SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends ConsumerState<_SkillsSection> {
  var _busy = false;

  /// Skills are saved as the whole ordered list.
  Future<void> _save(List<int> ids) async {
    setState(() => _busy = true);
    await _write(context, ref, (repo) => repo.update({'skillIds': ids}));
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _add() async {
    final l = context.l10n;
    final repo = ref.read(careerRepositoryProvider);
    final picked = await pickPlace(
      context,
      title: l.cpAddSkill,
      placeholder: l.cpSkillSearch,
      icon: QjIcons.star,
      search: (q) async => [for (final s in await repo.skills(q)) Place(s.id, s.name)],
    );
    if (picked == null || !mounted || widget.skills.any((s) => s.id == picked.id)) return;
    await _save([...widget.skills.map((s) => s.id), picked.id]);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final max = ref.watch(settingsProvider).careerSkillsMax;
    final full = widget.skills.length >= max;
    return SettingsSection(
      title: l.cpSkills,
      icon: QjIcons.star,
      children: [
        Text(l.cpSkillsCount(widget.skills.length, max), style: context.text.bodySmall),
        const SizedBox(height: 10),
        if (widget.skills.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in widget.skills)
                InputChip(
                  label: Text(s.name),
                  onDeleted: _busy
                      ? null
                      : () => _save([
                          for (final o in widget.skills)
                            if (o.id != s.id) o.id,
                        ]),
                  deleteButtonTooltipMessage: l.cpRemoveSkill(s.name),
                ),
            ],
          ),
        const SizedBox(height: 10),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            onPressed: _busy || full ? null : _add,
            icon: _busy ? const Spin() : const QjIcon(QjIcons.plus, size: 18),
            label: Text(full ? l.cpSkillsFull : l.cpAddSkill),
          ),
        ),
      ],
    );
  }
}

/// A list entry with edit on tap and a delete button that asks first.
class _EntryTile extends ConsumerWidget {
  const _EntryTile({required this.title, required this.subtitle, required this.onEdit, required this.onDelete, this.trailing});
  final String title, subtitle;
  final VoidCallback onEdit;
  final Future<void> Function() onDelete;
  final Widget? trailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(title, style: context.text.titleSmall),
    subtitle: subtitle.isEmpty ? null : Text(subtitle),
    onTap: onEdit,
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ?trailing,
        IconButton(
          tooltip: context.l10n.commonDelete,
          onPressed: onDelete,
          icon: QjIcon(QjIcons.trash, size: 18, color: context.qj.rose),
        ),
      ],
    ),
  );
}

/// Asks, then deletes one entry of [part].
Future<void> _deleteEntry(BuildContext context, WidgetRef ref, String part, int id, String name) async {
  final l = context.l10n;
  final yes = await confirmAction(context, title: l.cpDeleteQ(name), text: l.cpDeleteBody, ok: l.commonDelete, danger: true);
  if (!yes || !context.mounted) return;
  if (await _write(context, ref, (repo) => repo.remove(part, id)) && context.mounted) showMessage(context, l.cpDeleted);
}

/// The add button under a list, or the reached-limit note in its place.
Widget _addButton(BuildContext context, {required String label, required bool full, required int max, required VoidCallback onAdd}) =>
    Align(
      alignment: AlignmentDirectional.centerStart,
      child: full
          ? Text(context.l10n.cpListFull(max), style: context.text.bodySmall)
          : OutlinedButton.icon(onPressed: onAdd, icon: const QjIcon(QjIcons.plus, size: 18), label: Text(label)),
    );

class _ExperienceSection extends ConsumerStatefulWidget {
  const _ExperienceSection(this.career);
  final Career career;

  @override
  ConsumerState<_ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends ConsumerState<_ExperienceSection> {
  var _busy = false;

  Future<void> _fresher(bool v) async {
    setState(() => _busy = true);
    await _write(context, ref, (repo) => repo.update({'fresher': v}));
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = widget.career;
    final max = ref.watch(settingsProvider).careerExperiencesMax;
    return SettingsSection(
      title: l.cpExperience,
      icon: QjIcons.brief,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.cpFresher),
          subtitle: Text(l.cpFresherHelp),
          value: c.fresher,
          onChanged: _busy ? null : _fresher,
        ),
        for (final e in c.experiences)
          _EntryTile(
            title: e.title,
            subtitle: [
              e.company,
              '${monthText(e.startMonth)} – ${e.current || e.endMonth == null ? l.cpPresent : monthText(e.endMonth!)}',
            ].join(' · '),
            onEdit: () => openCareerSheet(context, ExperienceSheet(entry: e)),
            onDelete: () => _deleteEntry(context, ref, 'experiences', e.id, e.title),
          ),
        const SizedBox(height: 8),
        _addButton(
          context,
          label: l.cpAddExperience,
          full: c.experiences.length >= max,
          max: max,
          onAdd: () => openCareerSheet(context, const ExperienceSheet()),
        ),
      ],
    );
  }
}

class _EducationSection extends ConsumerWidget {
  const _EducationSection(this.education);
  final List<CareerEducation> education;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    final max = ref.watch(settingsProvider).careerEducationMax;
    return SettingsSection(
      title: l.cpEducation,
      icon: QjIcons.grad,
      children: [
        if (education.isEmpty) Text(l.cpEducationNone, style: context.text.bodyMedium),
        for (final e in education)
          _EntryTile(
            title: e.course ?? enums.label(Enums.education, e.level),
            subtitle: [
              if (e.course != null) enums.label(Enums.education, e.level),
              e.institution,
              e.endYear == null ? l.cpStudying : '${e.endYear}',
            ].join(' · '),
            onEdit: () => openCareerSheet(context, EducationSheet(entry: e)),
            onDelete: () => _deleteEntry(context, ref, 'education', e.id, e.institution),
          ),
        const SizedBox(height: 8),
        _addButton(
          context,
          label: l.cpAddEducation,
          full: education.length >= max,
          max: max,
          onAdd: () => openCareerSheet(context, const EducationSheet()),
        ),
      ],
    );
  }
}

class _PreferencesSection extends ConsumerWidget {
  const _PreferencesSection(this.preferences);
  final List<CareerPreference> preferences;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    final max = ref.watch(settingsProvider).careerPreferencesMax;
    return SettingsSection(
      title: l.cpPreferences,
      icon: QjIcons.target,
      children: [
        Text(l.cpPreferencesIntro(max), style: context.text.bodySmall),
        for (final p in preferences)
          _EntryTile(
            title: p.title,
            subtitle: [
              if (p.employmentType != null) enums.label(Enums.employmentType, p.employmentType),
              if (p.workMode != null) enums.label(Enums.workMode, p.workMode),
              p.city?.name ?? l.cpAnyCity,
            ].join(' · '),
            onEdit: () => openCareerSheet(context, PreferenceSheet(entry: p)),
            onDelete: () => _deleteEntry(context, ref, 'preferences', p.id, p.title),
            trailing: Switch(
              value: p.active,
              onChanged: (v) => _write(
                context,
                ref,
                (repo) => repo.save('preferences', id: p.id, preferenceBody(p.title, p.employmentType, p.workMode, p.city?.id, v)),
              ),
            ),
          ),
        const SizedBox(height: 8),
        _addButton(
          context,
          label: l.cpAddPreference,
          full: preferences.length >= max,
          max: max,
          onAdd: () => openCareerSheet(context, const PreferenceSheet()),
        ),
      ],
    );
  }
}

/// Expected monthly pay and notice period, saved together.
class _PayNoticeSection extends ConsumerStatefulWidget {
  const _PayNoticeSection({super.key, required this.career});
  final Career career;

  @override
  ConsumerState<_PayNoticeSection> createState() => _PayNoticeSectionState();
}

class _PayNoticeSectionState extends ConsumerState<_PayNoticeSection> {
  final _form = GlobalKey<FormState>();
  late final _salary = TextEditingController(text: widget.career.expectedSalary?.toString());
  late String? _notice = widget.career.noticePeriod;
  var _busy = false;
  ApiException? _error;

  @override
  void dispose() {
    _salary.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final text = _salary.text.trim();
      final career = await ref
          .read(careerRepositoryProvider)
          // "" clears either one
          .update({'expectedSalary': text.isEmpty ? '' : int.parse(text), 'noticePeriod': _notice ?? ''});
      ref.read(careerProvider.notifier).show(career);
      if (mounted) showMessage(context, context.l10n.cpSaved);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    final top = _error == null || _error!.fieldErrors.keys.any({'expectedSalary', 'noticePeriod'}.contains) ? null : _error!.formMessage;
    return SettingsSection(
      title: l.cpPayNotice,
      icon: QjIcons.rupee,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FormErrorBanner(top),
              TextFormField(
                controller: _salary,
                keyboardType: TextInputType.number,
                // the schema's upper bound has nine digits
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(9)],
                validator: (v) => (v ?? '').isNotEmpty && int.parse(v!) > 100000000 ? l.cpSalaryTooBig : null,
                decoration: InputDecoration(
                  labelText: l.cpExpectedSalary,
                  helperText: l.cpExpectedSalaryHelp,
                  errorText: _error?.fieldError('expectedSalary'),
                ),
              ),
              const SizedBox(height: 16),
              ChipGroup(
                label: l.cpNotice,
                error: _error?.fieldError('noticePeriod'),
                children: [
                  for (final o in enums.options(Enums.noticePeriod))
                    choiceChip(context, o.label, _notice == o.value, () => setState(() => _notice = _notice == o.value ? null : o.value)),
                ],
              ),
              const SizedBox(height: 16),
              BusyButton(label: l.commonSave, busyLabel: l.accSaving, busy: _busy, onPressed: _save),
            ],
          ),
        ),
      ],
    );
  }
}

/// profile_searchable: off until the seeker turns it on. Also on /account/privacy.
class _VisibilitySection extends ConsumerStatefulWidget {
  const _VisibilitySection(this.visible);
  final bool visible;

  @override
  ConsumerState<_VisibilitySection> createState() => _VisibilitySectionState();
}

class _VisibilitySectionState extends ConsumerState<_VisibilitySection> {
  var _busy = false;

  Future<void> _set(bool v) async {
    setState(() => _busy = true);
    final ok = await _write(context, ref, (repo) => repo.update({'visibleToEmployers': v}));
    // the privacy page shows the same choice
    if (ok) ref.invalidate(preferencesProvider);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SettingsSection(
      title: l.cpVisibility,
      icon: QjIcons.eye,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.cpVisibleSwitch),
          subtitle: Text(l.cpVisibleHelp),
          value: widget.visible,
          onChanged: _busy ? null : _set,
        ),
      ],
    );
  }
}
