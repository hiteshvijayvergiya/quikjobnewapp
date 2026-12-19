import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';

/// The bottom tab bar from the prototype: Home, Jobs, Post (raised), Chats, Account.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  static const _tabs = [(QjIcons.home, 'Home'), (QjIcons.brief, 'Jobs'), (QjIcons.plus, 'Post'), (QjIcons.chat, 'Chats'), (QjIcons.user, 'Account')];

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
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
                label: label,
                icon: i == 2
                    ? Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(color: c.cobalt, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: QjIcon(icon, size: 22, color: Colors.white),
                      )
                    : QjIcon(icon, size: 22, color: c.ink3),
                selectedIcon: i == 2 ? null : QjIcon(icon, size: 22, color: c.cobalt),
              ),
          ],
        ),
      ),
    );
  }
}
