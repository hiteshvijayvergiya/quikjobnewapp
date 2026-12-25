import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/rewards_repository.dart';
import '../auth/session.dart';
import '../info/gov_notice.dart';
import '../tools/site_art.dart';
import '../tools/site_page.dart';
import '../tools/tool_screen.dart' show NotFoundState, isNotFound;
import 'games_repository.dart';

/// One game, on the web's path `/games/<slug>`. The header is native; "Play" opens the web game page
/// (`<site_url>/games/<slug>`) in an in-app browser tab, where the React game engine runs.
///
/// The app sends no `game_play` event and saves no score: the web page in the browser tab does both.
class GameScreen extends ConsumerWidget {
  const GameScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // the API has a Hindi copy of some games (?lang=hi); any other language gets English
    final key = (slug: slug, lang: Localizations.localeOf(context).languageCode);
    final game = ref.watch(gameProvider(key));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/games'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(game.value?.card.name ?? context.l10n.gamesGame),
      ),
      body: switch (game) {
        AsyncError(:final error) when isNotFound(error) => NotFoundState(backPath: '/games', backLabel: context.l10n.gamesSeeAll),
        _ => AsyncBody(value: game, onRetry: () => ref.invalidate(gameProvider(key)), data: (g) => _Body(g)),
      },
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.d);
  final GameDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final g = d.card;
    final best = ref.watch(myGamesProvider).value?.best[g.slug];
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
                    SiteArt(kind: 'games', slug: g.slug, size: 56, fallback: ExcludeSemantics(child: Text(g.emoji, style: const TextStyle(fontSize: 40)))),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Semantics(header: true, child: Text(g.name, style: context.text.headlineSmall)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    InkWell(
                      onTap: () => context.push('/games/c/${Uri.encodeComponent(g.category.slug)}'),
                      child: Tag(g.category.name, tone: TagTone.brand),
                    ),
                    Tag(ref.watch(enumsProvider).label(Enums.gameDifficulty, g.difficulty)),
                    if (best != null) Tag(context.l10n.gamesYourBest(Fmt.grouped(best)), icon: QjIcons.trophy, tone: TagTone.good),
                  ],
                ),
                const SizedBox(height: 12),
                Text(g.description, style: context.text.bodyMedium?.copyWith(color: c.ink2)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (d.hidden)
          EmptyState(icon: QjIcons.lock, title: context.l10n.gamesNotAvailable, message: context.l10n.gamesTryAnother)
        else ...[
          FilledButton.icon(
            onPressed: () => openSitePage(context, ref, ['games', g.slug]),
            icon: const QjIcon(QjIcons.play, size: 18, color: QjTokensLight.onSky),
            label: Text(context.l10n.gamesPlay),
          ),
          const SizedBox(height: 8),
          Text(context.l10n.gamesOpensInTab, style: context.text.bodySmall, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _share(context, ref, g),
            icon: const QjIcon(QjIcons.wa, size: 18),
            label: Text(context.l10n.gamesShare),
          ),
        ],
        if (d.govSource case final src?) ...[const SizedBox(height: 16), GovNotice(src)],
        if (!d.hidden) const BannerSlot('game_page', top: 24),
      ],
    );
  }
}

/// WhatsApp with the game's web link. A signed-in player's invite code rides on it (?s=), like the invite link,
/// so real visits from it earn share coins (POST /v1/share-visits on the web page).
Future<void> _share(BuildContext context, WidgetRef ref, GameCard g) async {
  final l = context.l10n;
  final site = ref.read(settingsProvider).siteName;
  String? code;
  if (ref.read(sessionProvider).value != null) {
    try {
      code = (await ref.read(rewardsRepositoryProvider).invite()).code;
    } catch (_) {
      // the link still works without the code; it just earns nothing
    }
  }
  final link = sitePageUri(ref.read(siteUrlProvider), ['games', g.slug], query: code == null ? null : {'s': code});
  if (link == null) {
    if (context.mounted) showMessage(context, l.toolsCouldNotOpenPage);
    return;
  }
  final text = l.gamesShareText(g.name, site, '$link');
  final opened = await launchUrl(Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}'), mode: LaunchMode.externalApplication);
  if (!opened && context.mounted) showMessage(context, l.accCouldNotOpen);
}
