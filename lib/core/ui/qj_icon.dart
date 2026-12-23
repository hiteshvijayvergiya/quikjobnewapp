import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'icons.g.dart';

export 'icons.g.dart' show QjIcons;

/// A line icon from the shared design set (shared/src/react/icons-data.ts).
/// Drawn from the same SVG markup as web and admin; tinted with [color] or the current icon colour.
/// Decorative by default: give the button around it the accessible name, or pass [semanticLabel].
class QjIcon extends StatelessWidget {
  const QjIcon(this.name, {super.key, this.size = 20, this.color, this.semanticLabel});

  final String name;
  final double size;
  final Color? color;
  final String? semanticLabel;

  /// Icons that point along the reading direction; they flip in right-to-left languages (Urdu).
  static const _directional = {QjIcons.left, QjIcons.right, QjIcons.arrowL, QjIcons.arrowR, QjIcons.send, QjIcons.reply};

  /// Parsed SVG strings, kept so lists of cards do not rebuild the same markup.
  static final Map<String, String> _svg = {};

  static String svgFor(String name, double size) => _svg.putIfAbsent('$name@${size >= 32 ? 'xl' : 'n'}', () {
    // the .ico rule in the prototype: 1.75 stroke, 1.5 at 32px and up, round caps and joins
    final width = size >= 32 ? 1.5 : 1.75;
    return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="#000" '
        'stroke-width="$width" stroke-linecap="round" stroke-linejoin="round">${qjIconMarkup[name] ?? ''}</svg>';
  });

  @override
  Widget build(BuildContext context) {
    final tint = color ?? IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    final svg = SvgPicture.string(
      svgFor(name, size),
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
    final rtl = _directional.contains(name) && Directionality.maybeOf(context) == TextDirection.rtl;
    final icon = rtl ? Transform.flip(flipX: true, child: svg) : svg;
    if (semanticLabel == null) return ExcludeSemantics(child: icon);
    return Semantics(label: semanticLabel, image: true, child: icon);
  }
}

/// The brand mark (open Q ring + j swoosh + marigold dot), from LogoMark in shared/src/react/Icon.tsx.
class QjLogoMark extends StatelessWidget {
  const QjLogoMark({super.key, this.size = 32, this.tile = false, this.onSky = false, this.dot = true});

  final double size;

  /// Off only while the loader or the splash draws the dot itself.
  final bool dot;
  static const dotColor = Color(0xFFFFB020);

  /// Sky app-icon square: navy Q, white j (same art as the launcher icon and the web tile).
  final bool tile;

  /// On a sky surface the sky j would vanish, so it is drawn white (as the web does with --logo-j).
  final bool onSky;

  static const _swoosh = 'M28 62 C 37 56, 47 60, 56 69 C 63 76, 72 80, 77 70 L 82 44';

  static String _plain(String j, bool dot) =>
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="9 12 84 76">'
      '<g fill="none" stroke-width="11.5" stroke-linecap="round">'
      '<path stroke="#2346E6" d="M45 70.4 A24 24 0 1 1 62.6 55.2"/>'
      '<path stroke="$j" d="$_swoosh"/></g>'
      '${dot ? '<circle cx="84" cy="24" r="7.5" fill="#FFB020"/>' : ''}</svg>';

  static const _tile =
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="-11 -16 124 124">'
      '<defs><linearGradient id="t" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#38BDF8"/>'
      '<stop offset="1" stop-color="#0EA5E9"/></linearGradient></defs>'
      '<rect x="-11" y="-16" width="124" height="124" rx="27" fill="url(#t)"/>'
      '<g fill="none" stroke-width="11.5" stroke-linecap="round">'
      '<path stroke="#0B1530" d="M45 70.4 A24 24 0 1 1 62.6 55.2"/>'
      '<path d="$_swoosh" stroke="#22AEEF" stroke-width="17"/><path stroke="#fff" d="$_swoosh"/></g>'
      '<circle cx="84" cy="24" r="7.5" fill="#FFB020"/></svg>';

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SvgPicture.string(tile ? _tile : _plain(onSky ? '#FFFFFF' : '#38BDF8', dot), width: size, height: size),
  );
}

/// Mark plus the site name from settings, so a rename in admin shows here too.
class QjLogo extends StatelessWidget {
  const QjLogo({super.key, required this.name, this.size = 30});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
    label: name,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        QjLogoMark(size: size),
        const SizedBox(width: 8),
        ExcludeSemantics(
          child: Text(
            name,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800, color: Theme.of(context).colorScheme.primary, letterSpacing: -0.4),
          ),
        ),
      ],
    ),
  );
}
