import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ads/banner_ads.dart';
import 'package:quikjob/core/ads/house_ads.dart';
import 'package:quikjob/core/ui/paged_list.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/my_plans.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _ad(int id) => {
  'id': id,
  'title': 'Own ad $id',
  'body': null,
  'link': '/about',
  'pictureUrl': 'http://cdn.test/a.png',
};

Future<void> _pump(
  WidgetTester tester,
  Map<String, http.Response Function(http.Request)> routes,
  Widget Function(WidgetRef ref) body, {
  String? token,
}) async {
  final c = await testContainer(
    fakeApi({
      '/v1/settings/public': (_) => ok({...settingsJson, 'ads.enabled': true, 'ads.feed_every': 8}),
      ...routes,
    }),
    token: token,
    // no banner unit, so only own ads can show
    overrides: [appBannerProvider.overrideWithValue(null)],
  );
  addTearDown(c.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        theme: buildTheme(Brightness.light),
        home: Scaffold(body: Consumer(builder: (_, ref, _) => body(ref))),
      ),
    ),
  );
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 20));
  }
}

void main() {
  Widget list(WidgetRef ref) => PagedList<int>(
    queryKey: 'q',
    load: (_) async => ([for (var i = 0; i < 20; i++) i], 20),
    itemBuilder: (_, i) => SizedBox(height: 20, child: Text('item $i')),
    empty: const Text('empty'),
    adPlace: 'jobs_list',
    adEvery: ref.watch(feedEveryProvider('jobs_list')),
  );

  testWidgets('own ads take turns in a list, count one view and their taps', (tester) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final opened = mockBrowser(tester);
    final events = <String>[];
    await _pump(tester, {
      '/v1/house-ads': (r) => ok({
        'jobs_list': [_ad(1), _ad(2)],
      }),
      '/v1/house-ads/events': (r) {
        final e = jsonDecode(r.body) as Map<String, dynamic>;
        events.add('${e['event']} ${e['id']} ${e['place']}');
        return ok({'counted': true});
      },
    }, list);
    expect(find.text('Sponsored'), findsNWidgets(2));
    expect(find.text('Advertisement'), findsNothing);
    expect(find.text('Own ad 1'), findsOneWidget);
    expect(find.text('Own ad 2'), findsOneWidget);
    // the same height as a banner's box
    expect(tester.getSize(find.byType(HouseAdCard).first).height, 100);

    await tester.pump(const Duration(seconds: 1));
    expect(events, isEmpty);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 3));
    expect(events, ['view 1 jobs_list', 'view 2 jobs_list']);

    await tester.tap(find.text('Own ad 1'));
    await tester.pumpAndSettle();
    expect(events.last, 'click 1 jobs_list');
    expect(opened.single, endsWith('/about'));
  });

  testWidgets('without own ads, or when the call fails, a list stays as it was', (tester) async {
    await _pump(tester, {'/v1/house-ads': (_) => apiError(500, 'server_error', 'x')}, list);
    expect(find.text('Sponsored'), findsNothing);
    expect(find.text('item 5'), findsOneWidget);
  });

  testWidgets('a plan shows what it adds and its last day', (tester) async {
    final plan = {
      'id': 1,
      'name': 'Growth',
      'company': 'Example Works',
      'startsOn': '2026-12-01',
      'endsOn': '2026-12-31',
      'running': true,
      'extraAds': 1,
      'extraLocalJobs': 5,
      'extraJobsDay': 0,
      'noAds': true,
    };
    await _pump(
      tester,
      {
        '/v1/auth/me': (_) => ok({'id': 1, 'accountType': 'employer', 'status': 'active', 'name': 'Example'}),
        '/v1/me/plans': (_) => ok({
          'plans': [plan],
          'extra': <String, int>{},
        }),
      },
      (ref) {
        ref.watch(sessionProvider);
        return const MyPlansCard();
      },
      token: 't1',
    );
    expect(find.text('Growth'), findsOneWidget);
    expect(find.text('For Example Works · 1 more free ad in each section · 5 more free local jobs · No ads'), findsOneWidget);
    expect(find.textContaining('31 Dec'), findsOneWidget);
  });
}
