import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../../l10n/l10n.dart';
import '../ads/ads_repository.dart';
import '../jobs/jobs_repository.dart';
import '../local_jobs/local_jobs_repository.dart';

/// One reason a job fits (MatchReason in shared/src/schemas/matching.ts): a kind with its numbers or name.
class MatchReason {
  const MatchReason(this.kind, {this.count, this.name});

  factory MatchReason.fromJson(Json j) => MatchReason(j.str('kind'), count: j.intOr('count'), name: j.strOr('name'));

  final String kind;
  final int? count;
  final String? name;

  /// The reason in the reader's language; the API's English text is not used, so every language reads the same.
  String text(AppLocalizations l) => switch (kind) {
    'skills' => l.matchWhySkills(count ?? 0),
    'title' => l.matchWhyTitle(name ?? ''),
    'city' => l.matchWhyCity(name ?? ''),
    'remote' => l.matchWhyRemote,
    'salary' => l.matchWhySalary,
    'type' => l.matchWhyType(name ?? ''),
    'experience' => l.matchWhyExperience,
    _ => l.matchWhyBehaviour,
  };
}

/// A job picked for the seeker, with its score (0 to 100) and the strongest reasons first.
class JobForYou {
  const JobForYou(this.job, this.score, this.reasons);

  factory JobForYou.fromJson(Json j) {
    final m = j.obj('match') ?? const {};
    return JobForYou(JobCard.fromJson(j), m.intOr('score') ?? 0, [for (final r in m.objs('reasons')) MatchReason.fromJson(r)]);
  }

  final JobCard job;
  final int score;
  final List<MatchReason> reasons;
}

typedef JobsForYouPage = ({List<JobForYou> rows, int total, bool thinProfile});

/// An employer's invitation to apply (SeekerInvite).
class SeekerInvite {
  const SeekerInvite({required this.id, required this.status, this.message, required this.job, this.createdAt});

  factory SeekerInvite.fromJson(Json j) => SeekerInvite(
    id: j.integer('id'),
    status: j.str('status'),
    message: j.strOr('message'),
    job: JobCard.fromJson(j.obj('job') ?? const {}),
    createdAt: DateTime.tryParse(j.strOr('createdAt') ?? ''),
  );

  final int id;

  /// pending, accepted or declined (CandidateInviteStatus).
  final String status;
  final String? message;
  final JobCard job;
  final DateTime? createdAt;
}

/// Ads picked from what the person looked at, or popular in their city when signed out (GET /v1/picks).
typedef ListingPicks = ({bool personal, List<ListingCard> items});

/// Local jobs picked the same way (GET /v1/picks?vertical=local_jobs).
typedef LocalJobPicks = ({bool personal, List<LocalJobCard> items});

/// Jobs for you, picks, invitations and profile views (api/src/routes/matching.ts).
class MatchingRepository {
  MatchingRepository(this._api);
  final ApiClient _api;

  Future<JobsForYouPage> jobsForYou({required int page, required int size}) async {
    final res = await _api.get('/v1/me/jobs-for-you', query: {'page': page, 'size': size});
    return (
      rows: [for (final j in res.list) JobForYou.fromJson(j as Json)],
      total: res.total,
      thinProfile: res.meta?['thinProfile'] == true,
    );
  }

  /// "Not interested": the job or ad leaves the person's picks for good.
  Future<void> hide(String vertical, int id) => _api.post('/v1/me/picks/hide', {'vertical': vertical, 'id': id});

  Future<ListingPicks?> picks({String? city}) async {
    final res = await _api.get('/v1/picks', query: {'city': city});
    final m = res.map;
    if (m['kind'] != 'listings') return null;
    return (personal: m['personal'] == true, items: [for (final a in (m['items'] as List? ?? const [])) ListingCard.fromJson(a as Json)]);
  }

  Future<LocalJobPicks?> localJobPicks({String? city}) async {
    final m = (await _api.get('/v1/picks', query: {'vertical': 'local_jobs', 'city': city})).map;
    if (m['kind'] != 'local_jobs') return null;
    return (personal: m['personal'] == true, items: [for (final j in (m['items'] as List? ?? const [])) LocalJobCard.fromJson(j as Json)]);
  }

  Future<(List<SeekerInvite>, int)> invites({required int page, required int size}) async {
    final res = await _api.get('/v1/me/invites', query: {'page': page, 'size': size});
    return ([for (final j in res.list) SeekerInvite.fromJson(j as Json)], res.total);
  }

  Future<void> answer(int inviteId, {required bool accept}) => _api.post('/v1/me/invites/$inviteId/answer', {'accept': accept});

  /// How many companies opened the seeker's profile in the last [days] days.
  Future<({int companies, int days})> profileViews() async {
    final m = (await _api.get('/v1/me/profile-views')).map;
    return (companies: m.intOr('companies') ?? 0, days: m.intOr('days') ?? 0);
  }
}

final matchingRepositoryProvider = Provider<MatchingRepository>((ref) => MatchingRepository(ref.watch(apiProvider)));

/// The few jobs on the dashboard; the count is the admin's matching.dashboard_count, the same as the web.
final dashboardMatchesProvider = FutureProvider.autoDispose<JobsForYouPage>(
  (ref) => ref.watch(matchingRepositoryProvider).jobsForYou(page: 1, size: ref.watch(settingsProvider).matchDashboardCount),
);

final listingPicksProvider = FutureProvider.autoDispose.family<ListingPicks?, String?>(
  (ref, city) => ref.watch(matchingRepositoryProvider).picks(city: city),
);

final localJobPicksProvider = FutureProvider.autoDispose.family<LocalJobPicks?, String?>(
  (ref, city) => ref.watch(matchingRepositoryProvider).localJobPicks(city: city),
);

final profileViewsProvider = FutureProvider.autoDispose<({int companies, int days})>(
  (ref) => ref.watch(matchingRepositoryProvider).profileViews(),
);
