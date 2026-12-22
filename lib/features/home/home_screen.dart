import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart';
import '../ads/ads_repository.dart';
import '../auth/session.dart';
import '../jobs/job_card.dart';
import '../jobs/jobs_repository.dart';
import '../notifications/notifications_repository.dart';
import '../onboarding/home_city.dart';

/// A few of each for the home sliders, in the home city when one is picked.
final homeJobsProvider = FutureProvider.autoDispose.family<List<JobCard>, String?>(
  (ref, city) async => (await ref.watch(jobsRepositoryProvider).list(JobQuery(city: city, sort: 'newest'), page: 1, size: 8)).$1,
);
final homeAdsProvider = FutureProvider.autoDispose.family<List<ListingCard>, String?>(
  (ref, city) async => (await ref.watch(adsRepositoryProvider).list(ListingQuery(city: city, sort: 'newest'), page: 1, size: 8)).$1,
);

/// Where each vertical opens: its own list (same paths as the web).
String verticalPath(String vertical) => switch (vertical) {
  'jobs' => '/jobs',
  'local_jobs' => '/local-jobs',
  _ => '/ads/$vertical',
};

/// Home (prototype #/): greeting, city, the verticals, then fresh jobs and ads near you.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    final city = ref.watch(homeCityProvider);
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final unread = ref.watch(notificationUnreadProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(homeJobsProvider(city?.slug));
            ref.invalidate(homeAdsProvider(city?.slug));
            await ref.read(homeJobsProvider(city?.slug).future);
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
                child: Row(
                  children: [
                    const QjLogoMark(size: 34),
                    const SizedBox(width: 10),
                    _CityPill(name: city?.name),
                    const Spacer(),
                    IconButton(
                      tooltip: context.l10n.homeSearch,
                      onPressed: () => context.push('/ads'),
                      icon: QjIcon(QjIcons.search, size: 22, color: c.ink2),
                    ),
                    IconButton(
                      // the count is read out with the button's name
                      tooltip: unread > 0 ? context.l10n.homeNotificationsUnread(unread) : context.l10n.homeNotifications,
                      onPressed: () => context.push('/notifications'),
                      icon: Badge(
                        isLabelVisible: unread > 0,
                        label: Text(unread > 99 ? '99+' : '$unread'),
                        backgroundColor: c.rose,
                        child: QjIcon(QjIcons.bell, size: 22, color: c.ink2),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: Semantics(
                  header: true,
                  child: Text(
                    me == null ? context.l10n.homeGuestTitle : _greeting(context.l10n, me.name.split(' ').first),
                    style: context.text.headlineMedium,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(city == null ? context.l10n.homeWhatsNew : context.l10n.homeWhatsNewIn(city.name), style: context.text.bodyMedium),
              ),
              const SizedBox(height: 16),
              _Verticals(options: enums.options(Enums.vertical)),
              if (me == null) const _GuestCard(),
              SectionHeader(
                city == null ? context.l10n.homeLatestJobs : context.l10n.homeJobsIn(city.name),
                actionLabel: context.l10n.homeAllJobs,
                onAction: () => context.go('/jobs'),
              ),
              _Slider(
                height: 196,
                value: ref.watch(homeJobsProvider(city?.slug)),
                onRetry: () => ref.invalidate(homeJobsProvider(city?.slug)),
                builder: (job) => JobCardTile(job, width: 290),
              ),
              SectionHeader(
                city == null ? context.l10n.homeFreshAds : context.l10n.homeFreshAdsNear,
                actionLabel: context.l10n.homeSeeAll,
                onAction: () => context.push('/ads'),
              ),
              _Slider(
                height: 292,
                value: ref.watch(homeAdsProvider(city?.slug)),
                onRetry: () => ref.invalidate(homeAdsProvider(city?.slug)),
                builder: (ad) => AdCardTile(ad, width: 190),
              ),
              const _Footer(),
            ],
          ),
        ),
      ),
    );
  }

  static String _greeting(AppLocalizations l, String name) {
    final h = DateTime.now().hour;
    return h < 12 ? l.homeGoodMorning(name) : (h < 17 ? l.homeGoodAfternoon(name) : l.homeGoodEvening(name));
  }
}

/// Links at the end of home, as the old app's footer had (Disclaimer & sources among them).
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget link(String label, String path) => TextButton(onPressed: () => context.push(path), child: Text(label));
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [link(l.accountHelp, '/support'), link(l.accountSafety, '/safety'), link(l.accountDisclaimer, '/disclaimer')],
      ),
    );
  }
}

class _CityPill extends StatelessWidget {
  const _CityPill({this.name});
  final String? name;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Material(
      color: c.surface2,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.push('/onboarding'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              QjIcon(QjIcons.pin, size: 16, color: c.ink2),
              const SizedBox(width: 6),
              Text(name ?? context.l10n.homePickCity, style: context.text.labelLarge),
              const SizedBox(width: 4),
              QjIcon(QjIcons.down, size: 16, color: c.ink2),
            ],
          ),
        ),
      ),
    );
  }
}

class _Verticals extends StatelessWidget {
  const _Verticals({required this.options});
  final List<EnumOption> options;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return SizedBox(
      height: 98,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final o = options[i];
          return SizedBox(
            width: 80,
            child: InkWell(
              borderRadius: BorderRadius.circular(QjRadius.md),
              onTap: () => context.push(verticalPath(o.value)),
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(QjRadius.lg),
                      border: Border.all(color: c.line),
                    ),
                    child: QjIcon(verticalIcons[o.value] ?? QjIcons.grid, size: 24, color: c.cobalt),
                  ),
                  const SizedBox(height: 6),
                  Text(o.label, style: context.text.labelMedium, maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GuestCard extends StatelessWidget {
  const _GuestCard();

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [c.cobalt, c.sky], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(QjRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.homeOneAccount, style: context.text.titleLarge?.copyWith(color: Colors.white)),
          const SizedBox(height: 4),
          Text(context.l10n.homeOneAccountBody, style: context.text.bodyMedium?.copyWith(color: Colors.white)),
          const SizedBox(height: 14),
          Row(
            children: [
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: c.cobaltDeep, minimumSize: const Size(0, 44)),
                onPressed: () => context.push('/auth/register'),
                child: Text(context.l10n.commonCreateAccount),
              ),
              const SizedBox(width: 8),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: () => context.push('/auth/login'),
                child: Text(context.l10n.commonLogIn),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Slider<T> extends StatelessWidget {
  const _Slider({required this.height, required this.value, required this.onRetry, required this.builder});
  final double height;
  final AsyncValue<List<T>> value;
  final VoidCallback onRetry;
  final Widget Function(T item) builder;

  @override
  Widget build(BuildContext context) => SizedBox(
    // grows with the phone's text size so the cards are never cut off
    height: MediaQuery.textScalerOf(context).scale(height),
    // compact states: the full-page ones do not fit in a slider row
    child: switch (value) {
      AsyncData(value: final items) when items.isEmpty => Center(child: Text(context.l10n.homeNothingYet, style: context.text.bodyMedium)),
      AsyncData(value: final items) => ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, i) => builder(items[i]),
      ),
      AsyncError(:final error) => Center(
        child: TextButton.icon(onPressed: onRetry, icon: const QjIcon(QjIcons.refresh, size: 16), label: Text(errorText(error))),
      ),
      _ => const LoadingState(),
    },
  );
}
