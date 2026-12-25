import 'dart:math' as math;

import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/motion.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/profile_nudge.dart';
import '../ads/ad_card.dart';
import '../ads/ads_repository.dart';
import '../auth/session.dart';
import '../growth/growth_cards.dart';
import '../growth/growth_repository.dart';
import '../jobs/job_card.dart';
import '../jobs/jobs_repository.dart';
import '../local_jobs/local_job_card.dart';
import '../local_jobs/local_jobs_repository.dart';
import '../matching/matching_repository.dart';
import '../notifications/notifications_repository.dart';
import '../onboarding/home_city.dart';
import '../tools/site_page.dart';

/// A few of each for the home sliders with the real total, in the home city when one is picked.
typedef HomeRows<T> = ({List<T> rows, int total});

final homeJobsProvider = FutureProvider.autoDispose.family<HomeRows<JobCard>, String?>((ref, city) async {
  final (rows, total) = await ref.watch(jobsRepositoryProvider).list(JobQuery(city: city, sort: 'newest'), page: 1, size: 8);
  return (rows: rows, total: total);
});
final homeLocalProvider = FutureProvider.autoDispose.family<HomeRows<LocalJobCard>, String?>((ref, city) async {
  final res = await ref.watch(localJobsRepositoryProvider).list(LocalJobQuery(city: city, sort: 'newest'), page: 1, size: 8);
  return (rows: res.rows, total: res.total);
});
final homeAdsProvider = FutureProvider.autoDispose.family<HomeRows<ListingCard>, String?>((ref, city) async {
  final (rows, total) = await ref.watch(adsRepositoryProvider).list(ListingQuery(city: city, sort: 'newest'), page: 1, size: 8);
  return (rows: rows, total: total);
});

/// Where each vertical opens: its own list (same paths as the web).
String verticalPath(String vertical) => switch (vertical) {
  'jobs' => '/jobs',
  'local_jobs' => '/local-jobs',
  _ => '/ads/$vertical',
};

