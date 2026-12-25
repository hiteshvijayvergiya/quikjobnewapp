import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ads/banner_ads.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import '../onboarding/home_city.dart';
import '../saved/alerts_repository.dart';
import '../saved/alerts_screen.dart';
import 'job_card.dart';
import 'jobs_repository.dart';

/// Career jobs (prototype #/jobs, web /jobs): search, type and work-mode chips, sort, endless list.
class JobsListScreen extends ConsumerStatefulWidget {
  const JobsListScreen({super.key, this.initialQuery});

  /// From a link like /jobs?q=driver.
  final String? initialQuery;

  @override
  ConsumerState<JobsListScreen> createState() => _JobsListScreenState();
}

class _JobsListScreenState extends ConsumerState<JobsListScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  late JobQuery _query;
  int? _total;

  @override
  void initState() {
    super.initState();
    _query = JobQuery(q: widget.initialQuery, city: ref.read(homeCityProvider)?.slug);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(JobQuery q) => setState(() {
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
            children: [for (final o in enums.options(Enums.jobSort)) RadioListTile<String>(value: o.value, title: Text(o.label))],
          ),
        ),
      ),
    );
    if (picked != null) _set(_query.copyWith(sort: picked));
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final pageSize = ref.watch(settingsProvider).jobsPageSize;
    final repo = ref.watch(jobsRepositoryProvider);
    final city = ref.watch(homeCityProvider);
    final me = ref.watch(sessionProvider).value;
    // job alerts are for job seekers; a guest is asked to log in first
    final canAlert = me == null || me.isSeeker;
    final filters = {'q': _query.q, 'city': _query.city, 'workMode': _query.workMode, 'type': _query.type};

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        PageTitle(context.l10n.jobsFindNext, line: _total == null ? '' : Fmt.counted(_total!, context.l10n.jobsCount)),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'jobs', label: Text(enums.label(Enums.vertical, 'jobs')), icon: const QjIcon(QjIcons.brief, size: 16)),
              ButtonSegment(value: 'local_jobs', label: Text(enums.label(Enums.vertical, 'local_jobs')), icon: const QjIcon(QjIcons.hand, size: 16)),
            ],
            selected: const {'jobs'},
            showSelectedIcon: false,
            onSelectionChanged: (s) {
              if (s.first == 'local_jobs') context.push('/local-jobs');
            },
          ),
        ),
        SearchBox(
          controller: _search,
          hint: context.l10n.jobsSearchHint,
          clearTooltip: context.l10n.jobsClearSearch,
          onSubmitted: (v) => _set(_query.copyWith(q: v)),
          onClear: () => _set(_query.copyWith(q: '')),
        ),
        ChipRow(
          children: [
            if (city != null)
              PickChip(
                city.name,
                icon: QjIcons.pin,
                on: _query.city != null,
                onTap: () => _set(_query.city == null ? _query.copyWith(city: city.slug) : _query.copyWith(clearCity: true)),
              ),
            for (final o in enums.options(Enums.employmentType))
              PickChip(
                o.label,
                on: _query.type.contains(o.value),
                onTap: () => _set(_query.copyWith(type: _toggle(_query.type, o.value))),
              ),
            for (final o in enums.options(Enums.workMode))
              PickChip(
                o.label,
                on: _query.workMode.contains(o.value),
                onTap: () => _set(_query.copyWith(workMode: _toggle(_query.workMode, o.value))),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 8, 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: () => _pickSort(enums),
                icon: const QjIcon(QjIcons.sort, size: 16),
                label: Text(enums.label(Enums.jobSort, _query.sort ?? 'relevance')),
              ),
              if (canAlert)
                IconButton(
                  tooltip: context.l10n.alertsCreate,
                  // the API needs at least one filter to alert on
                  onPressed: alertQuery(filters).isEmpty ? null : () => createAlert(context, ref, AlertKind.jobs, filters, from: '/jobs'),
                  icon: const QjIcon(QjIcons.bell, size: 20),
                ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PagedList<JobCard>(
          queryKey: _query,
          header: header,
          load: (page) async {
            final res = await repo.list(_query, page: page, size: pageSize);
            if (page == 1 && mounted) ref.read(trackerProvider).search(_query.q, vertical: 'jobs', city: _query.city, results: res.$2);
            if (mounted) ref.read(trackerProvider).listView(vertical: 'jobs', city: _query.city, results: res.$1.length, page: page);
            if (mounted && _total != res.$2) setState(() => _total = res.$2);
            return res;
          },
          adPlace: 'jobs_list',
          adEvery: ref.watch(feedEveryProvider('jobs_list')),
          itemBuilder: (context, job) => JobCardTile(job),
          empty: EmptyState(icon: QjIcons.search, title: context.l10n.jobsNoMatch, message: context.l10n.jobsNoMatchBody),
        ),
      ),
    );
  }
}
