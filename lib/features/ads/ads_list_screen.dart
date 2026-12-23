import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../onboarding/home_city.dart';
import '../saved/alerts_repository.dart';
import '../saved/alerts_screen.dart';
import 'ad_card.dart';
import 'ads_repository.dart';

/// Marketplace search (prototype #/search, web /ads and `/ads/<vertical>`): verticals, search, sort, list.
class AdsListScreen extends ConsumerStatefulWidget {
  const AdsListScreen({super.key, this.vertical, this.initialQuery});
  final String? vertical;
  final String? initialQuery;

  @override
  ConsumerState<AdsListScreen> createState() => _AdsListScreenState();
}

class _AdsListScreenState extends ConsumerState<AdsListScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late ListingQuery _query;
  int? _total;

  /// Job verticals have their own screens; the marketplace shows the rest.
  static const _notAds = {'jobs', 'local_jobs'};

  @override
  void initState() {
    super.initState();
    _query = ListingQuery(q: widget.initialQuery, vertical: widget.vertical, city: ref.read(homeCityProvider)?.slug);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set({String? q, String? vertical, bool clearVertical = false, String? city, bool clearCity = false, String? sort}) => setState(() {
    _query = ListingQuery(
      q: q ?? _query.q,
      vertical: clearVertical ? null : vertical ?? _query.vertical,
      city: clearCity ? null : city ?? _query.city,
      sort: sort ?? _query.sort,
    );
    _total = null;
  });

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
    final c = context.qj;
    final verticals = enums.options(Enums.vertical).where((o) => !_notAds.contains(o.value)).toList();
    final filters = {'q': _query.q, 'vertical': _query.vertical, 'city': _query.city};
    final title = _query.vertical == null ? context.l10n.adsBuySellRent : enums.label(Enums.vertical, _query.vertical);

    Widget chip(String label, bool on, VoidCallback onTap, {String? icon}) => Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: FilterChip(
        avatar: icon == null ? null : QjIcon(icon, size: 14, color: on ? QjTokensLight.onSky : c.ink2),
        label: Text(label),
        selected: on,
        onSelected: (_) => onTap(),
        labelStyle: TextStyle(color: on ? QjTokensLight.onSky : c.ink2, fontWeight: FontWeight.w600),
      ),
    );

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) => _set(q: v),
            decoration: InputDecoration(
              hintText: context.l10n.adsSearchHint,
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
              suffixIcon: ClearIfText(
                controller: _search,
                child: IconButton(
                  tooltip: context.l10n.adsClearSearch,
                  onPressed: () {
                    _search.clear();
                    _set(q: '');
                  },
                  icon: const QjIcon(QjIcons.x, size: 16),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              if (city != null)
                chip(city.name, _query.city != null, () => _query.city != null ? _set(clearCity: true) : _set(city: city.slug), icon: QjIcons.pin),
              for (final o in verticals)
                chip(
                  o.label,
                  _query.vertical == o.value,
                  () => _query.vertical == o.value ? _set(clearVertical: true) : _set(vertical: o.value),
                  icon: verticalIcons[o.value],
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          child: Row(
            children: [
              Expanded(child: Text(_total == null ? '' : context.l10n.adsCount(_total!), style: context.text.titleMedium)),
              // icon only: with a label the count wrapped onto two lines on a phone
              IconButton(
                tooltip: context.l10n.alertsSaveSearch,
                // the API needs at least one filter to save
                onPressed: alertQuery(filters).isEmpty
                    ? null
                    : () => createAlert(context, ref, AlertKind.ads, filters, from: widget.vertical == null ? '/ads' : '/ads/${widget.vertical}'),
                icon: const QjIcon(QjIcons.bookmark, size: 20),
              ),
              TextButton.icon(
                onPressed: () => _pickSort(enums),
                icon: const QjIcon(QjIcons.sort, size: 16),
                label: Text(enums.label(Enums.listingSort, _query.sort ?? 'relevance')),
              ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
      ),
      body: PagedList<ListingCard>(
        queryKey: _query,
        header: header,
        load: (page) async {
          final res = await repo.list(_query, page: page, size: pageSize);
          if (page == 1 && mounted) ref.read(trackerProvider).search(_query.q, vertical: _query.vertical, city: _query.city, results: res.$2);
          if (mounted && _total != res.$2) setState(() => _total = res.$2);
          return res;
        },
        adEvery: ref.watch(appBannerProvider)?.feedEvery,
        itemBuilder: (context, ad) => AdRowTile(ad),
        empty: EmptyState(icon: QjIcons.search, title: context.l10n.adsNoMatch, message: context.l10n.adsNoMatchBody),
      ),
    );
  }
}
