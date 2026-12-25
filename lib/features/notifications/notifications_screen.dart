import 'dart:async';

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
import '../auth/session.dart';
import '../tools/site_page.dart';
import 'notifications_repository.dart';

/// Icon and colour per NotificationType, as the web draws them (NOTIFICATION_UI in web/src/lib/notifications.ts).
(String icon, Color fg, Color bg) notificationLook(String type, QjColors c) => switch (type) {
  'ad_approved' || 'local_job_approved' => (QjIcons.checkCircle, c.mint, c.mint50),
  'ad_rejected' || 'local_job_rejected' || 'system_alert' => (QjIcons.alert, c.rose, c.rose50),
  'ad_expired' || 'local_job_expired' || 'reminder' => (QjIcons.clock, c.marigold, c.marigold50),
  'local_work' => (QjIcons.hand, c.cobalt, c.cobalt50),
  'support_reply' => (QjIcons.chat, c.cobalt, c.cobalt50),
  'blog' => (QjIcons.news, c.cobalt, c.cobalt50),
  'new_applicant' => (QjIcons.users, c.cobalt, c.cobalt50),
  'application_update' || 'job_alert' || 'job_match' => (QjIcons.brief, c.cobalt, c.cobalt50),
  'candidate_invite' => (QjIcons.chat, c.cobalt, c.cobalt50),
  'invite_answer' => (QjIcons.users, c.cobalt, c.cobalt50),
  'search_alert' => (QjIcons.search, c.cobalt, c.cobalt50),
  'chat_offer' => (QjIcons.rupee, c.cobalt, c.cobalt50),
  'coins_invite' => (QjIcons.coin, c.marigold, c.marigold50),
  'campaign' => (QjIcons.megaphone, c.cobalt, c.cobalt50),
  'verification' => (QjIcons.shield, c.mint, c.mint50),
  'review' => (QjIcons.star, c.marigold, c.marigold50),
  'account_limits' => (QjIcons.lock, c.rose, c.rose50),
  'new_sign_in' => (QjIcons.shield, c.marigold, c.marigold50),
  'staff_message' => (QjIcons.mail, c.cobalt, c.cobalt50),
  'account_viewed' => (QjIcons.eye, c.marigold, c.marigold50),
  'game_reminder' => (QjIcons.game, c.marigold, c.marigold50),
  _ => (QjIcons.bell, c.cobalt, c.cobalt50),
};

/// Today or Earlier for a row, as dayGroup on the web (which uses India time; the app uses the phone's).
bool isToday(DateTime? time, {DateTime? now}) {
  if (time == null) return false;
  final t = time.toLocal(), n = (now ?? DateTime.now()).toLocal();
  return t.year == n.year && t.month == n.month && t.day == n.day;
}

