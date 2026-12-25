import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../jobs/job_card.dart';
import 'matching_repository.dart';

/// A picked job: the usual job card, then the score, why it fits and "Not interested".
class JobForYouTile extends StatelessWidget {
  const JobForYouTile(this.m, {super.key, this.width, required this.onHide});
  final JobForYou m;
  final double? width;
  final VoidCallback onHide;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          JobCardTile(m.job),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 0, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      Tag(l.matchScore(m.score), tone: TagTone.brand),
                      for (final r in m.reasons) Tag(r.text(l), icon: QjIcons.check),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l.matchHide,
                  onPressed: onHide,
                  icon: QjIcon(QjIcons.eyeOff, size: 18, color: context.qj.ink3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Hides a picked job for good; the lists that showed it load again.
Future<void> hideJob(BuildContext context, WidgetRef ref, int jobId, {VoidCallback? then}) async {
  final l = context.l10n;
  try {
    await ref.read(matchingRepositoryProvider).hide('jobs', jobId);
    ref.invalidate(dashboardMatchesProvider);
    then?.call();
    if (context.mounted) showMessage(context, l.matchHidden);
  } catch (e) {
    if (context.mounted) showMessage(context, errorText(e));
  }
}

/// /employee/jobs-for-you (same path as the web): every open job that fits the seeker, best first.
class JobsForYouScreen extends ConsumerStatefulWidget {
  const JobsForYouScreen({super.key});

  @override
  ConsumerState<JobsForYouScreen> createState() => _JobsForYouState();
}

class _JobsForYouState extends ConsumerState<JobsForYouScreen> {
  var _round = 0;
  var _thin = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final size = ref.watch(settingsProvider).jobsPageSize;
    return ListPage(
      title: l.matchForYou,
      back: '/employee/dashboard',
      actions: [
        IconButton(tooltip: l.matchInvites, onPressed: () => context.push('/employee/invites'), icon: const QjIcon(QjIcons.mail, size: 20)),
      ],
      body: PagedList<JobForYou>(
        queryKey: _round,
        header: PageTitle(l.matchForYou, line: l.matchForYouLine, icon: 'account/applications'),
        load: (page) async {
          final r = await ref.read(matchingRepositoryProvider).jobsForYou(page: page, size: size);
          if (page == 1 && mounted && r.thinProfile != _thin) setState(() => _thin = r.thinProfile);
          return (r.rows, r.total);
        },
        itemBuilder: (context, m) => JobForYouTile(
          m,
          key: ValueKey('jfy-${m.job.id}'),
          onHide: () => hideJob(context, ref, m.job.id, then: () => setState(() => _round++)),
        ),
        empty: EmptyState(
          icon: QjIcons.target,
          title: l.matchForYou,
          message: _thin ? l.matchThin : l.matchNone,
          action: _thin
              ? FilledButton(onPressed: () => context.push('/employee/profile'), child: Text(l.matchThinAction))
              : OutlinedButton(onPressed: () => context.go('/jobs'), child: Text(l.jobsFindJobs)),
        ),
      ),
    );
  }
}

/// /employee/invites (same path as the web): employers who found the seeker's profile and asked them to apply.
class InvitesScreen extends ConsumerStatefulWidget {
  const InvitesScreen({super.key});

  @override
  ConsumerState<InvitesScreen> createState() => _InvitesState();
}

class _InvitesState extends ConsumerState<InvitesScreen> {
  var _round = 0;
  final _busy = <int>{};

  Future<void> _answer(SeekerInvite inv, bool accept) async {
    setState(() => _busy.add(inv.id));
    try {
      await ref.read(matchingRepositoryProvider).answer(inv.id, accept: accept);
      if (mounted) setState(() => _round++);
    } catch (e) {
      if (mounted) showMessage(context, errorText(e));
    } finally {
      if (mounted) setState(() => _busy.remove(inv.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final size = ref.watch(settingsProvider).jobsPageSize;
    final views = ref.watch(profileViewsProvider).value;
    return ListPage(
      title: l.matchInvites,
      back: '/employee/dashboard',
      body: PagedList<SeekerInvite>(
        queryKey: _round,
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageTitle(l.matchInvites, line: l.matchInvitesLine, icon: 'account/applications'),
            if (views != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Tag(l.matchProfileViews(views.companies, views.days), icon: QjIcons.eye),
              ),
          ],
        ),
        load: (page) => ref.read(matchingRepositoryProvider).invites(page: page, size: size),
        itemBuilder: (context, inv) => Column(
          key: ValueKey('inv-${inv.id}'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JobCardTile(inv.job),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [
                      switch (inv.status) {
                        'accepted' => l.matchStatusAccepted,
                        'declined' => l.matchStatusDeclined,
                        _ => l.matchStatusPending,
                      },
                      if (inv.createdAt != null) Fmt.ago(inv.createdAt),
                    ].join(' · '),
                    style: context.text.bodySmall?.copyWith(color: context.qj.ink3),
                  ),
                  if (inv.message != null) ...[const SizedBox(height: 4), Text(inv.message!, style: context.text.bodyMedium)],
                  if (inv.status == 'pending') ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        FilledButton(onPressed: _busy.contains(inv.id) ? null : () => _answer(inv, true), child: Text(l.matchAccept)),
                        OutlinedButton(onPressed: _busy.contains(inv.id) ? null : () => _answer(inv, false), child: Text(l.matchDecline)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        empty: EmptyState(
          icon: QjIcons.mail,
          title: l.matchNoInvites,
          message: l.matchNoInvitesBody,
          action: OutlinedButton(onPressed: () => context.push('/employee/profile'), child: Text(l.matchThinAction)),
        ),
      ),
    );
  }
}
