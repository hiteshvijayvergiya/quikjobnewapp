import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../app/providers.dart';
import '../../core/json.dart';
import '../auth/session.dart';
import 'chat_models.dart';
import 'chats_repository.dart';

/// One Server-Sent Events frame.
class SseFrame {
  const SseFrame({this.id, this.event, required this.data});
  final String? id, event;
  final String data;
}

/// Server-Sent Events from a byte stream (the text/event-stream format): lines may arrive split across chunks,
/// `:` lines are comments (the server's pings), and a blank line ends a frame. Frames without data are skipped.
Stream<SseFrame> parseSse(Stream<List<int>> bytes) {
  // a plain transform, not async*: cancelling an async* stream waits for its next chunk, so a quiet stream would hang
  String? id, event;
  final data = <String>[];
  return bytes.transform(utf8.decoder).transform(const LineSplitter()).expand((line) {
    if (line.isEmpty) {
      final frame = data.isEmpty ? null : SseFrame(id: id, event: event, data: data.join('\n'));
      event = null;
      data.clear();
      return [?frame];
    }
    if (line.startsWith(':')) return const <SseFrame>[];
    final colon = line.indexOf(':');
    final field = colon < 0 ? line : line.substring(0, colon);
    var value = colon < 0 ? '' : line.substring(colon + 1);
    if (value.startsWith(' ')) value = value.substring(1);
    switch (field) {
      case 'data':
        data.add(value);
      case 'event':
        event = value;
      case 'id':
        id = value;
    }
    return const <SseFrame>[];
  });
}

/// Wait before the next stream attempt: 2 s, 4 s, 8 s … up to a minute (nextBackoff on the web).
Duration chatBackoff(int failures) => Duration(milliseconds: (1000 * (1 << failures.clamp(1, 6))).clamp(0, 60000));

/// How the app hears about chat events right now.
enum LiveMode { off, connecting, streaming, polling }

/// The signed-in person's real-time events: GET /v1/me/events/stream (SSE, Bearer token) resuming from the last
/// event id. When the stream fails or the API refuses it (too many open streams, chats.streams_per_account),
/// GET /v1/me/events?since= polls instead while the stream is retried with a growing wait. Mirrors ChatLive on the web.
class ChatLive {
  ChatLive({
    required this._repo,
    required this._client,
    required this._baseUrl,
    required this._readToken,
    required this.pollEvery,
    this.idleTimeout = const Duration(seconds: 150),
    this.backoff = chatBackoff,
  });

  final ChatsRepository _repo;
  final http.Client _client;
  final Uri _baseUrl;
  final Future<String?> Function() _readToken;

  /// How often the fallback polls: the admin setting chats.poll_sec, as on the web.
  final Duration pollEvery;

  /// No bytes for this long (not even a ping, which comes every chats.stream_ping_sec, at most 120 s): the
  /// connection is dead, reconnect.
  final Duration idleTimeout;
  final Duration Function(int failures) backoff;

  final _events = StreamController<AccountEvent>.broadcast();

  /// All my unread chat messages, for the tab badge.
  final unread = ValueNotifier<int>(0);
  final mode = ValueNotifier<LiveMode>(LiveMode.off);

  Stream<AccountEvent> get events => _events.stream;

  int? _lastId;
  var _failures = 0;
  var _running = false;

  // each connect gets a number; work from an older one stops when it sees a newer number
  var _generation = 0;
  StreamSubscription<SseFrame>? _stream;
  Timer? _retry, _poll;

  /// Opens the stream (or polls). Called when signed in and when the app comes back to the screen.
  Future<void> start() async {
    if (_running) return;
    _running = true;
    unawaited(refreshUnread());
    try {
      // start from now, so a stream that fails before its first event still polls from the right place
      _lastId ??= await _repo.eventCursor();
    } on Exception {
      // the stream starts from now; polling fetches the cursor when it runs
    }
    if (_running) unawaited(_connect());
  }

  /// Closes everything: the app went to the background or the person signed out.
  Future<void> stop() async {
    _running = false;
    _generation++;
    _retry?.cancel();
    _stopPolling();
    final s = _stream;
    _stream = null;
    mode.value = LiveMode.off;
    await s?.cancel();
  }

  Future<void> dispose() async {
    await stop();
    await _events.close();
    unread.dispose();
    mode.dispose();
  }

  Future<void> refreshUnread() async {
    try {
      final total = await _repo.unreadTotal();
      if (!_events.isClosed) unread.value = total;
    } on Exception {
      // the badge keeps its number; the next event brings the new one
    }
  }

