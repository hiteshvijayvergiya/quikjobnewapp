import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_widgets.dart' show confirmAction;
import '../auth/session.dart';
import 'blog_community.dart';
import 'blog_repository.dart';

/// True for a signed-in reader; a guest is sent to log in and comes back to the post.
bool _signedIn(BuildContext context, WidgetRef ref, String slug) {
  if (ref.read(sessionProvider).value != null) return true;
  unawaited(context.push(Uri(path: '/auth/login', queryParameters: {'from': '/blog/$slug'}).toString()));
  return false;
}

/// Like, save and report, under the byline (web BlogActions). Counts and state come from /posts/:slug/me.
class BlogActionBar extends ConsumerStatefulWidget {
  const BlogActionBar(this.post, {super.key});
  final BlogPostCard post;

  @override
  ConsumerState<BlogActionBar> createState() => _BlogActionBarState();
}

class _BlogActionBarState extends ConsumerState<BlogActionBar> {
  // set while a change is on its way or after it landed; null shows what the API said
  bool? _liked, _saved;
  int? _likes;

  Future<void> _like(BlogMe me) async {
    final slug = widget.post.slug;
    if (!_signedIn(context, ref, slug)) return;
    final was = _liked ?? me.liked;
    final count = _likes ?? me.likeCount;
    setState(() {
      _liked = !was;
      _likes = count + (was ? -1 : 1);
    });
    try {
      final (on, n) = await ref.read(blogCommunityProvider).react(slug, 'like', !was);
      if (mounted) {
        setState(() {
          _liked = on;
          _likes = n;
        });
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _liked = was;
        _likes = count;
      });
      showMessage(context, e.formMessage);
    }
  }

  Future<void> _save(BlogMe me) async {
    final slug = widget.post.slug;
    if (!_signedIn(context, ref, slug)) return;
    final l = context.l10n;
    final was = _saved ?? me.saved;
    setState(() => _saved = !was);
    try {
      final (on, _) = await ref.read(blogCommunityProvider).react(slug, 'save', !was);
      if (!mounted) return;
      setState(() => _saved = on);
      showMessage(context, on ? l.blogPostSaved : l.blogPostUnsaved);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _saved = was);
      showMessage(context, e.formMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.post;
    final me = ref.watch(blogMeProvider(p.slug)).value ?? BlogMe(likeCount: p.likeCount);
    final c = context.qj;
    final l = context.l10n;
    final liked = _liked ?? me.liked;
    final saved = _saved ?? me.saved;
    final likes = _likes ?? me.likeCount;
    return Row(
      children: [
        TextButton.icon(
          onPressed: () => _like(me),
          style: TextButton.styleFrom(foregroundColor: liked ? c.rose : c.ink2),
          icon: QjIcon(QjIcons.heart, size: 18, color: liked ? c.rose : c.ink2),
          label: Semantics(toggled: liked, child: Text(likes > 0 ? Fmt.counted(likes, l.blogLikeCount) : l.blogLike)),
        ),
        if (p.commentCount > 0)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Text(Fmt.counted(p.commentCount, l.blogCommentCount), style: context.text.bodySmall),
          ),
        const Spacer(),
        IconButton(
          tooltip: saved ? l.blogUnsavePost : l.blogSavePost,
          isSelected: saved,
          onPressed: () => _save(me),
          icon: QjIcon(QjIcons.bookmark, size: 20, color: saved ? c.cobalt : c.ink2),
        ),
        IconButton(
          tooltip: l.blogReportPost,
          onPressed: () {
            if (_signedIn(context, ref, p.slug)) unawaited(showBlogReport(context, slug: p.slug));
          },
          icon: QjIcon(QjIcons.flag, size: 20, color: c.ink2),
        ),
      ],
    );
  }
}

/// Follow / Following on the author card; nothing for staff posts, the reader's own posts and guests the API hides it for.
class BlogFollowButton extends ConsumerStatefulWidget {
  const BlogFollowButton(this.post, {super.key});
  final BlogPostCard post;

  @override
  ConsumerState<BlogFollowButton> createState() => _BlogFollowButtonState();
}

class _BlogFollowButtonState extends ConsumerState<BlogFollowButton> {
  bool? _following;
  var _busy = false;

