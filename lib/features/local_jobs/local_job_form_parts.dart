import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/attributes.dart';
import 'my_local_jobs_repository.dart';
import '../../l10n/l10n.dart';

/// Option lists this short show as chips; longer ones as a dropdown (CHIP_MAX on the web).
const _chipMax = 6;

/// Dropdowns this long (brands) open a list with a search box instead (SEARCH_MIN on the web).
const _searchMin = 15;

/// A field's label line: "Experience (years) *".
String fieldLabel(String label, {String? unit, bool required = false}) =>
    '$label${unit != null && unit.isNotEmpty ? ' ($unit)' : ''}${required ? ' *' : ''}';

/// The red line under a group of chips, which has no InputDecoration of its own.
class FieldErrorText extends StatelessWidget {
  const FieldErrorText(this.message, {super.key});
  final String? message;

  @override
  Widget build(BuildContext context) => message == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Semantics(
            liveRegion: true,
            child: Text(message!, style: context.text.bodySmall?.copyWith(color: context.qj.roseInk)),
          ),
        );
}

/// A selectable chip in the app's style.
Widget choiceChip(BuildContext context, String label, bool on, VoidCallback onTap, {String? icon}) => ChoiceChip(
  showCheckmark: icon == null,
  label: ChipLabel(label, icon: icon),
  selected: on,
  onSelected: (_) => onTap(),
);

/// A titled group of chips with its error underneath.
class ChipGroup extends StatelessWidget {
  const ChipGroup({super.key, required this.label, required this.children, this.error, this.hint});
  final String label;
  final List<Widget> children;
  final String? error, hint;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: label,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.titleSmall),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: children),
        if (hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(hint!, style: context.text.bodySmall),
          ),
        FieldErrorText(error),
      ],
    ),
  );
}

String _str(Object? v) => v is String || v is num ? '$v' : '';

