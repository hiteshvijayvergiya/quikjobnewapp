import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import 'job_card.dart';
import 'job_text.dart';
import 'jobs_repository.dart';

/// One job (prototype #/job/:id, web `/jobs/<slug>`), with a sticky Apply bar.
class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.watch(jobDetailProvider(slug));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/jobs'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
      ),
      body: AsyncBody<JobDetail>(value: job, onRetry: () => ref.invalidate(jobDetailProvider(slug)), data: (d) => _Body(d)),
      bottomNavigationBar: job.value == null ? null : _ApplyBar(job.value!),
    );
  }
}

final _isDate = RegExp(r'^\d{4}-\d{2}-\d{2}$');

class _Body extends ConsumerWidget {
  const _Body(this.d);
  final JobDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final j = d.card;
    final c = context.qj;
    final salary = salaryText(j.salary, enums);
    final l10n = context.l10n;
    final facts = <(String, String, String)>[
      if (j.place.isNotEmpty) (QjIcons.pin, l10n.jobsLocation, [j.place, d.region].whereType<String>().join(', ')),
      if (j.employmentType != null) (QjIcons.brief, l10n.jobsJobType, enums.label(Enums.employmentType, j.employmentType)),
      if (j.workMode != null) (QjIcons.building, l10n.jobsWorkMode, enums.label(Enums.workMode, j.workMode)),
      if (Fmt.experience(j.experienceMin, j.experienceMax).isNotEmpty)
        (QjIcons.award, l10n.jobsExperience, Fmt.experience(j.experienceMin, j.experienceMax)),
      if (d.education != null) (QjIcons.grad, l10n.jobsEducation, enums.label(Enums.education, d.education)),
      if (d.openings != null) (QjIcons.users, l10n.jobsOpenings, '${d.openings}'),
      if (j.hiringType != null && j.hiringType != 'regular') ...[
        (QjIcons.cal, l10n.jobsHiring, enums.label(Enums.hiringType, j.hiringType)),
        for (final MapEntry(:key, :value) in d.hiringDetails.entries)
          (
            _isDate.hasMatch(value) ? QjIcons.cal : QjIcons.info,
            // the "(e.g. …)" hint is only for the form
            enums.label(Enums.hiringDetail, key).replaceFirst(RegExp(r' \(.*\)$'), ''),
            _isDate.hasMatch(value) ? Fmt.date(DateTime.parse(value)) : value,
          ),
      ],
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CompanyBadge(j.companyName, size: 52),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(header: true, child: Text(j.title, style: context.text.headlineSmall)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(child: Text(j.companyName, style: context.text.bodyMedium)),
                      if (j.companyVerified) ...[const SizedBox(width: 6), Tag(l10n.commonVerified, icon: QjIcons.shield, tone: TagTone.good)],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (salary.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(salary, style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        ],
        const SizedBox(height: 6),
        Text(
          [Fmt.ago(j.publishedAt), if (j.appliesCount > 0) l10n.jobsAppliedCount(j.appliesCount)].where((s) => s.isNotEmpty).join(' · '),
          style: context.text.bodySmall,
        ),
        if (j.closed || !d.applyOpen) ...[const SizedBox(height: 12), Tag(l10n.jobsNoLongerTaking, icon: QjIcons.clock, tone: TagTone.warn)],
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                for (final (icon, label, value) in facts)
                  ListTile(
                    dense: true,
                    leading: QjIcon(icon, size: 20, color: c.cobalt),
                    title: Text(label, style: context.text.bodySmall),
                    subtitle: Text(value, style: context.text.titleSmall),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const NeverPayNote(),
        if (j.skills.isNotEmpty) ...[
          _Heading(l10n.jobsSkills),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final s in j.skills) Tag(s, tone: TagTone.brand)]),
        ],
        _Heading(l10n.jobsAboutJob),
        JobText(d.description, style: context.text.bodyLarge?.copyWith(color: c.ink2)),
        for (final (title, text) in [
          (l10n.jobsRequirements, d.requirements),
          (l10n.jobsResponsibilities, d.responsibilities),
          (l10n.jobsBenefits, d.benefits),
        ])
          if (text != null && text.trim().isNotEmpty) ...[_Heading(title), JobText(text, style: context.text.bodyLarge?.copyWith(color: c.ink2))],
        if (d.perks.isNotEmpty) ...[
          _Heading(l10n.jobsPerks),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final p in d.perks) Tag(enums.label(Enums.jobPerk, p), icon: QjIcons.check, tone: TagTone.good)],
          ),
        ],
        if (d.interviewSteps.isNotEmpty) ...[
          _Heading(l10n.jobsInterviewSteps),
          for (final (i, s) in d.interviewSteps.indexed) _Round(i + 1, enums.label(Enums.interviewStep, s)),
        ],
        if (d.documents.isNotEmpty) ...[
          _Heading(l10n.jobsDocuments),
          for (final p in d.documents)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: QjIcon(QjIcons.doc, size: 18, color: c.cobalt),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(enums.label(Enums.jobDocument, p), style: context.text.bodyLarge)),
                ],
              ),
            ),
          Text(l10n.jobsDocumentsNote, style: context.text.bodySmall),
        ],
        if (d.related.isNotEmpty) ...[
          _Heading(l10n.jobsSimilarJobs),
          for (final r in d.related) Padding(padding: const EdgeInsets.only(bottom: 12), child: JobCardTile(r)),
        ],
      ],
    );
  }
}

