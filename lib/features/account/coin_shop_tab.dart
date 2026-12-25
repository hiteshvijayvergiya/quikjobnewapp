import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import 'account_widgets.dart';
import 'rewards_repository.dart';

/// The coin shop (web rewards "Spend your coins"): packs that unlock a boost, bump or highlight on an ad, a featured
/// job, one more free post, or no ads, and what is on now. Coins have no money value. [boostAd] is the ad picked on
/// My ads, used for a listing perk until changed.
class CoinShopTab extends ConsumerStatefulWidget {
  const CoinShopTab({super.key, this.boostAd});
  final int? boostAd;

  @override
  ConsumerState<CoinShopTab> createState() => _CoinShopTabState();
}

/// What a pack goes on: a post ([id]) or a section ([vertical]); both null for the account.
typedef _Target = ({int? id, String? vertical, String title});

/// How each perk shows (PERK_UI on the web).
String perkIcon(String perk) => switch (perk) {
  'listing_boost' => QjIcons.zap,
  'listing_bump' => QjIcons.up,
  'listing_highlight' => QjIcons.sparkle,
  'job_feature' => QjIcons.brief,
  'local_job_feature' => QjIcons.hardhat,
  'extra_post' => QjIcons.plusCircle,
  _ => QjIcons.eyeOff,
};

String _perkName(AppLocalizations l, String perk) => switch (perk) {
  'listing_boost' => l.shopPerkBoost,
  'listing_bump' => l.shopPerkBump,
  'listing_highlight' => l.shopPerkHighlight,
  'job_feature' => l.shopPerkJob,
  'local_job_feature' => l.shopPerkLocalJob,
  _ => l.shopPerkExtraPost,
};

class _CoinShopTabState extends ConsumerState<CoinShopTab> {
  late int? _chosen = widget.boostAd;
  int? _busy;

  /// The purchase being tried and its key: a retry after no answer reuses the key, so it spends once.
  (int, int?, String?)? _attempt;
  String? _key;

  void _refresh() {
    ref.invalidate(walletProvider);
    ref.invalidate(perksProvider);
    ref.invalidate(coinTargetsProvider);
  }

  /// The ad chosen on My ads for a listing perk while it is still live, else the post or section picked in a sheet.
  Future<_Target?> _pickTarget(CoinPack p) async {
    if (p.target == 'account') return (id: null, vertical: null, title: '');
    final targets = await ref.read(coinTargetsProvider.future).catchError((_) => const CoinTargets());
    if (!mounted) return null;
    if (p.target == 'vertical') {
      final names = ref.read(enumsProvider);
      final x = await showModalBottomSheet<TargetSection>(
        context: context,
        showDragHandle: true,
        builder: (_) => _SectionPicker(targets.sections),
      );
      return x == null ? null : (id: null, vertical: x.vertical, title: names.label(Enums.vertical, x.vertical));
    }
    final posts = targets.postsFor(p) ?? const [];
    final chosen = p.target == 'listing' ? posts.where((a) => a.id == _chosen).firstOrNull : null;
    final post =
        chosen ??
        await showModalBottomSheet<TargetPost>(
          context: context,
          showDragHandle: true,
          builder: (_) => _PostPicker(posts: posts, perk: p.perk),
        );
    return post == null ? null : (id: post.id, vertical: null, title: post.title);
  }

  Future<void> _buy(CoinPack p) async {
    if (_busy != null) return;
    final target = await _pickTarget(p);
    if (target == null || !mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.shopConfirmTitle(Fmt.grouped(p.price))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.shopConfirmBody(p.name, context.l10n.shopDays(p.days))),
            if (target.title.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                p.target == 'listing' ? context.l10n.shopConfirmAd(target.title) : context.l10n.shopConfirmOn(target.title),
                style: context.text.titleSmall,
              ),
            ],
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

