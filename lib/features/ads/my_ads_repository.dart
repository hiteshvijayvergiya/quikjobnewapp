import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/config/enums.dart';
import '../../core/json.dart';
import '../local_jobs/my_local_jobs_repository.dart' show daysLeft;
import 'ads_repository.dart';

/// A category of a marketplace vertical (GET /v1/catalog/categories?vertical=). Ads go only on leaves.
class AdCategory {
  const AdCategory({required this.id, required this.name, this.children = const []});

  factory AdCategory.fromJson(Json j) =>
      AdCategory(id: j.integer('id'), name: j.str('name'), children: [for (final c in j.objs('children')) AdCategory.fromJson(c)]);

  final int id;
  final String name;
  final List<AdCategory> children;

  bool get leaf => children.isEmpty;
}

/// The categories from the top of [tree] down to [id], or [] when it is not there (hidden since). trailTo on the web.
List<AdCategory> trailTo(List<AdCategory> tree, int id) {
  for (final n in tree) {
    if (n.id == id) return [n];
    final below = trailTo(n.children, id);
    if (below.isNotEmpty) return [n, ...below];
  }
  return const [];
}

/// One photo of the seller's ad.
class AdPhotoRef {
  const AdPhotoRef(this.mediaId, this.url);
  final String mediaId;
  final String? url;
}

/// The seller's own ad: a row of GET /v1/me/listings, or the full SellerListing of GET /v1/me/listings/:id,
/// which also carries what the edit form needs.
class SellerAd {
  const SellerAd({
    required this.card,
    required this.status,
    this.description = '',
    this.attributes = const {},
    this.photos = const [],
    this.categoryId,
    this.cityId,
    this.localityId,
    this.expiresAt,
    this.createdAt,
    this.viewsCount = 0,
    this.chatsCount = 0,
    this.savesCount = 0,
    this.rejectReason,
    this.statusNote,
    this.canRenew,
  });

  factory SellerAd.fromJson(Json j) => SellerAd(
    card: ListingCard.fromJson(j),
    status: j.str('status'),
    description: j.strOr('description') ?? '',
    attributes: j.obj('attributes') ?? const {},
    photos: [for (final p in j.objs('photos')) AdPhotoRef(p.str('mediaId'), p.strOr('url'))],
    categoryId: j.intOr('categoryId'),
    cityId: j.intOr('cityId'),
    localityId: j.intOr('localityId'),
    expiresAt: j.time('expiresAt'),
    createdAt: j.time('createdAt'),
    viewsCount: j.intOr('viewsCount') ?? 0,
    chatsCount: j.intOr('chatsCount') ?? 0,
    savesCount: j.intOr('savesCount') ?? 0,
    rejectReason: j.strOr('rejectReason'),
    statusNote: j.strOr('statusNote'),
    canRenew: j['canRenew'] as bool?,
  );

  final ListingCard card;

  /// ListingStatus; rows count an ad past its end date as expired, as the tabs do.
  final String status;
  final String description;
  final Json attributes;
  final List<AdPhotoRef> photos;

  /// Only on the full ad, for the edit form.
  final int? categoryId, cityId, localityId;
  final DateTime? expiresAt, createdAt;
  final int viewsCount, chatsCount, savesCount;

  /// ListingRejectReason, for rejected and removed ads.
  final String? rejectReason, statusNote;

  /// From the API on the full ad; rows leave it to [sellerSteps].
  final bool? canRenew;

  int get id => card.id;
}

class MyAdsPage {
  const MyAdsPage(this.rows, this.total, this.statusCounts);
  final List<SellerAd> rows;
  final int total;

  /// Ads per ListingStatus, for the tabs.
  final Map<String, int> statusCounts;
}

/// Seller actions: POST /v1/me/listings/:id/(action), DELETE for delete (SellerAction in the API).
enum SellerAction { submit, pause, resume, sold, renew, delete }

/// The seller's side of ads (api routes/listings.ts "sellers"), the category trees the form needs, and saved ads.
class MyAdsRepository {
  MyAdsRepository(this._api);
  final ApiClient _api;

