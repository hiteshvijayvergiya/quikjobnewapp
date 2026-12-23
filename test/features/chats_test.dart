import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quikjob/features/chats/chats_repository.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/chats/conversation_screen.dart';
import 'package:quikjob/features/chats/inbox_screen.dart';
import 'package:quikjob/features/local_jobs/local_job_detail_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

const _meId = 1, _otherId = 2;

http.Response _me(http.Request _) => ok({'id': _meId, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'});

http.Response _created(Object data) => http.Response(jsonEncode({'data': data}), 201, headers: {'content-type': 'application/json'});

String _iso(DateTime t) => t.toUtc().toIso8601String();

Map<String, dynamic> _msg(int id, {int? sender = _otherId, String text = 'Hello', DateTime? at, String? clientId}) => {
  'id': id,
  'conversationId': 9,
  'senderId': sender,
  'kind': 'text',
  'text': text,
  'media': null,
  'offer': null,
  'systemEvent': null,
  'riskFlags': <String>[],
  'clientId': clientId,
  'editedAt': null,
  'deleted': false,
  'createdAt': _iso(at ?? DateTime.now()),
};

Map<String, dynamic> _conv({int unread = 0, bool canSend = true, Map<String, dynamic>? last}) => {
  'id': 9,
  'subject': {
    'type': 'listing',
    'id': 5,
    'title': 'Honda City 2019',
    'slug': 'honda-city-5',
    'price': 450000,
    'currency': 'INR',
    'status': 'active',
    'live': true,
    'imageUrl': null,
  },
  'role': 'buyer',
  'other': {'id': _otherId, 'name': 'Asha Verma', 'memberSince': '2023-02-01T00:00:00Z', 'phoneVerified': true},
  'lastMessage': last,
  'lastMessageAt': last?['createdAt'],
  'unread': unread,
  'archived': false,
  'mutedUntil': null,
  'blocked': false,
  'canSend': canSend,
  'openOffer': null,
  'createdAt': '2026-12-01T00:00:00Z',
  'quickReplies': ['Is it still available?'],
  'otherLastReadMessageId': null,
  'myLastReadMessageId': null,
  'offerRules': {'allowed': true, 'min': 225000, 'max': 450000, 'left': 4, 'canMake': true, 'agreed': false},
};

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(path: '/chats', builder: (_, _) => const ChatsInboxScreen()),
        GoRoute(
          path: '/chats/:id',
          builder: (_, s) => ConversationScreen(id: int.parse(s.pathParameters['id']!)),
        ),
        GoRoute(
          path: '/local-jobs/post/:slug',
          builder: (_, s) => LocalJobDetailScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(
          path: '/auth/login',
          builder: (_, s) => Scaffold(body: Text('Login from ${s.uri.queryParameters['from']}')),
        ),
        GoRoute(
          path: '/ads',
          builder: (_, _) => const Scaffold(body: Text('Ads')),
        ),
      ],
    ),
  ),
);

/// Signed in as Ravi (id 1), with no live connection: these tests drive the screens through the API alone.
Future<ProviderContainer> _signedIn(Map<String, http.Response Function(http.Request)> routes) async {
  final c = await testContainer(fakeApi({'/v1/auth/me': _me, ...routes}), token: 't1', overrides: [chatLiveProvider.overrideWithValue(null)]);
  await c.read(sessionProvider.future);
  return c;
}