  /// A screen that learned the number another way (the inbox, a read mark).
  void setUnread(int total) => unread.value = total;

  void _handle(AccountEvent e) {
    if (_events.isClosed) return;
    // the stream and a poll can both bring one event: each counts once
    final last = _lastId;
    if (last != null && e.id <= last) return;
    _lastId = e.id;
    if (e.unreadTotal case final total?) unread.value = total;
    _events.add(e);
  }

  Future<void> _connect() async {
    if (!_running) return;
    final gen = ++_generation;
    _retry?.cancel();
    await _stream?.cancel();
    _stream = null;
    mode.value = _poll == null ? LiveMode.connecting : LiveMode.polling;
    try {
      final req = http.Request('GET', _baseUrl.resolve('/v1/me/events/stream').replace(queryParameters: {if (_lastId != null) 'since': '$_lastId'}))
        ..headers['accept'] = 'text/event-stream';
      final token = await _readToken();
      if (token != null) req.headers['authorization'] = 'Bearer $token';
      final res = await _client.send(req).timeout(idleTimeout);
      if (gen != _generation) {
        await res.stream.listen(null).cancel();
        return;
      }
      if (res.statusCode != 200) {
        // 429 rate_limited: too many open streams for this account; 401: the session ended. Both poll for now.
        await res.stream.drain<void>();
        return _failed(gen);
      }
      _failures = 0;
      _stopPolling();
      mode.value = LiveMode.streaming;
      _stream = parseSse(res.stream.timeout(idleTimeout)).listen(
        (f) => _frame(f),
        onError: (Object _) => _failed(gen),
        // the server ends a stream after chats.stream_max_minutes: reconnect at once
        onDone: () {
          if (gen == _generation && _running) unawaited(_connect());
        },
        cancelOnError: true,
      );
    } on Exception {
      _failed(gen);
    }
  }

  void _frame(SseFrame f) {
    if (f.event == null) return;
    try {
      _handle(AccountEvent.fromJson(jsonDecode(f.data) as Json));
    } on Object {
      // a frame we cannot read: the next poll or reconnect catches up
    }
  }

  void _failed(int gen) {
    if (gen != _generation || !_running) return;
    _failures++;
    _startPolling();
    _retry?.cancel();
    _retry = Timer(backoff(_failures), () => unawaited(_connect()));
  }

  void _startPolling() {
    mode.value = LiveMode.polling;
    if (_poll != null) return;
    unawaited(_pollOnce());
    _poll = Timer.periodic(pollEvery, (_) => unawaited(_pollOnce()));
  }

  void _stopPolling() {
    _poll?.cancel();
    _poll = null;
  }

  Future<void> _pollOnce() async {
    try {
      if (_lastId == null) {
        _lastId = await _repo.eventCursor();
        return;
      }
      var more = true;
      while (more && _poll != null) {
        final (rows, cursor, hasMore) = await _repo.events(_lastId!);
        rows.forEach(_handle);
        if (cursor > (_lastId ?? 0)) _lastId = cursor;
        more = hasMore;
      }
    } on Exception {
      // offline: the next tick tries again
    }
  }
}

/// The live connection while someone is signed in; null for guests. The app starts and stops it with the
/// screen (QuikJobApp), so nothing streams in the background.
final chatLiveProvider = Provider<ChatLive?>((ref) {
  final me = ref.watch(sessionProvider.select((s) => s.value?.id));
  if (me == null) return null;
  final config = ref.watch(configProvider);
  final live = ChatLive(
    repo: ref.watch(chatsRepositoryProvider),
    client: ref.watch(httpClientProvider),
    baseUrl: config.apiBaseUrl,
    readToken: ref.watch(tokenStoreProvider).read,
    pollEvery: Duration(seconds: ref.watch(settingsProvider).chatPollSec),
  );
  unawaited(live.start());
  ref.onDispose(live.dispose);
  return live;
});

/// The unread number on the Chats tab.
final chatUnreadProvider = NotifierProvider<ChatUnread, int>(ChatUnread.new);

class ChatUnread extends Notifier<int> {
  @override
  int build() {
    final live = ref.watch(chatLiveProvider);
    if (live == null) return 0;
    void sync() => state = live.unread.value;
    live.unread.addListener(sync);
    ref.onDispose(() => live.unread.removeListener(sync));
    return live.unread.value;
  }
}