/// Home: a sky band (night blue in dark) with the headline, the 3D town and search, then every category with its 3D
/// picture, what the app is for, fresh jobs, daily work and ads, and the trust promises.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    final city = ref.watch(homeCityProvider);
    final enums = ref.watch(enumsProvider);
    final l = context.l10n;
    final jobs = ref.watch(homeJobsProvider(city?.slug));
    final local = ref.watch(homeLocalProvider(city?.slug));
    final ads = ref.watch(homeAdsProvider(city?.slug));
    final picks = ref.watch(listingPicksProvider(city?.slug)).value;
    Widget? count<T>(AsyncValue<HomeRows<T>> rows, String Function(int n) words) => switch (rows.value?.total) {
      final n? when n > 0 => CountUp(
        n,
        format: (n) => Fmt.counted(n, words),
        style: context.text.bodyMedium?.copyWith(color: context.qj.ink3),
      ),
      _ => null,
    };

    return Scaffold(
      // the status bar strip keeps the band's colour, so scrolled content never runs under the clock and icons
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: systemBars(Theme.of(context).brightness),
        child: Column(
          children: [
            Container(height: MediaQuery.paddingOf(context).top, color: _band(context)),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(homeJobsProvider(city?.slug));
                  ref.invalidate(homeAdsProvider(city?.slug));
                  ref.invalidate(homeLocalProvider(city?.slug));
                  ref.invalidate(listingPicksProvider(city?.slug));
                  ref.invalidate(festivalProvider);
                  await ref.read(homeJobsProvider(city?.slug).future);
                },
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    _Hero(greeting: me == null ? null : _greeting(l, me.name.split(' ').first), city: city?.name),
                    const FestivalCard(),
                    if (me == null) const _GuestCard() else const ProfileNudgeCard(),
                    SectionHeader(l.homeExplore),
                    _Categories(options: enums.options(Enums.vertical)),
                    const Rise(child: _Banners()),
                    SectionHeader(
                      city == null ? l.homeLatestJobs : l.homeJobsIn(city.name),
                      note: count(jobs, l.jobsCount),
                      actionLabel: l.homeAllJobs,
                      onAction: () => context.go('/jobs'),
                    ),
                    Rise(
                      child: _Slider(
                        height: 172,
                        value: jobs,
                        onRetry: () => ref.invalidate(homeJobsProvider(city?.slug)),
                        builder: (job) => JobCardTile(job, width: 290),
                      ),
                    ),
                    SectionHeader(
                      l.homeLocalWork,
                      note: count(local, l.ljCount),
                      actionLabel: l.homeAllLocalWork,
                      onAction: () => context.push('/local-jobs'),
                    ),
                    Rise(
                      child: _Slider(
                        height: 184,
                        value: local,
                        onRetry: () => ref.invalidate(homeLocalProvider(city?.slug)),
                        builder: (job) => LocalJobCardTile(job, width: 290),
                      ),
                    ),
                    // "Picked for you": ads from what the person looked at, or popular nearby; nothing while it loads
                    if (picks != null && picks.items.isNotEmpty) ...[
                      SectionHeader(picks.personal ? l.matchPicked : l.matchPopular),
                      Rise(child: CardRail(children: [for (final ad in picks.items) AdCardTile(ad, width: 190)])),
                    ],
                    SectionHeader(
                      city == null ? l.homeFreshAds : l.homeFreshAdsNear,
                      note: count(ads, l.adsCount),
                      actionLabel: l.homeSeeAll,
                      onAction: () => context.push('/ads'),
                    ),
                    Rise(
                      child: _Slider(
                        height: 276,
                        value: ads,
                        onRetry: () => ref.invalidate(homeAdsProvider(city?.slug)),
                        builder: (ad) => AdCardTile(ad, width: 190),
                      ),
                    ),
                    const Rise(child: _Trust()),
                    const _Footer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _greeting(AppLocalizations l, String name) {
    final h = DateTime.now().hour;
    return h < 12 ? l.homeGoodMorning(name) : (h < 17 ? l.homeGoodAfternoon(name) : l.homeGoodEvening(name));
  }
}

bool _night(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// The band behind the hero and the status bar: sky by day, night blue in dark.
Color _band(BuildContext context) => _night(context) ? QjTokensDark.sky50 : QjTokensLight.sky;

/// Text and icons on it: ink on sky (never white on sky), light on the night blue.
Color _onBand(BuildContext context) => _night(context) ? QjTokensDark.ink : QjTokensLight.onSky;

class _Hero extends ConsumerWidget {
  const _Hero({this.greeting, this.city});
  final String? greeting, city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final l = context.l10n;
    final unread = ref.watch(notificationUnreadProvider);
    final on = _onBand(context);
    final head = context.text.displaySmall?.copyWith(color: on, fontSize: 38, height: 1.02, letterSpacing: -1.2);
    // each stays on its own line: long words or a big text size make it smaller, not two lines
    Widget line(String words) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(words, style: head),
    );

    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (greeting != null)
          Rise(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(greeting!, style: context.text.titleMedium?.copyWith(color: on)),
            ),
          ),
        Semantics(
          header: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Rise(index: 1, child: line(l.homeHeroLine1)),
              Rise(index: 2, child: line(l.homeHeroLine2)),
              Rise(
                index: 3,
                // a line under the words, not through the low letters as a text underline is (g, p and most of Urdu)
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: _night(context) ? QjTokensDark.sky : QjTokensLight.white, width: 5)),
                  ),
                  child: line(l.homeHeroLine3),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Rise(
          index: 4,
          child: Text(l.homeHeroSub, style: context.text.bodyLarge?.copyWith(color: on.withValues(alpha: 0.85))),
        ),
      ],
    );

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 44),
          decoration: BoxDecoration(
            color: _band(context),
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // on a tablet the rail beside it has the logo
                  if (MediaQuery.sizeOf(context).width < 600) ...[QjLogoMark(size: 36, onSky: !_night(context)), const SizedBox(width: 10)],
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
                      textColor: QjTokensLight.white,
                      child: QjIcon(QjIcons.bell, size: 24, color: on),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, box) => box.maxWidth < 560
                    ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [words, const _Town()])
                    : Row(
                        children: [
                          Expanded(flex: 5, child: words),
                          const SizedBox(width: 16),
                          const Expanded(flex: 6, child: _Town()),
                        ],
                      ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 0,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Rise(index: 5, child: _SearchCapsule(hint: l.homeSearchHint)),
            ),
          ),
        ),
      ],
    );
  }
}

/// The 3D town with a pin per area. The pins drop onto it one after the other, float for a while, then rest (an endless
/// animation would keep the phone drawing). A tap on a pin opens that area.
class _Town extends ConsumerStatefulWidget {
  const _Town();

  @override
  ConsumerState<_Town> createState() => _TownState();
}

class _TownState extends ConsumerState<_Town> with TickerProviderStateMixin {
  /// Picture, the area it opens (null: every ad), and where its tip stands on the town (parts of its width and height).
  static const _pins = [
    ('job', 'jobs', 0.215, 0.18),
    ('home', 'property', 0.55, 0.05),
    ('shop', null, 0.745, 0.37),
    ('service', 'services', 0.90, 0.53),
    ('bike', 'bikes', 0.30, 0.75),
    ('phone', 'mobiles', 0.50, 0.83),
  ];
  static const _step = 0.11, _fall = 0.4;

