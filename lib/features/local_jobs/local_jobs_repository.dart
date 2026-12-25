import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../ads/ads_repository.dart' show Detail;

/// LocalJobPay: min null is "pay on discussion"; max null is a single amount.
class LocalJobPay {
  const LocalJobPay({this.min, this.max, required this.period, required this.currency});

  factory LocalJobPay.fromJson(Json j) =>
      LocalJobPay(min: j.numOr('min'), max: j.numOr('max'), period: j.str('period'), currency: j.strOr('currency') ?? 'INR');

  final num? min, max;

  /// LocalJobPayPeriod: hour, day, week, month, task.
  final String period;
  final String currency;
}

/// One row of GET /v1/local-jobs (LocalJobCard in shared).
class LocalJobCard {
  const LocalJobCard({
    required this.id,
    required this.slug,
    required this.title,
    required this.postType,
    required this.status,
    required this.pay,
    required this.posterName,
    this.category,
    this.categorySlug,
    this.categoryIcon,
    this.city,
    this.citySlug,
    this.locality,
    this.vacancies = 1,
    this.shifts = const [],
    this.urgent = false,
    this.featured = false,
    this.startsOn,
    this.verifiedPoster = false,
    this.highlights = const [],
    this.publishedAt,
  });

  factory LocalJobCard.fromJson(Json j) => LocalJobCard(
    id: j.integer('id'),
    slug: j.str('slug'),
    title: j.str('title'),
    postType: j.str('postType'),
    status: j.str('status'),
    pay: LocalJobPay.fromJson(j.obj('pay')!),
    posterName: j.strOr('posterName') ?? '',
    category: j.nameOf('category'),
    categorySlug: j.slugOf('category'),
    categoryIcon: j.obj('category')?.strOr('icon'),
    city: j.nameOf('city'),
    citySlug: j.slugOf('city'),
    locality: j.nameOf('locality'),
    vacancies: j.intOr('vacancies') ?? 1,
    shifts: j.strs('shifts'),
    urgent: j.flag('urgent'),
    featured: j.flag('featured'),
    startsOn: j.time('startsOn'),
    verifiedPoster: j.flag('verifiedPoster'),
    highlights: Detail.listOf(j.objs('highlights')),
    publishedAt: j.time('publishedAt'),
  );

  final int id;
  final String slug, title, postType, status, posterName;
  final LocalJobPay pay;
  final String? category, categoryIcon, city, locality;

  /// Slugs for analytics props.
  final String? categorySlug, citySlug;
  final int vacancies;
  final List<String> shifts;
  final bool urgent, verifiedPoster;

  /// Staff featured it (until a time still ahead): lists show it first with a "Featured" tag.
  final bool featured;
  final DateTime? startsOn, publishedAt;
  final List<Detail> highlights;

  bool get seeking => postType == 'seeking';
  bool get live => status == 'active';
  String get place => [locality, city].whereType<String>().join(', ');
}

class LocalJobPoster {
  const LocalJobPoster({
    required this.name,
    this.memberSince,
    this.phoneVerified = false,
    this.identityVerified = false,
    this.phoneMasked,
    this.activePosts = 0,
  });

  factory LocalJobPoster.fromJson(Json j) => LocalJobPoster(
    name: j.str('name'),
    memberSince: j.time('memberSince'),
    phoneVerified: j.flag('phoneVerified'),
    identityVerified: j.flag('identityVerified'),
    phoneMasked: j.strOr('phoneMasked'),
    activePosts: j.intOr('activePosts') ?? 0,
  );

  final String name;
  final DateTime? memberSince;
  final bool phoneVerified, identityVerified;

  /// Never the number itself ("98XXXXXX10"); null when the poster shared none.
  final String? phoneMasked;
  final int activePosts;
}

/// GET /v1/local-jobs/:slug (LocalJobDetail in shared).
class LocalJobDetail {
  const LocalJobDetail({
    required this.card,
    required this.description,
    required this.poster,
    this.details = const [],
    this.expiresAt,
    this.closedAt,
    this.viewsCount = 0,
    this.similar = const [],
    this.reportReasons = const [],
    this.isOwner = false,
    this.preview = false,
  });

  factory LocalJobDetail.fromJson(Json j) => LocalJobDetail(
    card: LocalJobCard.fromJson(j),
    description: j.strOr('description') ?? '',
    poster: LocalJobPoster.fromJson(j.obj('poster')!),
    details: Detail.listOf(j.objs('details')),
    expiresAt: j.time('expiresAt'),
    closedAt: j.time('closedAt'),
    viewsCount: j.intOr('viewsCount') ?? 0,
    similar: [for (final s in j.objs('similar')) LocalJobCard.fromJson(s)],
    reportReasons: j.strs('reportReasons'),
    isOwner: j.obj('viewer')?.flag('isOwner') ?? false,
    preview: j.obj('viewer')?.flag('preview') ?? false,
  );

  final LocalJobCard card;
  final String description;
  final LocalJobPoster poster;
  final List<Detail> details;
  final DateTime? expiresAt, closedAt;
  final int viewsCount;
  final List<LocalJobCard> similar;

