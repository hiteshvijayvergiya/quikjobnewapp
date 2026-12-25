import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../jobs/jobs_repository.dart';

/// CareerCompleteness in shared/src/profile-steps.ts: percent and the CAREER_STEPS still to do, most useful first.
class CareerCompleteness {
  const CareerCompleteness(this.percent, this.missing);

  factory CareerCompleteness.fromJson(Json? j) => CareerCompleteness(j?.intOr('percent') ?? 0, j?.strs('missing') ?? const []);

  final int percent;
  final List<String> missing;
}

class CareerExperience {
  const CareerExperience({
    required this.id,
    required this.title,
    required this.company,
    required this.startMonth,
    this.endMonth,
    required this.current,
    this.description,
  });

  factory CareerExperience.fromJson(Json j) => CareerExperience(
    id: j.integer('id'),
    title: j.str('title'),
    company: j.str('company'),
    startMonth: j.str('startMonth'),
    endMonth: j.strOr('endMonth'),
    current: j.flag('current'),
    description: j.strOr('description'),
  );

  final int id;
  final String title, company;

  /// "2024-06".
  final String startMonth;
  final String? endMonth, description;
  final bool current;
}

class CareerEducation {
  const CareerEducation({required this.id, required this.level, this.course, required this.institution, this.endYear});

  factory CareerEducation.fromJson(Json j) => CareerEducation(
    id: j.integer('id'),
    level: j.str('level'),
    course: j.strOr('course'),
    institution: j.str('institution'),
    endYear: j.intOr('endYear'),
  );

  final int id;

  /// An Education value (never "any").
  final String level;
  final String? course;
  final String institution;
  final int? endYear;
}

/// A city as the career API sends it: {id, name}.
typedef CareerCity = ({int id, String name});

class CareerPreference {
  const CareerPreference({required this.id, required this.title, this.employmentType, this.workMode, this.city, required this.active});

  factory CareerPreference.fromJson(Json j) => CareerPreference(
    id: j.integer('id'),
    title: j.str('title'),
    employmentType: j.strOr('employmentType'),
    workMode: j.strOr('workMode'),
    city: switch (j.obj('city')) {
      final c? => (id: c.integer('id'), name: c.str('name')),
      null => null,
    },
    active: j.flag('active'),
  );

  final int id;
  final String title;
  final String? employmentType, workMode;
  final CareerCity? city;
  final bool active;
}

class CareerResume {
  const CareerResume({required this.id, required this.fileName, required this.sizeBytes, this.uploadedAt});

  factory CareerResume.fromJson(Json j) =>
      CareerResume(id: j.str('id'), fileName: j.str('fileName'), sizeBytes: j.integer('sizeBytes'), uploadedAt: j.time('uploadedAt'));

  /// The media id: an application can send it as resumeMediaId.
  final String id;
  final String fileName;
  final int sizeBytes;
  final DateTime? uploadedAt;
}

/// GET /v1/me/career (CareerProfile in shared/src/schemas/seeker.ts).
class Career {
  const Career({
    this.skills = const [],
    this.experiences = const [],
    this.education = const [],
    this.preferences = const [],
    this.expectedSalary,
    this.noticePeriod,
    this.fresher = false,
    this.resume,
    this.visibleToEmployers = false,
    this.completeness = const CareerCompleteness(0, []),
  });

  factory Career.fromJson(Json j) => Career(
    skills: [for (final s in j.objs('skills')) (id: s.integer('id'), name: s.str('name'))],
    experiences: [for (final e in j.objs('experiences')) CareerExperience.fromJson(e)],
    education: [for (final e in j.objs('education')) CareerEducation.fromJson(e)],
    preferences: [for (final p in j.objs('preferences')) CareerPreference.fromJson(p)],
    expectedSalary: j.intOr('expectedSalary'),
    noticePeriod: j.strOr('noticePeriod'),
    fresher: j.flag('fresher'),
    resume: switch (j.obj('resume')) {
      final r? => CareerResume.fromJson(r),
      null => null,
    },
    visibleToEmployers: j.flag('visibleToEmployers'),
    completeness: CareerCompleteness.fromJson(j.obj('completeness')),
  );

  final List<Skill> skills;
  final List<CareerExperience> experiences;
  final List<CareerEducation> education;
  final List<CareerPreference> preferences;