  Future<void> _toggle(bool was) async {
    final p = widget.post;
    if (!_signedIn(context, ref, p.slug)) return;
    setState(() => _busy = true);
    try {
      final on = await ref.read(blogCommunityProvider).follow(p.authorId!, !was);
      if (mounted) setState(() => _following = on);
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.post;
    final me = ref.watch(blogMeProvider(p.slug)).value;
    final signedIn = ref.watch(sessionProvider).value != null;
    // a guest sees Follow on members' posts and is sent to log in; signed in, the API says whether to show it
    final show = p.authorId != null && (signedIn ? me?.following != null : p.byMember);
    if (!show) return const SizedBox.shrink();
    final following = _following ?? me?.following ?? false;
    final label = following ? context.l10n.blogFollowing : context.l10n.blogFollow;
    final onPressed = _busy ? null : () => _toggle(following);
    return following
        ? OutlinedButton(onPressed: onPressed, child: Text(label))
        : FilledButton.tonal(onPressed: onPressed, child: Text(label));
  }
}

/// Report a post ([slug]) or a comment ([commentId]); thanks the reader when it is sent.
Future<void> showBlogReport(BuildContext context, {String? slug, int? commentId}) async {
  final thanks = context.l10n.blogReportThanks;
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ReportSheet(slug: slug, commentId: commentId),
  );
  if (sent == true && context.mounted) showMessage(context, thanks);
}

class _ReportSheet extends ConsumerStatefulWidget {
  const _ReportSheet({this.slug, this.commentId});
  final String? slug;
  final int? commentId;

  @override
  ConsumerState<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends ConsumerState<_ReportSheet> {
  // blogReportSchema: the shared report note allows 500 characters
  static const _noteMax = 500;
  final _note = TextEditingController();
  String? _reason;
  var _busy = false;
  String? _error, _noteError;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_reason == null) return setState(() => _error = context.l10n.ljPickReason);
    if (_reason == 'other' && _note.text.trim().isEmpty) return setState(() => _noteError = context.l10n.ljTellWhatWrong);
    setState(() {
      _busy = true;
      _error = _noteError = null;
    });
    final repo = ref.read(blogCommunityProvider);
    try {
      if (widget.commentId != null) {
        await repo.reportComment(widget.commentId!, reason: _reason!, note: _note.text);
      } else {
        await repo.reportPost(widget.slug!, reason: _reason!, note: _note.text);
      }
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _noteError = e.fieldError('note');
        _error = _noteError == null ? e.formMessage : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final l = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(widget.commentId != null ? l.blogReportComment : l.blogReportPost, style: context.text.titleLarge),
            ),
            const SizedBox(height: 6),
            Text(l.blogReportAnonymous, style: context.text.bodyMedium),
            const SizedBox(height: 12),
            FormErrorBanner(_error),
            RadioGroup<String>(
              groupValue: _reason,
              onChanged: (v) => setState(() {
                _reason = v;
                _error = null;
              }),
              child: Column(
                children: [
                  for (final o in enums.options(Enums.blogReportReason))
                    RadioListTile<String>(value: o.value, contentPadding: EdgeInsets.zero, title: Text(o.label)),
                ],
              ),
            ),
            TextField(
              controller: _note,
              maxLength: _noteMax,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(labelText: _reason == 'other' ? l.ljWhatWrong : l.ljAnythingElse, errorText: _noteError),
            ),
            const SizedBox(height: 12),
            BusyButton(label: l.ljSendReport, busyLabel: l.ljSending, busy: _busy, onPressed: _send),
          ],
        ),
      ),
    );
  }
}

/// Comments under a post (web BlogComments): newest first, one level of replies, likes, delete own, report others'.
class BlogComments extends ConsumerStatefulWidget {
  const BlogComments(this.post, {super.key});
  final BlogPostCard post;

  @override
  ConsumerState<BlogComments> createState() => _BlogCommentsState();
}

class _BlogCommentsState extends ConsumerState<BlogComments> {
  final _items = <BlogComment>[];
  var _page = 0;
  var _total = 0;
  var _loading = false;
  Object? _error;

  /// The comment whose reply box is open.
  int? _replyTo;

  String get _slug => widget.post.slug;

  @override
  void initState() {
    super.initState();
    unawaited(_more());
  }

