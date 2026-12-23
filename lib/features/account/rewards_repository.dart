import 'dart:convert';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../l10n/l10n.dart';
import '../ads/my_ads_repository.dart';

/// One way to earn that is on, with how often it paid today (CoinRuleToday in shared/src/schemas/coins.ts).
class CoinRule {
  const CoinRule({required this.type, required this.coins, required this.dailyCap, required this.usedToday});

  factory CoinRule.fromJson(Json j) =>
      CoinRule(type: j.str('type'), coins: j.integer('coins'), dailyCap: j.integer('dailyCap'), usedToday: j.integer('usedToday'));

  /// CoinEarnType.
  final String type;
  final int coins, dailyCap, usedToday;

  int get leftToday => dailyCap - usedToday;
}

/// GET /v1/me/coins (CoinWallet).
class CoinWallet {
  const CoinWallet({
    required this.balance,
    required this.lifetimeEarned,
    required this.paused,
    required this.streakDays,
    required this.checkedInToday,
    required this.streakLength,
    required this.streakBonus,
    required this.rules,
    required this.expiryDays,
  });

  factory CoinWallet.fromJson(Json j) {
    final streak = j.obj('streak')!;
    return CoinWallet(
      balance: j.integer('balance'),
      lifetimeEarned: j.integer('lifetimeEarned'),
      paused: j.flag('paused'),
      streakDays: streak.integer('days'),
      checkedInToday: streak.flag('checkedInToday'),
      streakLength: streak.integer('length'),
      streakBonus: streak.integer('bonus'),
      rules: [for (final r in j.objs('rules')) CoinRule.fromJson(r)],
      expiryDays: j.integer('expiryDays'),
    );
  }

  final int balance, lifetimeEarned, streakDays, streakLength, streakBonus, expiryDays;
  final bool paused, checkedInToday;
  final List<CoinRule> rules;

  CoinRule? get checkinRule => rules.where((r) => r.type == 'daily_checkin').firstOrNull;
}

/// The day boxes of the streak (streakDays on the web): the days done in the current run; the last box is the bonus day.
List<bool> streakBoxes(int days, int length) {
  if (length <= 0) return const [];
  final done = days > 0 && days % length == 0 ? length : days % length;
  return List.generate(length, (i) => i < done);
}

/// A history row (CoinEntry). [amount] is negative when coins were taken back or expired.
class CoinEntry {
  const CoinEntry({required this.id, required this.kind, required this.amount, this.type, this.note, this.createdAt});

  factory CoinEntry.fromJson(Json j) => CoinEntry(
    id: j.integer('id'),
    kind: j.str('kind'),
    type: j.strOr('type'),
    amount: j.integer('amount'),
    note: j.strOr('note'),
    createdAt: j.time('createdAt'),
  );

  final int id, amount;

  /// CoinEntryKind (earn, adjust, expire, spend) and CoinEarnType.
  final String kind;
  final String? type, note;
  final DateTime? createdAt;
}

/// POST /v1/me/coins/checkin. [result] is CoinEarnResult: paid, duplicate, off, capped, paused or zero.
class CheckinResult {
  const CheckinResult({required this.result, required this.coins, required this.balance});

  factory CheckinResult.fromJson(Json j) => CheckinResult(result: j.str('result'), coins: j.integer('coins'), balance: j.integer('balance'));

  final String result;
  final int coins, balance;

  /// What to tell the person, in the web's words.
  String get message => switch (result) {
    'paid' => appL10n.accCheckinPaid(coins),
    'paused' => appL10n.accEarningPaused,
    'duplicate' => appL10n.accCheckinDuplicate,
    _ => appL10n.accCheckinNothing,
  };
}

/// A friend who joined with the invite link (MyInvite): first name only.
class MyInvite {
  const MyInvite({required this.name, required this.status, this.reason, this.createdAt});

  factory MyInvite.fromJson(Json j) =>
      MyInvite(name: j.str('name'), status: j.str('status'), reason: j.strOr('reason'), createdAt: j.time('createdAt'));

  final String name;

  /// InviteStatus and InviteRejectReason.
  final String status;
  final String? reason;
  final DateTime? createdAt;
}

/// GET /v1/me/invite (InviteSummary). [path] is on the website, like /r/AB12CD34.
class InviteSummary {
  const InviteSummary({required this.code, required this.path, required this.coins, required this.windowDays, required this.invites});

  factory InviteSummary.fromJson(Json j) => InviteSummary(
    code: j.str('code'),
    path: j.str('path'),
    coins: j.integer('coins'),
    windowDays: j.integer('windowDays'),
    invites: [for (final i in j.objs('invites')) MyInvite.fromJson(i)],
  );

