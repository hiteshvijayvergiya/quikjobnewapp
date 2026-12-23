import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/profile_nudge.dart';
import '../ads/ad_card.dart';
import '../ads/ads_repository.dart';
import '../auth/session.dart';
import '../jobs/job_card.dart';
import '../jobs/jobs_repository.dart';
import '../local_jobs/local_job_card.dart';
import '../local_jobs/local_jobs_repository.dart';
import '../notifications/notifications_repository.dart';
import '../onboarding/home_city.dart';

/// A few of each for the home sliders, in the home city when one is picked.
final homeJobsProvider = FutureProvider.autoDispose.family<List<JobCard>, String?>(
  (ref, city) async => (await ref.watch(jobsRepositoryProvider).list(JobQuery(city: city, sort: 'newest'), page: 1, size: 8)).$1,
);
final homeLocalProvider = FutureProvider.autoDispose.family<List<LocalJobCard>, String?>(
  (ref, city) async => (await ref.watch(localJobsRepositoryProvider).list(LocalJobQuery(city: city, sort: 'newest'), page: 1, size: 8)).rows,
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

/// Home, like the web home (mockup W01): a sky band with the headline, photos and search, then every
/// category with its 3D art, fresh jobs, daily work and ads, and the trust promises.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    final city = ref.watch(homeCityProvider);
    final enums = ref.watch(enumsProvider);
    final l = context.l10n;

    return Scaffold(
      // the status bar strip stays sky, so scrolled content never runs under the clock and icons
      body: Column(
        children: [
          Container(height: MediaQuery.paddingOf(context).top, color: context.qj.sky),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(homeJobsProvider(city?.slug));
                ref.invalidate(homeAdsProvider(city?.slug));
                ref.invalidate(homeLocalProvider(city?.slug));
                await ref.read(homeJobsProvider(city?.slug).future);
              },
              child: ListView(
                padding: const EdgeInsets.only(bottom: 24),
                children: [
                  _Hero(greeting: me == null ? null : _greeting(l, me.name.split(' ').first), city: city?.name),
                  if (me == null) const _GuestCard() else const ProfileNudgeCard(),
                  SectionHeader(l.homeExplore),
                  _Categories(options: enums.options(Enums.vertical)),
                  SectionHeader(
                    city == null ? l.homeLatestJobs : l.homeJobsIn(city.name),
                    actionLabel: l.homeAllJobs,
                    onAction: () => context.go('/jobs'),
                  ),
                  _Slider(
                    height: 196,
                    value: ref.watch(homeJobsProvider(city?.slug)),
                    onRetry: () => ref.invalidate(homeJobsProvider(city?.slug)),
                    builder: (job) => JobCardTile(job, width: 290),
                  ),
                  SectionHeader(l.homeLocalWork, actionLabel: l.homeAllLocalWork, onAction: () => context.push('/local-jobs')),
                  _Slider(
                    height: 184,
                    value: ref.watch(homeLocalProvider(city?.slug)),
                    onRetry: () => ref.invalidate(homeLocalProvider(city?.slug)),
                    builder: (job) => LocalJobCardTile(job, width: 290),
                  ),
                  SectionHeader(city == null ? l.homeFreshAds : l.homeFreshAdsNear, actionLabel: l.homeSeeAll, onAction: () => context.push('/ads')),
                  _Slider(
                    height: 292,
                    value: ref.watch(homeAdsProvider(city?.slug)),
                    onRetry: () => ref.invalidate(homeAdsProvider(city?.slug)),
                    builder: (ad) => AdCardTile(ad, width: 190),
                  ),
                  const _Trust(),
                  const _Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _greeting(AppLocalizations l, String name) {
    final h = DateTime.now().hour;
    return h < 12 ? l.homeGoodMorning(name) : (h < 17 ? l.homeGoodAfternoon(name) : l.homeGoodEvening(name));
  }
}

/// Text and icons on sky surfaces are always ink, in both themes (never white on sky).
const _onSky = QjTokensLight.onSky;

/// Rises and fades in once, a little after the one before it. Shown at once when the phone asks for less motion.
class _Rise extends StatelessWidget {
  const _Rise({required this.index, required this.child});
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final start = (index * 0.12).clamp(0.0, 0.6);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1100),
      curve: Interval(start, (start + 0.55).clamp(0.0, 1.0), curve: Curves.easeOutCubic),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 18 * (1 - t)), child: child),
      ),
      child: child,
    );
  }
}