  Future<void> _more() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final size = ref.read(settingsProvider).blogCommentsPageSize;
      final (rows, total) = await ref.read(blogCommunityProvider).comments(_slug, page: _page + 1, size: size);
      if (!mounted) return;
      setState(() {
        _page++;
        _total = total;
        // a comment written meanwhile can come back on the next page: keep one copy
        final have = {for (final c in _items) c.id};
        _items.addAll(rows.where((c) => !have.contains(c.id)));
      });
    } catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _added(BlogComment c) {
    setState(() {
      if (c.parentId == null) {
        _items.insert(0, c);
        _total++;
      } else {
        final i = _items.indexWhere((t) => t.id == c.parentId);
        if (i >= 0) _items[i] = _items[i].copyWith(replies: [..._items[i].replies, c]);
        _replyTo = null;
      }
    });
    if (c.held) showMessage(context, context.l10n.blogCommentHeld);
  }

  /// Replaces [c] (a top comment or a reply) wherever it is; [gone] drops it.
  void _replace(BlogComment c, {bool gone = false}) {
    setState(() {
      if (c.parentId == null) {
        final i = _items.indexWhere((t) => t.id == c.id);
        if (i < 0) return;
        if (gone) {
          _items.removeAt(i);
          _total--;
        } else {
          _items[i] = c;
        }
        return;
      }
      final i = _items.indexWhere((t) => t.id == c.parentId);
      if (i < 0) return;
      final replies = [
        for (final r in _items[i].replies)
          if (r.id != c.id) r else if (!gone) c,
      ];
      _items[i] = _items[i].copyWith(replies: replies);
    });
  }

  Future<void> _like(BlogComment c) async {
    if (!_signedIn(context, ref, _slug)) return;
    _replace(c.copyWith(liked: !c.liked, likeCount: c.likeCount + (c.liked ? -1 : 1)));
    try {
      final (on, n) = await ref.read(blogCommunityProvider).likeComment(c.id, !c.liked);
      if (mounted) _replace(c.copyWith(liked: on, likeCount: n));
    } on ApiException catch (e) {
      if (!mounted) return;
      _replace(c);
      showMessage(context, e.formMessage);
    }
  }

  void _report(BlogComment c) {
    if (_signedIn(context, ref, _slug)) unawaited(showBlogReport(context, commentId: c.id));
  }

  Future<void> _delete(BlogComment c) async {
    final l = context.l10n;
    if (!await confirmAction(context, title: l.blogDeleteCommentQ, text: l.blogDeleteCommentBody, ok: l.commonDelete, danger: true)) return;
    try {
      await ref.read(blogCommunityProvider).deleteComment(c.id);
      if (!mounted) return;
      _replace(c, gone: true);
      showMessage(context, l.blogCommentDeleted);
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final signedIn = ref.watch(sessionProvider).value != null;
    final me = ref.watch(blogMeProvider(_slug)).value;
    final block = me?.commentBlock;
    final canWrite = signedIn && me != null && block == null;
    final count = _page == 0 ? widget.post.commentCount : _total;

    final Widget composer;
    if (!signedIn) {
      composer = Card(
        child: ListTile(
          title: Text(l.blogSignInToComment, style: context.text.bodyMedium),
          trailing: FilledButton.tonal(onPressed: () => _signedIn(context, ref, _slug), child: Text(l.commonLogIn)),
        ),
      );
    } else if (block != null) {
      composer = Text(block, style: context.text.bodyMedium?.copyWith(color: context.qj.ink2));
    } else if (canWrite) {
      composer = _Composer(slug: _slug, hint: l.blogCommentHint, onAdded: _added);
    } else {
      composer = const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 10),
          child: Semantics(
            header: true,
            child: Text(count > 0 ? '${l.blogComments} · ${Fmt.grouped(count)}' : l.blogComments, style: context.text.titleLarge),
          ),
        ),
        composer,
        const SizedBox(height: 8),
        for (final c in _items) ...[
          _CommentTile(
            c,
            onLike: () => _like(c),
            onDelete: () => _delete(c),
            onReport: () => _report(c),
            onReply: canWrite && !c.held ? () => setState(() => _replyTo = _replyTo == c.id ? null : c.id) : null,
          ),
          for (final r in c.replies)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 40),
              child: _CommentTile(r, onLike: () => _like(r), onDelete: () => _delete(r), onReport: () => _report(r)),
            ),
          if (_replyTo == c.id)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 40, bottom: 8),
              child: _Composer(slug: _slug, parentId: c.id, hint: l.blogReplyHint, onAdded: _added, autofocus: true),
            ),
        ],
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_error != null)
          Center(
            child: TextButton(onPressed: _more, child: Text(l.commonLoadMoreFailed)),
          )
        else if (_items.length < _total)
          Center(
            child: TextButton(onPressed: _more, child: Text(l.blogMoreComments)),
          )
        else if (_items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(l.blogCommentsEmpty, style: context.text.bodyMedium?.copyWith(color: context.qj.ink2)),
          ),
      ],
    );
  }
}

