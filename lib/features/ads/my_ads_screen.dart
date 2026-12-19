import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../local_jobs/my_local_jobs_repository.dart' show daysLeft;
import 'ad_card.dart';
import 'my_ads_repository.dart';

/// Tabs in the order a seller thinks about them; a tab shows when it has ads or is always useful (as on the web).
const _tabOrder = ['active', 'pending_review', 'draft', 'paused', 'expired', 'sold', 'rejected', 'removed'];
const _always = {'active', 'pending_review', 'sold', 'expired'};

String _plural(int n, String one, [String? many]) => '$n ${n == 1 ? one : (many ?? '${one}s')}';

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

  void _reload() => setState(() => _round++);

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
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            all > 0 ? '${_plural(all, 'ad')} · manage, renew and mark sold' : 'Post, manage and renew your ads',
            style: context.text.bodyMedium,
          ),
        ),
        if (expiring != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Card(
              color: context.qj.marigold50,
              child: ListTile(
                leading: QjIcon(QjIcons.clock, size: 20, color: context.qj.ink),
                title: Text('"${expiring.card.title}" expires soon', style: context.text.titleSmall),
                subtitle: const Text('Renew it free to keep it listed.'),
              ),
            ),
          ),
        if (all > 0)
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                for (final t in [null, ..._tabOrder.where((t) => _always.contains(t) || (counts[t] ?? 0) > 0)])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('${t == null ? 'All' : enums.label(Enums.listingStatus, t)} ${t == null ? all : (counts[t] ?? 0)}'),
                      selected: _status == t,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _status = t),
                      labelStyle: TextStyle(color: _status == t ? Colors.white : context.qj.ink2, fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/account'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: const Text('My ads'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(onPressed: _post, icon: const QjIcon(QjIcons.plus, size: 16), label: const Text('Post an ad')),
          ),
        ],
      ),
      body: PagedList<SellerAd>(
        queryKey: (_status, _round),
        header: header,
        load: (page) async {
          final res = await repo.list(status: _status, page: page, size: s.listingsPageSize);
          if (page == 1 && mounted) {
            setState(() {
              _counts = res.statusCounts;
              _expiring = res.rows.where((a) => a.status == 'active' && sellerSteps(a, s.listingRenewWindowDays).contains('renew')).firstOrNull;
            });
          }
          return (res.rows, res.total);
        },
        itemBuilder: (context, ad) => _AdRow(key: ValueKey('my-ad-${ad.id}'), ad: ad, onChanged: _reload),
        empty: EmptyState(
          icon: QjIcons.tag,
          title: all > 0 ? 'Nothing here' : "You haven't posted an ad yet",
          message: _status == 'sold'
              ? 'Ads you mark as sold show up here.'
              : (all > 0 ? 'No ads with this status. Pick another tab.' : 'Post an ad: it is free and takes a minute.'),
          action: all > 0
              ? OutlinedButton(onPressed: () => setState(() => _status = null), child: const Text('Show all ads'))
              : FilledButton(onPressed: _post, child: const Text('Post an ad')),
        ),
      ),
    );
  }
}

/// How each action looks and what it says once done (MyAdActions on the web).
const _look = {
  SellerAction.submit: ('Publish', QjIcons.send, 'Sent. It goes live after the quick check.'),
  SellerAction.renew: ('Renew free', QjIcons.refresh, 'Renewed.'),
  SellerAction.sold: ('Mark as sold', QjIcons.check, 'Marked as sold.'),
  SellerAction.pause: ('Hide for now', QjIcons.pause, 'Hidden. Only you can see it.'),
  SellerAction.resume: ('Show again', QjIcons.eye, 'Visible again.'),
  SellerAction.delete: ('Delete', QjIcons.trash, 'Deleted.'),
};

class _AdRow extends ConsumerStatefulWidget {
  const _AdRow({super.key, required this.ad, required this.onChanged});
  final SellerAd ad;
  final VoidCallback onChanged;

  @override
  ConsumerState<_AdRow> createState() => _AdRowState();
}

class _AdRowState extends ConsumerState<_AdRow> {
  SellerAction? _busy;

  /// Rent ads say "rented" (isRent on the web: a price per month or day).
  bool get _rent => const {'month', 'day'}.contains(widget.ad.card.price?.per);

