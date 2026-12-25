import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'site_page.dart';

/// A game's or tool's own 3D picture, loaded from the website (`assets/v2/<kind>/<slug>.webp`) on a white plate.
/// Over 1,500 pictures would make the app far bigger, so they are not bundled. [fallback] shows while it loads,
/// offline, and for a slug that has no picture yet (the site answers 404).
class SiteArt extends ConsumerWidget {
  const SiteArt({super.key, required this.kind, required this.slug, required this.size, required this.fallback});

  /// 'games' or 'tools'.
  final String kind;
  final String slug;
  final double size;
  final Widget fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = siteArtUri(ref.watch(siteUrlProvider), kind, slug);
    if (url == null) return fallback;
    return ExcludeSemantics(
      child: Image.network(
        url.toString(),
        width: size,
        height: size,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
        frameBuilder: (context, child, frame, sync) => frame == null && !sync ? fallback : _Plate(size: size, child: child),
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}

/// Null when the site address is not http(s).
Uri? siteArtUri(String siteUrl, String kind, String slug) => sitePageUri(siteUrl, ['assets', 'v2', kind, '$slug.webp']);

class _Plate extends StatelessWidget {
  const _Plate({required this.size, required this.child});
  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: EdgeInsets.all(size * 0.08),
    // the pictures' soft contact shadow is drawn for white, so they always sit on white (also in dark mode)
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(size * 0.26)),
    child: child,
  );
}
