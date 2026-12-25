import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/motion.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import '../jobs/job_card.dart';
import '../jobs/jobs_repository.dart';
import '../matching/matching_repository.dart';
import '../matching/matching_screens.dart';
import 'career_repository.dart';
import 'career_screen.dart' show CareerCompletenessCard;

/// The job seeker's dashboard (web `/employee/dashboard`): counts that open their lists, recent applications, saved
/// jobs and how complete the career profile is.
class SeekerDashboardScreen extends ConsumerWidget {
  const SeekerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final seeker = ref.watch(sessionProvider).value?.isSeeker ?? false;
    // the picks are extra: while they load or when they fail, the "fill in your profile" card shows
    final matches = seeker ? ref.watch(dashboardMatchesProvider).value : null;
    return ListPage(
      title: l.dashTitle,
      back: '/account',
      body: !seeker
          // the dashboard route is for job seekers only (403 for others)
          ? EmptyState(icon: QjIcons.user, title: l.cpForSeekers, message: l.cpForSeekersBody)
          : AsyncBody<SeekerDashboard>(
              value: ref.watch(dashboardProvider),
              onRetry: () => ref.invalidate(dashboardProvider),
              data: (d) => RefreshIndicator(
                onRefresh: () {
                  ref.invalidate(dashboardMatchesProvider);
                  return ref.refresh(dashboardProvider.future);
                },
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 32),
                  children: [
                    PageTitle(l.dashTitle, line: l.dashLine, icon: 'account/applications'),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: _Stats(d.stats)),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: CareerCompletenessCard(d.completeness, onOpen: () => context.push('/employee/profile')),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Tag(
                        d.visibleToEmployers ? l.dashVisible : l.dashHidden,
                        icon: d.visibleToEmployers ? QjIcons.eye : QjIcons.eyeOff,
                        tone: d.visibleToEmployers ? TagTone.good : TagTone.neutral,
                      ),
                    ),
                    SectionHeader(
                      l.dashRecentApplications,
                      actionLabel: d.recentApplications.isEmpty ? null : l.dashSeeAll,
                      onAction: () => context.push('/employee/applications'),
                    ),
                    if (d.recentApplications.isEmpty)
                      _Nothing(text: l.jobsNoApplicationsBody, action: l.jobsFindJobs, onAction: () => context.go('/jobs'))
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(children: [for (final a in d.recentApplications) _ApplicationRow(a)]),
                        ),
                      ),
                    SectionHeader(
                      l.accountSavedJobs,
                      actionLabel: d.savedJobs.isEmpty ? null : l.dashSeeAll,
                      onAction: () => context.push('/employee/saved-jobs'),
                    ),
                    if (d.savedJobs.isEmpty)
                      _Nothing(text: l.dashNoSaved)
                    else
                      CardRail(children: [for (final j in d.savedJobs) JobCardTile(j, width: 280)]),
                    SectionHeader(
                      l.matchForYou,
                      actionLabel: (matches?.rows.isEmpty ?? true) ? null : l.dashSeeAll,
                      onAction: () => context.push('/employee/jobs-for-you'),
                    ),
                    if (matches == null || matches.rows.isEmpty)
                      _Nothing(
                        text: matches != null && !matches.thinProfile ? l.matchNone : l.matchThin,
                        action: l.matchThinAction,
                        onAction: () => context.push('/employee/profile'),
                      )
                    else
                      CardRail(
                        children: [
                          for (final m in matches.rows) JobForYouTile(m, width: 290, onHide: () => hideJob(context, ref, m.job.id)),
                        ],
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Six counts, each opening its list.
class _Stats extends StatelessWidget {
  const _Stats(this.s);
  final DashboardStats s;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tiles = [
      (l.dashApplications, s.applications, QjIcons.file, '/employee/applications'),
      (l.dashInProgress, s.inProgress, QjIcons.clock, '/employee/applications'),
      (l.dashInterviews, s.interviews, QjIcons.users, '/employee/applications?stage=interview'),
      (l.dashOffers, s.offers, QjIcons.award, '/employee/applications?stage=offered'),
      (l.accountSavedJobs, s.savedJobs, QjIcons.bookmark, '/employee/saved-jobs'),
      (l.dashAlerts, s.alerts, QjIcons.bell, '/employee/alerts'),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final columns = box.maxWidth >= 900 ? 6 : (box.maxWidth >= 560 ? 3 : 2);
        const gap = 12.0;
        final width = (box.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final (label, count, icon, path) in tiles)
              SizedBox(
                width: width,
                child: TapCard(
                  onTap: () => context.push(path),
                  child: Semantics(
                    button: true,
                    label: '$label: $count',
                    excludeSemantics: true,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          QjIcon(icon, size: 20, color: context.qj.cobalt),
                          const SizedBox(height: 10),
                          CountUp(count, format: Fmt.grouped, style: context.text.headlineSmall),
                          Text(label, style: context.text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ApplicationRow extends ConsumerWidget {
  const _ApplicationRow(this.a);
  final SeekerApplication a;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final j = a.job;
    return ListTile(
      leading: CompanyBadge(j.companyName, logoUrl: j.companyLogoUrl, size: 40),
      title: Text(j.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.text.titleSmall),
      subtitle: Text(
        [j.companyName, if (a.createdAt != null) context.l10n.jobsAppliedAgo(Fmt.ago(a.createdAt))].join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Tag(
        enums.label(Enums.applicationStage, a.stage),
        tone: switch (a.stage) {
          'offered' || 'hired' => TagTone.good,
          'viewed' || 'shortlisted' || 'interview' => TagTone.brand,
          'rejected' => TagTone.warn,
          _ => TagTone.neutral,
        },
      ),
      onTap: () => context.push('/jobs/${j.slug}'),
    );
  }
}

/// A quiet line where a block has nothing yet, with an optional way forward.
class _Nothing extends StatelessWidget {
  const _Nothing({required this.text, this.action, this.onAction});
  final String text;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(text, style: context.text.bodyMedium),
            if (action != null) ...[const SizedBox(height: 10), OutlinedButton(onPressed: onAction, child: Text(action!))],
          ],
        ),
      ),
    ),
  );
}