  /// Each vertical's tree; a vertical with no live categories cannot take an ad, so it is left out (as on the web).
  Future<Map<String, List<AdCategory>>> trees(List<String> verticals) async {
    final lists = await Future.wait([
      for (final v in verticals)
        _api.get('/v1/catalog/categories', query: {'vertical': v}).then((r) => [for (final n in r.list) AdCategory.fromJson(n as Json)]),
    ]);
    return {
      for (final (i, v) in verticals.indexed)
        if (lists[i].isNotEmpty) v: lists[i],
    };
  }

  Future<MyAdsPage> list({String? status, required int page, required int size}) async {
    final res = await _api.get('/v1/me/listings', query: {'status': status, 'page': page, 'size': size});
    final counts = (res.meta?['statusCounts'] as Json?) ?? const {};
    return MyAdsPage(
      [for (final j in res.list) SellerAd.fromJson(j as Json)],
      res.total,
      {for (final e in counts.entries) e.key: (e.value as num).toInt()},
    );
  }

  Future<SellerAd> get(int id) async => SellerAd.fromJson((await _api.get('/v1/me/listings/$id')).map);

  /// A new ad; `submit: true` in [body] sends it at once (live or in review), else it stays a draft.
  Future<SellerAd> create(Json body) async => SellerAd.fromJson((await _api.post('/v1/me/listings', body)).map);

  Future<SellerAd> update(int id, Json change) async => SellerAd.fromJson((await _api.patch('/v1/me/listings/$id', change)).map);

  /// The ad after the change; null after a delete. [soldWhere] is a ListingSoldWhere, for sold only.
  Future<SellerAd?> run(int id, SellerAction action, {String? soldWhere}) async {
    if (action == SellerAction.delete) {
      await _api.delete('/v1/me/listings/$id');
      return null;
    }
    final body = action == SellerAction.sold && soldWhere != null ? {'soldWhere': soldWhere} : null;
    return SellerAd.fromJson((await _api.post('/v1/me/listings/$id/${action.name}', body)).map);
  }

  /// The buyer's hearted ads, newest first.
  Future<(List<ListingCard>, int)> saved({required int page, required int size}) async {
    final res = await _api.get('/v1/me/saved-listings', query: {'page': page, 'size': size});
    return ([for (final j in res.list) ListingCard.fromJson(j as Json)], res.total);
  }
}

final myAdsRepositoryProvider = Provider<MyAdsRepository>((ref) => MyAdsRepository(ref.watch(apiProvider)));

/// Verticals that hold ads (LISTING_VERTICALS in shared): every Vertical but the two job modules.
List<String> listingVerticals(List<String> all) => all.where((v) => v != 'jobs' && v != 'local_jobs').toList();

final adCategoryTreesProvider = FutureProvider.autoDispose<Map<String, List<AdCategory>>>((ref) {
  final verticals = listingVerticals([for (final o in ref.watch(enumsProvider).options(Enums.vertical)) o.value]);
  return ref.watch(myAdsRepositoryProvider).trees(verticals);
});

final sellerAdProvider = FutureProvider.autoDispose.family<SellerAd, int>((ref, id) => ref.watch(myAdsRepositoryProvider).get(id));

/// What the seller can do with an ad in each status: the rules the API checks (changeListingState), as
/// sellerSteps on the web, so no button leads to "can't do that". Rows carry no canRenew, so it is worked out
/// from the status and end date; the API still refuses once the renewals run out.
List<String> sellerSteps(SellerAd a, int renewWindowDays, {DateTime? now}) {
  const by = {
    'draft': ['edit', 'submit', 'delete'],
    'rejected': ['edit', 'submit', 'delete'],
    'pending_review': ['edit', 'delete'],
    'active': ['edit', 'sold', 'pause', 'delete'],
    'paused': ['edit', 'resume', 'sold', 'delete'],
    'expired': ['edit', 'sold', 'delete'],
    'sold': ['delete'],
    'removed': ['delete'],
  };
  final steps = by[a.status] ?? const ['delete'];
  final left = daysLeft(a.expiresAt, now: now);
  final renewable = a.canRenew ?? (a.status == 'expired' || (a.status == 'active' && left != null && left <= renewWindowDays));
  return renewable && (a.status == 'active' || a.status == 'expired') ? ['renew', ...steps] : steps;
}
