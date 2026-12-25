import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/rewards_repository.dart';
import '../auth/session.dart';
import '../tools/site_art.dart';
import '../tools/site_page.dart';
import '../tools/tools_screen.dart' show CategoryChips;
import 'games_repository.dart';

/// Games (prototype #/games, web `/games` and `/games/c/<category>`): today's challenge, my streak, coins and best
/// scores when signed in, category chips and every game. The games themselves play on the web page, in an in-app
/// browser tab.
class GamesScreen extends ConsumerStatefulWidget {
  const GamesScreen({super.key, this.category});
  final String? category;

  @override
  ConsumerState<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends ConsumerState<GamesScreen> {
  late var _query = GameQuery(category: widget.category);

  @override
  Widget build(BuildContext context) {
    final pageSize = ref.watch(settingsProvider).gamesPageSize;
    final repo = ref.watch(gamesRepositoryProvider);
    final categories = ref.watch(gameCategoriesProvider).value ?? const [];
    final daily = _query.category == null ? ref.watch(dailyGameProvider).value : null;
    final signedIn = ref.watch(sessionProvider).value != null;
    final best = ref.watch(myGamesProvider).value?.best ?? const {};
    final rules = ref.watch(gameCoinRulesProvider).value ?? const {};

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(context.l10n.gamesTitle, line: context.l10n.gamesIntro),
        Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), child: signedIn ? const _MyStats() : const _GuestBanner()),
        if (rules.keys.any((t) => t.startsWith('game_'))) Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), child: EarnCoinsCard(rules)),
        if (daily != null) Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), child: _DailyCard(daily)),
        CategoryChips(
          categories: categories,
          selected: _query.category,
          onSelect: (slug) => setState(() => _query = GameQuery(category: slug)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Text(context.l10n.gamesAll, style: context.text.titleMedium),
        ),
      ],
    );

    return ListPage(
      title: context.l10n.gamesTitle,
      back: '/',
      body: PagedList<GameCard>(
        queryKey: _query,
        header: header,
        load: (page) => repo.list(_query, page: page, size: pageSize),
        adPlace: 'games_hub',
        adEvery: ref.watch(feedEveryProvider('games_hub')),
        itemBuilder: (context, game) => GameTile(game, best: best[game.slug], coins: rules['game_play']?.coins),
        empty: EmptyState(icon: QjIcons.game, title: context.l10n.gamesEmptyTitle, message: context.l10n.gamesEmptyBody),
      ),
    );
  }
}

/// Signed in: coins (GET /v1/me/coins), streak and plays (GET /v1/me/games).
class _MyStats extends ConsumerWidget {
  const _MyStats();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final coins = ref.watch(walletProvider).value?.balance;
    final mine = ref.watch(myGamesProvider).value;
    Widget stat(String icon, String value, String label, {VoidCallback? onTap}) => Expanded(
      child: Semantics(
        button: onTap != null,
        label: '$label: $value',
        excludeSemantics: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                QjIcon(icon, size: 20, color: c.cobalt),
                const SizedBox(height: 4),
                Text(value, style: context.text.headlineSmall),
                Text(label, textAlign: TextAlign.center, style: context.text.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                stat(QjIcons.coin, coins == null ? '–' : Fmt.grouped(coins), context.l10n.gamesCoins, onTap: () => context.push('/account/rewards')),
                stat(QjIcons.flame, mine == null ? '–' : '${mine.streak}', context.l10n.gamesDayStreak),
                stat(QjIcons.trophy, mine == null ? '–' : '${mine.bestStreak}', context.l10n.gamesBestStreak),
                stat(QjIcons.game, mine == null ? '–' : Fmt.grouped(mine.plays), context.l10n.gamesPlays),
              ],
            ),
            if (mine != null && mine.streak > 0 && !mine.playedToday)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(context.l10n.gamesPlayToday, textAlign: TextAlign.center, style: context.text.bodySmall),
              ),
          ],
        ),
      ),
    );
  }
}

