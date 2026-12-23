import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/api/token_store.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/account_repository.dart';
import 'package:quikjob/features/account/contact_screen.dart';
import 'package:quikjob/features/account/delete_account_screen.dart';
import 'package:quikjob/features/account/password_screen.dart';
import 'package:quikjob/features/account/preferences_screen.dart';
import 'package:quikjob/features/account/profile_screen.dart';
import 'package:quikjob/features/account/rewards_repository.dart';
import 'package:quikjob/features/account/rewards_screen.dart';
import 'package:quikjob/features/account/sessions_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

typedef Routes = Map<String, http.Response Function(http.Request)>;

/// GET /v1/me/profile as the API sends it.
Map<String, dynamic> _profile({String? phone, bool phoneVerified = false, String? email = 'ravi@example.com', bool hasPassword = true}) => {
  'id': 3,
  'accountType': 'local',
  'name': 'Ravi Kumar',
  'headline': null,
  'bio': null,
  'city': null,
  'avatar': null,
  'email': email,
  'phone': phone,
  'emailVerified': email != null,
  'phoneVerified': phoneVerified,
  'hasPassword': hasPassword,
  'passwordChangedAt': null,
  'createdAt': '2026-12-01T10:00:00Z',
};

Map<String, dynamic> _me({String? phone}) => {
  'id': 3,
  'accountType': 'local',
  'status': 'active',
  'name': 'Ravi Kumar',
  'email': 'ravi@example.com',
  'phone': ?phone,
  'emailVerified': true,
  'phoneVerified': phone != null,
};

Map<String, dynamic> _body(http.Request req) => jsonDecode(req.body) as Map<String, dynamic>;

Future<ProviderContainer> _signedIn(Routes routes) async {
  final c = await testContainer(fakeApi({'/v1/auth/me': (_) => ok(_me()), ...routes}), token: 't1');
  await c.read(sessionProvider.future);
  return c;
}

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Home')),
        ),
        GoRoute(
          path: '/account',
          builder: (_, _) => const Scaffold(body: Text('Account tab')),
        ),
        GoRoute(
          path: '/account/contact',
          builder: (_, s) => ContactScreen(next: s.uri.queryParameters['next']),
        ),
        GoRoute(path: '/account/profile', builder: (_, _) => const ProfileScreen()),
        GoRoute(path: '/account/password', builder: (_, _) => const PasswordScreen()),
        GoRoute(path: '/account/sessions', builder: (_, _) => const SessionsScreen()),
        GoRoute(path: '/account/notifications', builder: (_, _) => const NotificationSettingsScreen()),
        GoRoute(path: '/account/privacy', builder: (_, _) => const PrivacySettingsScreen()),
        GoRoute(path: '/account/delete', builder: (_, _) => const DeleteAccountScreen()),
        GoRoute(
          path: '/account/rewards',
          builder: (_, s) => RewardsScreen(tab: s.uri.queryParameters['tab']),
        ),
        GoRoute(
          path: '/local-jobs/post',
          builder: (_, _) => const Scaffold(body: Text('Post form')),
        ),
      ],
    ),
  ),
);

