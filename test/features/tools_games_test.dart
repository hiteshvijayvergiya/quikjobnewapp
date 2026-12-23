import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/app/router.dart';
import 'package:quikjob/core/ui/qj_icon.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/core/ui/widgets.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/games/game_screen.dart';
import 'package:quikjob/features/games/games_screen.dart';
import 'package:quikjob/features/tools/site_page.dart';
import 'package:quikjob/features/tools/tool_screen.dart';
import 'package:quikjob/features/tools/tools_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _tool({String slug = 'emi-calculator', String name = 'EMI Calculator'}) => {
  'id': 1,
  'slug': slug,
  'name': name,
  'title': '$name online',
  'description': 'Monthly instalment for any loan.',
  'icon': 'fa-calculator',
  'color': '#7c3aed',
  'badge': 'popular',
  'category': {'id': 2, 'slug': 'finance', 'name': 'Finance'},
  'engine': slug,
  'runtime': 'browser',
  'useCount': 12500,
};

Map<String, dynamic> _game({String slug = 'word-quiz', String name = 'Word Quiz'}) => {
  'id': 7,
  'slug': slug,
  'name': name,
  'description': 'Guess the word in six tries.',
  'emoji': '🔤',
  'category': {'id': 1, 'slug': 'word', 'name': 'Word games'},
  'difficulty': 'medium',
  'engine': 'quiz',
  'playCount': 900,
};

class _Events {
  final events = <Map<String, dynamic>>[];
  http.Response handle(http.Request req) {
    events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
    return ok({'accepted': 1, 'rejected': 0});
  }
}

/// Records url_launcher calls on its method channel, as the other screen tests do.
List<Map<Object?, Object?>> _mockLauncher(WidgetTester tester) {
  final calls = <Map<Object?, Object?>>[];
  const channel = MethodChannel('plugins.flutter.io/url_launcher');
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
    calls.add(call.arguments as Map<Object?, Object?>);
    return true;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
  return calls;
}

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(path: '/tools', builder: (_, _) => const ToolsScreen()),
        GoRoute(path: '/account/rewards', builder: (_, s) => Text('rewards tab=${s.uri.queryParameters['tab']}')),
        GoRoute(path: '/games', builder: (_, _) => const GamesScreen()),
        GoRoute(
          path: '/games/:slug',
          builder: (_, s) => GameScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(
          path: '/:toolSlug',
          builder: (_, s) => ToolScreen(slug: s.pathParameters['toolSlug']!),
        ),
      ],
    ),
  ),
);

