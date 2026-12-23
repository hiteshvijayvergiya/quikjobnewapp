import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// Fades in while rising 16 px, once, [index] steps (60 ms each, at most 8) after its neighbours. Stays alive in lazy
/// lists so it never plays again on scroll. Shown at once when the phone asks for less motion.
class Rise extends StatefulWidget {
  const Rise({super.key, this.index = 0, required this.child});
  final int index;
  final Widget child;

  @override
  State<Rise> createState() => _RiseState();
}

class _RiseState extends State<Rise> with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final int _wait = widget.index.clamp(0, 8) * 60;
  late final _run = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 420 + _wait),
  );
  late final _t = CurvedAnimation(
    parent: _run,
    curve: Interval(_wait / (420 + _wait), 1, curve: Curves.easeOutCubic),
  );

  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _run.value = 1;
    } else if (_run.isDismissed) {
      _run.forward();
    }
  }

  @override
  void dispose() {
    _t.dispose();
    _run.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FadeTransition(
      opacity: _t,
      child: AnimatedBuilder(
        animation: _t,
        builder: (_, child) => Transform.translate(offset: Offset(0, 16 * (1 - _t.value)), child: child),
        child: widget.child,
      ),
    );
  }
}

/// A number that counts up to [value] in 900 ms, written by [format] ("18 jobs"). Screen readers get the final words only.
class CountUp extends StatelessWidget {
  const CountUp(this.value, {super.key, required this.format, this.style});
  final int value;
  final String Function(int n) format;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final look = (style ?? const TextStyle()).copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
    if (MediaQuery.disableAnimationsOf(context)) return Text(format(value), style: look);
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (_, n, _) => Text(format(n), style: look, semanticsLabel: format(value)),
    );
  }
}

/// Shrinks a little while a finger is on it.
class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.child});
  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  var _down = false;

  void _set(bool down) {
    if (_down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) => _set(true),
    onPointerUp: (_) => _set(false),
    onPointerCancel: (_) => _set(false),
    child: AnimatedScale(
      scale: _down && !MediaQuery.disableAnimationsOf(context) ? 0.97 : 1,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      child: widget.child,
    ),
  );
}

/// Placeholder cards while a list loads, [columns] across; they breathe slowly (still with reduced motion).
class SkeletonCards extends StatefulWidget {
  const SkeletonCards({super.key, required this.label, this.count = 4, this.columns = 1});
  final String label;
  final int count, columns;

  @override
  State<SkeletonCards> createState() => _SkeletonCardsState();
}

class _SkeletonCardsState extends State<SkeletonCards> with SingleTickerProviderStateMixin {
  late final _breath = AnimationController(vsync: this, duration: const Duration(milliseconds: 900), lowerBound: 0.45, value: 1);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context) ? _breath.stop() : _breath.repeat(reverse: true);
  }

  @override
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    Widget bar(double width, double height) => FractionallySizedBox(
      widthFactor: width,
      child: Container(
        height: height,
        decoration: BoxDecoration(color: c.surface3, borderRadius: BorderRadius.circular(QjRadius.xs)),
      ),
    );
    final card = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: c.surface3, borderRadius: BorderRadius.circular(QjRadius.md)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [bar(0.8, 14), const SizedBox(height: 10), bar(0.55, 12), const SizedBox(height: 10), bar(0.35, 12)],
              ),
            ),
          ],
        ),
      ),
    );
    return Semantics(
      label: widget.label,
      liveRegion: true,
      child: FadeTransition(
        opacity: _breath,
        child: Column(
          children: [
            for (var row = 0; row * widget.columns < widget.count; row++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    for (var i = 0; i < widget.columns; i++) ...[if (i > 0) const SizedBox(width: 12), Expanded(child: card)],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
