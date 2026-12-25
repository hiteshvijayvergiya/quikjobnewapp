import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../trust/reviews_section.dart';
import '../auth/session.dart';
import '../chats/chat_start.dart';
import '../tools/site_page.dart';
import 'ad_card.dart';
import 'ads_repository.dart';
import 'my_ads_repository.dart';
import 'my_ads_screen.dart';
import 'saved_ads.dart';

/// One ad (prototype #/item/:id, web `/ad/<slug>`): photo gallery, price, details, seller,
/// and a sticky bar with save, show number and chat.
class AdDetailScreen extends ConsumerWidget {
  const AdDetailScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ad = ref.watch(adDetailProvider(slug));
    return Scaffold(
      appBar: AppBar(
        leading: const BackTo('/ads'),
        actions: [
          // previews (not public yet) have no page others can open
          if (ad.value case final d? when !d.preview)
            IconButton(tooltip: context.l10n.adsShare, onPressed: () => shareAd(context, ref, d.card), icon: const QjIcon(QjIcons.share, size: 20)),
        ],
      ),
      body: AsyncBody<ListingDetail>(value: ad, onRetry: () => ref.invalidate(adDetailProvider(slug)), data: (d) => _Body(d)),
      bottomNavigationBar: ad.value == null || ad.value!.isOwner ? null : _ContactBar(ad.value!),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.d);
  final ListingDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final a = d.card;
    final price = priceText(a.price, enums);
    final gallery = ClipRRect(
      borderRadius: BorderRadius.circular(QjRadius.xl),
      child: _Gallery(photos: d.photos, vertical: a.vertical),
    );
    final wide = MediaQuery.sizeOf(context).width >= 712;
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (d.isOwner) _OwnerCard(d),
        if (price.isNotEmpty) Text(price, style: context.text.displaySmall),
        if (a.price?.type == 'negotiable') Text(enums.label(Enums.listingPriceType, 'negotiable'), style: context.text.bodySmall),
        const SizedBox(height: 6),
        Semantics(header: true, child: Text(a.title, style: context.text.titleLarge)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (a.verifiedSeller) Tag(context.l10n.commonVerified, icon: QjIcons.shield, tone: TagTone.good),
            if (a.sellerKind != null) Tag(enums.label(Enums.listingSellerKind, a.sellerKind), tone: TagTone.brand),
            if (d.soldAt != null) Tag(context.l10n.adsSold, tone: TagTone.warn),
          ],
        ),
        if (a.mayBeGone) ...[
          const SizedBox(height: 10),
          Text('${context.l10n.adsMayBeGone}. ${context.l10n.adsMayBeGoneNote}', style: context.text.bodyMedium),
        ],
        const SizedBox(height: 10),
        Row(
          children: [
            QjIcon(QjIcons.pin, size: 14, color: c.ink3),
            const SizedBox(width: 4),
            Expanded(child: Text(a.place, style: context.text.bodySmall)),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            QjIcon(QjIcons.clock, size: 14, color: c.ink3),
            const SizedBox(width: 4),
            Expanded(child: Text(context.l10n.adsPostedViews(Fmt.ago(a.publishedAt), d.viewsCount), style: context.text.bodySmall)),
          ],
        ),
        if (d.details.isNotEmpty) ...[
          _Heading(context.l10n.adsKeyDetails),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                children: [
                  for (final x in d.details)
                    ListTile(
                      dense: true,
                      title: Text(x.label, style: context.text.bodySmall),
                      trailing: Text(x.display, style: context.text.titleSmall),
                    ),
                ],
              ),
            ),
          ),
        ],
        if (d.description.isNotEmpty) ...[
          _Heading(context.l10n.adsDescription),
          Text(d.description, style: context.text.bodyLarge?.copyWith(color: c.ink2)),
        ],
        if (d.seller != null) ...[
          _Heading(context.l10n.adsSeller),
          _SellerCard(d.seller!),
          ReviewsSection(subject: (kind: 'seller', id: d.seller!.id), here: '/ad/${a.slug}'),
        ],
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: c.mint50, borderRadius: BorderRadius.circular(QjRadius.md)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              QjIcon(QjIcons.shield, size: 18, color: c.mint),
              const SizedBox(width: 10),
              Expanded(
                child: Text(context.l10n.adsSafetyTip, style: context.text.bodySmall?.copyWith(color: c.ink2)),
              ),
            ],
          ),
        ),
      ],
    );
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: wide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: gallery),
                    const SizedBox(width: 24),
                    Expanded(child: words),
                  ],
                )
              : Column(children: [gallery, const SizedBox(height: 18), words]),
        ),
        if (d.similar.isNotEmpty) ...[
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: _Heading(context.l10n.adsSimilar)),
          CardRail(children: [for (final ad in d.similar) AdCardTile(ad, width: 190)]),
        ],
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 10),
    child: Semantics(header: true, child: Text(text, style: context.text.titleLarge)),
  );
}