void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(900, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

void main() {
  group('helpers mirror the web', () {
    test('streak boxes: the current run, a full run shows every box', () {
      expect(streakBoxes(0, 7), [false, false, false, false, false, false, false]);
      expect(streakBoxes(3, 7).where((d) => d).length, 3);
      expect(streakBoxes(7, 7).every((d) => d), isTrue);
      expect(streakBoxes(9, 7).where((d) => d).length, 2);
    });

    test('device label: app name, then browser on system, then the client', () {
      expect(deviceLabel(const AccountSession(id: 1, client: 'android', deviceName: 'OnePlus 12'), 'Android app'), 'OnePlus 12');
      const edge = 'Mozilla/5.0 (Windows NT 10.0) AppleWebKit/537.36 Chrome/120 Safari/537.36 Edg/120';
      expect(deviceLabel(const AccountSession(id: 1, client: 'web', userAgent: edge), 'Website'), 'Edge on Windows');
      expect(deviceLabel(const AccountSession(id: 1, client: 'ios'), 'iPhone app'), 'iPhone app');
    });

    test('phone shown in groups, check-in results in words, signed coins', () {
      expect(showPhone('9876543210', '91'), '+91 98765 43210');
      expect(const CheckinResult(result: 'paid', coins: 5, balance: 25).message, '+5 coins');
      expect(const CheckinResult(result: 'duplicate', coins: 0, balance: 25).message, 'Already checked in today.');
      expect(signedCoins(-1500), '−1,500');
      expect(deleteConfirmError(' DELETE '), isNull);
      expect(deleteConfirmError('delete'), 'Type DELETE to confirm.');
      expect(passwordAgainError('abc12345', ''), 'Type the new password again.');
      expect(ProfileRules.bio('x' * 11, 10), 'A few lines about you can be at most 10 characters.');
      expect(ProfileRules.headline(''), isNull);
    });
  });

  group('contact', () {
    testWidgets('add a number: code sent to it, a wrong code, then the right one saves it and refreshes me', (tester) async {
      _tall(tester);
      String? phone;
      final sent = <Map<String, dynamic>>[];
      final c = await _signedIn({
        '/v1/settings/public': (_) => ok({...settingsJson, 'accounts.sms_enabled': true}),
        '/v1/auth/me': (_) => ok(_me(phone: phone)),
        '/v1/me/profile': (_) => ok(_profile(phone: phone, phoneVerified: phone != null)),
        '/v1/me/phone/code': (req) {
          sent.add(_body(req));
          return ok({'resendAfterSec': 30});
        },
        '/v1/me/phone': (req) {
          final b = _body(req);
          if (b['code'] != '123456') {
            return apiError(
              400,
              'validation',
              'Check the code.',
              fieldErrors: {
                'code': ['That code is not right.'],
              },
            );
          }
          phone = b['phone'] as String;
          return ok(_profile(phone: phone, phoneVerified: true));
        },
      });
      await tester.pumpWidget(_app(c, '/account/contact'));
      await tester.pumpAndSettle();

      expect(find.text('Not added yet'), findsOneWidget);
      await _tap(tester, find.text('Add number'));

      // checked here first, with the shared rule's words
      await tester.enterText(find.byType(TextFormField), '12345');
      await _tap(tester, find.text('Send code'));
      expect(find.text('Enter a valid mobile number, like 9876543210.'), findsOneWidget);
      expect(sent, isEmpty);

      // stored form: country code and spaces dropped
      await tester.enterText(find.byType(TextFormField), '+91 98765 43210');
      await _tap(tester, find.text('Send code'));
      expect(sent, [
        {'phone': '9876543210'},
      ]);
      expect(find.text('Check your new number'), findsOneWidget);
      expect(find.text('We sent a 6-digit code to +91 98765 43210.'), findsOneWidget);
      expect(find.text('Resend in 30s'), findsOneWidget);

      // a full code is sent at once
      await tester.enterText(find.byType(TextFormField), '000000');
      await tester.pumpAndSettle();
      expect(find.text('That code is not right.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), '123456');
      await tester.pumpAndSettle();
      expect(find.text('Mobile number saved'), findsOneWidget);
      expect(find.text('+91 98765 43210 · verified'), findsOneWidget);
      // the session's me has the number now, so the local job form lets them post
      expect(c.read(sessionProvider).value!.phone, '9876543210');
      await tester.pump(const Duration(seconds: 31));
    });

    testWidgets('codes by SMS off (the default): a number is saved without a code and not called unverified', (tester) async {
      _tall(tester);
      String? phone;
      final c = await _signedIn({
        '/v1/auth/me': (_) => ok(_me(phone: phone)),
        '/v1/me/profile': (_) => ok(_profile(phone: phone)),
        '/v1/me/phone': (req) {
          expect(_body(req), {'phone': '9876543210'});
          phone = '9876543210';
          return ok(_profile(phone: phone));
        },
      });
      await tester.pumpWidget(_app(c, '/account/contact'));
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Add number'));
      await tester.enterText(find.byType(TextFormField), '+91 98765 43210');
      await _tap(tester, find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Mobile number saved'), findsOneWidget);
      expect(find.text('+91 98765 43210'), findsOneWidget);
      expect(find.textContaining('not verified'), findsNothing);
    });

    testWidgets('a number taken by someone else shows on the box; next goes back after saving', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        '/v1/me/profile': (_) => ok(_profile()),
        '/v1/me/email/code': (req) => _body(req)['email'] == 'taken@example.com'
            ? apiError(
                409,
                'conflict',
                'Taken',
                fieldErrors: {
                  'email': ['Another account uses this email.'],
                },
              )
            : ok({'resendAfterSec': 0}),
        '/v1/me/email': (_) => ok(_profile(email: 'new@example.com')),
      });
      await tester.pumpWidget(_app(c, '/account/contact?next=/local-jobs/post'));
      await tester.pumpAndSettle();

      await _tap(tester, find.text('Change').last);
      await tester.enterText(find.byType(TextFormField), 'Taken@Example.com');
      await _tap(tester, find.text('Send code'));
      expect(find.text('Another account uses this email.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'new@example.com');
      await _tap(tester, find.text('Send code'));
      await tester.enterText(find.byType(TextFormField), '654321');
      await tester.pumpAndSettle();
      expect(find.text('Post form'), findsOneWidget);
    });
  });

  group('profile', () {
    testWidgets('checks name and about against the shared rules, then saves and refreshes me', (tester) async {
      _tall(tester);
      Map<String, dynamic>? saved;
      final c = await testContainer(
        fakeApi({
          '/v1/auth/me': (_) => ok({..._me(), 'name': saved?['name'] ?? 'Ravi Kumar'}),
          '/v1/settings/public': (_) => ok({...settingsJson, 'accounts.bio_max': 20}),
          '/v1/me/profile': (req) {
            if (req.method == 'PATCH') saved = _body(req);
            return ok({..._profile(), ...?saved});
          },
        }),
        token: 't1',
      );
      await c.read(sessionProvider.future);
      await tester.pumpWidget(_app(c, '/account/profile'));
      await tester.pumpAndSettle();

      await tester.enterText(find.widgetWithText(TextFormField, 'Full name'), 'R');
      await tester.enterText(find.widgetWithText(TextFormField, 'About'), 'This is more than twenty letters');
      expect(find.text('Unsaved changes'), findsOneWidget);
      await _tap(tester, find.text('Save changes'));
      expect(find.text('Your name needs at least 2 characters.'), findsOneWidget);
      expect(find.text('A few lines about you can be at most 20 characters.'), findsOneWidget);
      expect(saved, isNull);

      await tester.enterText(find.widgetWithText(TextFormField, 'Full name'), '  Ravi   Sharma ');
      await tester.enterText(find.widgetWithText(TextFormField, 'About'), 'Driver in Indore');
      await _tap(tester, find.text('Save changes'));
      expect(saved, {'name': 'Ravi Sharma', 'headline': '', 'bio': 'Driver in Indore', 'cityId': null});
      expect(find.text('All changes saved'), findsOneWidget);
      expect(c.read(sessionProvider).value!.name, 'Ravi Sharma');
    });
  });

  group('password', () {
    testWidgets('mismatch is caught here; a wrong current password comes back on its box; success says how many devices', (tester) async {
      _tall(tester);
      var tries = 0;
      final c = await _signedIn({
        '/v1/me/profile': (_) => ok(_profile()),
        '/v1/me/password': (req) {
          tries++;
          expect(_body(req)['currentPassword'], isNotNull);
          if (_body(req)['currentPassword'] != 'old-pass-1') {
            return apiError(
              400,
              'validation',
              'Check the form.',
              fieldErrors: {
                'currentPassword': ["That isn't your current password."],
              },
            );
          }
          return ok({'ok': true, 'sessionsEnded': 2});
        },
      });
      await tester.pumpWidget(_app(c, '/account/password'));
      await tester.pumpAndSettle();
      expect(find.text('Change password'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Current password'), 'wrong-pass');
      await tester.enterText(find.widgetWithText(TextFormField, 'New password'), 'mango-river-42');
      await tester.enterText(find.widgetWithText(TextFormField, 'Type it again'), 'mango-river-43');
      await _tap(tester, find.text('Update password'));
      expect(find.text("Passwords don't match."), findsOneWidget);
      expect(tries, 0);

      await tester.enterText(find.widgetWithText(TextFormField, 'Type it again'), 'mango-river-42');
      await _tap(tester, find.text('Update password'));
      expect(find.text("That isn't your current password."), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Current password'), 'old-pass-1');
      await _tap(tester, find.text('Update password'));
      expect(find.text('Password changed'), findsOneWidget);
      expect(find.text('Use your new password next time you log in. We logged you out on 2 other devices.'), findsOneWidget);
    });

    testWidgets('too many wrong tries shows the API message at the top', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        '/v1/me/profile': (_) => ok(_profile()),
        '/v1/me/password': (_) => apiError(429, 'rate_limited', 'Too many wrong passwords. Wait a few minutes and try again.'),
      });
      await tester.pumpWidget(_app(c, '/account/password'));
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextFormField, 'Current password'), 'old-pass-1');
      await tester.enterText(find.widgetWithText(TextFormField, 'New password'), 'mango-river-42');
      await tester.enterText(find.widgetWithText(TextFormField, 'Type it again'), 'mango-river-42');
      await _tap(tester, find.text('Update password'));
      expect(find.text('Too many wrong passwords. Wait a few minutes and try again.'), findsOneWidget);
    });
  });

  group('sessions', () {
    List<Map<String, dynamic>> rows(bool withPhone) => [
      {
        'id': 1,
        'client': 'android',
        'deviceName': 'OnePlus 12',
        'userAgent': null,
        'ip': null,
        'createdAt': '2026-12-01T10:00:00Z',
        'lastSeenAt': '2026-12-19T10:00:00Z',
        'current': true,
      },
      if (withPhone)
        {
          'id': 2,
          'client': 'web',
          'deviceName': null,
          'userAgent': 'Mozilla/5.0 (Windows NT 10.0) Chrome/120 Safari/537.36',
          'ip': '10.0.0.1',
          'createdAt': '2026-12-01T10:00:00Z',
          'lastSeenAt': '2026-12-18T10:00:00Z',
          'current': false,
        },
    ];

    testWidgets('logging out another device asks first; cancel does nothing', (tester) async {
      _tall(tester);
      var other = true;
      var deletes = 0;
      final c = await _signedIn({
        '/v1/me/sessions': (_) => ok(rows(other)),
        '/v1/me/sessions/2': (req) {
          expect(req.method, 'DELETE');
          deletes++;
          other = false;
          return ok({'ok': true, 'current': false});
        },
      });
      await tester.pumpWidget(_app(c, '/account/sessions'));
      await tester.pumpAndSettle();
      expect(find.text('Chrome on Windows'), findsOneWidget);
      expect(find.text('This device'), findsOneWidget);

      await _tap(tester, find.byTooltip('Log out Chrome on Windows'));
      expect(find.text('Log out Chrome on Windows?'), findsOneWidget);
      await _tap(tester, find.text('Cancel'));
      expect(deletes, 0);

      await _tap(tester, find.byTooltip('Log out Chrome on Windows'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Log out'));
      expect(deletes, 1);
      expect(find.text('That device is logged out.'), findsOneWidget);
      expect(find.text('Chrome on Windows'), findsNothing);
      expect(find.text('Log out all other devices'), findsNothing);
    });

    testWidgets('log out all other devices, and this device signs out here too', (tester) async {
      _tall(tester);
      var others = 0;
      final c = await _signedIn({
        '/v1/me/sessions': (_) => ok(rows(others == 0)),
        '/v1/me/sessions/revoke-others': (_) {
          others++;
          return ok({'ok': true, 'sessionsEnded': 1});
        },
        '/v1/me/sessions/1': (_) => ok({'ok': true, 'current': true}),
      });
      await tester.pumpWidget(_app(c, '/account/sessions'));
      await tester.pumpAndSettle();

      await _tap(tester, find.text('Log out all other devices'));
      expect(find.text('Log out 1 other device?'), findsOneWidget);
      await _tap(tester, find.widgetWithText(FilledButton, 'Log out'));
      expect(others, 1);
      expect(find.text('Logged out on every other device.'), findsOneWidget);

      await _tap(tester, find.byTooltip('Log out OnePlus 12'));
      expect(find.text('Log out on this device?'), findsOneWidget);
      await _tap(tester, find.widgetWithText(FilledButton, 'Log out'));
      expect(find.text('Home'), findsOneWidget);
      expect(c.read(sessionProvider).value, isNull);
      expect(await (c.read(tokenStoreProvider) as MemoryTokenStore).read(), isNull);
    });
  });

  group('preferences', () {
    testWidgets('a switch saves at once and flips back when the save fails', (tester) async {
      _tall(tester);
      var fail = false;
      final changes = <Map<String, dynamic>>[];
      final c = await _signedIn({
        '/v1/me/preferences': (req) {
          if (req.method == 'PATCH') {
            changes.add(_body(req));
            if (fail) return apiError(500, 'internal', 'Could not save. Try again.');
            return ok({
              'notifications': <String, Object>{},
              'privacy': {'show_online': false, 'personalised_ads': true},
            });
          }
          return ok({
            'notifications': {
              'local_post_contacts': ['push', 'whatsapp'],
            },
            'privacy': {'show_online': true, 'personalised_ads': true},
          });
        },
      });
      await tester.pumpWidget(_app(c, '/account/privacy'));
      await tester.pumpAndSettle();
      expect(find.text('Show when I am online'), findsOneWidget);
      expect(find.text('Let employers find my profile'), findsNothing);

      await _tap(tester, find.text('Show when I am online'));
      expect(changes.last, {
        'privacy': {'show_online': false},
      });
      final online = find.widgetWithText(SwitchListTile, 'Show when I am online');
      expect(tester.widget<SwitchListTile>(online).value, isFalse);

      fail = true;
      await _tap(tester, find.text('Personalised ads'));
      expect(find.text('Could not save. Try again.'), findsOneWidget);
      expect(tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, 'Personalised ads')).value, isTrue);
    });

    testWidgets('notifications: only the topics the API sends, a chip per channel', (tester) async {
      _tall(tester);
      final changes = <Map<String, dynamic>>[];
      final c = await _signedIn({
        '/v1/me/preferences': (req) {
          if (req.method == 'PATCH') changes.add(_body(req));
          return ok({
            'notifications': {
              'local_post_contacts': ['push', 'whatsapp'],
              'tips_offers': <String>[],
            },
            'privacy': <String, Object>{},
          });
        },
      });
      await tester.pumpWidget(_app(c, '/account/notifications'));
      await tester.pumpAndSettle();
      expect(find.text('Calls and WhatsApp on my local posts'), findsOneWidget);
      expect(find.text('Job matches'), findsNothing);
      await _tap(tester, find.byTooltip('Tips and offers by Email'));
      expect(changes.single, {
        'notifications': {
          'tips_offers': ['email'],
        },
      });
    });
  });

  group('delete account', () {
    testWidgets('needs the word and a confirm, then signs out with the undo date', (tester) async {
      _tall(tester);
      Map<String, dynamic>? sent;
      final c = await _signedIn({
        '/v1/me/profile': (_) => ok(_profile()),
        '/v1/me/delete': (req) {
          sent = _body(req);
          return ok({'deleteAfter': '2026-12-26T10:00:00Z'});
        },
      });
      await tester.pumpWidget(_app(c, '/account/delete'));
      await tester.pumpAndSettle();
      expect(find.text('Log in within 7 days to cancel. After that it can\'t be undone.', findRichText: true), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Your password'), 'old-pass-1');
      await tester.enterText(find.widgetWithText(TextFormField, 'Type DELETE to confirm'), 'delete');
      await _tap(tester, find.widgetWithText(FilledButton, 'Delete my account'));
      expect(find.text('Type DELETE to confirm.'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Type DELETE to confirm'), 'DELETE');
      await _tap(tester, find.widgetWithText(FilledButton, 'Delete my account'));
      expect(find.text('Delete your account for good?'), findsOneWidget);
      await _tap(tester, find.text('Cancel').last);
      expect(sent, isNull);

      await _tap(tester, find.widgetWithText(FilledButton, 'Delete my account'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Delete my account').last);
      expect(sent, {'password': 'old-pass-1', 'confirm': 'DELETE'});
      expect(find.text('Your account is scheduled for deletion'), findsOneWidget);
      expect(find.textContaining('Log in before 26 Dec 2026 and it is cancelled.'), findsOneWidget);
      await _tap(tester, find.text('Go to the home page'));
      expect(find.text('Home'), findsOneWidget);
      expect(c.read(sessionProvider).value, isNull);
    });

    testWidgets('an account without a password is not asked for one', (tester) async {
      _tall(tester);
      final c = await _signedIn({'/v1/me/profile': (_) => ok(_profile(hasPassword: false))});
      await tester.pumpWidget(_app(c, '/account/delete'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, 'Your password'), findsNothing);
    });
  });

  group('rewards', () {
    Map<String, dynamic> wallet({required bool checkedIn, int balance = 20, int days = 2}) => {
      'balance': balance,
      'lifetimeEarned': 120,
      'paused': false,
      'streak': {'days': days, 'checkedInToday': checkedIn, 'length': 7, 'bonus': 50},
      'rules': [
        {'type': 'daily_checkin', 'coins': 5, 'dailyCap': 1, 'usedToday': checkedIn ? 1 : 0},
        {'type': 'invite', 'coins': 100, 'dailyCap': 5, 'usedToday': 0},
        {'type': 'game_play', 'coins': 2, 'dailyCap': 3, 'usedToday': 3},
      ],
      'expiryDays': 365,
    };

    testWidgets('check in pays once, then shows checked in', (tester) async {
      _tall(tester);
      var checkedIn = false;
      var calls = 0;
      final c = await _signedIn({
        '/v1/me/coins': (_) => ok(wallet(checkedIn: checkedIn, balance: checkedIn ? 25 : 20, days: checkedIn ? 3 : 2)),
        '/v1/me/coins/checkin': (_) {
          calls++;
          checkedIn = true;
          return ok({'result': 'paid', 'coins': 5, 'balance': 25, 'streak': 3});
        },
      });
      await tester.pumpWidget(_app(c, '/account/rewards'));
      await tester.pumpAndSettle();
      expect(find.text('20'), findsOneWidget);
      expect(find.text('2 days in a row'), findsOneWidget);
      expect(find.text('Day 7 of a streak pays 50 coins.'), findsOneWidget);
      // ways to earn leave the check-in out; a used-up one says so
      expect(find.text('Invite a friend'), findsOneWidget);
      expect(find.text('Done today'), findsOneWidget);
      expect(find.textContaining('they expire 365 days after you earn them'), findsOneWidget);

      await _tap(tester, find.text('Check in · +5'));
      expect(calls, 1);
      expect(find.text('+5 coins'), findsWidgets);
      expect(find.text('25'), findsOneWidget);
      expect(find.text('3 days in a row'), findsOneWidget);
      final done = find.widgetWithText(FilledButton, 'Checked in today');
      expect(tester.widget<FilledButton>(done).onPressed, isNull);
    });

    testWidgets('already checked in today: the button is off and nothing is sent', (tester) async {
      _tall(tester);
      var calls = 0;
      final c = await _signedIn({
        '/v1/me/coins': (_) => ok(wallet(checkedIn: true)),
        '/v1/me/coins/checkin': (_) {
          calls++;
          return ok({'result': 'duplicate', 'coins': 0, 'balance': 20, 'streak': 2});
        },
      });
      await tester.pumpWidget(_app(c, '/account/rewards'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Checked in today'));
      await tester.pumpAndSettle();
      expect(calls, 0);
      expect(find.text('Check in · +5'), findsNothing);
    });

    testWidgets('history pages and invite tab with the link and friends', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        '/v1/me/coins': (_) => ok(wallet(checkedIn: false)),
        '/v1/me/coins/history': (req) => ok(
          [
            {
              'id': 9,
              'kind': 'earn',
              'type': 'daily_checkin',
              'amount': 5,
              'balanceAfter': 20,
              'note': 'Daily check-in',
              'createdAt': '2026-12-19T09:00:00Z',
              'expiresAt': null,
            },
            {
              'id': 8,
              'kind': 'expire',
              'type': null,
              'amount': -3,
              'balanceAfter': 15,
              'note': null,
              'createdAt': '2026-12-18T09:00:00Z',
              'expiresAt': null,
            },
          ],
          meta: {'page': 1, 'size': 20, 'total': 2},
        ),
        '/v1/me/invite': (_) => ok({
          'code': 'AB12CD34',
          'path': '/r/AB12CD34',
          'coins': 100,
          'windowDays': 30,
          'invites': [
            {'name': 'Asha', 'status': 'pending', 'reason': null, 'createdAt': '2026-12-18T09:00:00Z', 'settledAt': null},
            {'name': 'Vik', 'status': 'rejected', 'reason': 'phone_used', 'createdAt': '2026-12-17T09:00:00Z', 'settledAt': null},
          ],
        }),
      });
      await tester.pumpWidget(_app(c, '/account/rewards?tab=history'));
      await tester.pumpAndSettle();
      expect(find.text('Daily check-in'), findsOneWidget);
      expect(find.text('+5'), findsOneWidget);
      expect(find.text('−3'), findsOneWidget);

      await _tap(tester, find.text('Invite friends').first);
      expect(find.text('quikjob.in/r/AB12CD34'), findsOneWidget);
      expect(find.text('100 coins for each friend who joins with your link and verifies their mobile number within 30 days.'), findsOneWidget);
      expect(find.text('Waiting'), findsOneWidget);
      expect(find.textContaining('This number was already paid for'), findsOneWidget);
      // no share package is installed: the link goes to the clipboard
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String;
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
      await tester.tap(find.text('Copy'));
      await tester.pump();
      expect(copied, 'https://quikjob.in/r/AB12CD34');
      expect(find.text('Copied'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 3));
    });
  });
}