class _CommentTile extends StatelessWidget {
  const _CommentTile(this.c, {required this.onLike, required this.onDelete, required this.onReport, this.onReply});
  final BlogComment c;
  final VoidCallback onLike, onDelete, onReport;
  final VoidCallback? onReply;

  @override
  Widget build(BuildContext context) {
    final q = context.qj;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: q.cobalt50,
            child: Text(
              c.authorName.isEmpty ? '?' : c.authorName.characters.first.toUpperCase(),
              style: TextStyle(color: q.cobalt, fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: c.authorName, style: context.text.titleSmall),
                      if (c.createdAt != null) TextSpan(text: '  ·  ${Fmt.ago(c.createdAt)}', style: context.text.bodySmall),
                    ],
                  ),
                ),
                if (c.held) ...[const SizedBox(height: 4), Tag(l.blogCommentHeldTag, tone: TagTone.warn)],
                const SizedBox(height: 4),
                Text(c.body, style: context.text.bodyMedium),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: c.held ? null : onLike,
                      style: TextButton.styleFrom(foregroundColor: c.liked ? q.rose : q.ink2, visualDensity: VisualDensity.compact),
                      icon: QjIcon(QjIcons.heart, size: 16, color: c.liked ? q.rose : q.ink2),
                      label: Semantics(toggled: c.liked, child: Text(c.likeCount > 0 ? Fmt.grouped(c.likeCount) : l.blogLike)),
                    ),
                    if (onReply != null)
                      TextButton(
                        onPressed: onReply,
                        style: TextButton.styleFrom(foregroundColor: q.ink2, visualDensity: VisualDensity.compact),
                        child: Text(l.blogReply),
                      ),
                    const Spacer(),
                    c.mine
                        ? IconButton(
                            tooltip: l.commonDelete,
                            onPressed: onDelete,
                            icon: QjIcon(QjIcons.trash, size: 18, color: q.ink3),
                          )
                        : IconButton(
                            tooltip: l.blogReportComment,
                            onPressed: onReport,
                            icon: QjIcon(QjIcons.flag, size: 18, color: q.ink3),
                          ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The write box for a comment or a reply; checks blogCommentSchema's lengths before sending.
class _Composer extends ConsumerStatefulWidget {
  const _Composer({required this.slug, required this.hint, required this.onAdded, this.parentId, this.autofocus = false});
  final String slug, hint;
  final int? parentId;
  final bool autofocus;
  final void Function(BlogComment c) onAdded;

  @override
  ConsumerState<_Composer> createState() => _ComposerState();
}

class _ComposerState extends ConsumerState<_Composer> {
  final _text = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final min = ref.read(settingsProvider).blogCommentMin;
    final body = _text.text.trim();
    if (body.length < min) return setState(() => _error = context.l10n.blogCommentTooShort(min));
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final c = await ref.read(blogCommunityProvider).addComment(widget.slug, body, parentId: widget.parentId);
      if (!mounted) return;
      _text.clear();
      FocusScope.of(context).unfocus();
      widget.onAdded(c);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.fieldError('body') ?? e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final max = ref.watch(settingsProvider).blogCommentMax;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextField(
          controller: _text,
          autofocus: widget.autofocus,
          maxLength: max,
          minLines: 1,
          maxLines: 5,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(hintText: widget.hint, labelText: widget.hint, errorText: _error),
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
        FilledButton(
          onPressed: _busy ? null : _send,
          child: Text(_busy ? l.ljSending : (widget.parentId == null ? l.blogPostComment : l.blogReply)),
        ),
      ],
    );
  }
}