void main() {
  test('site page URLs: the setting as the base, each segment encoded, only http(s)', () {
    expect(sitePageUri('https://site.test/', ['emi-calculator']).toString(), 'https://site.test/emi-calculator');
    expect(sitePageUri('https://site.test/base', ['a b/c?d#e']).toString(), 'https://site.test/base/a%20b%2Fc%3Fd%23e');
    expect(
      sitePageUri('https://site.test', ['games', 'quiz'], query: {'daily': '2026-12-19'}).toString(),
      'https://site.test/games/quiz?daily=2026-12-19',
    );
    expect(sitePageUri('javascript:alert(1)', ['x']), isNull);
    expect(sitePageUri('not a url', ['x']), isNull);
  });

  testWidgets('tools: popular row, category chips, a search with its event, and the empty state', (tester) async {
    final seen = <Map<String, String>>[];
    final events = _Events();
    final c = await testContainer(
      fakeApi({
        '/v1/events': events.handle,
        '/v1/tools/categories': (_) => ok([
          {'id': 2, 'slug': 'finance', 'name': 'Finance', 'icon': null, 'description': null, 'sort': 0, 'active': true, 'toolCount': 3},
          {'id': 3, 'slug': 'empty', 'name': 'Empty one', 'icon': null, 'description': null, 'sort': 1, 'active': true, 'toolCount': 0},
        ]),
        '/v1/tools': (req) {
          final p = req.url.queryParameters;
          if (p['sort'] == 'popular') {
            return ok(
              [_tool(slug: 'gst-calculator', name: 'GST Calculator')],
              meta: {'page': 1, 'size': 8, 'total': 1},
            );
          }
          seen.add(p);
          final rows = p['q'] == 'zzz' ? <Object>[] : [_tool()];
          return ok(rows, meta: {'page': 1, 'size': 48, 'total': rows.length});
        },
      }),
    );
    await tester.pumpWidget(_app(c, '/tools'));
    await tester.pumpAndSettle();

    expect(find.text('EMI Calculator'), findsOneWidget);
    expect(find.text('Most used'), findsOneWidget);
    expect(find.text('GST Calculator'), findsOneWidget);
    expect(find.textContaining('Popular'), findsWidgets);
    expect(find.text('Empty one'), findsNothing);
    expect(seen.first['size'], '${settingsJson['tools.page_size']}');
    expect(seen.first.containsKey('q'), isFalse);

    await tester.tap(find.widgetWithText(FilterChip, 'Finance'));
    await tester.pumpAndSettle();
    expect(seen.last, containsPair('category', 'finance'));
    expect(find.text('Most used'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(seen.last, allOf(containsPair('q', 'zzz'), containsPair('category', 'finance')));
    expect(find.text('No tools here'), findsOneWidget);

    await c.read(trackerProvider).flush();
    expect(events.events.single, {
      'name': 'search',
      'props': {'q': 'zzz', 'category': 'finance', 'results': 0},
    });
  });

  testWidgets('tool: an unknown slug shows not found and offers no tool', (tester) async {
    final c = await testContainer(fakeApi({'/v1/tools/no-such-page': (_) => apiError(404, 'not_found', 'No such tool.')}));
    await tester.pumpWidget(_app(c, '/no-such-page'));
    await tester.pumpAndSettle();
    expect(find.text('Page not found'), findsOneWidget);
    expect(find.text('Open tool'), findsNothing);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('tool: native header, and "Open tool" opens <general.site_url>/<slug> in an in-app tab', (tester) async {
    final launched = _mockLauncher(tester);
    final events = _Events();
    final c = await testContainer(
      fakeApi({
        '/v1/events': events.handle,
        '/v1/settings/public': (_) => ok({...settingsJson, 'general.site_url': 'https://site.test/'}),
        '/v1/tools/emi-calculator': (_) => ok({..._tool(), 'status': 'active', 'lede': 'Work out your EMI in seconds.'}),
      }),
    );
    await tester.pumpWidget(_app(c, '/emi-calculator'));
    await tester.pumpAndSettle();

    expect(find.text('EMI Calculator'), findsWidgets);
    expect(find.text('Finance'), findsOneWidget);
    expect(find.text('Work out your EMI in seconds.'), findsOneWidget);

    await tester.tap(find.text('Open tool'));
    await tester.pumpAndSettle();
    expect(launched.single['url'], 'https://site.test/emi-calculator');
    // in-app (Custom Tabs / Safari view), not handed to the external browser
    expect(launched.single['useWebView'], isTrue);

    // the web page in the tab counts the use, not the app
    await c.read(trackerProvider).flush();
    expect(events.events.where((e) => e['name'] == 'tool_use'), isEmpty);
  });

  group('signed in, a site page opens through the one-time sign-in hand-off', () {
    final me = {'id': 3, 'accountType': 'local', 'status': 'active', 'name': 'Ravi', 'emailVerified': true, 'phoneVerified': false};

    Future<(List<Map<Object?, Object?>>, List<Object?>)> openTool(
      WidgetTester tester, {
      String? token,
      http.Response Function(http.Request)? handoff,
    }) async {
      final launched = _mockLauncher(tester);
      final asked = <Object?>[];
      final c = await testContainer(
        fakeApi({
          '/v1/auth/me': (_) => ok(me),
          '/v1/settings/public': (_) => ok({...settingsJson, 'general.site_url': 'https://site.test/'}),
          '/v1/tools/emi-calculator': (_) => ok({..._tool(), 'status': 'active'}),
          '/v1/auth/handoff': (req) {
            asked.add(jsonDecode(req.body));
            expect(req.headers['authorization'], 'Bearer $token');
            return handoff!(req);
          },
        }),
        token: token,
      );
      await c.read(sessionProvider.future);
      await tester.pumpWidget(_app(c, '/emi-calculator'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open tool'));
      await tester.pumpAndSettle();
      return (launched, asked);
    }

    testWidgets('a code from the API: opens <site>/auth/handoff with the code and the page path', (tester) async {
      final code = 'c' * 43;
      final (launched, asked) = await openTool(tester, token: 't1', handoff: (_) => ok({'code': code, 'expiresAt': '2026-12-19T10:00:00Z'}));
      expect(asked.single, {'next': '/emi-calculator'});
      final url = Uri.parse(launched.single['url']! as String);
      expect(url.replace(query: '').toString(), 'https://site.test/auth/handoff?');
      expect(url.queryParameters, {'code': code, 'next': '/emi-calculator'});
      expect(launched.single['useWebView'], isTrue);
    });

    testWidgets('the API refuses: opens the page itself', (tester) async {
      final (launched, asked) = await openTool(tester, token: 't1', handoff: (_) => apiError(429, 'rate_limited', 'Too many.'));
      expect(asked, hasLength(1));
      expect(launched.single['url'], 'https://site.test/emi-calculator');
    });

    testWidgets('a guest opens the page itself, without asking for a code', (tester) async {
      final (launched, asked) = await openTool(tester);
      expect(asked, isEmpty);
      expect(launched.single['url'], 'https://site.test/emi-calculator');
    });
  });

  testWidgets('tool: without general.site_url the build SITE_URL is used', (tester) async {
    final c = await testContainer(fakeApi({}));
    expect(settingsJson.containsKey('general.site_url'), isFalse);
    expect(c.read(siteUrlProvider), c.read(configProvider).siteUrl);
  });

  testWidgets('games: daily game, list, and when signed in coins, streak and best scores', (tester) async {
    final launched = _mockLauncher(tester);
    final seen = <Map<String, String>>[];
    final c = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) =>
            ok({'id': 3, 'accountType': 'local', 'status': 'active', 'name': 'Ravi', 'emailVerified': true, 'phoneVerified': false}),
        '/v1/games/categories': (_) => ok([
          {'id': 1, 'slug': 'word', 'name': 'Word games', 'icon': null, 'description': null, 'sort': 0, 'active': true, 'gameCount': 2},
        ]),
        '/v1/games': (req) {
          seen.add(req.url.queryParameters);
          return ok(
            [_game(), _game(slug: 'memory-match', name: 'Memory Match')],
            meta: {'page': 1, 'size': 48, 'total': 2},
          );
        },
        '/v1/games/daily': (_) => ok({'date': '2026-12-19', 'seed': 'abc', 'game': _game(slug: 'daily-quiz', name: 'Daily Quiz')}),
        '/v1/me/coins': (_) => ok({
          'balance': 1250,
          'lifetimeEarned': 3000,
          'paused': false,
          'streak': {'days': 2, 'checkedInToday': true, 'length': 7, 'bonus': 50},
          'rules': <Object>[],
          'expiryDays': 365,
        }),
        '/v1/me/games': (_) => ok({
          'streak': {'current': 4, 'best': 9, 'playedToday': true},
          'totals': {'games': 1, 'plays': 31, 'bestLevel': 5},
          'badges': <Object>[],
          'games': [
            {'game': _game(), 'bestScore': 4200, 'bestLevel': 5, 'currentLevel': 5, 'plays': 31, 'lastPlayedAt': '2026-12-18T10:00:00Z'},
          ],
        }),
      }),
      token: 't1',
    );
    await c.read(sessionProvider.future);
    await tester.pumpWidget(_app(c, '/games'));
    await tester.pumpAndSettle();

    expect(find.text('Word Quiz'), findsOneWidget);
    expect(find.text('Memory Match'), findsOneWidget);
    expect(find.text('Daily Quiz'), findsOneWidget);
    expect(find.text('1,250'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Best 4,200'), findsOneWidget);
    expect(find.text('Log in'), findsNothing);
    expect(seen.first['size'], '${settingsJson['games.page_size']}');
    expect(seen.first.containsKey('engines'), isFalse);

    await tester.tap(find.text('Daily Quiz'));
    await tester.pumpAndSettle();
    expect(launched.single['url'], 'https://quikjob.in/games/daily-quiz?daily=2026-12-19');
  });

  testWidgets('games: signed out shows the log-in banner; a game opens /games/<slug> in an in-app tab', (tester) async {
    final launched = _mockLauncher(tester);
    final c = await testContainer(
      fakeApi({
        '/v1/games/categories': (_) => ok(<Object>[]),
        '/v1/games': (_) => ok([_game()], meta: {'page': 1, 'size': 48, 'total': 1}),
        '/v1/games/daily': (_) => apiError(404, 'not_found', 'No daily game today.'),
        '/v1/games/word-quiz': (_) => ok({..._game(), 'status': 'active'}),
      }),
    );
    await tester.pumpWidget(_app(c, '/games'));
    await tester.pumpAndSettle();
    expect(find.text('Log in'), findsOneWidget);
    expect(find.textContaining('Daily challenge'), findsNothing);

    await tester.tap(find.text('Word Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Play'), findsOneWidget);
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(launched.single['url'], 'https://quikjob.in/games/word-quiz');
    expect(launched.single['useWebView'], isTrue);
  });

  testWidgets('router: fixed paths win over /:toolSlug, and an unknown root path is not found', (tester) async {
    final asked = <String>[];
    final c = await testContainer(
      fakeApi({
        '/v1/tools/categories': (_) => ok(<Object>[]),
        '/v1/tools': (_) => ok(<Object>[], meta: {'page': 1, 'size': 48, 'total': 0}),
        '/v1/games/categories': (_) => ok(<Object>[]),
        '/v1/games': (_) => ok(<Object>[], meta: {'page': 1, 'size': 48, 'total': 0}),
        '/v1/tools/about-us': (req) {
          asked.add(req.url.path);
          return apiError(404, 'not_found', 'No such tool.');
        },
      }),
      prefs: {'onboarding.done': true},
    );
    final router = c.read(routerProvider);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp.router(localizationsDelegates: appLocalizationsDelegates, theme: buildTheme(Brightness.light), routerConfig: router),
      ),
    );

    for (final (path, screen) in [('/tools', ToolsScreen), ('/games', GamesScreen), ('/blog', null), ('/about-us', ToolScreen)]) {
      router.go(path);
      await tester.pumpAndSettle();
      if (screen != null) expect(find.byType(screen), findsOneWidget, reason: path);
      if (path != '/about-us') expect(find.byType(ToolScreen), findsNothing, reason: path);
    }
    expect(find.text('Page not found'), findsOneWidget);
    expect(asked, ['/v1/tools/about-us']);
  });

  group('play and earn coins', () {
    final rules = [
      {'type': 'daily_checkin', 'coins': 5, 'dailyCap': 1},
      {'type': 'game_play', 'coins': 2, 'dailyCap': 10},
      {'type': 'game_win', 'coins': 10, 'dailyCap': 3},
      {'type': 'game_badge', 'coins': 25, 'dailyCap': 5},
    ];

    Future<ProviderContainer> games(http.Response Function(http.Request) coinRules) => testContainer(
      fakeApi({
        '/v1/games/coin-rules': coinRules,
        '/v1/games/categories': (_) => ok(<Object>[]),
        '/v1/games': (_) => ok([_game()], meta: {'page': 1, 'size': 48, 'total': 1}),
        '/v1/games/daily': (_) => apiError(404, 'not_found', 'No daily game today.'),
        '/v1/tools/categories': (_) => ok(<Object>[]),
        '/v1/tools': (_) => ok([_tool()], meta: {'page': 1, 'size': 48, 'total': 1}),
      }),
    );

    testWidgets('games: the earn card and a coin chip on each game; the button opens the coin shop', (tester) async {
      final c = await games((_) => ok(rules));
      await tester.pumpWidget(_app(c, '/games'));
      await tester.pumpAndSettle();

      expect(find.text('Play and earn coins'), findsOneWidget);
      expect(find.text('+2 coins for each game you finish (up to 10 games a day)'), findsOneWidget);
      expect(find.text('+10 coins for a new level or the daily challenge'), findsOneWidget);
      expect(find.text('Extra coins when you win a badge'), findsOneWidget);
      expect(find.widgetWithText(Tag, '+2 coins'), findsOneWidget);

      await tester.tap(find.text('What coins unlock'));
      await tester.pumpAndSettle();
      expect(find.text('rewards tab=shop'), findsOneWidget);
    });

    testWidgets('games: nothing about coins when the rules call fails or no game rule is on', (tester) async {
      for (final answer in [
        (_) => apiError(500, 'internal', 'Down.'),
        (_) => ok([rules.first]),
      ]) {
        final c = await games(answer);
        await tester.pumpWidget(_app(c, '/games'));
        await tester.pumpAndSettle();
        expect(find.text('Word Quiz'), findsOneWidget);
        expect(find.text('Play and earn coins'), findsNothing);
        expect(find.byWidgetPredicate((w) => w is Tag && w.icon == QjIcons.coin), findsNothing);
        await tester.pumpWidget(const SizedBox());
        c.dispose();
      }
    });

    testWidgets('tools: the take-a-break card opens the games and only promises coins when games pay', (tester) async {
      var c = await games((_) => ok(rules));
      await tester.pumpWidget(_app(c, '/tools'));
      await tester.pumpAndSettle();
      expect(find.text('Take a break: play a game and earn coins'), findsOneWidget);
      await tester.tap(find.text('Take a break: play a game and earn coins'));
      await tester.pumpAndSettle();
      expect(find.byType(GamesScreen), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      c.dispose();
      c = await games((_) => apiError(500, 'internal', 'Down.'));
      await tester.pumpWidget(_app(c, '/tools'));
      await tester.pumpAndSettle();
      expect(find.text('Take a break: play a game'), findsOneWidget);
      expect(find.textContaining('earn coins'), findsNothing);
    });
  });
}
