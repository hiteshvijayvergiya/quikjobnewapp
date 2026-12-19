import 'dart:typed_data';

import '../../core/json.dart';

/// What a chat is about (ChatSubject in shared/src/schemas/chats.ts).
class ChatSubject {
  const ChatSubject({
    required this.type,
    required this.id,
    required this.title,
    required this.slug,
    required this.status,
    required this.live,
    this.price,
    this.currency,
    this.imageUrl,
  });

  factory ChatSubject.fromJson(Json j) => ChatSubject(
    type: j.str('type'),
    id: j.integer('id'),
    title: j.str('title'),
    slug: j.strOr('slug') ?? '',
    status: j.str('status'),
    live: j.flag('live'),
    price: j.numOr('price'),
    currency: j.strOr('currency'),
    imageUrl: j.strOr('imageUrl'),
  );

  /// ChatSubjectType: listing, local_job, project or job.
  final String type;
  final int id;
  final String title, slug, status;

  /// New chats and offers are possible.
  final bool live;
  final num? price;
  final String? currency, imageUrl;

  /// Where the subject opens in the app; null when it was removed (no slug) or the app has no screen for it.
  String? get path {
    if (slug.isEmpty) return null;
    final s = Uri.encodeComponent(slug);
    return switch (type) {
      'listing' => '/ad/$s',
      'local_job' => '/local-jobs/post/$s',
      'job' => '/jobs/$s',
      _ => null,
    };
  }
}

class ChatPerson {
  const ChatPerson({required this.id, required this.name, this.memberSince, this.phoneVerified = false});

  factory ChatPerson.fromJson(Json j) =>
      ChatPerson(id: j.integer('id'), name: j.str('name'), memberSince: j.time('memberSince'), phoneVerified: j.flag('phoneVerified'));

  final int id;
  final String name;
  final DateTime? memberSince;
  final bool phoneVerified;

  String get firstName => name.split(' ').first;
}

class ChatOffer {
  const ChatOffer({
    required this.id,
    required this.conversationId,
    required this.byId,
    required this.amount,
    required this.currency,
    required this.status,
    required this.expiresAt,
    this.parentId,
  });

  factory ChatOffer.fromJson(Json j) => ChatOffer(
    id: j.integer('id'),
    conversationId: j.integer('conversationId'),
    byId: j.integer('byId'),
    amount: j.numOr('amount') ?? 0,
    currency: j.strOr('currency') ?? '',
    status: j.str('status'),
    expiresAt: j.time('expiresAt'),
    parentId: j.intOr('parentId'),
  );

  final int id, conversationId, byId;
  final num amount;
  final String currency;

  /// ChatOfferStatus.
  final String status;
  final DateTime? expiresAt;

  /// The offer this one countered.
  final int? parentId;

  ChatOffer withStatus(String s) => ChatOffer(
    id: id,
    conversationId: conversationId,
    byId: byId,
    amount: amount,
    currency: currency,
    status: s,
    expiresAt: expiresAt,
    parentId: parentId,
  );
}

class ChatMedia {
  const ChatMedia({
    required this.id,
    required this.fileName,
    required this.mime,
    required this.size,
    this.width,
    this.height,
    required this.downloadPath,
  });

  factory ChatMedia.fromJson(Json j) => ChatMedia(
    id: j.str('id'),
    fileName: j.str('fileName'),
    mime: j.str('mime'),
    size: j.intOr('size') ?? 0,
    width: j.intOr('width'),
    height: j.intOr('height'),
    downloadPath: j.str('downloadPath'),
  );

  final String id, fileName, mime;
  final int size;
  final int? width, height;

  /// /v1/media/:id/download, signed in.
  final String downloadPath;
}

enum Pending { sending, failed }

/// One message (ChatMessage in shared), or one of mine still on its way ([pending], with a negative id).
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.kind,
    required this.createdAt,
    this.senderId,
    this.text,
    this.media,
    this.offer,
    this.systemEvent,
    this.riskFlags = const [],
    this.clientId,
    this.editedAt,
    this.deleted = false,
    this.pending,
    this.localBytes,
  });

  factory ChatMessage.fromJson(Json j) => ChatMessage(
    id: j.integer('id'),
    conversationId: j.integer('conversationId'),
    senderId: j.intOr('senderId'),
    kind: j.str('kind'),
    text: j.strOr('text'),
    media: j.obj('media') == null ? null : ChatMedia.fromJson(j.obj('media')!),
    offer: j.obj('offer') == null ? null : ChatOffer.fromJson(j.obj('offer')!),
    systemEvent: j.strOr('systemEvent'),
    riskFlags: j.strs('riskFlags'),
    clientId: j.strOr('clientId'),
    editedAt: j.time('editedAt'),
    deleted: j.flag('deleted'),
    createdAt: j.time('createdAt') ?? DateTime.now(),
  );

  final int id, conversationId;
  final int? senderId;

  /// ChatMessageKind: text, image, file, offer or system.
  final String kind;
  final String? text, systemEvent, clientId;
  final ChatMedia? media;
  final ChatOffer? offer;
  final List<String> riskFlags;
  final DateTime? editedAt;
  final bool deleted;
  final DateTime createdAt;
  final Pending? pending;

  /// The picked photo, shown while it uploads.
  final Uint8List? localBytes;

  ChatMessage copyWith({ChatOffer? offer, Pending? pending}) => ChatMessage(
    id: id,
    conversationId: conversationId,
    senderId: senderId,
    kind: kind,
    text: text,
    media: media,
    offer: offer ?? this.offer,
    systemEvent: systemEvent,
    riskFlags: riskFlags,
    clientId: clientId,
    editedAt: editedAt,
    deleted: deleted,
    createdAt: createdAt,
    pending: pending,
    localBytes: localBytes,
  );
}