    final attempt = (p.id, target.id, target.vertical);
    if (_attempt != attempt) {
      _attempt = attempt;
      _key = newBuyKey();
    }
    setState(() => _busy = p.id);
    try {
      final (_, perks) = await ref.read(rewardsRepositoryProvider).buy(p.id, key: _key!, targetId: target.id, vertical: target.vertical);
      _attempt = null;
      // no-ads time lives on the session (MeResponse.adFreeUntil), which the banners read
      if (p.perk == 'ad_free') unawaited(ref.read(sessionProvider.notifier).refresh());
      if (!mounted) return;
      final on = perks.active.where((a) => a.perk == p.perk && a.targetId == target.id && a.vertical == target.vertical).firstOrNull;
      if (p.perk == 'ad_free' && perks.adFreeUntil != null) {
        showMessage(context, context.l10n.shopDoneAdFree(Fmt.date(perks.adFreeUntil!)));
      } else if (p.boost && on != null) {
        showMessage(context, context.l10n.shopDoneBoost(Fmt.date(on.until)));
      } else if (on != null) {
        showMessage(context, context.l10n.shopDoneUntil(Fmt.date(on.until)));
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
    final targets = ref.watch(coinTargetsProvider).value;
    final enums = ref.watch(enumsProvider);
    final chosen = _chosen == null ? null : targets?.listings.where((a) => a.id == _chosen).firstOrNull;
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
            if (perks != null && (perks.adFreeUntil != null || perks.active.isNotEmpty)) ...[
              const SizedBox(height: 16),
              Text(context.l10n.shopOnNow, style: context.text.titleSmall),
              const SizedBox(height: 6),
              if (perks.adFreeUntil case final until?) _PerkLine(QjIcons.eyeOff, context.l10n.shopAdFreeUntil(Fmt.date(until))),
              for (final a in perks.active)
                _PerkLine(
                  perkIcon(a.perk),
                  context.l10n.shopPerkUntil(
                    _perkName(context.l10n, a.perk),
                    a.vertical != null ? enums.label(Enums.vertical, a.vertical!) : a.title,
                    Fmt.date(a.until),
                  ),
                ),
            ],
            if (chosen != null) ...[
              const SizedBox(height: 12),
              Card(
                color: c.cobalt50,
                child: ListTile(
                  leading: QjIcon(QjIcons.zap, size: 20, color: c.cobalt),
                  title: Text(context.l10n.shopBoosting(chosen.title), style: context.text.titleSmall),
                  trailing: TextButton(onPressed: () => setState(() => _chosen = null), child: Text(context.l10n.shopPickAnother)),
                ),
              ),
            ],
            const SizedBox(height: 16),
            if (packs.isEmpty)
              EmptyState(icon: QjIcons.store, title: context.l10n.shopEmpty, message: context.l10n.shopEmptyBody)
            else
              for (final p in packs)
                _PackCard(
                  pack: p,
                  balance: balance,
                  busy: _busy == p.id,
                  freeLeft: p.target == 'vertical' && targets != null && targets.fullSections.isEmpty,
                  onBuy: _busy == null ? () => _buy(p) : null,
                ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(context.l10n.accRefundNote, style: context.text.bodySmall),
            ),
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
  const _PackCard({required this.pack, required this.balance, required this.busy, required this.freeLeft, required this.onBuy});
  final CoinPack pack;

  /// Null while the wallet loads: the button waits.
  final int? balance;
  final bool busy;

  /// An extra post while every section still has free posts: nothing to buy yet.
  final bool freeLeft;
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
              child: QjIcon(perkIcon(pack.perk), size: 20, color: c.cobalt),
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
                      else if (freeLeft)
                        FilledButton.tonal(onPressed: null, child: Text(context.l10n.shopFreeLeft))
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

/// The person's posts a perk can go on; none yet leads to posting one.
class _PostPicker extends StatelessWidget {
  const _PostPicker({required this.posts, required this.perk});
  final List<TargetPost> posts;
  final String perk;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: posts.isEmpty
        ? EmptyState(
            icon: QjIcons.tag,
            title: perk.startsWith('listing') ? context.l10n.shopNoLiveAds : context.l10n.shopNoPosts,
            message: perk.startsWith('listing') ? context.l10n.shopNoLiveAdsBody : context.l10n.shopNoPostsBody,
            action: FilledButton(
              onPressed: () {
                Navigator.pop(context);
                // the Post tab lives in the bottom bar
                context.go('/post');
              },
              child: Text(perk.startsWith('listing') ? context.l10n.adsPostAnAd : context.l10n.accPostNow),
            ),
          )
        : ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(perk == 'listing_boost' ? context.l10n.shopPickAd : context.l10n.shopPickPost, style: context.text.titleMedium),
              ),
              for (final a in posts)
                ListTile(
                  title: Text(a.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle: switch (a.until[perk]) {
                    final until? => Text(context.l10n.adsBoostedUntil(Fmt.date(until))),
                    null => null,
                  },
                  onTap: () => Navigator.pop(context, a),
                ),
            ],
          ),
  );
}

/// The sections with a free post limit; only the ones used up can take one more.
class _SectionPicker extends ConsumerWidget {
  const _SectionPicker(this.sections);
  final List<TargetSection> sections;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(context.l10n.shopPickSection, style: context.text.titleMedium),
          ),
          for (final x in sections)
            ListTile(
              enabled: x.left == 0,
              title: Text(enums.label(Enums.vertical, x.vertical)),
              subtitle: Text(context.l10n.shopSectionLeft(x.left, x.allowed)),
              onTap: () => Navigator.pop(context, x),
            ),
        ],
      ),
    );
  }
}
