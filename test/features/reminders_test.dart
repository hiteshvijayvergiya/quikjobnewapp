import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/app/router.dart';
import 'package:quikjob/core/ui/qj_icon.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/jobs/apply_screen.dart';
import 'package:quikjob/features/notifications/notifications_screen.dart';
import 'package:quikjob/features/notifications/reminders.dart';
import 'package:quikjob/features/tools/site_page.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final calls = <(String, Object?)>[];
  http.Response record(http.Request r) {
    calls.add((r.url.path, jsonDecode(r.body)));
    return ok({'ok': true});
  }

  setUp(calls.clear);

  Future<ProviderContainer> start({String? token = 't1', Map<String, Object> prefs = const {'onboarding.done': true}, bool down = false}) async {
    final c = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/notifications/unread-count': (_) => ok({'unreadCount': 0}),
        '/v1/me/language': (r) => down ? apiError(500, 'internal', 'Down') : record(r),
        '/v1/me/started': record,
        '/v1/jobs/driver-1': (_) => ok({
          'id': 41,
          'slug': 'driver-1',
          'title': 'Driver',
          'description': 'Drive the school van.',
          'applyOpen': true,
          'company': {'name': 'Asha Travels'},
          'questions': <Object>[],
        }),
      }),
      token: token,
      prefs: prefs,
      overrides: [chatLiveProvider.overrideWithValue(null)],
    );
    addTearDown(c.dispose);
    await c.read(sessionProvider.future);
    return c;
  }

  test('the language goes up at start and on a change, in the shared form; never for a guest', () async {
    final c = await start();
    c.listen(languageSyncProvider, (_, _) {});
    await c.read(languageSyncProvider.future);
    await c.read(localeProvider.notifier).set(hinglish);
    await c.read(languageSyncProvider.future);
    expect(calls.map((x) => x.$2), [
      {'language': 'en'},
      {'language': 'hi_Latn'},
    ]);
    calls.clear();
    final guest = await start(token: null);
    await guest.read(languageSyncProvider.future);
    expect(calls, isEmpty);
  });

  test('a failed report is quiet', () async {
    final c = await start(down: true);
    await expectLater(c.read(languageSyncProvider.future), completes);
  });

  testWidgets('opening the apply form says which job, and nothing else', (tester) async {
    final c = await start();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          theme: buildTheme(Brightness.light),
          home: const ApplyScreen(slug: 'driver-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(calls.single.$1, '/v1/me/started');
    expect(calls.single.$2, {'kind': 'apply_job', 'jobId': 41});
  });

  testWidgets('a reminder opens the screen it is about, also a tab, from the inbox', (tester) async {
    expect(notificationLook('reminder', QjColors.light).$1, QjIcons.clock);
    final c = await start();
    await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    final router = c.read(routerProvider);
    // the links of the built-in messages that have a screen in the app
    for (final link in [
      '/',
      '/chats',
      '/account',
      '/post',
      '/my-ads',
      '/my-ads/7/edit',
      '/local-jobs/my',
      '/local-jobs/post',
      '/local-jobs/my/7/edit',
      '/account/contact',
      '/jobs/driver-1/apply',
    ]) {
      router.go('/');
      await tester.pump(const Duration(seconds: 1));
      unawaited(router.push('/notifications'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      final inbox = tester.element(find.byType(NotificationsScreen));
      await openInternalLink(inbox, tester.state<ConsumerState>(find.byType(NotificationsScreen)).ref, link);
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull, reason: link);
      expect(router.state.uri.path, link);
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
