import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/config/shared_consts.g.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../onboarding/home_city.dart';
import 'local_job_card.dart';
import 'local_jobs_repository.dart';
import '../../l10n/l10n.dart';

/// Local jobs (prototype #/jobs?tab=local, web `/local-jobs/list` and `/local-jobs/category/<slug>`):
/// search, worker needed / looking for work, category, city, urgent, verified and shift chips, sort, endless list.
class LocalJobsListScreen extends ConsumerStatefulWidget {
  const LocalJobsListScreen({super.key, this.initialQuery, this.category, this.city, this.postType});

  /// From links like `/local-jobs/list?q=driver&city=indore&post_type=hiring` or `/local-jobs/category/<slug>`.
  final String? initialQuery, category, city, postType;

  @override
  ConsumerState<LocalJobsListScreen> createState() => _LocalJobsListScreenState();
}

class _LocalJobsListScreenState extends ConsumerState<LocalJobsListScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late LocalJobQuery _query;
  int? _total;
  var _categories = const <Facet>[];
  var _cities = const <Facet>[];

  @override
  void initState() {
    super.initState();
    final postType = widget.postType;
    _query = LocalJobQuery(
      q: widget.initialQuery,
      category: widget.category,
      city: widget.city ?? ref.read(homeCityProvider)?.slug,
      postType: ref.read(enumsProvider).options(Enums.localJobPostType).any((o) => o.value == postType) ? postType : null,
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(LocalJobQuery q) => setState(() {
    _query = q;
    _total = null;
  });

  Set<String> _toggle(Set<String> set, String v) => set.contains(v) ? ({...set}..remove(v)) : {...set, v};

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
              // "nearest" needs the device position, which this screen does not ask for yet
              for (final o in enums.options(Enums.localJobSort))
                if (o.value != 'nearest') RadioListTile<String>(value: o.value, title: Text(o.label)),
            ],
          ),
        ),
      ),
    );
    if (picked != null) _set(_query.copyWith(sort: picked));
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final pageSize = ref.watch(settingsProvider).localJobsPageSize;
    final repo = ref.watch(localJobsRepositoryProvider);
    final home = ref.watch(homeCityProvider);
    final q = _query;

    // the home city is always offered; a city from a link shows by its facet name
    final cityChoices = <(String, String)>[
      if (home != null) (home.slug, home.name),
      if (q.city != null && q.city != home?.slug) (q.city!, _cities.where((f) => f.value == q.city).firstOrNull?.label ?? _named(q.city!)),
    ];

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
          child: Text(context.l10n.ljListIntro, style: context.text.bodyMedium),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            maxLength: FieldMax.search,
            onSubmitted: (v) => _set(q.copyWith(q: v)),
            decoration: InputDecoration(
              counterText: '',
              hintText: context.l10n.ljSearchHint,
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
              suffixIcon: ClearIfText(
                controller: _search,
                child: IconButton(
                  tooltip: context.l10n.ljClearSearch,
                  onPressed: () {
                    _search.clear();
                    _set(q.copyWith(q: ''));
                  },
                  icon: const QjIcon(QjIcons.x, size: 16),
                ),
              ),
            ),
          ),
        ),
        _ChipRow(
          children: [
            _chip(context.l10n.notifAll, q.postType == null, () => _set(q.copyWith(clearPostType: true))),
            for (final o in enums.options(Enums.localJobPostType)) _chip(o.label, q.postType == o.value, () => _set(q.copyWith(postType: o.value))),
            for (final (slug, name) in cityChoices)
              _chip(name, q.city == slug, () => _set(q.city == slug ? q.copyWith(clearCity: true) : q.copyWith(city: slug)), icon: QjIcons.pin),
            _chip(context.l10n.ljUrgent, q.urgent, () => _set(q.copyWith(urgent: !q.urgent)), icon: QjIcons.zap),
            _chip(context.l10n.ljVerifiedNumber, q.verified, () => _set(q.copyWith(verified: !q.verified)), icon: QjIcons.shield),
            for (final o in enums.options(Enums.localJobShift))
              _chip(o.label, q.shift.contains(o.value), () => _set(q.copyWith(shift: _toggle(q.shift, o.value)))),
          ],
        ),
        if (_categories.isNotEmpty || q.category != null)
          _ChipRow(
            children: [
              // a category from a link stays on screen even when no post has it right now
              if (q.category != null && !_categories.any((f) => f.value == q.category))
                _chip(_named(q.category!), true, () => _set(q.copyWith(clearCategory: true))),
              for (final f in _categories)
                _chip(
                  '${f.label} (${f.count})',
                  q.category == f.value,
                  () => _set(q.category == f.value ? q.copyWith(clearCategory: true) : q.copyWith(category: f.value)),
                ),
            ],
          ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          child: Row(
            children: [
              Expanded(child: Text(_total == null ? '' : context.l10n.ljCount(_total!), style: context.text.titleMedium)),
              TextButton.icon(
                onPressed: () => _pickSort(enums),
                icon: const QjIcon(QjIcons.sort, size: 16),
                label: Text(enums.label(Enums.localJobSort, q.sort ?? 'relevance')),
              ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(enums.label(Enums.vertical, 'local_jobs')),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: FilledButton.icon(
              onPressed: () => context.push('/local-jobs/post'),
              icon: const QjIcon(QjIcons.plus, size: 16, color: QjTokensLight.onSky),
              label: Text(context.l10n.navPost),
            ),
          ),
        ],
      ),
      body: PagedList<LocalJobCard>(
        queryKey: q,
        header: header,
        load: (page) async {
          final res = await repo.list(q, page: page, size: pageSize);
          if (page == 1 && mounted) {
            ref.read(trackerProvider).search(q.q, vertical: 'local_jobs', category: q.category, city: q.city, results: res.total);
            setState(() {
              _categories = res.categories;
              _cities = res.cities;
            });
          }
          if (mounted && _total != res.total) setState(() => _total = res.total);
          return (res.rows, res.total);
        },
        adEvery: ref.watch(appBannerProvider)?.feedEvery,
        itemBuilder: (context, job) => LocalJobCardTile(job),
        empty: EmptyState(
          icon: QjIcons.search,
          title: context.l10n.ljNoMatch,
          message: q.q?.trim().isNotEmpty ?? false ? context.l10n.ljNothingFor(q.q!.trim()) : context.l10n.ljTryFewerFilters,
        ),
      ),
    );
  }

  Widget _chip(String label, bool on, VoidCallback toggle, {String? icon}) => FilterChip(
    avatar: icon == null ? null : QjIcon(icon, size: 14, color: on ? QjTokensLight.onSky : context.qj.ink2),
    showCheckmark: icon == null,
    label: Text(label),
    selected: on,
    onSelected: (_) => toggle(),
    labelStyle: TextStyle(color: on ? QjTokensLight.onSky : context.qj.ink2, fontWeight: FontWeight.w600),
  );
}

/// A slug from a link, shown readably until the facets name it: house-help -> House help.
String _named(String slug) {
  final s = slug.replaceAll('-', ' ');
  return s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _ChipRow extends StatelessWidget {
  const _ChipRow({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 44,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: children.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (_, i) => children[i],
    ),
  );
}
