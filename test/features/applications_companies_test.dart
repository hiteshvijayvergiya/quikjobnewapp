import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/companies/companies_screen.dart';
import 'package:quikjob/features/companies/company_screen.dart';
import 'package:quikjob/features/info/info_screens.dart';
import 'package:quikjob/features/jobs/my_applications_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

typedef _Routes = Map<String, http.Response Function(http.Request)>;

Map<String, dynamic> _job(int id) => {
  'id': id,
  'slug': 'react-developer-$id',
  'title': 'React Developer $id',
  'company': {'name': 'Nimbus', 'verified': true},
  'city': {'slug': 'chennai', 'name': 'Chennai'},
};

Map<String, dynamic> _app(int id, String stage) => {
  'id': id,
  'jobId': 20 + id,
  'stage': stage,
  'coverNote': null,
  'answers': <Object>[],
  'resumeMediaId': null,
  'createdAt': '2026-12-10T10:00:00Z',
  'stageChangedAt': '2026-12-12T10:00:00Z',
  'job': _job(20 + id),
};

Map<String, dynamic> _company(int id, {String name = 'Nimbus Labs', bool verified = true}) => {
  'id': id,
  'slug': 'nimbus-$id',
  'name': name,
  'logoUrl': null,
  'verified': verified,
  'kind': 'direct',
  'industry': {'id': 4, 'slug': 'it', 'name': 'IT services'},
  'city': {'id': 1, 'slug': 'indore', 'name': 'Indore'},
  'size': 'size_11_50',
  'openJobs': 2,
  'jobsPosted': 5,
};

_Routes _me({String accountType = 'seeker'}) => {
  '/v1/auth/me': (_) => ok({'id': 3, 'accountType': accountType, 'status': 'active', 'name': 'Ravi Kumar'}),
};

Future<ProviderContainer> _signedIn(_Routes routes) async {
  final c = await testContainer(fakeApi(routes), token: 't1', overrides: [chatLiveProvider.overrideWithValue(null)]);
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
        GoRoute(
          path: '/employee/applications',
          builder: (_, s) => MyApplicationsScreen(stage: s.uri.queryParameters['stage']),
        ),
        GoRoute(path: '/companies', builder: (_, s) => CompaniesScreen(initialQuery: s.uri.queryParameters['q'])),
        GoRoute(
          path: '/companies/:slug',
          builder: (_, s) => CompanyScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(path: '/support', builder: (_, _) => const SupportScreen()),
        GoRoute(path: '/safety', builder: (_, _) => const SafetyScreen()),
        GoRoute(
          path: '/jobs/:slug',
          builder: (_, s) => Scaffold(body: Text('Job ${s.pathParameters['slug']}')),
        ),
        GoRoute(path: '/jobs', builder: (_, _) => const Scaffold(body: Text('Jobs list'))),
      ],
    ),
  ),
);

