import '../../core/config/enums.dart';
import '../../core/format.dart';
import 'chat_models.dart';

/// Time labels and one-line texts for the chat screens (web/src/lib/chats/format.ts), in the device's local time.
abstract final class ChatFmt {
  static bool sameDay(DateTime a, DateTime b) {
    final x = a.toLocal(), y = b.toLocal();
    return x.year == y.year && x.month == y.month && x.day == y.day;
  }

  /// 9:05 PM.
  static String time(DateTime t) {
    final l = t.toLocal();
    final h = l.hour % 12 == 0 ? 12 : l.hour % 12;
    return '$h:${l.minute.toString().padLeft(2, '0')} ${l.hour < 12 ? 'AM' : 'PM'}';
  }

  /// "Today", "Yesterday" or "12 Dec" (with the year when it is not this year): the separator between days.
  static String day(DateTime t, {DateTime? now}) {
    final n = now ?? DateTime.now();
    if (sameDay(t, n)) return 'Today';
    if (sameDay(t, n.subtract(const Duration(days: 1)))) return 'Yesterday';
    final d = Fmt.date(t);
    return t.toLocal().year == n.toLocal().year ? d.substring(0, d.lastIndexOf(' ')) : d;
  }

  /// Inbox time: the time today, else the day.
  static String listTime(DateTime t, {DateTime? now}) => sameDay(t, now ?? DateTime.now()) ? time(t) : day(t, now: now);

  static String offerAmount(ChatOffer o) => Fmt.money(o.amount, o.currency.isEmpty ? 'INR' : o.currency);

  /// "Offer accepted · ₹45,000".
  static String system(ChatMessage m, EnumRegistry enums) {
    final what = m.systemEvent == null ? 'Update' : enums.label(Enums.chatSystemEvent, m.systemEvent);
    return m.offer == null ? what : '$what · ${offerAmount(m.offer!)}';
  }

  /// The inbox's one-line preview of the last message.
  static String preview(ChatMessage? m, {required bool mine, required EnumRegistry enums}) {
    if (m == null) return 'No messages yet';
    if (m.deleted) return 'This message was deleted';
    final you = mine ? 'You: ' : '';
    return switch (m.kind) {
      'system' => system(m, enums),
      'offer' => '${you}Offer ${m.offer == null ? '' : offerAmount(m.offer!)}'.trim(),
      'image' => '$you${m.text ?? 'Photo'}',
      'file' => '$you${m.text ?? m.media?.fileName ?? 'File'}',
      _ => '$you${m.text ?? ''}',
    };
  }

  /// 240 KB, 1.4 MB.
  static String size(int bytes) =>
      bytes >= 1024 * 1024 ? '${(bytes / 1024 / 1024).toStringAsFixed(1)} MB' : '${(bytes / 1024).round().clamp(1, 1024)} KB';
}
