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
import '../games/games_repository.dart';
import 'tools_repository.dart';

/// A #rrggbb colour from the API, or null when it is not one.
Color? hexColor(String? hex) {
  final v = hex != null && RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(hex) ? int.parse(hex.substring(1), radix: 16) : null;
  return v == null ? null : Color(0xFF000000 | v);
}

/// Category chips for the tools and games lists: "All" first, then each category.
class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key, required this.categories, required this.selected, required this.onSelect});
  final List<CategoryRef> categories;
  final String? selected;
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    Widget chip(String label, String? slug) {
      final on = selected == slug;
      return FilterChip(
        label: Text(label),
        selected: on,
        onSelected: (_) => onSelect(slug),
        labelStyle: TextStyle(color: on ? QjTokensLight.onSky : c.ink2, fontWeight: FontWeight.w600),
      );
    }

    final chips = [chip(context.l10n.toolsAllChip, null), for (final cat in categories) chip(cat.name, cat.slug)];
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }
}

/// Free tools (prototype #/tools, web `/tools` and `/tools/c/<category>`): search, category chips, the most used
/// tools and every tool, page by page. A tool opens its own screen at `/<slug>`, the same path as the web.
class ToolsScreen extends ConsumerStatefulWidget {
  const ToolsScreen({super.key, this.initialQuery, this.category});
  final String? initialQuery, category;

  @override
  ConsumerState<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends ConsumerState<ToolsScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late var _query = ToolQuery(q: widget.initialQuery, category: widget.category);
  int? _total;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(ToolQuery q) => setState(() {
    _query = q;
    _total = null;
  });

  @override
  Widget build(BuildContext context) {
    final pageSize = ref.watch(settingsProvider).toolsPageSize;
    final repo = ref.watch(toolsRepositoryProvider);
    final categories = ref.watch(toolCategoriesProvider).value ?? const [];
    final q = _query;
    final front = q.term == null && q.category == null;
    final popular = front ? ref.watch(popularToolsProvider).value ?? const [] : const <ToolCard>[];
    final gamesPay = front && ref.watch(gameCoinRulesProvider).value?['game_play'] != null;

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
          child: Text(context.l10n.toolsIntro, style: context.text.bodyMedium),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            maxLength: FieldMax.search,
            onSubmitted: (v) => _set(ToolQuery(q: v, category: q.category)),
            decoration: InputDecoration(
              counterText: '',
              hintText: context.l10n.toolsSearchHint,
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
              suffixIcon: ClearIfText(
                controller: _search,
                child: IconButton(
                  tooltip: context.l10n.jobsClearSearch,
                  onPressed: () {
                    _search.clear();
                    _set(ToolQuery(category: q.category));
                  },
                  icon: const QjIcon(QjIcons.x, size: 16),
                ),
              ),
            ),
          ),
        ),
        CategoryChips(
          categories: categories,
          selected: q.category,
          onSelect: (slug) => _set(ToolQuery(q: q.q, category: slug)),
        ),
        if (popular.isNotEmpty) ...[
          const SizedBox(height: 8),
          SectionHeader(context.l10n.toolsMostUsed),
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: popular.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) => ToolTile(popular[i], width: 220),
            ),
          ),
        ],
        if (front)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _GamesBreakCard(earn: gamesPay),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Text(switch ((q.term, _total)) {
            (final term?, null) => context.l10n.toolsResultsFor(term),
            (final term?, final total?) => context.l10n.toolsResultsForCount(term, total),
            (null, null) => context.l10n.toolsAll,
            (null, final total?) => context.l10n.toolsAllCount(total),
          }, style: context.text.titleMedium),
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
        title: Text(context.l10n.toolsTitle),
      ),
      body: PagedList<ToolCard>(
        queryKey: q,
        header: header,
        load: (page) async {
          final res = await repo.list(q, page: page, size: pageSize);
          if (page == 1 && mounted) ref.read(trackerProvider).search(q.term, category: q.category, results: res.$2);
          if (mounted && _total != res.$2) setState(() => _total = res.$2);
          return res;
        },
        adEvery: ref.watch(appBannerProvider)?.feedEvery,
        itemBuilder: (context, tool) => ToolTile(tool),
        empty: EmptyState(
          icon: QjIcons.tools,
          title: context.l10n.toolsEmptyTitle,
          message: q.term != null ? context.l10n.toolsEmptySearch(q.term!) : context.l10n.toolsEmptyBody,
        ),
      ),
    );
  }
}

/// A gentle nudge to the games. Tools pay no coins; only the games do, and only when that rule is on.
class _GamesBreakCard extends StatelessWidget {
  const _GamesBreakCard({required this.earn});
  final bool earn;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/games'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: c.cobalt50, borderRadius: BorderRadius.circular(12)),
                child: Center(child: QjIcon(QjIcons.game, size: 20, color: c.cobalt)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(earn ? context.l10n.toolsBreakTitleEarn : context.l10n.toolsBreakTitle, style: context.text.titleSmall),
                    const SizedBox(height: 2),
                    Text(context.l10n.toolsBreakBody, style: context.text.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              QjIcon(QjIcons.arrowR, size: 18, color: c.cobalt),
            ],
          ),
        ),
      ),
    );
  }
}

class ToolTile extends ConsumerWidget {
  const ToolTile(this.tool, {super.key, this.width});
  final ToolCard tool;

  /// Set inside horizontal rows.
  final double? width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final color = hexColor(tool.color) ?? c.cobalt;
    return SizedBox(
      width: width,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push('/${Uri.encodeComponent(tool.slug)}'),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                  child: Center(child: QjIcon(QjIcons.tools, size: 20, color: color)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tool.name, style: context.text.titleSmall, maxLines: width == null ? 2 : 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(tool.description, style: context.text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 6),
                      Text(
                        [
                          tool.category.name,
                          if (tool.badge != null) ref.watch(enumsProvider).label(Enums.toolBadge, tool.badge),
                          if (tool.useCount > 0) context.l10n.toolsUseCount(Fmt.grouped(tool.useCount)),
                        ].join(' · '),
                        style: context.text.labelSmall?.copyWith(color: c.ink3),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
