import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/router.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/ads/ad_card.dart';
import 'package:quikjob/features/ads/ads_repository.dart';
import 'package:quikjob/features/ads/my_ads_screen.dart';
import 'package:quikjob/features/local_jobs/my_local_jobs_repository.dart';
import 'package:quikjob/features/local_jobs/my_local_jobs_screen.dart';
import 'package:quikjob/features/local_jobs/work_day.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _work({Object? mine, Object? theirs, List<String> canSay = const [], bool canObject = false}) => {
  'id': 7,
  'workOn': '2026-12-20',
  'mySide': 'worker',
  'otherName': 'Test Poster',
  'mine': mine,
  'theirs': theirs,
  'canSay': canSay,
  'canObject': canObject,
};

Map<String, dynamic> _report(String outcome, {String? status, String? decision}) => {
  'id': 1,
  'by': 'employer',
  'outcome': outcome,
  'note': null,
  'status': status,
  'objection': null,
  'objectUntil': '2026-12-24T10:00:00Z',
  'decision': decision,
  'createdAt': '2026-12-21T10:00:00Z',
};

Map<String, dynamic> _job(int id, String title) => {
  'id': id,
  'slug': 'post-$id',
  'title': title,
  'postType': 'hiring',
  'status': 'active',
  'pay': {'min': 12000, 'max': null, 'period': 'month', 'currency': 'INR'},
};

