import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/api/api_error.dart';
import '../../core/json.dart';
import '../account/rewards_repository.dart' show CoinRule;
import '../auth/session.dart';
import '../info/gov_notice.dart';
import '../tools/tools_repository.dart' show CategoryRef;

/// A game on cards and in lists (GameCard in shared/src/schemas/games.ts).
class GameCard {
  const GameCard({
    required this.slug,
    required this.name,
    required this.description,
    required this.emoji,
    required this.category,
    required this.difficulty,
    this.playCount = 0,
  });

  factory GameCard.fromJson(Json j) => GameCard(
    slug: j.str('slug'),
    name: j.str('name'),
    description: j.strOr('description') ?? '',
    emoji: j.strOr('emoji') ?? '',
    category: CategoryRef.fromJson(j.obj('category')!),
    difficulty: j.str('difficulty'),
    playCount: j.intOr('playCount') ?? 0,
  );

  final String slug, name, description, emoji;
  final CategoryRef category;

  /// GameDifficulty.
  final String difficulty;
  final int playCount;
}

/// GET /v1/games/:slug (GameDetail): the header the app draws; the game itself plays on the web page.
class GameDetail {
  const GameDetail({required this.card, required this.hidden, this.govSource});

  factory GameDetail.fromJson(Json j) =>
      GameDetail(card: GameCard.fromJson(j), hidden: j.strOr('status') == 'hidden', govSource: GovSource.fromJson(j.obj('govSource')));

  final GameCard card;
  final bool hidden;

  /// Official source for quizzes on government topics; null otherwise.
  final GovSource? govSource;
}

/// GET /v1/games/daily (DailyChallenge): the same game for everyone today.
class DailyGame {
  const DailyGame(this.date, this.game);
  final String date;
  final GameCard game;
}

/// GET /v1/me/games (MyGames): streak, totals and the best score in each game played.
class MyGames {
  const MyGames({required this.streak, required this.bestStreak, required this.playedToday, required this.plays, required this.best});

  factory MyGames.fromJson(Json j) {
    final streak = j.obj('streak')!;
    return MyGames(
      streak: streak.integer('current'),
      bestStreak: streak.integer('best'),
      playedToday: streak.flag('playedToday'),
      plays: j.obj('totals')?.intOr('plays') ?? 0,
      best: {for (final g in j.objs('games')) g.obj('game')!.str('slug'): g.integer('bestScore')},
    );
  }

  final int streak, bestStreak, plays;
  final bool playedToday;

  /// Best score by game slug.
  final Map<String, int> best;
}

/// Filters for GET /v1/games, named as in gameListQuery. No `engines`: the app plays every game on the web page.
class GameQuery {
  const GameQuery({this.category});
  final String? category;

  @override
  bool operator ==(Object other) => other is GameQuery && other.category == category;

  @override
  int get hashCode => category.hashCode;
}

class GamesRepository {
  GamesRepository(this._api);
  final ApiClient _api;

  Future<(List<GameCard>, int)> list(GameQuery query, {required int page, required int size}) async {
    final res = await _api.get('/v1/games', query: {'category': query.category, 'page': page, 'size': size});
    return ([for (final j in res.list) GameCard.fromJson(j as Json)], res.total);
  }

  /// Public categories that have games.
  Future<List<CategoryRef>> categories() async => [
    for (final c in (await _api.get('/v1/games/categories')).list.cast<Json>())
      if ((c.intOr('gameCount') ?? 0) > 0) CategoryRef.fromJson(c),
  ];

  /// Null on the days no game fits the daily types (a 404).
  Future<DailyGame?> daily() async {
    try {
      final j = (await _api.get('/v1/games/daily')).map;
      return DailyGame(j.str('date'), GameCard.fromJson(j.obj('game')!));
    } on ApiException catch (e) {
      if (e.code == ApiErrorCode.notFound) return null;
      rethrow;
    }
  }

  /// GET /v1/games/coin-rules: the ways to earn that are on, for everyone (no sign-in, so no usedToday).
  Future<List<CoinRule>> coinRules() async => [
    for (final j in (await _api.get('/v1/games/coin-rules')).list.cast<Json>())
      CoinRule(type: j.str('type'), coins: j.integer('coins'), dailyCap: j.integer('dailyCap'), usedToday: 0),
  ];

  Future<MyGames> mine() async => MyGames.fromJson((await _api.get('/v1/me/games')).map);

  /// [lang] 'hi' asks for the game's Hindi copy when it has one; other values are not sent (English).
  Future<GameDetail> detail(String slug, {String? lang}) async =>
      GameDetail.fromJson((await _api.get('/v1/games/${Uri.encodeComponent(slug)}', query: {'lang': lang == 'hi' ? lang : null})).map);
}

final gamesRepositoryProvider = Provider<GamesRepository>((ref) => GamesRepository(ref.watch(apiProvider)));

final gameCategoriesProvider = FutureProvider.autoDispose<List<CategoryRef>>((ref) => ref.watch(gamesRepositoryProvider).categories());

final dailyGameProvider = FutureProvider.autoDispose<DailyGame?>((ref) => ref.watch(gamesRepositoryProvider).daily());

/// Coin rules by CoinEarnType. Callers read `.value`, so a failed call shows nothing rather than an error.
final gameCoinRulesProvider = FutureProvider.autoDispose<Map<String, CoinRule>>(
  (ref) async => {for (final r in await ref.watch(gamesRepositoryProvider).coinRules()) r.type: r},
);

/// Null when signed out: a visitor's bests stay on the web page's device storage.
final myGamesProvider = FutureProvider.autoDispose<MyGames?>((ref) async {
  if (ref.watch(sessionProvider).value == null) return null;
  return ref.watch(gamesRepositoryProvider).mine();
});

final gameProvider = FutureProvider.autoDispose.family<GameDetail, ({String slug, String lang})>(
  (ref, key) => ref.watch(gamesRepositoryProvider).detail(key.slug, lang: key.lang),
);
