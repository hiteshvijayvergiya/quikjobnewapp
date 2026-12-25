import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../account/performance_card.dart';
import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/config/shared_consts.g.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import 'local_job_card.dart';
import 'my_local_jobs_repository.dart';
import 'work_day.dart';
import '../../l10n/l10n.dart';

/// Tabs in the order a poster thinks about them; a tab shows when it has posts or is always useful (as on the web).
const _tabOrder = ['active', 'pending_review', 'draft', 'closed', 'expired', 'rejected', 'removed'];
const _always = {'active', 'pending_review', 'closed', 'expired'};
String? _emptyText(AppLocalizations t, String? status) => switch (status) {
  'active' => t.ljEmptyActive,
  'pending_review' => t.ljEmptyPending,
  'draft' => t.ljEmptyDraft,
  'closed' => t.ljEmptyClosed,
  'expired' => t.ljEmptyExpired,
  'rejected' => t.ljEmptyRejected,
  'removed' => t.ljEmptyRemoved,
  _ => null,
};

/// My local jobs (web `/local-jobs/my`, prototype #/local/my): the poster's posts by status with counts per status,
/// each post's numbers, and every action the API allows in place.
class MyLocalJobsScreen extends ConsumerStatefulWidget {
  const MyLocalJobsScreen({super.key, this.status});

  /// From links like `/local-jobs/my?status=pending_review`.
  final String? status;

  @override
  ConsumerState<MyLocalJobsScreen> createState() => _MyLocalJobsScreenState();
}

class _MyLocalJobsScreenState extends ConsumerState<MyLocalJobsScreen> {
  late String? _status = _tabOrder.contains(widget.status) ? widget.status : null;
  Map<String, int>? _counts;

  /// Bumped to load the list again after an action.
  var _round = 0;

  /// After an action: load again, and follow the post to its new tab when it left the one shown.
  void _reload([String? status]) => setState(() {
    _round++;
    if (_status != null && status != null && status != _status) _status = status;
  });

  Future<void> _post() async {
    await context.push('/local-jobs/post');
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final s = ref.watch(settingsProvider);
    final repo = ref.watch(myLocalJobsRepositoryProvider);
    final counts = _counts ?? const {};
    final all = counts.values.fold(0, (a, b) => a + b);
    final pending = counts['pending_review'] ?? 0;

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(context.l10n.ljMyLocalPosts, line: all > 0 ? context.l10n.ljMyIntroCount(all) : context.l10n.ljMyIntro, scene: 'local-work'),
        if (pending > 0 && _status != 'pending_review')
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Card(
              color: context.qj.cobalt50,
              child: ListTile(
                leading: QjIcon(QjIcons.clock, size: 20, color: context.qj.cobalt),
                title: Text(context.l10n.ljInReviewCount(pending), style: context.text.titleSmall),
                subtitle: Text(context.l10n.ljInReviewBody),
                onTap: () => setState(() => _status = 'pending_review'),
              ),
            ),
          ),
        if (all > 0) PerformanceCard(PerformancePart.localJobs, onStatus: (t) => setState(() => _status = t)),
        if (all > 0)
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                for (final t in [null, ..._tabOrder.where((t) => _always.contains(t) || (counts[t] ?? 0) > 0)])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(
                        '${t == null ? context.l10n.notifAll : enums.label(Enums.localJobStatus, t)} ${t == null ? all : (counts[t] ?? 0)}',
                      ),
                      selected: _status == t,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _status = t),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );

    return ListPage(
      title: context.l10n.ljMyLocalPosts,
      back: '/account',
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: TextButton.icon(onPressed: _post, icon: const QjIcon(QjIcons.plus, size: 16), label: Text(context.l10n.navPost)),
        ),
      ],
      body: PagedList<MyLocalJob>(
        queryKey: (_status, _round, ref.watch(myPostsChangedProvider)),
        header: header,
        load: (page) async {
          final res = await repo.list(status: _status, page: page, size: s.localJobsPageSize);
          if (page == 1 && mounted) {
            setState(() {
              _counts = res.statusCounts;
              // a tab shown only while it has posts (draft...) is gone once emptied, say by an edit that sent it
              if (_status != null && !_always.contains(_status) && (res.statusCounts[_status] ?? 0) == 0) _status = null;
            });
          }
          return (res.rows, res.total);
        },
        itemBuilder: (context, job) => _PostRow(key: ValueKey('my-${job.id}'), job: job, onChanged: _reload),
        empty: EmptyState(
          icon: QjIcons.hand,
          title: all > 0 ? context.l10n.ljNothingHere : context.l10n.ljNotPostedYet,
          message: all > 0 ? (_emptyText(context.l10n, _status) ?? context.l10n.ljPickAnotherTab) : context.l10n.ljPostFreePitch,
          action: all > 0
              ? OutlinedButton(onPressed: () => setState(() => _status = null), child: Text(context.l10n.ljShowAllPosts))
              : FilledButton(onPressed: _post, child: Text(context.l10n.ljPostTitle)),
        ),
      ),
    );
  }
}

