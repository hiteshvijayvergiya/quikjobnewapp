import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/public_settings.dart';
import '../../core/ui/brand_loader.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import 'scene_page.dart';

/// The page the router holds while enum labels, public settings and the session load. Its first frame is the picture
/// Android's own splash shows; the moving splash then runs above the router, so the first real page
/// already builds and loads under it and nobody waits for the animation alone.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || MediaQuery.disableAnimationsOf(context)) return;
      late final OverlayEntry entry;
      entry = OverlayEntry(
        builder: (_) => _MovingSplash(
          onDone: () {
            entry.remove();
            entry.dispose();
          },
        ),
      );
      Overlay.of(context, rootOverlay: true).insert(entry);
    });
  }

  @override
  Widget build(BuildContext context) {
    final start = ref.watch(appDataProvider);
    if (start.hasError && !start.hasValue) {
      return StatusPage(
        image: 'offline',
        title: context.l10n.commonCouldNotLoad,
        message: errorText(start.error!),
        onRetry: () => ref.invalidate(appDataProvider),
      );
    }
    // with less motion this still picture is the whole splash
    return SplashView(
      ms: MediaQuery.disableAnimationsOf(context) ? SplashView.settled : 0,
      siteName: _siteName(ref),
      tagline: _tagline(ref),
    );
  }
}

String _siteName(WidgetRef ref) => (ref.watch(appDataProvider).value?.settings ?? const PublicSettings({})).siteName;

/// Staff's splash line (app.splash_tagline); empty keeps the app's own words.
String _tagline(WidgetRef ref) => (ref.watch(appDataProvider).value?.settings ?? const PublicSettings({})).splashTagline;

class _MovingSplash extends ConsumerStatefulWidget {
  const _MovingSplash({required this.onDone});
  final VoidCallback onDone;

  @override
  ConsumerState<_MovingSplash> createState() => _MovingSplashState();
}

class _MovingSplashState extends ConsumerState<_MovingSplash> with SingleTickerProviderStateMixin {
  /// The whole show: the mark, then one round of pictures. A slower start keeps going round.
  static const _show = SplashView.settled + 6 * SplashView.pictureMs;

  /// The longest wait after loading ended; with the fade the splash stays 1.2 s at most.
  static const _extra = 980.0, _fade = 220.0;

  final _ms = ValueNotifier<double>(0);
  late final Ticker _ticker;

  /// When the splash starts to fade; null while start-up data still loads.
  double? _leaveAt;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick);
    unawaited(_ticker.start());
  }

  void _tick(Duration elapsed) {
    final ms = elapsed.inMicroseconds / 1000;
    if (_leaveAt == null && _loaded) _leaveAt = _show.clamp(ms, ms + _extra).toDouble();
    final leaveAt = _leaveAt;
    if (leaveAt != null && ms >= leaveAt + _fade) {
      _ticker.stop();
      return widget.onDone();
    }
    _ms.value = ms;
  }

  /// The router's own rule for leaving /splash; a failed start shows its message at once.
  bool get _loaded {
    final start = ref.read(appDataProvider);
    final session = ref.read(sessionProvider);
    return start.hasError || (start.hasValue && !(session.isLoading && !session.hasValue));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final name in brandMinis) {
      unawaited(precacheImage(AssetImage('assets/images/brand/mini-$name.webp'), context));
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _ms.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final siteName = _siteName(ref);
    final tagline = _tagline(ref);
    return BlockSemantics(
      child: ValueListenableBuilder(
        valueListenable: _ms,
        builder: (context, ms, _) {
          final leaving = _leaveAt == null ? 0.0 : ((ms - _leaveAt!) / _fade).clamp(0.0, 1.0);
          return Opacity(
            opacity: 1 - leaving,
            child: SplashView(ms: ms, siteName: siteName, tagline: tagline, leaveAt: _leaveAt),
          );
        },
      ),
    );
  }
}

/// One moment of the splash, [ms] after it started: the full mark (as Android showed it), then it is drawn again on its
/// own pale trace while it moves up, the dot drops, and the dot runs through the pictures of everything on the site.
class SplashView extends StatelessWidget {
  const SplashView({super.key, required this.ms, required this.siteName, this.tagline = '', this.leaveAt});

  final double ms;
  final String siteName;
  final String tagline;
  final double? leaveAt;

