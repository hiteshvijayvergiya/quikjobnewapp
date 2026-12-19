import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../../core/validation/attributes.dart';
import 'local_jobs_repository.dart';

/// A kind of work a post can be filed under: a leaf of the local_jobs catalog tree.
class LocalJobCategory {
  const LocalJobCategory({required this.id, required this.name, this.hindiName, this.icon});
  final int id;
  final String name;
  final String? hindiName, icon;
}

/// A city or locality from the geo search. [sub] is the city's state; localities have none.
class Place {
  const Place(this.id, this.name, [this.sub, this.slug]);
  final int id;
  final String name;
  final String? sub;

  /// Cities only: what list filters take (`?city=`).
  final String? slug;
}

/// The poster's own post: a row of GET /v1/me/local-jobs (MyLocalJobRow) or the full GET /v1/me/local-jobs/:id
/// (MyLocalJob), which also carries what the edit form needs.
class MyLocalJob {
  const MyLocalJob({
    required this.card,
    this.description = '',
    this.attributes = const {},
    this.categoryId,
    this.cityId,
    this.localityId,
    this.expiresAt,
    this.viewsCount = 0,
    this.contactsCount = 0,
    this.interestsCount = 0,
    this.savesCount = 0,
    this.rejectReason,
    this.statusNote,
    this.canRenew,
  });

  factory MyLocalJob.fromJson(Json j) => MyLocalJob(
    card: LocalJobCard.fromJson(j),
    description: j.strOr('description') ?? '',
    attributes: j.obj('attributes') ?? const {},
    categoryId: j.intOr('categoryId'),
    cityId: j.intOr('cityId'),
    localityId: j.intOr('localityId'),
    expiresAt: j.time('expiresAt'),
    viewsCount: j.intOr('viewsCount') ?? 0,
    contactsCount: j.intOr('contactsCount') ?? 0,
    interestsCount: j.intOr('interestsCount') ?? 0,
    savesCount: j.intOr('savesCount') ?? 0,
    rejectReason: j.strOr('rejectReason'),
    statusNote: j.strOr('statusNote'),
    canRenew: j['canRenew'] as bool?,
  );

  final LocalJobCard card;
  final String description;
  final Json attributes;

  /// Only on the full post, for the edit form.
  final int? categoryId, cityId, localityId;
  final DateTime? expiresAt;
  final int viewsCount, contactsCount, interestsCount, savesCount;

  /// LocalJobRejectReason, for rejected and removed posts.
  final String? rejectReason, statusNote;

  /// From the API on the full post; rows leave it to [posterSteps].
  final bool? canRenew;

  int get id => card.id;
  String get status => card.status;
}

class MyLocalJobPage {
  const MyLocalJobPage(this.rows, this.total, this.statusCounts);
  final List<MyLocalJob> rows;
  final int total;

  /// Posts per LocalJobStatus, for the tabs (expired by date, as on the cards).
  final Map<String, int> statusCounts;
}

/// A worker who tapped "I am interested". They shared their number by tapping.
class LocalJobInterest {
  const LocalJobInterest({required this.id, required this.name, required this.phone, this.message, this.createdAt});

  factory LocalJobInterest.fromJson(Json j) =>
      LocalJobInterest(id: j.integer('id'), name: j.str('name'), phone: j.strOr('phone') ?? '', message: j.strOr('message'), createdAt: j.time('createdAt'));

  final int id;
  final String name;

  /// As stored on the account: without the country code. Empty when the account has none.
  final String phone;
  final String? message;
  final DateTime? createdAt;
}

/// Poster actions a button can run: POST /v1/me/local-jobs/:id/(action), DELETE for delete.
enum PosterAction { submit, close, renew, delete }

/// The poster's side of local jobs (api routes/local-jobs.ts "posters"), plus the catalog and place lookups the form needs.
class MyLocalJobsRepository {
  MyLocalJobsRepository(this._api);
  final ApiClient _api;

  /// Only leaves take posts (the tree is flat today; a parent would not), as on the web.
  Future<List<LocalJobCategory>> categories() async {
    final res = await _api.get('/v1/catalog/categories', query: {'vertical': 'local_jobs'});
    final out = <LocalJobCategory>[];
    void walk(Json n) {
      final children = n.objs('children');
      if (children.isEmpty) {
        out.add(LocalJobCategory(id: n.integer('id'), name: n.str('name'), hindiName: n.obj('names')?['hi'] as String?, icon: n.strOr('icon')));
      }
      children.forEach(walk);
    }

    for (final n in res.list) {
      walk(n as Json);
    }
    return out;
  }

  /// The category's own fields (inherited ones included), active only, in their order.
  Future<List<CategoryField>> fields(int categoryId) async {
    final res = await _api.get('/v1/catalog/categories/$categoryId');
    return [for (final f in res.map.objs('fields')) CategoryField.fromJson(f)].where((f) => f.active).toList();
  }

