import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/config/public_settings.dart';
import '../core/ui/theme.dart';
import '../features/bootstrap/splash_screen.dart';
import '../features/chats/chat_live.dart';
import '../features/notifications/notifications_repository.dart';
import '../l10n/l10n.dart';
import 'locale.dart';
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
    _lifecycle = AppLifecycleListener(
      onHide: () {
        unawaited(ref.read(trackerProvider).flush());
        // no live chat connection in the background; it reopens (and catches up) when the app is back
        unawaited(ref.read(chatLiveProvider)?.stop());
      },
      onShow: () {
        unawaited(ref.read(chatLiveProvider)?.start());
        // notifications made while the app was away: the bell shows the new number
        unawaited(ref.read(notificationUnreadProvider.notifier).refresh());
      },
    );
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
      title: (data?.settings ?? const PublicSettings({})).siteName,
      debugShowCheckedModeBanner: false,
      theme: _light,
      darkTheme: _dark,
      themeMode: ref.watch(themeModeProvider),
      // the person's pick, else by country: Hinglish in India, English elsewhere
      locale: ref.watch(localeProvider) ?? ref.watch(autoLocaleProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        appL10n = AppLocalizations.of(context);
        // general.maintenance: the whole app shows one screen until staff turn it off
        if (data != null && data.settings.maintenance) {
          return MaintenanceScreen(siteName: data.settings.siteName, onRetry: () => ref.invalidate(appDataProvider));
        }
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
