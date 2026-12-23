import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart';
import '../ads/ads_repository.dart';
import '../ads/my_ads_repository.dart';
import '../auth/session.dart';
import '../jobs/job_card.dart';
import '../jobs/jobs_repository.dart';

enum SavedTab { ads, jobs }

/// Saved (web `/saved/ads` and `/employee/saved-jobs`, prototype #/saved): the ads and jobs the person saved, newest
/// first, each with a heart to unsave it. The jobs tab is for job seekers only, as the API's saved-jobs routes are.
class SavedScreen extends ConsumerStatefulWidget {
  const SavedScreen({super.key, this.tab = SavedTab.ads});
  final SavedTab tab;

  @override
  ConsumerState<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends ConsumerState<SavedScreen> {
  late var _tab = widget.tab;
  final _totals = <SavedTab, int>{};

  /// Bumped to load the list again after an unsave.
  var _round = 0;

  Future<void> _unsave(SavedTab tab, int id) async {
    try {
      if (tab == SavedTab.ads) {
        await ref.read(adsRepositoryProvider).setSaved(id, false);
      } else {
        await ref.read(jobsRepositoryProvider).setSaved(id, false);
      }
      if (!mounted) return;
      showMessage(context, context.l10n.savedRemoved);
      setState(() => _round++);
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    }
  }

  void _loaded(SavedTab tab, int page, int total) {
    if (page == 1 && mounted && _totals[tab] != total) setState(() => _totals[tab] = total);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final seeker = ref.watch(sessionProvider).value?.isSeeker ?? false;
    final tab = seeker ? _tab : SavedTab.ads;
    final total = _totals[tab];

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (seeker)
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                for (final (t, label) in [(SavedTab.ads, context.l10n.savedTabAds), (SavedTab.jobs, context.l10n.savedTabJobs)])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(_totals[t] == null ? label : '$label ${_totals[t]}'),
                      selected: tab == t,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _tab = t),
                      labelStyle: TextStyle(color: tab == t ? QjTokensLight.onSky : context.qj.ink2, fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),
        if (total != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            child: Text(tab == SavedTab.ads ? context.l10n.savedAdsCount(total) : context.l10n.savedJobsCount(total), style: context.text.bodyMedium),
          ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/account'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(context.l10n.savedTitle),
      ),
      body: tab == SavedTab.ads
          ? PagedList(
              key: const ValueKey('saved-ads'),
              queryKey: ('ads', _round),
              header: header,
              load: (page) async {
                final res = await ref.read(myAdsRepositoryProvider).saved(page: page, size: s.listingsPageSize);
                _loaded(SavedTab.ads, page, res.$2);
                return res;
              },
              itemBuilder: (context, ad) => _WithHeart(
                key: ValueKey('saved-ad-${ad.id}'),
                label: context.l10n.savedRemoveItem(ad.title),
                onUnsave: () => _unsave(SavedTab.ads, ad.id),
                child: AdRowTile(ad),
              ),
              empty: EmptyState(
                icon: QjIcons.heart,
                title: context.l10n.savedNoAds,
                message: context.l10n.savedNoAdsBody,
                action: FilledButton(onPressed: () => context.go('/ads'), child: Text(context.l10n.savedBrowseAds)),
              ),
            )
          : PagedList(
              key: const ValueKey('saved-jobs'),
              queryKey: ('jobs', _round),
              header: header,
              load: (page) async {
                final res = await ref.read(jobsRepositoryProvider).saved(page: page, size: s.jobsPageSize);
                _loaded(SavedTab.jobs, page, res.$2);
                return res;
              },
              itemBuilder: (context, job) => _WithHeart(
                key: ValueKey('saved-job-${job.id}'),
                label: context.l10n.savedRemoveItem(job.title),
                onUnsave: () => _unsave(SavedTab.jobs, job.id),
                child: JobCardTile(job),
              ),
              empty: EmptyState(
                icon: QjIcons.bookmark,
                title: context.l10n.savedNoJobs,
                message: context.l10n.savedNoJobsBody,
                action: FilledButton(onPressed: () => context.go('/jobs'), child: Text(context.l10n.savedFindJobs)),
              ),
            ),
    );
  }
}

/// A saved card with a filled heart in its corner that unsaves it.
class _WithHeart extends StatelessWidget {
  const _WithHeart({super.key, required this.child, required this.label, required this.onUnsave});
  final Widget child;
  final String label;
  final VoidCallback onUnsave;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      child,
      PositionedDirectional(
        end: 6,
        bottom: 6,
        child: IconButton.filledTonal(
          tooltip: label,
          isSelected: true,
          onPressed: onUnsave,
          icon: QjIcon(QjIcons.heart, size: 18, color: context.qj.rose),
        ),
      ),
    ],
  );
}
