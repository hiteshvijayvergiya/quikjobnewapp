import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/login_screen.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/jobs/job_card.dart';
import 'package:quikjob/features/jobs/jobs_repository.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Widget _screen(ProviderContainer c, Widget child) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp(localizationsDelegates: appLocalizationsDelegates, theme: buildTheme(Brightness.light), home: child),
);

const _job = {
  'id': 21,
  'slug': 'react-developer-chennai-21',
  'title': 'React Developer',
  'company': {'name': 'Nimbus Byteworks', 'verified': true},
  'city': {'name': 'Chennai'},
  'workMode': 'hybrid',
  'employmentType': 'full_time',
  'experienceMin': 2,
  'experienceMax': 5,
  'salary': {'min': 60000, 'max': 110000, 'period': 'monthly', 'currency': 'INR'},
  'skills': <Object>[],
  'appliesCount': 3,
};

void main() {
  group('login', () {
    testWidgets('checks the form on the device first, with the shared messages', (tester) async {
      final c = await testContainer(fakeApi({}));
      await tester.pumpWidget(_screen(c, const LoginScreen()));
      await tester.tap(find.text('Log in'));
      await tester.pump();
      expect(find.text('Enter your email or mobile number.'), findsOneWidget);
      expect(find.text('Enter your password.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, '12345');
      await tester.tap(find.text('Log in'));
      await tester.pump();
      expect(find.text('Enter a valid mobile number, like 9876543210.'), findsOneWidget);
    });

    testWidgets('shows API field errors under their field and other errors on top', (tester) async {
      var attempt = 0;
      final c = await testContainer(
        fakeApi({
          '/v1/auth/login': (req) {
            expect(jsonDecode(req.body), containsPair('client', 'android'));
            return ++attempt == 1
                ? apiError(
                    422,
                    'validation',
                    'Some fields need a fix',
                    fieldErrors: {
                      'identifier': ['No account with this number.'],
                    },
                  )
                : apiError(429, 'rate_limited', 'Too many tries. Wait a moment and try again');
          },
        }),
      );
      await tester.pumpWidget(_screen(c, const LoginScreen()));
      await tester.enterText(find.byType(TextFormField).at(0), '9876543210');
      await tester.enterText(find.byType(TextFormField).at(1), 'secret pass');

      await tester.tap(find.text('Log in'));
      await tester.pumpAndSettle();
      expect(find.text('No account with this number.'), findsOneWidget);

      await tester.tap(find.text('Log in'));
      await tester.pumpAndSettle();
      expect(find.text('Too many tries. Wait a moment and try again'), findsOneWidget);
    });
  });

  testWidgets('job cards take their labels from the served enums', (tester) async {
    final c = await testContainer(fakeApi({}));
    // work mode and salary period show the labels from /v1/meta/enums, not code values
    await tester.pumpWidget(_screen(c, Scaffold(body: JobCardTile(JobCard.fromJson(_job)))));
    expect(find.text('React Developer'), findsOneWidget);
    expect(find.textContaining('Per month'), findsOneWidget);
    expect(find.textContaining('Hybrid'), findsOneWidget);
    expect(find.textContaining('2–5 yrs'), findsOneWidget);
  });

  group('app start', () {
    testWidgets('first run: splash, then onboarding', (tester) async {
      final c = await testContainer(fakeApi({'/v1/geo/cities': (_) => ok([])}));
      await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
      await tester.pumpAndSettle();
      expect(find.text('Jobs near you, today'), findsOneWidget);

      // three Next taps walk the slides; the last one says Get started and opens the city step
      for (final title in ['Daily work, close to home', 'Buy and sell nearby', 'Safe, and fun too']) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
        expect(find.text(title), findsOneWidget);
      }
      expect(find.text('Next'), findsNothing);
      await tester.tap(find.text('Get started'));
      await tester.pumpAndSettle();
      expect(find.text('Where are you?'), findsOneWidget);

      // Back returns to the last slide; Skip on a slide also jumps to the city step
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Safe, and fun too'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.text('Where are you?'), findsOneWidget);
    });

    testWidgets('signed in and onboarded: home greets by name and lists jobs', (tester) async {
      final c = await testContainer(
        fakeApi({
          '/v1/auth/me': (req) {
            expect(req.headers['authorization'], 'Bearer t1');
            return ok({'id': 1, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar', 'emailVerified': false, 'phoneVerified': true});
          },
          '/v1/jobs': (_) => ok([_job], meta: {'page': 1, 'size': 8, 'total': 1}),
          '/v1/listings': (_) => ok([], meta: {'page': 1, 'size': 8, 'total': 0}),
          '/v1/local-jobs': (_) => ok([], meta: {'page': 1, 'size': 8, 'total': 0}),
          '/v1/me/chat-unread': (_) => ok({'total': 2}),
        }),
        prefs: {'onboarding.done': true},
        token: 't1',
      );
      await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
      await tester.pumpAndSettle();
      expect(find.textContaining('Ravi'), findsOneWidget);
      // the jobs slider sits below the hero and the categories
      await tester.scrollUntilVisible(find.text('React Developer'), 200, scrollable: find.byType(Scrollable).first);
      expect(find.text('React Developer'), findsOneWidget);
      // the empty local work and ads sliders are further down the page
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -500));
      await tester.pumpAndSettle();
      expect(find.text('Nothing here yet'), findsWidgets);
      // signed in: the Chats tab shows the unread count
      expect(find.text('2'), findsOneWidget);
      await c.read(chatLiveProvider)?.stop();
    });
  });
}
