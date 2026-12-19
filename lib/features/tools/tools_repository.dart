import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';

/// A {slug, name} pair: a tool or game category (ToolCategoryRef / GameCategoryRef in shared).
class CategoryRef {
  const CategoryRef(this.slug, this.name);
  final String slug, name;

  static CategoryRef fromJson(Json j) => CategoryRef(j.str('slug'), j.str('name'));
}

/// A tool on cards and in lists (ToolCard in shared/src/schemas/tools.ts).
class ToolCard {
  const ToolCard({
    required this.slug,
    required this.name,
    required this.description,
    required this.category,
    this.color,
    this.badge,
    this.useCount = 0,
  });

  factory ToolCard.fromJson(Json j) => ToolCard(
    slug: j.str('slug'),
    name: j.str('name'),
    description: j.strOr('description') ?? '',
    category: CategoryRef.fromJson(j.obj('category')!),
    color: j.strOr('color'),
    badge: j.strOr('badge'),
    useCount: j.intOr('useCount') ?? 0,
  );

  final String slug, name, description;
  final CategoryRef category;

  /// #rrggbb, the tool's tile colour.
  final String? color;

  /// ToolBadge: popular or new.
  final String? badge;
  final int useCount;
}

/// GET /v1/tools/:slug (ToolDetail). Only the header the app draws; the widget itself is on the web page.
class ToolDetail {
  const ToolDetail({required this.card, required this.lede, required this.hidden});

  factory ToolDetail.fromJson(Json j) =>
      ToolDetail(card: ToolCard.fromJson(j), lede: j.strOr('lede') ?? '', hidden: j.strOr('status') == 'hidden');

  final ToolCard card;
  final String lede;

  /// Staff hid it: the page shows "unavailable".
  final bool hidden;
}

/// Filters for GET /v1/tools, named as in toolListQuery.
class ToolQuery {
  const ToolQuery({this.q, this.category});
  final String? q, category;

  String? get term => (q?.trim().isEmpty ?? true) ? null : q!.trim();

  Map<String, Object?> toQuery(int page, int size) => {'q': term, 'category': category, 'page': page, 'size': size};

  @override
  bool operator ==(Object other) => other is ToolQuery && other.term == term && other.category == category;

  @override
  int get hashCode => Object.hash(term, category);
}

class ToolsRepository {
  ToolsRepository(this._api);
  final ApiClient _api;

  Future<(List<ToolCard>, int)> list(ToolQuery query, {required int page, required int size, String? sort}) async {
    final res = await _api.get('/v1/tools', query: {...query.toQuery(page, size), 'sort': sort});
    return ([for (final j in res.list) ToolCard.fromJson(j as Json)], res.total);
  }

  /// Public categories that have tools.
  Future<List<CategoryRef>> categories() async => [
    for (final c in (await _api.get('/v1/tools/categories')).list.cast<Json>())
      if ((c.intOr('toolCount') ?? 0) > 0) CategoryRef.fromJson(c),
  ];

  /// A 404 (not_found) means no such tool.
  Future<ToolDetail> detail(String slug) async => ToolDetail.fromJson((await _api.get('/v1/tools/${Uri.encodeComponent(slug)}')).map);
}

final toolsRepositoryProvider = Provider<ToolsRepository>((ref) => ToolsRepository(ref.watch(apiProvider)));

final toolCategoriesProvider = FutureProvider.autoDispose<List<CategoryRef>>((ref) => ref.watch(toolsRepositoryProvider).categories());

/// Cards in the "Most used" row (the web's POPULAR).
const popularToolsCount = 8;

final popularToolsProvider = FutureProvider.autoDispose<List<ToolCard>>(
  (ref) async => (await ref.watch(toolsRepositoryProvider).list(const ToolQuery(), page: 1, size: popularToolsCount, sort: 'popular')).$1,
);

final toolProvider = FutureProvider.autoDispose.family<ToolDetail, String>((ref, slug) => ref.watch(toolsRepositoryProvider).detail(slug));
