import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../auth/session.dart';

class Salary {
  const Salary({this.min, this.max, required this.period, required this.currency});
  final num? min, max;
  final String period;
  final String currency;

  static Salary? fromJson(Json? j) =>
      j == null ? null : Salary(min: j.numOr('min'), max: j.numOr('max'), period: j.str('period'), currency: j.strOr('currency') ?? 'INR');
}

/// A job card (one row of GET /v1/jobs).
class JobCard {
  const JobCard({
    required this.id,
    required this.slug,
    required this.title,
    required this.companyName,
    required this.companyVerified,
    this.companyLogoUrl,
    this.city,
    this.locality,
    this.categorySlug,
    this.citySlug,
    this.workMode,
    this.employmentType,
    this.hiringType,
    this.experienceMin,
    this.experienceMax,
    this.salary,
    this.skills = const [],
    this.publishedAt,
    this.appliesCount = 0,
    this.closed = false,
    this.featured = false,
  });

  factory JobCard.fromJson(Json j) {
    final company = j.obj('company') ?? const {};
    return JobCard(
      id: j.integer('id'),
      slug: j.str('slug'),
      title: j.str('title'),
      companyName: company.strOr('name') ?? '',
      companyVerified: company.flag('verified'),
      companyLogoUrl: company.strOr('logoUrl'),
      city: j.nameOf('city'),
      locality: j.nameOf('locality'),
      categorySlug: j.slugOf('category'),
      citySlug: j.slugOf('city'),
      workMode: j.strOr('workMode'),
      employmentType: j.strOr('employmentType'),
      hiringType: j.strOr('hiringType'),
      experienceMin: j.intOr('experienceMin'),
      experienceMax: j.intOr('experienceMax'),
      salary: Salary.fromJson(j.obj('salary')),
      skills: [for (final s in j.objs('skills')) s.str('name')],
      publishedAt: j.time('publishedAt'),
      appliesCount: j.intOr('appliesCount') ?? 0,
      closed: j.flag('closed'),
      featured: j.flag('featured'),
    );
  }

  final int id;
  final String slug, title, companyName;
  final bool companyVerified, closed;

  /// Staff featured it (until a time still ahead): lists show it first with a "Featured" tag.
  final bool featured;
  final String? companyLogoUrl, city, locality, workMode, employmentType, hiringType;

  /// Slugs for analytics props.
  final String? categorySlug, citySlug;
  final int? experienceMin, experienceMax;
  final Salary? salary;
  final List<String> skills;
  final DateTime? publishedAt;
  final int appliesCount;

  String get place => [locality, city].whereType<String>().join(', ');
}

class JobQuestion {
  const JobQuestion({required this.id, required this.question, required this.type, required this.options, required this.required});

  factory JobQuestion.fromJson(Json j) =>
      JobQuestion(id: j.integer('id'), question: j.str('question'), type: j.str('type'), options: j.strs('options'), required: j.flag('required'));

  final int id;
  final String question;

  /// QuestionType: text, yes_no or choice.
  final String type;
  final List<String> options;
  final bool required;
}

/// GET /v1/jobs/:slug.
class JobDetail {
  const JobDetail({
    required this.card,
    required this.description,
    this.requirements,
    this.responsibilities,
    this.benefits,
    this.perks = const [],
    this.documents = const [],
    this.interviewSteps = const [],
    this.hiringDetails = const {},
    this.education,
    this.openings,
    this.region,
    this.expiresAt,
    this.questions = const [],
    this.skillSlugs = const [],
    this.applyOpen = false,
    this.isOwner = false,
    this.preview = false,
    this.related = const [],
  });

  factory JobDetail.fromJson(Json j) => JobDetail(
    card: JobCard.fromJson(j),
    description: j.str('description'),
    requirements: j.strOr('requirements'),
    responsibilities: j.strOr('responsibilities'),
    benefits: j.strOr('benefits'),
    perks: j.strs('perks'),
    documents: j.strs('documents'),
    interviewSteps: j.strs('interviewSteps'),
    hiringDetails: {
      for (final e in (j.obj('hiringDetails') ?? const {}).entries)
        if (e.value case final String v when v.trim().isNotEmpty) e.key: v.trim(),
    },
    education: j.strOr('education'),
    openings: j.intOr('openings'),
    region: j.strOr('region'),
    expiresAt: j.time('expiresAt'),
    questions: [for (final q in j.objs('questions')) JobQuestion.fromJson(q)],
    skillSlugs: [for (final s in j.objs('skills')) ?s.strOr('slug')],
    applyOpen: j.flag('applyOpen'),
    // JobDetail has no viewer yet (see QUESTIONS.md); read it when the API adds it, as listings have
    isOwner: j.obj('viewer')?.flag('isOwner') ?? false,
    preview: j.obj('viewer')?.flag('preview') ?? false,
    related: [for (final r in j.objs('related')) JobCard.fromJson(r)],
  );

  final JobCard card;
  final String description;
  final String? requirements, responsibilities, benefits, education, region;

  /// Enum values; the interview steps are in the order they happen.
  final List<String> perks, documents, interviewSteps;

  /// Walk-in venue and dates, campus or job fair details, by HIRING_DETAIL_FIELDS key.
  final Map<String, String> hiringDetails;
  final int? openings;
  final DateTime? expiresAt;
  final List<JobQuestion> questions;

  /// The skills the job asks for, by slug: courses that teach them are looked up with these.
  final List<String> skillSlugs;
  final bool applyOpen;
  final bool isOwner, preview;
  final List<JobCard> related;
}