class _GuestBanner extends StatelessWidget {
  const _GuestBanner();

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          const QjIcon(QjIcons.lock, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(context.l10n.gamesGuestPitch, style: context.text.bodyMedium)),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () => context.push(Uri(path: '/auth/login', queryParameters: {'from': '/games'}).toString()),
            child: Text(context.l10n.commonLogIn),
          ),
        ],
      ),
    ),
  );
}

/// What games pay (GET /v1/games/coin-rules) and where coins go. Coins only unlock in-app extras, never money.
class EarnCoinsCard extends StatelessWidget {
  const EarnCoinsCard(this.rules, {super.key});

  /// By CoinEarnType; only the rules that are on.
  final Map<String, CoinRule> rules;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final l = context.l10n;
    final play = rules['game_play'], win = rules['game_win'];
    Widget line(String text) => Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: QjIcon(QjIcons.check, size: 14, color: c.cobalt),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 8, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                QjIcon(QjIcons.coin, size: 20, color: c.cobalt),
                const SizedBox(width: 8),
                Expanded(child: Text(l.gamesEarnTitle, style: context.text.titleMedium)),
              ],
            ),
            if (play != null) line(l.gamesEarnPlay(Fmt.grouped(play.coins), Fmt.grouped(play.dailyCap))),
            if (win != null) line(l.gamesEarnWin(Fmt.grouped(win.coins))),
            if (rules.containsKey('game_badge')) line(l.gamesEarnBadge),
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 8, end: 8),
              child: Text(l.gamesEarnSpend, style: context.text.bodySmall?.copyWith(color: c.ink3)),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(onPressed: () => context.push('/account/rewards?tab=shop'), child: Text(l.gamesEarnShop)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Today's challenge: opens the web's daily game (`/games/<slug>?daily=<date>`, the web's dailyPath).
class _DailyCard extends ConsumerWidget {
  const _DailyCard(this.daily);
  final DailyGame daily;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final g = daily.game;
    return TapCard(
      color: c.cobalt100,
      onTap: () => openSitePage(context, ref, ['games', g.slug], query: {'daily': daily.date}),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            SiteArt(kind: 'games', slug: g.slug, size: 52, fallback: Text(g.emoji, style: const TextStyle(fontSize: 36))),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.gamesDaily(daily.date), style: context.text.labelMedium?.copyWith(color: c.cobalt)),
                  const SizedBox(height: 2),
                  Text(g.name, style: context.text.titleMedium),
                  Text(g.description, style: context.text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const SizedBox(width: 8),
            QjIcon(QjIcons.play, size: 22, color: c.cobalt),
          ],
        ),
      ),
    );
  }
}

class GameTile extends ConsumerWidget {
  const GameTile(this.game, {super.key, this.best, this.coins});
  final GameCard game;

  /// My best score in it, when signed in and played.
  final int? best;

  /// Coins a finished game pays (the game_play rule), when that rule is on.
  final int? coins;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    return TapCard(
      onTap: () => context.push('/games/${Uri.encodeComponent(game.slug)}'),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            SiteArt(
              kind: 'games',
              slug: game.slug,
              size: 48,
              fallback: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(game.emoji, style: const TextStyle(fontSize: 26))),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(game.name, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(game.description, style: context.text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Text(
                    [
                      game.category.name,
                      ref.watch(enumsProvider).label(Enums.gameDifficulty, game.difficulty),
                      if (game.playCount > 0) context.l10n.gamesPlayCount(Fmt.grouped(game.playCount)),
                    ].join(' · '),
                    style: context.text.labelSmall?.copyWith(color: c.ink3),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (best != null || coins != null) ...[
              const SizedBox(width: 8),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (coins != null) Tag(context.l10n.gamesCoinChip(Fmt.grouped(coins!)), icon: QjIcons.coin, tone: TagTone.brand),
                  if (best != null && coins != null) const SizedBox(height: 6),
                  if (best != null) Tag(context.l10n.gamesBest(Fmt.grouped(best!)), icon: QjIcons.trophy, tone: TagTone.good),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