/// A calm safety line on the job and apply screens, drawn like the local job's "Stay safe" box.
class NeverPayNote extends StatelessWidget {
  const NeverPayNote({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: c.mint50, borderRadius: BorderRadius.circular(QjRadius.md)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QjIcon(QjIcons.shield, size: 18, color: c.mint),
          const SizedBox(width: 10),
          Expanded(
            child: Text(context.l10n.jobsNeverPay, style: context.text.bodySmall?.copyWith(color: c.ink2)),
          ),
        ],
      ),
    );
  }
}

/// One interview round with its place in the order.
class _Round extends StatelessWidget {
  const _Round(this.number, this.label);
  final int number;
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: context.qj.cobalt50,
          child: Text('$number', style: context.text.labelMedium?.copyWith(color: context.qj.cobalt)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: context.text.titleSmall)),
      ],
    ),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 10),
    child: Semantics(header: true, child: Text(text, style: context.text.titleLarge)),
  );
}

/// Saved or not, for a signed-in job seeker; false otherwise (only seekers can save jobs).
final _savedJobProvider = FutureProvider.autoDispose.family<bool, int>((ref, id) async {
  if (!(ref.watch(sessionProvider).value?.isSeeker ?? false)) return false;
  return ref.watch(jobsRepositoryProvider).isSaved(id);
});

/// Save and Apply, at the bottom. Saving is for job seekers; a guest is sent to sign in and comes back.
class _ApplyBar extends ConsumerStatefulWidget {
  const _ApplyBar(this.d);
  final JobDetail d;

  @override
  ConsumerState<_ApplyBar> createState() => _ApplyBarState();
}

class _ApplyBarState extends ConsumerState<_ApplyBar> {
  bool? _saved;

  Future<void> _toggleSave(bool current) async {
    final j = widget.d.card;
    if (ref.read(sessionProvider).value == null) {
      unawaited(context.push(Uri(path: '/auth/login', queryParameters: {'from': '/jobs/${j.slug}'}).toString()));
      return;
    }
    setState(() => _saved = !current);
    try {
      await ref.read(jobsRepositoryProvider).setSaved(j.id, !current);
      // EVENT_PROPS has `save` only; an unsave is not reported
      if (!current) {
        ref.read(trackerProvider).track('save', {'subject': 'job', 'id': j.id, 'vertical': 'jobs', 'category': j.categorySlug, 'city': j.citySlug});
      }
      if (mounted) showMessage(context, !current ? context.l10n.jobsSaved : context.l10n.jobsRemovedFromSaved);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _saved = current);
      showMessage(context, e.formMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    final c = context.qj;
    final open = d.applyOpen && !d.card.closed;
    final me = ref.watch(sessionProvider).value;
    final canSave = me == null || me.isSeeker;
    final saved = _saved ?? ref.watch(_savedJobProvider(d.card.id)).value ?? false;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Row(
            children: [
              if (canSave) ...[
                IconButton.outlined(
                  tooltip: saved ? context.l10n.jobsRemoveFromSaved : context.l10n.jobsSaveJob,
                  isSelected: saved,
                  onPressed: () => _toggleSave(saved),
                  icon: QjIcon(QjIcons.bookmark, size: 20, color: saved ? c.cobalt : c.ink2),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: FilledButton(
                  onPressed: open ? () => context.push('/jobs/${d.card.slug}/apply') : null,
                  child: Text(open ? context.l10n.jobsApplyNow : context.l10n.jobsApplicationsClosed),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
