import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ads/house_ads.dart';
import '../core/config/public_settings.dart';
import '../core/ui/theme.dart';
import '../features/auth/session.dart';
import '../core/config/app_update.dart';
import '../features/bootstrap/splash_screen.dart';
import '../features/bootstrap/update_screen.dart';
import '../features/chats/chat_live.dart';
import '../features/notifications/notifications_repository.dart';
import '../features/notifications/push.dart';
import '../features/notifications/push_phone.dart';
import '../features/notifications/reminders.dart';
import '../features/tools/site_page.dart';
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
  late final List<StreamSubscription<Object?>> _push;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => unawaited(ref.read(sessionProvider.notifier).restore()),
      onHide: () {
        unawaited(ref.read(trackerProvider).flush());
        // no live chat connection in the background; it reopens (and catches up) when the app is back
        unawaited(ref.read(chatLiveProvider)?.stop());
      },
      onShow: () {
        // own ads start and end on their days
        ref.invalidate(houseAdsProvider);
        unawaited(ref.read(chatLiveProvider)?.start());
        // notifications made while the app was away: the bell shows the new number
        unawaited(ref.read(notificationUnreadProvider.notifier).refresh());
        unawaited(ref.read(pushProvider.notifier).recheck());
      },
    );
    final phone = ref.read(pushPhoneProvider);
    _push = [phone.received.listen(_showPush), phone.taps.listen(_openPush)];
  }

  /// A push while the app is open: a pop-up, unless the person is looking at that very chat.
  void _showPush(PushMessage m) {
    if (m.data['conversationId'] != null && ref.read(routerProvider).state.uri.path == m.data['url']) return;
    unawaited(ref.read(pushPhoneProvider).show(m));
  }

  Future<void> _openPush(PushData data) async {
    // the tap may have started the app: the splash screen goes first
    await ref.read(appDataProvider.future);
    await ref.read(sessionProvider.future);
    while (mounted && ref.read(routerProvider).state.uri.path == '/splash') {
      await WidgetsBinding.instance.endOfFrame;
    }
    if (int.tryParse('${data['notificationId']}') case final id?) unawaited(ref.read(notificationUnreadProvider.notifier).markRead(id));
    final context = rootContext;
    if (context != null && context.mounted) await openInternalLink(context, ref, pushPath(data));
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    for (final s in _push) {
      unawaited(s.cancel());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(appDataProvider).value;
    // keeps this phone's push token in step with who is signed in
    ref.listen(pushProvider, (_, _) {});
    ref.listen(languageSyncProvider, (_, _) {});
    return MaterialApp.router(
      title: (data?.settings ?? const PublicSettings({})).siteName,
      debugShowCheckedModeBanner: false,
      theme: _light,
      darkTheme: _dark,
      themeMode: ref.watch(themeModeProvider),
      // the person's pick, else by country: Hinglish in India, English elsewhere
      locale: ref.watch(screenLocaleProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        appL10n = AppLocalizations.of(context);
        // general.maintenance: the whole app shows one screen until staff turn it off
        if (data != null && data.settings.maintenance) {
          return MaintenanceScreen(siteName: data.settings.siteName, onRetry: () => ref.invalidate(appDataProvider));
        }
        // app.<platform>_min_version / _latest_version: too old must update, a little old is asked to
        final update = data == null ? AppUpdate.none : appUpdateNow(data.settings);
        if (update == AppUpdate.force) return UpdateScreen(settings: data!.settings, ios: Platform.isIOS);
        final page = ButtonsShade(child: child ?? const SizedBox.shrink());
        return AnnotatedRegion(
          value: systemBars(Theme.of(context).brightness),
          child: update == AppUpdate.soft ? SoftUpdate(settings: data!.settings, ios: Platform.isIOS, child: page) : page,
        );
      },
    );
  }
}
