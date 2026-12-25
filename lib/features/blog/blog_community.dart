import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../auth/session.dart';
import 'blog_repository.dart';

/// GET /v1/blog/posts/:slug/me: what this reader did on a post (all false for a guest).
class BlogMe {
  const BlogMe({this.liked = false, this.saved = false, this.following, this.likeCount = 0, this.commentBlock});

  factory BlogMe.fromJson(Json j) => BlogMe(
    liked: j.flag('liked'),
    saved: j.flag('saved'),
    following: j['following'] as bool?,
    likeCount: j.intOr('likeCount') ?? 0,
    commentBlock: j.strOr('commentBlock'),
  );

  final bool liked, saved;

  /// Null when there is nobody to follow: a staff post, the reader's own post, or a guest.
  final bool? following;
  final int likeCount;

  /// Why this reader may not comment (closed, too new, limited); null when they may.
  final String? commentBlock;
}

/// One comment (BlogComment in shared). Top comments carry their [replies]; replies go one level deep.
class BlogComment {
  const BlogComment({
    required this.id,
    required this.authorName,
    required this.body,
    this.parentId,
    this.status = 'visible',
    this.likeCount = 0,
    this.createdAt,
    this.liked = false,
    this.mine = false,
    this.replies = const [],
  });

  factory BlogComment.fromJson(Json j) => BlogComment(
    id: j.integer('id'),
    parentId: j.intOr('parentId'),
    authorName: j.obj('author')?.strOr('name') ?? '',
    body: j.strOr('body') ?? '',
    status: j.strOr('status') ?? 'visible',
    likeCount: j.intOr('likeCount') ?? 0,
    createdAt: j.time('createdAt'),
    liked: j.flag('liked'),
    mine: j.flag('mine'),
    replies: [for (final r in j.objs('replies')) BlogComment.fromJson(r)],
  );

  final int id;
  final int? parentId;
  final String authorName, body;

  /// BlogCommentStatus: visible, held (waiting for review, only its writer sees it) or hidden.
  final String status;
  final int likeCount;
  final DateTime? createdAt;
  final bool liked, mine;
  final List<BlogComment> replies;

  bool get held => status == 'held';

  BlogComment copyWith({bool? liked, int? likeCount, List<BlogComment>? replies}) => BlogComment(
    id: id,
    parentId: parentId,
    authorName: authorName,
    body: body,
    status: status,
    likeCount: likeCount ?? this.likeCount,
    createdAt: createdAt,
    liked: liked ?? this.liked,
    mine: mine,
    replies: replies ?? this.replies,
  );
}

/// One of the member's own posts (MemberBlogPost in shared), as the read-only "My posts" list shows it.
class MemberBlogPost {
  const MemberBlogPost({
    required this.id,
    required this.slug,
    required this.title,
    required this.status,
    this.category,
    this.reviewReason,
    this.reviewNote,
    this.hasPendingEdit = false,
    this.lastEditStatus,
    this.lastEditReason,
    this.lastEditNote,
    this.wordCount = 0,
    this.viewCount = 0,
    this.likeCount = 0,
    this.commentCount = 0,
    this.updatedAt,
    this.publishedAt,
  });

  factory MemberBlogPost.fromJson(Json j) {
    final review = j.obj('review');
    final last = j.obj('lastRevision');
    return MemberBlogPost(
      id: j.integer('id'),
      slug: j.str('slug'),
      title: j.strOr('title') ?? '',
      status: j.str('status'),
      category: BlogRef.fromJson(j.obj('category')),
      reviewReason: review?.strOr('reason'),
      reviewNote: review?.strOr('note'),
      hasPendingEdit: j.obj('pendingRevision') != null,
      lastEditStatus: last?.strOr('status'),
      lastEditReason: last?.strOr('reason'),
      lastEditNote: last?.strOr('note'),
      wordCount: j.intOr('wordCount') ?? 0,
      viewCount: j.intOr('viewCount') ?? 0,
      likeCount: j.intOr('likeCount') ?? 0,
      commentCount: j.intOr('commentCount') ?? 0,
      updatedAt: j.time('updatedAt'),
      publishedAt: j.time('publishedAt'),
    );
  }

  final int id;
  final String slug, title;

  /// BlogPostStatus: draft, pending, rejected, scheduled, published or archived.
  final String status;
  final BlogRef? category;

  /// BlogRejectReason and the reviewer's note, when the post was not approved.
  final String? reviewReason, reviewNote;

  /// An edit of a live post is waiting for review; the old text stays up until then.
  final bool hasPendingEdit;

