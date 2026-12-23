import '../../core/config/shared_consts.g.dart';

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/ui/motion.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import 'chat_format.dart';
import 'chat_live.dart';
import 'chat_models.dart';
import 'chats_repository.dart';

/// The Chats tab (prototype #/chats, web /chats): search, the inbox tabs (ChatInboxFilter) and the subject
/// filter (ChatSubjectType), unread badges, pull to refresh. Guests see a sign-in prompt.
class ChatsInboxScreen extends ConsumerWidget {
  const ChatsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            PageTitle(context.l10n.navChats, scene: 'chats'),
            Expanded(
              child: me == null
                  ? EmptyState(
                      icon: QjIcons.chat,
                      title: context.l10n.chatLoginTitle,
                      message: context.l10n.chatLoginBody,
                      action: FilledButton(
                        onPressed: () => context.push(Uri(path: '/auth/login', queryParameters: {'from': '/chats'}).toString()),
                        child: Text(context.l10n.chatLoginOrSignUp),
                      ),
                    )
                  : _Inbox(key: ValueKey(me.id)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Inbox extends ConsumerStatefulWidget {
  const _Inbox({super.key});

  @override
  ConsumerState<_Inbox> createState() => _InboxState();
}

class _InboxState extends ConsumerState<_Inbox> {
  final _search = TextEditingController();
  var _filter = 'all';
  String? _subjectType;
  List<Conversation>? _rows;
  var _total = 0;
  var _pages = 0;
  var _loading = false;
  Object? _error;

  // answers for an older tab or search are dropped
  var _gen = 0;
  Timer? _debounce;
  StreamSubscription<AccountEvent>? _live;

  int get _size => ref.read(settingsProvider).chatPageSize;

  @override
  void initState() {
    super.initState();
    unawaited(_reload());
    // any chat event can change the order, previews, unread counts or offers: reload, at most every half second
    ref.listenManual(chatLiveProvider, (_, live) {
      unawaited(_live?.cancel());
      _live = live?.events.listen((_) => _soon(_reload));
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    unawaited(_live?.cancel());
    _search.dispose();
    super.dispose();
  }

  void _soon(Future<void> Function() run, [Duration wait = const Duration(milliseconds: 500)]) {
    _debounce?.cancel();
    _debounce = Timer(wait, () => unawaited(run()));
  }

  Future<InboxPage> _page(int page) =>
      ref.read(chatsRepositoryProvider).inbox(filter: _filter, subjectType: _subjectType, q: _search.text, page: page, size: _size);

  /// Loads the pages shown so far again (at least the first), keeping the list on screen until the answer comes.
  Future<void> _reload() async {
    final gen = ++_gen;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final rows = <Conversation>[];
      var total = 0, unread = 0, pages = 0;
      do {
        final p = await _page(++pages);
        rows.addAll(p.rows);
        total = p.total;
        unread = p.unreadTotal;
        if (p.rows.isEmpty) break;
      } while (pages < _pages && rows.length < total);
      if (!mounted || gen != _gen) return;
      setState(() {
        _rows = rows;
        _total = total;
        _pages = pages;
      });
      // the inbox counts archived chats out, as the badge does
      ref.read(chatLiveProvider)?.setUnread(unread);
    } on Object catch (e) {
      if (mounted && gen == _gen) setState(() => _error = e);
    } finally {
      if (mounted && gen == _gen) setState(() => _loading = false);
    }
  }

  Future<void> _more() async {
    final rows = _rows;
    if (_loading || _error != null || rows == null || rows.length >= _total) return;
    final gen = _gen;
    setState(() => _loading = true);
    try {
      final p = await _page(_pages + 1);
      if (!mounted || gen != _gen) return;
      setState(() {
        _rows = [...rows, ...p.rows.where((r) => !rows.any((x) => x.id == r.id))];
        _total = p.rows.isEmpty ? rows.length : p.total;
        _pages++;
      });
    } on Object catch (e) {
      if (mounted && gen == _gen) setState(() => _error = e);
    } finally {
      if (mounted && gen == _gen) setState(() => _loading = false);
    }
  }

  void _restart({String? filter, String? subjectType, bool clearType = false}) {
    setState(() {
      _filter = filter ?? _filter;
      _subjectType = clearType ? null : subjectType ?? _subjectType;
      _rows = null;
      _pages = 0;
    });
    unawaited(_reload());
  }

  Future<void> _open(Conversation c) async {
    await context.push('/chats/${c.id}');
    if (mounted) unawaited(_reload());
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final rows = _rows;
    final searched = _search.text.trim().isNotEmpty;

    Widget list;
    if (rows == null) {
      list = _error != null
          ? ErrorState(error: _error!, onRetry: _reload)
          : Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: SkeletonCards(label: context.l10n.chatLoadingChats),
            );
      list = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [SizedBox(height: 420, child: list)],
      );
    } else if (rows.isEmpty) {
      list = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          EmptyState(
            icon: QjIcons.chat,
            title: searched ? context.l10n.chatNoMatches : context.l10n.chatNoChats,
            message: searched
                ? context.l10n.chatNoMatchesBody
                : _filter == 'all' && _subjectType == null
                ? context.l10n.chatNoChatsBody
                : context.l10n.chatNothingUnder(enums.label(Enums.chatInboxFilter, _filter).toLowerCase()),
            action: _filter == 'all' && !searched ? FilledButton(onPressed: () => context.go('/ads'), child: Text(context.l10n.chatBrowseAds)) : null,
          ),
        ],
      );
    } else {
      list = NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 400) unawaited(_more());
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: rows.length + 1,
          separatorBuilder: (_, _) => const Divider(height: 1, indent: 76),
          itemBuilder: (_, i) {
            if (i < rows.length) return _InboxRow(rows[i], onTap: () => _open(rows[i]));
            if (_error != null) {
              return Center(
                child: TextButton(onPressed: _more, child: Text(context.l10n.commonLoadMoreFailed)),
              );
            }
            return SizedBox(height: 56, child: _loading && rows.length < _total ? const LoadingState(small: true) : null);
          },
        ),
      );
    }

    return Column(
      children: [
        SearchBox(
          controller: _search,
          hint: context.l10n.chatSearchHint,
          maxLength: FieldMax.search,
          onChanged: (_) => _soon(() async => _restart(), const Duration(milliseconds: 300)),
        ),
        _ChipRow(
          label: context.l10n.chatFilterShow,
          children: [
            for (final o in enums.options(Enums.chatInboxFilter))
              ChoiceChip(
                label: Text(o.label),
                selected: o.value == _filter,
                onSelected: (_) => _restart(filter: o.value),
              ),
          ],
        ),
        _ChipRow(
          label: context.l10n.chatFilterAbout,
          children: [
            ChoiceChip(label: Text(context.l10n.chatEverything), selected: _subjectType == null, onSelected: (_) => _restart(clearType: true)),
            for (final o in enums.options(Enums.chatSubjectType))
              ChoiceChip(
                label: Text(o.label),
                selected: o.value == _subjectType,
                onSelected: (_) => _restart(subjectType: o.value),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Expanded(
          child: RefreshIndicator(onRefresh: _reload, child: list),
        ),
      ],
    );
  }
}

class _ChipRow extends StatelessWidget {
  const _ChipRow({required this.label, required this.children});
  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    container: true,
    child: SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: children.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => Center(child: children[i]),
      ),
    ),
  );
}