String _iso(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Picks a day and returns it as "2026-12-31", or null when cancelled.
Future<String?> pickDay(BuildContext context, String? current, {DateTime? first, DateTime? last}) async {
  final now = DateTime.now();
  final initial = DateTime.tryParse(current ?? '') ?? now;
  final from = first ?? DateTime(now.year - 100);
  final to = last ?? DateTime(now.year + 5);
  final d = await showDatePicker(
    context: context,
    initialDate: initial.isBefore(from) ? from : (initial.isAfter(to) ? to : initial),
    firstDate: from,
    lastDate: to,
  );
  return d == null ? null : _iso(d);
}

/// One category field, drawn from its type (AttrInput on the web). Values stay as typed; [checkAttributes] turns
/// them into numbers and booleans and checks them, like the shared schema.
class AttributeInput extends StatelessWidget {
  const AttributeInput({super.key, required this.field, required this.value, required this.onChanged, this.error});
  final CategoryField field;
  final Object? value;
  final ValueChanged<Object?> onChanged;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final f = field;
    final label = fieldLabel(f.label, unit: f.unit, required: f.required);
    final hint = f.type == 'text' || f.type == 'number' ? null : f.hint;
    switch (f.type) {
      case 'select' when f.options.length <= _chipMax:
        return ChipGroup(
          label: label,
          error: error,
          hint: hint,
          children: [
            for (final o in f.options)
              choiceChip(context, o.label, value == o.value, () => onChanged(value == o.value && !f.required ? '' : o.value)),
          ],
        );
      case 'select' when f.options.length >= _searchMin:
        final picked = f.options.where((o) => o.value == value).firstOrNull;
        return Semantics(
          button: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(QjRadius.md),
            onTap: () async {
              final v = await pickOption(context, f);
              if (v != null) onChanged(v);
            },
            child: InputDecorator(
              isEmpty: picked == null,
              decoration: InputDecoration(
                labelText: label,
                hintText: context.l10n.ljChooseLabel(f.label.toLowerCase()),
                helperText: hint,
                errorText: error,
                suffixIcon: const QjIcon(QjIcons.down, size: 18),
              ),
              child: Text(picked?.label ?? ''),
            ),
          ),
        );
      case 'select':
        return DropdownButtonFormField<String>(
          initialValue: f.options.any((o) => o.value == value) ? value as String : null,
          isExpanded: true,
          items: [for (final o in f.options) DropdownMenuItem(value: o.value, child: Text(o.label))],
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            hintText: context.l10n.ljChooseLabel(f.label.toLowerCase()),
            helperText: hint,
            errorText: error,
          ),
        );
      case 'multiselect':
        final list = value is List ? (value as List).cast<String>() : const <String>[];
        return ChipGroup(
          label: label,
          error: error,
          hint: hint,
          children: [
            for (final o in f.options)
              choiceChip(
                context,
                o.label,
                list.contains(o.value),
                () => onChanged(list.contains(o.value) ? (list.toList()..remove(o.value)) : [...list, o.value]),
              ),
          ],
        );
      case 'bool':
        return ChipGroup(
          label: label,
          error: error,
          hint: hint,
          children: [
            for (final (v, text) in [(true, context.l10n.ljYes), (false, context.l10n.ljNo)])
              choiceChip(context, text, value == v, () => onChanged(value == v && !f.required ? null : v)),
          ],
        );
      case 'range':
        final r = value is Map ? value as Map : const <String, Object?>{};
        InputDecoration deco(String end) => InputDecoration(labelText: end, errorText: error == null ? null : '');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: context.text.titleSmall),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: _str(r['min']),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: deco(context.l10n.ljFrom),
                    onChanged: (t) => onChanged({...r, 'min': t}),
                  ),
                ),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('–')),
                Expanded(
                  child: TextFormField(
                    initialValue: _str(r['max']),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: deco(context.l10n.ljTo),
                    onChanged: (t) => onChanged({...r, 'max': t}),
                  ),
                ),
              ],
            ),
            if (hint != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(hint, style: context.text.bodySmall),
              ),
            FieldErrorText(error),
          ],
        );
      case 'date':
        final day = _str(value);
        return InkWell(
          borderRadius: BorderRadius.circular(QjRadius.md),
          onTap: () async {
            final now = DateTime.now();
            final picked = await pickDay(
              context,
              day,
              first: f.min == null ? null : dayFrom(now, f.min!),
              last: f.max == null ? null : dayFrom(now, f.max!),
            );
            if (picked != null) onChanged(picked);
          },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              helperText: hint,
              errorText: error,
              suffixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.cal, size: 18)),
            ),
            child: Text(day.isEmpty ? context.l10n.ljPickDate : (DateTime.tryParse(day) == null ? day : Fmt.date(DateTime.parse(day)))),
          ),
        );
      default:
        final numeric = f.type == 'number' || f.type == 'year';
        return TextFormField(
          initialValue: _str(value),
          keyboardType: numeric ? TextInputType.numberWithOptions(decimal: f.type == 'number') : TextInputType.text,
          inputFormatters: f.type == 'year' ? [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)] : null,
          maxLength: f.type == 'text' ? (f.max ?? 200).toInt() : null,
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            hintText: f.type == 'year' ? context.l10n.ljEgYear(DateTime.now().year - 2) : f.hint,
            errorText: error,
            counterText: '',
          ),
        );
    }
  }
}

/// A city or locality field: shows the pick, and opens a search sheet on tap (PlacePicker on the web).
class PlaceField extends StatelessWidget {
  const PlaceField({
    super.key,
    required this.label,
    required this.value,
    required this.search,
    required this.onPick,
    required this.placeholder,
    this.error,
    this.required = false,
  });

  final String label, placeholder;
  final Place? value;
  final Future<List<Place>> Function(String q) search;
  final ValueChanged<Place> onPick;
  final String? error;
  final bool required;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: value == null ? context.l10n.ljPickLabel(label.toLowerCase()) : context.l10n.ljPlaceChange(label, value!.name),
    excludeSemantics: true,
    child: InkWell(
      borderRadius: BorderRadius.circular(QjRadius.md),
      onTap: () async {
        final p = await pickPlace(context, title: label, placeholder: placeholder, search: search);
        if (p != null) onPick(p);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: '$label${required ? ' *' : ''}',
          errorText: error,
          prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.pin, size: 18)),
          suffixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              value == null ? context.l10n.ljPick : context.l10n.ljChange,
              style: TextStyle(color: context.qj.cobalt, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        child: Text(
          value == null ? placeholder : [value!.name, ?value!.sub].join(' · '),
          style: value == null ? context.text.bodyMedium?.copyWith(color: context.qj.ink3) : null,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}

/// The search-and-pick sheet behind [PlaceField], also used by list filters. Null when closed without a pick.
/// [icon] marks each row; other lists of names (skills) pass their own.
Future<Place?> pickPlace(
  BuildContext context, {
  required String title,
  required String placeholder,
  required Future<List<Place>> Function(String q) search,
  String icon = QjIcons.pin,
}) {
  // the sheet gives focus back to the field typed in before it on close, which brings the keyboard up again
  FocusManager.instance.primaryFocus?.unfocus();
  return showModalBottomSheet<Place>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _PlaceSheet(title: title, placeholder: placeholder, search: search, icon: icon),
  );
}

class _PlaceSheet extends StatefulWidget {
  const _PlaceSheet({required this.title, required this.placeholder, required this.search, required this.icon});
  final String title, placeholder, icon;
  final Future<List<Place>> Function(String q) search;