/// /notifications (web page and prototype #/notifications): the inbox, newest first in Today / Earlier groups, All / Unread, mark all read.
/// Tapping a row marks it read and opens its link: the app's screen when there is one, else the web page.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  var _unreadOnly = false;

  /// Bumped to load the list again (after mark all read).
  var _round = 0;

  /// Rows read here since the page loaded, so they turn grey without a reload.
  final _read = <int>{};
  var _busy = false;

  Future<void> _markAll() async {
    setState(() => _busy = true);
    try {
      final n = await ref.read(notificationsRepositoryProvider).markAllRead();
      ref.read(notificationUnreadProvider.notifier).set(n);
      if (mounted) setState(() => _round++);
    } on Exception catch (e) {
      if (mounted) showMessage(context, errorText(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(AppNotification n) async {
    if (!n.isRead && _read.add(n.id)) {
      setState(() {});
      // fire and forget, as on the web: the link opens either way
      unawaited(ref.read(notificationUnreadProvider.notifier).markRead(n.id));
    }
    final link = n.link;
    if (link != null) await openInternalLink(context, ref, link);
  }

  void _back() => context.canPop() ? context.pop() : context.go('/');

  @override
  Widget build(BuildContext context) {
    final signedIn = ref.watch(sessionProvider).value != null;
    final unread = ref.watch(notificationUnreadProvider);
    final size = ref.watch(settingsProvider).notificationsPageSize;
    final l = context.l10n;

    final Widget body;
    if (!signedIn) {
      // the router sends guests to log in; this shows if the session ends while the screen is open
      body = EmptyState(
        icon: QjIcons.bell,
        title: l.notifLoginTitle,
        message: l.notifEmptyBody,
        action: FilledButton(
          onPressed: () => context.go(Uri(path: '/auth/login', queryParameters: {'from': '/notifications'}).toString()),
          child: Text(l.commonLogIn),
        ),
      );
    } else {
      body = PagedList<AppNotification>(
        queryKey: (_unreadOnly, _round),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        separator: 8,
        sectionOf: (n) => isToday(n.createdAt) ? l.notifToday : l.notifEarlier,
        header: _Header(
          unread: unread,
          unreadOnly: _unreadOnly,
          onFilter: (v) => setState(() {
            _unreadOnly = v;
            _read.clear();
          }),
        ),
        load: (page) async {
          final res = await ref.read(notificationsRepositoryProvider).list(page: page, size: size, unreadOnly: _unreadOnly);
          ref.read(notificationUnreadProvider.notifier).set(res.unreadCount);
          if (page == 1) _read.clear();
          return (res.rows, res.total);
        },
        itemBuilder: (context, n) =>
            NotificationTile(key: ValueKey('notification-${n.id}'), n: n, read: n.isRead || _read.contains(n.id), onTap: () => _open(n)),
        empty: _unreadOnly
            ? EmptyState(
                icon: QjIcons.check2,
                title: l.notifNothingUnread,
                message: l.notifReadEverything,
                action: OutlinedButton(onPressed: () => setState(() => _unreadOnly = false), child: Text(l.commonShowAll)),
              )
            : EmptyState(
                icon: QjIcons.bell,
                title: l.notifEmptyTitle,
                message: l.notifEmptyBody,
                action: FilledButton(onPressed: () => context.go('/'), child: Text(l.commonGoHome)),
              ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: l.commonBack, onPressed: _back, icon: const QjIcon(QjIcons.arrowL, size: 22)),
        title: IconTitle(l.notifTitle, icon: 'account/notifications'),
        actions: [
          if (signedIn && unread > 0)
            // icon only: with a label the title was cut to "Notif…" on a phone in Hinglish
            IconButton(
              tooltip: l.notifMarkAllRead,
              onPressed: _busy ? null : _markAll,
              icon: _busy
                  ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const QjIcon(QjIcons.check2, size: 20),
            ),
          if (signedIn)
            IconButton(
              tooltip: l.notifSettings,
              onPressed: () => context.push('/account/notifications'),
              icon: const QjIcon(QjIcons.cog, size: 20),
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: body,
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.unread, required this.unreadOnly, required this.onFilter});
  final int unread;
  final bool unreadOnly;
  final ValueChanged<bool> onFilter;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget chip(String label, bool on) => Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(label: Text(label), selected: unreadOnly == on, showCheckmark: false, onSelected: (_) => onFilter(on)),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(unread > 0 ? l.notifUnreadCount(unread) : l.notifNothingUnread, style: context.text.bodyMedium),
          const SizedBox(height: 8),
          Row(children: [chip(l.notifAll, false), chip(l.notifUnread, true)]),
        ],
      ),
    );
  }
}

/// One inbox row: tinted icon, title, body, time, and a dot while unread.
class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.n, required this.read, required this.onTap});
  final AppNotification n;
  final bool read;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final (icon, fg, bg) = notificationLook(n.type, c);
    final when = n.createdAt == null ? null : Fmt.ago(n.createdAt);
    return Semantics(
      button: true,
      label: read ? null : context.l10n.notifUnread,
      child: Material(
        color: read ? c.surface : c.cobalt50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QjRadius.md),
          side: BorderSide(color: read ? c.line : c.cobalt100),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: QjIcon(icon, size: 20, color: fg),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.title,
                        style: context.text.titleSmall?.copyWith(fontWeight: read ? FontWeight.w600 : FontWeight.w800, color: c.ink),
                      ),
                      if (n.body.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(n.body, style: context.text.bodyMedium?.copyWith(color: c.ink2)),
                      ],
                      if (when != null) ...[const SizedBox(height: 4), Text(when, style: context.text.bodySmall?.copyWith(color: c.ink3))],
                    ],
                  ),
                ),
                if (!read)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8, top: 6),
                    child: Container(
                      key: const ValueKey('unread-dot'),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(color: c.cobalt, shape: BoxShape.circle),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
