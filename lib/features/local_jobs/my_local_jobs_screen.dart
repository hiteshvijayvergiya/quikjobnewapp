import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import 'local_job_card.dart';
import 'my_local_jobs_repository.dart';

/// Tabs in the order a poster thinks about them; a tab shows when it has posts or is always useful (as on the web).
const _tabOrder = ['active', 'pending_review', 'draft', 'closed', 'expired', 'rejected', 'removed'];
const _always = {'active', 'pending_review', 'closed', 'expired'};
const _emptyText = {
  'active': 'No live posts right now.',
  'pending_review': 'Nothing waiting for review. New posts show here while our team checks them.',
  'draft': 'No drafts.',
  'closed': 'Posts you mark as filled show up here.',
  'expired': 'No expired posts.',
  'rejected': 'Nothing was turned down.',
  'removed': 'Nothing was removed.',
};

String _plural(int n, String one, [String? many]) => '$n ${n == 1 ? one : (many ?? '${one}s')}';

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

  void _reload() => setState(() => _round++);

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
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            all > 0 ? '${_plural(all, 'post')} · workers and staff you are hiring nearby' : 'Daily work and staff you are hiring nearby',
            style: context.text.bodyMedium,
          ),
        ),
        if (pending > 0 && _status != 'pending_review')
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Card(
              color: context.qj.cobalt50,
              child: ListTile(
                leading: QjIcon(QjIcons.clock, size: 20, color: context.qj.cobalt),
                title: Text('${_plural(pending, 'post')} in review', style: context.text.titleSmall),
                subtitle: const Text('Usually live within 30 minutes. We check the pay and details so workers stay safe.'),
                onTap: () => setState(() => _status = 'pending_review'),
              ),
            ),
          ),
        if (all > 0)
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                for (final t in [null, ..._tabOrder.where((t) => _always.contains(t) || (counts[t] ?? 0) > 0)])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('${t == null ? 'All' : enums.label(Enums.localJobStatus, t)} ${t == null ? all : (counts[t] ?? 0)}'),
                      selected: _status == t,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _status = t),
                      labelStyle: TextStyle(color: _status == t ? Colors.white : context.qj.ink2, fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/account'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: const Text('My local posts'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(onPressed: _post, icon: const QjIcon(QjIcons.plus, size: 16), label: const Text('Post')),
          ),
        ],
      ),
      body: PagedList<MyLocalJob>(
        queryKey: (_status, _round),
        header: header,
        load: (page) async {
          final res = await repo.list(status: _status, page: page, size: s.localJobsPageSize);
          if (page == 1 && mounted) setState(() => _counts = res.statusCounts);
          return (res.rows, res.total);
        },
        itemBuilder: (context, job) => _PostRow(key: ValueKey('my-${job.id}'), job: job, onChanged: _reload),
        empty: EmptyState(
          icon: QjIcons.hand,
          title: all > 0 ? 'Nothing here' : "You haven't posted a job yet",
          message: all > 0
              ? (_emptyText[_status] ?? 'Pick another tab.')
              : 'Post a local job free. People nearby call or WhatsApp you directly.',
          action: all > 0
              ? OutlinedButton(onPressed: () => setState(() => _status = null), child: const Text('Show all posts'))
              : FilledButton(onPressed: _post, child: const Text('Post a local job')),
        ),
      ),
    );
  }
}

/// How each action looks and what it says once done (PosterActions on the web).
const _look = {
  PosterAction.submit: ('Send for review', QjIcons.send, 'Sent. It goes live after a quick check.'),
  PosterAction.renew: ('Renew free', QjIcons.refresh, 'Renewed.'),
  PosterAction.close: ('Mark as filled', QjIcons.check, 'Closed. Workers see it is filled.'),
  PosterAction.delete: ('Delete', QjIcons.trash, 'Deleted.'),
};

class _PostRow extends ConsumerStatefulWidget {
  const _PostRow({super.key, required this.job, required this.onChanged});
  final MyLocalJob job;
  final VoidCallback onChanged;

  @override
  ConsumerState<_PostRow> createState() => _PostRowState();
}

class _PostRowState extends ConsumerState<_PostRow> {
  PosterAction? _busy;

