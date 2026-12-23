import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/api/api_error.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart';
import '../ads/my_ads_repository.dart';
import '../auth/session.dart';
import 'account_widgets.dart';
import 'rewards_repository.dart';

/// The coin shop (web rewards "Spend your coins"): packs that unlock a boosted ad or no ads for some days, and what
/// is on now. Coins have no money value. [boostAd] is the ad picked on My ads, used for a boost until changed.
class CoinShopTab extends ConsumerStatefulWidget {
  const CoinShopTab({super.key, this.boostAd});
  final int? boostAd;

  @override
  ConsumerState<CoinShopTab> createState() => _CoinShopTabState();
}

class _CoinShopTabState extends ConsumerState<CoinShopTab> {
  late int? _chosen = widget.boostAd;
  int? _busy;

  /// The purchase being tried and its key: a retry after no answer reuses the key, so it spends once.
  (int, int?)? _attempt;
  String? _key;

  void _refresh() {
    ref.invalidate(walletProvider);
    ref.invalidate(perksProvider);
  }

  /// The ad chosen on My ads while it is still live, else the one picked in the sheet.
  Future<SellerAd?> _pickAd() async {
    if (_chosen != null) {
      final ads = await ref.read(liveAdsProvider.future).catchError((_) => const <SellerAd>[]);
      final ad = ads.where((a) => a.id == _chosen).firstOrNull;
      if (ad != null) return ad;
    }
    if (!mounted) return null;
    return showModalBottomSheet<SellerAd>(context: context, showDragHandle: true, builder: (_) => const _AdPicker());
  }

  Future<void> _buy(CoinPack p) async {
    if (_busy != null) return;
    SellerAd? ad;
    if (p.boost) {
      ad = await _pickAd();
      if (ad == null || !mounted) return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.shopConfirmTitle(Fmt.grouped(p.price))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.shopConfirmBody(p.name, context.l10n.shopDays(p.days))),
            if (ad != null) ...[const SizedBox(height: 6), Text(context.l10n.shopConfirmAd(ad.card.title), style: context.text.titleSmall)],
            const SizedBox(height: 8),
            Text(context.l10n.shopConfirmNote, style: context.text.bodySmall),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(context.l10n.shopSpend)),
        ],
      ),
    );
    if (ok != true || !mounted) return;

    final attempt = (p.id, ad?.id);
    if (_attempt != attempt) {
      _attempt = attempt;
      _key = newBuyKey();
    }
    setState(() => _busy = p.id);
    try {
      final (_, perks) = await ref.read(rewardsRepositoryProvider).buy(p.id, key: _key!, listingId: ad?.id);
      _attempt = null;
      // no-ads time lives on the session (MeResponse.adFreeUntil), which the banners read
      if (ad == null) unawaited(ref.read(sessionProvider.notifier).refresh());
      if (!mounted) return;
      final until = ad != null ? perks.boostUntil(ad.id) : perks.adFreeUntil;
      if (until != null) {
        showMessage(context, ad != null ? context.l10n.shopDoneBoost(Fmt.date(until)) : context.l10n.shopDoneAdFree(Fmt.date(until)));
      }
      _refresh();
    } on ApiException catch (e) {
      // the server answered, so nothing is left half-sent: the next tap is a new purchase
      if (!e.isNetwork) _attempt = null;
      if (!mounted) return;
      showMessage(context, e.formMessage);
      _refresh();
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final balance = ref.watch(walletProvider).value?.balance;
    final perks = ref.watch(perksProvider).value;
    final chosen = _chosen == null ? null : ref.watch(liveAdsProvider).value?.where((a) => a.id == _chosen).firstOrNull;
    final c = context.qj;
    return KeepData(
      value: ref.watch(coinPacksProvider),
      onRetry: () => ref.invalidate(coinPacksProvider),
      data: (packs) => RefreshIndicator(
        onRefresh: () {
          _refresh();
          return ref.refresh(coinPacksProvider.future);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            Semantics(header: true, child: Text(context.l10n.shopTitle, style: context.text.titleMedium)),
            const SizedBox(height: 4),
            Text(context.l10n.shopIntro, style: context.text.bodySmall),
            if (balance != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  QjIcon(QjIcons.coin, size: 18, color: c.cobalt),
                  const SizedBox(width: 6),
                  Text(context.l10n.shopBalance(Fmt.grouped(balance)), style: context.text.titleSmall),
                ],
              ),
            ],
            if (perks != null && (perks.adFreeUntil != null || perks.boosts.isNotEmpty)) ...[
              const SizedBox(height: 16),
              Text(context.l10n.shopOnNow, style: context.text.titleSmall),
              const SizedBox(height: 6),
              if (perks.adFreeUntil case final until?) _PerkLine(QjIcons.eyeOff, context.l10n.shopAdFreeUntil(Fmt.date(until))),
              for (final b in perks.boosts) _PerkLine(QjIcons.zap, context.l10n.shopBoostedUntil(b.title, Fmt.date(b.until))),
            ],
            if (chosen != null) ...[
              const SizedBox(height: 12),
              Card(
                color: c.cobalt50,
                child: ListTile(
                  leading: QjIcon(QjIcons.zap, size: 20, color: c.cobalt),
                  title: Text(context.l10n.shopBoosting(chosen.card.title), style: context.text.titleSmall),
                  trailing: TextButton(onPressed: () => setState(() => _chosen = null), child: Text(context.l10n.shopPickAnother)),
                ),
              ),
            ],
            const SizedBox(height: 16),
            if (packs.isEmpty)
              EmptyState(icon: QjIcons.store, title: context.l10n.shopEmpty, message: context.l10n.shopEmptyBody)
            else
              for (final p in packs) _PackCard(pack: p, balance: balance, busy: _busy == p.id, onBuy: _busy == null ? () => _buy(p) : null),
          ],
        ),
      ),
    );
  }
}

