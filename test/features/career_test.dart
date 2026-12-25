import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/career/career_screen.dart';
import 'package:quikjob/features/career/dashboard_screen.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/jobs/apply_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

typedef _Routes = Map<String, http.Response Function(http.Request)>;

Map<String, dynamic> _job(int id) => {
  'id': id,
  'slug': 'driver-$id',
  'title': 'Van driver $id',
  'company': {'name': 'Asha Travels', 'verified': true},
  'city': {'slug': 'indore', 'name': 'Indore'},
};

Map<String, dynamic> _career({List<Object> experiences = const [], Map<String, dynamic>? resume, List<String> missing = const []}) => {
  'skills': [
    {'id': 5, 'name': 'Driving'},
  ],
  'experiences': experiences,
  'education': <Object>[],
  'preferences': <Object>[],
  'expectedSalary': 18000,
  'noticePeriod': null,
  'fresher': false,
  'resume': resume,
  'visibleToEmployers': false,
  'completeness': {'percent': 43, 'missing': missing},
};

const _experience = {
  'id': 9,
  'title': 'Driver',
  'company': 'City Cabs',
  'startMonth': '2022-03',
  'endMonth': null,
  'current': true,
  'description': null,
};

Future<ProviderContainer> _signedIn(_Routes routes, {String accountType = 'seeker'}) async {
  final c = await testContainer(
    fakeApi({
      '/v1/auth/me': (_) => ok({'id': 3, 'accountType': accountType, 'status': 'active', 'name': 'Ravi Kumar'}),
      ...routes,
    }),
    token: 't1',
    overrides: [chatLiveProvider.overrideWithValue(null)],
  );
  addTearDown(c.dispose);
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
        GoRoute(path: '/employee/dashboard', builder: (_, _) => const SeekerDashboardScreen()),
        GoRoute(path: '/employee/profile', builder: (_, _) => const CareerScreen()),
        GoRoute(
          path: '/employee/applications',
          builder: (_, s) => Scaffold(body: Text('Applications ${s.uri.query}')),
        ),
        GoRoute(
          path: '/employee/saved-jobs',
          builder: (_, _) => const Scaffold(body: Text('Saved jobs page')),
        ),
        GoRoute(
          path: '/employee/alerts',
          builder: (_, _) => const Scaffold(body: Text('Alerts page')),
        ),
        GoRoute(
          path: '/jobs/:slug/apply',
          builder: (_, s) => ApplyScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(
          path: '/jobs/:slug',
          builder: (_, s) => Scaffold(body: Text('Job ${s.pathParameters['slug']}')),
        ),
      ],
    ),
  ),
);