/// How each action looks and what it says once done (PosterActions on the web).
(String, String, String) _look(AppLocalizations t, PosterAction a) => switch (a) {
  PosterAction.submit => (t.ljActSubmit, QjIcons.send, t.ljActSubmitDone),
  PosterAction.renew => (t.ljActRenew, QjIcons.refresh, t.ljActRenewDone),
  PosterAction.close => (t.ljActClose, QjIcons.check, t.ljActCloseDone),
  PosterAction.delete => (t.commonDelete, QjIcons.trash, t.ljActDeleteDone),
};

class _PostRow extends ConsumerStatefulWidget {
  const _PostRow({super.key, required this.job, required this.onChanged});
  final MyLocalJob job;
  final void Function([String? status]) onChanged;

  @override
  ConsumerState<_PostRow> createState() => _PostRowState();
}

class _PostRowState extends ConsumerState<_PostRow> {
  PosterAction? _busy;

  Future<bool> _confirm(PosterAction a) async {
    final title = widget.job.card.title;
    final (head, text, keep, go) = a == PosterAction.close
        ? (context.l10n.ljCloseQ, context.l10n.ljCloseBody, context.l10n.ljNotYet, context.l10n.ljActClose)
        : (context.l10n.ljDeleteQ, context.l10n.ljDeleteBody, context.l10n.ljKeepIt, context.l10n.ljDeletePost);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(head),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: context.text.titleSmall),
            const SizedBox(height: 8),
            Text(text),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(keep)),
          FilledButton(
            style: a == PosterAction.delete ? FilledButton.styleFrom(backgroundColor: context.qj.rose) : null,
            onPressed: () => Navigator.pop(context, true),
            child: Text(go),
          ),
        ],
      ),
    );
    return ok == true;
  }

  Future<void> _run(PosterAction a) async {
    if (_busy != null) return;
    if ((a == PosterAction.close || a == PosterAction.delete) && !await _confirm(a)) return;
    setState(() => _busy = a);
    try {
      final saved = await ref.read(myLocalJobsRepositoryProvider).run(widget.job.id, a);
      if (!mounted) return;
      showMessage(context, _look(context.l10n, a).$3);
      // a sent draft leaves the Draft tab: follow it to live or in review
      widget.onChanged(a == PosterAction.submit ? saved?.status : null);
    } on ApiException catch (e) {
      if (!mounted) return;
      // sending an unfinished draft names what is missing, so the poster knows what to edit
      final missing = e.fieldErrors.entries.where((x) => x.key != formErrorKey).expand((x) => x.value).take(2).toList();
      showMessage(context, missing.isNotEmpty ? '${missing.join(' ')} ${context.l10n.ljEditToFix}' : e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _edit() async {
    await context.push('/local-jobs/my/${widget.job.id}/edit');
    if (mounted) widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final s = ref.watch(settingsProvider);
    final c = context.qj;
    final j = widget.job;
    final card = j.card;
    final left = j.status == 'active' ? daysLeft(j.expiresAt) : null;
    final soon = left != null && left <= s.localJobRenewWindowDays;
    final shown = PublicStatuses.localJob.contains(j.status);
    final interests = '/local-jobs/my/${j.id}/interests';
    final place = card.place.isEmpty ? context.l10n.ljNoCityYet : card.place;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => context.push(localJobPath(card.slug)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LocalJobBadge(card),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(card.title, style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Text(
                          payText(card.pay, enums),
                          style: context.text.titleSmall?.copyWith(color: c.ink, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          card.publishedAt == null ? place : context.l10n.ljPlacePosted(place, Fmt.ago(card.publishedAt)),
                          style: context.text.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Tag(
                    enums.label(Enums.localJobStatus, j.status),
                    tone: switch (j.status) {
                      'active' => TagTone.good,
                      'pending_review' || 'draft' => TagTone.brand,
                      'rejected' || 'removed' || 'expired' => TagTone.warn,
                      _ => TagTone.neutral,
                    },
                  ),
                ],
              ),
            ),
            if (shown) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 14,
                runSpacing: 6,
                children: [
                  _Stat(QjIcons.eye, context.l10n.ljViews(j.viewsCount)),
                  _Stat(QjIcons.call, context.l10n.ljContacts(j.contactsCount)),
                  _Stat(QjIcons.users, context.l10n.ljInterestedCount(j.interestsCount)),
                  _Stat(QjIcons.heart, context.l10n.ljSaves(j.savesCount)),
                ],
              ),
            ],
            if (left != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (soon) ...[QjIcon(QjIcons.alert, size: 14, color: c.rose), const SizedBox(width: 4)],
                  Text(
                    left == 0 ? context.l10n.ljExpiresToday : (soon ? context.l10n.ljExpiresIn(left) : context.l10n.ljLiveFor(left)),
                    style: context.text.bodySmall?.copyWith(color: soon ? c.rose : null),
                  ),
                ],
              ),
            ],
            if ((j.status == 'rejected' || j.status == 'removed') && (j.rejectReason != null || j.statusNote != null)) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: c.rose50, borderRadius: BorderRadius.circular(QjRadius.md)),
                child: Text(
                  [
                    j.rejectReason != null ? '${enums.label(Enums.localJobRejectReason, j.rejectReason)}.' : context.l10n.ljRemovedByTeam,
                    ?j.statusNote,
                    if (j.status == 'rejected') context.l10n.ljFixAndSend,
                  ].join(' '),
                  style: context.text.bodySmall?.copyWith(color: c.roseInk),
                ),
              ),
            ],
            if (j.status == 'pending_review') ...[const SizedBox(height: 8), Text(context.l10n.ljTeamChecksPay, style: context.text.bodySmall)],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final step in j.steps)
                  if (step == 'edit')
                    OutlinedButton.icon(
                      onPressed: _busy == null ? _edit : null,
                      icon: const QjIcon(QjIcons.edit, size: 16),
                      label: Text(context.l10n.ljEdit),
                    )
                  else
                    _actionButton(PosterAction.values.byName(step)),
              ],
            ),
            if (j.interestsCount > 0)
              TextButton.icon(
                onPressed: () => context.push(interests),
                icon: const QjIcon(QjIcons.users, size: 16),
                label: Text(context.l10n.ljSeeInterested(j.interestsCount)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(PosterAction a) {
    final (label, icon, _) = _look(context.l10n, a);
    final busy = _busy == a;
    final child = busy
        ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
        : QjIcon(icon, size: 16, color: a == PosterAction.delete ? context.qj.rose : null);
    final onPressed = _busy == null ? () => _run(a) : null;
    return switch (a) {
      PosterAction.submit || PosterAction.renew => FilledButton.icon(onPressed: onPressed, icon: child, label: Text(label)),
      PosterAction.delete => TextButton.icon(
        onPressed: onPressed,
        icon: child,
        label: Text(label, style: TextStyle(color: context.qj.roseInk)),
      ),
      PosterAction.close => OutlinedButton.icon(onPressed: onPressed, icon: child, label: Text(label)),
    };
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.icon, this.text);
  final String icon, text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      QjIcon(icon, size: 14, color: context.qj.ink3),
      const SizedBox(width: 4),
      Text(text, style: context.text.bodySmall),
    ],
  );
}

