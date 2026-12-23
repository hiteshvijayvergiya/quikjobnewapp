import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/core/validation/validators.dart';
import 'package:quikjob/features/account/two_step_screen.dart';
import 'package:quikjob/features/auth/login_code_screen.dart';
import 'package:quikjob/features/auth/login_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _body(http.Request req) => jsonDecode(req.body) as Map<String, dynamic>;

const _challenge = {
  'twoFactor': {'challenge': 'c-123', 'expiresAt': '2027-01-01T00:00:00Z'},
};
const _signedIn = {
  'user': {'id': 5, 'status': 'active', 'name': 'Asha', 'accountType': 'seeker'},
  'token': 'new-token',
  'expiresAt': '2027-01-01T00:00:00Z',
};
final _wrongCode = apiError(
  422,
  'validation',
  'Some fields need a fix',
  fieldErrors: {
    'code': ['That code is not right. Check the time on your phone and try the newest code.'],
  },
);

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
        GoRoute(
          path: '/done',
          builder: (_, _) => const Scaffold(body: Text('Signed in')),
        ),
        GoRoute(
          path: '/account',
          builder: (_, _) => const Scaffold(body: Text('Account tab')),
        ),
        GoRoute(path: '/account/two-step', builder: (_, _) => const TwoStepScreen()),
      ],
    ),
  ),
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  test('codes are read like the API reads them', () {
    const v = Validators(PublicSettings({}));
    for (final ok in ['123456', '123 456', 'tlvyc-nz6ll', 'TLVYC NZ6LL', 'tlvycnz6ll']) {
      expect(v.secondFactor(ok), isNull, reason: ok);
    }
    for (final bad in ['', '12345', '1234567', 'tlvyc-nz6l', 'abcde-fghi1', 'abcde-fghi8']) {
      expect(v.secondFactor(bad), isNotNull, reason: bad);
    }
    expect(totpCodeError('123 456'), isNull);
    expect(totpCodeError('tlvyc-nz6ll'), isNotNull);
    expect(groupedKey('QQMKWHGO6MTEAVQP7JR5YLFW47Y24NTC'), 'QQMK WHGO 6MTE AVQP 7JR5 YLFW 47Y2 4NTC');
  });

  group('log in with two-step verification', () {
    testWidgets('password, then a wrong app code, then a backup code', (tester) async {
      final verifies = <Map<String, dynamic>>[];
      final c = await testContainer(
        fakeApi({
          '/v1/auth/login': (_) => ok(_challenge),
          '/v1/auth/2fa/verify': (req) {
            verifies.add(_body(req));
            return verifies.length == 1 ? _wrongCode : ok(_signedIn);
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/auth/login?from=/done'));
      await tester.enterText(find.byType(TextFormField).at(0), 'asha@example.com');
      await tester.enterText(find.byType(TextFormField).at(1), 'correct-horse-9');
      await tester.tap(find.text('Log in'));
      await _settle(tester);

      // no session yet: only the challenge came back
      expect(find.text('Two-step verification'), findsOneWidget);
      expect(await c.read(tokenStoreProvider).read(), isNull);

      await tester.enterText(find.byKey(const Key('two-factor-code')), '000 000'); // a full code sends itself
      await _settle(tester);
      expect(find.textContaining('That code is not right'), findsOneWidget);

      await tester.tap(find.text('Lost your phone? Use a backup code'));
      await tester.pump();
      expect(find.text('Backup code'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('two-factor-code')), 'TLVYC NZ6LL');
      await tester.tap(find.text('Verify and log in'));
      await _settle(tester);

      // the boxes hold digits only
      expect(verifies, hasLength(2));
      expect(verifies.first, {'challenge': 'c-123', 'code': '000000', 'client': 'android'});
      expect(verifies.last, {'challenge': 'c-123', 'code': 'TLVYC NZ6LL', 'client': 'android'});
      expect(find.text('Signed in'), findsOneWidget);
      expect(await c.read(tokenStoreProvider).read(), 'new-token');
      expect(c.read(sessionProvider).value?.name, 'Asha');
    });

    testWidgets('checks the code first, and an expired sign-in goes back to the password', (tester) async {
      var verifies = 0;
      final c = await testContainer(
        fakeApi({
          '/v1/auth/login': (_) => ok(_challenge),
          '/v1/auth/2fa/verify': (_) {
            verifies++;
            return apiError(401, 'unauthenticated', 'This sign-in has expired. Sign in again.');
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/auth/login'));
      await tester.enterText(find.byType(TextFormField).at(0), 'asha@example.com');
      await tester.enterText(find.byType(TextFormField).at(1), 'correct-horse-9');
      await tester.tap(find.text('Log in'));
      await _settle(tester);

      await tester.enterText(find.byKey(const Key('two-factor-code')), '12345');
      await tester.tap(find.text('Verify and log in'));
      await tester.pump();
      expect(find.text('Enter the 6-digit code from your authenticator app, or a backup code.'), findsOneWidget);
      expect(verifies, 0);

      await tester.enterText(find.byKey(const Key('two-factor-code')), '123456'); // a full code sends itself
      await _settle(tester);
      expect(find.text('Sign in again'), findsOneWidget);

      await tester.tap(find.text('Back to log in'));
      await tester.pumpAndSettle();
      expect(find.text('asha@example.com'), findsOneWidget);
      expect(find.text('correct-horse-9'), findsNothing);
    });

    testWidgets('the email code login asks for the app code too', (tester) async {
      Map<String, dynamic>? verify;
      final c = await testContainer(
        fakeApi({
          '/v1/auth/login/otp/request': (_) => ok({'ok': true, 'message': 'sent', 'resendAfterSec': 30}),
          '/v1/auth/login/otp/verify': (_) => ok(_challenge),
          '/v1/auth/2fa/verify': (req) {
            verify = _body(req);
            return ok(_signedIn);
          },
        }),
      );
      await tester.pumpWidget(_app(c, '/auth/login/otp?from=/done'));
      await tester.enterText(find.byType(TextFormField), 'asha@example.com');
      await tester.tap(find.text('Send code'));
      await _settle(tester);
      await tester.enterText(find.byType(TextFormField), '123456');
      await _settle(tester);
      expect(find.text('Two-step verification'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('two-factor-code')), '654321'); // a full code sends itself
      await _settle(tester);
      expect(verify, {'challenge': 'c-123', 'code': '654321', 'client': 'android'});
      expect(find.text('Signed in'), findsOneWidget);
      await tester.pumpWidget(const SizedBox()); // stop the resend countdown
    });
  });

  testWidgets('account: turn on, save the backup codes, then turn off', (tester) async {
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var on = false;
    final calls = <String>[];
    final codes = [for (var i = 0; i < 10; i++) 'code${'abcdefghij'[i]}-xyz23'];
    final c = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) => ok(_signedIn['user']!),
        '/v1/me/2fa': (_) => ok({
          'enabled': on,
          'enabledAt': on ? '2026-12-23T00:00:00Z' : null,
          'backupCodesLeft': on ? 10 : 0,
          'available': true,
          'needsPassword': true,
        }),
        '/v1/me/2fa/setup': (_) {
          calls.add('setup');
          return ok({'secret': 'QQMKWHGO6MTEAVQP7JR5YLFW47Y24NTC', 'otpauthUrl': 'otpauth://totp/QuikJob:asha?secret=QQMK'});
        },
        '/v1/me/2fa/enable': (req) {
          calls.add('enable ${_body(req)['code']} ${_body(req)['password']}');
          if (_body(req)['code'] != '415608') return _wrongCode;
          on = true;
          return ok({'backupCodes': codes});
        },
        '/v1/me/2fa/disable': (req) {
          calls.add('disable ${_body(req)['code']}');
          on = false;
          return ok({'ok': true});
        },
      }),
      token: 't1',
    );
    await c.read(sessionProvider.future);
    await tester.pumpWidget(_app(c, '/account/two-step'));
    await _settle(tester);
    expect(find.text('Two-step verification is off'), findsOneWidget);

    await tester.tap(find.text('Turn on'));
    await _settle(tester);
    expect(find.text('QQMK WHGO 6MTE AVQP 7JR5 YLFW 47Y2 4NTC'), findsOneWidget);
    expect(find.text('Open in authenticator app'), findsOneWidget);

    // the password is asked first: empty is stopped on the phone
    await tester.enterText(find.byKey(const Key('two-step-enable-code')), '111 111');
    await tester.tap(find.text('Turn on'));
    await _settle(tester);
    expect(calls, ['setup']);
    await tester.enterText(find.descendant(of: find.byKey(const Key('two-step-password')), matching: find.byType(TextFormField)), 'correct-horse-9');
    await tester.tap(find.text('Turn on'));
    await _settle(tester);
    expect(find.textContaining('That code is not right'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('two-step-enable-code')), '415 608');
    await tester.tap(find.text('Turn on'));
    await _settle(tester);
    expect(find.text('Save your backup codes'), findsOneWidget);
    for (final code in codes) {
      expect(find.text(code), findsOneWidget);
    }

    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String;
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    await tester.tap(find.text('Copy all'));
    await tester.pump();
    expect(copied, codes.join('\n'));

    await tester.tap(find.text('I saved them'));
    await _settle(tester);
    expect(find.text('Two-step verification is on'), findsOneWidget);
    expect(find.text('10 unused codes left.'), findsOneWidget);

    await tester.tap(find.text('Turn off').last);
    await _settle(tester);
    expect(find.text('Turn off two-step verification'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('two-step-confirm-code')), 'codea-xyz23');
    await tester.tap(find.widgetWithText(FilledButton, 'Turn off'));
    await _settle(tester);
    expect(find.text('Two-step verification is off'), findsOneWidget);
    expect(calls, ['setup', 'enable 111111 correct-horse-9', 'enable 415608 correct-horse-9', 'disable codea-xyz23']);
  });
}