  /// The mark is complete here and the pictures start.
  static const settled = 860.0;
  static const pictureMs = 220.0;

  // the 288 dp square of the Android splash, 150 units of the drawing wide, centred on (51, 51) of it
  static const _box = 288.0;
  static const _unit = _box / 150;
  static const _dot = Offset((84 - 51) * _unit + _box / 2, (24 - 51) * _unit + _box / 2);
  static const _native = Color(0xFFE3F4FF);

  static double _part(double ms, double from, double to, [Curve curve = Curves.easeInOutCubic]) =>
      curve.transform(((ms - from) / (to - from)).clamp(0.0, 1.0));

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Android draws its splash by the phone's setting, the app may be set to the other one: slide from one to the other
    final native = MediaQuery.platformBrightnessOf(context) == Brightness.dark ? 1.0 : 0.0;
    final night = native + ((dark ? 1.0 : 0.0) - native) * _part(ms, 0, 240);
    final c = context.qj;
    final still = MediaQuery.disableAnimationsOf(context);
    final words = _part(ms, 420, settled, Curves.easeOutCubic);
    final pictures = still ? -1.0 : (ms - settled) / pictureMs;
    final l = context.l10n;

    return Semantics(
      label: l.commonLoading,
      liveRegion: true,
      child: Material(
        color: Color.lerp(_native, QjTokensLight.ink, night),
        child: LayoutBuilder(
          builder: (context, box) {
            final wide = box.maxWidth > box.maxHeight;
            final rise = _part(ms, 60, 620);
            final centre = Offset.lerp(
              box.biggest.center(Offset.zero),
              wide ? Offset(box.maxWidth * 0.22, box.maxHeight * 0.4) : Offset(box.maxWidth / 2, box.maxHeight * 0.32),
              rise,
            )!;
            final textWidth = math.min(box.maxWidth - 48, wide ? box.maxWidth * 0.4 : 420.0);
            return Stack(
              fit: StackFit.expand,
              children: [
                Opacity(
                  opacity: _part(ms, 40, 420, Curves.easeOut),
                  child: _Backdrop(dark: dark, wide: wide),
                ),
                Positioned(
                  left: centre.dx - _box / 2,
                  top: centre.dy - _box / 2,
                  width: _box,
                  height: _box,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _MarkPainter(ms: still ? 0 : ms, night: night),
                        ),
                      ),
                      if (pictures >= 0) BrandDot(at: 1 + pictures % brandMinis.length, center: _dot, unit: _unit),
                    ],
                  ),
                ),
                Positioned(
                  left: centre.dx - textWidth / 2,
                  top: centre.dy + 76 + (1 - words) * 12,
                  width: textWidth,
                  child: Opacity(
                    opacity: words,
                    child: ExcludeSemantics(
                      child: Column(
                        children: [
                          Text(siteName, style: context.text.displaySmall?.copyWith(fontSize: 38), textAlign: TextAlign.center),
                          const SizedBox(height: 6),
                          // always one line: a wrapped last word looks broken here
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              tagline.isNotEmpty ? tagline : '${l.homeHeroLine1} ${l.homeHeroLine2} ${l.homeHeroLine3}',
                              style: context.text.bodyLarge?.copyWith(color: c.ink2, fontWeight: FontWeight.w500),
                            ),
                          ),
                          const SizedBox(height: 22),
                          _Bar(value: _progress),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Creeps towards 90 % while loading, then runs to the end as the splash leaves.
  double get _progress {
    double creep(double at) => 0.9 * (1 - math.exp(-at / 900));
    final end = leaveAt;
    if (end == null) return creep(ms);
    final from = math.max(0.0, end - 400);
    return ms < from ? creep(ms) : creep(from) + (1 - creep(from)) * _part(ms, from, end, Curves.easeOut);
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.dark, required this.wide});
  final bool dark, wide;

  @override
  Widget build(BuildContext context) {
    if (wide) {
      return Image.asset('assets/images/scenes/${dark ? 'hero-night' : 'hero-day'}.webp', fit: BoxFit.cover, excludeFromSemantics: true);
    }
    if (!dark) {
      return Image.asset(
        'assets/images/scenes/splash.webp',
        fit: BoxFit.cover,
        alignment: Alignment.bottomCenter,
        excludeFromSemantics: true,
      );
    }
    // the night square is a wide picture with a big logo from 54 % on: show the houses left of it, the sky melts into the ink
    return LayoutBuilder(
      builder: (context, box) {
        const logoFrom = 0.54;
        final height = math.max(box.maxHeight * 0.58, box.maxWidth / (logoFrom * 16 / 9));
        final seen = box.maxWidth / (height * 16 / 9);
        return Align(
          alignment: Alignment.bottomCenter,
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (r) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x00000000), Color(0xFF000000)],
              stops: [0, 0.3],
            ).createShader(r),
            child: Image.asset(
              'assets/images/scenes/hero-night.webp',
              width: double.infinity,
              height: height,
              fit: BoxFit.cover,
              alignment: Alignment((logoFrom - seen) / (1 - seen) * 2 - 1, 0),
              excludeFromSemantics: true,
            ),
          ),
        );
      },
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.value});
  final double value;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(QjRadius.pill),
    child: SizedBox(
      width: 132,
      height: 4,
      child: ColoredBox(
        color: context.qj.ink.withValues(alpha: 0.12),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: FractionallySizedBox(
            widthFactor: value.clamp(0.0, 1.0),
            heightFactor: 1,
            child: ColoredBox(color: context.qj.cobalt),
          ),
        ),
      ),
    ),
  );
}

