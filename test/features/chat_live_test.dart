import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quikjob/core/api/api_client.dart';
import 'package:quikjob/core/api/token_store.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/chats/chat_models.dart';
import 'package:quikjob/features/chats/chats_repository.dart';

import '../helpers.dart';

Map<String, dynamic> _event(int id, {int total = 1}) => {
  'id': id,
  'type': 'message_new',
  'at': '2026-12-19T10:00:00Z',
  'data': {
    'conversationId': 9,
    'message': {
      'id': 100 + id,
      'conversationId': 9,
      'senderId': 2,
      'kind': 'text',
      'text': 'hi $id',
      'riskFlags': <String>[],
      'createdAt': '2026-12-19T10:00:00Z',
    },
    'unread': {'conversation': 1, 'total': total},
  },
};

String _frame(Map<String, dynamic> e) => 'id: ${e['id']}\nevent: ${e['type']}\ndata: ${jsonEncode(e)}\n\n';

Stream<List<int>> _chunks(List<String> parts) => Stream.fromIterable([for (final p in parts) utf8.encode(p)]);

/// A fake API whose stream route is answered by [stream]; everything else by [json].
({ChatLive live, List<http.BaseRequest> seen}) _live({
  required Future<http.StreamedResponse> Function(http.BaseRequest req) stream,
  required http.Response Function(http.Request req) json,
}) {
  final seen = <http.BaseRequest>[];
  final client = MockClient.streaming((req, body) async {
    seen.add(req);
    if (req.url.path == '/v1/me/events/stream') return stream(req);
    final res = json(req as http.Request);
    return http.StreamedResponse(Stream.value(res.bodyBytes), res.statusCode, headers: res.headers);
  });
  final base = Uri.parse('http://api.test');
  final api = ApiClient(baseUrl: base, readToken: MemoryTokenStore('t1').read, httpClient: client, retries: 0);
  final live = ChatLive(
    repo: ChatsRepository(api),
    client: client,
    baseUrl: base,
    readToken: MemoryTokenStore('t1').read,
    pollEvery: const Duration(milliseconds: 20),
    backoff: (_) => const Duration(milliseconds: 60),
  );
  return (live: live, seen: seen);
}

http.Response _events(http.Request req, List<Map<String, dynamic>> later) {
  if (req.url.path == '/v1/me/chat-unread') return ok({'total': 4});
  final since = int.tryParse(req.url.queryParameters['since'] ?? '');
  if (since == null) return ok(<Object>[], meta: {'cursor': 10});
  final rows = later.where((e) => (e['id'] as int) > since).toList();
  return ok(rows, meta: {'cursor': rows.isEmpty ? since : rows.last['id'], 'hasMore': false});
}