  /// The default country's currency for the pay fields (defaultCurrency on the web); the API stores the city's own.
  Future<String> currency(String countryCode) async {
    final res = await _api.get('/v1/geo/countries');
    final countries = res.list.cast<Json>();
    final hit = countries.where((c) => c['code'] == countryCode).firstOrNull ?? countries.firstOrNull;
    return hit?.strOr('currency') ?? 'INR';
  }

  Future<List<Place>> cities(String q) async {
    final res = await _api.get('/v1/geo/cities', query: q.trim().isEmpty ? {'popular': 'true'} : {'q': q.trim()});
    return [for (final c in res.list.cast<Json>()) Place(c.integer('id'), c.str('name'), c.strOr('regionName'), c.strOr('slug'))];
  }

  Future<List<Place>> localities(int cityId, String q) async {
    final res = await _api.get('/v1/geo/cities/$cityId/localities', query: {'q': q.trim().isEmpty ? null : q.trim()});
    return [for (final c in res.list.cast<Json>()) Place(c.integer('id'), c.str('name'))];
  }

  Future<MyLocalJobPage> list({String? status, required int page, required int size}) async {
    final res = await _api.get('/v1/me/local-jobs', query: {'status': status, 'page': page, 'size': size});
    final counts = (res.meta?['statusCounts'] as Json?) ?? const {};
    return MyLocalJobPage(
      [for (final j in res.list) MyLocalJob.fromJson(j as Json)],
      res.total,
      {for (final e in counts.entries) e.key: (e.value as num).toInt()},
    );
  }

  Future<MyLocalJob> get(int id) async => MyLocalJob.fromJson((await _api.get('/v1/me/local-jobs/$id')).map);

  /// A new post; `submit: true` in [body] sends it at once (live or in review), else it stays a draft.
  Future<MyLocalJob> create(Json body) async => MyLocalJob.fromJson((await _api.post('/v1/me/local-jobs', body)).map);

  Future<MyLocalJob> update(int id, Json change) async => MyLocalJob.fromJson((await _api.patch('/v1/me/local-jobs/$id', change)).map);

  /// The post after the change; null after a delete.
  Future<MyLocalJob?> run(int id, PosterAction action) async {
    if (action == PosterAction.delete) {
      await _api.delete('/v1/me/local-jobs/$id');
      return null;
    }
    return MyLocalJob.fromJson((await _api.post('/v1/me/local-jobs/$id/${action.name}')).map);
  }

  Future<(List<LocalJobInterest>, int)> interests(int id, {required int page, required int size}) async {
    final res = await _api.get('/v1/me/local-jobs/$id/interests', query: {'page': page, 'size': size});
    return ([for (final j in res.list) LocalJobInterest.fromJson(j as Json)], res.total);
  }
}

final myLocalJobsRepositoryProvider = Provider<MyLocalJobsRepository>((ref) => MyLocalJobsRepository(ref.watch(apiProvider)));

final localJobCategoriesProvider = FutureProvider.autoDispose<List<LocalJobCategory>>((ref) => ref.watch(myLocalJobsRepositoryProvider).categories());

final localJobFieldsProvider = FutureProvider.autoDispose.family<List<CategoryField>, int>((ref, id) => ref.watch(myLocalJobsRepositoryProvider).fields(id));

final localJobCurrencyProvider = FutureProvider.autoDispose<String>(
  (ref) => ref.watch(myLocalJobsRepositoryProvider).currency(ref.watch(settingsProvider).defaultCountry),
);

final myLocalJobProvider =FutureProvider.autoDispose.family<MyLocalJob, int>((ref, id) => ref.watch(myLocalJobsRepositoryProvider).get(id));

/// What the poster can do with a post in each status: the rules the API checks (changeLocalJobState,
/// updateLocalJob), as posterSteps on the web, so no button leads to "can't do that".
List<String> posterSteps(MyLocalJob j, int renewWindowDays, {DateTime? now}) {
  const by = {
    'draft': ['edit', 'submit', 'delete'],
    'rejected': ['edit', 'submit', 'delete'],
    'pending_review': ['edit', 'delete'],
    'active': ['edit', 'close', 'delete'],
    'closed': ['delete'],
    'expired': ['edit', 'delete'],
    'removed': ['delete'],
  };
  final steps = by[j.status] ?? const ['delete'];
  final left = daysLeft(j.expiresAt, now: now);
  final renewable =
      j.canRenew ?? (j.status == 'closed' || j.status == 'expired' || (j.status == 'active' && left != null && left <= renewWindowDays));
  return renewable && const {'active', 'closed', 'expired'}.contains(j.status) ? ['renew', ...steps] : steps;
}

/// Whole days until [expiresAt], rounded up; 0 once past.
int? daysLeft(DateTime? expiresAt, {DateTime? now}) {
  if (expiresAt == null) return null;
  final ms = expiresAt.difference(now ?? DateTime.now()).inMilliseconds;
  return ms <= 0 ? 0 : (ms / Duration.millisecondsPerDay).ceil();
}
