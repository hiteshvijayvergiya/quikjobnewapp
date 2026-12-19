import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../chats/chat_live.dart';

/// The bottom tab bar from the prototype: Home, Jobs, Post (raised), Chats (with the unread count), Account.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  static const _tabs = [(QjIcons.home, 'Home'), (QjIcons.brief, 'Jobs'), (QjIcons.plus, 'Post'), (QjIcons.chat, 'Chats'), (QjIcons.user, 'Account')];
  static const _chats = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final unread = ref.watch(chatUnreadProvider);
    Widget badged(int i, Widget icon) =>
        i == _chats && unread > 0 ? Badge(label: Text(unread > 99 ? '99+' : '$unread'), backgroundColor: c.rose, child: icon) : icon;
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
            for (final (i, (icon, label)) in _tabs.indexed)
              NavigationDestination(
                // the count is read out with the tab's name
                label: label,
                tooltip: i == _chats && unread > 0 ? '$label, $unread unread' : null,
                icon: i == 2
                    ? Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(color: c.cobalt, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: QjIcon(icon, size: 22, color: Colors.white),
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