void _tall(WidgetTester tester, {double width = 900}) {
  tester.view.physicalSize = Size(width, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

class _Events {
  final events = <Map<String, dynamic>>[];
  http.Response handle(http.Request req) {
    events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
    return ok({'accepted': 1, 'rejected': 0});
  }
}

void main() {
  group('my applications', () {
    testWidgets('stage tabs from the enum, status per job, withdraw asks first, tap opens the job', (tester) async {
      _tall(tester, width: 2000); // every tab on screen at once
      final calls = <String>[];
      var rows = [_app(1, 'interview'), _app(2, 'rejected')];
      final c = await _signedIn({
        ..._me(),
        '/v1/me/applications': (req) {
          final stage = req.url.queryParameters['stage'];
          calls.add('list $stage');
          final list = stage == null ? rows : rows.where((r) => r['stage'] == stage).toList();
          return ok(list, meta: {'page': 1, 'size': 20, 'total': list.length});
        },
        '/v1/me/applications/1/withdraw': (req) {
          calls.add('${req.method} withdraw 1');
          rows = [_app(1, 'withdrawn'), _app(2, 'rejected')];
          return ok({'id': 1, 'stage': 'withdrawn'});
        },
      });
      await tester.pumpWidget(_host(c, '/employee/applications'));
      await tester.pumpAndSettle();

      // every ApplicationStage label is a tab, after All
      for (final t in ['All', 'Applied', 'Viewed', 'Shortlisted', 'Interview', 'Offered', 'Hired', 'Not selected', 'Withdrawn']) {
        expect(find.widgetWithText(ChoiceChip, t), findsOneWidget, reason: t);
      }
      expect(find.text('React Developer 21'), findsOneWidget);
      expect(find.text('Not selected this time. The employer moved ahead with other candidates.'), findsOneWidget);
      expect(find.text('Withdraw'), findsOneWidget, reason: 'only the open application can be withdrawn');

      // cancelled, then confirmed
      await _tap(tester, find.text('Withdraw'));
      expect(find.text('Withdraw your application?'), findsOneWidget);
      await _tap(tester, find.text('Keep it'));
      expect(calls.where((x) => x.contains('withdraw')), isEmpty);
      await _tap(tester, find.text('Withdraw'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Withdraw'));
      expect(calls, contains('POST withdraw 1'));
      expect(find.text('Application withdrawn'), findsOneWidget);
      expect(find.text('You withdrew this application.'), findsOneWidget, reason: 'the list loaded again');

      await _tap(tester, find.widgetWithText(ChoiceChip, 'Interview'));
      expect(calls.last, 'list interview');
      expect(find.text('Nothing in this list'), findsOneWidget);
      await _tap(tester, find.text('Show all'));
      await _tap(tester, find.text('React Developer 22'));
      expect(find.text('Job react-developer-22'), findsOneWidget);
    });

    testWidgets('empty: a way to find jobs, no tabs', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._me(),
        '/v1/me/applications': (_) => ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0}),
      });
      await tester.pumpWidget(_host(c, '/employee/applications'));
      await tester.pumpAndSettle();
      expect(find.text('No applications yet'), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);
      await _tap(tester, find.widgetWithText(FilledButton, 'Find jobs'));
      expect(find.text('Jobs list'), findsOneWidget);
    });

    testWidgets('error: the API message with a retry', (tester) async {
      _tall(tester);
      var fail = true;
      final c = await _signedIn({
        ..._me(),
        '/v1/me/applications': (_) => fail
            ? apiError(500, 'internal', 'Something broke.')
            : ok([_app(1, 'applied')], meta: {'page': 1, 'size': 20, 'total': 1}),
      });
      await tester.pumpWidget(_host(c, '/employee/applications'));
      await tester.pumpAndSettle();
      expect(find.text('Could not load this'), findsOneWidget);
      fail = false;
      await _tap(tester, find.text('Try again'));
      expect(find.text('React Developer 21'), findsOneWidget);
    });

    testWidgets('a business account is told applications are for job seekers', (tester) async {
      _tall(tester);
      final c = await _signedIn(_me(accountType: 'employer'));
      await tester.pumpWidget(_host(c, '/employee/applications'));
      await tester.pumpAndSettle();
      expect(find.text('Applications are for job seekers'), findsOneWidget);
    });
  });

  group('companies', () {
    testWidgets('search reports the search event; industry and city filters go to the API', (tester) async {
      _tall(tester);
      final events = _Events();
      final asked = <Map<String, String>>[];
      final c = await testContainer(
        fakeApi({
          '/v1/events': events.handle,
          '/v1/companies': (req) {
            asked.add(req.url.queryParameters);
            return ok([_company(1)], meta: {'page': 1, 'size': 20, 'total': 1});
          },
          '/v1/taxonomy/industry': (_) => ok([
            {'id': 4, 'slug': 'it', 'name': 'IT services'},
            {'id': 5, 'slug': 'retail', 'name': 'Retail'},
          ]),
          '/v1/geo/cities': (_) => ok([
            {'id': 1, 'slug': 'indore', 'name': 'Indore', 'regionName': 'Madhya Pradesh'},
          ]),
        }),
      );
      await tester.pumpWidget(_host(c, '/companies'));
      await tester.pumpAndSettle();
      expect(find.text('Nimbus Labs'), findsOneWidget);
      expect(find.text('1 company found'), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('Verified company')), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'nimbus');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(asked.last['q'], 'nimbus');

      await _tap(tester, find.text('Industry'));
      await _tap(tester, find.text('Retail'));
      expect(asked.last, containsPair('industry', 'retail'));
      expect(asked.last['q'], 'nimbus', reason: 'filters keep the search');

      await _tap(tester, find.text('City'));
      await _tap(tester, find.text('Indore'));
      expect(asked.last, containsPair('city', 'indore'));
      expect(asked.last, containsPair('industry', 'retail'));

      await _tap(tester, find.byTooltip('Clear Industry'));
      expect(asked.last.containsKey('industry'), isFalse);

      await c.read(trackerProvider).flush();
      final searches = events.events.where((e) => e['name'] == 'search').toList();
      expect(searches.first, {
        'name': 'search',
        'props': {'q': 'nimbus', 'vertical': 'jobs', 'results': 1},
      });
      expect(searches.last['props'], containsPair('city', 'indore'));
    });

    testWidgets('no match: clear all filters; an error offers a retry', (tester) async {
      _tall(tester);
      var fail = false;
      final c = await testContainer(
        fakeApi({
          '/v1/companies': (req) => fail
              ? apiError(500, 'internal', 'Something broke.')
              : ok(req.url.queryParameters['q'] == null ? [_company(1)] : <Object>[], meta: {'page': 1, 'size': 20, 'total': 0}),
        }),
      );
      await tester.pumpWidget(_host(c, '/companies?q=zzz'));
      await tester.pumpAndSettle();
      expect(find.text('No companies match'), findsOneWidget);
      await _tap(tester, find.text('Clear all filters'));
      expect(find.text('Nimbus Labs'), findsOneWidget);

      fail = true;
      await tester.enterText(find.byType(TextField), 'x');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(find.text('Could not load this'), findsOneWidget);
    });

    testWidgets('company page: profile, verified mark, facts, open jobs and links', (tester) async {
      _tall(tester);
      String? jobQuery;
      final c = await testContainer(
        fakeApi({
          '/v1/companies/nimbus-1': (_) => ok({
            ..._company(1),
            'about': 'We build cloud tools.',
            'website': 'https://nimbus.example',
            'foundedYear': 2015,
            'socials': {'linkedin': 'https://linkedin.com/company/nimbus'},
          }),
          '/v1/jobs': (req) {
            jobQuery = req.url.query;
            return ok([_job(21)], meta: {'page': 1, 'size': 20, 'total': 1});
          },
        }),
      );
      await tester.pumpWidget(_host(c, '/companies/nimbus-1'));
      await tester.pumpAndSettle();
      expect(find.text('Verified company'), findsOneWidget);
      expect(find.text('We build cloud tools.'), findsOneWidget);
      expect(find.text('2015'), findsOneWidget);
      expect(find.text('11-50 people'), findsWidgets);
      expect(find.text('2 open jobs · 5 jobs posted'), findsOneWidget);
      expect(find.text('Website'), findsOneWidget);
      expect(find.text('LinkedIn'), findsOneWidget);
      expect(jobQuery, allOf(contains('company=nimbus-1'), contains('sort=newest')));
      await _tap(tester, find.text('React Developer 21'));
      expect(find.text('Job react-developer-21'), findsOneWidget);
    });

    testWidgets('company page: no jobs, and an unknown company', (tester) async {
      _tall(tester);
      final c = await testContainer(
        fakeApi({
          '/v1/companies/nimbus-1': (_) => ok(_company(1, verified: false)),
          '/v1/jobs': (_) => ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0}),
        }),
      );
      await tester.pumpWidget(_host(c, '/companies/nimbus-1'));
      await tester.pumpAndSettle();
      expect(find.text('No open jobs right now'), findsOneWidget);
      expect(find.text('Verified company'), findsNothing);
      expect(find.text('Nimbus Labs has not added a description yet.'), findsOneWidget);

      await tester.pumpWidget(_host(c, '/companies/gone'));
      await tester.pumpAndSettle();
      expect(find.text('Could not load this'), findsOneWidget);
    });
  });

  group('help and safety', () {
    testWidgets('support: the web help content with the brand filled in, and email contact', (tester) async {
      _tall(tester);
      final c = await testContainer(fakeApi({}));
      await tester.pumpWidget(_host(c, '/support'));
      await tester.pumpAndSettle();
      expect(find.text('Help & Support'), findsOneWidget);
      expect(find.text('How to Use QuikJob'), findsOneWidget, reason: '{site} filled from settings');
      expect(find.text('Job Seeker Guide'), findsOneWidget);
      expect(find.text('General FAQ'), findsOneWidget);
      expect(find.text('support@quikjob.in'), findsOneWidget);
      await _tap(tester, find.text('Sign Up as a Job Seeker'));
      expect(find.textContaining('Verify your email with the OTP'), findsOneWidget);
      await _tap(tester, find.text('Read our safety tips'));
      expect(find.text('Looking for a job'), findsOneWidget);
    });

    testWidgets('safety: the tip groups with the site name', (tester) async {
      _tall(tester);
      final c = await testContainer(fakeApi({}));
      await tester.pumpWidget(_host(c, '/safety'));
      await tester.pumpAndSettle();
      expect(find.text('Buying, selling and renting'), findsOneWidget);
      expect(find.text('Keep conversations on QuikJob until you trust the other person.'), findsOneWidget);
    });
  });
}