Future<void> _show(WidgetTester tester, ProviderContainer c, Widget child) async {
  // the narrowest phone the app is checked on
  tester.view.physicalSize = const Size(360, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        theme: buildTheme(Brightness.light),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('list filters become the web query (f.key params) and count one per pick', () {
    const f = AdFilters(
      category: 'flats-for-rent',
      priceMin: 5000,
      sellerKind: ['owner'],
      attrs: {'bedrooms': AttrFilter(values: ['2', '3']), 'deposit': AttrFilter(max: 50000)},
    );
    final q = ListingQuery(q: '  ', vertical: 'property', city: 'indore', filters: f).toQuery(1, 20);
    expect(q['q'], isNull);
    expect(q['category'], 'flats-for-rent');
    expect(q['f.bedrooms'], ['2', '3']);
    expect(q['f.deposit.max'], 50000);
    expect(q['f.deposit.min'], isNull);
    expect(f.count, 6);
    expect(const AdFilters().count, 0);
  });

  testWidgets('a worker says they were not paid, and sees where it stands', (tester) async {
    Object? sent;
    final c = await testContainer(
      fakeApi({
        '/v1/me/local-work/7/say': (http.Request req) {
          sent = jsonDecode(req.body);
          return ok(_work(mine: _report('not_paid', status: 'open')));
        },
      }),
    );
    addTearDown(c.dispose);
    await _show(tester, c, WorkDay(work: LocalWork.fromJson(_work(canSay: ['came', 'not_paid']))));

    expect(find.text('Agreed day: 20 Dec 2026'), findsOneWidget);
    expect(find.text('The other person did not come'), findsNothing);
    await tester.tap(find.text('I was not paid'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(sent, {'outcome': 'not_paid', 'note': null});
    expect(find.text('You said: I was not paid'), findsOneWidget);
    expect(find.text('Nothing is decided yet.'), findsOneWidget);
  });

  testWidgets('an objection the API refuses keeps the text and shows why', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/me/local-work/7/object': (_) => apiError(
          422,
          'validation_failed',
          'Check the form',
          fieldErrors: {
            'text': ['Tell us what happened.'],
          },
        ),
      }),
    );
    addTearDown(c.dispose);
    await _show(
      tester,
      c,
      WorkDay(
        work: LocalWork.fromJson(_work(theirs: _report('no_show', status: 'open'), canObject: true)),
      ),
    );

    expect(find.text('Test Poster said: you did not come'), findsOneWidget);
    await tester.tap(find.text('This is not right'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'I came');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(find.text('Tell us what happened.'), findsOneWidget);
    expect(find.text('I came'), findsOneWidget);
  });

  testWidgets('a decision shows with its reason; without an agreement a worker sees nothing', (tester) async {
    final c = await testContainer(fakeApi({}));
    addTearDown(c.dispose);
    await _show(
      tester,
      c,
      WorkDay(
        work: LocalWork.fromJson(
          _work(
            theirs: _report('no_show', status: 'overturned', decision: 'The gate was closed'),
          ),
        ),
      ),
    );
    expect(find.text('Our team did not accept this report. Reason: The gate was closed'), findsOneWidget);

    await _show(tester, c, const WorkDay(key: ValueKey('none'), work: null));
    expect(find.descendant(of: find.byType(WorkDay), matching: find.byType(Text)), findsNothing);
  });

  testWidgets('"May be gone" shows on the card only when the API says so', (tester) async {
    final c = await testContainer(fakeApi({}));
    addTearDown(c.dispose);
    ListingCard card(bool gone) =>
        ListingCard.fromJson({'id': 1, 'slug': 'a-1', 'title': 'Study table', 'vertical': 'furniture', 'boosted': true, 'mayBeGone': gone});
    await _show(tester, c, AdRowTile(card(true)));
    expect(find.text('May be gone'), findsOneWidget);
    expect(find.text('Featured'), findsOneWidget);
    await _show(tester, c, AdRowTile(card(false)));
    expect(find.text('May be gone'), findsNothing);
  });

  testWidgets('the jobs a person showed interest in, each with its agreed day; an empty list says how it fills', (tester) async {
    var rows = [
      {
        ..._job(41, 'Driver needed'),
        'work': _work(canSay: ['came']),
      },
      {..._job(42, 'Cook for a family'), 'work': null},
    ];
    final routes = {
      '/v1/me/local-job-interests': (http.Request _) => ok(rows, meta: {'page': 1, 'size': 20, 'total': rows.length}),
    };
    final c = await testContainer(fakeApi(routes), token: 't1');
    addTearDown(c.dispose);
    await _show(tester, c, const InterestedJobsScreen());
    expect(find.text('Driver needed'), findsOneWidget);
    expect(find.text('Cook for a family'), findsOneWidget);
    expect(find.text('Agreed day: 20 Dec 2026'), findsOneWidget);
    expect(find.text('Agree on a day'), findsNothing, reason: 'only the poster agrees');

    rows = [];
    final empty = await testContainer(fakeApi(routes), token: 't1');
    addTearDown(empty.dispose);
    await tester.pumpWidget(const SizedBox());
    await _show(tester, empty, const InterestedJobsScreen());
    expect(find.text('You have not shown interest yet'), findsOneWidget);
  });

  testWidgets('a poster agrees a day with an interested person, only while the feature is on', (tester) async {
    Object? sent;
    Map<String, http.Response Function(http.Request)> routes({required bool on}) => {
      '/v1/settings/public': (_) => ok({...settingsJson, 'local_jobs.work_on': on}),
      '/v1/me/local-jobs/41': (_) => ok(_job(41, 'Driver needed')),
      '/v1/me/local-jobs/41/interests': (_) => ok(
        [
          {'id': 5, 'name': 'Test Worker', 'phone': '9000000001', 'message': null, 'createdAt': '2026-12-20T10:00:00Z', 'work': null},
        ],
        meta: {'page': 1, 'size': 20, 'total': 1},
      ),
      '/v1/me/local-jobs/41/interests/5/work': (req) {
        sent = jsonDecode(req.body);
        return ok({..._work(), 'mySide': 'employer', 'otherName': 'Test Worker'});
      },
    };
    final off = await testContainer(fakeApi(routes(on: false)), token: 't1');
    addTearDown(off.dispose);
    await _show(tester, off, const LocalJobInterestsScreen(id: 41));
    expect(find.text('Test Worker'), findsOneWidget);
    expect(find.text('Agree on a day'), findsNothing);

    final c = await testContainer(fakeApi(routes(on: true)), token: 't1');
    addTearDown(c.dispose);
    await tester.pumpWidget(const SizedBox());
    await _show(tester, c, const LocalJobInterestsScreen(id: 41));
    await tester.tap(find.text('Agree on a day'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(sent, {'workOn': DateTime.now().toIso8601String().substring(0, 10)});
    expect(find.text('Agreed day: 20 Dec 2026'), findsOneWidget);
  });

  testWidgets('My ads asks "is it still available?" and one tap answers it', (tester) async {
    var asked = true;
    final calls = <String>[];
    final c = await testContainer(
      fakeApi({
        '/v1/me/listings': (_) => ok(
          [
            {
              'id': 51,
              'slug': 'table-51',
              'title': 'Study table',
              'vertical': 'furniture',
              'status': 'active',
              'steps': <String>[],
              'askedAvailable': asked,
            },
          ],
          meta: {
            'page': 1,
            'size': 10,
            'total': 1,
            'statusCounts': {'active': 1},
          },
        ),
        '/v1/me/listings/51/still-available': (req) {
          calls.add(req.method);
          asked = false;
          return ok({'id': 51, 'askedAvailable': false});
        },
      }),
      token: 't1',
    );
    addTearDown(c.dispose);
    await _show(tester, c, const MyAdsScreen());
    expect(find.text('Is it still available? People wrote to you and got no answer.'), findsOneWidget);
    await tester.tap(find.text('Yes, still available'));
    await tester.pumpAndSettle();
    expect(calls, ['POST']);
    expect(find.text('Study table'), findsOneWidget);
    expect(find.text('Yes, still available'), findsNothing);
  });

  test('the list of jobs a person showed interest in needs an account', () {
    expect(needsAccount('/local-jobs/interested'), isTrue);
    expect(needsAccount('/local-jobs/list'), isFalse);
  });
}
