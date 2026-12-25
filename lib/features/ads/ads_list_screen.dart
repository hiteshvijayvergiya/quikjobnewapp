import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../onboarding/home_city.dart';
import '../saved/alerts_repository.dart';
import '../saved/alerts_screen.dart';
import 'ad_card.dart';
import 'ad_filters_sheet.dart';
import 'ads_repository.dart';

/// Marketplace search (prototype #/search, web /ads and `/ads/<vertical>`): verticals, search, sort, list.
class AdsListScreen extends ConsumerStatefulWidget {
  const AdsListScreen({super.key, this.vertical, this.initialQuery, this.category, this.city});
  final String? vertical;

  /// A category's path inside the vertical, kept until another vertical is picked.
  final String? category;

  /// Instead of the home city.
  final String? city;
  final String? initialQuery;

  @override
  ConsumerState<AdsListScreen> createState() => _AdsListScreenState();
}

class _AdsListScreenState extends ConsumerState<AdsListScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late ListingQuery _query;
  int? _total;

  /// Ads outside the city when the city has few (listings.fallback_below); set after the first page.
  Future<List<ListingCard>>? _nearby;

  /// Job verticals have their own screens; the marketplace shows the rest.
  static const _notAds = {'jobs', 'local_jobs'};

  @override
  void initState() {
    super.initState();
    _query = ListingQuery(
      q: widget.initialQuery,
      vertical: widget.vertical,
      city: widget.city ?? ref.read(homeCityProvider)?.slug,
      filters: AdFilters(category: widget.category),
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set({
    String? q,
    String? vertical,
    bool clearVertical = false,
    String? city,
    bool clearCity = false,
    String? sort,
    AdFilters? filters,
  }) => setState(() {
    _query = ListingQuery(
      q: q ?? _query.q,
      vertical: clearVertical ? null : vertical ?? _query.vertical,
      city: clearCity ? null : city ?? _query.city,
      sort: sort ?? _query.sort,
      // another vertical has other sections and fields
      filters: filters ?? (clearVertical || vertical != null ? const AdFilters() : _query.filters),
    );
    _total = null;
    _nearby = null;
  });

  Future<void> _pickFilters() async {
    final picked = await showAdFilters(context, _query);
    if (picked != null) _set(filters: picked);
  }

  Future<void> _pickSort(EnumRegistry enums) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: RadioGroup<String>(
          groupValue: _query.sort ?? 'relevance',
          onChanged: (v) => Navigator.pop(context, v),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // "nearest" needs the device location, which this pass does not ask for
              for (final o in enums.options(Enums.listingSort).where((o) => o.value != 'nearest'))
                RadioListTile<String>(value: o.value, title: Text(o.label)),
            ],
          ),
        ),
      ),
    );
    if (picked != null) _set(sort: picked);
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final pageSize = ref.watch(settingsProvider).listingsPageSize;
    final repo = ref.watch(adsRepositoryProvider);
    final city = ref.watch(homeCityProvider);
    final verticals = enums.options(Enums.vertical).where((o) => !_notAds.contains(o.value)).toList();
    final filters = _query.toFilters();
    final applied = _query.filters.count;
    final title = _query.vertical == null ? context.l10n.adsBuySellRent : enums.label(Enums.vertical, _query.vertical);

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(title, line: _total == null ? '' : Fmt.counted(_total!, context.l10n.adsCount)),
        SearchBox(
          controller: _search,
          hint: context.l10n.adsSearchHint,
          clearTooltip: context.l10n.adsClearSearch,
          onSubmitted: (v) => _set(q: v),
          onClear: () => _set(q: ''),
        ),
        ChipRow(
          children: [
            if (city != null)
              PickChip(
                city.name,
                icon: QjIcons.pin,
                on: _query.city != null,
                onTap: () => _query.city != null ? _set(clearCity: true) : _set(city: city.slug),
              ),
            for (final o in verticals)
              PickChip(
                o.label,
                icon: verticalIcons[o.value],
                on: _query.vertical == o.value,
                onTap: () => _query.vertical == o.value ? _set(clearVertical: true) : _set(vertical: o.value),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 8, 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Wrap(
                  children: [
                    TextButton.icon(
                      onPressed: _pickFilters,
                      icon: const QjIcon(QjIcons.sliders, size: 16),
                      label: Text(applied == 0 ? context.l10n.adsFilters : context.l10n.adsFiltersOn(applied)),
                    ),
                    TextButton.icon(
                      onPressed: () => _pickSort(enums),
                      icon: const QjIcon(QjIcons.sort, size: 16),
                      label: Text(enums.label(Enums.listingSort, _query.sort ?? 'relevance')),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: context.l10n.alertsSaveSearch,
                // the API needs at least one filter to save
                onPressed: alertQuery(filters).isEmpty
                    ? null
                    : () => createAlert(context, ref, AlertKind.ads, filters, from: widget.vertical == null ? '/ads' : '/ads/${widget.vertical}'),
                icon: const QjIcon(QjIcons.bookmark, size: 20),
              ),
            ],
          ),
        ),
      ],
    );

    return ListPage(
      title: title,
      back: '/',
      body: PagedList<ListingCard>(
        queryKey: _query,
        header: header,
        load: (page) async {
          final res = await repo.list(_query, page: page, size: pageSize);
          if (page == 1 && mounted) ref.read(trackerProvider).search(_query.q, vertical: _query.vertical, city: _query.city, results: res.$2);
          if (mounted) ref.read(trackerProvider).listView(vertical: _query.vertical, city: _query.city, results: res.$1.length, page: page);
          if (mounted && _total != res.$2) setState(() => _total = res.$2);
          final below = ref.read(settingsProvider).listingsFallbackBelow;
          if (page == 1 && mounted && _query.city != null && res.$2 < below) {
            // a block body: an arrow would hand setState the Future and fail in debug builds
            setState(() {
              _nearby = repo.nearby(_query);
            });
          }
          return res;
        },
        adPlace: 'market_list',
        adEvery: ref.watch(feedEveryProvider('market_list')),
        itemBuilder: (context, ad) => AdRowTile(ad),
        footer: _nearby == null ? null : _NearbyAds(_nearby!, city: city?.slug == _query.city ? city!.name : _query.city!),
        empty: EmptyState(icon: QjIcons.search, title: context.l10n.adsNoMatch, message: context.l10n.adsNoMatchBody),
      ),
    );
  }
}

/// "More ads near `city`": the same search in other cities, nearest first, under a short list.
class _NearbyAds extends StatelessWidget {
  const _NearbyAds(this.ads, {required this.city});
  final Future<List<ListingCard>> ads;
  final String city;

  @override
  Widget build(BuildContext context) => FutureBuilder<List<ListingCard>>(
    future: ads,
    builder: (context, snap) {
      final rows = snap.data ?? const [];
      // a failed or empty extra list just stays away: the main list already answered
      if (rows.isEmpty) return const SizedBox.shrink();
      final text = Theme.of(context).textTheme;
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(header: true, child: Text(context.l10n.adsMoreNear(city), style: text.titleMedium)),
            const SizedBox(height: 4),
            Text(context.l10n.adsMoreNearBody, style: text.bodySmall),
            const SizedBox(height: 12),
            for (final ad in rows) Padding(padding: const EdgeInsets.only(bottom: 12), child: AdRowTile(ad)),
          ],
        ),
      );
    },
  );
}