void main() {
  group('inbox', () {
    testWidgets('lists chats with unread badges and switches tabs by the served filter', (tester) async {
      final seen = <Map<String, String>>[];
      final c = await _signedIn({
        '/v1/me/conversations': (req) {
          seen.add(req.url.queryParameters);
          final rows = req.url.queryParameters['filter'] == 'unread' ? <Object>[] : [_conv(unread: 3, last: _msg(4, text: 'Is Sunday fine?'))];
          return ok(rows, meta: {'page': 1, 'size': 30, 'total': rows.length, 'unreadTotal': 3});
        },
      });
      await tester.pumpWidget(_app(c, '/chats'));
      await tester.pumpAndSettle();

      expect(find.text('Asha Verma'), findsOneWidget);
      expect(find.text('Is Sunday fine?'), findsOneWidget);
      expect(find.text('Ad · Honda City 2019'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(seen.first, containsPair('filter', 'all'));
      expect(seen.first['size'], '${settingsJson['chats.page_size']}');

      // tab labels come from ChatInboxFilter in /v1/meta/enums
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(seen.last, containsPair('filter', 'unread'));
      expect(find.text('No chats here'), findsOneWidget);

      await tester.tap(find.text('Local job'));
      await tester.pumpAndSettle();
      expect(seen.last, containsPair('subjectType', 'local_job'));
    });

    testWidgets('an error shows a retry; a guest is asked to log in', (tester) async {
      var calls = 0;
      final c = await _signedIn({
        '/v1/me/conversations': (_) =>
            ++calls == 1 ? apiError(500, 'internal', 'Server trouble') : ok([_conv()], meta: {'page': 1, 'size': 30, 'total': 1, 'unreadTotal': 0}),
      });
      await tester.pumpWidget(_app(c, '/chats'));
      await tester.pumpAndSettle();
      expect(find.text('Server trouble'), findsOneWidget);
      await tester.ensureVisible(find.text('Try again'));
      await tester.pump();
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('Asha Verma'), findsOneWidget);

      final guest = await testContainer(fakeApi({}), overrides: [chatLiveProvider.overrideWithValue(null)]);
      await tester.pumpWidget(_app(guest, '/chats'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log in or sign up'));
      await tester.pumpAndSettle();
      expect(find.text('Login from /chats'), findsOneWidget);
    });
  });

  group('conversation', () {
    testWidgets('pages older messages upward with day separators and marks the newest read', (tester) async {
      final now = DateTime.now();
      final pages = <Map<String, String>>[];
      int? readUpTo;
      final c = await _signedIn({
        '/v1/me/conversations/9': (_) => ok(_conv()),
        '/v1/me/conversations/9/messages': (req) {
          pages.add(req.url.queryParameters);
          if (req.url.queryParameters['before'] == '2') {
            return ok(
              [_msg(1, text: 'Is it still available?', sender: _meId, at: now.subtract(const Duration(days: 40)))],
              meta: {'hasMore': false},
            );
          }
          // newest first, as the API sends them
          return ok(
            [_msg(3, text: 'Yes, come today'), _msg(2, text: 'Price is fixed', at: now.subtract(const Duration(days: 1)))],
            meta: {'hasMore': true},
          );
        },
        '/v1/me/conversations/9/read': (req) {
          readUpTo = (jsonDecode(req.body) as Map)['messageId'] as int;
          return ok({
            'lastReadMessageId': readUpTo,
            'unread': {'conversation': 0, 'total': 0},
          });
        },
      });
      await tester.pumpWidget(_app(c, '/chats/9'));
      await tester.pumpAndSettle();

      expect(find.text('Asha Verma'), findsOneWidget);
      expect(find.text('Honda City 2019'), findsOneWidget);
      expect(find.text('Yes, come today'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Yesterday'), findsOneWidget);
      expect(pages.first['size'], '${settingsJson['chats.page_size']}');
      expect(readUpTo, 3);
      // the offer bounds and "Make offer" come from offerRules
      expect(find.text('Make offer'), findsOneWidget);

      await tester.tap(find.text('Show older messages'));
      await tester.pumpAndSettle();
      expect(pages.last, containsPair('before', '2'));
      expect(find.text('Is it still available?'), findsWidgets);
      expect(find.textContaining('Stay safe'), findsOneWidget);
      expect(find.text('Show older messages'), findsNothing);
    });

    testWidgets('sends text once with a clientId, shown at once and confirmed by the API', (tester) async {
      Map<String, dynamic>? sent;
      final c = await _signedIn({
        '/v1/me/conversations/9': (_) => ok(_conv()),
        '/v1/me/conversations/9/messages': (req) {
          if (req.method == 'GET') return ok(<Object>[], meta: {'hasMore': false});
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          return _created(_msg(10, sender: _meId, text: sent!['text'] as String, clientId: sent!['clientId'] as String));
        },
      });
      await tester.pumpWidget(_app(c, '/chats/9'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Say hi to Asha'), findsOneWidget);
      // quick replies come from the chat detail (settings for my side)
      expect(find.text('Is it still available?'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '  Can I see it on Sunday?  ');
      await tester.pump();
      await tester.tap(find.byTooltip('Send'));
      await tester.pumpAndSettle();

      expect(sent!['kind'], 'text');
      expect(sent!['text'], 'Can I see it on Sunday?');
      expect(sent!['clientId'], matches(RegExp(r'^[A-Za-z0-9_-]{1,64}$')));
      expect(find.text('Can I see it on Sunday?'), findsOneWidget);
      expect(find.bySemanticsLabel('Sent'), findsOneWidget);
      expect(find.text('Not sent · Tap to retry'), findsNothing);
    });

    testWidgets('paused messaging: the API reason shows and the composer locks', (tester) async {
      var detailCalls = 0;
      const reason = 'Your messaging is paused until 2027-01-05. Contact support if this is a mistake.';
      final c = await _signedIn({
        // the first load still allows sending; the reload after the refusal does not
        '/v1/me/conversations/9': (_) => ok(_conv(canSend: ++detailCalls == 1)),
        '/v1/me/conversations/9/messages': (req) =>
            req.method == 'GET' ? ok(<Object>[], meta: {'hasMore': false}) : apiError(403, 'forbidden', reason),
      });
      await tester.pumpWidget(_app(c, '/chats/9'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Hello?');
      await tester.pump();
      await tester.tap(find.byTooltip('Send'));
      await tester.pumpAndSettle();

      expect(find.text('Not sent · Tap to retry'), findsOneWidget);
      expect(find.text(reason), findsWidgets);
      expect(find.byType(TextField), findsNothing);
      expect(find.byTooltip('Send'), findsNothing);
    });

    testWidgets('a live event adds the new message and marks it read; their read mark turns my tick', (tester) async {
      final sse = StreamController<List<int>>();
      final reads = <int>[];
      final routes = <String, http.Response Function(http.Request)>{
        '/v1/auth/me': _me,
        '/v1/me/conversations/9': (_) => ok(_conv()),
        '/v1/me/conversations/9/messages': (_) => ok(
          [_msg(3, sender: _meId, text: 'Is it available?')],
          meta: {'hasMore': false},
        ),
        '/v1/me/conversations/9/read': (req) {
          reads.add((jsonDecode(req.body) as Map)['messageId'] as int);
          return ok({
            'lastReadMessageId': reads.last,
            'unread': {'conversation': 0, 'total': 0},
          });
        },
        '/v1/me/chat-unread': (_) => ok({'total': 1}),
        '/v1/me/events': (_) => ok(<Object>[], meta: {'cursor': 50}),
      };
      final api = fakeApi(routes);
      final c = await testContainer(
        api,
        token: 't1',
        overrides: [
          chatLiveProvider.overrideWith((ref) {
            final live = ChatLive(
              repo: ref.watch(chatsRepositoryProvider),
              client: MockClient.streaming((req, _) async {
                if (req.url.path == '/v1/me/events/stream') return http.StreamedResponse(sse.stream, 200);
                final res = await api(req as http.Request);
                return http.StreamedResponse(Stream.value(res.bodyBytes), res.statusCode, headers: res.headers);
              }),
              baseUrl: Uri.parse('http://api.test'),
              readToken: () async => 't1',
              pollEvery: const Duration(seconds: 10),
            );
            unawaited(live.start());
            ref.onDispose(live.dispose);
            return live;
          }),
        ],
      );
      await c.read(sessionProvider.future);
      await tester.pumpWidget(_app(c, '/chats/9'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Sent'), findsOneWidget);

      String frame(int id, String type, Map<String, dynamic> data) =>
          'id: $id\nevent: $type\ndata: ${jsonEncode({'id': id, 'type': type, 'at': _iso(DateTime.now()), 'data': data})}\n\n';
      await tester.runAsync(() async {
        sse.add(utf8.encode(frame(51, 'read', {'conversationId': 9, 'accountId': _otherId, 'lastReadMessageId': 3})));
        sse.add(
          utf8.encode(
            frame(52, 'message_new', {
              'conversationId': 9,
              'message': _msg(4, text: 'Yes, come at 6'),
              'unread': {'conversation': 1, 'total': 1},
            }),
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();

      expect(find.text('Yes, come at 6'), findsOneWidget);
      expect(find.bySemanticsLabel('Read'), findsOneWidget);
      await tester.runAsync(() async => Future<void>.delayed(const Duration(milliseconds: 50)));
      expect(reads.last, 4);

      await tester.runAsync(() async {
        await c.read(chatLiveProvider)?.stop();
        await sse.close();
      });
    });

    testWidgets('a chat that is not mine shows "not available"', (tester) async {
      final c = await _signedIn({'/v1/me/conversations/9': (_) => apiError(404, 'not_found', 'No such chat.')});
      await tester.pumpWidget(_app(c, '/chats/9'));
      await tester.pumpAndSettle();
      expect(find.text('This chat is not available'), findsOneWidget);
    });
  });

  group('chat_start', () {
    Map<String, dynamic> job() => {
      'id': 7,
      'slug': 'cook-needed-7',
      'title': 'Cook needed for a family',
      'postType': 'hiring',
      'status': 'active',
      'category': {'id': 2, 'slug': 'cook', 'name': 'Cook'},
      'city': {'id': 1, 'slug': 'indore', 'name': 'Indore'},
      'pay': {'min': 15000, 'max': 18000, 'period': 'month', 'currency': 'INR'},
      'posterName': 'Sharma Family',
      'description': 'Two meals a day.',
      'poster': {'id': 3, 'name': 'Sharma Family', 'phoneVerified': true, 'phoneMasked': null, 'activePosts': 2},
      'viewer': {'isOwner': false, 'preview': false},
    };

    testWidgets('opens the chat and reports chat_start only after the API started it', (tester) async {
      final events = <Map<String, dynamic>>[];
      Object? body;
      final c = await _signedIn({
        '/v1/local-jobs/cook-needed-7': (_) => ok(job()),
        '/v1/me/conversations': (req) {
          body = jsonDecode(req.body);
          return _created(_conv());
        },
        '/v1/me/conversations/9': (_) => ok(_conv()),
        '/v1/me/conversations/9/messages': (_) => ok(<Object>[], meta: {'hasMore': false}),
        '/v1/events': (req) {
          events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
          return ok({'accepted': 1, 'rejected': 0});
        },
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Chat with the poster'));
      await tester.pumpAndSettle();
      expect(body, {'subjectType': 'local_job', 'subjectId': 7});
      expect(find.textContaining('Say hi to Asha'), findsOneWidget);

      await c.read(trackerProvider).flush();
      expect(events.map((e) => e['name']), ['local_job_view', 'chat_start']);
      expect(events.last['props'], {'subject': 'local_job', 'id': 7, 'vertical': 'local_jobs', 'category': 'cook', 'city': 'indore'});
    });

    testWidgets('a refused start shows the API message and reports nothing', (tester) async {
      final c = await _signedIn({
        '/v1/local-jobs/cook-needed-7': (_) => ok(job()),
        '/v1/me/conversations': (_) => apiError(429, 'rate_limited', 'You can start 30 new chats a day. Try again tomorrow.'),
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Chat with the poster'));
      await tester.pumpAndSettle();
      expect(find.text('You can start 30 new chats a day. Try again tomorrow.'), findsOneWidget);
      // only the view is queued
      expect(c.read(trackerProvider).pending, 1);
    });

    testWidgets('a guest logs in first and nothing is posted', (tester) async {
      var posted = false;
      final guest = await testContainer(
        fakeApi({
          '/v1/local-jobs/cook-needed-7': (_) => ok(job()),
          '/v1/me/conversations': (_) {
            posted = true;
            return _created(_conv());
          },
        }),
        overrides: [chatLiveProvider.overrideWithValue(null)],
      );
      await tester.pumpWidget(_app(guest, '/local-jobs/post/cook-needed-7'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Chat with the poster'));
      await tester.pumpAndSettle();
      expect(find.text('Login from /local-jobs/post/cook-needed-7'), findsOneWidget);
      expect(posted, isFalse);
    });
  });
}
