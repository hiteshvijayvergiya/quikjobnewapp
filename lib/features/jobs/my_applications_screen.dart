import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../auth/session.dart';
import '../local_jobs/local_job_form_parts.dart' show Spin;
import 'job_card.dart';
import 'jobs_repository.dart';

/// The happy path an application walks (web `Steps`); "offered" counts as the interview step done.
const _steps = ['applied', 'viewed', 'shortlisted', 'interview', 'hired'];
const _order = ['applied', 'viewed', 'shortlisted', 'interview', 'offered', 'hired'];

/// My applications (web `/employee/applications`, prototype #/applications): every job the seeker applied to, by
/// ApplicationStage, with withdraw while it is still open. Tapping one opens the job.
class MyApplicationsScreen extends ConsumerStatefulWidget {
  const MyApplicationsScreen({super.key, this.stage});

  /// From links like `/employee/applications?stage=interview`.
  final String? stage;

  @override
  ConsumerState<MyApplicationsScreen> createState() => _MyApplicationsScreenState();
}

class _MyApplicationsScreenState extends ConsumerState<MyApplicationsScreen> {
  late String? _stage = widget.stage;

  /// Total with no stage picked; the tabs show once there is anything at all.
  int? _all;

  /// Bumped to load the list again after a withdraw.
  var _round = 0;

  void _findJobs() => context.go('/jobs');

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final s = ref.watch(settingsProvider);
    final seeker = ref.watch(sessionProvider).value?.isSeeker ?? false;
    final stages = enums.options(Enums.applicationStage);
    final stage = stages.any((o) => o.value == _stage) ? _stage : null;

    final Widget body;
    if (!seeker) {
      // the API's applications routes are for job seekers only (403 for others)
      body = const EmptyState(
        icon: QjIcons.user,
        title: 'Applications are for job seekers',
        message: 'You are signed in with a business account. Log in with a job seeker account to see your applications.',
      );
    } else {
      final header = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text('Track every job you applied to', style: context.text.bodyMedium),
          ),
          if ((_all ?? 0) > 0 || stage != null)
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                children: [
                  for (final o in [null, ...stages])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(o?.label ?? 'All'),
                        selected: stage == o?.value,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _stage = o?.value),
                        labelStyle: TextStyle(color: stage == o?.value ? Colors.white : context.qj.ink2, fontWeight: FontWeight.w600),
                      ),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 8),
        ],
      );
      body = PagedList<SeekerApplication>(
        queryKey: (stage, _round),
        header: header,
        load: (page) async {
          final res = await ref.read(jobsRepositoryProvider).applications(stage: stage, page: page, size: s.jobsPageSize);
          if (page == 1 && stage == null && mounted && _all != res.$2) setState(() => _all = res.$2);
          return res;
        },
        itemBuilder: (context, a) => _ApplicationCard(key: ValueKey('application-${a.id}'), a: a, onChanged: () => setState(() => _round++)),
        empty: stage != null
            ? EmptyState(
                icon: QjIcons.file,
                title: 'Nothing in this list',
                message: 'Try another stage.',
                action: OutlinedButton(onPressed: () => setState(() => _stage = null), child: const Text('Show all')),
              )
            : EmptyState(
                icon: QjIcons.file,
                title: 'No applications yet',
                message: 'Apply to a job and follow every step here: viewed, shortlisted, interview, hired.',
                action: FilledButton(onPressed: _findJobs, child: const Text('Find jobs')),
              ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/account'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: const Text('My applications'),
        actions: [
          if (seeker)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(onPressed: _findJobs, icon: const QjIcon(QjIcons.search, size: 16), label: const Text('Find jobs')),
            ),
        ],
      ),
      body: body,
    );
  }
}

class _ApplicationCard extends ConsumerStatefulWidget {
  const _ApplicationCard({super.key, required this.a, required this.onChanged});
  final SeekerApplication a;
  final VoidCallback onChanged;

  @override
  ConsumerState<_ApplicationCard> createState() => _ApplicationCardState();
}

class _ApplicationCardState extends ConsumerState<_ApplicationCard> {
  var _busy = false;

  Future<void> _withdraw() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdraw your application?'),
        content: Text("You won't be considered for ${widget.a.job.title}. This cannot be undone."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep it')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: context.qj.rose),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(jobsRepositoryProvider).withdraw(widget.a.id);
      if (!mounted) return;
      showMessage(context, 'Application withdrawn');
      widget.onChanged();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final a = widget.a;
    final j = a.job;
    final salary = salaryText(j.salary, enums);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/jobs/${j.slug}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CompanyBadge(j.companyName, logoUrl: j.companyLogoUrl),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(j.title, style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Text(
                          [j.companyName, if (j.place.isNotEmpty) j.place, if (salary.isNotEmpty) salary].join(' · '),
                          style: context.text.bodySmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Tag(
                    enums.label(Enums.applicationStage, a.stage),
                    tone: switch (a.stage) {
                      'offered' || 'hired' => TagTone.good,
                      'viewed' || 'shortlisted' || 'interview' => TagTone.brand,
                      'rejected' => TagTone.warn,
                      _ => TagTone.neutral,
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _Steps(a.stage),
              if (a.stage == 'rejected' || a.stage == 'withdrawn') ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: a.stage == 'rejected' ? c.rose50 : c.surface2, borderRadius: BorderRadius.circular(QjRadius.md)),
                  child: Text(
                    a.stage == 'rejected' ? 'Not selected this time. The employer moved ahead with other candidates.' : 'You withdrew this application.',
                    style: context.text.bodySmall?.copyWith(color: a.stage == 'rejected' ? c.rose : null),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      [
                        'Applied ${Fmt.ago(a.createdAt)}',
                        if (a.stage != 'applied' && a.stageChangedAt != null) 'updated ${Fmt.ago(a.stageChangedAt)}',
                      ].join(' · '),
                      style: context.text.bodySmall,
                    ),
                  ),
                  if (a.open)
                    TextButton.icon(
                      onPressed: _busy ? null : _withdraw,
                      icon: _busy ? const Spin() : QjIcon(QjIcons.x, size: 16, color: c.rose),
                      label: Text('Withdraw', style: TextStyle(color: c.rose)),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Applied → Viewed → Shortlisted → Interview → Hired, ticked up to where the application is; greyed when it ended.
class _Steps extends ConsumerWidget {
  const _Steps(this.stage);
  final String stage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final ended = stage == 'rejected' || stage == 'withdrawn';
    final at = _order.indexOf(stage);
    return Semantics(
      label: 'Stage: ${enums.label(Enums.applicationStage, stage)}',
      excludeSemantics: true,
      child: Row(
        children: [
          for (final step in _steps)
            Expanded(
              child: Column(
                children: [
                  Builder(
                    builder: (context) {
                      final done = !ended && at >= _order.indexOf(step);
                      return Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: done ? c.mint : c.surface2),
                        child: done ? const QjIcon(QjIcons.check, size: 12, color: Colors.white) : null,
                      );
                    },
                  ),
                  const SizedBox(height: 4),
                  Text(
                    enums.label(Enums.applicationStage, step),
                    style: context.text.labelSmall?.copyWith(color: c.ink3),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