/// The logo's strokes, drawn part by part: the same paths, widths and colours as [QjLogoMark].
class _MarkPainter extends CustomPainter {
  const _MarkPainter({required this.ms, required this.night});
  final double ms, night;

  static final _q = Path()
    ..moveTo(45, 70.4)
    ..arcToPoint(const Offset(62.6, 55.2), radius: const Radius.circular(24), largeArc: true);
  static final _j = Path()
    ..moveTo(28, 62)
    ..cubicTo(37, 56, 47, 60, 56, 69)
    ..cubicTo(63, 76, 72, 80, 77, 70)
    ..lineTo(82, 44);

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.width / 150)
      ..translate(-51.0, -51.0);
    // the Q is a lighter blue on ink, as in Android's night splash
    final q = Color.lerp(const Color(0xFF2346E6), const Color(0xFF5B7CFF), night)!;
    const j = Color(0xFF38BDF8);
    const part = SplashView._part;

    // the finished mark fades to a trace, and the strokes run over it
    final trace = 1 - 0.86 * part(ms, 0, 220, Curves.easeOut);
    if (ms < SplashView.settled) {
      _stroke(canvas, _q, q, 1, trace);
      _stroke(canvas, _j, j, 1, trace);
      _circle(canvas, trace, 0, 1);
    }
    _stroke(canvas, _q, q, part(ms, 80, 480), 1);
    _stroke(canvas, _j, j, part(ms, 360, 680), 1);

    // the dot falls in, bounces once and makes room for the first picture
    final drop = part(ms, 600, 800, Curves.linear);
    if (drop > 0 && ms < SplashView.settled) {
      _circle(
        canvas,
        math.min(1, drop * 4),
        -26 * (1 - Curves.bounceOut.transform(drop)),
        1 - part(ms, 820, SplashView.settled, Curves.easeIn),
      );
    }
  }

  void _stroke(Canvas canvas, Path path, Color color, double amount, double opacity) {
    if (amount <= 0) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 11.5
      ..strokeCap = StrokeCap.round
      ..color = color.withValues(alpha: opacity);
    if (amount >= 1) return canvas.drawPath(path, paint);
    final metric = path.computeMetrics().first;
    canvas.drawPath(metric.extractPath(0, metric.length * amount), paint);
  }

  void _circle(Canvas canvas, double opacity, double dy, double scale) =>
      canvas.drawCircle(Offset(84, 24 + dy), 7.5 * scale, Paint()..color = QjLogoMark.dotColor.withValues(alpha: opacity));

  @override
  bool shouldRepaint(_MarkPainter old) => old.ms != ms || old.night != night;
}

/// general.maintenance is on: the API is closed to everyone but staff.
class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key, required this.siteName, required this.onRetry});
  final String siteName;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => StatusPage(
    image: 'offline',
    siteName: siteName,
    title: context.l10n.maintTitle(siteName),
    message: context.l10n.commonMaintenance,
    onRetry: onRetry,
  );
}
