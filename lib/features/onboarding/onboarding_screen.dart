import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/locale.dart';
import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'home_city.dart';

/// First run: four photo slides (jobs, local work, buy/sell, safe + rewards), then "Where are you?" with
/// popular cities and search. The prototype's role and skills steps need multi-role accounts, which the API does not have yet.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

typedef _Slide = ({String image, String title, String body});

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  var _pages = PageController();
  var _page = 0;
  var _atCity = false;
  var _query = '';
  City? _picked;
  Timer? _debounce;

  static const _images = ['jobs', 'local-work', 'buy-sell', 'safe-rewards'];

  @override
  void initState() {
    super.initState();
    _picked = ref.read(homeCityProvider);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // decode every slide up front so the first swipe does not flash
    for (final i in _images) {
      precacheImage(AssetImage('assets/images/intro/$i.webp'), context);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _pages.dispose();
    super.dispose();
  }

  List<_Slide> _slides(AppLocalizations l) => [
    (image: _images[0], title: l.onbJobsTitle, body: l.onbJobsBody),
    (image: _images[1], title: l.onbLocalTitle, body: l.onbLocalBody),
    (image: _images[2], title: l.onbSellTitle, body: l.onbSellBody),
    (image: _images[3], title: l.onbSafeTitle, body: l.onbSafeBody),
  ];

  Future<void> _finish() async {
    if (_picked != null) await ref.read(homeCityProvider.notifier).set(_picked);
    await ref.read(onboardingDoneProvider.notifier).finish();
    if (mounted) context.go('/');
  }

  void _next(int count) {
    if (_page >= count - 1) {
      setState(() => _atCity = true);
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _pages.jumpToPage(_page + 1);
    } else {
      _pages.nextPage(duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
    }
  }

  // the PageView left the tree on the city step, so it comes back on a new controller at the last slide
  void _backToSlides() => setState(() {
    _pages.dispose();
    _pages = PageController(initialPage: _page);
    _atCity = false;
  });

  @override
  Widget build(BuildContext context) => _atCity ? _cityStep() : _intro();

  Widget _intro() {
    final l = context.l10n;
    final slides = _slides(l);
    final last = _page == slides.length - 1;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView(controller: _pages, onPageChanged: (i) => setState(() => _page = i), children: [for (final s in slides) _SlideView(s)]),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
                child: Row(
                  children: [
                    QjLogo(name: ref.watch(settingsProvider).siteName, size: 28),
                    const Spacer(),
                    const _LanguageButton(),
                    TextButton(onPressed: () => setState(() => _atCity = true), child: Text(l.onbSkip)),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              // darkens only the bottom of the photo so the dots and button read on any picture
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x00000000), Color(0x99000000)]),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _Dots(count: slides.length, current: _page, active: Colors.white, idle: Colors.white54),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => _next(slides.length),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [Text(last ? l.onbGetStarted : l.onbNext), const SizedBox(width: 8), const QjIcon(QjIcons.arrowR, size: 16)],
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
      ),
    );
  }

  Widget _cityStep() => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
            child: Row(
              children: [
                QjLogo(name: ref.watch(settingsProvider).siteName, size: 28),
                const Spacer(),
                TextButton(onPressed: _finish, child: Text(context.l10n.onbSkip)),
              ],
            ),
          ),
          Expanded(child: _city()),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Row(
              children: [
                TextButton.icon(onPressed: _backToSlides, icon: const QjIcon(QjIcons.arrowL, size: 16), label: Text(context.l10n.commonBack)),
                const Spacer(),
                FilledButton(
                  onPressed: _finish,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [Text(context.l10n.onbGoHome), const SizedBox(width: 8), const QjIcon(QjIcons.arrowR, size: 16)],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _city() {
    final cities = ref.watch(citySearchProvider(_query));
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(QjRadius.xl),
          child: Image.asset('assets/images/il-location.jpg', height: 160, fit: BoxFit.cover, excludeFromSemantics: true),
        ),
        const SizedBox(height: 20),
        Semantics(header: true, child: Text(context.l10n.onbWhereTitle, style: context.text.headlineMedium)),
        const SizedBox(height: 6),
        Text(context.l10n.onbWhereBody, style: context.text.bodyMedium),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: context.l10n.onbSearchCity,
            prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
          ),
          textInputAction: TextInputAction.search,
          onChanged: (v) {
            _debounce?.cancel();
            _debounce = Timer(const Duration(milliseconds: 300), () => setState(() => _query = v));
          },
        ),
        const SizedBox(height: 16),
        switch (cities) {
          AsyncData(:final value) when value.isEmpty => Text(context.l10n.onbNoCity(_query), style: context.text.bodyMedium),
          AsyncData(:final value) => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in value)
                ChoiceChip(
                  label: Text(c.name),
                  selected: _picked?.id == c.id,
                  onSelected: (_) => setState(() => _picked = c),
                  labelStyle: TextStyle(color: _picked?.id == c.id ? Colors.white : context.qj.ink2, fontWeight: FontWeight.w600),
                ),
            ],
          ),
          AsyncError(:final error) => ErrorState(error: error, onRetry: () => ref.invalidate(citySearchProvider(_query))),
          _ => const Padding(padding: EdgeInsets.all(24), child: LoadingState()),
        },
      ],
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView(this.slide);
  final _Slide slide;

  @override
  Widget build(BuildContext context) {
    final bg = context.qj.bg;
    return Stack(
      fit: StackFit.expand,
      children: [
        // the people stand in the lower half of every photo; the calm top half carries the text
        Image.asset('assets/images/intro/${slide.image}.webp', fit: BoxFit.cover, alignment: const Alignment(0, 0.3), excludeFromSemantics: true),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [bg, bg.withValues(alpha: 0.9), bg.withValues(alpha: 0)],
              stops: const [0, 0.3, 0.55],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 72, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(header: true, child: Text(slide.title, style: context.text.displaySmall)),
                const SizedBox(height: 10),
                Text(slide.body, style: context.text.bodyLarge?.copyWith(color: context.qj.ink2)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.current, required this.active, required this.idle});
  final int count, current;
  final Color active, idle;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.authStepOf(current + 1, count),
    child: Row(
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? 20 : 8,
            height: 8,
            decoration: BoxDecoration(color: i == current ? active : idle, borderRadius: BorderRadius.circular(QjRadius.pill)),
          ),
      ],
    ),
  );
}

/// The first screen already speaks the country's language ([autoLocale]); this lets anyone switch before reading on.
class _LanguageButton extends ConsumerWidget {
  const _LanguageButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Locale current = ref.watch(localeProvider) ?? ref.watch(autoLocaleProvider);
    return TextButton.icon(
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (sheet) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final l in const [Locale('en'), hinglish, Locale('hi')])
                ListTile(
                  title: Text(languageName(l)),
                  trailing: l == current ? const QjIcon(QjIcons.check, size: 20) : null,
                  selected: l == current,
                  onTap: () {
                    ref.read(localeProvider.notifier).set(l);
                    Navigator.pop(sheet);
                  },
                ),
            ],
          ),
        ),
      ),
      icon: const QjIcon(QjIcons.globe, size: 16),
      label: Text(languageName(current)),
    );
  }
}
