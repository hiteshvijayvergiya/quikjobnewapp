import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/local_jobs/local_job_card.dart';
import 'package:quikjob/features/local_jobs/local_job_detail_screen.dart';
import 'package:quikjob/features/local_jobs/local_jobs_list_screen.dart';
import 'package:quikjob/features/local_jobs/local_jobs_repository.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _card({int id = 7, String title = 'Cook needed for a family', String postType = 'hiring'}) => {
  'id': id,
  'slug': 'cook-needed-$id',
  'title': title,
  'postType': postType,
  'status': 'active',
  'category': {'id': 2, 'slug': 'cook', 'name': 'Cook', 'icon': 'chef'},
  'city': {'id': 1, 'slug': 'indore', 'name': 'Indore'},
  'locality': {'id': 9, 'slug': 'vijay-nagar', 'name': 'Vijay Nagar'},
  'pay': {'min': 15000, 'max': 18000, 'period': 'month', 'currency': 'INR'},
  'vacancies': 1,
  'shifts': ['morning'],
  'urgent': true,
  'startsOn': null,
  'posterName': 'Sharma Family',
  'verifiedPoster': true,
  'highlights': <Object>[],
  'publishedAt': DateTime.now().toUtc().toIso8601String(),
  'distanceKm': null,
};

Map<String, dynamic> _detail({bool owner = false, bool preview = false, String? masked = '98XXXXXX10'}) => {
  ..._card(),
  'description': 'Two meals a day for four people.',
  'attributes': <String, Object>{},
  'details': [
    {'key': 'gender', 'label': 'Gender', 'type': 'select', 'value': 'any', 'display': 'Any'},
  ],
  'lat': null,
  'lng': null,
  'expiresAt': null,
  'closedAt': null,
  'viewsCount': 12,
  'poster': {'id': 3, 'name': 'Sharma Family', 'memberSince': '2025-01-01T00:00:00Z', 'phoneVerified': true, 'phoneMasked': masked, 'activePosts': 2},
  'indexable': true,
  'seo': {'title': null, 'description': null},
  'similar': <Object>[],
  'reportReasons': ['asks_fee', 'fake', 'other'],
  'viewer': {'isOwner': owner, 'preview': preview},
};

/// Captures POST /v1/events.
class _Events {
  final events = <Map<String, dynamic>>[];
  http.Response handle(http.Request req) {
    events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
    return ok({'accepted': 1, 'rejected': 0});
  }
}

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(path: '/local-jobs', builder: (_, _) => const LocalJobsListScreen()),
        GoRoute(
          path: '/local-jobs/post/:slug',
          builder: (_, s) => LocalJobDetailScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(
          path: '/auth/login',
          builder: (_, s) => Scaffold(body: Text('Login from ${s.uri.queryParameters['from']}')),
        ),
      ],
    ),
  ),
);

