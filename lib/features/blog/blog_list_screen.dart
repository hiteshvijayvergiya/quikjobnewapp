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
import '../auth/session.dart';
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

    Widget chip(String label, bool on, VoidCallback tap, {String? icon}) => PickChip(label, on: on, onTap: tap, icon: icon);

    final chips = [
      if (q.tag != null) chip('#${q.tag}', true, () => _set(q.copyWith(clearTag: true)), icon: QjIcons.x),
      chip(context.l10n.blogAll, q.category == null, () => _set(q.copyWith(clearCategory: true))),
      for (final cat in categories) chip(cat.name, q.category == cat.slug, () => _set(q.copyWith(category: cat.slug))),
    ];

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(context.l10n.blogTitle, line: context.l10n.blogIntro),
        SearchBox(
          controller: _search,
          hint: context.l10n.blogSearchHint,
          maxLength: FieldMax.search,
          clearTooltip: context.l10n.jobsClearSearch,
          onSubmitted: (v) => _set(q.copyWith(q: v)),
          onClear: () => _set(q.copyWith(q: '')),
        ),
        ChipRow(children: chips),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(_total == null ? '' : Fmt.counted(_total!, context.l10n.blogPostCount), style: context.text.titleMedium),
              ),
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

    final signedIn = ref.watch(sessionProvider).value != null;
    return ListPage(
      title: context.l10n.blogTitle,
      back: '/',
      actions: [
        if (signedIn) ...[
          IconButton(
            tooltip: context.l10n.blogSavedPosts,
            onPressed: () => context.push('/account/saved-posts'),
            icon: const QjIcon(QjIcons.bookmark, size: 20),
          ),
          IconButton(
            tooltip: context.l10n.blogMyPosts,
            onPressed: () => context.push('/account/blog-posts'),
            icon: const QjIcon(QjIcons.edit, size: 20),
          ),
        ],
      ],
      body: PagedList<BlogPostCard>(
        queryKey: q,
        header: header,
        load: (page) async {
          final res = await repo.list(q, page: page, size: pageSize);
          if (page == 1 && mounted) ref.read(trackerProvider).search(q.q, section: 'blog', results: res.$2);
          if (mounted && _total != res.$2) setState(() => _total = res.$2);
          return res;
        },
        adPlace: 'blog_list',
        adEvery: ref.watch(feedEveryProvider('blog_list')),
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
  const BlogCardTile(this.post, {super.key, this.width, this.onTap});
  final BlogPostCard post;

  /// Instead of opening the post, e.g. to reload a list when the reader comes back.
  final VoidCallback? onTap;

  /// Set inside horizontal sliders.
  final double? width;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap ?? () => context.push('/blog/${post.slug}'),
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