class OfferRules {
  const OfferRules({this.allowed = false, this.min, this.max, this.left = 0, this.canMake = false, this.agreed = false});

  factory OfferRules.fromJson(Json j) => OfferRules(
    allowed: j.flag('allowed'),
    min: j.numOr('min'),
    max: j.numOr('max'),
    left: j.intOr('left') ?? 0,
    canMake: j.flag('canMake'),
    agreed: j.flag('agreed'),
  );

  final bool allowed;
  final num? min, max;

  /// Offers I may still send in this chat.
  final int left;
  final bool canMake, agreed;
}

/// An inbox row (ConversationSummary) or, with the detail fields filled, a whole chat (ConversationDetail).
class Conversation {
  const Conversation({
    required this.id,
    required this.subject,
    required this.role,
    required this.other,
    required this.createdAt,
    this.lastMessage,
    this.lastMessageAt,
    this.unread = 0,
    this.archived = false,
    this.mutedUntil,
    this.blocked = false,
    this.canSend = false,
    this.openOffer,
    this.quickReplies = const [],
    this.otherLastReadMessageId,
    this.myLastReadMessageId,
    this.offerRules = const OfferRules(),
  });

  factory Conversation.fromJson(Json j) => Conversation(
    id: j.integer('id'),
    subject: ChatSubject.fromJson(j.obj('subject')!),
    role: j.str('role'),
    other: ChatPerson.fromJson(j.obj('other')!),
    createdAt: j.time('createdAt') ?? DateTime.now(),
    lastMessage: j.obj('lastMessage') == null ? null : ChatMessage.fromJson(j.obj('lastMessage')!),
    lastMessageAt: j.time('lastMessageAt'),
    unread: j.intOr('unread') ?? 0,
    archived: j.flag('archived'),
    mutedUntil: j.time('mutedUntil'),
    blocked: j.flag('blocked'),
    canSend: j.flag('canSend'),
    openOffer: j.obj('openOffer') == null ? null : ChatOffer.fromJson(j.obj('openOffer')!),
    quickReplies: j.strs('quickReplies'),
    otherLastReadMessageId: j.intOr('otherLastReadMessageId'),
    myLastReadMessageId: j.intOr('myLastReadMessageId'),
    offerRules: j.obj('offerRules') == null ? const OfferRules() : OfferRules.fromJson(j.obj('offerRules')!),
  );

  final int id;
  final ChatSubject subject;

  /// ChatRole: buyer or seller, my side.
  final String role;
  final ChatPerson other;
  final DateTime createdAt;
  final ChatMessage? lastMessage;
  final DateTime? lastMessageAt;
  final int unread;
  final bool archived;
  final DateTime? mutedUntil;

  /// I blocked them.
  final bool blocked;

  /// False when either side blocked, my messaging is paused or their account is not active.
  final bool canSend;
  final ChatOffer? openOffer;
  final List<String> quickReplies;
  final int? otherLastReadMessageId, myLastReadMessageId;
  final OfferRules offerRules;

  Conversation copyWith({bool? archived, DateTime? mutedUntil, bool clearMuted = false, bool? blocked, bool? canSend, int? otherLastReadMessageId}) =>
      Conversation(
        id: id,
        subject: subject,
        role: role,
        other: other,
        createdAt: createdAt,
        lastMessage: lastMessage,
        lastMessageAt: lastMessageAt,
        unread: unread,
        archived: archived ?? this.archived,
        mutedUntil: clearMuted ? null : mutedUntil ?? this.mutedUntil,
        blocked: blocked ?? this.blocked,
        canSend: canSend ?? this.canSend,
        openOffer: openOffer,
        quickReplies: quickReplies,
        otherLastReadMessageId: otherLastReadMessageId ?? this.otherLastReadMessageId,
        myLastReadMessageId: myLastReadMessageId,
        offerRules: offerRules,
      );
}

/// One real-time event (AccountEvent in shared): message_new, message_updated, message_hidden, read or offer.
class AccountEvent {
  const AccountEvent({required this.id, required this.type, required this.data});

  factory AccountEvent.fromJson(Json j) => AccountEvent(id: j.integer('id'), type: j.str('type'), data: j.obj('data') ?? const {});

  final int id;
  final String type;
  final Json data;

  int? get conversationId => data.intOr('conversationId');

  /// All my unread messages, when the event carries it (message_new, and read on my own devices).
  int? get unreadTotal => data.obj('unread')?.intOr('total');
}

/// Adds or replaces messages, oldest first: a message replaces the one with the same id, or my pending copy with
/// the same clientId (the live event can come before the send call returns). Pending ones stay at the end.
/// Mirrors mergeMessages in web/src/lib/chats/format.ts.
List<ChatMessage> mergeMessages(List<ChatMessage> list, List<ChatMessage> incoming) {
  if (incoming.isEmpty) return list;
  final ids = {for (final m in incoming) m.id};
  final clientIds = {for (final m in incoming) ?m.clientId};
  final kept = [
    for (final m in list)
      if (!ids.contains(m.id) && !(m.clientId != null && clientIds.contains(m.clientId))) m,
  ];
  final sent = [...kept.where((m) => m.pending == null), ...incoming.where((m) => m.pending == null)]..sort((a, b) => a.id.compareTo(b.id));
  final waiting = [...kept.where((m) => m.pending != null), ...incoming.where((m) => m.pending != null)]
    ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  return [...sent, ...waiting];
}

/// Every message that shows this offer (the card and the system lines about it) takes its new state.
List<ChatMessage> withOffer(List<ChatMessage> list, ChatOffer offer) => [
  for (final m in list) m.offer?.id == offer.id ? m.copyWith(offer: offer, pending: m.pending) : m,
];
