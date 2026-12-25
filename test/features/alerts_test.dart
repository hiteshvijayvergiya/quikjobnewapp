import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/router.dart';
import 'package:quikjob/core/ui/qj_icon.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/ads/ads_list_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/jobs/jobs_list_screen.dart';
import 'package:quikjob/features/notifications/notifications_screen.dart';
import 'package:quikjob/features/saved/alerts_repository.dart';
import 'package:quikjob/features/saved/alerts_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

typedef _Routes = Map<String, http.Response Function(http.Request)>;

Map<String, dynamic> _alert(int id, String name, Map<String, dynamic> query, {bool active = true}) => {
  'id': id,
  'name': name,
  'query': query,
  'frequency': 'daily',
  'active': active,
  'lastSentAt': null,
  'createdAt': '2026-12-10T10:00:00Z',
};

Map<String, dynamic> _job(int id) => {
  'id': id,
  'slug': 'driver-$id',
  'title': 'Delivery Driver $id',
  'company': {'name': 'Nimbus', 'verified': false},
  'city': {'slug': 'indore', 'name': 'Indore'},
};

_Routes _me({String accountType = 'seeker'}) => {
  '/v1/auth/me': (_) => ok({'id': 3, 'accountType': accountType, 'status': 'active', 'name': 'Ravi Kumar'}),
};

Future<ProviderContainer> _container(_Routes routes, {bool signedIn = true}) async {
  final c = await testContainer(fakeApi(routes), token: signedIn ? 't1' : null, overrides: [chatLiveProvider.overrideWithValue(null)]);
  await c.read(sessionProvider.future);
  return c;
}

Widget _host(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        for (final kind in AlertKind.values) ...[
          GoRoute(
            path: kind.path,
            builder: (_, _) => AlertsScreen(kind: kind),
          ),
          GoRoute(
            path: '${kind.path}/:id',
            builder: (_, s) => AlertMatchesScreen(kind: kind, id: int.parse(s.pathParameters['id']!), name: s.extra as String?),
          ),
        ],
        GoRoute(path: '/jobs', builder: (_, _) => const JobsListScreen()),
        GoRoute(path: '/ads', builder: (_, _) => const AdsListScreen()),
        GoRoute(
          path: '/auth/login',
          builder: (_, s) => Scaffold(body: Text('Login from ${s.uri.queryParameters['from']}')),
        ),
      ],
    ),
  ),
);