/// Filters for GET /v1/jobs, named as in jobFiltersSchema.
class JobQuery {
  const JobQuery({this.q, this.city, this.company, this.workMode = const {}, this.type = const {}, this.sort});
  final String? q;
  final String? city;

  /// A company's slug: its jobs only (the company page).
  final String? company;
  final Set<String> workMode;
  final Set<String> type;
  final String? sort;

  Map<String, Object?> toQuery(int page, int size) => {
    'q': (q?.trim().isEmpty ?? true) ? null : q!.trim(),
    'city': city,
    'company': company,
    'workMode': workMode,
    'type': type,
    'sort': sort,
    'page': page,
    'size': size,
  };

  JobQuery copyWith({String? q, String? city, bool clearCity = false, Set<String>? workMode, Set<String>? type, String? sort}) => JobQuery(
    q: q ?? this.q,
    city: clearCity ? null : city ?? this.city,
    company: company,
    workMode: workMode ?? this.workMode,
    type: type ?? this.type,
    sort: sort ?? this.sort,
  );
}

class JobsRepository {
  JobsRepository(this._api);
  final ApiClient _api;

  Future<(List<JobCard>, int)> list(JobQuery query, {required int page, required int size}) async {
    final res = await _api.get('/v1/jobs', query: query.toQuery(page, size));
    return ([for (final j in res.list) JobCard.fromJson(j as Json)], res.total);
  }

  Future<JobDetail> detail(String slug) async => JobDetail.fromJson((await _api.get('/v1/jobs/${Uri.encodeComponent(slug)}')).map);

  /// POST /v1/jobs/:id/apply with applySchema fields. Field errors come back keyed like `answers.<questionId>.`
  Future<void> apply(int jobId, {String? coverNote, required Map<int, String> answers, String? resumeMediaId}) => _api.post('/v1/jobs/$jobId/apply', {
    if (coverNote != null && coverNote.trim().isNotEmpty) 'coverNote': coverNote.trim(),
    'answers': [
      for (final a in answers.entries)
        if (a.value.trim().isNotEmpty) {'questionId': a.key, 'answer': a.value.trim()},
    ],
    'resumeMediaId': ?resumeMediaId,
  });

  /// The seeker's saved jobs, newest first (seekers only on the API).
  Future<(List<JobCard>, int)> saved({required int page, required int size}) async {
    final res = await _api.get('/v1/me/saved-jobs', query: {'page': page, 'size': size});
    return ([for (final j in res.list) JobCard.fromJson(j as Json)], res.total);
  }

  /// job-state answers { saved: [ids], applied: { id: stage } }.
  Future<JobState> state(int id) async {
    final res = await _api.get('/v1/me/job-state', query: {'ids': '$id'});
    final data = res.data is Map ? res.data as Map : const <String, Object?>{};
    final (saved, applied) = (data['saved'], data['applied']);
    final stage = applied is Map ? applied['$id'] : null;
    return (saved: saved is List && saved.contains(id), stage: stage is String ? stage : null);
  }

  Future<void> setSaved(int id, bool saved) => saved ? _api.put('/v1/me/saved-jobs/$id') : _api.delete('/v1/me/saved-jobs/$id');

  /// The seeker's applications, newest first; [stage] narrows to one ApplicationStage.
  Future<(List<SeekerApplication>, int)> applications({String? stage, required int page, required int size}) async {
    final res = await _api.get('/v1/me/applications', query: {'stage': stage, 'page': page, 'size': size});
    return ([for (final a in res.list) SeekerApplication.fromJson(a as Json)], res.total);
  }

  /// Final: the API refuses a second withdraw with bad_state.
  Future<void> withdraw(int applicationId) => _api.post('/v1/me/applications/$applicationId/withdraw');
}

/// A row of GET /v1/me/applications (SeekerApplication): the stage and the job it is for.
class SeekerApplication {
  const SeekerApplication({required this.id, required this.stage, required this.job, this.createdAt, this.stageChangedAt});

  factory SeekerApplication.fromJson(Json j) => SeekerApplication(
    id: j.integer('id'),
    stage: j.str('stage'),
    job: JobCard.fromJson(j.obj('job')!),
    createdAt: j.time('createdAt'),
    stageChangedAt: j.time('stageChangedAt'),
  );

  final int id;
  final String stage;
  final JobCard job;
  final DateTime? createdAt, stageChangedAt;

  /// Still in play, as the web offers withdraw: not withdrawn, not turned down, not already hired.
  bool get open => !const {'withdrawn', 'rejected', 'hired'}.contains(stage);
}

/// What the signed-in seeker did with a job; [stage] is null when they did not apply.
typedef JobState = ({bool saved, String? stage});

/// Nothing for guests and employers.
final jobStateProvider = FutureProvider.autoDispose.family<JobState, int>((ref, id) async {
  if (!(ref.watch(sessionProvider).value?.isSeeker ?? false)) return (saved: false, stage: null);
  return ref.watch(jobsRepositoryProvider).state(id);
});

final jobsRepositoryProvider = Provider<JobsRepository>((ref) => JobsRepository(ref.watch(apiProvider)));

final jobDetailProvider = FutureProvider.autoDispose.family<JobDetail, String>((ref, slug) async {
  final d = await ref.watch(jobsRepositoryProvider).detail(slug);
  if (ref.mounted && !d.isOwner && !d.preview) {
    ref.read(trackerProvider).view('job_view', d.card.id, vertical: 'jobs', category: d.card.categorySlug, city: d.card.citySlug);
  }
  return d;
});
