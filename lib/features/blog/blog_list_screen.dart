import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/config/shared_consts.g.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart' show AdPhoto;
import 'blog_repository.dart';

/// "Priya Sharma · 18 Dec 2026 · 6 min read".
String blogByline(BlogPostCard p) => [
  p.authorName,
  if (p.shownDate != null) Fmt.date(p.shownDate!),
  if (p.readingMinutes > 0) appL10n.blogMinRead(p.readingMinutes),
].where((s) => s.isNotEmpty).join(' · ');

/// The blog (prototype #/blog, web `/blog`, `/blog/category/<slug>` and `/blog?tag=`): search, category chips, sort, endless list.
class BlogListScreen extends ConsumerStatefulWidget {
  const BlogListScreen({super.key, this.initialQuery, this.category, this.tag});
  final String? initialQuery, category, tag;

  @override
  ConsumerState<BlogListScreen> createState() => _BlogListScreenState();
}

class _BlogListScreenState extends ConsumerState<BlogListScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late var _query = BlogQuery(q: widget.initialQuery, category: widget.category, tag: widget.tag);
  int? _total;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(BlogQuery q) => setState(() {
    _query = q;
    _total = null;
  });

  Future<void> _pickSort(EnumRegistry enums) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: RadioGroup<String>(
          groupValue: _query.sort ?? 'newest',
          onChanged: (v) => Navigator.pop(context, v),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [for (final o in enums.options(Enums.blogSort)) RadioListTile<String>(value: o.value, title: Text(o.label))],
          ),
        ),
      ),
    );
    if (picked != null) _set(_query.copyWith(sort: picked));
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final pageSize = ref.watch(settingsProvider).blogPageSize;
    final repo = ref.watch(blogRepositoryProvider);
    final categories = ref.watch(blogCategoriesProvider).value ?? const [];
    final q = _query;
    final c = context.qj;

    Widget chip(String label, bool on, VoidCallback tap, {String? icon}) => FilterChip(
      avatar: icon == null ? null : QjIcon(icon, size: 14, color: on ? QjTokensLight.onSky : c.ink2),
      showCheckmark: icon == null,
      label: Text(label),
      selected: on,
      onSelected: (_) => tap(),
      labelStyle: TextStyle(color: on ? QjTokensLight.onSky : c.ink2, fontWeight: FontWeight.w600),
    );

    final chips = [
      if (q.tag != null) chip('#${q.tag}', true, () => _set(q.copyWith(clearTag: true)), icon: QjIcons.x),
      chip(context.l10n.blogAll, q.category == null, () => _set(q.copyWith(clearCategory: true))),
      for (final cat in categories) chip(cat.name, q.category == cat.slug, () => _set(q.copyWith(category: cat.slug))),
    ];

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
          child: Text(context.l10n.blogIntro, style: context.text.bodyMedium),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            maxLength: FieldMax.search,
            onSubmitted: (v) => _set(q.copyWith(q: v)),
            decoration: InputDecoration(
              counterText: '',
              hintText: context.l10n.blogSearchHint,
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
              suffixIcon: ClearIfText(
                controller: _search,
                child: IconButton(
                  tooltip: context.l10n.jobsClearSearch,
                  onPressed: () {
                    _search.clear();
                    _set(q.copyWith(q: ''));
                  },
                  icon: const QjIcon(QjIcons.x, size: 16),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: chips.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) => chips[i],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          child: Row(
            children: [
              Expanded(child: Text(_total == null ? '' : context.l10n.blogPostCount(_total!), style: context.text.titleMedium)),
              TextButton.icon(
                onPressed: () => _pickSort(enums),
                icon: const QjIcon(QjIcons.sort, size: 16),
                label: Text(enums.label(Enums.blogSort, q.sort ?? 'newest')),
              ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(context.l10n.blogTitle),
      ),
      body: PagedList<BlogPostCard>(
        queryKey: q,
        header: header,
        load: (page) async {
          final res = await repo.list(q, page: page, size: pageSize);
          if (page == 1 && mounted) ref.read(trackerProvider).search(q.q, results: res.$2);
          if (mounted && _total != res.$2) setState(() => _total = res.$2);
          return res;
        },
        adEvery: ref.watch(appBannerProvider)?.feedEvery,
        itemBuilder: (context, post) => BlogCardTile(post),
        empty: EmptyState(
          icon: QjIcons.news,
          title: context.l10n.blogEmptyTitle,
          message: q.q?.trim().isNotEmpty ?? false ? context.l10n.blogEmptySearch(q.q!.trim()) : context.l10n.blogEmptyBody,
        ),
      ),
    );
  }
}

class BlogCardTile extends StatelessWidget {
  const BlogCardTile(this.post, {super.key, this.width});
  final BlogPostCard post;

  /// Set inside horizontal sliders.
  final double? width;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/blog/${post.slug}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: AdPhoto(post.coverUrl, vertical: 'blog'),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (post.category != null) ...[Tag(post.category!.name, tone: TagTone.brand), const SizedBox(height: 8)],
                  Text(post.title, style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                  if (post.excerpt.isNotEmpty && width == null) ...[
                    const SizedBox(height: 4),
                    Text(post.excerpt, style: context.text.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                  const SizedBox(height: 8),
                  Text(blogByline(post), style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
