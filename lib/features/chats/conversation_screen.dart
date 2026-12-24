import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import '../limits/limits_screen.dart' show limitsPath;
import '../media/media_repository.dart';
import 'chat_format.dart';
import 'chat_live.dart';
import 'chat_models.dart';
import 'chats_repository.dart';
import 'inbox_screen.dart' show Avatar, SubjectThumb;
import 'message_parts.dart';

/// A picked attachment waiting for the send tap.
class _Draft {
  const _Draft(this.name, this.bytes, this.mime);
  final String name, mime;
  final Uint8List bytes;
  bool get image => previewImageMimes.contains(mime);
}

/// The status enum for each subject type, for the pinned card.
const _statusEnum = {'listing': Enums.listingStatus, 'local_job': Enums.localJobStatus, 'job': Enums.jobStatus, 'project': Enums.projectStatus};

/// Mute choices in hours (MUTE_FOR on the web); the API takes 1 hour to a year, or null for "until I unmute".
const _muteFor = <int?>[8, 24 * 7, null];

String _muteLabel(AppLocalizations l, int? hours) => switch (hours) {
  8 => l.chatMute8h,
  null => l.chatMuteForever,
  _ => l.chatMuteWeek,
};

/// One chat (prototype #/chat/:id, web `/chats/<id>`): the person, what it is about, messages (older ones load when
/// scrolling up, with day separators), offers, read ticks and the composer. Sends show at once and are confirmed
/// by the API; a retry reuses the clientId, so nothing posts twice. Live events add, change and mark messages read.
class ConversationScreen extends ConsumerStatefulWidget {
  const ConversationScreen({super.key, required this.id});
  final int id;