class _Gallery extends StatefulWidget {
  const _Gallery({required this.photos, required this.vertical});
  final List<String> photos;
  final String vertical;

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  var _page = 0;

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          if (photos.isEmpty)
            Positioned.fill(child: AdPhoto(null, vertical: widget.vertical))
          else
            Semantics(
              label: context.l10n.adsPhotoOf(_page + 1, photos.length),
              child: PageView.builder(
                itemCount: photos.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) => AdPhoto(photos[i], vertical: widget.vertical),
              ),
            ),
          if (photos.length > 1)
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < photos.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == _page ? 18 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: QjTokensLight.white.withValues(alpha: i == _page ? 1 : 0.6),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SellerCard extends ConsumerWidget {
  const _SellerCard(this.s);
  final Seller s;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final enums = ref.watch(enumsProvider);
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: c.cobalt50,
          child: Text(
            s.name.isEmpty ? '?' : s.name.characters.first.toUpperCase(),
            style: TextStyle(color: c.cobalt, fontWeight: FontWeight.w700),
          ),
        ),
        title: Text(s.company ?? s.name, style: context.text.titleSmall),
        subtitle: Text(
          [
            if (s.kind != null) enums.label(Enums.listingSellerKind, s.kind),
            if (s.memberSince != null) context.l10n.adsMemberSince(Fmt.date(s.memberSince!)),
            context.l10n.adsLiveCount(s.activeListings),
            if (s.identityVerified) context.l10n.verifyBadge,
          ].join(' · '),
          style: context.text.bodySmall,
        ),
        trailing: s.phoneVerified ? QjIcon(QjIcons.checkCircle, size: 20, color: c.mint, semanticLabel: context.l10n.adsPhoneVerified) : null,
      ),
    );
  }
}

/// The ad's link by WhatsApp or copied (InviteShare in rewards: no share package in the app).
Future<void> shareAd(BuildContext context, WidgetRef ref, ListingCard card) async {
  final l = context.l10n;
  final link = sitePageUri(ref.read(siteUrlProvider), ['ad', card.slug]);
  if (link == null) {
    showMessage(context, l.toolsCouldNotOpenPage);
    return;
  }
  final text = l.adsShareText(card.title, ref.read(settingsProvider).siteName, '$link');
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const QjIcon(QjIcons.wa, size: 20),
            title: const Text('WhatsApp'),
            onTap: () async {
              Navigator.pop(sheet);
              final opened = await launchUrl(Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}'), mode: LaunchMode.externalApplication);
              if (!opened && context.mounted) showMessage(context, l.accCouldNotOpen);
            },
          ),
          ListTile(
            leading: const QjIcon(QjIcons.copy, size: 20),
            title: Text(l.adsCopyLink),
            onTap: () async {
              Navigator.pop(sheet);
              await Clipboard.setData(ClipboardData(text: '$link'));
              if (context.mounted) showMessage(context, l.accLinkCopied);
            },
          ),
        ],
      ),
    ),
  );
}

/// The owner's own ad: the My ads card with its stats and actions (the owner banner on the web).
class _OwnerCard extends ConsumerWidget {
  const _OwnerCard(this.d);
  final ListingDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = d.card.id;
    final ad = ref.watch(sellerAdProvider(id)).value;
    if (ad == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.adsYourAd, style: context.text.titleSmall),
          const SizedBox(height: 6),
          MyAdCard(
            ad: ad,
            ownPage: true,
            onChanged: ([_]) {
              ref.invalidate(sellerAdProvider(id));
              ref.invalidate(adDetailProvider(d.card.slug));
            },
          ),
        ],
      ),
    );
  }
}

class _ContactBar extends ConsumerStatefulWidget {
  const _ContactBar(this.d);
  final ListingDetail d;

  @override
  ConsumerState<_ContactBar> createState() => _ContactBarState();
}

class _ContactBarState extends ConsumerState<_ContactBar> {
  var _revealing = false;
  String? _phone;

  /// Saving and calling need an account: send the person to sign in, then back here.
  bool _signedIn() {
    if (ref.read(sessionProvider).value != null) return true;
    context.push(Uri(path: '/auth/login', queryParameters: {'from': '/ad/${widget.d.card.slug}'}).toString());
    return false;
  }

  Future<void> _call() async {
    if (!_signedIn()) return;
    if (_phone == null) {
      setState(() => _revealing = true);
      try {
        _phone = await ref.read(adsRepositoryProvider).revealPhone(widget.d.card.id);
      } on ApiException catch (e) {
        if (mounted) showMessage(context, e.formMessage);
        return;
      } finally {
        if (mounted) setState(() => _revealing = false);
      }
    }
    if (_phone == null) {
      if (mounted) showMessage(context, context.l10n.adsNoNumber);
      return;
    }
    final settings = ref.read(settingsProvider);
    final uri = Uri(scheme: 'tel', path: '+${settings.phoneCountryCode}$_phone');
    if (!await launchUrl(uri) && mounted) showMessage(context, context.l10n.adsCallNumber(_phone!));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final card = widget.d.card;
    ref.read(savedAdsProvider.notifier).want(card.id);
    final saved = ref.watch(savedAdsProvider.select((m) => m[card.id] ?? false));
    return ActionBar(
      child: Row(
        children: [
          IconButton.outlined(
            tooltip: saved ? context.l10n.adsRemoveFromSaved : context.l10n.commonSave,
            isSelected: saved,
            onPressed: () => toggleSavedAd(context, ref, card, from: '/ad/${card.slug}'),
            icon: QjIcon(QjIcons.heart, size: 20, color: saved ? c.rose : c.ink2),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _revealing ? null : _call,
              icon: _revealing
                  ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : const QjIcon(QjIcons.call, size: 18),
              label: Text(_phone ?? context.l10n.adsCall),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ChatStartButton(
              subjectType: 'listing',
              subjectId: widget.d.card.id,
              from: '/ad/${widget.d.card.slug}',
              label: context.l10n.adsChat,
              vertical: widget.d.card.vertical,
              category: widget.d.card.categorySlug,
              city: widget.d.card.citySlug,
            ),
          ),
        ],
      ),
    );
  }
}