  final String code, path;
  final int coins, windowDays;
  final List<MyInvite> invites;
}

/// A pack in the coin shop (CoinPack): [price] coins unlock [perk] (CoinPerk: listing_boost or ad_free) for [days].
class CoinPack {
  const CoinPack({required this.id, required this.perk, required this.name, required this.description, required this.days, required this.price});

  factory CoinPack.fromJson(Json j) => CoinPack(
    id: j.integer('id'),
    perk: j.str('perk'),
    name: j.str('name'),
    description: j.str('description'),
    days: j.integer('days'),
    price: j.integer('price'),
  );

  final int id, days, price;
  final String perk, name, description;

  bool get boost => perk == 'listing_boost';
}

/// One of the person's ads that is boosted, and until when.
class PerkBoost {
  const PerkBoost({required this.listingId, required this.title, required this.until});
  final int listingId;
  final String title;
  final DateTime until;
}

/// GET /v1/me/perks (MyPerks): what coins have unlocked and until when.
class MyPerks {
  const MyPerks({this.adFreeUntil, this.boosts = const []});

  factory MyPerks.fromJson(Json j) => MyPerks(
    adFreeUntil: j.time('adFreeUntil'),
    boosts: [for (final b in j.objs('boosts')) PerkBoost(listingId: b.integer('listingId'), title: b.str('title'), until: b.time('until')!)],
  );

  final DateTime? adFreeUntil;
  final List<PerkBoost> boosts;

  DateTime? boostUntil(int listingId) => boosts.where((b) => b.listingId == listingId).firstOrNull?.until;
}

/// A fresh key for one purchase attempt: sending the same attempt again with it spends once.
String newBuyKey([Random? random]) {
  final r = random ?? Random.secure();
  return base64Url.encode([for (var i = 0; i < 16; i++) r.nextInt(256)]).replaceAll('=', '');
}

/// Coins and rewards (api routes/coins.ts). The server decides every coin; the app only asks and shows.
class RewardsRepository {
  RewardsRepository(this._api);
  final ApiClient _api;

  Future<CoinWallet> wallet() async => CoinWallet.fromJson((await _api.get('/v1/me/coins')).map);

  /// Newest first; the page size is the API's default.
  Future<(List<CoinEntry>, int)> history(int page) async {
    final res = await _api.get('/v1/me/coins/history', query: {'page': page});
    return ([for (final e in res.list) CoinEntry.fromJson(e as Json)], res.total);
  }

  Future<CheckinResult> checkin() async => CheckinResult.fromJson((await _api.post('/v1/me/coins/checkin')).map);

  Future<InviteSummary> invite() async => InviteSummary.fromJson((await _api.get('/v1/me/invite')).map);

  /// The packs that are on, in the order staff set.
  Future<List<CoinPack>> packs() async => [for (final p in (await _api.get('/v1/me/coins/packs')).list) CoinPack.fromJson(p as Json)];

  Future<MyPerks> perks() async => MyPerks.fromJson((await _api.get('/v1/me/perks')).map);

  /// Spends the pack's price; a boost names one of the person's own live ads. Returns the new balance and perks.
  Future<(int, MyPerks)> buy(int packId, {required String key, int? listingId}) async {
    final j = (await _api.post('/v1/me/coins/packs/$packId/buy', {'key': key, 'listingId': ?listingId})).map;
    return (j.integer('balance'), MyPerks.fromJson(j.obj('perks')!));
  }
}

final rewardsRepositoryProvider = Provider<RewardsRepository>((ref) => RewardsRepository(ref.watch(apiProvider)));

final walletProvider = FutureProvider.autoDispose<CoinWallet>((ref) => ref.watch(rewardsRepositoryProvider).wallet());

final coinPacksProvider = FutureProvider.autoDispose<List<CoinPack>>((ref) => ref.watch(rewardsRepositoryProvider).packs());

final perksProvider = FutureProvider.autoDispose<MyPerks>((ref) => ref.watch(rewardsRepositoryProvider).perks());

/// The person's live ads, the only ones a boost can go on.
// shortcut: first page only (listingsPageSize ads); add paging to the picker if sellers keep more live ads than that.
final liveAdsProvider = FutureProvider.autoDispose<List<SellerAd>>((ref) async {
  final size = ref.watch(settingsProvider).listingsPageSize;
  return (await ref.watch(myAdsRepositoryProvider).list(status: 'active', page: 1, size: size)).rows;
});

final inviteProvider = FutureProvider.autoDispose<InviteSummary>((ref) => ref.watch(rewardsRepositoryProvider).invite());

/// "+20" or "−5" with a real minus sign, grouped like the web (en-IN).
String signedCoins(int n) => '${n > 0 ? '+' : '−'}${Fmt.grouped(n.abs())}';
