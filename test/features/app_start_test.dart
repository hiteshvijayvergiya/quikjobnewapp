import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/auth_widgets.dart';
import 'package:quikjob/features/auth/login_screen.dart';
import 'package:quikjob/features/auth/signup_screen.dart';
import 'package:quikjob/features/auth/two_factor_step.dart';
import 'package:quikjob/core/api/api_error.dart';
import 'package:quikjob/core/ui/widgets.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/bootstrap/splash_screen.dart';
import 'package:quikjob/features/onboarding/onboarding_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

void main() {
  group('splash', () {
    testWidgets('runs while the session loads, then leaves within 1.2 s, with the first page already under it', (tester) async {
      final me = Completer<http.Response>();
      final api = fakeApi({});
      final c = await testContainer((req) => req.url.path == '/v1/auth/me' ? me.future : api(req), token: 't1');
      addTearDown(c.dispose);
      await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.byType(SplashView), findsWidgets);
      expect(find.byType(OnboardingScreen), findsNothing);

      me.complete(ok({'id': 5, 'status': 'active', 'name': 'Asha'}));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      expect(find.byType(OnboardingScreen), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1100));
      await tester.pump(const Duration(milliseconds: 400)); // the page change under it
      expect(find.byType(SplashView), findsNothing);
    });

    testWidgets('lets go after 4 s on a slow network; the account still signs in when its answer comes', (tester) async {
      final me = Completer<http.Response>();
      final api = fakeApi({});
      final c = await testContainer((req) => req.url.path == '/v1/auth/me' ? me.future : api(req), token: 't1');
      addTearDown(c.dispose);
      await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.byType(SplashView), findsNothing);
      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(c.read(sessionProvider).value, isNull);

      me.complete(ok({'id': 5, 'status': 'active', 'name': 'Asha'}));
      await tester.pump(const Duration(milliseconds: 100));
      expect(c.read(sessionProvider).value?.name, 'Asha');
    });

    testWidgets('a start without network signs in again when the person comes back to the app', (tester) async {
      var online = false;
      final api = fakeApi({});
      final c = await testContainer(
        (req) async => req.url.path != '/v1/auth/me'
            ? api(req)
            : online
            ? ok({'id': 5, 'status': 'active', 'name': 'Asha'})
            : throw http.ClientException('down'),
        token: 't1',
      );
      addTearDown(c.dispose);
      await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
      await tester.pump(const Duration(seconds: 1));
      expect(c.read(sessionProvider), isA<AsyncData<Me?>>().having((s) => s.value, 'value', isNull));

      online = true;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump(const Duration(milliseconds: 100));
      expect(c.read(sessionProvider).value?.name, 'Asha');
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('is one still picture when the phone asks for less motion', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      final me = Completer<http.Response>();
      final api = fakeApi({});
      final c = await testContainer((req) => req.url.path == '/v1/auth/me' ? me.future : api(req), token: 't1');
      addTearDown(c.dispose);
      await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
      await tester.pumpAndSettle();
      expect(find.byType(SplashView), findsOneWidget);
      me.complete(ok({'id': 5, 'status': 'active', 'name': 'Asha'}));
      await tester.pumpAndSettle();
      expect(find.byType(SplashView), findsNothing);
    });
  });

  testWidgets('a removed page says so, with the way home instead of "try again"', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildTheme(Brightness.light),
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(
          body: ErrorState(error: const ApiException(ApiErrorCode.notFound, 'gone', status: 404), onRetry: () {}),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Go home'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('code boxes: digits only, a full code sends itself, a wrong one shows its message', (tester) async {
    final code = TextEditingController();
    addTearDown(code.dispose);
    final sent = <String>[];
    Widget host({String? error}) => MaterialApp(
      theme: buildTheme(Brightness.light),
      home: Scaffold(
        body: CodeField(controller: code, length: 6, label: 'Code', validator: (_) => null, errorText: error, onCompleted: () => sent.add(code.text)),
      ),
    );
    await tester.pumpWidget(host());
    await tester.enterText(find.byType(TextFormField), '12a34');
    await tester.pump();
    expect(sent, isEmpty);
    expect(find.text('4'), findsOneWidget);
    // pasted from a message with a space in it
    await tester.enterText(find.byType(TextFormField), '123 456');
    expect(sent, ['123456']);

    code.clear();
    await tester.pumpWidget(host(error: 'Wrong code'));
    await tester.pumpAndSettle();
    expect(find.text('Wrong code'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Code')), findsWidgets);
  });

  testWidgets('the slides and the city step fit small, big and wide screens in every language', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = await testContainer(fakeApi({'/v1/geo/cities': (_) => ok(<Object>[])}));
    addTearDown(c.dispose);
    for (final size in const [Size(320, 640), Size(780, 360), Size(800, 1280), Size(1280, 800)]) {
      tester.view.physicalSize = size;
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: c,
            child: MaterialApp(
              key: ValueKey('$size$locale'),
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              theme: buildTheme(Brightness.light),
              home: const OnboardingScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'slides $size $locale');
        await tester.tap(find.text(lookupAppLocalizations(locale).onbSkip));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'city $size $locale');
      }
    }
  });

  testWidgets('sign-in, sign-up, codes and maintenance fit with bigger letters in every language', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = await testContainer(fakeApi({}));
    addTearDown(c.dispose);
    final pages = <Widget>[
      const LoginScreen(from: '/saved'),
      const SignupScreen(),
      const SignupScreen(accountType: 'seller'),
      TwoFactorStep(challenge: 'c', onDone: (_) {}, onRestart: () {}),
      MaintenanceScreen(siteName: 'QuikJob', onRetry: () {}),
    ];
    for (final size in const [Size(320, 640), Size(780, 360)]) {
      tester.view.physicalSize = size;
      for (final locale in AppLocalizations.supportedLocales) {
        for (final page in pages) {
          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: c,
              child: MaterialApp(
                key: UniqueKey(),
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: appLocalizationsDelegates,
                theme: buildTheme(Brightness.dark),
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.4)),
                  child: child!,
                ),
                home: page,
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '${page.runtimeType} $size $locale');
        }
      }
    }
  });
}