void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(900, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

/// The Save button of the open sheet (the page has its own Save under it).
final _sheetSave = find.descendant(of: find.byType(BottomSheet), matching: find.widgetWithText(FilledButton, 'Save'));

void main() {
  testWidgets('dashboard: counts from the API, each opens its list; recent applications, saved jobs, jobs for you with reasons', (tester) async {
    _tall(tester);
    final c = await _signedIn({
      '/v1/me/dashboard': (_) => ok({
        'stats': {'applications': 12, 'inProgress': 4, 'interviews': 2, 'offers': 1, 'savedJobs': 7, 'alerts': 3},
        'recentApplications': [
          {'id': 1, 'stage': 'interview', 'createdAt': '2026-12-10T10:00:00Z', 'job': _job(21)},
        ],
        'savedJobs': [_job(22)],
        'completeness': {
          'percent': 57,
          'missing': ['resume', 'salary', 'notice'],
        },
        'visibleToEmployers': false,
      }),
      '/v1/me/jobs-for-you': (_) => ok(
        [
          {
            ..._job(23),
            'match': {
              'score': 82,
              'reasons': [
                {'kind': 'skills', 'text': 'Matches 2 of your skills', 'count': 2, 'of': 3},
                {'kind': 'city', 'text': 'In Pune', 'name': 'Pune'},
              ],
            },
          },
        ],
        meta: {'total': 1, 'thinProfile': false},
      ),
    });
    await tester.pumpWidget(_host(c, '/employee/dashboard'));
    await tester.pumpAndSettle();

    for (final (label, count) in [
      ('Applications', 12),
      ('In progress', 4),
      ('Interviews', 2),
      ('Offers', 1),
      ('Saved jobs', 7),
      ('Job alerts', 3),
    ]) {
      expect(find.bySemanticsLabel('$label: $count'), findsOneWidget, reason: label);
    }
    expect(find.text('Van driver 21'), findsOneWidget);
    expect(find.text('Van driver 22'), findsOneWidget);
    expect(find.text('Your career profile is 57% complete'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Your profile is hidden from employers'), findsOneWidget);
    // the reasons come in the reader's language from their kind, not the API's English text
    expect(find.text('Van driver 23'), findsOneWidget);
    expect(find.text('82% match'), findsOneWidget);
    expect(find.text('Skills that match: 2'), findsOneWidget);
    expect(find.text('In Pune'), findsOneWidget);

    await _tap(tester, find.bySemanticsLabel('Interviews: 2'));
    expect(find.text('Applications stage=interview'), findsOneWidget);
  });

  testWidgets('dashboard is for job seekers only', (tester) async {
    final c = await _signedIn({}, accountType: 'employer');
    await tester.pumpWidget(_host(c, '/employee/dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('The career profile is for job seekers'), findsOneWidget);
  });

  testWidgets('career profile: the steps still to do, every part, and the saved skill', (tester) async {
    _tall(tester);
    final c = await _signedIn({
      '/v1/me/career': (_) => ok(_career(missing: ['resume', 'education', 'preference', 'notice'])),
    });
    await tester.pumpWidget(_host(c, '/employee/profile'));
    await tester.pumpAndSettle();

    expect(find.text('Your career profile is 43% complete'), findsOneWidget);
    for (final step in ['Resume', 'Education', 'Job you want', 'Notice period']) {
      expect(find.widgetWithText(Wrap, step), findsWidgets, reason: step);
    }
    expect(find.text('Saved resume'), findsOneWidget);
    expect(find.text('Driving'), findsOneWidget);
    expect(find.text('1 of 20 added'), findsOneWidget);
    expect(find.text('Show my profile to employers'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, '18000'), findsOneWidget);
  });

  testWidgets('a work experience the server refuses shows the error on its field', (tester) async {
    _tall(tester);
    final sent = <Map<String, dynamic>>[];
    final c = await _signedIn({
      '/v1/me/career': (_) => ok(_career(experiences: [_experience])),
      '/v1/me/career/experiences/9': (req) {
        sent.add(jsonDecode(req.body) as Map<String, dynamic>);
        return apiError(
          422,
          'validation',
          'Check the form.',
          fieldErrors: {
            'title': ['That title is too long.'],
          },
        );
      },
    });
    await tester.pumpWidget(_host(c, '/employee/profile'));
    await tester.pumpAndSettle();

    await _tap(tester, find.text('Driver'));
    expect(find.text('Edit work experience'), findsOneWidget);
    await _tap(tester, _sheetSave);

    expect(sent.single['startMonth'], '2022-03');
    expect(sent.single['current'], true);
    expect(sent.single['endMonth'], '');
    expect(find.text('That title is too long.'), findsOneWidget);
  });

  testWidgets('a new work experience is checked before it is sent', (tester) async {
    _tall(tester);
    var posted = 0;
    final c = await _signedIn({
      '/v1/me/career': (_) => ok(_career()),
      '/v1/me/career/experiences': (_) {
        posted++;
        return ok(_career());
      },
    });
    await tester.pumpWidget(_host(c, '/employee/profile'));
    await tester.pumpAndSettle();

    await _tap(tester, find.widgetWithText(OutlinedButton, 'Add work experience'));
    await _tap(tester, _sheetSave);
    expect(find.text('Enter your job title.'), findsOneWidget);
    expect(find.text('Pick a month.'), findsOneWidget);
    expect(find.textContaining('Pick the month you left'), findsOneWidget);
    expect(posted, 0);
  });

  testWidgets('apply: the saved resume is offered first and sent by its id', (tester) async {
    _tall(tester);
    Map<String, dynamic>? applied;
    final c = await _signedIn({
      '/v1/me/career': (_) =>
          ok(_career(resume: {'id': 'med_42', 'fileName': 'ravi-resume.pdf', 'sizeBytes': 52000, 'uploadedAt': '2026-12-01T10:00:00Z'})),
      '/v1/me/started': (_) => ok({'ok': true}),
      '/v1/jobs/driver-41': (_) => ok({..._job(41), 'description': 'Drive the school van.', 'applyOpen': true, 'questions': <Object>[]}),
      '/v1/jobs/41/apply': (req) {
        applied = jsonDecode(req.body) as Map<String, dynamic>;
        return ok({'id': 1, 'stage': 'applied'});
      },
    });
    await tester.pumpWidget(_host(c, '/jobs/driver-41/apply'));
    await tester.pumpAndSettle();

    expect(find.text('Use my saved resume'), findsOneWidget);
    expect(find.text('ravi-resume.pdf'), findsOneWidget);
    expect(find.text('Upload a new one'), findsOneWidget);
    // the upload button shows only for a new file
    expect(find.textContaining('Resume upload'), findsNothing);
    expect(find.textContaining('Upload resume'), findsNothing);

    await _tap(tester, find.text('Send application'));
    expect(applied?['resumeMediaId'], 'med_42');
  });

  testWidgets('both screens fit a 360 dp phone in Hindi', (tester) async {
    tester.view.physicalSize = const Size(360, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = await _signedIn({
      '/v1/me/career': (_) => ok(_career(experiences: [_experience], missing: ['resume', 'education', 'preference', 'salary', 'notice'])),
      '/v1/me/dashboard': (_) => ok({
        'stats': {'applications': 123456, 'inProgress': 4, 'interviews': 2, 'offers': 1, 'savedJobs': 7, 'alerts': 3},
        'recentApplications': <Object>[],
        'savedJobs': <Object>[],
        'completeness': {'percent': 100, 'missing': <String>[]},
        'visibleToEmployers': true,
      }),
    });
    for (final path in ['/employee/profile', '/employee/dashboard']) {
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: MaterialApp.router(
            locale: const Locale('hi'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            theme: buildTheme(Brightness.light),
            routerConfig: GoRouter(
              initialLocation: path,
              routes: [
                GoRoute(path: '/employee/dashboard', builder: (_, _) => const SeekerDashboardScreen()),
                GoRoute(path: '/employee/profile', builder: (_, _) => const CareerScreen()),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: path);
    }
  });
}