  @override
  ConsumerState<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends ConsumerState<ConversationScreen> {
  final _text = TextEditingController();
  final _random = Random.secure();
  Conversation? _c;
  var _items = <ChatMessage>[];
  var _hasMore = false;
  var _olderBusy = false;
  Object? _loadError;
  String? _error;

  /// Why sending is off, in the API's words (a paused account, a block), once a send was refused.
  String? _locked;

  /// What a safety rule told the sender about the last message.
  String? _notice;
  _Draft? _draft;
  var _marked = 0;
  final _files = <String, _Draft>{};
  final _uploaded = <String, String>{};
  StreamSubscription<AccountEvent>? _live;
  late final AppLifecycleListener _lifecycle;

  int get _id => widget.id;
  int get _me => ref.read(sessionProvider).value?.id ?? 0;
  ChatsRepository get _repo => ref.read(chatsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _text.addListener(() => setState(() {}));
    // read marks only while the chat is on screen
    _lifecycle = AppLifecycleListener(onResume: _markRead);
    unawaited(_load());
    ref.listenManual(chatLiveProvider, (_, live) {
      unawaited(_live?.cancel());
      _live = live?.events.listen(_onEvent);
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    unawaited(_live?.cancel());
    _text.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (_id <= 0) return setState(() => _loadError = const ApiException(ApiErrorCode.notFound, 'No such chat.', status: 404));
    setState(() => _loadError = null);
    try {
      final size = ref.read(settingsProvider).chatPageSize;
      final r = await Future.wait<Object>([_repo.detail(_id), _repo.messages(_id, size: size)]);
      final (rows, more) = r[1] as (List<ChatMessage>, bool);
      if (!mounted) return;
      final c = r[0] as Conversation;
      setState(() {
        _c = c;
        _items = mergeMessages(_items.where((m) => m.pending != null).toList(), rows);
        _hasMore = more;
        _marked = c.myLastReadMessageId ?? 0;
      });
      _markRead();
    } on Object catch (e) {
      if (mounted) setState(() => _loadError = e);
    }
  }

  Future<void> _reloadDetail() async {
    try {
      final c = await _repo.detail(_id);
      if (mounted) setState(() => _c = c);
    } on ApiException {
      // the chat still works with what is shown; the next action reports any real problem
    }
  }

  /// Messages newer than the last one shown, for when an event may have been missed (after offer steps).
  Future<void> _catchUp() async {
    final after = _items.lastWhere((m) => m.pending == null, orElse: () => _none).id;
    if (after <= 0) return;
    try {
      final (rows, _) = await _repo.messages(_id, after: after, size: ref.read(settingsProvider).chatPageSize);
      if (mounted) setState(() => _items = mergeMessages(_items, rows));
    } on ApiException {
      // live events bring them anyway
    }
  }

  static final _none = ChatMessage(id: 0, conversationId: 0, kind: 'text', createdAt: DateTime(2000));

  Future<void> _loadOlder() async {
    final oldest = _items.where((m) => m.pending == null).firstOrNull;
    if (oldest == null || _olderBusy || !_hasMore) return;
    setState(() => _olderBusy = true);
    try {
      final (rows, more) = await _repo.messages(_id, before: oldest.id, size: ref.read(settingsProvider).chatPageSize);
      if (!mounted) return;
      setState(() {
        _items = mergeMessages(_items, rows);
        _hasMore = more;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = chatError(e));
    } finally {
      if (mounted) setState(() => _olderBusy = false);
    }
  }

  void _markRead() {
    final last = _items.lastWhere((m) => m.pending == null, orElse: () => _none);
    final state = WidgetsBinding.instance.lifecycleState;
    if (last.id <= _marked || (state != null && state != AppLifecycleState.resumed)) return;
    _marked = last.id;
    unawaited(
      _repo
          .markRead(_id, last.id)
          .then((total) => ref.read(chatLiveProvider)?.setUnread(total))
          .catchError((Object _) => _marked = 0, test: (e) => e is ApiException),
    );
  }

  void _onEvent(AccountEvent e) {
    if (e.conversationId != _id || !mounted) return;
    final c = _c;
    switch (e.type) {
      case 'message_new' || 'message_updated':
        final m = ChatMessage.fromJson(e.data.obj('message')!);
        setState(() => _items = mergeMessages(_items, [m]));
        if (e.type == 'message_new') {
          if (m.senderId != _me) _markRead();
          if (m.kind == 'system' || m.kind == 'offer') unawaited(_reloadDetail());
        }
      case 'message_hidden':
        final gone = e.data.intOr('messageId');
        setState(() => _items = _items.where((m) => m.id != gone).toList());
      case 'read':
        final upTo = e.data.intOr('lastReadMessageId') ?? 0;
        if (c != null && e.data.intOr('accountId') == c.other.id) {
          setState(() => _c = c.copyWith(otherLastReadMessageId: max(c.otherLastReadMessageId ?? 0, upTo)));
        } else {
          _marked = max(_marked, upTo);
        }
      case 'offer':
        final o = ChatOffer.fromJson(e.data.obj('offer')!);
        setState(() => _items = withOffer(_items, o));
        unawaited(_reloadDetail());
    }
  }

  /* ---------- sending ---------- */

  /// A unique id for the send (clientId: letters, digits, _ and -), so a retry cannot post twice.
  String _clientId() => base64Url.encode([for (var i = 0; i < 16; i++) _random.nextInt(256)]).replaceAll('=', '');

  void _send(String body, [_Draft? draft]) {
    final clientId = _clientId();
    if (draft != null) _files[clientId] = draft;
    final item = ChatMessage(
      // shown until the API answers; the clientId ties it to the real message
      id: -DateTime.now().microsecondsSinceEpoch,
      conversationId: _id,
      senderId: _me,
      kind: draft == null ? 'text' : (draft.image ? 'image' : 'file'),
      text: body.isEmpty ? null : body,
      media: draft == null ? null : ChatMedia(id: clientId, fileName: draft.name, mime: draft.mime, size: draft.bytes.length, downloadPath: ''),
      clientId: clientId,
      createdAt: DateTime.now(),
      pending: Pending.sending,
      localBytes: draft != null && draft.image ? draft.bytes : null,
    );
    setState(() => _error = _notice = null);
    unawaited(_deliver(item));
  }

  Future<void> _deliver(ChatMessage item) async {
    final cid = item.clientId!;
    setState(() => _items = mergeMessages(_items, [item.copyWith(pending: Pending.sending)]));
    try {
      String? mediaId;
      if (_files[cid] case final f?) {
        mediaId = _uploaded[cid] ??= await ref
            .read(mediaRepositoryProvider)
            .upload(purpose: 'chat_attachment', fileName: f.name, bytes: f.bytes, mime: f.mime);
      }
      final sent = await _repo.send(_id, kind: item.kind, text: item.text, mediaId: mediaId, clientId: cid);
      _files.remove(cid);
      _uploaded.remove(cid);
      if (mounted) {
        setState(() {
          _items = mergeMessages(_items, [sent.message]);
          _notice = sent.notice;
        });
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _items = [for (final m in _items) m.clientId == cid && m.pending != null ? m.copyWith(pending: Pending.failed) : m];
        _error = chatError(e);
      });
      // blocked, paused by staff or their account closed since the chat opened: lock the composer and say why
      if (e.code == ApiErrorCode.forbidden || e.code == ApiErrorCode.badState) {
        setState(() => _locked = e.message);
        // paused by our team: the message box then says so in the person's language
        if (e.code == ApiErrorCode.forbidden) ref.read(sessionProvider.notifier).reload().ignore();
        await _reloadDetail();
      }
    }
  }

  void _submit() {
    final body = _text.text.trim();
    if (body.isEmpty && _draft == null) return;
    _send(body, _draft);
    _text.clear();
    setState(() => _draft = null);
  }

  Future<void> _pick() async {
    final l = context.l10n;
    final s = ref.read(settingsProvider);
    final exts = extensionsFor(s.chatTypes);
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: exts);
    } on Exception {
      return setState(() => _error = l.chatFilesOpenFailed);
    }
    if (file == null) return;
    final ext = (file.extension ?? '').toLowerCase();
    final mime = mimeFor(file.name);
    final size = await file.length() ?? 0;
    // checked here first: the API refuses these anyway, after the upload
    String? problem;
    if (!exts.contains(ext) || mime == null) {
      problem = l.chatFileTypes(s.chatTypes.join(', '));
    } else if (size > s.chatMaxMb * 1024 * 1024) {
      problem = l.chatFileTooBig(s.chatMaxMb);
    } else if (size == 0) {
      problem = l.chatFileEmpty;
    }
    if (problem != null) return setState(() => _error = problem);
    final bytes = await file.readAsBytes();
    if (mounted) setState(() => (_draft = _Draft(file!.name, bytes, mime!), _error = null));
  }

  /* ---------- offers ---------- */

  List<String> _offerSteps(ChatMessage m, Conversation c) {
    final o = m.offer;
    if (m.kind != 'offer' || o == null || o.status != 'open' || !c.canSend) return const [];
    if (o.byId == _me) return const ['withdraw'];
    return c.offerRules.left > 0 ? const ['accept', 'counter', 'decline'] : const ['accept', 'decline'];
  }

  Future<void> _offerSheet(Conversation c, {ChatOffer? counterTo}) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => OfferSheet(
      rules: c.offerRules,
      currency: c.subject.currency ?? counterTo?.currency ?? 'INR',
      counterTo: counterTo,
      onSend: (amount) async {
        final m = counterTo != null ? await _repo.counter(counterTo.id, amount) : await _repo.makeOffer(_id, amount);
        if (!mounted) return;
        setState(() => _items = mergeMessages(counterTo != null ? withOffer(_items, counterTo.withStatus('countered')) : _items, [m]));
        await _reloadDetail();
      },
    ),
  );