  /// The last reviewed edit (BlogRevisionStatus) and why it was turned down.
  final String? lastEditStatus, lastEditReason, lastEditNote;
  final int wordCount, viewCount, likeCount, commentCount;
  final DateTime? updatedAt, publishedAt;

  bool get live => status == 'published';
}

/// GET/PUT /v1/me/blog/newsletter. [email] is null while the account has no verified email.
class BlogNewsletter {
  const BlogNewsletter({this.email, this.subscribed = false});
  factory BlogNewsletter.fromJson(Json j) => BlogNewsletter(email: j.strOr('email'), subscribed: j.flag('subscribed'));
  final String? email;
  final bool subscribed;
}

/// Likes, saves, follows, comments and reports on blog posts, and the member's own posts and saved list.
class BlogCommunityRepository {
  BlogCommunityRepository(this._api);
  final ApiClient _api;

  static String _post(String slug) => '/v1/blog/posts/${Uri.encodeComponent(slug)}';

  Future<BlogMe> me(String slug) async => BlogMe.fromJson((await _api.get('${_post(slug)}/me')).map);

  /// Like or save ([what] is `like` or `save`); answers the new state and count.
  Future<(bool, int)> react(String slug, String what, bool on) async {
    final path = '${_post(slug)}/$what';
    final j = (on ? await _api.post(path) : await _api.delete(path)).map;
    return (j.flag('on'), j.intOr('count') ?? 0);
  }

  Future<bool> follow(int authorId, bool on) async {
    final path = '/v1/blog/authors/$authorId/follow';
    return (on ? await _api.post(path) : await _api.delete(path)).map.flag('following');
  }

  Future<void> reportPost(String slug, {required String reason, String? note}) => _api.post('${_post(slug)}/report', _report(reason, note));

  Future<void> reportComment(int id, {required String reason, String? note}) =>
      _api.post('/v1/blog/comments/$id/report', _report(reason, note));

  static Map<String, Object?> _report(String reason, String? note) => {
    'reason': reason,
    if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
  };

  Future<(List<BlogComment>, int)> comments(String slug, {required int page, required int size}) async {
    final res = await _api.get('${_post(slug)}/comments', query: {'page': page, 'size': size});
    return ([for (final j in res.list) BlogComment.fromJson(j as Json)], res.total);
  }

  Future<BlogComment> addComment(String slug, String body, {int? parentId}) async =>
      BlogComment.fromJson((await _api.post('${_post(slug)}/comments', {'body': body.trim(), 'parentId': ?parentId})).map);

  Future<void> deleteComment(int id) => _api.delete('/v1/blog/comments/$id');

  Future<(bool, int)> likeComment(int id, bool on) async {
    final path = '/v1/blog/comments/$id/like';
    final j = (on ? await _api.post(path) : await _api.delete(path)).map;
    return (j.flag('liked'), j.intOr('likeCount') ?? 0);
  }

  Future<List<MemberBlogPost>> myPosts() async => [
    for (final j in (await _api.get('/v1/me/blog/posts')).list) MemberBlogPost.fromJson(j as Json),
  ];

  Future<(List<BlogPostCard>, int)> saved({required int page, required int size}) async {
    final res = await _api.get('/v1/me/blog/saved', query: {'page': page, 'size': size});
    return ([for (final j in res.list) BlogPostCard.fromJson(j as Json)], res.total);
  }

  Future<BlogNewsletter> newsletter() async => BlogNewsletter.fromJson((await _api.get('/v1/me/blog/newsletter')).map);

  Future<BlogNewsletter> setNewsletter(bool on) async =>
      BlogNewsletter.fromJson((await _api.put('/v1/me/blog/newsletter', {'on': on})).map);
}

final blogCommunityProvider = Provider<BlogCommunityRepository>((ref) => BlogCommunityRepository(ref.watch(apiProvider)));

/// Re-read when the session changes, so signing in shows the reader's own likes and saves.
final blogMeProvider = FutureProvider.autoDispose.family<BlogMe, String>((ref, slug) {
  ref.watch(sessionProvider.select((s) => s.value?.id));
  return ref.watch(blogCommunityProvider).me(slug);
});

final myBlogPostsProvider = FutureProvider.autoDispose<List<MemberBlogPost>>((ref) => ref.watch(blogCommunityProvider).myPosts());

final blogNewsletterProvider = FutureProvider.autoDispose<BlogNewsletter>((ref) => ref.watch(blogCommunityProvider).newsletter());
