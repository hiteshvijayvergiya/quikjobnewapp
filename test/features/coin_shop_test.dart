import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/rewards_screen.dart';
import 'package:quikjob/features/ads/ad_card.dart';
import 'package:quikjob/features/ads/ads_repository.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

const _until = '2026-12-30T12:00:00Z';

Map<String, dynamic> _wallet(int balance) => {
  'balance': balance,
  'lifetimeEarned': 120,
  'paused': false,
  'streak': {'days': 0, 'checkedInToday': false, 'length': 7, 'bonus': 0},
  'rules': <Object>[],
  'expiryDays': 0,
};

final _packs = [
  {'id': 1, 'perk': 'listing_boost', 'name': 'Boost an ad', 'description': 'Your ad shows first.', 'days': 7, 'price': 10},
  {'id': 2, 'perk': 'ad_free', 'name': 'No ads', 'description': 'Browse without ads.', 'days': 1, 'price': 50},
];

Map<String, dynamic> _ad(int id, String title) => {
  'id': id,
  'slug': 'ad-$id',
  'title': title,
  'vertical': 'mobiles',
  'status': 'active',
  'city': null,
  'locality': null,
  'price': null,
  'coverUrl': null,
  'highlights': <Object>[],
};

typedef Routes = Map<String, http.Response Function(http.Request)>;

Map<String, dynamic> _targets(
  List<Map<String, dynamic>> ads, {
  List<Map<String, dynamic>> jobs = const [],
  List<Map<String, dynamic>> sections = const [],
}) => {
  'listings': [
    for (final a in ads) {'id': a['id'], 'title': a['title'], 'until': <String, String>{}},
  ],
  'jobs': jobs,
  'localJobs': <Object>[],
  'sections': sections,
};