  /// LocalJobReportReason values the report form offers.
  final List<String> reportReasons;
  final bool isOwner;

  /// Not public: shown only to its owner or staff.
  final bool preview;
}

/// The answer to a reveal: the number and ready tel: and wa.me links.
class LocalJobContact {
  const LocalJobContact({required this.phone, required this.telUrl, required this.whatsappUrl});

  factory LocalJobContact.fromJson(Json j) =>
      LocalJobContact(phone: j.str('phone'), telUrl: j.str('telUrl'), whatsappUrl: j.str('whatsappUrl'));

  final String phone, telUrl, whatsappUrl;
}

/// A facet value from meta.facets (value is the slug for categories).
class Facet {
  const Facet(this.value, this.label, this.count);
  final String value, label;
  final int count;
}

/// Filters for GET /v1/local-jobs, named as in localJobFilterFields.
class LocalJobQuery {
  const LocalJobQuery({
    this.q,
    this.category,
    this.city,
    this.postType,
    this.shift = const {},
    this.urgent = false,
    this.verified = false,
    this.sort,
  });
  final String? q, category, city, postType, sort;
  final Set<String> shift;
  final bool urgent, verified;

  Map<String, Object?> toQuery(int page, int size) => {
    'q': (q?.trim().isEmpty ?? true) ? null : q!.trim(),
    'category': category,
    'city': city,
    'postType': postType,
    'shift': shift,
    'urgent': urgent ? 'true' : null,
    'verified': verified ? 'true' : null,
    'sort': sort,
    'page': page,
    'size': size,
    // categories for the chip row come with the first page only
    'facets': page == 1 ? 'true' : null,
  };

  LocalJobQuery copyWith({
    String? q,
    String? category,
    bool clearCategory = false,
    String? city,
    bool clearCity = false,
    String? postType,
    bool clearPostType = false,
    Set<String>? shift,
    bool? urgent,
    bool? verified,
    String? sort,
  }) => LocalJobQuery(
    q: q ?? this.q,
    category: clearCategory ? null : category ?? this.category,
    city: clearCity ? null : city ?? this.city,
    postType: clearPostType ? null : postType ?? this.postType,
    shift: shift ?? this.shift,
    urgent: urgent ?? this.urgent,
    verified: verified ?? this.verified,
    sort: sort ?? this.sort,
  );
}

class LocalJobPage {
  const LocalJobPage(this.rows, this.total, {this.categories = const [], this.cities = const []});
  final List<LocalJobCard> rows;
  final int total;

  /// From meta.facets, so empty on later pages.
  final List<Facet> categories, cities;
}

class LocalJobsRepository {
  LocalJobsRepository(this._api);
  final ApiClient _api;

  Future<LocalJobPage> list(LocalJobQuery query, {required int page, required int size}) async {
    final res = await _api.get('/v1/local-jobs', query: query.toQuery(page, size));
    final facets = res.meta?['facets'] as Json?;
    List<Facet> read(String key) => [
      for (final f in facets?.objs(key) ?? const <Json>[]) Facet(f.str('value'), f.str('label'), f.intOr('count') ?? 0),
    ];
    return LocalJobPage(
      [for (final j in res.list) LocalJobCard.fromJson(j as Json)],
      res.total,
      categories: read('category'),
      cities: read('city'),
    );
  }

  /// By slug, or the old site's numeric id.
  Future<LocalJobDetail> detail(String slug) async =>
      LocalJobDetail.fromJson((await _api.get('/v1/local-jobs/${Uri.encodeComponent(slug)}')).map);

  /// The poster's number; counted against local_jobs.reveal_per_day and logged. via: call or whatsapp.
  Future<LocalJobContact> contact(int id, String via) async =>
      LocalJobContact.fromJson((await _api.post('/v1/local-jobs/$id/contact', {'via': via})).map);

  /// "I am interested": the poster gets the worker's name and number, with an optional line.
  Future<void> interest(int id, {String? message}) =>
      _api.post('/v1/local-jobs/$id/interest', {if (message != null && message.trim().isNotEmpty) 'message': message.trim()});

  Future<void> report(int id, {required String reason, String? note}) =>
      _api.post('/v1/local-jobs/$id/report', {'reason': reason, if (note != null && note.trim().isNotEmpty) 'note': note.trim()});
}

final localJobsRepositoryProvider = Provider<LocalJobsRepository>((ref) => LocalJobsRepository(ref.watch(apiProvider)));

final localJobDetailProvider = FutureProvider.autoDispose.family<LocalJobDetail, String>((ref, slug) async {
  final d = await ref.watch(localJobsRepositoryProvider).detail(slug);
  // the poster's own looks and previews must not count as views
  if (ref.mounted && !d.isOwner && !d.preview) {
    ref
        .read(trackerProvider)
        .view('local_job_view', d.card.id, vertical: 'local_jobs', category: d.card.categorySlug, city: d.card.citySlug);
  }
  return d;
});
