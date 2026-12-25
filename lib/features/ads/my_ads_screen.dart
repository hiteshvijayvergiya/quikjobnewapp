import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../account/performance_card.dart';
import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../local_jobs/my_local_jobs_repository.dart' show daysLeft;
import '../account/rewards_repository.dart';
import 'ad_card.dart';
import 'my_ads_repository.dart';

/// Tabs in the order a seller thinks about them; a tab shows when it has ads or is always useful (as on the web).
const _tabOrder = ['active', 'pending_review', 'draft', 'paused', 'expired', 'sold', 'rejected', 'removed'];
const _always = {'active', 'pending_review', 'sold', 'expired'};

/// My ads (web `/my-ads`, prototype #/myads): the seller's ads by status with counts per status, each ad's numbers,
/// the reason a rejected one was turned down, and every action the API allows in place.
class MyAdsScreen extends ConsumerStatefulWidget {
  const MyAdsScreen({super.key, this.status});

  /// From links like `/my-ads?status=draft`.
  final String? status;

  @override
  ConsumerState<MyAdsScreen> createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends ConsumerState<MyAdsScreen> {
  late String? _status = _tabOrder.contains(widget.status) ? widget.status : null;
  Map<String, int>? _counts;
  SellerAd? _expiring;

  /// Bumped to load the list again after an action.
  var _round = 0;

  /// After an action: load again, and follow the ad to its new tab when it left the one shown (a published draft
  /// would otherwise leave "Nothing here" behind).
  void _reload([String? status]) => setState(() {
    _round++;
    if (_status != null && status != null && status != _status) _status = status;
  });

  // the Post tab lives in the bottom bar
  void _post() => context.go('/post');

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final s = ref.watch(settingsProvider);
    final repo = ref.watch(myAdsRepositoryProvider);
    final counts = _counts ?? const {};
    final all = counts.values.fold(0, (a, b) => a + b);
    final expiring = _expiring;

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(context.l10n.accountMyAds, line: all > 0 ? context.l10n.adsMyAdsSummary(all) : context.l10n.adsMyAdsIntro, scene: 'post'),
        if (expiring != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Card(
              color: context.qj.marigold50,
              child: ListTile(
                leading: QjIcon(QjIcons.clock, size: 20, color: context.qj.ink),
                title: Text(context.l10n.adsExpiresSoon(expiring.card.title), style: context.text.titleSmall),
                subtitle: Text(context.l10n.adsRenewToKeep),
              ),
            ),
          ),
        if (all > 0) PerformanceCard(PerformancePart.listings, onStatus: (t) => setState(() => _status = t)),
        if (all > 0)
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                for (final t in [null, ..._tabOrder.where((t) => _always.contains(t) || (counts[t] ?? 0) > 0)])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text('${t == null ? context.l10n.notifAll : enums.label(Enums.listingStatus, t)} ${t == null ? all : (counts[t] ?? 0)}'),
                      selected: _status == t,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _status = t),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );

    return ListPage(
      title: context.l10n.accountMyAds,
      back: '/account',
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: TextButton.icon(onPressed: _post, icon: const QjIcon(QjIcons.plus, size: 16), label: Text(context.l10n.adsPostAnAd)),
        ),
      ],
      body: PagedList<SellerAd>(
        queryKey: (_status, _round, ref.watch(myPostsChangedProvider)),
        header: header,
        load: (page) async {
          final res = await repo.list(status: _status, page: page, size: s.listingsPageSize);
          if (page == 1 && mounted) {
            setState(() {
              _counts = res.statusCounts;
              // a tab shown only while it has ads (draft, paused...) is gone once emptied, say by an edit that published
              if (_status != null && !_always.contains(_status) && (res.statusCounts[_status] ?? 0) == 0) _status = null;
              _expiring = res.rows.where((a) => a.status == 'active' && a.steps.contains('renew')).firstOrNull;
            });
          }
          return (res.rows, res.total);
        },
        itemBuilder: (context, ad) => MyAdCard(key: ValueKey('my-ad-${ad.id}'), ad: ad, onChanged: _reload),
        empty: EmptyState(
          icon: QjIcons.tag,
          title: all > 0 ? context.l10n.adsNothingHere : context.l10n.adsNoneYet,
          message: _status == 'sold' ? context.l10n.adsSoldEmpty : (all > 0 ? context.l10n.adsStatusEmpty : context.l10n.adsNoneYetBody),
          action: all > 0
              ? OutlinedButton(onPressed: () => setState(() => _status = null), child: Text(context.l10n.adsShowAll))
              : FilledButton(onPressed: _post, child: Text(context.l10n.adsPostAnAd)),
        ),
      ),
    );
  }
}

