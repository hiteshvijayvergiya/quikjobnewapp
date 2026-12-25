import '../../l10n/l10n.dart';
import '../format.dart';
import '../json.dart';

/// One choice of a select or multiselect field.
class FieldOption {
  const FieldOption(this.value, this.label);
  final String value, label;
}

/// A category field as GET /v1/catalog/categories/:id serves it (CategoryField in shared/src/schemas/catalog.ts).
/// Staff define these per category in admin, so the form is drawn from them, never from a list in the app.
class CategoryField {
  const CategoryField({
    required this.key,
    required this.label,
    required this.type,
    this.options = const [],
    this.required = false,
    this.min,
    this.max,
    this.unit,
    this.hint,
    this.active = true,
  });

  factory CategoryField.fromJson(Json j) => CategoryField(
    key: j.str('key'),
    label: j.str('label'),
    type: j.str('type'),
    options: [for (final o in j.objs('options')) FieldOption(o.str('value'), o.str('label'))],
    required: j.flag('required'),
    min: j.numOr('min'),
    max: j.numOr('max'),
    unit: j.strOr('unit'),
    hint: j.strOr('hint'),
    active: j['active'] != false,
  );

  final String key, label;

  /// FieldType: text, number, range, select, multiselect, bool, year, date.
  final String type;
  final List<FieldOption> options;
  final bool required;

  /// number, year, range: value bounds. text: length bounds.
  final num? min, max;
  final String? unit, hint;
  final bool active;

  /// A draft may leave required fields empty (draftFields in shared).
  CategoryField get optional =>
      CategoryField(key: key, label: label, type: type, options: options, min: min, max: max, unit: unit, hint: hint, active: active);
}

/// OPTION_FIELD_TYPES in shared: an empty required one says "Pick", the rest "Enter".
const _optionTypes = {'select', 'multiselect'};
const _textMaxDefault = 200;

bool _blank(Object? v) => v == null || (v is String && v.trim().isEmpty);

bool _empty(Object? v) {
  if (v is List) return v.isEmpty;
  if (v is Map) return v.values.every(_blank);
  return _blank(v);
}

/// Forms hold numbers as text: "1,200" reads as 1200, as in shared.
num? _number(Object? v) {
  if (v is num) return v.isFinite ? v : null;
  if (v is String && v.trim().isNotEmpty) {
    final n = num.tryParse(v.trim().replaceAll(',', ''));
    return n != null && n.isFinite ? n : null;
  }
  return null;
}

/// 5.0 shows as 5, like a JS number.
String _n(num v) => v == v.roundToDouble() ? '${v.round()}' : '$v';

String? _bounds(num n, CategoryField f, num? max) {
  final unit = f.unit != null && f.unit!.isNotEmpty ? ' ${f.unit}' : '';
  if (f.min != null && n < f.min!) return appL10n.attrAtLeast(f.label, '${_n(f.min!)}$unit');
  if (max != null && n > max) return appL10n.attrAtMost(f.label, '${_n(max)}$unit');
  return null;
}

bool _realDate(String v) {
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(v)) return false;
  final d = DateTime.tryParse('${v}T00:00:00Z');
  return d != null && d.toIso8601String().startsWith(v);
}

/// dayFrom in shared: the local day [days] after [now]. A date field's min and max count days from today.
DateTime dayFrom(DateTime now, num days) => DateTime(now.year, now.month, now.day + days.truncate());

/// checkValue in shared: the cleaned value, or the error to show.
(Object?, String?) _check(CategoryField f, Object v, DateTime now) {
  final values = {for (final o in f.options) o.value};
  switch (f.type) {
    case 'text':
      if (v is! String && v is! num) return (null, appL10n.attrAsText(f.label));
      final s = '$v'.trim().replaceAll(RegExp(r'\s+'), ' ');
      if (f.min != null && s.length < f.min!) return (null, appL10n.valMinChars(f.label, f.min!.round()));
      final max = f.max ?? _textMaxDefault;
      return s.length > max ? (null, appL10n.valMaxChars(f.label, max.round())) : (s, null);
    case 'number':
      final n = _number(v);
      if (n == null) return (null, appL10n.attrAsNumber(f.label));
      final e = _bounds(n, f, f.max);
      return e != null ? (null, e) : (n, null);
    case 'year':
      final n = _number(v);
      if (n == null || n != n.roundToDouble() || n < 1000 || n > 9999) return (null, appL10n.attrAsYear(f.label, now.year));
      // a model year can be next year; anything later is a typo
      final e = _bounds(n, f, f.max ?? now.year + 1);
      return e != null ? (null, e) : (n.round(), null);
    case 'range':
      if (v is! Map) return (null, appL10n.attrAsRange(f.label));
      final out = <String, num>{};
      for (final end in ['min', 'max']) {
        final raw = v[end];
        if (_blank(raw)) continue;
        final n = _number(raw);
        if (n == null) return (null, appL10n.attrAsNumbers(f.label));
        final e = _bounds(n, f, f.max);
        if (e != null) return (null, e);
        out[end] = n;
      }
      if (out.isEmpty && f.required) return (null, appL10n.valEnter(f.label));
      if (out['min'] != null && out['max'] != null && out['min']! > out['max']!) return (null, appL10n.attrFromMoreThanTo(f.label));
      return (out, null);
    case 'select':
      return v is String && values.contains(v) ? (v, null) : (null, appL10n.attrPickOne(f.label));
    case 'multiselect':
      final list = v is List ? v : [v];
      if (!list.every((x) => x is String && values.contains(x))) return (null, appL10n.attrPickListed(f.label));
      return (list.toSet().toList(), null);
    case 'bool':
      if (v is bool) return (v, null);
      if (v == 'true' || v == 'false') return (v == 'true', null);
      return (null, appL10n.attrYesNo(f.label));
    case 'date':
      if (v is! String || !_realDate(v)) return (null, appL10n.attrAsDate(f.label));
      final day = DateTime.parse(v);
      if (f.min != null && day.isBefore(dayFrom(now, f.min!))) return (null, appL10n.attrDateFrom(f.label, Fmt.date(dayFrom(now, f.min!))));
      if (f.max != null && day.isAfter(dayFrom(now, f.max!))) return (null, appL10n.attrDateUntil(f.label, Fmt.date(dayFrom(now, f.max!))));
      return (v, null);
  }
  // a type newer than this build: leave it to the API
  return (v, null);
}

/// attributesSchema in shared, for the app: checks required fields, bounds, lengths and options, turns form text
/// into numbers and booleans, and drops keys that are not fields and optional fields left empty. Errors are keyed
/// `attributes.<key>`, the same paths the API uses in fieldErrors.
({Json values, Map<String, String> errors}) checkAttributes(List<CategoryField> fields, Map<String, Object?> input, {DateTime? now}) {
  final at = now ?? DateTime.now();
  final values = <String, Object?>{};
  final errors = <String, String>{};
  for (final f in fields) {
    final raw = input[f.key];
    if (raw == null || _empty(raw)) {
      if (f.required) errors['attributes.${f.key}'] = _optionTypes.contains(f.type) ? appL10n.attrPick(f.label) : appL10n.valEnter(f.label);
      continue;
    }
    final (value, error) = _check(f, raw, at);
    if (error != null) {
      errors['attributes.${f.key}'] = error;
    } else {
      values[f.key] = value;
    }
  }
  return (values: values, errors: errors);
}