  Future<void> _offerStep(String step, ChatOffer o) async {
    final c = _c!;
    if (step == 'counter') return _offerSheet(c, counterTo: o);
    final who = c.other.firstName;
    final l = context.l10n;
    final (title, text, ok) = switch (step) {
      'accept' => (l.chatAcceptQ(ChatFmt.offerAmount(o)), l.chatAcceptBody(who), l.chatAcceptOffer),
      'decline' => (l.chatDeclineQ, l.chatDeclineBody(who), l.chatDecline),
      _ => (l.chatWithdrawQ, l.chatWithdrawBody, l.chatWithdraw),
    };
    if (!await _confirm(title, text, ok)) return;
    try {
      final done = await _repo.decide(o.id, step);
      if (!mounted) return;
      setState(() => _items = withOffer(_items, done));
      await Future.wait([_reloadDetail(), _catchUp()]);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = chatError(e));
    }
  }

  Future<bool> _confirm(String title, String text, String ok) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: Text(text),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(context.l10n.commonCancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(ok)),
          ],
        ),
      ) ??
      false;

  /* ---------- chat options ---------- */

  Future<void> _act(Future<void> Function() run) async {
    setState(() => _error = null);
    try {
      await run();
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = chatError(e));
    }
  }

  Future<void> _options(Conversation c) async {
    final who = c.other.firstName;
    final l = context.l10n;
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (c.mutedUntil != null)
              ListTile(leading: const QjIcon(QjIcons.bell), title: Text(l.chatUnmute), onTap: () => Navigator.pop(ctx, 'unmute'))
            else
              for (final (i, hours) in _muteFor.indexed)
                ListTile(leading: const QjIcon(QjIcons.bellOff), title: Text(_muteLabel(l, hours)), onTap: () => Navigator.pop(ctx, 'mute$i')),
            ListTile(
              leading: const QjIcon(QjIcons.inbox),
              title: Text(c.archived ? l.chatUnarchive : l.chatArchive),
              onTap: () => Navigator.pop(ctx, 'archive'),
            ),
            ListTile(leading: const QjIcon(QjIcons.flag), title: Text(l.chatReportWho(who)), onTap: () => Navigator.pop(ctx, 'report')),
            if (c.blocked)
              ListTile(leading: const QjIcon(QjIcons.unlock), title: Text(l.chatUnblockWho(who)), onTap: () => Navigator.pop(ctx, 'unblock'))
            else
              ListTile(
                leading: QjIcon(QjIcons.ban, color: context.qj.rose),
                title: Text(l.chatBlockWho(who), style: TextStyle(color: context.qj.roseInk)),
                onTap: () => Navigator.pop(ctx, 'block'),
              ),
          ],
        ),
      ),
    );
    if (choice == null || !mounted) return;
    switch (choice) {
      case 'unmute':
        await _act(() async {
          await _repo.unmute(_id);
          if (mounted) setState(() => _c = _c!.copyWith(clearMuted: true));
        });
      case final m when m.startsWith('mute'):
        final hours = _muteFor[int.parse(m.substring(4))];
        await _act(() async {
          final until = await _repo.mute(_id, hours);
          if (mounted) setState(() => _c = _c!.copyWith(mutedUntil: until ?? DateTime.now()));
        });
      case 'archive':
        await _act(() async {
          await _repo.setArchived(_id, !c.archived);
          if (mounted) setState(() => _c = _c!.copyWith(archived: !c.archived));
        });
      case 'report':
        final sent = await showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) => ReportChatSheet(conversationId: _id, otherFirst: who),
        );
        if (sent == true && mounted) showMessage(context, l.chatReportThanks);
      case 'block':
        final ok = await _confirm(l.chatBlockQ(who), l.chatBlockBody(who), l.chatBlock);
        if (ok) {
          await _act(() async {
            await _repo.block(c.other.id);
            if (mounted) setState(() => _c = _c!.copyWith(blocked: true, canSend: false));
          });
        }
      case 'unblock':
        await _unblock(c);
    }
  }

  Future<void> _unblock(Conversation c) => _act(() async {
    await _repo.unblock(c.other.id);
    _locked = null;
    await _reloadDetail();
  });

  /* ---------- render ---------- */

  @override
  Widget build(BuildContext context) {
    final c = _c;
    if (c == null) {
      final notFound = _loadError is ApiException && (_loadError as ApiException).code == ApiErrorCode.notFound;
      return Scaffold(
        appBar: AppBar(leading: _back(context)),
        body: _loadError == null
            ? LoadingState(label: context.l10n.chatLoadingChat)
            : notFound
            ? EmptyState(icon: QjIcons.chat, title: context.l10n.chatUnavailable, message: context.l10n.chatUnavailableBody)
            : ErrorState(error: _loadError!, onRetry: _load),
      );
    }
    final q = context.qj;
    final settings = ref.watch(settingsProvider);
    final muted = c.mutedUntil != null;
    return Scaffold(
      appBar: AppBar(
        leading: _back(context),
        titleSpacing: 0,
        title: Row(
          children: [
            Avatar(c.other.name, radius: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(c.other.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.text.titleMedium),
                      ),
                      if (c.other.phoneVerified) ...[
                        const SizedBox(width: 4),
                        QjIcon(QjIcons.checkCircle, size: 16, color: q.mint, semanticLabel: context.l10n.chatPhoneVerified),
                      ],
                    ],
                  ),
                  Text(
                    [
                      if (c.other.memberSince != null) context.l10n.chatMemberSince(c.other.memberSince!.year),
                      if (muted) context.l10n.chatMuted,
                      if (c.archived) context.l10n.chatArchived,
                    ].join(' · '),
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [IconButton(tooltip: context.l10n.chatOptions, onPressed: () => _options(c), icon: const QjIcon(QjIcons.more, size: 22))],
      ),
      body: Column(
        children: [
          _Pinned(c: c, onOffer: c.offerRules.canMake && c.canSend ? () => _offerSheet(c) : null),
          Expanded(
            child: RefreshIndicator(onRefresh: _load, child: _messages(c)),
          ),
          if (_notice != null) _alert(_notice!, bg: q.marigold50, fg: q.ink, onClose: () => setState(() => _notice = null)),
          if (_error != null) _alert(_error!, bg: q.rose50, fg: q.rose, onClose: () => setState(() => _error = null)),
          if (c.canSend) _composer(c, settings.chatMessageMax) else _lockedBar(c),
        ],
      ),
    );
  }

  Widget _back(BuildContext context) => IconButton(
    tooltip: context.l10n.chatBackToChats,
    onPressed: () => context.canPop() ? context.pop() : context.go('/chats'),
    icon: const QjIcon(QjIcons.arrowL, size: 22),
  );

  Widget _messages(Conversation c) {
    final items = _items;
    final otherFirst = c.other.firstName;
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        // the list is reversed: what is left above is "after"
        if (n.metrics.extentAfter < 300) unawaited(_loadOlder());
        return false;
      },
      child: ListView.builder(
        reverse: true,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        itemCount: items.length + 1,
        itemBuilder: (context, i) {
          if (i == items.length) return _top(c, otherFirst, empty: items.isEmpty);
          final m = items[items.length - 1 - i];
          final older = i + 1 < items.length ? items[items.length - 2 - i] : null;
          final mine = m.senderId == _me;
          return Column(
            key: ValueKey(m.clientId ?? m.id),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (older == null || !ChatFmt.sameDay(older.createdAt, m.createdAt)) DayLabel(m.createdAt),
              MessageRow(
                m: m,
                mine: mine,
                read: m.pending == null && m.id <= (c.otherLastReadMessageId ?? 0),
                otherFirst: otherFirst,
                offerSteps: _offerSteps(m, c),
                onRetry: (x) => unawaited(_deliver(x)),
                onOffer: (step, o) => unawaited(_offerStep(step, o)),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _top(Conversation c, String otherFirst, {required bool empty}) {
    final q = context.qj;
    if (_hasMore) {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Center(
          child: _olderBusy
              ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2))
              : TextButton(onPressed: _loadOlder, child: Text(context.l10n.chatShowOlder)),
        ),
      );
    }
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: q.mint50, borderRadius: BorderRadius.circular(QjRadius.md)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              QjIcon(QjIcons.shield, size: 18, color: q.mint),
              const SizedBox(width: 10),
              Expanded(
                child: Text(context.l10n.chatSafetyTip, style: context.text.bodySmall?.copyWith(color: q.ink2)),
              ),
            ],
          ),
        ),
        if (empty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(context.l10n.chatSayHi(otherFirst), textAlign: TextAlign.center, style: context.text.bodyMedium),
          ),
      ],
    );
  }

  Widget _composer(Conversation c, int messageMax) {
    final q = context.qj;
    final draft = _draft;
    final typeLabel = ref.read(enumsProvider).label(Enums.chatSubjectType, c.subject.type);
    final statusLabel = ref.read(enumsProvider).label(_statusEnum[c.subject.type] ?? '', c.subject.status);
    final ready = _text.text.trim().isNotEmpty || draft != null;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: q.surface,
        border: Border(top: BorderSide(color: q.line)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!c.subject.live)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Text(context.l10n.chatSubjectClosed(typeLabel.toLowerCase(), statusLabel.toLowerCase()), style: context.text.bodySmall),
              ),
            if (_text.text.isEmpty && draft == null && c.quickReplies.isNotEmpty)
              SizedBox(
                height: 48,
                child: Semantics(
                  label: context.l10n.chatQuickReplies,
                  container: true,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: c.quickReplies.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) => Center(
                      child: ActionChip(label: Text(c.quickReplies[i]), onPressed: () => _send(c.quickReplies[i])),
                    ),
                  ),
                ),
              ),
            if (draft != null)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(QjRadius.sm),
                      child: draft.image
                          ? Image.memory(draft.bytes, width: 44, height: 44, fit: BoxFit.cover)
                          : SizedBox.square(
                              dimension: 44,
                              child: Center(child: QjIcon(QjIcons.file, color: q.cobalt)),
                            ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(draft.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.text.titleSmall),
                          Text(context.l10n.chatCaptionHint, style: context.text.bodySmall),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.chatRemoveAttachment,
                      onPressed: () => setState(() => _draft = null),
                      icon: const QjIcon(QjIcons.x, size: 18),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 8, 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(tooltip: context.l10n.chatAttach, onPressed: _pick, icon: const QjIcon(QjIcons.clip, size: 22)),
                  Expanded(
                    child: TextField(
                      controller: _text,
                      minLines: 1,
                      maxLines: 5,
                      maxLength: messageMax,
                      textCapitalization: TextCapitalization.sentences,
                      // the count shows only near the limit, as on the web
                      buildCounter: (_, {required currentLength, required isFocused, maxLength}) =>
                          currentLength > messageMax * 0.9 ? Text('${messageMax - currentLength}') : null,
                      decoration: InputDecoration(
                        hintText: draft != null ? context.l10n.chatAddCaption : context.l10n.chatTypeMessage,
                        labelText: null,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton.filled(
                    tooltip: context.l10n.chatSend,
                    onPressed: ready ? _submit : null,
                    icon: QjIcon(QjIcons.send, size: 20, color: context.qj.onCobalt),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _alert(String text, {required Color bg, required Color fg, required VoidCallback onClose}) => Semantics(
    liveRegion: true,
    child: Container(
      color: bg,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 4, 4),
      child: Row(
        children: [
          QjIcon(QjIcons.alert, size: 16, color: fg),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: context.text.bodyMedium?.copyWith(color: fg)),
          ),
          IconButton(
            tooltip: context.l10n.chatDismiss,
            onPressed: onClose,
            icon: QjIcon(QjIcons.x, size: 16, color: fg),
          ),
        ],
      ),
    ),
  );

  /// Back from the limits page: a limit lifted meanwhile gives the message box back.
  Future<void> _openLimits() async {
    await context.push(limitsPath);
    if (mounted) await _reloadDetail();
  }

  Widget _lockedBar(Conversation c) {
    final q = context.qj;
    final who = c.other.firstName;
    final paused = !c.blocked && (ref.watch(sessionProvider).value?.restrictions.contains('chat') ?? false);
    final text = c.blocked
        ? context.l10n.chatYouBlocked(who)
        : paused
        ? context.l10n.limitsBanner
        : _locked ?? context.l10n.chatLocked(who);
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: q.marigold50,
          border: Border(top: BorderSide(color: q.line)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
            child: Row(
              children: [
                QjIcon(c.blocked ? QjIcons.ban : QjIcons.lock, size: 20, color: q.ink),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(text, style: context.text.bodyMedium?.copyWith(color: q.ink)),
                ),
                if (c.blocked) ...[const SizedBox(width: 8), OutlinedButton(onPressed: () => _unblock(c), child: Text(context.l10n.chatUnblock))],
                if (paused) ...[const SizedBox(width: 8), OutlinedButton(onPressed: _openLimits, child: Text(context.l10n.limitsWhy))],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// What the chat is about, with "Make offer" for a buyer who may and "Price agreed" after a deal.
class _Pinned extends ConsumerWidget {
  const _Pinned({required this.c, this.onOffer});
  final Conversation c;
  final VoidCallback? onOffer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final q = context.qj;
    final s = c.subject;
    final path = s.path;
    final status = enums.label(_statusEnum[s.type] ?? '', s.status);
    final meta = [
      enums.label(Enums.chatSubjectType, s.type),
      if (s.price != null && s.currency != null) Fmt.money(s.price!, s.currency!),
      status,
    ].join(' · ');
    return Material(
      color: q.surface2,
      child: InkWell(
        onTap: path == null ? null : () => context.push(path),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 12, 8),
          child: Row(
            children: [
              SubjectThumb(s.imageUrl, size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.text.titleSmall),
                    Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall?.copyWith(color: s.live ? q.ink2 : q.rose),
                    ),
                  ],
                ),
              ),
              if (onOffer != null) ...[
                const SizedBox(width: 8),
                FilledButton.tonalIcon(onPressed: onOffer, icon: const QjIcon(QjIcons.tag, size: 16), label: Text(context.l10n.chatMakeOfferShort)),
              ],
              if (c.offerRules.agreed) ...[const SizedBox(width: 8), Tag(context.l10n.chatPriceAgreed, tone: TagTone.good)],
            ],
          ),
        ),
      ),
    );
  }
}
