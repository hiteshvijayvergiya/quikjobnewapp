import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../auth/session.dart';
import '../chats/chat_live.dart';
import '../tools/site_page.dart' show isSafePath;

/// One row of the in-app inbox (Notification in shared/src/schemas/notifications.ts). The API writes the words.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.link,
    this.readAt,
    this.createdAt,
  });

  /// Null when the row has no usable id; the list skips it rather than failing the whole page.
  static AppNotification? tryParse(Object? raw) {
    if (raw is! Json || raw['id'] is! num) return null;
    final link = raw['link'];
    return AppNotification(
      id: raw.integer('id'),
      type: _text(raw['type']),
      title: _text(raw['title']),
      body: _text(raw['body']),
      // the API already drops unsafe links; checked again so a bad row can never open something else
      link: link is String && isSafePath(link) ? link : null,
      readAt: raw['readAt'] is String ? DateTime.tryParse(raw['readAt'] as String) : null,
      createdAt: raw['createdAt'] is String ? DateTime.tryParse(raw['createdAt'] as String) : null,
    );
  }

  static String _text(Object? v) => v is String ? v : '';

  final int id;

  /// NotificationType (ad_approved, chat_offer, …); an unknown one still shows with a plain bell.
  final String type;
  final String title, body;

  /// A page on the site, or null when there is nothing to open.
  final String? link;
  final DateTime? readAt, createdAt;

  bool get isRead => readAt != null;
}

class NotificationsPage {
  const NotificationsPage(this.rows, this.total, this.unreadCount);
  final List<AppNotification> rows;
  final int total;

  /// meta.unreadCount: the badge number.
  final int unreadCount;
}

/// The signed-in person's inbox (api/src/routes/notifications.ts). Every route needs a signed-in account.
class NotificationsRepository {
  NotificationsRepository(this._api);
  final ApiClient _api;

  /// Newest first; unreadOnly asks for unread rows only.
  Future<NotificationsPage> list({required int page, required int size, bool unreadOnly = false}) async {
    final res = await _api.get('/v1/me/notifications', query: {'page': page, 'size': size, if (unreadOnly) 'unread': 'true'});
    final rows = res.data is List ? res.list : const <Object?>[];
    return NotificationsPage([for (final j in rows) ?AppNotification.tryParse(j)], res.total, _count(res.meta?['unreadCount']));
  }

  Future<int> unreadCount() async => _unread(await _api.get('/v1/me/notifications/unread-count'));

  /// Returns the new unread number.
  Future<int> markRead(int id) async => _unread(await _api.post('/v1/me/notifications/$id/read'));

  /// Returns the new unread number (0).
  Future<int> markAllRead() async => _unread(await _api.post('/v1/me/notifications/read-all'));

  int _unread(ApiResult res) => res.data is Json ? _count(res.map['unreadCount']) : 0;

  static int _count(Object? v) => v is num && v > 0 ? v.toInt() : 0;
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>((ref) => NotificationsRepository(ref.watch(apiProvider)));

/// The number on the bell. Loads when someone signs in, follows the live "notification" / "notifications_read"
/// events on the chat connection, and is refreshed when the app comes back (QuikJobApp) and after reading.
final notificationUnreadProvider = NotifierProvider<NotificationUnread, int>(NotificationUnread.new);

class NotificationUnread extends Notifier<int> {
  @override
  int build() {
    final me = ref.watch(sessionProvider.select((s) => s.value?.id));
    if (me == null) return 0;
    final sub = ref.watch(chatLiveProvider)?.events.listen((e) {
      if (e.type != 'notification' && e.type != 'notifications_read') return;
      if (e.data['unreadCount'] case final num n) state = n.toInt();
    });
    ref.onDispose(() => sub?.cancel());
    unawaited(refresh());
    return 0;
  }

  Future<void> refresh() => _update(() => ref.read(notificationsRepositoryProvider).unreadCount());

  /// Marks one read and takes the new number from the answer.
  Future<void> markRead(int id) => _update(() => ref.read(notificationsRepositoryProvider).markRead(id));

  /// A screen that learned the number another way (a list page's meta).
  void set(int count) => state = count;

  Future<void> _update(Future<int> Function() load) async {
    if (ref.read(sessionProvider).value == null) return;
    try {
      final n = await load();
      if (ref.mounted) state = n;
    } on Exception {
      // the badge keeps its number; the next event or resume brings the new one
    }
  }
}