/// A shop with [balance] coins and [ads] live.
Future<ProviderContainer> _shop({
  required int Function() balance,
  List<Map<String, dynamic>> ads = const [],
  Routes extra = const {},
}) async {
  final c = await testContainer(
    fakeApi({
      '/v1/auth/me': (_) =>
          ok({'id': 3, 'accountType': 'local', 'status': 'active', 'name': 'Ravi', 'emailVerified': true, 'phoneVerified': false}),
      '/v1/me/coins': (_) => ok(_wallet(balance())),
      '/v1/me/coins/packs': (_) => ok(_packs),
      '/v1/me/perks': (_) => ok({'adFreeUntil': null, 'boosts': <Object>[], 'active': <Object>[]}),
      '/v1/me/coins/targets': (_) => ok(_targets(ads)),
      ...extra,
    }),
    token: 't1',
  );
  await c.read(sessionProvider.future);
  return c;
}

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(
          path: '/account/rewards',
          builder: (_, s) => RewardsScreen(tab: s.uri.queryParameters['tab'], boostAd: int.tryParse(s.uri.queryParameters['boost'] ?? '')),
        ),
        GoRoute(
          path: '/post',
          builder: (_, _) => const Scaffold(body: Text('Post form')),
        ),
      ],
    ),
  ),
);

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(900, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('short balance: the pack says how many more coins and cannot be bought', (tester) async {
    _tall(tester);
    final c = await _shop(balance: () => 20);
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop'));
    await tester.pumpAndSettle();
    expect(find.text('Spend your coins'), findsOneWidget);
    expect(find.text('You have 20 coins'), findsOneWidget);
    final short = find.widgetWithText(FilledButton, '30 more coins');
    expect(tester.widget<FilledButton>(short).onPressed, isNull);
    expect(find.text('Use 10 coins'), findsOneWidget);
  });

  testWidgets('buying no ads: confirm, one key, then the new balance and the perk', (tester) async {
    _tall(tester);
    var balance = 60;
    Map<String, dynamic>? sent;
    Map<String, Object?> perks = {'adFreeUntil': null, 'boosts': <Object>[]};
    final c = await _shop(
      balance: () => balance,
      extra: {
        '/v1/me/perks': (_) => ok(perks),
        '/v1/me/coins/packs/2/buy': (req) {
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          balance = 10;
          perks = {'adFreeUntil': _until, 'boosts': <Object>[]};
          return ok({'balance': 10, 'perks': perks});
        },
      },
    );
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop'));
    await tester.pumpAndSettle();

    await _tap(tester, find.text('Use 50 coins'));
    expect(find.text('Spend 50 coins?'), findsOneWidget);
    expect(find.text('No ads for 1 day.'), findsOneWidget);
    await _tap(tester, find.text('Cancel'));
    expect(sent, isNull);

    await _tap(tester, find.text('Use 50 coins'));
    await _tap(tester, find.text('Spend coins'));
    expect(sent!['key'], matches(RegExp(r'^[A-Za-z0-9_-]{8,64}$')));
    expect(sent!.containsKey('targetId'), isFalse);
    expect(find.text('You have 10 coins'), findsOneWidget);
    expect(find.text('No ads until 30 Dec 2026'), findsOneWidget);
    expect(find.text('40 more coins'), findsOneWidget);
  });

  testWidgets('a boost asks which live ad first and sends it', (tester) async {
    _tall(tester);
    Map<String, dynamic>? sent;
    final c = await _shop(
      balance: () => 20,
      ads: [_ad(51, 'iPhone 13'), _ad(52, 'Study table')],
      extra: {
        '/v1/me/coins/packs/1/buy': (req) {
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          return ok({
            'balance': 10,
            'perks': {
              'adFreeUntil': null,
              'boosts': [
                {'listingId': 52, 'title': 'Study table', 'until': _until},
              ],
              'active': [
                {'id': 9, 'perk': 'listing_boost', 'targetId': 52, 'vertical': null, 'title': 'Study table', 'until': _until},
              ],
            },
          });
        },
      },
    );
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop'));
    await tester.pumpAndSettle();

    await _tap(tester, find.text('Use 10 coins'));
    expect(find.text('Pick the ad to boost'), findsOneWidget);
    await _tap(tester, find.text('Study table'));
    expect(find.text('Ad: Study table'), findsOneWidget);
    await _tap(tester, find.text('Spend coins'));
    expect(sent!['targetId'], 52);
    expect(find.text('Your ad is boosted until 30 Dec 2026.'), findsOneWidget);
  });

  testWidgets('a boost with no live ads leads to posting one', (tester) async {
    _tall(tester);
    final c = await _shop(balance: () => 20);
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop'));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Use 10 coins'));
    expect(find.text('No live ads'), findsOneWidget);
    await _tap(tester, find.text('Post an ad'));
    expect(find.text('Post form'), findsOneWidget);
  });

  testWidgets('from My ads the ad is already picked; a short balance from the server is shown', (tester) async {
    _tall(tester);
    var calls = 0;
    final c = await _shop(
      balance: () => 20,
      ads: [_ad(51, 'iPhone 13')],
      extra: {
        '/v1/me/coins/packs/1/buy': (req) {
          calls++;
          expect((jsonDecode(req.body) as Map)['targetId'], 51);
          return apiError(
            422,
            'validation',
            'You need 5 more coins for this.',
            fieldErrors: {
              'price': ['You need 5 more coins for this.'],
            },
          );
        },
      },
    );
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop&boost=51'));
    await tester.pumpAndSettle();
    expect(find.text('Boosting: iPhone 13'), findsOneWidget);
    await _tap(tester, find.text('Use 10 coins'));
    expect(find.text('Pick the ad to boost'), findsNothing);
    await _tap(tester, find.text('Spend coins'));
    expect(calls, 1);
    expect(find.text('You need 5 more coins for this.'), findsOneWidget);
  });

  testWidgets('a boosted ad card shows Featured', (tester) async {
    final c = await _shop(balance: () => 0);
    final ad = ListingCard.fromJson({..._ad(51, 'iPhone 13'), 'boosted': true});
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          theme: buildTheme(Brightness.light),
          home: Scaffold(body: AdCardTile(ad, width: 240)),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Featured'), findsOneWidget);
  });

  testWidgets('featuring a job picks one of the person\'s jobs and sends it', (tester) async {
    _tall(tester);
    Map<String, dynamic>? sent;
    final c = await _shop(
      balance: () => 500,
      extra: {
        '/v1/me/coins/packs': (_) => ok([
          {'id': 3, 'perk': 'job_feature', 'name': 'Feature a job', 'description': '', 'days': 7, 'price': 300},
        ]),
        '/v1/me/coins/targets': (_) => ok(
          _targets(
            const [],
            jobs: [
              {'id': 7, 'title': 'Cook', 'until': <String, String>{}},
            ],
          ),
        ),
        '/v1/me/coins/packs/3/buy': (req) {
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          return ok({
            'balance': 200,
            'perks': {
              'adFreeUntil': null,
              'boosts': <Object>[],
              'active': [
                {'id': 4, 'perk': 'job_feature', 'targetId': 7, 'vertical': null, 'title': 'Cook', 'until': _until},
              ],
            },
          });
        },
      },
    );
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop'));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Use 300 coins'));
    expect(find.text('Which post?'), findsOneWidget);
    await _tap(tester, find.text('Cook'));
    expect(find.text('For: Cook'), findsOneWidget);
    await _tap(tester, find.text('Spend coins'));
    expect(sent!['targetId'], 7);
    expect(find.text('Done. It runs until 30 Dec 2026.'), findsOneWidget);
  });

  testWidgets('one more free post: only a used-up section can be picked, and it is sent', (tester) async {
    _tall(tester);
    Map<String, dynamic>? sent;
    final c = await _shop(
      balance: () => 500,
      extra: {
        '/v1/me/coins/packs': (_) => ok([
          {'id': 5, 'perk': 'extra_post', 'name': 'One more free post', 'description': '', 'days': 30, 'price': 100},
        ]),
        '/v1/me/coins/targets': (_) => ok(
          _targets(
            const [],
            sections: [
              {'vertical': 'mobiles', 'allowed': 3, 'used': 3, 'left': 0, 'days': 30},
              {'vertical': 'cars', 'allowed': 2, 'used': 1, 'left': 1, 'days': 30},
            ],
          ),
        ),
        '/v1/me/coins/packs/5/buy': (req) {
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          return ok({
            'balance': 400,
            'perks': {'adFreeUntil': null, 'boosts': <Object>[], 'active': <Object>[]},
          });
        },
      },
    );
    await tester.pumpWidget(_app(c, '/account/rewards?tab=shop'));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Use 100 coins'));
    expect(find.text('All 3 free posts used'), findsOneWidget);
    expect(find.text('1 of 2 free left'), findsOneWidget);
    await _tap(tester, find.text('1 of 2 free left'));
    expect(find.text('Spend coins'), findsNothing);
    await _tap(tester, find.text('All 3 free posts used'));
    await _tap(tester, find.text('Spend coins'));
    expect(sent!['vertical'], 'mobiles');
    expect(sent!.containsKey('targetId'), isFalse);
  });

  testWidgets('a highlighted ad card gets an edge', (tester) async {
    final c = await _shop(balance: () => 0);
    final ad = ListingCard.fromJson({..._ad(51, 'iPhone 13'), 'highlighted': true});
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          theme: buildTheme(Brightness.light),
          home: Scaffold(body: AdCardTile(ad, width: 240)),
        ),
      ),
    );
    await tester.pump();
    final shape = tester.widget<Card>(find.byType(Card)).shape! as RoundedRectangleBorder;
    expect(shape.side.width, 2);
  });
}
