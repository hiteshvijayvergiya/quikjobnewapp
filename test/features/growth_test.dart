import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/ads/ad_card.dart';
import 'package:quikjob/features/growth/growth_cards.dart';
import 'package:quikjob/features/growth/growth_repository.dart';
import 'package:quikjob/features/trust/reviews_section.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

/// [child] at "/", with the pages it can lead to as plain texts.
Future<ProviderContainer> _open(
  WidgetTester tester,
  Widget child,
  Map<String, http.Response Function(http.Request)> routes, {
  Map<String, Object> prefs = const {},
}) async {
  final c = await testContainer(fakeApi(routes), prefs: prefs);
  addTearDown(c.dispose);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => Scaffold(body: SingleChildScrollView(child: child)),
      ),
      GoRoute(path: '/auth/login', builder: (_, s) => Text('Log in, then ${s.uri.queryParameters['from']}')),
      GoRoute(path: '/ads/:vertical', builder: (_, s) => Text('List ${s.uri}')),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp.router(
        theme: buildTheme(Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return c;
}

Map<String, dynamic> _gate([Map<String, dynamic> more = const {}]) => {
  'key': 'company_reviews',
  'mode': 'coins',
  'subject': 'company:7',
  'visible': 1,
  'hidden': 3,
  'title': 'Read every review',
  'body': 'The other reviews are kept for members.',
  'signedIn': true,
  'coins': 20,
  'days': 7,
  'balance': 50,
  ...more,
};

void main() {
  testWidgets('a guest sees the open reviews, the wall and the way to log in', (tester) async {
    await _open(tester, const ReviewsSection(subject: (kind: 'company', id: 7), here: '/companies/test-works'), {
      '/v1/reviews/company/7': (req) {
        expect(req.url.queryParameters['lang'], 'en');
        return ok(
          [
            {'id': 1, 'stars': 4, 'text': 'Fair and on time.'},
          ],
          meta: {
            'summary': {'count': 4, 'average': 4.3},
            'gate': _gate({'mode': 'login', 'signedIn': false, 'coins': null, 'days': null, 'balance': null}),
          },
        );
      },
    });
    expect(find.text('Fair and on time.'), findsOneWidget);
    expect(find.text('Read every review'), findsOneWidget);
    expect(find.text('3 more'), findsOneWidget);
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Log in, then /companies/test-works'), findsOneWidget);
  });

  testWidgets('coins open the part once, and too few coins lead to the ways to earn', (tester) async {
    var opened = 0;
    String? sent;
    await _open(tester, GateCard(GateLock.fromJson(_gate()), from: '/', onOpened: () => opened++), {
      '/v1/me/gates/company_reviews/unlock': (req) {
        sent = req.body;
        return ok({'key': 'company_reviews', 'subject': 'company:7', 'until': '2027-01-01T00:00:00Z', 'charged': 20, 'balance': 30});
      },
    });
    await tester.tap(find.text('Use 20 coins'));
    await tester.pumpAndSettle();
    expect((opened, sent), (1, '{"subject":"company:7"}'));

    await _open(tester, GateCard(GateLock.fromJson(_gate({'balance': 5})), from: '/', onOpened: () {}), {});
    expect(find.textContaining('15 more coins'), findsOneWidget);
    expect(find.text('Ways to earn'), findsOneWidget);
  });

  testWidgets('the festival card closes for this festival only', (tester) async {
    Map<String, http.Response Function(http.Request)> on(String key) => {
      '/v1/festivals/current': (_) => ok({
        'id': 1,
        'key': key,
        'title': 'Happy Republic Day',
        'body': 'Have a good day.',
        'accent': 'orange',
        'pictureUrl': null,
        'link': null,
        'coinMultiplier': 1.5,
      }),
    };
    final c = await _open(tester, const FestivalCard(), on('1:2027'));
    expect(find.text('Happy Republic Day'), findsOneWidget);
    expect(find.textContaining('1.5 times'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Happy Republic Day'), findsNothing);
    expect(c.read(festivalProvider).value?.key, '1:2027');

    await tester.pumpWidget(const SizedBox());
    await _open(tester, const FestivalCard(), on('1:2028'), prefs: {'home.festivalClosed': '1:2027'});
    expect(find.text('Happy Republic Day'), findsOneWidget);
  });

  testWidgets('"see all" of a new city opens that city and category', (tester) async {
    final move = LifeMove.fromJson({
      'city': {'id': 2, 'slug': 'pune', 'name': 'Pune'},
      'groups': [
        {'kind': 'rooms', 'vertical': 'property', 'category': 'flats-for-rent', 'total': 4, 'ads': <Object>[]},
      ],
    });
    await _open(tester, SizedBox(height: 700, child: LifeMoveView(move, onDone: () {})), {});
    expect(find.text('Moving to Pune?'), findsOneWidget);
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.text('List /ads/property?city=pune&category=flats-for-rent'), findsOneWidget);
  });

  testWidgets('a row of ads is as tall as its tallest card, also with big text', (tester) async {
    Map<String, dynamic> ad(int id, String title, String per) => {
      'id': id,
      'slug': 'ad-$id',
      'title': title,
      'vertical': 'property',
      'price': {'amount': 18400, 'currency': 'INR', 'type': 'negotiable', 'per': per},
      'city': {'id': 2, 'slug': 'pune', 'name': 'Pune'},
      'highlights': [
        {'key': 'area', 'label': 'Area', 'display': '1,050 sq ft'},
      ],
      'publishedAt': '2026-12-20T00:00:00Z',
    };
    final move = LifeMove.fromJson({
      'city': {'id': 2, 'slug': 'pune', 'name': 'Pune'},
      'groups': [
        {
          'kind': 'rooms',
          'vertical': 'property',
          'category': null,
          'total': 2,
          'ads': [ad(1, 'Room', 'total'), ad(2, '2 BHK flat for rent near the main road, semi-furnished', 'month')],
        },
      ],
    });
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final scale in [1.0, 2.0]) {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      // a card that does not fit throws an overflow error here
      await _open(tester, SizedBox(height: 900, child: LifeMoveView(move, onDone: () {})), {});
      expect(tester.getSize(find.byType(AdCardTile).first).height, tester.getSize(find.byType(AdCardTile).last).height);
    }
  });
}
