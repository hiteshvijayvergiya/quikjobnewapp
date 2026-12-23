import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/notifications/notifications_repository.dart';
import 'package:quikjob/features/notifications/notifications_screen.dart';
import 'package:quikjob/features/tools/site_page.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _n(int id, {String? readAt, String? link = '/my-ads', String createdAt = '2026-12-20T10:00:00Z'}) => {
  'id': id,
  'type': 'ad_expired',
  'title': 'Your ad has expired $id',
  'body': 'Renew it to reach buyers again.',
  'link': link,
  'readAt': readAt,
  'createdAt': createdAt,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('isSafePath (mirrors shared isSafePath)', () {
    test('allows site paths', () {
      for (final p in ['/', '/my-ads', '/account/rewards?tab=history', '/chats/12']) {
        expect(isSafePath(p), isTrue, reason: p);
      }
    });
    test('refuses other hosts and tricks', () {
      for (final p in [
        '',
        'my-ads',
        '//evil.com',
        '/.//evil.com',
        '/x/..//evil.com',
        'https://evil.com',
        r'/\evil.com',
        '/a\nb',
        'javascript:alert(1)',
        '/${'a' * 2000}',
      ]) {
        expect(isSafePath(p), isFalse, reason: p);
      }
    });
  });

  group('AppNotification.tryParse', () {
    test('reads a full row', () {
      final n = AppNotification.tryParse(_n(4, readAt: '2026-12-21T10:00:00Z'))!;
      expect((n.id, n.type, n.link, n.isRead), (4, 'ad_expired', '/my-ads', true));
      expect(n.createdAt, DateTime.utc(2026, 12, 20, 10));
    });
    test('drops unsafe links and survives missing or wrong fields', () {
      final n = AppNotification.tryParse({'id': 9, 'title': 5, 'link': '//evil.com', 'createdAt': 'nope'})!;
      expect((n.title, n.body, n.type, n.link, n.isRead, n.createdAt), ('', '', '', null, false, null));
    });
    test('skips rows without an id', () {
      expect(AppNotification.tryParse({'title': 'x'}), isNull);
      expect(AppNotification.tryParse('x'), isNull);
    });
  });

  testWidgets('inbox: unread styling, tap marks read and opens the app route, mark all read', (tester) async {
    final posts = <String>[];
    var unread = 2;
    final container = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/notifications': (_) =>
            ok([_n(1), _n(2), _n(3, readAt: '2026-12-21T10:00:00Z', link: null)], meta: {'page': 1, 'size': 20, 'total': 3, 'unreadCount': unread}),
        '/v1/me/notifications/unread-count': (_) => ok({'unreadCount': unread}),
        '/v1/me/notifications/1/read': (http.Request r) {
          posts.add(r.url.path);
          return ok({'unreadCount': --unread});
        },
        '/v1/me/notifications/read-all': (http.Request r) {
          posts.add(r.url.path);
          unread = 0;
          return ok({'unreadCount': 0});
        },
      }),
      token: 't1',
      overrides: [chatLiveProvider.overrideWithValue(null)],
    );
    addTearDown(container.dispose);
    await container.read(sessionProvider.future);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          localizationsDelegates: appLocalizationsDelegates,
          theme: buildTheme(Brightness.light),
          routerConfig: GoRouter(
            initialLocation: '/notifications',
            routes: [
              GoRoute(path: '/notifications', builder: (_, _) => const NotificationsScreen()),
              GoRoute(
                path: '/my-ads',
                builder: (_, _) => const Scaffold(body: Text('My ads screen')),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Your ad has expired 1'), findsOneWidget);
    expect(find.text('2 unread'), findsOneWidget);
    expect(find.byKey(const ValueKey('unread-dot')), findsNWidgets(2));
    expect(container.read(notificationUnreadProvider), 2);

    await tester.tap(find.text('Your ad has expired 1'));
    await tester.pumpAndSettle();
    expect(posts, ['/v1/me/notifications/1/read']);
    expect(find.text('My ads screen'), findsOneWidget);
    expect(container.read(notificationUnreadProvider), 1);

    // back on the inbox the row stays read without a reload
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('unread-dot')), findsOneWidget);

    await tester.tap(find.byTooltip('Mark all read'));
    await tester.pumpAndSettle();
    expect(posts.last, '/v1/me/notifications/read-all');
    expect(container.read(notificationUnreadProvider), 0);
    expect(find.byTooltip('Mark all read'), findsNothing);
    expect(find.text('Nothing unread'), findsOneWidget);
  });

  group('isToday (dayGroup on the web)', () {
    final now = DateTime(2026, 12, 22, 9);
    test('same calendar day is Today, any earlier day is Earlier', () {
      expect(isToday(DateTime(2026, 12, 22, 0, 1), now: now), isTrue);
      expect(isToday(DateTime(2026, 12, 21, 23, 59), now: now), isFalse);
      expect(isToday(DateTime(2025, 12, 22, 9), now: now), isFalse);
      expect(isToday(null, now: now), isFalse);
    });
  });

  testWidgets('inbox: rows are grouped under Today and Earlier', (tester) async {
    final today = DateTime.now().toUtc().toIso8601String();
    final container = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/notifications': (_) => ok(
          [_n(1, createdAt: today), _n(2, createdAt: today), _n(3), _n(4)],
          meta: {'page': 1, 'size': 20, 'total': 4, 'unreadCount': 4},
        ),
        '/v1/me/notifications/unread-count': (_) => ok({'unreadCount': 4}),
      }),
      token: 't1',
      overrides: [chatLiveProvider.overrideWithValue(null)],
    );
    addTearDown(container.dispose);
    await container.read(sessionProvider.future);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(localizationsDelegates: appLocalizationsDelegates, theme: buildTheme(Brightness.light), home: const NotificationsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Earlier'), findsOneWidget);
    double y(Finder f) => tester.getTopLeft(f).dy;
    expect(y(find.text('Today')), lessThan(y(find.text('Your ad has expired 1'))));
    expect(y(find.text('Your ad has expired 2')), lessThan(y(find.text('Earlier'))));
    expect(y(find.text('Earlier')), lessThan(y(find.text('Your ad has expired 3'))));
  });

  testWidgets('inbox: empty state', (tester) async {
    final container = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/notifications': (_) => ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0, 'unreadCount': 0}),
        '/v1/me/notifications/unread-count': (_) => ok({'unreadCount': 0}),
      }),
      token: 't1',
      overrides: [chatLiveProvider.overrideWithValue(null)],
    );
    addTearDown(container.dispose);
    await container.read(sessionProvider.future);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(localizationsDelegates: appLocalizationsDelegates, theme: buildTheme(Brightness.light), home: const NotificationsScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('No notifications yet'), findsOneWidget);
  });
}
