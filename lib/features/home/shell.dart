import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import '../chats/chat_live.dart';
import '../notifications/notifications_repository.dart';

/// The bottom tab bar from the prototype: Home, Jobs, Post (raised), Chats (unread messages), Account (unread notifications).
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  static const _icons = [QjIcons.home, QjIcons.brief, QjIcons.plus, QjIcons.chat, QjIcons.user];
  static const _chats = 3;
  static const _account = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final l = context.l10n;
    final labels = [l.navHome, l.navJobs, l.navPost, l.navChats, l.navAccount];
    final chatUnread = ref.watch(chatUnreadProvider);
    final notifUnread = ref.watch(notificationUnreadProvider);
    int unreadOf(int i) => switch (i) {
      _chats => chatUnread,
      _account => notifUnread,
      _ => 0,
    };
    Widget badged(int i, Widget icon) {
      final n = unreadOf(i);
      return n > 0 ? Badge(label: Text(n > 99 ? '99+' : '$n'), backgroundColor: c.rose, child: icon) : icon;
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: c.line)),
        ),
        child: NavigationBar(
          selectedIndex: shell.currentIndex,
          // a second tap on the current tab goes back to its first screen
          onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
          destinations: [
            for (final (i, icon) in _icons.indexed)
              NavigationDestination(
                label: labels[i],
                // the count is read out with the tab's name
                tooltip: switch (unreadOf(i)) {
                  0 => null,
                  final n when i == _account => l.accountUnreadTooltip(n),
                  final n => l.navUnreadTooltip(labels[i], n),
                },
                icon: i == 2
                    ? Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(color: c.sky, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        // ink on sky, never white on sky
                        child: QjIcon(icon, size: 22, color: const Color(0xFF0B1530)),
                      )
                    : badged(i, QjIcon(icon, size: 22, color: c.ink3)),
                selectedIcon: i == 2 ? null : badged(i, QjIcon(icon, size: 22, color: c.cobalt)),
              ),
          ],
        ),
      ),
    );
  }
}
