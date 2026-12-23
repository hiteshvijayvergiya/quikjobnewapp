import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/profile_nudge.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _me(Map<String, dynamic>? completeness) => {
  'id': 3,
  'accountType': 'seeker',
  'status': 'active',
  'name': 'Ravi',
  'email': 'ravi@example.com',
  'emailVerified': false,
  'phoneVerified': false,
  'completeness': ?completeness,
};

Future<ProviderContainer> _signedIn(Map<String, dynamic>? completeness, {Map<String, Object> prefs = const {}}) async {
  final c = await testContainer(fakeApi({'/v1/auth/me': (_) => ok(_me(completeness))}), token: 't1', prefs: prefs);
  await c.read(sessionProvider.future);
  return c;
}

Widget _app(ProviderContainer c) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(body: ListView(children: const [ProfileNudgeCard(), ProfileStepsCard()])),
        ),
        GoRoute(
          path: '/account/contact',
          builder: (_, _) => const Scaffold(body: Text('Contact screen')),
        ),
        GoRoute(
          path: '/account/profile',
          builder: (_, _) => const Scaffold(body: Text('Profile screen')),
        ),
      ],
    ),
  ),
);

void main() {
  testWidgets('a half-done profile shows the percent and the next step; "Not now" hides the home card for 2 days', (tester) async {
    tester.view.physicalSize = const Size(900, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = await _signedIn({
      'percent': 29,
      'missing': ['phone', 'photo', 'city', 'headline', 'about'],
    });
    await tester.pumpWidget(_app(c));
    await tester.pumpAndSettle();

    expect(find.text('Your profile is 29% done'), findsOneWidget);
    expect(find.text('Next: Verify your mobile number'), findsOneWidget);
    expect(find.text('Finish your profile · 29%'), findsOneWidget);
    expect(find.text('Add a profile photo'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Verify your mobile number'));
    await tester.pumpAndSettle();
    expect(find.text('Contact screen'), findsOneWidget);
    GoRouter.of(tester.element(find.text('Contact screen'))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(find.text('Your profile is 29% done'), findsNothing);
    // the checklist on the Account tab stays
    expect(find.text('Finish your profile · 29%'), findsOneWidget);
    final until = c.read(prefsProvider).getInt('profileNudge.hiddenUntil')!;
    expect(DateTime.fromMillisecondsSinceEpoch(until).difference(DateTime.now()).inHours, inInclusiveRange(47, 48));
  });

  testWidgets('it comes back after the pause, and is gone at 100% or from an older API', (tester) async {
    final past = DateTime.now().subtract(const Duration(minutes: 1)).millisecondsSinceEpoch;
    final back = await _signedIn(
      {
        'percent': 86,
        'missing': ['password'],
      },
      prefs: {'profileNudge.hiddenUntil': past},
    );
    await tester.pumpWidget(_app(back));
    await tester.pumpAndSettle();
    expect(find.text('Your profile is 86% done'), findsOneWidget);
    expect(find.text('Next: Set a password'), findsOneWidget);

    for (final done in [
      {'percent': 100, 'missing': <String>[]},
      null,
    ]) {
      final c = await _signedIn(done);
      await tester.pumpWidget(_app(c));
      await tester.pumpAndSettle();
      expect(find.textContaining('Your profile is'), findsNothing);
      expect(find.textContaining('Finish your profile'), findsNothing);
    }
  });
}
