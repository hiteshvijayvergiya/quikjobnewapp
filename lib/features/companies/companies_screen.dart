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
import '../../l10n/l10n.dart';
import '../jobs/job_card.dart';
import '../local_jobs/local_job_form_parts.dart' show pickPlace;
import '../local_jobs/my_local_jobs_repository.dart';
import 'companies_repository.dart';

/// Companies (web `/companies`): every active company, searched by name and narrowed by industry and city.
class CompaniesScreen extends ConsumerStatefulWidget {
  const CompaniesScreen({super.key, this.initialQuery});

  /// From links like `/companies?q=infosys`.
  final String? initialQuery;

  @override
  ConsumerState<CompaniesScreen> createState() => _CompaniesScreenState();
}

class _CompaniesScreenState extends ConsumerState<CompaniesScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late var _query = CompanyQuery(q: widget.initialQuery);
  int? _total;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(CompanyQuery q) => setState(() {
    _query = q;
    _total = null;
  });

  Future<void> _pickIndustry() async {
    final picked = await showModalBottomSheet<Industry?>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: Consumer(
          builder: (context, ref, _) => AsyncBody(
            value: ref.watch(industriesProvider),
            onRetry: () => ref.invalidate(industriesProvider),
            data: (list) => ListView(
              children: [
                for (final i in list)
                  ListTile(
                    title: Text(i.name),
                    trailing: i == _query.industry ? QjIcon(QjIcons.check, size: 18, color: context.qj.mint) : null,
                    onTap: () => Navigator.pop(context, i),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked != null) _set(CompanyQuery(q: _query.q, industry: picked, city: _query.city));
  }

  Future<void> _pickCity() async {
    final p = await pickPlace(
      context,
      title: context.l10n.companyCity,
      placeholder: context.l10n.companyTypeCity,
      search: ref.read(myLocalJobsRepositoryProvider).cities,
    );
    if (p != null && p.slug != null) _set(CompanyQuery(q: _query.q, industry: _query.industry, city: (slug: p.slug!, name: p.name)));
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final repo = ref.watch(companiesRepositoryProvider);
    final c = context.qj;
    final q = _query;
    final filtered = (q.q?.trim().isNotEmpty ?? false) || q.industry != null || q.city != null;

    Widget filter(String label, String? picked, String icon, VoidCallback pick, VoidCallback clear) => InputChip(
      avatar: QjIcon(icon, size: 14, color: picked != null ? QjTokensLight.onSky : c.ink2),
      label: Text(picked ?? label),
      selected: picked != null,
      showCheckmark: false,
      onPressed: pick,
      onDeleted: picked != null ? clear : null,
      deleteButtonTooltipMessage: context.l10n.companyClearFilter(label),
      labelStyle: TextStyle(color: picked != null ? QjTokensLight.onSky : c.ink2, fontWeight: FontWeight.w600),
    );

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
          child: Text(context.l10n.companyIntro, style: context.text.bodyMedium),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            controller: _search,
            maxLength: FieldMax.search,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) => _set(CompanyQuery(q: v, industry: q.industry, city: q.city)),
            decoration: InputDecoration(
              hintText: context.l10n.companyNameHint,
              counterText: '',
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
              suffixIcon: ClearIfText(
                controller: _search,
                child: IconButton(
                  tooltip: context.l10n.jobsClearSearch,
                  onPressed: () {
                    _search.clear();
                    _set(CompanyQuery(industry: q.industry, city: q.city));
                  },
                  icon: const QjIcon(QjIcons.x, size: 16),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              filter(context.l10n.companyIndustry, q.industry?.name, QjIcons.building, _pickIndustry, () => _set(CompanyQuery(q: q.q, city: q.city))),
              filter(context.l10n.companyCity, q.city?.name, QjIcons.pin, _pickCity, () => _set(CompanyQuery(q: q.q, industry: q.industry))),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Text(_total == null ? '' : context.l10n.companiesFound(_total!), style: context.text.titleMedium),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/jobs'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(context.l10n.companiesTitle),
      ),
      body: PagedList<Company>(
        queryKey: _query,
        header: header,
        load: (page) async {
          final res = await repo.list(q, page: page, size: s.jobsPageSize);
          if (page == 1 && mounted) {
            ref.read(trackerProvider).search(q.q, vertical: 'jobs', city: q.city?.slug, results: res.$2);
            if (_total != res.$2) setState(() => _total = res.$2);
          }
          return res;
        },
        adEvery: ref.watch(appBannerProvider)?.feedEvery,
        itemBuilder: (context, co) => CompanyTile(co),
        empty: EmptyState(
          icon: QjIcons.building,
          title: filtered ? context.l10n.companiesNoMatch : context.l10n.companiesNoneYet,
          message: filtered ? context.l10n.companiesNoMatchBody : context.l10n.companiesNoneYetBody,
          action: filtered
              ? OutlinedButton(
                  onPressed: () {
                    _search.clear();
                    _set(const CompanyQuery());
                  },
                  child: Text(context.l10n.companiesClearAll),
                )
              : null,
        ),
      ),
    );
  }
}

/// A company row (web CompanyCard): logo, name, verified mark, industry and city, open jobs.
class CompanyTile extends ConsumerWidget {
  const CompanyTile(this.company, {super.key});
  final Company company;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final co = company;
    final c = context.qj;
    final meta = [?co.industry, ?co.city, if (co.size != null) enums.label(Enums.companySize, co.size)].join(' · ');
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/companies/${co.slug}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CompanyBadge(co.name, logoUrl: co.logoUrl, size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(co.name, style: context.text.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                        if (co.verified) ...[
                          const SizedBox(width: 4),
                          QjIcon(QjIcons.shield, size: 14, color: c.mint, semanticLabel: context.l10n.jobsVerifiedCompany),
                        ],
                      ],
                    ),
                    if (meta.isNotEmpty) Text(meta, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.companyOpenJobs(co.openJobs),
                      style: context.text.bodySmall?.copyWith(color: co.openJobs > 0 ? c.mint : c.ink3, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              QjIcon(QjIcons.right, size: 16, color: c.ink3),
            ],
          ),
        ),
      ),
    );
  }
}