  late final _drop = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
  late final _float = AnimationController(vsync: this, duration: const Duration(seconds: 3));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _drop.value = 1;
      _float.stop();
    } else if (_drop.isDismissed) {
      _drop.forward();
      _float.repeat(count: 6);
    }
  }

  @override
  void dispose() {
    _drop.dispose();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    return LayoutBuilder(
      builder: (context, box) {
        final w = math.min(box.maxWidth, 520.0);
        final h = w * 575 / 974;
        // at least a fingertip wide
        final pin = math.max(w * 0.155, 46.0);
        // room above the roofs for the highest pin
        final top = pin * 0.9;
        return Center(
          child: SizedBox(
            width: w,
            height: h + top,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(top: top, width: w, height: h, child: Image.asset('assets/images/scenes/town.webp', excludeFromSemantics: true)),
                for (final (i, (name, vertical, x, y)) in _pins.indexed)
                  Positioned(
                    left: w * x - pin / 2,
                    top: top + h * y - pin,
                    width: pin,
                    height: pin,
                    child: AnimatedBuilder(
                      animation: Listenable.merge([_drop, _float]),
                      builder: (_, child) {
                        final t = ((_drop.value - i * _step) / _fall).clamp(0.0, 1.0);
                        final bob = math.sin((_float.value + i / _pins.length) * 2 * math.pi) * 3;
                        return Opacity(
                          opacity: math.min(1, t * 3),
                          child: Transform.translate(offset: Offset(0, -70 * (1 - Curves.bounceOut.transform(t)) + bob), child: child),
                        );
                      },
                      child: Semantics(
                        button: true,
                        label: vertical == null ? context.l10n.adsBuySellRent : enums.label(Enums.vertical, vertical),
                        child: PressScale(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => context.push(vertical == null ? '/ads' : verticalPath(vertical)),
                            child: Art('pins/$name', size: pin),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SearchCapsule extends StatelessWidget {
  const _SearchCapsule({required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Material(
      color: c.surface,
      shape: _night(context) ? StadiumBorder(side: BorderSide(color: c.lineStrong)) : const StadiumBorder(),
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
            padding: const EdgeInsetsDirectional.fromSTEB(20, 7, 7, 7),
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
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: c.chosen, shape: BoxShape.circle),
                  child: QjIcon(QjIcons.arrowR, size: 18, color: c.onChosen),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Every category as a tile with its 3D picture, all the same size: three to a row (nine areas fill three full rows),
/// picture above the name on a phone and beside it where there is room.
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
          final wide = w >= 170;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final (i, o) in options.indexed)
                Rise(
                  index: i ~/ 3,
                  child: SizedBox(
                    width: w,
                    child: TapCard(
                      onTap: () => context.push(verticalPath(o.value)),
                      child: Padding(
                        padding: wide ? const EdgeInsets.all(12) : const EdgeInsets.fromLTRB(4, 12, 4, 8),
                        child: Flex(
                          direction: wide ? Axis.horizontal : Axis.vertical,
                          mainAxisSize: wide ? MainAxisSize.max : MainAxisSize.min,
                          children: [
                            Art(verticalArt(o.value), size: 60),
                            SizedBox(width: wide ? 12 : 0, height: 6),
                            // room for two lines on every tile, so a row of tiles keeps one height
                            Flexible(
                              flex: wide ? 1 : 0,
                              child: SizedBox(
                                height: MediaQuery.textScalerOf(context).scale(36),
                                child: Align(
                                  alignment: wide ? AlignmentDirectional.centerStart : Alignment.center,
                                  child: Text(
                                    o.label,
                                    style: context.text.labelMedium?.copyWith(color: c.ink, height: 1.25),
                                    maxLines: 2,
                                    textAlign: wide ? TextAlign.start : TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ],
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

/// What the app is for, one slim banner each: jobs, local work, buying and selling, staying safe.
class _Banners extends ConsumerWidget {
  const _Banners();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final items = [
      ('jobs', l.onbJobsTitle, () => context.go('/jobs')),
      ('local-work', l.onbLocalTitle, () => context.push('/local-jobs')),
      ('buy-sell', l.onbSellTitle, () => context.push('/ads')),
      ('safe-rewards', l.homeTrust1Title, () => openWebPage(context, ref, 'safety')),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: SizedBox(
        height: MediaQuery.textScalerOf(context).scale(140),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(width: 12),
          itemBuilder: (_, i) {
            final (picture, title, open) = items[i];
            return SizedBox(
              width: 290,
              child: InkCard(
                padding: EdgeInsets.zero,
                onTap: open,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 12, 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: context.text.titleLarge?.copyWith(color: QjTokensLight.white),
                              ),
                            ),
                            const QjIcon(QjIcons.arrowR, size: 22, color: QjTokensLight.sky),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 132,
                      child: ClipRRect(
                        borderRadius: const BorderRadiusDirectional.horizontal(start: Radius.circular(QjRadius.xl)),
                        child: Image.asset(
                          'assets/images/intro/$picture.webp',
                          fit: BoxFit.cover,
                          // the people and things stand in the lower half of these pictures
                          alignment: const Alignment(0, 0.7),
                          cacheWidth: (132 * MediaQuery.devicePixelRatioOf(context)).round(),
                          excludeFromSemantics: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// The three promises with their 3D pictures: stacked on a phone, side by side on a tablet.
class _Trust extends StatelessWidget {
  const _Trust();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final items = [
      ('verified-employer', l.homeTrust1Title, l.homeTrust1),
      ('private-chat', l.homeTrust2Title, l.homeTrust2),
      ('free-post', l.homeTrust3Title, l.homeTrust3),
    ];
    Widget words(String title, String text) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.text.titleMedium),
        const SizedBox(height: 2),
        Text(text, style: context.text.bodyMedium),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(l.homeTrustTitle),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: LayoutBuilder(
                builder: (context, box) => box.maxWidth < 560
                    ? Column(
                        children: [
                          for (final (art, title, text) in items)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Row(
                                children: [
                                  Art('features/$art', size: 72),
                                  const SizedBox(width: 14),
                                  Expanded(child: words(title, text)),
                                ],
                              ),
                            ),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final (i, (art, title, text)) in items.indexed) ...[
                            if (i > 0) const SizedBox(width: 20),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [Art('features/$art', size: 96), const SizedBox(height: 10), words(title, text)],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Links at the end of home, as the old app's footer had (Disclaimer & sources among them). They open the website.
class _Footer extends ConsumerWidget {
  const _Footer();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    Widget link(String label, String page) => TextButton(onPressed: () => openWebPage(context, ref, page), child: Text(label));
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [
          link(l.accountHelp, 'support'),
          link(l.accountSafety, 'safety'),
          link(l.accountDisclaimer, 'disclaimer'),
          link(l.accountPrivacyPolicy, 'privacy'),
          link(l.accountTerms, 'terms'),
        ],
      ),
    );
  }
}

class _CityPill extends StatelessWidget {
  const _CityPill({this.name});
  final String? name;

  @override
  Widget build(BuildContext context) {
    final on = _onBand(context);
    return Material(
      color: QjTokensLight.white.withValues(alpha: _night(context) ? 0.12 : 0.7),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.push('/onboarding'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              QjIcon(QjIcons.pin, size: 16, color: on),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  name ?? context.l10n.homePickCity,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelLarge?.copyWith(color: on),
                ),
              ),
              const SizedBox(width: 4),
              QjIcon(QjIcons.down, size: 16, color: on),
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
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
    child: InkCard(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 12, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.homeOneAccount, style: context.text.headlineSmall?.copyWith(color: QjTokensLight.white)),
                const SizedBox(height: 4),
                Text(context.l10n.homeOneAccountBody, style: context.text.bodyMedium?.copyWith(color: QjTokensDark.ink2)),
                const SizedBox(height: 14),
                // wraps when the two labels are long (Urdu, Malayalam) instead of overflowing
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(minimumSize: const Size(0, 46), padding: const EdgeInsets.symmetric(horizontal: 18)),
                      onPressed: () => context.push('/auth/register'),
                      child: Text(context.l10n.commonCreateAccount),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(foregroundColor: QjTokensLight.sky300),
                      onPressed: () => context.push('/auth/login'),
                      child: Text(context.l10n.commonLogIn),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Art('states/welcome', size: 104),
        ],
      ),
    ),
  );
}

class _Slider<T> extends StatelessWidget {
  const _Slider({required this.height, required this.value, required this.onRetry, required this.builder});
  final double height;
  final AsyncValue<HomeRows<T>> value;
  final VoidCallback onRetry;
  final Widget Function(T item) builder;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    // the usual height while it loads, so the page does not jump; the cards may need more
    constraints: BoxConstraints(minHeight: MediaQuery.textScalerOf(context).scale(height)),
    // compact states: the full-page ones do not fit in a slider row; one cross-fades into the next
    child: AnimatedSwitcher(
      duration: Duration(milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 260),
      child: switch (value) {
        AsyncData(value: (:final rows, total: _)) when rows.isEmpty => Center(
          heightFactor: 1,
          child: Text(context.l10n.homeNothingYet, style: context.text.bodyMedium),
        ),
        AsyncData(value: (:final rows, total: _)) => CardRail(
          key: const ValueKey('rows'),
          children: [for (final row in rows) builder(row)],
        ),
        AsyncError(:final error) => Center(
          key: const ValueKey('error'),
          heightFactor: 1,
          child: TextButton.icon(onPressed: onRetry, icon: const QjIcon(QjIcons.refresh, size: 16), label: Text(errorText(error))),
        ),
        _ => Padding(
          key: const ValueKey('wait'),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SkeletonCards(label: context.l10n.commonLoading, count: 1),
        ),
      },
    ),
  );
}