/// People who tapped "I am interested" on the poster's post, with their numbers (web `/local-jobs/my/<id>/interests`).
class LocalJobInterestsScreen extends ConsumerWidget {
  const LocalJobInterestsScreen({super.key, required this.id});
  final int id;

  /// Numbers on accounts are kept without the country code; tel: and wa.me need it in front.
  static String _international(String phone, String cc) =>
      phone.startsWith('+') ? phone.replaceAll(RegExp(r'\D'), '') : '$cc${phone.replaceAll(RegExp(r'\D'), '')}';

  Future<void> _open(BuildContext context, Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && context.mounted) showMessage(context, context.l10n.ljCouldNotOpen('$uri'));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final job = ref.watch(myLocalJobProvider(id));
    final repo = ref.watch(myLocalJobsRepositoryProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const BackTo('/local-jobs/my'),
        title: IconTitle(context.l10n.ljInterestedPeople, icon: 'account/interested'),
      ),
      body: AsyncBody<MyLocalJob>(
        value: job,
        onRetry: () => ref.invalidate(myLocalJobProvider(id)),
        data: (j) => PagedList<LocalJobInterest>(
          queryKey: id,
          header: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(j.card.title, style: context.text.titleMedium),
                Text(context.l10n.ljInterestSummary(j.interestsCount, context.l10n.ljContacts(j.contactsCount)), style: context.text.bodySmall),
                const SizedBox(height: 8),
                Text(context.l10n.ljSharedNumberNote, style: context.text.bodySmall),
              ],
            ),
          ),
          load: (page) => repo.interests(id, page: page, size: s.localJobsPageSize),
          itemBuilder: (context, i) {
            final num = _international(i.phone, s.phoneCountryCode);
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: context.qj.cobalt50,
                          child: Text(i.name.isEmpty ? '?' : i.name.characters.first.toUpperCase(), style: TextStyle(color: context.qj.cobalt)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(i.name, style: context.text.titleSmall),
                              Text('${i.phone.isEmpty ? context.l10n.ljNoNumber : i.phone} · ${Fmt.ago(i.createdAt)}', style: context.text.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (i.message != null) ...[const SizedBox(height: 8), Text('"${i.message}"', style: context.text.bodyMedium)],
                    if (i.phone.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _open(context, Uri.parse('tel:+$num')),
                            icon: const QjIcon(QjIcons.call, size: 16),
                            label: Text(context.l10n.ljCall),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => _open(context, Uri.parse('https://wa.me/$num')),
                            icon: const QjIcon(QjIcons.wa, size: 16),
                            label: const Text('WhatsApp'),
                          ),
                        ],
                      ),
                    ],
                    if (s.localWorkOn) WorkDay(work: i.work, agree: (jobId: id, interestId: i.id)),
                  ],
                ),
              ),
            );
          },
          empty: EmptyState(
            icon: QjIcons.users,
            title: context.l10n.ljNobodyYet,
            message: j.status == 'active' ? context.l10n.ljNobodyActive : context.l10n.ljNobodyNotLive,
          ),
        ),
      ),
    );
  }
}