  Future<bool> _confirm(PosterAction a) async {
    final title = widget.job.card.title;
    final (head, text, keep, go) = a == PosterAction.close
        ? (
            'Mark this job as filled?',
            'It stops showing in search and workers see it is filled. Your number is no longer shown. You can renew it later if you need someone again.',
            'Not yet',
            'Mark as filled',
          )
        : (
            'Delete this post?',
            "It is removed for workers at once and can't be brought back. A deleted post still counts towards your free posts.",
            'Keep it',
            'Delete post',
          );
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
      await ref.read(myLocalJobsRepositoryProvider).run(widget.job.id, a);
      if (!mounted) return;
      showMessage(context, _look[a]!.$3);
      widget.onChanged();
    } on ApiException catch (e) {
      if (!mounted) return;
      // sending an unfinished draft names what is missing, so the poster knows what to edit
      final missing = e.fieldErrors.entries.where((x) => x.key != formErrorKey).expand((x) => x.value).take(2).toList();
      showMessage(context, missing.isNotEmpty ? '${missing.join(' ')} Edit the post to fix it.' : e.formMessage);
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
    final shown = const {'active', 'closed', 'expired'}.contains(j.status);
    final interests = '/local-jobs/my/${j.id}/interests';
    final place = card.place.isEmpty ? 'No city yet' : card.place;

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
                        Text(payText(card.pay, enums), style: context.text.titleSmall?.copyWith(color: c.ink, fontWeight: FontWeight.w700)),
                        Text(
                          card.publishedAt == null ? place : '$place · posted ${Fmt.ago(card.publishedAt)}',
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
                  _Stat(QjIcons.eye, _plural(j.viewsCount, 'view')),
                  _Stat(QjIcons.call, _plural(j.contactsCount, 'call or WhatsApp', 'calls and WhatsApps')),
                  _Stat(QjIcons.users, '${j.interestsCount} interested'),
                  _Stat(QjIcons.heart, _plural(j.savesCount, 'save')),
                ],
              ),
            ],
            if (left != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (soon) ...[QjIcon(QjIcons.alert, size: 14, color: c.rose), const SizedBox(width: 4)],
                  Text(
                    left == 0 ? 'Expires today' : (soon ? 'Expires in ${_plural(left, 'day')}' : 'Live for ${_plural(left, 'more day')}'),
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
                    j.rejectReason != null ? '${enums.label(Enums.localJobRejectReason, j.rejectReason)}.' : 'Removed by our team.',
                    ?j.statusNote,
                    if (j.status == 'rejected') 'Fix it and send it again.',
                  ].join(' '),
                  style: context.text.bodySmall?.copyWith(color: c.rose),
                ),
              ),
            ],
            if (j.status == 'pending_review') ...[
              const SizedBox(height: 8),
              Text('Our team checks the pay and details, usually within 30 minutes.', style: context.text.bodySmall),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final step in posterSteps(j, s.localJobRenewWindowDays))
                  if (step == 'edit')
                    OutlinedButton.icon(onPressed: _busy == null ? _edit : null, icon: const QjIcon(QjIcons.edit, size: 16), label: const Text('Edit'))
                  else
                    _actionButton(PosterAction.values.byName(step)),
              ],
            ),
            if (j.interestsCount > 0)
              TextButton.icon(
                onPressed: () => context.push(interests),
                icon: const QjIcon(QjIcons.users, size: 16),
                label: Text('See ${_plural(j.interestsCount, 'interested person', 'interested people')} and their numbers'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(PosterAction a) {
    final (label, icon, _) = _look[a]!;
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
        label: Text(label, style: TextStyle(color: context.qj.rose)),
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
  static String _international(String phone, String cc) => phone.startsWith('+') ? phone.replaceAll(RegExp(r'\D'), '') : '$cc${phone.replaceAll(RegExp(r'\D'), '')}';

  Future<void> _open(BuildContext context, Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && context.mounted) showMessage(context, 'Could not open $uri');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final job = ref.watch(myLocalJobProvider(id));
    final repo = ref.watch(myLocalJobsRepositoryProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/local-jobs/my'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: const Text('Interested people'),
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
                Text('${_plural(j.interestsCount, 'person', 'people')} · ${_plural(j.contactsCount, 'call or WhatsApp', 'calls and WhatsApps')} so far', style: context.text.bodySmall),
                const SizedBox(height: 8),
                Text('They shared their number by tapping "I am interested". Call them only about this work.', style: context.text.bodySmall),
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
                              Text('${i.phone.isEmpty ? 'No number' : i.phone} · ${Fmt.ago(i.createdAt)}', style: context.text.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (i.message != null) ...[const SizedBox(height: 8), Text('"${i.message}"', style: context.text.bodyMedium)],
                    if (i.phone.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _open(context, Uri.parse('tel:+$num')),
                            icon: const QjIcon(QjIcons.call, size: 16),
                            label: const Text('Call'),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton.icon(
                            onPressed: () => _open(context, Uri.parse('https://wa.me/$num')),
                            icon: const QjIcon(QjIcons.wa, size: 16),
                            label: const Text('WhatsApp'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
          empty: EmptyState(
            icon: QjIcons.users,
            title: 'Nobody yet',
            message: j.status == 'active'
                ? 'When someone taps "I am interested", their name and number show here. Share your post on WhatsApp to reach more people.'
                : 'People can show interest once the post is live.',
          ),
        ),
      ),
    );
  }
}