/// How each action looks and what it says once done (MyAdActions on the web).
(String, String, String) _look(SellerAction a, AppLocalizations t) => switch (a) {
  SellerAction.submit => (t.adsActPublish, QjIcons.send, t.adsActPublishDone),
  SellerAction.renew => (t.adsActRenew, QjIcons.refresh, t.adsActRenewDone),
  SellerAction.sold => (t.adsActSold, QjIcons.check, t.adsActSoldDone),
  SellerAction.pause => (t.adsActPause, QjIcons.pause, t.adsActPauseDone),
  SellerAction.resume => (t.adsActResume, QjIcons.eye, t.adsActResumeDone),
  SellerAction.delete => (t.commonDelete, QjIcons.trash, t.adsActDeleteDone),
};

/// One of the seller's ads with its stats and actions; also on the ad's own page for its owner ([ownPage]).
class MyAdCard extends ConsumerStatefulWidget {
  const MyAdCard({super.key, required this.ad, required this.onChanged, this.ownPage = false});
  final SellerAd ad;
  final void Function([String? status]) onChanged;

  /// On the ad's page: no link to itself, and no delete (that is in My ads, where the list stays).
  final bool ownPage;

  @override
  ConsumerState<MyAdCard> createState() => _MyAdCardState();
}

class _MyAdCardState extends ConsumerState<MyAdCard> {
  SellerAction? _busy;
  var _answering = false;

  /// Rent ads say "rented" (isRent on the web: a price per month or day).
  bool get _rent => const {'month', 'day'}.contains(widget.ad.card.price?.per);

