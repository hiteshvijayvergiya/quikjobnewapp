import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import 'chat_models.dart';

class InboxPage {
  const InboxPage(this.rows, this.total, this.unreadTotal);
  final List<Conversation> rows;
  final int total;

  /// All my unread messages (meta.unreadTotal), for the tab badge.
  final int unreadTotal;
}

/// Chats, offers and real-time catch-up (api/src/routes/chats.ts). Every route needs a signed-in account.
class ChatsRepository {
  ChatsRepository(this._api);
  final ApiClient _api;

  /// filter: ChatInboxFilter; subjectType: ChatSubjectType; q searches the other person's name and the subject title.
  Future<InboxPage> inbox({required String filter, String? subjectType, String? q, required int page, required int size}) async {
    final res = await _api.get(
      '/v1/me/conversations',
      query: {'filter': filter, 'subjectType': subjectType, 'q': (q?.trim().isEmpty ?? true) ? null : q!.trim(), 'page': page, 'size': size},
    );
    return InboxPage([for (final j in res.list) Conversation.fromJson(j as Json)], res.total, (res.meta?['unreadTotal'] as num?)?.toInt() ?? 0);
  }

  /// Opens the chat about a subject, or returns the one there is.
  Future<Conversation> start({required String subjectType, required int subjectId}) async =>
      Conversation.fromJson((await _api.post('/v1/me/conversations', {'subjectType': subjectType, 'subjectId': subjectId})).map);

  Future<Conversation> detail(int id) async => Conversation.fromJson((await _api.get('/v1/me/conversations/$id')).map);

  /// Newest first. before: older than this id (scrolling up); after: newer (catching up).
  Future<(List<ChatMessage>, bool hasMore)> messages(int id, {int? before, int? after, required int size}) async {
    final res = await _api.get('/v1/me/conversations/$id/messages', query: {'before': before, 'after': after, 'size': size});
    return ([for (final j in res.list) ChatMessage.fromJson(j as Json)], res.meta?['hasMore'] == true);
  }

  /// kind: text, image or file. A retry with the same clientId returns the first message, so nothing posts twice.
  /// notice: what a safety rule tells the sender (a warning, or that the message waits for a check).
  Future<({ChatMessage message, String? notice})> send(
    int id, {
    required String kind,
    String? text,
    String? mediaId,
    required String clientId,
  }) async {
    final res = await _api.post('/v1/me/conversations/$id/messages', {
      'kind': kind,
      if (text != null && text.isNotEmpty) 'text': text,
      'mediaId': ?mediaId,
      'clientId': clientId,
    });
    return (message: ChatMessage.fromJson(res.map), notice: res.meta?['notice'] as String?);
  }

  /// Everything up to [messageId] is read. Returns all my unread messages left.
  Future<int> markRead(int id, int messageId) async {
    final res = (await _api.post('/v1/me/conversations/$id/read', {'messageId': messageId})).map;
    return res.obj('unread')?.intOr('total') ?? 0;
  }

  Future<void> setArchived(int id, bool archived) =>
      archived ? _api.put('/v1/me/conversations/$id/archive') : _api.delete('/v1/me/conversations/$id/archive');

  /// hours null: muted until unmuted. Returns the time it ends.
  Future<DateTime?> mute(int id, int? hours) async => (await _api.put('/v1/me/conversations/$id/mute', {'hours': hours})).map.time('mutedUntil');

  Future<void> unmute(int id) => _api.delete('/v1/me/conversations/$id/mute');

  /// reason: ChatReportReason; "other" needs a note.
  Future<void> report(int id, {required String reason, String? note}) =>
      _api.post('/v1/me/conversations/$id/report', {'reason': reason, if (note != null && note.trim().isNotEmpty) 'note': note.trim()});

  Future<void> block(int accountId) => _api.put('/v1/me/chat-blocks/$accountId');
  Future<void> unblock(int accountId) => _api.delete('/v1/me/chat-blocks/$accountId');

  /// The buyer's offer; answers with the offer message.
  Future<ChatMessage> makeOffer(int conversationId, int amount) async =>
      ChatMessage.fromJson((await _api.post('/v1/me/conversations/$conversationId/offers', {'amount': amount})).map);

  /// A new amount answering the open offer; answers with the new offer message.
  Future<ChatMessage> counter(int offerId, int amount) async =>
      ChatMessage.fromJson((await _api.post('/v1/me/offers/$offerId/counter', {'amount': amount})).map);

  /// step: accept, decline or withdraw.
  Future<ChatOffer> decide(int offerId, String step) async => ChatOffer.fromJson((await _api.post('/v1/me/offers/$offerId/$step')).map);

  Future<int> unreadTotal() async => (await _api.get('/v1/me/chat-unread')).map.intOr('total') ?? 0;

  /// The newest event id, to start polling or streaming from.
  Future<int> eventCursor() async => ((await _api.get('/v1/me/events')).meta?['cursor'] as num?)?.toInt() ?? 0;

  /// Events after [since], oldest first, with the next cursor.
  Future<(List<AccountEvent>, int cursor, bool hasMore)> events(int since) async {
    final res = await _api.get('/v1/me/events', query: {'since': since});
    final cursor = (res.meta?['cursor'] as num?)?.toInt() ?? since;
    return ([for (final j in res.list) AccountEvent.fromJson(j as Json)], cursor, res.meta?['hasMore'] == true);
  }

  /// A chat photo or file, through the API's private download path.
  Future<Uint8List> download(String downloadPath) => _api.getBytes(downloadPath);
}

final chatsRepositoryProvider = Provider<ChatsRepository>((ref) => ChatsRepository(ref.watch(apiProvider)));

/// A chat photo's bytes, by its download path. shortcut: kept for the app session (no size cap); add an LRU if chats get photo-heavy.
final chatFileProvider = FutureProvider.family<Uint8List, String>((ref, path) => ref.watch(chatsRepositoryProvider).download(path));