Future<void> _until(bool Function() done) async {
  for (var i = 0; i < 200 && !done(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  expect(done(), isTrue);
}

void main() {
  group('parseSse', () {
    test('joins lines split across chunks, skips comments and frames without data', () async {
      final e = _event(11);
      final text = ': connected\n\nretry: 3000\n${_frame(e)}: ping\n\nevent: offer\ndata: {"a":\ndata: 1}\n\n';
      // cut into 7-byte pieces, so field names, values and the blank line all fall across chunks
      final bytes = utf8.encode(text);
      final parts = [for (var i = 0; i < bytes.length; i += 7) bytes.sublist(i, i + 7 > bytes.length ? bytes.length : i + 7)];
      final frames = await parseSse(Stream.fromIterable(parts)).toList();
      expect(frames, hasLength(2));
      expect(frames[0].id, '11');
      expect(frames[0].event, 'message_new');
      expect(jsonDecode(frames[0].data), e);
      // several data lines make one value, joined by newlines
      expect(frames[1].event, 'offer');
      expect(frames[1].data, '{"a":\n1}');
    });

    test('keeps a multi-byte character split between chunks and reads CRLF line ends', () async {
      final bytes = utf8.encode('event: message_new\r\ndata: ₹45,000\r\n\r\n');
      final cut = bytes.indexOf(0xE2) + 1; // inside the rupee sign
      final frames = await parseSse(Stream.fromIterable([bytes.sublist(0, cut), bytes.sublist(cut)])).toList();
      expect(frames.single.data, '₹45,000');
    });
  });

  test('backoff grows to a minute', () {
    expect([1, 2, 3, 10].map((f) => chatBackoff(f).inSeconds), [2, 4, 8, 60]);
  });

  group('ChatLive', () {
    test('streams with the Bearer token from the cursor, counts each event once and keeps the badge', () async {
      final body = StreamController<List<int>>();
      final r = _live(
        stream: (req) async => http.StreamedResponse(body.stream, 200, headers: {'content-type': 'text/event-stream'}),
        json: (req) => _events(req, const []),
      );
      final got = <AccountEvent>[];
      final sub = r.live.events.listen(got.add);
      await r.live.start();
      await _until(() => r.live.mode.value == LiveMode.streaming);

      final stream = r.seen.firstWhere((q) => q.url.path == '/v1/me/events/stream');
      expect(stream.headers['authorization'], 'Bearer t1');
      expect(stream.url.queryParameters['since'], '10');
      expect(r.live.unread.value, 4);

      final f = _frame(_event(11, total: 5));
      body
        ..add(utf8.encode(f.substring(0, 20)))
        ..add(utf8.encode(f.substring(20)))
        // the same event again (a poll and the stream overlapping) and an old one are dropped
        ..add(utf8.encode(f + _frame(_event(9))));
      await _until(() => got.isNotEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(got.map((e) => e.id), [11]);
      expect(r.live.unread.value, 5);

      await sub.cancel();
      await r.live.dispose();
      await body.close();
    });

    test('too many streams (429): polls with since=, then reconnects and stops polling', () async {
      var attempts = 0;
      final body = StreamController<List<int>>();
      final r = _live(
        stream: (req) async {
          if (++attempts == 1) {
            final err = apiError(429, 'rate_limited', 'Too many open live connections.');
            return http.StreamedResponse(Stream.value(err.bodyBytes), 429);
          }
          return http.StreamedResponse(body.stream, 200);
        },
        json: (req) => _events(req, [_event(11), _event(12)]),
      );
      final got = <int>[];
      final sub = r.live.events.listen((e) => got.add(e.id));
      await r.live.start();

      await _until(() => got.length == 2);
      expect(got, [11, 12]);
      expect(r.seen.any((q) => q.url.path == '/v1/me/events' && q.url.queryParameters['since'] == '10'), isTrue);

      // after the backoff the stream opens again, from the last event seen, and polling ends
      await _until(() => r.live.mode.value == LiveMode.streaming);
      expect(r.seen.where((q) => q.url.path == '/v1/me/events/stream').last.url.queryParameters['since'], '12');
      final polls = r.seen.where((q) => q.url.path == '/v1/me/events').length;
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(r.seen.where((q) => q.url.path == '/v1/me/events').length, polls);

      await sub.cancel();
      await r.live.dispose();
      await body.close();
    });

    test('a stream the server ends reconnects at once from the last event; stop closes it', () async {
      final bodies = <StreamController<List<int>>>[];
      final r = _live(
        stream: (req) async {
          final c = StreamController<List<int>>();
          bodies.add(c);
          return http.StreamedResponse(c.stream, 200);
        },
        json: (req) => _events(req, const []),
      );
      await r.live.start();
      await _until(() => bodies.length == 1 && r.live.mode.value == LiveMode.streaming);
      bodies[0].add(utf8.encode(_frame(_event(15))));
      await bodies[0].close();

      await _until(() => bodies.length == 2);
      expect(r.seen.where((q) => q.url.path == '/v1/me/events/stream').last.url.queryParameters['since'], '15');

      await r.live.stop();
      expect(r.live.mode.value, LiveMode.off);
      expect(bodies[1].hasListener, isFalse);
      await r.live.dispose();
    });

    test('a broken stream polls while it waits to retry', () async {
      final r = _live(
        stream: (req) async => http.StreamedResponse(_chunks([': connected\n\n']).asyncMap((b) => throw const FormatException('cut')), 200),
        json: (req) => _events(req, [_event(11)]),
      );
      final got = <int>[];
      final sub = r.live.events.listen((e) => got.add(e.id));
      await r.live.start();
      await _until(() => got.contains(11));
      await sub.cancel();
      await r.live.dispose();
    });
  });
}
