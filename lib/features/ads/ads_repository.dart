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

/// One category field filter: option values, or a number range (`f.key`, `f.key.min`, `f.key.max` in the URL).
class AttrFilter {
  const AttrFilter({this.values = const [], this.min, this.max});
  final List<String> values;
  final num? min, max;

  bool get isEmpty => values.isEmpty && min == null && max == null;
}

/// What the filter sheet picks (AdFilters on the web): a sub-category, price, posted within, posted by and the
/// category's own fields. Search, vertical, city and sort stay on the list screen.
class AdFilters {
  const AdFilters({this.category, this.priceMin, this.priceMax, this.postedWithin, this.sellerKind = const [], this.attrs = const {}});
  final String? category;
  final int? priceMin, priceMax;

  /// PostedWithin: days, as a string ('1', '7', ...).
  final String? postedWithin;
  final List<String> sellerKind;
  final Map<String, AttrFilter> attrs;

  /// For the count on the Filters button: one per picked value or range.
  int get count =>
      (category != null ? 1 : 0) +
      (priceMin != null || priceMax != null ? 1 : 0) +
      (postedWithin != null ? 1 : 0) +
      sellerKind.length +
      attrs.values.fold(0, (n, f) => n + f.values.length + (f.min != null || f.max != null ? 1 : 0));

  Map<String, Object?> toQuery() => {
    'category': category,
    'priceMin': priceMin,
    'priceMax': priceMax,
    'postedWithin': postedWithin,
    'sellerKind': sellerKind,
    for (final MapEntry(:key, :value) in attrs.entries) ...{'f.$key': value.values, 'f.$key.min': value.min, 'f.$key.max': value.max},
  };
}

class ListingQuery {
  const ListingQuery({this.q, this.vertical, this.city, this.sort, this.filters = const AdFilters()});
  final String? q, vertical, city, sort;
  final AdFilters filters;

  String? get category => filters.category;

  Map<String, Object?> toFilters() => {'q': (q?.trim().isEmpty ?? true) ? null : q!.trim(), 'vertical': vertical, 'city': city, ...filters.toQuery()};

  Map<String, Object?> toQuery(int page, int size) => {...toFilters(), 'sort': sort, 'page': page, 'size': size};
}

/// One value of a list facet with its count; [label] is English from the API for enum and yes/no values.
class FacetValue {
  const FacetValue(this.value, this.label, this.count);
  final String value, label;
  final int count;

  static List<FacetValue> listOf(List<Json> raw) => [for (final f in raw) FacetValue(f.str('value'), f.str('label'), f.intOr('count') ?? 0)];
}

/// A category field as a filter (AttributeFacet): values for select, multiselect and yes/no; a range for numbers.
class AttrFacet {
  const AttrFacet({required this.key, required this.label, required this.type, this.unit, this.values = const [], this.min, this.max});
  factory AttrFacet.fromJson(Json j) => AttrFacet(
    key: j.str('key'),
    label: j.str('label'),
    type: j.str('type'),
    unit: j.strOr('unit'),
    values: FacetValue.listOf(j.objs('values')),
    min: j.numOr('min'),
    max: j.numOr('max'),
  );
  final String key, label, type;
  final String? unit;
  final List<FacetValue> values;
  final num? min, max;

  bool get isRange => type == 'number' || type == 'year' || type == 'range';
}

/// meta.facets of GET /v1/listings?facets=true (ListingFacets in shared).
class ListingFacets {
  const ListingFacets({this.category = const [], this.sellerKind = const [], this.postedWithin = const [], this.attributes = const []});
  factory ListingFacets.fromJson(Json j) => ListingFacets(
    category: FacetValue.listOf(j.objs('category')),
    sellerKind: FacetValue.listOf(j.objs('sellerKind')),
    postedWithin: FacetValue.listOf(j.objs('postedWithin')),
    attributes: [for (final a in j.objs('attributes')) AttrFacet.fromJson(a)],
  );

  /// The next level under the picked category: values are slug paths.
  final List<FacetValue> category;
  final List<FacetValue> sellerKind, postedWithin;
  final List<AttrFacet> attributes;
}

class AdsRepository {
  AdsRepository(this._api);
  final ApiClient _api;

  Future<(List<ListingCard>, int)> list(ListingQuery query, {required int page, required int size}) async {
    final res = await _api.get('/v1/listings', query: query.toQuery(page, size));
    return ([for (final j in res.list) ListingCard.fromJson(j as Json)], res.total);
  }

  /// The filter choices for a query, with counts (the list itself is not needed: one row).
  Future<ListingFacets> facets(ListingQuery query) async {
    final res = await _api.get('/v1/listings', query: {...query.toQuery(1, 1), 'facets': true});
    final raw = res.meta?['facets'];
    return raw is Map<String, dynamic> ? ListingFacets.fromJson(raw) : const ListingFacets();
  }

  /// The same filters outside the query's city, nearest cities first; for a city list with few results.
  Future<List<ListingCard>> nearby(ListingQuery query) async {
    final res = await _api.get('/v1/listings/nearby', query: query.toFilters());
    return [for (final j in res.list) ListingCard.fromJson(j as Json)];
  }

  Future<ListingDetail> detail(String slug) async =>
      ListingDetail.fromJson((await _api.get('/v1/listings/${Uri.encodeComponent(slug)}')).map);

  /// The seller's number; counts against the daily reveal limit from settings.
  Future<String?> revealPhone(int id) async => (await _api.post('/v1/listings/$id/reveal-phone')).map.strOr('phone');

  Future<bool> isSaved(int id) async => (await savedStates([id]))[id] ?? false;

  /// Saved or not for the ads on screen, in one call (listing-state takes up to 100 ids).
  Future<Map<int, bool>> savedStates(List<int> ids) async {
    if (ids.isEmpty) return const {};
    final res = await _api.get('/v1/me/listing-state', query: {'ids': ids.toSet().take(100).toList()});
    return {for (final id in ids) id: _savedIn(res.data, id)};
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
