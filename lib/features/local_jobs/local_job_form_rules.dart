import '../../core/config/public_settings.dart';
import '../../core/json.dart';
import '../../core/validation/attributes.dart';
import '../../core/validation/validators.dart';

/// The post form's steps, as on the web (lib/local-jobs/steps.ts).
enum LjStep { kind, details, pay, review }

const _fieldStep = {
  'postType': LjStep.kind,
  'categoryId': LjStep.kind,
  'title': LjStep.details,
  'description': LjStep.details,
  'posterName': LjStep.details,
  'attributes': LjStep.details,
  'vacancies': LjStep.details,
  'shifts': LjStep.details,
  'urgent': LjStep.details,
  'startsOn': LjStep.details,
  'payMin': LjStep.pay,
  'payMax': LjStep.pay,
  'payPeriod': LjStep.pay,
  'cityId': LjStep.pay,
  'localityId': LjStep.pay,
  'lat': LjStep.pay,
  'lng': LjStep.pay,
};

/// The step that shows a field ("attributes.vehicle" is on details); errors of no field belong to the review step.
LjStep stepOfField(String key) => _fieldStep[key.split('.').first] ?? LjStep.review;

/// What the poster typed, as typed. [validate] turns it into the API body.
class LocalJobFormValues {
  String postType = 'hiring';
  int? categoryId;
  String title = '';
  String description = '';
  String posterName = '';
  Map<String, Object?> attributes = {};
  String vacancies = '1';
  List<String> shifts = [];
  bool urgent = false;

  /// "2026-12-31" or null.
  String? startsOn;
  String payPeriod = 'month';
  String payMin = '';
  String payMax = '';
  int? cityId;
  int? localityId;
}

/// Limits for the form, from public settings (localJobWriteLimits in shared).
class LocalJobLimits {
  LocalJobLimits.of(PublicSettings s)
    : titleMin = s.localJobTitleMin,
      titleMax = s.localJobTitleMax,
      descriptionMin = s.localJobDescriptionMin,
      descriptionMax = s.localJobDescriptionMax,
      vacanciesMax = s.localJobVacanciesMax;

  final int titleMin, titleMax, descriptionMin, descriptionMax, vacanciesMax;
}

/// posterName's fixed bounds in shared (text('the employer or shop name', { min: 2, max: 160 })).
const posterNameMax = 160;

/// The amount rule in shared (z.coerce.number().int().min(0).max(100_000_000)), with zod's own messages.
const _amountMax = 100000000;

/// An amount as typed ("12,000"): the whole number, or zod's message. [max] differs per form (ads allow more).
(int?, String?) parseAmount(String raw, {int max = _amountMax}) {
  final t = raw.replaceAll(RegExp(r'[,\s]'), '');
  if (t.isEmpty) return (null, null);
  final n = num.tryParse(t);
  if (n == null || !n.isFinite) return (null, 'Enter an amount.');
  if (n != n.roundToDouble()) return (null, 'Use whole amounts.');
  if (n < 0) return (null, 'Too small: expected number to be >=0');
  if (n > max) return (null, 'Too big: expected number to be <=$max');
  return (n.toInt(), null);
}

/// longText in shared: trimmed, then the length.
String? longText(String raw, String label, {required int min, required int max}) {
  final v = raw.trim();
  if (v.length < min) return min <= 1 ? 'Enter $label.' : 'Write at least $min characters.';
  if (v.length > max) return 'Use at most $max characters.';
  return null;
}

/// localJobCreateSchema in shared, for the app: the same rules and messages, with the limits from settings and the
/// category's fields from the API. [send] false checks a draft, which may leave the category's required fields empty.
/// Returns the API body (without `submit`) and the errors keyed by field path, as the API's fieldErrors are.
({Json body, Map<String, String> errors}) validateLocalJob(
  LocalJobFormValues v,
  List<CategoryField> fields,
  LocalJobLimits l, {
  required bool send,
  DateTime? now,
}) {
  final errors = <String, String>{};
  void add(String key, String? message) {
    if (message != null) errors.putIfAbsent(key, () => message);
  }

  if (v.categoryId == null) add('categoryId', 'Pick the kind of work.');
  add('title', Validators.text(v.title, 'the title', min: l.titleMin, max: l.titleMax));
  add('description', longText(v.description, 'the description', min: l.descriptionMin, max: l.descriptionMax));
  add('posterName', Validators.text(v.posterName, 'the employer or shop name', min: 2, max: posterNameMax));

  final vacancies = num.tryParse(v.vacancies.trim());
  if (vacancies == null || vacancies != vacancies.roundToDouble()) {
    add('vacancies', 'Enter the number of openings.');
  } else if (vacancies < 1) {
    add('vacancies', 'Too small: expected number to be >=1');
  } else if (vacancies > l.vacanciesMax) {
    add('vacancies', 'Use at most ${l.vacanciesMax} openings.');
  }

  final (payMin, minError) = parseAmount(v.payMin);
  final (payMax, maxError) = parseAmount(v.payMax);
  add('payMin', minError);
  add('payMax', maxError);
  // localJobProblems in shared
  if (minError == null && maxError == null) {
    if (payMin == null && payMax != null) add('payMin', 'Enter the lowest pay too, or leave both empty.');
    if (payMin != null && payMax != null && payMax < payMin) add('payMax', 'The highest pay cannot be less than the lowest.');
  }

  if (v.cityId == null) add('cityId', 'Pick a city from the list.');

  final attrs = checkAttributes(send ? fields : [for (final f in fields) f.optional], v.attributes, now: now);
  attrs.errors.forEach(add);

  return (
    body: {
      'postType': v.postType,
      'categoryId': v.categoryId,
      'title': Validators.collapse(v.title),
      'description': v.description.trim(),
      'posterName': Validators.collapse(v.posterName),
      'attributes': attrs.values,
      'vacancies': vacancies?.toInt(),
      'shifts': v.shifts,
      'urgent': v.urgent,
      'startsOn': v.startsOn,
      'payPeriod': v.payPeriod,
      'payMin': payMin,
      'payMax': payMax,
      'cityId': v.cityId,
      'localityId': v.localityId,
    },
    errors: errors,
  );
}