  @override
  State<_PlaceSheet> createState() => _PlaceSheetState();
}

class _PlaceSheetState extends State<_PlaceSheet> {
  Timer? _debounce;
  List<Place>? _list;
  Object? _error;
  var _query = '';
  var _asked = 0;

  @override
  void initState() {
    super.initState();
    _load('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _load(String q) async {
    final ask = ++_asked;
    setState(() {
      _query = q;
      _error = null;
    });
    try {
      final list = await widget.search(q);
      if (mounted && ask == _asked) setState(() => _list = list);
    } on Object catch (e) {
      if (mounted && ask == _asked) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = _list;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                autofocus: true,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  labelText: widget.title,
                  hintText: widget.placeholder,
                  prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
                ),
                onChanged: (v) {
                  _debounce?.cancel();
                  _debounce = Timer(const Duration(milliseconds: 250), () => _load(v));
                },
              ),
            ),
            Expanded(
              child: _error != null
                  ? ErrorState(error: _error!, onRetry: () => _load(_query))
                  : list == null
                  ? const LoadingState()
                  : list.isEmpty
                  ? EmptyState(icon: widget.icon, title: context.l10n.ljNoPlaceMatch, message: context.l10n.ljKeepTyping)
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, i) => ListTile(
                        leading: QjIcon(widget.icon, size: 18, color: context.qj.ink3),
                        title: Text(list[i].name),
                        subtitle: list[i].sub == null ? null : Text(list[i].sub!),
                        onTap: () => Navigator.pop(context, list[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small spinner for buttons and loading lines.
class Spin extends StatelessWidget {
  const Spin({super.key, this.light = false});
  final bool light;

  @override
  Widget build(BuildContext context) =>
      SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: light ? QjTokensLight.onSky : null));
}

/// A quiet line with an icon: tips and rules under a form.
class FormNote extends StatelessWidget {
  const FormNote({super.key, required this.icon, required this.text});
  final String icon, text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: QjIcon(icon, size: 16, color: context.qj.ink3),
      ),
      const SizedBox(width: 8),
      Expanded(child: Text(text, style: context.text.bodySmall)),
    ],
  );
}

/// The box at the top of a form for a problem with no field: a free-post limit, a ban, no phone number.
class FormAlert extends StatelessWidget {
  const FormAlert({super.key, required this.message, this.title, this.action});
  final String message;
  final String? title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: context.qj.rose50, borderRadius: BorderRadius.circular(QjRadius.md)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QjIcon(QjIcons.alert, size: 18, color: context.qj.rose),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title ?? context.l10n.ljCheckForm, style: context.text.titleSmall?.copyWith(color: context.qj.roseInk)),
                const SizedBox(height: 2),
                Text(message, style: context.text.bodyMedium),
                ?action,
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// A long option list (brands) in a sheet with a search box; the picked value, or null when closed.
Future<String?> pickOption(BuildContext context, CategoryField f) => showModalBottomSheet<String>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => _OptionSearch(field: f),
);

class _OptionSearch extends StatefulWidget {
  const _OptionSearch({required this.field});
  final CategoryField field;

  @override
  State<_OptionSearch> createState() => _OptionSearchState();
}

class _OptionSearchState extends State<_OptionSearch> {
  var _find = '';

  @override
  Widget build(BuildContext context) {
    final f = widget.field;
    final words = _find.trim().toLowerCase();
    final list = [for (final o in f.options) if (o.label.toLowerCase().contains(words)) o];
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.75,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                autofocus: true,
                decoration: InputDecoration(prefixIcon: const QjIcon(QjIcons.search, size: 18), hintText: context.l10n.adsSearchField(f.label.toLowerCase())),
                onChanged: (v) => setState(() => _find = v),
              ),
            ),
            Expanded(
              child: list.isEmpty
                  ? Center(child: Text(context.l10n.adsPickerNoMatch, style: context.text.bodyMedium))
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, i) => ListTile(title: Text(list[i].label), onTap: () => Navigator.pop(context, list[i].value)),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
