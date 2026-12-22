import '../../core/config/public_settings.dart';
import '../../core/json.dart';
import '../../core/validation/attributes.dart';
import '../../core/validation/validators.dart';
import '../../l10n/l10n.dart';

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
  if (n == null || !n.isFinite) return (null, appL10n.ljEnterAmount);
  if (n != n.roundToDouble()) return (null, appL10n.ljWholeAmounts);
  if (n < 0) return (null, appL10n.ljTooSmall(0));
  if (n > max) return (null, appL10n.ljTooBig(max));
  return (n.toInt(), null);
}

/// longText in shared: trimmed, then the length.
String? longText(String raw, String label, {required int min, required int max}) {
  final v = raw.trim();
  if (v.length < min) return min <= 1 ? appL10n.valEnter(label) : appL10n.ljWriteAtLeast(min);
  if (v.length > max) return appL10n.valPasswordMax(max);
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

  if (v.categoryId == null) add('categoryId', appL10n.ljPickKind);
  add('title', Validators.text(v.title, appL10n.ljLabelTitle, min: l.titleMin, max: l.titleMax));
  add('description', longText(v.description, appL10n.ljLabelDescription, min: l.descriptionMin, max: l.descriptionMax));
  add('posterName', Validators.text(v.posterName, appL10n.ljLabelPosterName, min: 2, max: posterNameMax));

  final vacancies = num.tryParse(v.vacancies.trim());
  if (vacancies == null || vacancies != vacancies.roundToDouble()) {
    add('vacancies', appL10n.ljEnterOpenings);
  } else if (vacancies < 1) {
    add('vacancies', appL10n.ljTooSmall(1));
  } else if (vacancies > l.vacanciesMax) {
    add('vacancies', appL10n.ljMaxOpenings(l.vacanciesMax));
  }

  final (payMin, minError) = parseAmount(v.payMin);
  final (payMax, maxError) = parseAmount(v.payMax);
  add('payMin', minError);
  add('payMax', maxError);
  // localJobProblems in shared
  if (minError == null && maxError == null) {
    if (payMin == null && payMax != null) add('payMin', appL10n.ljLowestPayToo);
    if (payMin != null && payMax != null && payMax < payMin) add('payMax', appL10n.ljHighestBelowLowest);
  }

  if (v.cityId == null) add('cityId', appL10n.ljPickCity);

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