  /// Per month, in the site currency.
  final int? expectedSalary;
  final String? noticePeriod;
  final bool fresher;
  final CareerResume? resume;
  final bool visibleToEmployers;
  final CareerCompleteness completeness;
}

typedef Skill = ({int id, String name});

typedef DashboardStats = ({int applications, int inProgress, int interviews, int offers, int savedJobs, int alerts});

/// GET /v1/me/dashboard (SeekerDashboard in shared).
class SeekerDashboard {
  const SeekerDashboard({
    required this.stats,
    this.recentApplications = const [],
    this.savedJobs = const [],
    required this.completeness,
    this.visibleToEmployers = false,
  });

  factory SeekerDashboard.fromJson(Json j) {
    final s = j.obj('stats') ?? const {};
    int n(String key) => s.intOr(key) ?? 0;
    return SeekerDashboard(
      stats: (
        applications: n('applications'),
        inProgress: n('inProgress'),
        interviews: n('interviews'),
        offers: n('offers'),
        savedJobs: n('savedJobs'),
        alerts: n('alerts'),
      ),
      recentApplications: [for (final a in j.objs('recentApplications')) SeekerApplication.fromJson(a)],
      savedJobs: [for (final c in j.objs('savedJobs')) JobCard.fromJson(c)],
      completeness: CareerCompleteness.fromJson(j.obj('completeness')),
      visibleToEmployers: j.flag('visibleToEmployers'),
    );
  }

  final DashboardStats stats;
  final List<SeekerApplication> recentApplications;
  final List<JobCard> savedJobs;
  final CareerCompleteness completeness;
  final bool visibleToEmployers;
}

/// The seeker's career profile and dashboard (/v1/me/career, /v1/me/dashboard). Every write answers with the whole
/// career, so the screen shows what the server kept.
class CareerRepository {
  CareerRepository(this._api);
  final ApiClient _api;

  Future<SeekerDashboard> dashboard() async => SeekerDashboard.fromJson((await _api.get('/v1/me/dashboard')).map);

  Future<Career> career() async => Career.fromJson((await _api.get('/v1/me/career')).map);

  /// Only the fields given change; "" clears expectedSalary or noticePeriod, as careerUpdateSchema reads it.
  Future<Career> update(Map<String, Object?> change) async => Career.fromJson((await _api.patch('/v1/me/career', change)).map);

  Future<Career> setResume(String mediaId) async => Career.fromJson((await _api.put('/v1/me/career/resume', {'mediaId': mediaId})).map);

  Future<Career> removeResume() async => Career.fromJson((await _api.delete('/v1/me/career/resume')).map);

  /// [part] is experiences, education or preferences; no [id] adds a new entry.
  Future<Career> save(String part, Map<String, Object?> body, {int? id}) async =>
      Career.fromJson((id == null ? await _api.post('/v1/me/career/$part', body) : await _api.put('/v1/me/career/$part/$id', body)).map);

  Future<Career> remove(String part, int id) async => Career.fromJson((await _api.delete('/v1/me/career/$part/$id')).map);

  /// Skill names to pick from (GET /v1/taxonomy/skill); the API's limits.search_default sets how many.
  Future<List<Skill>> skills(String q) async {
    final res = await _api.get('/v1/taxonomy/skill', query: {'q': q.trim().isEmpty ? null : q.trim()});
    return [for (final t in res.list.cast<Json>()) (id: t.integer('id'), name: t.str('name'))];
  }
}

final careerRepositoryProvider = Provider<CareerRepository>((ref) => CareerRepository(ref.watch(apiProvider)));

/// The career profile on screen. Writes answer with the whole profile, which [CareerController.show] puts in place
/// without asking again.
class CareerController extends AsyncNotifier<Career> {
  @override
  Future<Career> build() => ref.watch(careerRepositoryProvider).career();

  void show(Career career) {
    state = AsyncData(career);
    // the dashboard shows the same completeness
    ref.invalidate(dashboardProvider);
  }
}

final careerProvider = AsyncNotifierProvider.autoDispose<CareerController, Career>(CareerController.new);

final dashboardProvider = FutureProvider.autoDispose<SeekerDashboard>((ref) => ref.watch(careerRepositoryProvider).dashboard());
