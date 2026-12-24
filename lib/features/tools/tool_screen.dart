import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/banner_ads.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'site_page.dart';
import 'tools_repository.dart';
import 'tools_screen.dart' show hexColor;

/// The API does not know this slug: a 404, or a 422 for a path that cannot be a slug at all.
bool isNotFound(Object error) => error is ApiException && (error.code == ApiErrorCode.notFound || error.code == ApiErrorCode.validation);

/// "Not found" for a game that does not exist.
class NotFoundState extends StatelessWidget {
  const NotFoundState({super.key, required this.backPath, required this.backLabel});
  final String backPath, backLabel;

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: QjIcons.search,
    title: context.l10n.commonPageNotFound,
    message: context.l10n.commonPageNotFoundBody,
    action: FilledButton(onPressed: () => context.go(backPath), child: Text(backLabel)),
  );
}

/// One free tool, on the web's path `/<slug>`. The header is native; the tool itself is a React widget on the web,
/// so "Open tool" shows `<site_url>/<slug>` in an in-app browser tab instead of drawing it again here.
///
/// The app sends no `tool_use` event: the web page in the browser tab sends it when the tool is used,
/// so sending one here would count every use twice.
class ToolScreen extends ConsumerWidget {
  const ToolScreen({super.key, required this.slug, this.query});
  final String slug;

  /// Only for a root page that is no tool: it goes on to the website with it.
  final Map<String, String>? query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tool = ref.watch(toolProvider(slug));
    // no tool: one of the website's own root pages, like /jobs-in-pune from a search engine
    if (tool case AsyncError(:final error) when isNotFound(error)) return WebPageScreen(slug, query: query);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/tools'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(tool.value?.card.name ?? context.l10n.toolsTool),
      ),
      body: AsyncBody(value: tool, onRetry: () => ref.invalidate(toolProvider(slug)), data: (t) => _Body(t)),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.t);
  final ToolDetail t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final color = hexColor(t.card.color) ?? c.cobalt;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(14)),
                      child: Center(child: QjIcon(QjIcons.tools, size: 24, color: color)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Semantics(header: true, child: Text(t.card.name, style: context.text.headlineSmall)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () => context.push('/tools/c/${Uri.encodeComponent(t.card.category.slug)}'),
                  child: Tag(t.card.category.name, tone: TagTone.brand),
                ),
                const SizedBox(height: 12),
                Text(t.lede.isNotEmpty ? t.lede : t.card.description, style: context.text.bodyMedium?.copyWith(color: c.ink2)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (t.hidden)
          EmptyState(icon: QjIcons.lock, title: context.l10n.toolsNotAvailable, message: context.l10n.toolsNotAvailableBody)
        else ...[
          FilledButton.icon(
            onPressed: () => openSitePage(context, ref, [t.card.slug]),
            icon: const QjIcon(QjIcons.ext, size: 18, color: QjTokensLight.onSky),
            label: Text(context.l10n.toolsOpen),
          ),
          const SizedBox(height: 8),
          Text(context.l10n.gamesOpensInTab, style: context.text.bodySmall, textAlign: TextAlign.center),
          const BannerSlot('tool_bottom', top: 24),
        ],
      ],
    );
  }
}
