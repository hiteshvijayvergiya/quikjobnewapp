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
    final c = context.qj;
    final me = ref.watch(sessionProvider).value;
    // job alerts are for job seekers; a guest is asked to log in first
    final canAlert = me == null || me.isSeeker;
    final filters = {'q': _query.q, 'city': _query.city, 'workMode': _query.workMode, 'type': _query.type};

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Semantics(header: true, child: Text(context.l10n.jobsFindNext, style: context.text.headlineMedium)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) => _set(_query.copyWith(q: v)),
            decoration: InputDecoration(
              hintText: context.l10n.jobsSearchHint,
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
              suffixIcon: ClearIfText(
                controller: _search,
                child: IconButton(
                  tooltip: context.l10n.jobsClearSearch,
                  onPressed: () {
                    _search.clear();
                    _set(_query.copyWith(q: ''));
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
              if (city != null) ...[
                FilterChip(
                  avatar: QjIcon(QjIcons.pin, size: 14, color: _query.city != null ? QjTokensLight.onSky : c.ink2),
                  label: Text(city.name),
                  selected: _query.city != null,
                  onSelected: (on) => _set(on ? _query.copyWith(city: city.slug) : _query.copyWith(clearCity: true)),
                  labelStyle: TextStyle(color: _query.city != null ? QjTokensLight.onSky : c.ink2, fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 8),
              ],
              for (final o in enums.options(Enums.employmentType)) ...[
                _chip(o, _query.type.contains(o.value), () => _set(_query.copyWith(type: _toggle(_query.type, o.value)))),
                const SizedBox(width: 8),
              ],
              for (final o in enums.options(Enums.workMode)) ...[
                _chip(o, _query.workMode.contains(o.value), () => _set(_query.copyWith(workMode: _toggle(_query.workMode, o.value)))),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          child: Row(
            children: [
              Expanded(child: Text(_total == null ? '' : context.l10n.jobsCount(_total!), style: context.text.titleMedium)),
              if (canAlert)
                // icon only: with a label the count wrapped onto two lines on a phone
                IconButton(
                  tooltip: context.l10n.alertsCreate,
                  // the API needs at least one filter to alert on
                  onPressed: alertQuery(filters).isEmpty ? null : () => createAlert(context, ref, AlertKind.jobs, filters, from: '/jobs'),
                  icon: const QjIcon(QjIcons.bell, size: 20),
                ),
              TextButton.icon(
                onPressed: () => _pickSort(enums),
                icon: const QjIcon(QjIcons.sort, size: 16),
                label: Text(enums.label(Enums.jobSort, _query.sort ?? 'relevance')),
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
            if (mounted && _total != res.$2) setState(() => _total = res.$2);
            return res;
          },
          adEvery: ref.watch(appBannerProvider)?.feedEvery,
          itemBuilder: (context, job) => JobCardTile(job),
          empty: EmptyState(icon: QjIcons.search, title: context.l10n.jobsNoMatch, message: context.l10n.jobsNoMatchBody),
        ),
      ),
    );
  }

  Widget _chip(EnumOption o, bool on, VoidCallback toggle) => FilterChip(
    label: Text(o.label),
    selected: on,
    onSelected: (_) => toggle(),
    labelStyle: TextStyle(color: on ? QjTokensLight.onSky : context.qj.ink2, fontWeight: FontWeight.w600),
  );
}
