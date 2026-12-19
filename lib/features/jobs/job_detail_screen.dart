import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import 'job_card.dart';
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
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/jobs'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
      ),
      body: AsyncBody<JobDetail>(value: job, onRetry: () => ref.invalidate(jobDetailProvider(slug)), data: (d) => _Body(d)),
      bottomNavigationBar: job.value == null ? null : _ApplyBar(job.value!),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.d);
  final JobDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final j = d.card;
    final c = context.qj;
    final salary = salaryText(j.salary, enums);
    final facts = <(String, String, String)>[
      if (j.place.isNotEmpty) (QjIcons.pin, 'Location', [j.place, d.region].whereType<String>().join(', ')),
      if (j.employmentType != null) (QjIcons.brief, 'Job type', enums.label(Enums.employmentType, j.employmentType)),
      if (j.workMode != null) (QjIcons.building, 'Work mode', enums.label(Enums.workMode, j.workMode)),
      if (Fmt.experience(j.experienceMin, j.experienceMax).isNotEmpty)
        (QjIcons.award, 'Experience', Fmt.experience(j.experienceMin, j.experienceMax)),
      if (d.education != null) (QjIcons.grad, 'Education', enums.label(Enums.education, d.education)),
      if (d.openings != null) (QjIcons.users, 'Openings', '${d.openings}'),
      if (j.hiringType != null && j.hiringType != 'regular') (QjIcons.cal, 'Hiring', enums.label(Enums.hiringType, j.hiringType)),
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
                      if (j.companyVerified) ...[const SizedBox(width: 6), const Tag('Verified', icon: QjIcons.shield, tone: TagTone.good)],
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
          [Fmt.ago(j.publishedAt), if (j.appliesCount > 0) '${j.appliesCount} applied'].where((s) => s.isNotEmpty).join(' · '),
          style: context.text.bodySmall,
        ),
        if (j.closed || !d.applyOpen) ...[
          const SizedBox(height: 12),
          const Tag('No longer taking applications', icon: QjIcons.clock, tone: TagTone.warn),
        ],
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
        if (j.skills.isNotEmpty) ...[
          const _Heading('Skills'),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final s in j.skills) Tag(s, tone: TagTone.brand)]),
        ],
        const _Heading('About the job'),
        Text(d.description, style: context.text.bodyLarge?.copyWith(color: c.ink2)),
        for (final (title, text) in [('Requirements', d.requirements), ('Responsibilities', d.responsibilities), ('Benefits', d.benefits)])
          if (text != null && text.trim().isNotEmpty) ...[_Heading(title), Text(text, style: context.text.bodyLarge?.copyWith(color: c.ink2))],
        if (d.related.isNotEmpty) ...[
          const _Heading('Similar jobs'),
          for (final r in d.related) Padding(padding: const EdgeInsets.only(bottom: 12), child: JobCardTile(r)),
        ],
      ],
    );
  }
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

class _ApplyBar extends StatelessWidget {
  const _ApplyBar(this.d);
  final JobDetail d;

  @override
  Widget build(BuildContext context) {
    final open = d.applyOpen && !d.card.closed;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.qj.surface,
        border: Border(top: BorderSide(color: context.qj.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: FilledButton(
            onPressed: open ? () => context.push('/jobs/${d.card.slug}/apply') : null,
            child: Text(open ? 'Apply now' : 'Applications closed'),
          ),
        ),
      ),
    );
  }
}
