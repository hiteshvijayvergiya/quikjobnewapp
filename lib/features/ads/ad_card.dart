import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'ads_repository.dart';
import 'saved_ads.dart';

/// "₹11.4 L", "₹25,000 Per month", or the price type label (Free, Price on request).
String priceText(Price? p, EnumRegistry enums) {
  if (p == null) return '';
  if (p.amount == null || p.type == 'free' || p.type == 'on_request') return enums.label(Enums.listingPriceType, p.type);
  final amount = Fmt.moneyShort(p.amount!, p.currency);
  return p.per == 'total' ? amount : '$amount ${enums.label(Enums.listingPricePer, p.per).toLowerCase()}';
}

/// Icon per vertical: drawing only, the names come from the Vertical enum.
const verticalIcons = {
  'jobs': QjIcons.brief,
  'local_jobs': QjIcons.hand,
  'property': QjIcons.building,
  'cars': QjIcons.car,
  'bikes': QjIcons.bike,
  'mobiles': QjIcons.phone,
  'electronics': QjIcons.monitor,
  'furniture': QjIcons.sofa,
  'services': QjIcons.wrench,
};

/// The 3D picture of a vertical, as a path for [Art] (same files as the web's assets/v2/categories).
String verticalArt(String? vertical) => switch (vertical) {
  'local_jobs' => 'categories/local-work',
  'blog' => 'account/resume',
  final v? when verticalIcons.containsKey(v) => 'categories/$v',
  _ => 'categories/services',
};

/// A network photo with the shared placeholder while loading or when missing.
class AdPhoto extends ConsumerWidget {
  const AdPhoto(this.url, {super.key, this.vertical, this.fit = BoxFit.cover});
  final String? url;
  final String? vertical;
  final BoxFit fit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final placeholder = ColoredBox(
      color: c.cobalt100,
      child: Center(
        // grows with the photo's place, a card or the whole gallery; a decoration, so it never sets a row's height
        child: FractionallySizedBox(
          widthFactor: 0.62,
          heightFactor: 0.62,
          child: DecoratedBox(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/images/${verticalArt(vertical)}.webp'), fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
    if (url == null) return placeholder;
    return Image.network(
      ref.watch(configProvider).mediaUrl(url!),
      fit: fit,
      excludeFromSemantics: true,
      loadingBuilder: (context, child, progress) => progress == null ? child : placeholder,
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}

/// The photo with a "Featured" tag on its corner when the ad is boosted, and "May be gone" when the owner is silent;
/// on the photo so the card keeps its height.
class _WithFeatured extends StatelessWidget {
  const _WithFeatured(this.ad, {required this.child});
  final ListingCard ad;
  final Widget child;

  @override
  Widget build(BuildContext context) => !ad.boosted && !ad.mayBeGone
      ? child
      : Stack(
          fit: StackFit.expand,
          children: [
            child,
            if (ad.boosted)
              PositionedDirectional(
                top: 8,
                start: 8,
                child: Tag(context.l10n.adsFeatured, icon: QjIcons.zap, tone: TagTone.warn),
              ),
            if (ad.mayBeGone)
              Align(
                alignment: AlignmentDirectional.bottomStart,
                child: Padding(padding: const EdgeInsets.all(8), child: Tag(context.l10n.adsMayBeGone)),
              ),
          ],
        );
}

class AdCardTile extends ConsumerWidget {
  const AdCardTile(this.ad, {super.key, this.width});
  final ListingCard ad;
  final double? width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final price = priceText(ad.price, enums);
    return SizedBox(
      width: width,
      child: TapCard(
        onTap: () => context.push('/ad/${ad.slug}'),
        side: ad.highlighted ? BorderSide(color: c.cobalt, width: 2) : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _WithFeatured(ad, child: AdPhoto(ad.coverUrl, vertical: ad.vertical)),
                  PositionedDirectional(top: 4, end: 4, child: SaveHeart(ad, onPhoto: true)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (price.isNotEmpty) Text(price, style: context.text.titleLarge),
                  const SizedBox(height: 2),
                  Text(
                    ad.title,
                    style: context.text.bodyMedium?.copyWith(color: c.ink),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (ad.highlights.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      ad.highlights.map((h) => h.display).join(' · '),
                      style: context.text.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      QjIcon(QjIcons.pin, size: 13, color: c.ink3),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          [ad.place, Fmt.ago(ad.publishedAt)].where((s) => s.isNotEmpty).join(' · '),
                          style: context.text.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The single-column row used on search pages (photo left, details right).
class AdRowTile extends ConsumerWidget {
  const AdRowTile(this.ad, {super.key, this.heart = true});
  final ListingCard ad;

  /// False where the screen draws its own save control (Saved).
  final bool heart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final price = priceText(ad.price, enums);
    final card = TapCard(
      onTap: () => context.push('/ad/${ad.slug}'),
      side: ad.highlighted ? BorderSide(color: c.cobalt, width: 2) : null,
      // grows with large text instead of clipping it
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 128),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 124,
                child: _WithFeatured(ad, child: AdPhoto(ad.coverUrl, vertical: ad.vertical)),
              ),
              Expanded(
                child: Padding(
                  // the end keeps room for the heart
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 44, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (price.isNotEmpty) Text(price, style: context.text.titleLarge),
                      Text(
                        ad.title,
                        style: context.text.bodyMedium?.copyWith(color: c.ink),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      if (ad.highlights.isNotEmpty)
                        Text(
                          ad.highlights.map((h) => h.display).join(' · '),
                          style: context.text.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      Text(
                        [ad.place, Fmt.ago(ad.publishedAt)].where((s) => s.isNotEmpty).join(' · '),
                        style: context.text.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (!heart) return card;
    return Stack(
      children: [
        card,
        PositionedDirectional(top: 4, end: 4, child: SaveHeart(ad)),
      ],
    );
  }
}
