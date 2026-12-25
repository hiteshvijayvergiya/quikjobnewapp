import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'ads_repository.dart';

/// OLX-style filters (web AdFilters): sub-category, price, the category's own fields, posted by and posted within.
/// The choices and their counts come from the list's facets, so only values that have ads show.
Future<AdFilters?> showAdFilters(BuildContext context, ListingQuery query) => showModalBottomSheet<AdFilters>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (context) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.85,
    maxChildSize: 0.95,
    builder: (context, scroll) => _FiltersSheet(query: query, scroll: scroll),
  ),
);

class _FiltersSheet extends ConsumerStatefulWidget {
  const _FiltersSheet({required this.query, required this.scroll});
  final ListingQuery query;
  final ScrollController scroll;

  @override
  ConsumerState<_FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends ConsumerState<_FiltersSheet> {
  late AdFilters _draft = widget.query.filters;
  late Future<ListingFacets> _facets = _load();

  // number boxes keep their own text; the draft is rebuilt from them on Show
  final _boxes = <String, TextEditingController>{};

  @override
  void dispose() {
    for (final c in _boxes.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<ListingFacets> _load() => ref
      .read(adsRepositoryProvider)
      .facets(ListingQuery(q: widget.query.q, vertical: widget.query.vertical, city: widget.query.city, filters: AdFilters(category: _draft.category)));

  TextEditingController _box(String key, num? value) => _boxes.putIfAbsent(key, () => TextEditingController(text: value?.toString() ?? ''));

  int? _int(String key) => int.tryParse(_boxes[key]?.text.trim() ?? '');

  /// A new category has other fields: its old field picks and boxes go.
  void _pickCategory(String? category) => setState(() {
    _draft = AdFilters(category: category, priceMin: _draft.priceMin, priceMax: _draft.priceMax, postedWithin: _draft.postedWithin, sellerKind: _draft.sellerKind);
    _boxes.removeWhere((k, c) {
      final drop = k.startsWith('f.');
      if (drop) c.dispose();
      return drop;
    });
    _facets = _load();
  });

  void _clear() => setState(() {
    for (final c in _boxes.values) {
      c.clear();
    }
    _draft = const AdFilters();
    _facets = _load();
  });

  /// Lowest above highest is refused here as on the server (filterRules).
  bool _badRange(String minKey, String maxKey) {
    final lo = _int(minKey), hi = _int(maxKey);
    return lo != null && hi != null && lo > hi;
  }

  AdFilters? _result(ListingFacets facets) {
    if (_badRange('priceMin', 'priceMax')) return null;
    final attrs = <String, AttrFilter>{};
    for (final a in facets.attributes) {
      final picked = _draft.attrs[a.key];
      final f = a.isRange
          ? AttrFilter(min: _int('f.${a.key}.min'), max: _int('f.${a.key}.max'))
          : AttrFilter(values: picked?.values ?? const []);
      if (a.isRange && _badRange('f.${a.key}.min', 'f.${a.key}.max')) return null;
      if (!f.isEmpty) attrs[a.key] = f;
    }
    return AdFilters(
      category: _draft.category,
      priceMin: _int('priceMin'),
      priceMax: _int('priceMax'),
      postedWithin: _draft.postedWithin,
      sellerKind: _draft.sellerKind,
      attrs: attrs,
    );
  }

  void _toggleAttr(String key, String value) => setState(() {
    final values = [...?_draft.attrs[key]?.values];
    values.contains(value) ? values.remove(value) : values.add(value);
    _draft = AdFilters(
      category: _draft.category,
      priceMin: _draft.priceMin,
      priceMax: _draft.priceMax,
      postedWithin: _draft.postedWithin,
      sellerKind: _draft.sellerKind,
      attrs: {..._draft.attrs, key: AttrFilter(values: values)},
    );
  });

  void _set({String? postedWithin, bool clearPosted = false, List<String>? sellerKind}) => setState(() {
    _draft = AdFilters(
      category: _draft.category,
      priceMin: _draft.priceMin,
      priceMax: _draft.priceMax,
      postedWithin: clearPosted ? null : postedWithin ?? _draft.postedWithin,
      sellerKind: sellerKind ?? _draft.sellerKind,
      attrs: _draft.attrs,
    );
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    final text = Theme.of(context).textTheme;
    Widget heading(String s) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Semantics(header: true, child: Text(s, style: text.titleSmall)),
    );
    Widget chips(List<Widget> children) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(spacing: 8, runSpacing: 8, children: children),
    );
    String counted(String label, int count) => count > 0 ? '$label ($count)' : label;

    return FutureBuilder<ListingFacets>(
      future: _facets,
      builder: (context, snap) {
        final facets = snap.data ?? const ListingFacets();
        final loading = snap.connectionState != ConnectionState.done;
        final priceBad = _badRange('priceMin', 'priceMax');
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
              child: Row(
                children: [
                  Expanded(child: Text(l.adsFilters, style: text.titleLarge)),
                  TextButton(onPressed: _clear, child: Text(l.adsFilterClear)),
                ],
              ),
            ),
            if (loading) const LinearProgressIndicator(minHeight: 2) else const SizedBox(height: 2),
            Expanded(
              child: snap.hasError
                  ? ErrorState(error: snap.error!, onRetry: () => setState(() => _facets = _load()))
                  : ListView(
                      controller: widget.scroll,
                      padding: const EdgeInsets.only(bottom: 16),
                      children: [
                        // a category path needs its vertical
                        if (widget.query.vertical != null && (_draft.category != null || facets.category.isNotEmpty)) ...[
                          heading(l.adsFilterCategory),
                          chips([
                            if (_draft.category != null)
                              PickChip(
                                l.adsFilterAllIn(enums.label(Enums.vertical, widget.query.vertical)),
                                icon: QjIcons.left,
                                on: false,
                                onTap: () => _pickCategory(null),
                              ),
                            for (final c in facets.category)
                              PickChip(counted(c.label, c.count), on: _draft.category == c.value, onTap: () => _pickCategory(c.value)),
                          ]),
                        ],
                        heading(l.adsFilterPrice),
                        _RangeRow(min: _box('priceMin', _draft.priceMin), max: _box('priceMax', _draft.priceMax), onChanged: () => setState(() {})),
                        if (priceBad)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                            child: Text(l.adsFilterRangeBad, style: text.bodySmall?.copyWith(color: Theme.of(context).colorScheme.error)),
                          ),
                        for (final a in facets.attributes)
                          if (a.isRange || a.values.isNotEmpty) ...[
                            heading(a.unit == null ? a.label : '${a.label} (${a.unit})'),
                            if (a.isRange) ...[
                              _RangeRow(min: _box('f.${a.key}.min', _draft.attrs[a.key]?.min), max: _box('f.${a.key}.max', _draft.attrs[a.key]?.max), onChanged: () => setState(() {})),
                              if (_badRange('f.${a.key}.min', 'f.${a.key}.max'))
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                                  child: Text(l.adsFilterRangeBad, style: text.bodySmall?.copyWith(color: Theme.of(context).colorScheme.error)),
                                ),
                            ] else
                              chips([
                                for (final v in a.values)
                                  PickChip(
                                    counted(a.type == 'bool' ? (v.value == 'true' ? l.adsYes : l.adsNo) : v.label, v.count),
                                    on: _draft.attrs[a.key]?.values.contains(v.value) ?? false,
                                    onTap: () => _toggleAttr(a.key, v.value),
                                  ),
                              ]),
                          ],
                        if (!loading && _draft.category == null && facets.attributes.isEmpty)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                            child: Text(l.adsFilterPickSection, style: text.bodySmall),
                          ),
                        if (facets.sellerKind.isNotEmpty) ...[
                          heading(l.adsFilterPostedBy),
                          chips([
                            for (final s in facets.sellerKind)
                              PickChip(
                                counted(enums.label(Enums.listingSellerKind, s.value), s.count),
                                on: _draft.sellerKind.contains(s.value),
                                onTap: () => _set(
                                  sellerKind: _draft.sellerKind.contains(s.value)
                                      ? [..._draft.sellerKind.where((k) => k != s.value)]
                                      : [..._draft.sellerKind, s.value],
                                ),
                              ),
                          ]),
                        ],
                        heading(l.adsFilterPosted),
                        chips([
                          PickChip(l.adsFilterAnyTime, on: _draft.postedWithin == null, onTap: () => _set(clearPosted: true)),
                          for (final o in enums.options(Enums.postedWithin))
                            PickChip(o.label, on: _draft.postedWithin == o.value, onTap: () => _set(postedWithin: o.value)),
                        ]),
                      ],
                    ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: loading ? null : () {
                      final result = _result(facets);
                      if (result == null) {
                        setState(() {}); // shows the range errors
                        return;
                      }
                      Navigator.pop(context, result);
                    },
                    child: Text(l.adsFilterShow),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Two whole-number boxes side by side: lowest and highest.
class _RangeRow extends StatelessWidget {
  const _RangeRow({required this.min, required this.max, required this.onChanged});
  final TextEditingController min, max;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget box(TextEditingController c, String label) => Expanded(
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)],
        decoration: InputDecoration(labelText: label, isDense: true),
        onChanged: (_) => onChanged(),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [box(min, l.adsFilterMin), const SizedBox(width: 12), box(max, l.adsFilterMax)]),
    );
  }
}