void main() {
  testWidgets('slider card keeps its tags on one line inside the home slider height', (tester) async {
    final c = await testContainer(fakeApi({}));
    final job = LocalJobCard.fromJson({
      ..._card(),
      'shifts': ['morning', 'evening', 'flexible'],
    });
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          theme: buildTheme(Brightness.light),
          // same size as the home "daily work" slider (home_screen.dart)
          home: Scaffold(
            body: Center(child: SizedBox(height: 184, child: LocalJobCardTile(job, width: 290))),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Urgent'), findsOneWidget);
  });

  testWidgets('a featured post shows the Featured tag next to Urgent without overflowing the slider', (tester) async {
    final c = await testContainer(fakeApi({}));
    final job = LocalJobCard.fromJson({..._card(), 'featured': true, 'shifts': ['morning', 'evening']});
    expect(LocalJobCard.fromJson(_card()).featured, isFalse);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          theme: buildTheme(Brightness.light),
          home: Scaffold(
            body: Center(child: SizedBox(height: 184, child: LocalJobCardTile(job, width: 290))),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Featured'), findsOneWidget);
  });

  group('list', () {
    testWidgets('shows cards with served labels, searches and filters, and reports the search', (tester) async {
      final seen = <Map<String, String>>[];
      final events = _Events();
      final c = await testContainer(
        fakeApi({
          '/v1/events': events.handle,
          '/v1/local-jobs': (req) {
            seen.add(req.url.queryParameters);
            final rows = req.url.queryParameters['q'] == 'nothing' ? <Object>[] : [_card()];
            return ok(
              rows,
              meta: {
                'page': 1,
                'size': 10,
                'total': rows.length,
                'facets': {
                  'category': [
                    {'value': 'cook', 'label': 'Cook', 'count': 4},
                  ],
                  'city': <Object>[],
                },
              },
            );
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/local-jobs'));
      await tester.pumpAndSettle();

      expect(find.text('Cook needed for a family'), findsOneWidget);
      // pay period and post type labels come from /v1/meta/enums
      expect(find.textContaining('Per month'), findsOneWidget);
      expect(find.text('Worker needed'), findsWidgets);
      expect(find.text('Cook (4)'), findsOneWidget);
      expect(seen.first, containsPair('facets', 'true'));
      expect(seen.first['size'], '${settingsJson['local_jobs.page_size']}');

      await tester.tap(find.text('Looking for work'));
      await tester.pumpAndSettle();
      expect(seen.last, containsPair('postType', 'seeking'));

      await tester.enterText(find.byType(TextField), 'nothing');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(seen.last, containsPair('q', 'nothing'));
      expect(find.text('No local jobs match'), findsOneWidget);

      await c.read(trackerProvider).flush();
      // each page shown also sends a list_view; this checks the search event
      expect(events.events.where((e) => e['name'] == 'search').single, {
        'name': 'search',
        'props': {'q': 'nothing', 'vertical': 'local_jobs', 'results': 0},
      });
    });

    testWidgets('an error shows a retry that loads again', (tester) async {
      var calls = 0;
      final c = await testContainer(
        fakeApi({
          '/v1/local-jobs': (_) =>
              ++calls == 1 ? apiError(500, 'internal', 'Server trouble') : ok([_card()], meta: {'page': 1, 'size': 10, 'total': 1}),
        }),
      );
      await tester.pumpWidget(_app(c, '/local-jobs'));
      await tester.pumpAndSettle();
      expect(find.text('Server trouble'), findsOneWidget);
      await tester.ensureVisible(find.text('Try again'));
      await tester.pump();
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('Cook needed for a family'), findsOneWidget);
    });
  });

  group('detail', () {
    testWidgets('a guest who taps Call is sent to log in, because the API says so', (tester) async {
      final c = await testContainer(
        fakeApi({
          '/v1/local-jobs/cook-needed-7': (_) => ok(_detail()),
          '/v1/local-jobs/7/contact': (req) {
            expect(req.headers['authorization'], isNull);
            return apiError(401, 'unauthenticated', 'Log in first.');
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();
      expect(find.text('Cook needed for a family'), findsOneWidget);
      expect(find.text('Number is hidden: 98XXXXXX10'), findsOneWidget);

      await tester.tap(find.text('Call'));
      await tester.pumpAndSettle();
      expect(find.text('Login from /local-jobs/post/cook-needed-7'), findsOneWidget);
    });

    testWidgets('signed in: the reveal opens WhatsApp with a greeting and reports contact_click once', (tester) async {
      final launched = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/url_launcher'), (call) async {
        launched.add((call.arguments as Map)['url'] as String);
        return true;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/url_launcher'), null));
      final events = _Events();
      var reveals = 0;
      final c = await testContainer(
        fakeApi({
          '/v1/events': events.handle,
          '/v1/local-jobs/cook-needed-7': (_) => ok(_detail()),
          '/v1/local-jobs/7/contact': (req) {
            reveals++;
            expect(req.headers['authorization'], 'Bearer t1');
            expect(jsonDecode(req.body), {'via': 'whatsapp'});
            return ok({'phone': '9876543210', 'telUrl': 'tel:+919876543210', 'whatsappUrl': 'https://wa.me/919876543210'});
          },
        }),
        token: 't1',
      );
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('WhatsApp'));
      await tester.pumpAndSettle();
      expect(find.text("Poster's number: 9876543210"), findsOneWidget);
      expect(launched.single, startsWith('https://wa.me/919876543210?text='));
      expect(Uri.parse(launched.single).queryParameters['text'], contains('Cook needed for a family'));

      // the number is known now: a second tap dials without another reveal or event
      await tester.tap(find.text('Call'));
      await tester.pumpAndSettle();
      expect(launched.last, 'tel:+919876543210');
      expect(reveals, 1);

      await c.read(trackerProvider).flush();
      final names = events.events.map((e) => e['name']).toList();
      expect(names, ['local_job_view', 'contact_click']);
      expect(events.events.first['props'], {'id': 7, 'vertical': 'local_jobs', 'category': 'cook', 'city': 'indore'});
      expect(events.events.last['props'], {'id': 7, 'via': 'whatsapp', 'vertical': 'local_jobs', 'category': 'cook', 'city': 'indore'});
    });

    testWidgets('report: needs a note for "other", then sends reason and note', (tester) async {
      Object? sent;
      final c = await testContainer(
        fakeApi({
          '/v1/local-jobs/cook-needed-7': (_) => ok(_detail()),
          '/v1/local-jobs/7/report': (req) {
            sent = jsonDecode(req.body);
            return http.Response(
              jsonEncode({
                'data': {'id': 1},
              }),
              201,
              headers: {'content-type': 'application/json'},
            );
          },
        }),
        token: 't1',
      );
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Report this job'));
      await tester.pumpAndSettle();
      // reason labels come from the served enums
      expect(find.text('Asks for money to give the job'), findsOneWidget);
      await tester.tap(find.text('Something else'));
      await tester.pump();
      await tester.tap(find.text('Send report'));
      await tester.pump();
      expect(find.text('Tell us what is wrong.'), findsOneWidget);
      expect(sent, isNull);

      await tester.enterText(find.widgetWithText(TextField, 'What is wrong?'), 'Asked me for a deposit');
      await tester.tap(find.text('Send report'));
      await tester.pumpAndSettle();
      expect(sent, {'reason': 'other', 'note': 'Asked me for a deposit'});
      expect(find.textContaining('Our team checks reported jobs'), findsOneWidget);
    });

    testWidgets('interest: shows the API message on a repeat, then marks the button sent', (tester) async {
      var tries = 0;
      final c = await testContainer(
        fakeApi({
          '/v1/local-jobs/cook-needed-7': (_) => ok(_detail(masked: null)),
          '/v1/local-jobs/7/interest': (req) {
            expect(jsonDecode(req.body), {'message': 'I can start tomorrow'});
            return ++tries == 1
                ? apiError(409, 'conflict', 'already')
                : http.Response(
                    jsonEncode({
                      'data': {'id': 3},
                    }),
                    201,
                    headers: {'content-type': 'application/json'},
                  );
          },
        }),
        token: 't1',
      );
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();
      // no number shared: only "I am interested" is offered
      expect(find.text('Call'), findsNothing);

      await tester.tap(find.text('Interested'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'I can start tomorrow');
      await tester.tap(find.text('Send'));
      await tester.pumpAndSettle();
      expect(find.text('You already showed interest. The poster has your number.'), findsOneWidget);

      await tester.tap(find.text('Send'));
      await tester.pumpAndSettle();
      expect(find.text('Sent'), findsOneWidget);
    });

    testWidgets('the owner sees no contact bar and no report button', (tester) async {
      final c = await testContainer(fakeApi({'/v1/local-jobs/cook-needed-7': (_) => ok(_detail(owner: true))}));
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();
      expect(find.textContaining('This is your post'), findsOneWidget);
      expect(find.text('Call'), findsNothing);
      expect(find.byTooltip('Report this job'), findsNothing);
    });
  });

  test('local_job_view is skipped for the owner and for previews', () async {
    for (final (owner, preview) in [(true, false), (false, true)]) {
      final c = await testContainer(fakeApi({'/v1/local-jobs/cook-needed-7': (_) => ok(_detail(owner: owner, preview: preview))}));
      final sub = c.listen(localJobDetailProvider('cook-needed-7'), (_, _) {});
      await c.read(localJobDetailProvider('cook-needed-7').future);
      sub.close();
      expect(c.read(trackerProvider).pending, 0, reason: 'owner $owner, preview $preview');
    }
  });
}
