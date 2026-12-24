import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/account_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/chats/conversation_screen.dart';
import 'package:quikjob/features/limits/limits_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _me(List<String> limits) => {'id': 1, 'accountType': 'seller', 'status': 'active', 'name': 'Ravi Kumar', 'restrictions': limits};

Map<String, dynamic> _limit(int id, {bool active = true, String? until, Map<String, dynamic>? appeal}) => {
  'id': id,
  'kind': 'chat',
  'reason': 'spam',
  'note': 'The same text went to many people.',
  'startedAt': '2026-12-20T10:00:00Z',
  'until': until,
  'active': active,
  'canAppeal': active && appeal == null,
  'appeal': appeal,
};

Map<String, dynamic> _conversation(bool canSend) => {
  'id': 9,
  'subject': {
    'type': 'listing',
    'id': 5,
    'title': 'Honda City 2019',
    'slug': 'honda-city-5',
    'status': 'active',
    'live': true,
    'price': 450000,
    'currency': 'INR',
  },
  'role': 'buyer',
  'other': {'id': 2, 'name': 'Asha Verma', 'memberSince': '2023-02-01T00:00:00Z', 'phoneVerified': true},
  'unread': 0,
  'archived': false,
  'blocked': false,
  'canSend': canSend,
  'createdAt': '2026-12-01T00:00:00Z',
  'quickReplies': <String>[],
  'offerRules': {'allowed': false, 'canMake': false, 'agreed': false},
};

Future<void> _open(WidgetTester tester, String path, Map<String, http.Response Function(http.Request)> routes) async {
  tester.view.physicalSize = const Size(400, 2200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final c = await testContainer(fakeApi(routes), token: 't1', overrides: [chatLiveProvider.overrideWithValue(null)]);
  addTearDown(c.dispose);
  await c.read(sessionProvider.future);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp.router(
        localizationsDelegates: appLocalizationsDelegates,
        theme: buildTheme(Brightness.light),
        routerConfig: GoRouter(
          initialLocation: path,
          routes: [
            GoRoute(path: '/account', builder: (_, _) => const AccountScreen()),
            GoRoute(path: limitsPath, builder: (_, _) => const LimitsScreen()),
            GoRoute(path: '/chats/9', builder: (_, _) => const ConversationScreen(id: 9)),
          ],
        ),
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  testWidgets('a limit shows what, why and until when, and takes one appeal', (tester) async {
    Map<String, dynamic>? appeal;
    String? sent;
    await _open(tester, limitsPath, {
      '/v1/auth/me': (_) => ok(_me(['chat'])),
      '/v1/me/restrictions': (_) => ok([_limit(7, until: '2027-01-10T06:00:00Z', appeal: appeal)]),
      '/v1/me/restrictions/7/appeal': (req) {
        sent = (jsonDecode(req.body) as Map<String, dynamic>)['text'] as String;
        appeal = {'text': sent, 'status': 'open', 'answer': null, 'sentAt': '2026-12-24T10:00:00Z', 'answeredAt': null};
        return ok({'ok': true});
      },
    });
    expect(find.text('Until 10 Jan 2027'), findsOneWidget);
    expect(find.text('The same text went to many people.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Sorry');
    await tester.tap(find.text('Send appeal'));
    await _settle(tester);
    expect(find.text('Write at least 10 characters.'), findsOneWidget);
    expect(sent, isNull);

    await tester.enterText(find.byType(TextField), 'I answered people who asked for the price.');
    await tester.tap(find.text('Send appeal'));
    await _settle(tester);
    expect(sent, 'I answered people who asked for the price.');
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Appeal sent. Our team reads it and answers here.'), findsOneWidget);
  });

  testWidgets('an ended limit shows the answer and no form; a refused appeal shows why', (tester) async {
    await _open(tester, limitsPath, {
      '/v1/auth/me': (_) => ok(_me([])),
      '/v1/me/restrictions': (_) => ok([
        _limit(8),
        _limit(
          7,
          active: false,
          until: '2026-12-22T06:00:00Z',
          appeal: {'text': 'It was not me.', 'status': 'accepted', 'answer': 'You were right.'},
        ),
      ]),
      '/v1/me/restrictions/8/appeal': (_) => apiError(409, 'bad_state', 'This limit has ended, so there is nothing to appeal.'),
    });
    expect(find.text('Ended 22 Dec 2026'), findsOneWidget);
    expect(find.text('You were right.'), findsOneWidget);
    expect(find.text('Until our team lifts it'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Please look at this again.');
    await tester.tap(find.text('Send appeal'));
    await _settle(tester);
    expect(find.text('This limit has ended, so there is nothing to appeal.'), findsOneWidget);
  });

  testWidgets('the Account tab says so only while something is paused', (tester) async {
    await _open(tester, '/account', {
      '/v1/auth/me': (_) => ok(_me(['posting'])),
      '/v1/me/restrictions': (_) => ok(<Object>[]),
    });
    await tester.tap(find.text('Some things are paused on your account.'));
    await _settle(tester);
    expect(find.text('No limits'), findsOneWidget);

    await _open(tester, '/account', {'/v1/auth/me': (_) => ok(_me([]))});
    expect(find.byType(LimitsNotice), findsNothing);
  });

  testWidgets('paused messaging leads from the chat to the reason', (tester) async {
    await _open(tester, '/chats/9', {
      '/v1/auth/me': (_) => ok(_me(['chat'])),
      '/v1/me/conversations/9': (_) => ok(_conversation(false)),
      '/v1/me/conversations/9/messages': (_) => ok(<Object>[], meta: {'hasMore': false}),
      '/v1/me/restrictions': (_) => ok([_limit(7)]),
    });
    expect(find.text('Some things are paused on your account.'), findsOneWidget);
    await tester.tap(find.text('Reason'));
    await _settle(tester);
    expect(find.text('Until our team lifts it'), findsOneWidget);
  });

  testWidgets('what a chat rule tells the sender shows above the message box', (tester) async {
    await _open(tester, '/chats/9', {
      '/v1/auth/me': (_) => ok(_me([])),
      '/v1/me/conversations/9': (_) => ok(_conversation(true)),
      '/v1/me/conversations/9/messages': (req) => req.method == 'GET'
          ? ok(<Object>[], meta: {'hasMore': false})
          : ok(
              {'id': 4, 'conversationId': 9, 'senderId': 1, 'kind': 'text', 'text': 'Call me', 'createdAt': '2026-12-24T10:00:00Z'},
              meta: {'notice': 'Keep the talk in this chat.'},
            ),
    });
    await tester.enterText(find.byType(TextField), 'Call me');
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    await _settle(tester);
    expect(find.text('Keep the talk in this chat.'), findsOneWidget);
    await tester.tap(find.byTooltip('Dismiss'));
    await _settle(tester);
    expect(find.text('Keep the talk in this chat.'), findsNothing);
  });

  test('dates stay in the words of every language', () {
    for (final locale in appLanguages) {
      final l = lookupAppLocalizations(locale);
      expect(l.limitsUntil('X'), contains('X'), reason: '$locale');
      expect(l.limitsEndedOn('X'), contains('X'), reason: '$locale');
    }
  });
}