void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(900, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

void main() {
  group('job alerts', () {
    testWidgets('list with summary, switch off, delete asks first, tap shows matching jobs', (tester) async {
      _tall(tester);
      final calls = <String>[];
      var rows = [
        _alert(1, 'Drivers in Indore', {
          'q': 'driver',
          'city': 'indore',
          'type': ['full_time'],
        }),
      ];
      final c = await _container({
        ..._me(),
        '/v1/me/job-alerts': (_) => ok(rows),
        '/v1/me/job-alerts/1': (req) {
          calls.add('${req.method} ${req.body}');
          if (req.method == 'DELETE') rows = [];
          return ok({'id': 1});
        },
        '/v1/me/job-alerts/1/jobs': (_) => ok([_job(7)], meta: {'page': 1, 'size': 20, 'total': 1}),
      });
      await tester.pumpWidget(_host(c, '/employee/alerts'));
      await tester.pumpAndSettle();

      expect(find.text('Job alerts'), findsOneWidget);
      expect(find.text('Drivers in Indore'), findsOneWidget);
      expect(find.textContaining('Indore · “driver”'), findsOneWidget);
      expect(find.text('Daily'), findsOneWidget);

      await _tap(tester, find.byType(Switch));
      expect(calls, ['PATCH {"active":false}']);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

      // cancelled, then confirmed
      await _tap(tester, find.byTooltip('Delete Drivers in Indore'));
      expect(find.text('Delete “Drivers in Indore”?'), findsOneWidget);
      await _tap(tester, find.text('Keep it'));
      expect(calls.where((x) => x.startsWith('DELETE')), isEmpty);
      await _tap(tester, find.byTooltip('Delete Drivers in Indore'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Delete'));
      expect(calls.last, startsWith('DELETE'));
      expect(find.text('No job alerts yet'), findsOneWidget, reason: 'the list loaded again');

      rows = [
        _alert(1, 'Drivers in Indore', {'q': 'driver'}),
      ];
      c.invalidate(alertsProvider(AlertKind.jobs));
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Drivers in Indore'));
      expect(find.text('Delivery Driver 7'), findsOneWidget);
    });

    testWidgets('a failed switch goes back and shows the API message', (tester) async {
      _tall(tester);
      final c = await _container({
        ..._me(),
        '/v1/me/job-alerts': (_) => ok([
          _alert(1, 'Drivers', {'q': 'driver'}),
        ]),
        '/v1/me/job-alerts/1': (_) => apiError(500, 'internal', 'Something broke.'),
      });
      await tester.pumpWidget(_host(c, '/employee/alerts'));
      await tester.pumpAndSettle();
      await _tap(tester, find.byType(Switch));
      expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
      expect(find.text('Something broke.'), findsOneWidget);
    });

    testWidgets('error with retry, and business accounts are told alerts are for seekers', (tester) async {
      _tall(tester);
      var fail = true;
      final c = await _container({..._me(), '/v1/me/job-alerts': (_) => fail ? apiError(500, 'internal', 'Something broke.') : ok(<Object>[])});
      await tester.pumpWidget(_host(c, '/employee/alerts'));
      await tester.pumpAndSettle();
      expect(find.text('Could not load this'), findsOneWidget);
      fail = false;
      await _tap(tester, find.text('Try again'));
      expect(find.text('No job alerts yet'), findsOneWidget);

      final biz = await _container(_me(accountType: 'employer'));
      await tester.pumpWidget(_host(biz, '/employee/alerts'));
      await tester.pumpAndSettle();
      expect(find.text('Job alerts are for job seekers'), findsOneWidget);
    });

    testWidgets('create from the jobs search saves its filters; guests log in first', (tester) async {
      _tall(tester);
      Object? body;
      final routes = {
        ..._me(),
        '/v1/jobs': (_) => ok([_job(7)], meta: {'page': 1, 'size': 20, 'total': 1}),
        '/v1/me/job-alerts': (http.Request req) {
          body = jsonDecode(req.body);
          return ok(_alert(5, 'x', {'q': 'driver'}));
        },
        '/v1/events': (_) => ok({'accepted': 1, 'rejected': 0}),
      };
      final c = await _container(routes);
      await tester.pumpWidget(_host(c, '/jobs'));
      await tester.pumpAndSettle();

      // nothing to alert on yet
      expect(tester.widget<IconButton>(find.ancestor(of: find.byTooltip('Create alert'), matching: find.byType(IconButton))).onPressed, isNull);
      await tester.enterText(find.byType(TextField), 'driver');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      await _tap(tester, find.byTooltip('Create alert'));
      expect(find.text('Create job alert'), findsOneWidget);
      await tester.enterText(find.widgetWithText(TextFormField, 'Name'), '');
      await _tap(tester, find.widgetWithText(FilledButton, 'Save'));
      expect(find.text('Enter a name.'), findsOneWidget);
      await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Driver jobs');
      await _tap(tester, find.text('Weekly'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Save'));
      expect(body, {
        'name': 'Driver jobs',
        'query': {'q': 'driver'},
        'frequency': 'weekly',
        'active': true,
      });
      expect(find.text('Job alert created'), findsOneWidget);

      final guest = await _container(routes, signedIn: false);
      await tester.pumpWidget(_host(guest, '/jobs'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'driver');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      await _tap(tester, find.byTooltip('Create alert'));
      expect(find.text('Login from /jobs'), findsOneWidget);
    });
  });

  group('saved ad searches', () {
    testWidgets('list, delete, empty state', (tester) async {
      _tall(tester);
      var rows = [
        _alert(2, 'Cars in Indore', {'vertical': 'vehicles', 'city': 'indore'}),
      ];
      final c = await _container({
        ..._me(),
        '/v1/me/listing-searches': (_) => ok(rows),
        '/v1/me/listing-searches/2': (req) {
          if (req.method == 'DELETE') rows = [];
          return ok({'id': 2});
        },
      });
      await tester.pumpWidget(_host(c, '/saved/searches'));
      await tester.pumpAndSettle();
      expect(find.text('Saved searches'), findsOneWidget);
      expect(find.text('Cars in Indore'), findsOneWidget);
      expect(find.textContaining('Indore'), findsNWidgets(2));

      await _tap(tester, find.byTooltip('Delete Cars in Indore'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Delete'));
      expect(find.text('No saved searches'), findsOneWidget);
      await _tap(tester, find.text('Search ads'));
      expect(find.byType(AdsListScreen), findsOneWidget);
    });

    testWidgets('save from the ads search', (tester) async {
      _tall(tester);
      Object? body;
      final c = await _container({
        ..._me(),
        '/v1/listings': (_) => ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0}),
        '/v1/me/listing-searches': (http.Request req) {
          body = jsonDecode(req.body);
          return ok(_alert(9, 'x', {'q': 'sofa'}));
        },
        '/v1/events': (_) => ok({'accepted': 1, 'rejected': 0}),
      });
      await tester.pumpWidget(_host(c, '/ads'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'sofa');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      await _tap(tester, find.byTooltip('Save search'));
      expect(find.text('Save this search'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, '“sofa”'), findsOneWidget, reason: 'the name starts as the filters');
      await _tap(tester, find.widgetWithText(FilledButton, 'Save'));
      expect(body, {
        'name': '“sofa”',
        'query': {'q': 'sofa'},
        'frequency': 'daily',
        'active': true,
      });
      expect(find.text('Search saved'), findsOneWidget);
    });
  });

  test('the alert notifications open these screens and have their own look', () async {
    final c = await _container(_me());
    final router = c.read(routerProvider);
    for (final path in ['/employee/alerts', '/saved/searches', '/employee/alerts/4']) {
      final match = router.configuration.findMatch(Uri.parse(path));
      expect(match.isError || match.isEmpty, isFalse, reason: path);
      expect(match.last.route, isA<GoRoute>().having((r) => r.path, 'path', isNot('/:toolSlug')), reason: path);
    }
    const colors = QjColors.light;
    expect(notificationLook('job_alert', colors).$1, QjIcons.brief);
    expect(notificationLook('search_alert', colors).$1, QjIcons.search);
    expect(notificationLook('search_alert', colors).$2, colors.cobalt);
    // every NotificationType has its own look, none falls back to the bell
    for (final t in ['staff_message', 'account_viewed', 'blog', 'game_reminder', 'new_sign_in', 'candidate_invite']) {
      expect(notificationLook(t, colors).$1, isNot(QjIcons.bell), reason: t);
    }
  });
}
