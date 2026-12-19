import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ui/theme.dart';
import '../features/bootstrap/splash_screen.dart';
import 'providers.dart';
import 'router.dart';
import 'theme_mode.dart';

class QuikJobApp extends ConsumerWidget {
  const QuikJobApp({super.key});

  static final _light = buildTheme(Brightness.light);
  static final _dark = buildTheme(Brightness.dark);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(appDataProvider).value;
    return MaterialApp.router(
      title: data?.settings.siteName ?? 'QuikJob',
      debugShowCheckedModeBanner: false,
      theme: _light,
      darkTheme: _dark,
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        // general.maintenance: the whole app shows one screen until staff turn it off
        if (data != null && data.settings.maintenance) {
          return MaintenanceScreen(siteName: data.settings.siteName, onRetry: () => ref.invalidate(appDataProvider));
        }
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
