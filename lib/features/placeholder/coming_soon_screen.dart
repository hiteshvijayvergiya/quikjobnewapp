import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ui/qj_icon.dart';
import '../../core/ui/widgets.dart';

/// A route that is planned but not built yet. The path already matches the web, so links and
/// deep links land here today and on the real screen once that module ships.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.title, this.icon = QjIcons.sparkle, this.showBack = true});
  final String title;
  final String icon;

  /// Tabs in the bottom bar have no back button.
  final bool showBack;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(title),
      automaticallyImplyLeading: false,
      leading: showBack
          ? IconButton(
              tooltip: 'Back',
              onPressed: () => context.canPop() ? context.pop() : context.go('/'),
              icon: const QjIcon(QjIcons.arrowL, size: 22),
            )
          : null,
    ),
    body: EmptyState(icon: icon, title: '$title is coming soon', message: 'This part of the app is on its way. Use the website for it until then.'),
  );
}
