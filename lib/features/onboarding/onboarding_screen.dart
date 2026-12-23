import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../bootstrap/scene_page.dart';
import 'home_city.dart';

/// First run: four picture slides (jobs, local work, buy/sell, safe + rewards), then "Where are you?" with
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
    final size = MediaQuery.sizeOf(context);
    final beside = sceneBeside(size);
    final safe = MediaQuery.paddingOf(context);
    // the sheet: the lower part of a phone, the end half of a wide screen
    final sheetTop = beside ? 0.0 : (size.height - math.max(math.min(size.height * 0.42, 400), 330 + safe.bottom)).clamp(0.0, size.height);
    final sheetStart = beside ? size.width / 2 : 0.0;
    final side = math.max(28.0, (size.width - sheetStart - ScenePage.maxWidth) / 2);

    return StatusBarIcons(
      child: Scaffold(
        backgroundColor: context.qj.surface,
        body: Stack(
          children: [
            PositionedDirectional(
              top: 0,
              start: 0,
              width: beside ? size.width / 2 : size.width,
              height: beside ? size.height : sheetTop + ScenePage.corner,
              child: _Pictures(images: _images, pages: _pages, first: _page),
            ),
            PositionedDirectional(
              top: sheetTop,
              start: sheetStart,
              end: 0,
              bottom: 0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.qj.surface,
                  borderRadius: beside ? null : const BorderRadius.vertical(top: Radius.circular(ScenePage.corner)),
                ),
              ),
            ),
            // covers the whole page, so a swipe over the picture turns it too; only the words are on it
            PageView(
              controller: _pages,
              onPageChanged: (i) => setState(() => _page = i),
              children: [
                for (final s in slides)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(sheetStart + side, sheetTop + 28, side, 112 + safe.bottom),
                    child: _SlideWords(s, beside: beside),
                  ),
              ],
            ),
            PositionedDirectional(
              start: sheetStart + side,
              end: side,
              bottom: 20 + safe.bottom,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Dots(count: slides.length, current: _page),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      TextButton(
                        style: TextButton.styleFrom(foregroundColor: context.qj.ink2, minimumSize: const Size(64, 52)),
                        onPressed: () => setState(() => _atCity = true),
                        child: Text(l.onbSkip),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(onPressed: () => _next(slides.length), child: _WithArrow(last ? l.onbGetStarted : l.onbNext)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              top: safe.top + 10,
              start: 12,
              width: (beside ? size.width / 2 : size.width) - 24,
              child: Row(children: [LogoPill(ref.watch(settingsProvider).siteName), const LanguagePill()]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cityStep() => ScenePage(
    scene: ObjectScene('states/location'),
    share: 0.3,
    top: [
      BackPill(onTap: _backToSlides),
      LogoPill(ref.watch(settingsProvider).siteName),
      const LanguagePill(),
    ],
    bottom: Row(
      children: [
        TextButton(
          style: TextButton.styleFrom(foregroundColor: context.qj.ink2, minimumSize: const Size(64, 52)),
          onPressed: _finish,
          child: Text(context.l10n.onbSkip),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton(onPressed: _finish, child: _WithArrow(context.l10n.onbGoHome)),
        ),
      ],
    ),
    children: _city(),
  );

  List<Widget> _city() {
    final cities = ref.watch(citySearchProvider(_query));
    return [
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
            for (final c in value) ChoiceChip(label: Text(c.name), selected: _picked?.id == c.id, onSelected: (_) => setState(() => _picked = c)),
          ],
        ),
        AsyncError(:final error) => ErrorState(error: error, onRetry: () => ref.invalidate(citySearchProvider(_query))),
        _ => const Padding(padding: EdgeInsets.all(24), child: LoadingState()),
      },
    ];
  }
}

/// The slides' pictures behind the sheet: they follow the finger, each fading into the next while it drifts a little.
class _Pictures extends StatelessWidget {
  const _Pictures({required this.images, required this.pages, required this.first});
  final List<String> images;
  final PageController pages;

  /// The page before the controller has a position.
  final int first;

  @override
  Widget build(BuildContext context) {
    final drift = Directionality.of(context) == TextDirection.rtl ? -36.0 : 36.0;
    return ClipRect(
      child: AnimatedBuilder(
        animation: pages,
        builder: (context, _) {
          final at = pages.hasClients && pages.position.hasContentDimensions ? pages.page! : first.toDouble();
          return Stack(
            fit: StackFit.expand,
            children: [
              for (final (i, name) in images.indexed)
                // the one below stays solid while the next fades in over it, so the page never shows through
                if ((i - at).abs() < 1)
                  Opacity(
                    opacity: i <= at ? 1 : 1 - (i - at),
                    child: Transform.translate(
                      offset: Offset((i - at) * drift, 0),
                      child: Transform.scale(
                        scale: 1.06 + (i - at).abs() * 0.06,
                        child: Image.asset(
                          'assets/images/intro/$name.webp',
                          fit: BoxFit.cover,
                          color: sceneTint(context),
                          colorBlendMode: BlendMode.multiply,
                          excludeFromSemantics: true,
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

class _SlideWords extends StatelessWidget {
  const _SlideWords(this.slide, {required this.beside});
  final _Slide slide;
  final bool beside;

  @override
  Widget build(BuildContext context) => Align(
    alignment: beside ? AlignmentDirectional.centerStart : AlignmentDirectional.topStart,
    // only long words with a big font size need to scroll
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              slide.title,
              style: context.text.displaySmall?.copyWith(fontSize: beside && MediaQuery.sizeOf(context).height > 600 ? 44 : null),
            ),
          ),
          const SizedBox(height: 10),
          Text(slide.body, style: context.text.bodyLarge?.copyWith(color: context.qj.ink2)),
        ],
      ),
    ),
  );
}

class _WithArrow extends StatelessWidget {
  const _WithArrow(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Flexible(child: Text(label, textAlign: TextAlign.center)),
      const SizedBox(width: 8),
      const QjIcon(QjIcons.arrowR, size: 18),
    ],
  );
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.current});
  final int count, current;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.authStepOf(current + 1, count),
    child: Row(
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsetsDirectional.only(end: 6),
            width: i == current ? 26 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == current ? context.qj.ink : context.qj.lineStrong,
              borderRadius: BorderRadius.circular(QjRadius.pill),
            ),
          ),
      ],
    ),
  );
}
