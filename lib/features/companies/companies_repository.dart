import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';

/// A company: a CompanyCard row of GET /v1/companies, or the full Company of GET /v1/companies/:slug
/// (the detail fields stay empty on cards).
class Company {
  const Company({
    required this.id,
    required this.slug,
    required this.name,
    required this.verified,
    required this.kind,
    this.logoUrl,
    this.industry,
    this.city,
    this.size,
    this.openJobs = 0,
    this.jobsPosted = 0,
    this.featured = false,
    this.coverUrl,
    this.about,
    this.mission,
    this.benefits,
    this.website,
    this.foundedYear,
    this.headquarters,
    this.socials = const {},
  });

  factory Company.fromJson(Json j) => Company(
    id: j.integer('id'),
    slug: j.str('slug'),
    name: j.str('name'),
    verified: j.flag('verified'),
    kind: j.str('kind'),
    logoUrl: j.strOr('logoUrl'),
    industry: j.nameOf('industry'),
    city: j.nameOf('city'),
    size: j.strOr('size'),
    openJobs: j.intOr('openJobs') ?? 0,
    jobsPosted: j.intOr('jobsPosted') ?? 0,
    featured: j.flag('featured'),
    coverUrl: j.strOr('coverUrl'),
    about: j.strOr('about'),
    mission: j.strOr('mission'),
    benefits: j.strOr('benefits'),
    website: j.strOr('website'),
    foundedYear: j.intOr('foundedYear'),
    headquarters: j.strOr('headquarters'),
    socials: {
      for (final e in (j.obj('socials') ?? const {}).entries)
        if (e.value is String && (e.value as String).isNotEmpty) e.key: e.value as String,
    },
  );

  final int id;
  final String slug, name, kind;
  final bool verified;

  /// Staff placed it on the home page (until a time still ahead): shown with a "Featured" tag.
  final bool featured;
  final String? logoUrl, industry, city, size;
  final int openJobs, jobsPosted;
  final String? coverUrl, about, mission, benefits, website, headquarters;
  final int? foundedYear;

  /// CompanySocials: linkedin, twitter, facebook, instagram, youtube → URL.
  final Map<String, String> socials;
}

/// An industry for the filter (a TaxonomyTerm of kind industry).
typedef Industry = ({String slug, String name});

/// Filters for GET /v1/companies (companyListQuery): words, an industry slug and a city slug.
class CompanyQuery {
  const CompanyQuery({this.q, this.industry, this.city});
  final String? q;
  final Industry? industry;
  final ({String slug, String name})? city;

  @override
  bool operator ==(Object other) => other is CompanyQuery && other.q == q && other.industry == industry && other.city == city;

  @override
  int get hashCode => Object.hash(q, industry, city);
}

class CompaniesRepository {
  CompaniesRepository(this._api);
  final ApiClient _api;

  Future<(List<Company>, int)> list(CompanyQuery query, {required int page, required int size}) async {
    final q = query.q?.trim() ?? '';
    final res = await _api.get(
      '/v1/companies',
      query: {'q': q.isEmpty ? null : q, 'industry': query.industry?.slug, 'city': query.city?.slug, 'page': page, 'size': size},
    );
    return ([for (final c in res.list) Company.fromJson(c as Json)], res.total);
  }

  Future<Company> detail(String slug) async => Company.fromJson((await _api.get('/v1/companies/${Uri.encodeComponent(slug)}')).map);

  /// The industries the web's filter offers (GET /v1/taxonomy/industry?limit=50).
  Future<List<Industry>> industries() async {
    final res = await _api.get('/v1/taxonomy/industry', query: {'limit': 50});
    return [for (final t in res.list.cast<Json>()) (slug: t.str('slug'), name: t.str('name'))];
  }
}

final companiesRepositoryProvider = Provider<CompaniesRepository>((ref) => CompaniesRepository(ref.watch(apiProvider)));

final companyProvider = FutureProvider.autoDispose.family<Company, String>((ref, slug) => ref.watch(companiesRepositoryProvider).detail(slug));

final industriesProvider = FutureProvider.autoDispose<List<Industry>>((ref) => ref.watch(companiesRepositoryProvider).industries());
