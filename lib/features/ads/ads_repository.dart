import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';

class Price {
  const Price({this.amount, required this.currency, required this.type, required this.per});
  final num? amount;
  final String currency;

  /// ListingPriceType: fixed, negotiable, free, on_request.
  final String type;

  /// ListingPricePer: total, month, day, visit.
  final String per;

  static Price? fromJson(Json? j) => j == null
      ? null
      : Price(
          amount: j.numOr('amount'),
          currency: j.strOr('currency') ?? 'INR',
          type: j.strOr('type') ?? 'fixed',
          per: j.strOr('per') ?? 'total',
        );
}

/// A label + shown value pair ("Condition: Excellent").
class Detail {
  const Detail(this.label, this.display);
  final String label, display;

  static List<Detail> listOf(List<Json> raw) => [
    for (final d in raw)
      if (d['label'] is String && d['display'] != null) Detail(d.str('label'), '${d['display']}'),
  ];
}

/// One ad card (a row of GET /v1/listings).
class ListingCard {
  const ListingCard({
    required this.id,
    required this.slug,
    required this.title,
    required this.vertical,
    this.city,
    this.locality,
    this.categorySlug,
    this.citySlug,
    this.price,
    this.sellerKind,
    this.coverUrl,
    this.photoCount = 0,
    this.highlights = const [],
    this.verifiedSeller = false,
    this.boosted = false,
    this.highlighted = false,
    this.mayBeGone = false,
    this.publishedAt,
  });

  factory ListingCard.fromJson(Json j) => ListingCard(
    id: j.integer('id'),
    slug: j.str('slug'),
    title: j.str('title'),
    vertical: j.str('vertical'),
    city: j.nameOf('city'),
    locality: j.nameOf('locality'),
    categorySlug: j.slugOf('category'),
    citySlug: j.slugOf('city'),
    price: Price.fromJson(j.obj('price')),
    sellerKind: j.strOr('sellerKind'),
    coverUrl: j.strOr('coverUrl'),
    photoCount: j.intOr('photoCount') ?? 0,
    highlights: Detail.listOf(j.objs('highlights')),
    verifiedSeller: j.flag('verifiedSeller'),
    boosted: j.flag('boosted'),
    highlighted: j.flag('highlighted'),
    mayBeGone: j.flag('mayBeGone'),
    publishedAt: j.time('publishedAt'),
  );

  final int id;
  final String slug, title, vertical;
  final String? city, locality, sellerKind, coverUrl;

  /// Slugs for analytics props.
  final String? categorySlug, citySlug;
  final Price? price;
  final int photoCount;
  final List<Detail> highlights;
  final bool verifiedSeller;

  /// Boosted with coins: shown as Featured.
  final bool boosted;

  /// Highlighted with coins: drawn with a brand-colour edge.
  final bool highlighted;

  /// The owner did not answer "is it still available?" yet.
  final bool mayBeGone;
  final DateTime? publishedAt;

  String get place => [locality, city].whereType<String>().join(', ');
}

class Seller {
  const Seller({
    required this.id,
    required this.name,
    this.kind,
    this.memberSince,
    this.phoneVerified = false,
    this.identityVerified = false,
    this.phoneMasked,
    this.activeListings = 0,
    this.company,
  });

  factory Seller.fromJson(Json j) => Seller(
    id: j.integer('id'),
    name: j.str('name'),
    kind: j.strOr('kind'),
    memberSince: j.time('memberSince'),
    phoneVerified: j.flag('phoneVerified'),
    identityVerified: j.flag('identityVerified'),
    phoneMasked: j.strOr('phoneMasked'),
    activeListings: j.intOr('activeListings') ?? 0,
    company: j['company'] is Map ? j.obj('company')!.strOr('name') : null,
  );

  final int id;
  final String name;
  final String? kind, phoneMasked, company;
  final DateTime? memberSince;

  /// identityVerified: our team checked an identity document.
  final bool phoneVerified, identityVerified;
  final int activeListings;
}

/// GET /v1/listings/:slug.
class ListingDetail {
  const ListingDetail({
    required this.card,
    required this.description,
    this.details = const [],
    this.photos = const [],
    this.seller,
    this.viewsCount = 0,
    this.isOwner = false,
    this.preview = false,
    this.soldAt,
    this.similar = const [],
  });

  factory ListingDetail.fromJson(Json j) => ListingDetail(
    card: ListingCard.fromJson(j),
    description: j.strOr('description') ?? '',
    details: Detail.listOf(j.objs('details')),
    photos: [for (final p in j.objs('photos')) p.str('url')],
    seller: j['seller'] is Map ? Seller.fromJson(j.obj('seller')!) : null,
    viewsCount: j.intOr('viewsCount') ?? 0,
    isOwner: j.obj('viewer')?.flag('isOwner') ?? false,
    preview: j.obj('viewer')?.flag('preview') ?? false,
    soldAt: j.time('soldAt'),
    similar: [for (final s in j.objs('similar')) ListingCard.fromJson(s)],
  );

  final ListingCard card;
  final String description;
  final List<Detail> details;
  final List<String> photos;
  final Seller? seller;
  final int viewsCount;
  final bool isOwner;

  /// Not public: shown only because the viewer is the owner or staff.
  final bool preview;
  final DateTime? soldAt;
  final List<ListingCard> similar;
}

class ListingQuery {
  const ListingQuery({this.q, this.vertical, this.category, this.city, this.sort});
  final String? q, vertical, category, city, sort;

  Map<String, Object?> toQuery(int page, int size) => {
    'q': (q?.trim().isEmpty ?? true) ? null : q!.trim(),
    'vertical': vertical,
    'category': category,
    'city': city,
    'sort': sort,
    'page': page,
    'size': size,
  };
}

class AdsRepository {
  AdsRepository(this._api);
  final ApiClient _api;

  Future<(List<ListingCard>, int)> list(ListingQuery query, {required int page, required int size}) async {
    final res = await _api.get('/v1/listings', query: query.toQuery(page, size));
    return ([for (final j in res.list) ListingCard.fromJson(j as Json)], res.total);
  }

  Future<ListingDetail> detail(String slug) async =>
      ListingDetail.fromJson((await _api.get('/v1/listings/${Uri.encodeComponent(slug)}')).map);

  /// The seller's number; counts against the daily reveal limit from settings.
  Future<String?> revealPhone(int id) async => (await _api.post('/v1/listings/$id/reveal-phone')).map.strOr('phone');

  Future<bool> isSaved(int id) async {
    final res = await _api.get(
      '/v1/me/listing-state',
      query: {
        'ids': [id],
      },
    );
    return _savedIn(res.data, id);
  }

  Future<void> setSaved(int id, bool saved) => saved ? _api.put('/v1/me/saved-listings/$id') : _api.delete('/v1/me/saved-listings/$id');

  /// listing-state answers { "`<id>`": { saved, reported } }.
  static bool _savedIn(Object? data, int id) {
    final row = data is Map ? data['$id'] : null;
    return row is Map && row['saved'] == true;
  }
}

final adsRepositoryProvider = Provider<AdsRepository>((ref) => AdsRepository(ref.watch(apiProvider)));

final adDetailProvider = FutureProvider.autoDispose.family<ListingDetail, String>((ref, slug) async {
  final d = await ref.watch(adsRepositoryProvider).detail(slug);
  // the seller's own looks and previews must not count as views
  if (ref.mounted && !d.isOwner && !d.preview) {
    ref
        .read(trackerProvider)
        .view('listing_view', d.card.id, vertical: d.card.vertical, category: d.card.categorySlug, city: d.card.citySlug);
  }
  return d;
});
