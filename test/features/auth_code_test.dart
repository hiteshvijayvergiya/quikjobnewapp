import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/forgot_password_screen.dart';
import 'package:quikjob/features/auth/login_code_screen.dart';
import 'package:quikjob/features/auth/login_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

/// The auth screens with just enough routing to follow their links.
Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(
          path: '/auth/login',
          builder: (_, s) => LoginScreen(from: s.uri.queryParameters['from']),
        ),
        GoRoute(
          path: '/auth/login/otp',
          builder: (_, s) => LoginCodeScreen(from: s.uri.queryParameters['from']),
        ),
        GoRoute(path: '/auth/forgot-password', builder: (_, _) => const ForgotPasswordScreen()),
        GoRoute(
          path: '/done',
          builder: (_, _) => const Scaffold(body: Text('Signed in')),
        ),
      ],
    ),
  ),
);

const _sent = {'ok': true, 'message': 'If an account matches, we sent a code.', 'resendAfterSec': 30};

void main() {
  group('log in with a code', () {
    testWidgets('contact, then a code of the length from settings, with a resend countdown', (tester) async {
      final requests = <Map<String, dynamic>>[];
      final verifies = <Map<String, dynamic>>[];
      final c = await testContainer(
        fakeApi({
          '/v1/settings/public': (_) => ok({...settingsJson, 'accounts.otp_length': 4, 'accounts.sms_enabled': true}),
          '/v1/auth/login/otp/request': (req) {
            requests.add(jsonDecode(req.body) as Map<String, dynamic>);
            return ok(_sent);
          },
          '/v1/auth/login/otp/verify': (req) {
            verifies.add(jsonDecode(req.body) as Map<String, dynamic>);
            if (verifies.length == 1) {
              return apiError(
                422,
                'validation',
                'Some fields need a fix',
                fieldErrors: {
                  'code': ['That code is wrong or has expired.'],
                },
              );
            }
            return ok({
              'user': {'id': 5, 'status': 'active', 'name': 'Asha', 'accountType': 'seeker'},
              'token': 'new-token',
              'expiresAt': '2027-01-01T00:00:00Z',
              'restored': true,
            });
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/auth/login?from=/done'));
      await tester.tap(find.text('Log in with OTP instead'));
      await tester.pumpAndSettle();
      expect(find.textContaining('4-digit code'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), '+91 98765 43210');
      await tester.tap(find.text('Send code'));
      await tester.pump();
      await tester.pump();
      expect(requests.single, {'phone': '9876543210'});
      expect(find.text('Enter the code'), findsOneWidget);
      expect(find.text('We sent a 4-digit code to +91 9876543210.'), findsOneWidget);
      expect(find.text('Resend in 30s'), findsOneWidget);

      // a full code is sent on its own; the API's field message shows under the box
      await tester.enterText(find.byType(TextFormField), '1234');
      await tester.pump();
      await tester.pump();
      expect(find.text('That code is wrong or has expired.'), findsOneWidget);

      await tester.pump(const Duration(seconds: 30));
      expect(find.text('Resend code'), findsOneWidget);
      await tester.tap(find.text('Resend code'));
      await tester.pump();
      await tester.pump();
      expect(requests, hasLength(2));

      await tester.enterText(find.byType(TextFormField), '4321');
      await tester.pump();
      await tester.pump();
      await tester.pump();
      expect(verifies.last, {'phone': '9876543210', 'code': '4321', 'client': 'android'});
      expect(find.text('Signed in'), findsOneWidget);
      expect(find.textContaining('The deletion was cancelled'), findsOneWidget);
      expect(await c.read(tokenStoreProvider).read(), 'new-token');
      expect(c.read(sessionProvider).value?.name, 'Asha');
      await tester.pumpWidget(const SizedBox()); // stop the countdown
    });

    testWidgets('checks the contact first and shows a rate limit from the API', (tester) async {
      Object? sentBody;
      final c = await testContainer(
        fakeApi({
          '/v1/auth/login/otp/request': (req) {
            sentBody = jsonDecode(req.body);
            return apiError(429, 'rate_limited', 'Too many code requests from this network. Try again later.');
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/auth/login/otp'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send code'));
      await tester.pump();
      expect(find.text('Enter your email.'), findsOneWidget);

      // codes by SMS are off by default: a mobile number is not taken here
      expect(find.text('Email or mobile number'), findsNothing);
      await tester.enterText(find.byType(TextFormField), '9876543210');
      await tester.tap(find.text('Send code'));
      await tester.pump();
      expect(sentBody, isNull);

      await tester.enterText(find.byType(TextFormField), ' Asha@Example.com ');
      await tester.tap(find.text('Send code'));
      await tester.pumpAndSettle();
      expect(sentBody, {'email': 'asha@example.com'});
      expect(find.text('Too many code requests from this network. Try again later.'), findsOneWidget);
      expect(find.text('Enter the code'), findsNothing);
    });
  });

  testWidgets('forgot password: one neutral answer, then a resend countdown', (tester) async {
    Object? body;
    final c = await testContainer(
      fakeApi({
        '/v1/auth/password/forgot': (req) {
          body = jsonDecode(req.body);
          return ok({..._sent, 'message': 'If an account matches, we sent a reset link.'});
        },
      }),
    );
    await tester.pumpWidget(_app(c, '/auth/login'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'asha@example.com');
    await tester.tap(find.text('Send reset link'));
    await tester.pump();
    await tester.pump();
    expect(body, {'email': 'asha@example.com'});
    expect(find.text('Check your messages'), findsOneWidget);
    expect(find.text('If an account matches, we sent a reset link.'), findsOneWidget);
    expect(find.text('Send again in 30s'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
