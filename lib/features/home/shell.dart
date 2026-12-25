import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import '../chats/chat_live.dart';
import '../notifications/notifications_repository.dart';

/// The tabs: Home, Jobs, Post, Chats (unread messages), Account (unread notifications). A bar at the bottom on phones,
/// a rail at the side from 600 dp up. The current tab sits on one pill that slides to the next.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  static const _icons = [QjIcons.home, QjIcons.brief, QjIcons.plus, QjIcons.chat, QjIcons.user];
  static const _post = 2;
  static const _chats = 3;
  static const _account = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final l = context.l10n;
    final labels = [l.navHome, l.navJobs, l.navPost, l.navChats, l.navAccount];
    final chatUnread = ref.watch(chatUnreadProvider);
    final notifUnread = ref.watch(notificationUnreadProvider);
    final size = MediaQuery.sizeOf(context);
    final rail = size.width >= 600;

    final tabs = [
      for (final (i, icon) in _icons.indexed)
        Expanded(
          child: _TabButton(
            icon: icon,
            label: labels[i],
            on: i == shell.currentIndex,
            main: i == _post,
            unread: switch (i) {
              _chats => chatUnread,
              _account => notifUnread,
              _ => 0,
            },
            // the count is read out with the tab's name
            unreadLabel: (n) => i == _account ? l.accountUnreadTooltip(n) : l.navUnreadTooltip(labels[i], n),
            // a second tap on the current tab goes back to its first screen
            onTap: () {
              if (i == _post) ref.read(postTabOpenedProvider.notifier).bump();
              shell.goBranch(i, initialLocation: i == shell.currentIndex);
            },
          ),
        ),
    ];

    final along = -1 + 2 * shell.currentIndex / (_icons.length - 1);
    final strip = Stack(
      children: [
        Positioned.fill(
          child: AnimatedAlign(
            duration: Duration(milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 280),
            curve: Curves.easeOutCubic,
            alignment: rail ? Alignment(0, along) : AlignmentDirectional(along, 0),
            child: FractionallySizedBox(
              widthFactor: rail ? 1 : 1 / _icons.length,
              heightFactor: rail ? 1 / _icons.length : 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
                child: DecoratedBox(
                  decoration: BoxDecoration(color: c.chosen, borderRadius: BorderRadius.circular(QjRadius.lg)),
                ),
              ),
            ),
          ),
        ),
        rail ? Column(children: tabs) : Row(children: tabs),
      ],
    );

    if (rail) {
      return Scaffold(
        body: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: c.surface,
                border: BorderDirectional(end: BorderSide(color: c.line)),
              ),
              child: SafeArea(
                right: false,
                left: false,
                child: SizedBox(
                  width: 92,
                  child: Column(
                    children: [
                      // a phone on its side has no height to spare for the mark
                      if (size.height >= 480) const Padding(padding: EdgeInsets.only(top: 16, bottom: 20), child: QjLogoMark(size: 40)),
                      Flexible(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 72.0 * 5),
                          child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: strip),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(child: shell),
          ],
        ),
      );
    }
    return Scaffold(
      body: shell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surface,
          boxShadow: [BoxShadow(color: QjTokensLight.ink.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -4))],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: SizedBox(height: 68, child: strip),
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.icon,
    required this.label,
    required this.on,
    required this.main,
    required this.unread,
    required this.unreadLabel,
    required this.onTap,
  });
  final String icon, label;

  /// [main] is the Post button: always a sky circle.
  final bool on, main;
  final int unread;
  final String Function(int n) unreadLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final night = Theme.of(context).brightness == Brightness.dark;
    // sky on the ink pill; by night the pill itself is sky
    final tint = !on ? c.ink3 : (night ? c.onChosen : c.sky);
    final name = unread > 0 ? unreadLabel(unread) : label;
    return Semantics(
      button: true,
      selected: on,
      label: name,
      excludeSemantics: true,
      onTap: onTap,
      child: Tooltip(
        message: name,
        child: InkWell(
          borderRadius: BorderRadius.circular(QjRadius.lg),
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 30,
                child: Center(
                  child: main
                      ? Container(
                          width: 30,
                          height: 30,
                          alignment: Alignment.center,
                          // ink on sky, never white on sky
                          decoration: BoxDecoration(color: on && night ? c.onChosen : c.sky, shape: BoxShape.circle),
                          child: QjIcon(icon, size: 18, color: on && night ? c.sky : QjTokensLight.onSky),
                        )
                      : Badge(
                          isLabelVisible: unread > 0,
                          label: Text(unread > 99 ? '99+' : '$unread'),
                          backgroundColor: c.rose,
                          textColor: QjTokensLight.white,
                          child: QjIcon(icon, size: 22, color: tint),
                        ),
                ),
              ),
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.2,
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelSmall?.copyWith(fontSize: 11.5, letterSpacing: 0, color: on ? c.onChosen : c.ink2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
