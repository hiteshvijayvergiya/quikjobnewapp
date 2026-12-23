import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../ads/ads_repository.dart';
import '../jobs/jobs_repository.dart';

/// Job alerts (`/v1/me/job-alerts`, seekers only) and saved ad searches (`/v1/me/listing-searches`): the same shape,
/// so one repository and one screen serve both.
enum AlertKind {
  jobs('/v1/me/job-alerts', '/employee/alerts'),
  ads('/v1/me/listing-searches', '/saved/searches');

  const AlertKind(this.api, this.path);

  /// The API collection.
  final String api;

  /// The app (and web) page that lists them.
  final String path;
}

/// A JobAlert or SavedListingSearch: [query] holds the filters as the API stores them.
class SavedAlert {
  const SavedAlert({
    required this.id,
    required this.name,
    required this.query,
    required this.frequency,
    required this.active,
    this.lastSentAt,
    this.createdAt,
  });

  factory SavedAlert.fromJson(Json j) => SavedAlert(
    id: j.integer('id'),
    name: j.str('name'),
    query: j.obj('query') ?? const {},
    frequency: j.str('frequency'),
    active: j.flag('active'),
    lastSentAt: j.time('lastSentAt'),
    createdAt: j.time('createdAt'),
  );

  final int id;
  final String name;
  final Json query;

  /// AlertFrequency: daily or weekly.
  final String frequency;
  final bool active;
  final DateTime? lastSentAt, createdAt;
}

class AlertsRepository {
  AlertsRepository(this._api);
  final ApiClient _api;

  Future<List<SavedAlert>> list(AlertKind kind) async => [for (final j in (await _api.get(kind.api)).list) SavedAlert.fromJson(j as Json)];

  /// [query] must hold at least one filter; the API refuses an empty one.
  Future<SavedAlert> create(AlertKind kind, {required String name, required Json query, required String frequency}) async =>
      SavedAlert.fromJson((await _api.post(kind.api, {'name': name.trim(), 'query': query, 'frequency': frequency, 'active': true})).map);

  /// A partial change: `active` and/or `frequency`.
  Future<void> update(AlertKind kind, int id, Json change) => _api.patch('${kind.api}/$id', change);

  Future<void> delete(AlertKind kind, int id) => _api.delete('${kind.api}/$id');

  /// What the job alert finds now, newest first.
  Future<(List<JobCard>, int)> jobs(int id, {required int page, required int size}) async {
    final res = await _api.get('${AlertKind.jobs.api}/$id/jobs', query: {'page': page, 'size': size});
    return ([for (final j in res.list) JobCard.fromJson(j as Json)], res.total);
  }

  /// What the saved search finds now, newest first.
  Future<(List<ListingCard>, int)> ads(int id, {required int page, required int size}) async {
    final res = await _api.get('${AlertKind.ads.api}/$id/listings', query: {'page': page, 'size': size});
    return ([for (final j in res.list) ListingCard.fromJson(j as Json)], res.total);
  }
}

final alertsRepositoryProvider = Provider<AlertsRepository>((ref) => AlertsRepository(ref.watch(apiProvider)));

final alertsProvider = FutureProvider.autoDispose.family<List<SavedAlert>, AlertKind>((ref, kind) => ref.watch(alertsRepositoryProvider).list(kind));

/// The filters of a search, as the alert body wants them: empty values left out.
Json alertQuery(Map<String, Object?> filters) => {
  for (final e in filters.entries)
    if (switch (e.value) {
      null => false,
      final String s => s.trim().isNotEmpty,
      final Iterable<Object?> list => list.isNotEmpty,
      _ => true,
    })
      e.key: e.value is Iterable ? (e.value as Iterable).toList() : (e.value is String ? (e.value as String).trim() : e.value),
};
