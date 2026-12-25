import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../info/gov_notice.dart';

/// A {slug, name} pair: a blog category or tag.
class BlogRef {
  const BlogRef(this.slug, this.name);
  final String slug, name;

  static BlogRef? fromJson(Json? j) => j == null ? null : BlogRef(j.str('slug'), j.str('name'));
}

/// A post in lists and related rows (BlogPostCard in shared).
class BlogPostCard {
  const BlogPostCard({
    required this.id,
    required this.slug,
    required this.title,
    required this.excerpt,
    required this.authorName,
    this.coverUrl,
    this.category,
    this.tags = const [],
    this.publishedAt,
    this.updatedAt,
    this.readingMinutes = 0,
    this.viewCount = 0,
    this.authorId,
    this.likeCount = 0,
    this.commentCount = 0,
    this.byMember = false,
  });

  factory BlogPostCard.fromJson(Json j) => BlogPostCard(
    id: j.integer('id'),
    slug: j.str('slug'),
    title: j.str('title'),
    excerpt: j.strOr('excerpt') ?? '',
    authorName: j.obj('author')?.strOr('name') ?? '',
    coverUrl: j.strOr('coverUrl'),
    category: BlogRef.fromJson(j.obj('category')),
    tags: [for (final t in j.objs('tags')) BlogRef.fromJson(t)!],
    publishedAt: j.time('publishedAt'),
    updatedAt: j.time('updatedAt'),
    readingMinutes: j.intOr('readingMinutes') ?? 0,
    viewCount: j.intOr('viewCount') ?? 0,
    authorId: j.obj('author')?.intOr('id'),
    likeCount: j.intOr('likeCount') ?? 0,
    commentCount: j.intOr('commentCount') ?? 0,
    byMember: j.flag('byMember'),
  );

  final int id;
  final String slug, title, excerpt, authorName;
  final String? coverUrl;
  final BlogRef? category;
  final List<BlogRef> tags;
  final DateTime? publishedAt, updatedAt;
  final int readingMinutes, viewCount, likeCount, commentCount;

  /// The author's account id; null for posts by the QuikJob team (nobody to follow).
  final int? authorId;

  /// Written by a member, not by staff.
  final bool byMember;

  /// The date shown on the post: published, or last updated for old imports without one.
  DateTime? get shownDate => publishedAt ?? updatedAt;
}

class BlogFaq {
  const BlogFaq(this.question, this.answer);
  final String question, answer;
}

/// GET /v1/blog/posts/:slug. bodyHtml is sanitized by the API on every write (a fixed tag allowlist).
class BlogPostDetail {
  const BlogPostDetail({required this.card, required this.bodyHtml, this.faq = const [], this.related = const [], this.govSource});

  factory BlogPostDetail.fromJson(Json j) => BlogPostDetail(
    card: BlogPostCard.fromJson(j),
    bodyHtml: j.strOr('bodyHtml') ?? '',
    faq: [for (final f in j.objs('faq')) BlogFaq(f.str('question'), f.str('answer'))],
    related: [for (final r in j.objs('related')) BlogPostCard.fromJson(r)],
    govSource: GovSource.fromJson(j.obj('govSource')),
  );

  final BlogPostCard card;
  final String bodyHtml;
  final List<BlogFaq> faq;
  final List<BlogPostCard> related;

  /// Official source for posts on government topics; null otherwise.
  final GovSource? govSource;
}

/// Filters for GET /v1/blog/posts, named as in blogListQuery.
class BlogQuery {
  const BlogQuery({this.q, this.category, this.tag, this.sort});
  final String? q, category, tag, sort;

  Map<String, Object?> toQuery(int page, int size) => {
    'q': (q?.trim().isEmpty ?? true) ? null : q!.trim(),
    'category': category,
    'tag': tag,
    'sort': sort,
    'page': page,
    'size': size,
  };

  BlogQuery copyWith({String? q, String? category, bool clearCategory = false, bool clearTag = false, String? sort}) => BlogQuery(
    q: q ?? this.q,
    category: clearCategory ? null : category ?? this.category,
    tag: clearTag ? null : tag,
    sort: sort ?? this.sort,
  );
}

class BlogRepository {
  BlogRepository(this._api);
  final ApiClient _api;

  Future<(List<BlogPostCard>, int)> list(BlogQuery query, {required int page, required int size}) async {
    final res = await _api.get('/v1/blog/posts', query: query.toQuery(page, size));
    return ([for (final j in res.list) BlogPostCard.fromJson(j as Json)], res.total);
  }

  Future<BlogPostDetail> detail(String slug) async =>
      BlogPostDetail.fromJson((await _api.get('/v1/blog/posts/${Uri.encodeComponent(slug)}')).map);

  /// Public categories that have published posts.
  Future<List<BlogRef>> categories() async => [
    for (final c in (await _api.get('/v1/blog/categories')).list.cast<Json>())
      if ((c.intOr('postCount') ?? 0) > 0) BlogRef(c.str('slug'), c.str('name')),
  ];
}

final blogRepositoryProvider = Provider<BlogRepository>((ref) => BlogRepository(ref.watch(apiProvider)));

final blogCategoriesProvider = FutureProvider.autoDispose<List<BlogRef>>((ref) => ref.watch(blogRepositoryProvider).categories());

final blogPostProvider = FutureProvider.autoDispose.family<BlogPostDetail, String>((ref, slug) async {
  final d = await ref.watch(blogRepositoryProvider).detail(slug);
  if (ref.mounted) ref.read(trackerProvider).track('blog_view', {'id': d.card.id, 'category': d.card.category?.slug});
  return d;
});