  /// Sold asks where it went (ListingSoldWhere) and, for a sale here, who bought it; delete asks to confirm. Null when cancelled.
  Future<({String? soldWhere, int? buyerId})?> _confirm(SellerAction a) async {
    final title = widget.ad.card.title;
    if (a == SellerAction.delete) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.l10n.adsDeleteQ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleSmall),
              const SizedBox(height: 8),
              Text(context.l10n.adsDeleteBody),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.adsKeepIt)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: context.qj.rose),
              onPressed: () => Navigator.pop(context, true),
              child: Text(context.l10n.adsDeleteAd),
            ),
          ],
        ),
      );
      return ok == true ? (soldWhere: null, buyerId: null) : null;
    }
    final options = ref.read(enumsProvider).options(Enums.listingSoldWhere);
    var where = options.firstOrNull?.value;
    var buyer = 0; // 0: does not want to say
    // naming the buyer is optional, so a failed list only leaves the question out
    final buyers = ref.read(myAdsRepositoryProvider).buyers(widget.ad.id).then((b) => b, onError: (_) => const <DealBuyer>[]);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, set) => AlertDialog(
          scrollable: true,
          title: Text(_rent ? context.l10n.adsMarkRentedQ : context.l10n.adsMarkSoldQ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleSmall),
              const SizedBox(height: 8),
              Text(context.l10n.adsSoldWhere),
              RadioGroup<String>(
                groupValue: where,
                onChanged: (v) => set(() => where = v),
                child: Column(
                  children: [for (final o in options) RadioListTile<String>(value: o.value, title: Text(o.label), contentPadding: EdgeInsets.zero)],
                ),
              ),
              if (where == 'quikjob')
                FutureBuilder(
                  future: buyers,
                  builder: (context, list) => list.data?.isEmpty ?? true
                      ? const SizedBox.shrink()
                      : RadioGroup<int>(
                          groupValue: buyer,
                          onChanged: (v) => set(() => buyer = v ?? 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              Text(context.l10n.soldWho),
                              for (final b in [...list.data!, (id: 0, name: context.l10n.soldSkip)])
                                RadioListTile<int>(value: b.id, title: Text(b.name), contentPadding: EdgeInsets.zero),
                            ],
                          ),
                        ),
                ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.commonCancel)),
            FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(_rent ? context.l10n.adsActRented : context.l10n.adsActSold)),
          ],
        ),
      ),
    );
    return ok == true ? (soldWhere: where, buyerId: where == 'quikjob' && buyer != 0 ? buyer : null) : null;
  }

  Future<void> _run(SellerAction a) async {
    if (_busy != null) return;
    String? soldWhere;
    int? buyerId;
    if (a == SellerAction.sold || a == SellerAction.delete) {
      final answer = await _confirm(a);
      if (answer == null) return;
      soldWhere = answer.soldWhere;
      buyerId = answer.buyerId;
    }
    setState(() => _busy = a);
    try {
      final saved = await ref.read(myAdsRepositoryProvider).run(widget.ad.id, a, soldWhere: soldWhere, buyerId: buyerId);
      if (!mounted) return;
      showMessage(context, a == SellerAction.sold && _rent ? context.l10n.adsActRentedDone : _look(a, context.l10n).$3);
      // a sent draft leaves the Draft tab: follow it to live or in review
      widget.onChanged(a == SellerAction.submit ? saved?.status : null);
    } on ApiException catch (e) {
      if (!mounted) return;
      // publishing an unfinished draft names what is missing, so the seller knows what to edit
      final missing = e.fieldErrors.entries.where((x) => x.key != formErrorKey).expand((x) => x.value).take(2).toList();
      showMessage(context, missing.isNotEmpty ? context.l10n.adsEditToFix(missing.join(' ')) : e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _stillAvailable() async {
    setState(() => _answering = true);
    try {
      await ref.read(myAdsRepositoryProvider).stillAvailable(widget.ad.id);
      if (mounted) widget.onChanged();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _answering = false);
    }
  }

  Future<void> _edit() async {
    await context.push('/my-ads/${widget.ad.id}/edit');
    if (mounted) widget.onChanged();
  }

  /// The coin shop with this ad picked.
  Future<void> _boost() async {
    await context.push('/account/rewards?tab=shop&boost=${widget.ad.id}');
    if (mounted) widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    final s = ref.watch(settingsProvider);
    final c = context.qj;
    final a = widget.ad;
    final card = a.card;
    final left = a.status == 'active' ? daysLeft(a.expiresAt) : null;
    final boostedUntil = ref.watch(perksProvider).value?.boostUntil(a.id);
    final soon = left != null && left <= s.listingRenewWindowDays;
    final shown = const {'active', 'paused', 'sold', 'expired'}.contains(a.status);
    final place = card.place.isEmpty ? context.l10n.adsNoCity : card.place;
    final when = card.publishedAt != null
        ? context.l10n.adsPostedAgo(Fmt.ago(card.publishedAt))
        : (a.createdAt != null ? context.l10n.adsCreatedAgo(Fmt.ago(a.createdAt)) : '');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              // the ad's page shows the owner a preview in every status
              onTap: widget.ownPage ? null : () => context.push('/ad/${card.slug}'),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(QjRadius.md),
                    child: SizedBox.square(dimension: 72, child: AdPhoto(card.coverUrl, vertical: card.vertical)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(card.title, style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Text(
                          priceText(card.price, enums),
                          style: context.text.titleSmall?.copyWith(color: c.ink, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          [place, when].where((x) => x.isNotEmpty).join(' · '),
                          style: context.text.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Tag(
                    enums.label(Enums.listingStatus, a.status),
                    tone: switch (a.status) {
                      'active' || 'sold' => TagTone.good,
                      'pending_review' || 'draft' => TagTone.brand,
                      'rejected' || 'removed' || 'expired' => TagTone.warn,
                      _ => TagTone.neutral,
                    },
                  ),
                ],
              ),
            ),
            if (shown) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 14,
                runSpacing: 6,
                children: [
                  _Stat(QjIcons.eye, context.l10n.adsViews(a.viewsCount)),
                  _Stat(QjIcons.chat, context.l10n.adsChats(a.chatsCount)),
                  _Stat(QjIcons.heart, context.l10n.adsSaves(a.savesCount)),
                ],
              ),
            ],
            if (left != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (soon) ...[QjIcon(QjIcons.alert, size: 14, color: c.rose), const SizedBox(width: 4)],
                  Text(
                    left == 0 ? context.l10n.adsExpiresToday : (soon ? context.l10n.adsExpiresInDays(left) : context.l10n.adsLiveForDays(left)),
                    style: context.text.bodySmall?.copyWith(color: soon ? c.rose : null),
                  ),
                ],
              ),
            ],
            if (a.askedAvailable) ...[
              const SizedBox(height: 8),
              Text(context.l10n.adsStillAsk, style: context.text.bodyMedium),
              const SizedBox(height: 6),
              FilledButton(onPressed: _answering ? null : _stillAvailable, child: Text(context.l10n.adsStillYes)),
            ],
            if (boostedUntil != null) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  QjIcon(QjIcons.zap, size: 14, color: c.cobalt),
                  const SizedBox(width: 4),
                  Text(context.l10n.adsBoostedUntil(Fmt.date(boostedUntil)), style: context.text.bodySmall?.copyWith(color: c.cobalt)),
                ],
              ),
            ],
            if ((a.status == 'rejected' || a.status == 'removed') && (a.rejectReason != null || a.statusNote != null)) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: c.rose50, borderRadius: BorderRadius.circular(QjRadius.md)),
                child: Text(
                  [
                    a.rejectReason != null ? '${enums.label(Enums.listingRejectReason, a.rejectReason)}.' : context.l10n.adsRemovedByTeam,
                    ?a.statusNote,
                    if (a.status == 'rejected') context.l10n.adsFixAndPublish,
                  ].join(' '),
                  style: context.text.bodySmall?.copyWith(color: c.roseInk),
                ),
              ),
            ],
            if (a.status == 'pending_review') ...[const SizedBox(height: 8), Text(context.l10n.adsPendingNote, style: context.text.bodySmall)],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final step in a.steps.where((x) => !widget.ownPage || x != SellerAction.delete.name))
                  if (step == 'edit')
                    OutlinedButton.icon(
                      onPressed: _busy == null ? _edit : null,
                      icon: const QjIcon(QjIcons.edit, size: 16),
                      label: Text(context.l10n.adsEdit),
                    )
                  else
                    _actionButton(SellerAction.values.byName(step)),
                if (a.status == 'active')
                  OutlinedButton.icon(
                    onPressed: _busy == null ? _boost : null,
                    icon: const QjIcon(QjIcons.zap, size: 16),
                    label: Text(context.l10n.adsBoost),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(SellerAction a) {
    final (label, icon, _) = _look(a, context.l10n);
    final text = a == SellerAction.sold && _rent ? context.l10n.adsActRented : label;
    final busy = _busy == a;
    final child = busy
        ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
        : QjIcon(icon, size: 16, color: a == SellerAction.delete ? context.qj.rose : null);
    final onPressed = _busy == null ? () => _run(a) : null;
    return switch (a) {
      SellerAction.submit || SellerAction.renew => FilledButton.icon(onPressed: onPressed, icon: child, label: Text(text)),
      SellerAction.delete => TextButton.icon(
        onPressed: onPressed,
        icon: child,
        label: Text(text, style: TextStyle(color: context.qj.roseInk)),
      ),
      SellerAction.pause => TextButton.icon(onPressed: onPressed, icon: child, label: Text(text)),
      SellerAction.sold || SellerAction.resume => OutlinedButton.icon(onPressed: onPressed, icon: child, label: Text(text)),
    };
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.icon, this.text);
  final String icon, text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      QjIcon(icon, size: 14, color: context.qj.ink3),
      const SizedBox(width: 4),
      Text(text, style: context.text.bodySmall),
    ],
  );
}