  /// Sold asks where it went (ListingSoldWhere); delete asks to confirm. Null when cancelled.
  Future<({String? soldWhere})?> _confirm(SellerAction a) async {
    final title = widget.ad.card.title;
    if (a == SellerAction.delete) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Delete this ad?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleSmall),
              const SizedBox(height: 8),
              const Text("It is removed for buyers at once and can't be brought back. A deleted ad still counts towards your free ads."),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep it')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: context.qj.rose),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete ad'),
            ),
          ],
        ),
      );
      return ok == true ? (soldWhere: null) : null;
    }
    final word = _rent ? 'rented' : 'sold';
    final options = ref.read(enumsProvider).options(Enums.listingSoldWhere);
    var where = options.firstOrNull?.value;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, set) => AlertDialog(
          title: Text('Mark as $word?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleSmall),
              const SizedBox(height: 8),
              const Text('Where did it go? This helps us show you better buyers next time.'),
              RadioGroup<String>(
                groupValue: where,
                onChanged: (v) => set(() => where = v),
                child: Column(
                  children: [for (final o in options) RadioListTile<String>(value: o.value, title: Text(o.label), contentPadding: EdgeInsets.zero)],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(context, true), child: Text('Mark as $word')),
          ],
        ),
      ),
    );
    return ok == true ? (soldWhere: where) : null;
  }

  Future<void> _run(SellerAction a) async {
    if (_busy != null) return;
    String? soldWhere;
    if (a == SellerAction.sold || a == SellerAction.delete) {
      final answer = await _confirm(a);
      if (answer == null) return;
      soldWhere = answer.soldWhere;
    }
    setState(() => _busy = a);
    try {
      await ref.read(myAdsRepositoryProvider).run(widget.ad.id, a, soldWhere: soldWhere);
      if (!mounted) return;
      showMessage(context, a == SellerAction.sold ? 'Marked as ${_rent ? 'rented' : 'sold'}.' : _look[a]!.$3);
      widget.onChanged();
    } on ApiException catch (e) {
      if (!mounted) return;
      // publishing an unfinished draft names what is missing, so the seller knows what to edit
      final missing = e.fieldErrors.entries.where((x) => x.key != formErrorKey).expand((x) => x.value).take(2).toList();
      showMessage(context, missing.isNotEmpty ? '${missing.join(' ')} Edit the ad to fix it.' : e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _edit() async {
    await context.push('/my-ads/${widget.ad.id}/edit');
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
    final soon = left != null && left <= s.listingRenewWindowDays;
    final shown = const {'active', 'paused', 'sold', 'expired'}.contains(a.status);
    final place = card.place.isEmpty ? 'No city yet' : card.place;
    final when = card.publishedAt != null ? 'posted ${Fmt.ago(card.publishedAt)}' : (a.createdAt != null ? 'created ${Fmt.ago(a.createdAt)}' : '');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              // the ad's page shows the owner a preview in every status
              onTap: () => context.push('/ad/${card.slug}'),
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
                  _Stat(QjIcons.eye, _plural(a.viewsCount, 'view')),
                  _Stat(QjIcons.chat, _plural(a.chatsCount, 'chat')),
                  _Stat(QjIcons.heart, _plural(a.savesCount, 'save')),
                ],
              ),
            ],
            if (left != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (soon) ...[QjIcon(QjIcons.alert, size: 14, color: c.rose), const SizedBox(width: 4)],
                  Text(
                    left == 0 ? 'Expires today' : (soon ? 'Expires in ${_plural(left, 'day')}' : 'Live for ${_plural(left, 'more day')}'),
                    style: context.text.bodySmall?.copyWith(color: soon ? c.rose : null),
                  ),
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
                    a.rejectReason != null ? '${enums.label(Enums.listingRejectReason, a.rejectReason)}.' : 'Removed by our team.',
                    ?a.statusNote,
                    if (a.status == 'rejected') 'Fix it and publish again.',
                  ].join(' '),
                  style: context.text.bodySmall?.copyWith(color: c.rose),
                ),
              ),
            ],
            if (a.status == 'pending_review') ...[
              const SizedBox(height: 8),
              Text('Our team checks new ads quickly. We tell you when it is live.', style: context.text.bodySmall),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final step in sellerSteps(a, s.listingRenewWindowDays))
                  if (step == 'edit')
                    OutlinedButton.icon(
                      onPressed: _busy == null ? _edit : null,
                      icon: const QjIcon(QjIcons.edit, size: 16),
                      label: const Text('Edit'),
                    )
                  else
                    _actionButton(SellerAction.values.byName(step)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(SellerAction a) {
    final (label, icon, _) = _look[a]!;
    final text = a == SellerAction.sold && _rent ? 'Mark as rented' : label;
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
        label: Text(text, style: TextStyle(color: context.qj.rose)),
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
