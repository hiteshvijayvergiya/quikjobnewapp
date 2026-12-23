import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'qj_icon.dart';

/// What the platform holds, one small picture each: jobs, local work, property, vehicles, phones, home.
const brandMinis = ['jobs', 'services', 'property', 'bikes', 'mobiles', 'furniture'];

/// The brand loader, the same as the web's `BrandLoader`: the mark stays and its marigold dot turns into a briefcase,
/// a toolbox, a house, a bike, a phone and a sofa, one after the other. Still when the phone asks for less motion.
class BrandLoader extends StatefulWidget {
  const BrandLoader({super.key, required this.label, this.size = 88, this.onSky = false});

  final String label;
  final double size;
  final bool onSky;

  @override
  State<BrandLoader> createState() => _BrandLoaderState();
}

class _BrandLoaderState extends State<BrandLoader> with SingleTickerProviderStateMixin {
  static const _slots = 7; // the dot itself, then the six pictures
  late final _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600 * _slots),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context) ? _turn.stop() : _turn.repeat();
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.size;
    // the mark's box (QjLogoMark: 9 12 84 76) is fitted into a square: the dot sits at (84, 24) of that drawing
    final unit = w / 84;
    final dot = Offset((84 - 9) * unit, (24 - 12) * unit + (w - 76 * unit) / 2);
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      label: widget.label,
      liveRegion: true,
      child: SizedBox.square(
        dimension: w,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            QjLogoMark(size: w, onSky: widget.onSky, dot: still),
            if (!still)
              AnimatedBuilder(
                animation: _turn,
                builder: (context, _) => BrandDot(at: _turn.value * _slots, center: dot, unit: unit),
              ),
          ],
        ),
      ),
    );
  }
}

/// What stands where the logo's dot is: slot 0 is the dot itself, 1 to 6 are the pictures of [brandMinis].
/// [at] counts slots (2.5 is halfway through the third). Goes inside a [Stack]; also used by the splash.
class BrandDot extends StatelessWidget {
  const BrandDot({super.key, required this.at, required this.center, required this.unit});

  final double at;
  final Offset center;

  /// Size of one unit of the logo drawing.
  final double unit;

  @override
  Widget build(BuildContext context) {
    final slot = at.floor() % (brandMinis.length + 1);
    final t = at - at.floor();
    // in with a small overshoot, a short rest, then out
    final scale = t < 0.3 ? Curves.easeOutBack.transform(t / 0.3) : (t > 0.85 ? 1 - Curves.easeIn.transform((t - 0.85) / 0.15) : 1.0);
    final side = slot == 0 ? 15 * unit : 84 * 0.42 * unit;
    return Positioned(
      left: center.dx - side / 2,
      top: center.dy - side / 2 - (1 - math.min(1, t / 0.3)) * side * 0.4,
      width: side,
      height: side,
      child: Transform.scale(
        scale: scale,
        child: slot == 0
            ? const DecoratedBox(
                decoration: BoxDecoration(color: QjLogoMark.dotColor, shape: BoxShape.circle),
              )
            : Image.asset('assets/images/brand/mini-${brandMinis[slot - 1]}.webp', excludeFromSemantics: true),
      ),
    );
  }
}