class _InboxRow extends ConsumerWidget {
  const _InboxRow(this.c, {required this.onTap});
  final Conversation c;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final q = context.qj;
    final last = c.lastMessage;
    final mine = last?.senderId != null && last!.senderId != c.other.id;
    final preview = ChatFmt.preview(last, mine: mine, enums: enums);
    final subject = '${enums.label(Enums.chatSubjectType, c.subject.type)} · ${c.subject.title}';
    final unread = c.unread > 0;
    final count = c.unread > 99 ? '99+' : '${c.unread}';
    return Semantics(
      button: true,
      excludeSemantics: true,
      label: [
        c.other.name,
        preview,
        subject,
        if (unread) context.l10n.chatUnreadCount(count),
        if (c.mutedUntil != null) context.l10n.chatMuted,
        if (c.blocked) context.l10n.chatBlocked,
        if (c.openOffer != null) context.l10n.chatOfferWaiting,
      ].join('. '),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Avatar(c.other.name),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            c.other.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.titleSmall?.copyWith(fontWeight: unread ? FontWeight.w800 : FontWeight.w600),
                          ),
                        ),
                        Text(
                          ChatFmt.listTime(c.lastMessageAt ?? c.createdAt),
                          style: context.text.bodySmall?.copyWith(color: unread ? q.cobalt : null),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      preview,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium?.copyWith(color: unread ? q.ink : q.ink2, fontWeight: unread ? FontWeight.w600 : null),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            subject,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.bodySmall?.copyWith(color: q.ink3),
                          ),
                        ),
                        if (c.openOffer != null) ...[const SizedBox(width: 6), QjIcon(QjIcons.tag, size: 14, color: q.cobalt)],
                        if (c.mutedUntil != null) ...[const SizedBox(width: 6), QjIcon(QjIcons.bellOff, size: 14, color: q.ink3)],
                        if (c.blocked) ...[const SizedBox(width: 6), QjIcon(QjIcons.ban, size: 14, color: q.rose)],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                children: [
                  SubjectThumb(c.subject.imageUrl, size: 44),
                  if (unread) ...[const SizedBox(height: 6), Badge(label: Text(count), backgroundColor: q.rose, textColor: QjTokensLight.white)],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The other person's initial in a circle.
class Avatar extends StatelessWidget {
  const Avatar(this.name, {super.key, this.radius = 24});
  final String name;
  final double radius;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: radius,
    backgroundColor: context.qj.cobalt100,
    child: Text(
      name.isEmpty ? '?' : name.characters.first.toUpperCase(),
      style: context.text.titleLarge?.copyWith(color: context.qj.cobaltDeep, fontSize: radius * 0.8),
    ),
  );
}

/// The subject's public photo (an ad cover, a company logo), or a tag icon.
class SubjectThumb extends StatelessWidget {
  const SubjectThumb(this.url, {super.key, this.size = 44});
  final String? url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final q = context.qj;
    final fallback = Center(
      child: QjIcon(QjIcons.tag, size: size * 0.45, color: q.ink3),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(QjRadius.md),
      child: Container(
        width: size,
        height: size,
        color: q.surface2,
        child: url == null ? fallback : Image.network(url!, fit: BoxFit.cover, errorBuilder: (_, _, _) => fallback),
      ),
    );
  }
}
