import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../jobs/job_card.dart';
import '../jobs/jobs_repository.dart';
import 'companies_repository.dart';

String _plural(int n, String one) => '$n ${n == 1 ? one : '${one}s'}';

/// Newest jobs first, as the web's company page lists them.
final _companyJobsProvider = FutureProvider.autoDispose.family<(List<JobCard>, int), String>(
  (ref, slug) => ref
      .watch(jobsRepositoryProvider)
      .list(JobQuery(company: slug, sort: 'newest'), page: 1, size: ref.read(settingsProvider).jobsPageSize),
);

/// Social links in the order the web shows them, with their labels.
const _socialLabels = {'linkedin': 'LinkedIn', 'twitter': 'X (Twitter)', 'facebook': 'Facebook', 'instagram': 'Instagram', 'youtube': 'YouTube'};

/// A company's page (web `/companies/<slug>`): profile, verified mark, facts, its jobs and links to its site.
class CompanyScreen extends ConsumerWidget {
  const CompanyScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final company = ref.watch(companyProvider(slug));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/companies'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(company.value?.name ?? 'Company'),
      ),
      body: AsyncBody(
        value: company,
        onRetry: () => ref.invalidate(companyProvider(slug)),
        data: (co) => _Body(co),
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.co);
  final Company co;

  Future<void> _open(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    final ok = uri != null && (uri.scheme == 'https' || uri.scheme == 'http') && await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) showMessage(context, "Couldn't open $url");
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final jobs = ref.watch(_companyJobsProvider(co.slug));
    final c = context.qj;
    final facts = <(String, String, String?)>[
      (QjIcons.building, 'Industry', co.industry),
      (QjIcons.users, 'Company size', co.size == null ? null : enums.label(Enums.companySize, co.size)),
      (QjIcons.cal, 'Founded', co.foundedYear?.toString()),
      (QjIcons.pin, 'Headquarters', co.headquarters ?? co.city),
      (QjIcons.brief, 'Type', enums.label(Enums.companyKind, co.kind)),
    ].where((f) => f.$3 != null && f.$3!.isNotEmpty).toList();
    final links = [
      if (co.website != null) ('Website', co.website!),
      for (final e in _socialLabels.entries)
        if (co.socials[e.key] case final url?) (e.value, url),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CompanyBadge(co.name, logoUrl: co.logoUrl, size: 64),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(header: true, child: Text(co.name, style: context.text.headlineSmall)),
                      if (co.verified) ...[
                        const SizedBox(height: 6),
                        const Tag('Verified company', icon: QjIcons.shield, tone: TagTone.good),
                      ],
                      const SizedBox(height: 6),
                      Text(
                        [?co.industry, if (co.size != null) enums.label(Enums.companySize, co.size), ?co.city].join(' · '),
                        style: context.text.bodyMedium?.copyWith(color: c.ink2),
                      ),
                      Text('${_plural(co.openJobs, 'open job')} · ${_plural(co.jobsPosted, 'job')} posted', style: context.text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (links.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, url) in links)
                OutlinedButton.icon(
                  onPressed: () => _open(context, url),
                  icon: QjIcon(label == 'Website' ? QjIcons.globe : QjIcons.ext, size: 16),
                  label: Text(label),
                ),
            ],
          ),
        ],
        const SizedBox(height: 20),
        Text('About ${co.name}', style: context.text.titleLarge),
        const SizedBox(height: 8),
        Text(
          co.about?.isNotEmpty ?? false ? co.about! : '${co.name} has not added a description yet.',
          style: context.text.bodyMedium?.copyWith(color: co.about?.isNotEmpty ?? false ? null : c.ink3),
        ),
        if (facts.isNotEmpty) ...[
          const SizedBox(height: 12),
          for (final (icon, label, value) in facts)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: QjIcon(icon, size: 18, color: c.ink3),
              title: Text(label, style: context.text.bodySmall),
              subtitle: Text(value!, style: context.text.titleSmall),
            ),
        ],
        if (co.mission?.isNotEmpty ?? false) ...[
          const SizedBox(height: 12),
          Text('Mission', style: context.text.titleMedium),
          const SizedBox(height: 4),
          Text(co.mission!),
        ],
        if (co.benefits?.isNotEmpty ?? false) ...[
          const SizedBox(height: 12),
          Text('Benefits', style: context.text.titleMedium),
          const SizedBox(height: 4),
          Text(co.benefits!),
        ],
        const SizedBox(height: 24),
        Text('Jobs at ${co.name}', style: context.text.titleLarge),
        const SizedBox(height: 8),
        switch (jobs) {
          AsyncData(value: (final list, _)) when list.isEmpty => EmptyState(
            icon: QjIcons.bell,
            title: 'No open jobs right now',
            message: 'New jobs from ${co.name} show here and on the jobs page.',
            action: OutlinedButton(onPressed: () => context.go('/jobs'), child: const Text('Browse all jobs')),
          ),
          AsyncData(value: (final list, _)) => Column(
            children: [
              for (final j in list)
                Padding(padding: const EdgeInsets.only(bottom: 12), child: JobCardTile(j)),
            ],
          ),
          AsyncError(:final error) => ErrorState(error: error, onRetry: () => ref.invalidate(_companyJobsProvider(co.slug))),
          _ => const LoadingState(),
        },
      ],
    );
  }
}