class _PerkLine extends StatelessWidget {
  const _PerkLine(this.icon, this.text);
  final String icon, text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        QjIcon(icon, size: 16, color: context.qj.mint),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: context.text.bodyMedium)),
      ],
    ),
  );
}

class _PackCard extends StatelessWidget {
  const _PackCard({required this.pack, required this.balance, required this.busy, required this.onBuy});
  final CoinPack pack;

  /// Null while the wallet loads: the button waits.
  final int? balance;
  final bool busy;
  final VoidCallback? onBuy;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final short = balance == null ? 0 : pack.price - balance!;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: c.cobalt50, borderRadius: BorderRadius.circular(QjRadius.sm)),
              child: QjIcon(pack.boost ? QjIcons.zap : QjIcons.eyeOff, size: 20, color: c.cobalt),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pack.name, style: context.text.titleSmall),
                  if (pack.description.isNotEmpty) Text(pack.description, style: context.text.bodySmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(context.l10n.shopPrice(Fmt.grouped(pack.price)), style: context.text.titleSmall?.copyWith(color: c.cobalt)),
                      Text(context.l10n.shopDays(pack.days), style: context.text.bodySmall),
                      if (short > 0)
                        FilledButton.tonal(onPressed: null, child: Text(context.l10n.shopShort(short)))
                      else
                        FilledButton(
                          onPressed: balance == null ? null : onBuy,
                          child: busy
                              ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                              : Text(context.l10n.shopUse(Fmt.grouped(pack.price))),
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

/// The person's live ads to pick one to boost; none yet leads to posting one.
class _AdPicker extends ConsumerWidget {
  const _AdPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perks = ref.watch(perksProvider).value;
    return SafeArea(
      child: AsyncBody(
        value: ref.watch(liveAdsProvider),
        onRetry: () => ref.invalidate(liveAdsProvider),
        data: (ads) => ads.isEmpty
            ? EmptyState(
                icon: QjIcons.tag,
                title: context.l10n.shopNoLiveAds,
                message: context.l10n.shopNoLiveAdsBody,
                action: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // the Post tab lives in the bottom bar
                    context.go('/post');
                  },
                  child: Text(context.l10n.adsPostAnAd),
                ),
              )
            : ListView(
                shrinkWrap: true,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                    child: Text(context.l10n.shopPickAd, style: context.text.titleMedium),
                  ),
                  for (final a in ads)
                    ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(QjRadius.sm),
                        child: SizedBox.square(dimension: 44, child: AdPhoto(a.card.coverUrl, vertical: a.card.vertical)),
                      ),
                      title: Text(a.card.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: switch (perks?.boostUntil(a.id)) {
                        final until? => Text(context.l10n.adsBoostedUntil(Fmt.date(until))),
                        null => null,
                      },
                      onTap: () => Navigator.pop(context, a),
                    ),
                ],
              ),
      ),
    );
  }
}
