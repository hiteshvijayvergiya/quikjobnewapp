import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ui/theme.dart';
import '../features/bootstrap/splash_screen.dart';
import 'providers.dart';
import 'router.dart';
import 'theme_mode.dart';

class QuikJobApp extends ConsumerStatefulWidget {
  const QuikJobApp({super.key});

  @override
  ConsumerState<QuikJobApp> createState() => _QuikJobAppState();
}

class _QuikJobAppState extends ConsumerState<QuikJobApp> {
  static final _light = buildTheme(Brightness.light);
  static final _dark = buildTheme(Brightness.dark);

  // queued usage events go up when the app leaves the screen; it may be killed after that
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: () => ref.read(trackerProvider).flush());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