class _Hero extends ConsumerWidget {
  const _Hero({this.greeting, this.city});
  final String? greeting, city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final l = context.l10n;
    final unread = ref.watch(notificationUnreadProvider);
    final head = context.text.displaySmall?.copyWith(color: _onSky, fontSize: 38, height: 1.0, letterSpacing: -1.4);
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 52),
          decoration: BoxDecoration(
            color: c.sky,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(QjRadius.xl)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const QjLogoMark(size: 34, onSky: true),
                  const SizedBox(width: 10),
                  // a long city or language must not push the bell off screen
                  // Expanded + start alignment keeps the bell at the far edge on wide screens too
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _CityPill(name: city),
                    ),
                  ),
                  IconButton(
                    // the count is read out with the button's name
                    tooltip: unread > 0 ? l.homeNotificationsUnread(unread) : l.homeNotifications,
                    onPressed: () => context.push('/notifications'),
                    icon: Badge(
                      isLabelVisible: unread > 0,
                      label: Text(unread > 99 ? '99+' : '$unread'),
                      backgroundColor: c.rose,
                      child: const QjIcon(QjIcons.bell, size: 22, color: _onSky),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              if (greeting != null)
                _Rise(
                  index: 0,
                  child: Text(greeting!, style: context.text.titleMedium?.copyWith(color: _onSky)),
                ),
              Semantics(
                header: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Rise(index: 0, child: Text(l.homeHeroLine1, style: head)),
                    _Rise(index: 1, child: Text(l.homeHeroLine2, style: head)),
                    _Rise(
                      index: 2,
                      child: Text(
                        l.homeHeroLine3,
                        style: head?.copyWith(decoration: TextDecoration.underline, decorationColor: QjTokensLight.white, decorationThickness: 3),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _Rise(
                index: 3,
                child: Text(l.homeHeroSub, style: context.text.bodyLarge?.copyWith(color: _onSky.withValues(alpha: 0.82))),
              ),
              const SizedBox(height: 18),
              const _Rise(index: 4, child: _Collage()),
            ],
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 0,
          child: _Rise(index: 5, child: _SearchCapsule(hint: l.homeSearchHint)),
        ),
      ],
    );
  }
}

/// Real photos of the people the app is for, overlapped like the web's collage. Decorative.
class _Collage extends StatelessWidget {
  const _Collage();

  static const _photos = [('login-scooter', -4.0), ('interview', 3.0), ('home-family', -2.0)];

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth * 0.44;
        final h = w * 10 / 16;
        return SizedBox(
          height: h + 34,
          child: Stack(
            children: [
              for (final (i, (name, deg)) in _photos.indexed)
                Positioned(
                  left: i * (box.maxWidth - w) / 2,
                  top: i.isOdd ? 0 : 30,
                  child: Transform.rotate(
                    angle: deg * 3.14159 / 180,
                    child: Container(
                      width: w,
                      height: h,
                      decoration: BoxDecoration(
                        color: QjTokensLight.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: QjTokensLight.white, width: 4),
                        boxShadow: [BoxShadow(color: QjTokensLight.skyShade.withValues(alpha: 0.25), blurRadius: 24, offset: Offset(0, 12))],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset('assets/images/photos/$name.webp', fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}

class _SearchCapsule extends StatelessWidget {
  const _SearchCapsule({required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Material(
      color: c.surface,
      shape: StadiumBorder(side: BorderSide(color: c.line)),
      elevation: 8,
      shadowColor: QjTokensLight.skyShade.withValues(alpha: 0.33),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.push('/ads'),
        child: Semantics(
          button: true,
          label: hint,
          excludeSemantics: true,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 8, 8, 8),
            child: Row(
              children: [
                QjIcon(QjIcons.search, size: 20, color: c.ink3),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    hint,
                    style: context.text.bodyLarge?.copyWith(color: c.ink3),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: _onSky, shape: BoxShape.circle),
                  child: const QjIcon(QjIcons.arrowR, size: 18, color: QjTokensLight.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The 3D art per vertical (same files as the web's assets/v2/categories).
String _verticalArt(String vertical) => 'assets/images/categories/${vertical == 'local_jobs' ? 'local-work' : vertical}.webp';

/// Every category as a tile with its 3D art, three to a row (nine areas fill three full rows).
class _Categories extends StatelessWidget {
  const _Categories({required this.options});
  final List<EnumOption> options;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, box) {
          const gap = 10.0;
          final w = (box.maxWidth - gap * 2) / 3;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final (i, o) in options.indexed)
                _Rise(
                  index: i ~/ 3,
                  child: SizedBox(
                    width: w,
                    child: Material(
                      color: c.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(QjRadius.lg),
                        side: BorderSide(color: c.line),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(QjRadius.lg),
                        onTap: () => context.push(verticalPath(o.value)),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(4, 12, 4, 10),
                          child: Column(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(color: c.cobalt50, shape: BoxShape.circle),
                                child: Image.asset(
                                  _verticalArt(o.value),
                                  width: 40,
                                  height: 40,
                                  errorBuilder: (_, _, _) => QjIcon(verticalIcons[o.value] ?? QjIcons.grid, size: 24, color: c.cobalt),
                                ),
                              ),
                              const SizedBox(height: 6),
                              // room for two lines on every tile, so a row of tiles keeps one height
                              SizedBox(
                                height: MediaQuery.textScalerOf(context).scale(36),
                                child: Center(
                                  child: Text(
                                    o.label,
                                    style: context.text.labelMedium?.copyWith(color: c.ink),
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// The three promises, on sky like the web's trust band.
class _Trust extends StatelessWidget {
  const _Trust();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final items = [
      (QjIcons.shield, l.homeTrust1Title, l.homeTrust1),
      (QjIcons.chat, l.homeTrust2Title, l.homeTrust2),
      (QjIcons.tag, l.homeTrust3Title, l.homeTrust3),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 28, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: context.qj.sky, borderRadius: BorderRadius.circular(QjRadius.xl)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(l.homeTrustTitle, style: context.text.headlineSmall?.copyWith(color: _onSky)),
          ),
          const SizedBox(height: 14),
          for (final (icon, title, text) in items)
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: QjTokensLight.white.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(QjRadius.md)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: _onSky, borderRadius: BorderRadius.circular(QjRadius.sm)),
                    child: QjIcon(icon, size: 18, color: QjTokensLight.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: context.text.titleSmall?.copyWith(color: _onSky)),
                        const SizedBox(height: 2),
                        Text(text, style: context.text.bodySmall?.copyWith(color: _onSky.withValues(alpha: 0.8))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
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
    return Material(
      color: QjTokensLight.white.withValues(alpha: 0.7),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.push('/onboarding'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const QjIcon(QjIcons.pin, size: 16, color: _onSky),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  name ?? context.l10n.homePickCity,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelLarge?.copyWith(color: _onSky),
                ),
              ),
              const SizedBox(width: 4),
              const QjIcon(QjIcons.down, size: 16, color: _onSky),
            ],
          ),
        ),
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
        color: c.cobalt50,
        border: Border.all(color: c.cobalt100),
        borderRadius: BorderRadius.circular(QjRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.homeOneAccount, style: context.text.titleLarge),
          const SizedBox(height: 4),
          Text(context.l10n.homeOneAccountBody, style: context.text.bodyMedium),
          const SizedBox(height: 14),
          // wraps when the two labels are long (Urdu, Malayalam) instead of overflowing
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                onPressed: () => context.push('/auth/register'),
                child: Text(context.l10n.commonCreateAccount),
              ),
              TextButton(onPressed: () => context.push('/auth/login'), child: Text(context.l10n.commonLogIn)),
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
