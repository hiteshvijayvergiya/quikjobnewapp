import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/motion.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import 'account_widgets.dart';
import 'coin_shop_tab.dart';
import 'rewards_repository.dart';
import '../../l10n/l10n.dart';
import '../tools/site_page.dart';

/// How each way to earn shows: icon, what to do, and where to do it (EARN_UI on the web). [go] null: no button.
Map<String, ({String icon, String text, String? go, String? href})> _earnUi(AppLocalizations l) => {
  'daily_checkin': (icon: QjIcons.cal, text: l.accEarnCheckin, go: null, href: null),
  'game_play': (icon: QjIcons.game, text: l.accEarnGamePlay, go: l.accPlay, href: '/games'),
  'game_win': (icon: QjIcons.award, text: l.accEarnGameWin, go: l.accPlay, href: '/games'),
  'game_badge': (icon: QjIcons.trophy, text: l.accEarnGameBadge, go: l.accSeeGames, href: '/games'),
  'invite': (icon: QjIcons.users, text: l.accEarnInvite, go: l.accInvite, href: null),
  'tool_use': (icon: QjIcons.tools, text: l.accEarnToolUse, go: l.accUseTools, href: '/tools'),
  'share_visit': (icon: QjIcons.share, text: l.accEarnShareVisit, go: l.accInvite, href: null),
  'profile_complete': (icon: QjIcons.user, text: l.accEarnProfile, go: l.accEditProfile, href: '/account/profile'),
  'first_post': (icon: QjIcons.plus, text: l.accEarnFirstPost, go: l.accPostNow, href: '/post'),
};

const _tabs = ['earn', 'shop', 'history', 'invite'];

/// /account/rewards (the design's /rewards): coins, the daily check-in and ways to earn, the history, and the invite
/// link (web /account/rewards). [tab] is earn, shop, history or invite, as ?tab= on the web; [boostAd] is the ad
/// My ads sent to the shop to boost.
class RewardsScreen extends ConsumerStatefulWidget {
  const RewardsScreen({super.key, this.tab, this.boostAd});
  final String? tab;
  final int? boostAd;

  @override
  ConsumerState<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends ConsumerState<RewardsScreen> with SingleTickerProviderStateMixin {
  late final _tab = TabController(
    length: _tabs.length,
    vsync: this,
    initialIndex: _tabs.contains(widget.tab) ? _tabs.indexOf(widget.tab!) : 0,
  );

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AccountPage(
    title: context.l10n.accountRewards,
    icon: 'rewards',
    bottom: TabBar(
      controller: _tab,
      // four tabs do not fit a small phone in Hindi
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      tabs: [
        Tab(text: context.l10n.accTabEarn),
        Tab(text: context.l10n.accTabShop),
        Tab(text: context.l10n.accTabHistory),
        Tab(text: context.l10n.accTabInvite),
      ],
    ),
    body: TabBarView(
      controller: _tab,
      children: [
        _EarnTab(onInvite: () => _tab.animateTo(_tabs.indexOf('invite'))),
        CoinShopTab(boostAd: widget.boostAd),
        const _HistoryTab(),
        const _InviteTab(),
      ],
    ),
  );
}

/// The rules every tab of the web page ends with.
class _RulesNote extends StatelessWidget {
  const _RulesNote(this.expiryDays);
  final int expiryDays;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 16),
    child: Text(expiryDays > 0 ? context.l10n.accRulesNoteExpiry(expiryDays) : context.l10n.accRulesNote, style: context.text.bodySmall),
  );
}

class _EarnTab extends ConsumerWidget {
  const _EarnTab({required this.onInvite});
  final VoidCallback onInvite;

  @override
  Widget build(BuildContext context, WidgetRef ref) => KeepData(
    value: ref.watch(walletProvider),
    onRetry: () => ref.invalidate(walletProvider),
    data: (w) {
      final rules = w.rules.where((r) => r.type != 'daily_checkin').toList();
      return RefreshIndicator(
        onRefresh: () => ref.refresh(walletProvider.future),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            _Hero(wallet: w),
            if (w.paused) ...[
              const SizedBox(height: 16),
              Callout(
                tone: CalloutTone.warn,
                title: context.l10n.accEarningPaused,
                text: '${context.l10n.accPausedBody} ${context.l10n.accFrozenSpend}',
              ),
            ],
            if (w.earnFrom case final from?) ...[
              const SizedBox(height: 16),
              Callout(tone: CalloutTone.warn, title: context.l10n.accEarnFrom(Fmt.date(from))),
            ],
            const SizedBox(height: 16),
            _SectionTitle(context.l10n.accWaysToEarn),
            if (rules.isEmpty)
              EmptyState(icon: QjIcons.coin, title: context.l10n.accNoWaysToEarn, message: context.l10n.accNoWaysToEarnBody)
            else
              for (final r in rules) _EarnCard(rule: r, onInvite: onInvite),
            _RulesNote(w.expiryDays),
          ],
        ),
      );
    },
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Semantics(header: true, child: Text(text, style: context.text.titleMedium)),
  );
}

/// Balance, streak boxes and the check-in button (web .rw-hero).
class _Hero extends ConsumerStatefulWidget {
  const _Hero({required this.wallet});
  final CoinWallet wallet;

  @override
  ConsumerState<_Hero> createState() => _HeroState();
}

class _HeroState extends ConsumerState<_Hero> {
  var _busy = false;
  String? _msg;

  /// The server decides the day, the coins and the streak; a second tap pays nothing.
  Future<void> _checkin() async {
    setState(() {
      _busy = true;
      _msg = null;
    });
    try {
      final r = await ref.read(rewardsRepositoryProvider).checkin();
      if (!mounted) return;
      setState(() => _msg = r.message);
      showMessage(context, r.message);
      ref.invalidate(walletProvider);
    } on ApiException catch (e) {
      if (mounted) setState(() => _msg = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.wallet;
    final c = context.qj;
    final boxes = streakBoxes(w.streakDays, w.streakLength);
    final checkin = w.checkinRule;
    final onCobalt = context.text.bodySmall?.copyWith(color: QjTokensLight.white.withValues(alpha: .85));
    final purse = SceneBanner(
      'rewards',
      ink: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: context.l10n.accYourCoinsLabel(Fmt.grouped(w.balance)),
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.accYourCoins, style: onCobalt),
                Row(
                  children: [
                    const Art('ui/rupee', size: 30),
                    const SizedBox(width: 8),
                    Flexible(
                      child: CountUp(
                        w.balance,
                        format: Fmt.grouped,
                        style: context.text.displaySmall?.copyWith(color: QjTokensLight.white, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(context.l10n.accEarnedTotal(Fmt.grouped(w.lifetimeEarned)), style: onCobalt),
        ],
      ),
    );
    return Column(
      children: [
        purse,
        const SizedBox(height: 12),
        InkCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                w.streakDays > 0 ? context.l10n.accStreakDays(w.streakDays) : context.l10n.accStartStreak,
                style: context.text.titleSmall?.copyWith(color: QjTokensLight.white),
              ),
              const SizedBox(height: 8),
              Semantics(
                label: context.l10n.accStreakLabel(w.streakDays, w.streakLength),
                excludeSemantics: true,
                child: Row(
                  children: [
                    for (var i = 0; i < boxes.length; i++)
                      Expanded(
                        child: Container(
                          height: 34,
                          margin: EdgeInsetsDirectional.only(end: i == boxes.length - 1 ? 0 : 6),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: boxes[i] ? c.marigold : QjTokensLight.white.withValues(alpha: .15),
                            borderRadius: BorderRadius.circular(QjRadius.sm),
                          ),
                          child: i == boxes.length - 1
                              ? QjIcon(QjIcons.gift, size: 16, color: boxes[i] ? QjTokensLight.onSky : QjTokensLight.white)
                              : boxes[i]
                              ? const QjIcon(QjIcons.check, size: 16, color: QjTokensLight.onSky)
                              : Text('${i + 1}', style: context.text.labelMedium?.copyWith(color: QjTokensLight.white)),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              if (checkin == null)
                Text(context.l10n.accCheckinOff, style: onCobalt)
              else
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: w.checkedInToday || w.paused || _busy ? null : _checkin,
                    icon: _busy
                        ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : QjIcon(w.checkedInToday ? QjIcons.check : QjIcons.coin, size: 16, color: QjTokensLight.onSky),
                    label: Text(w.checkedInToday ? context.l10n.accCheckedInToday : context.l10n.accCheckinButton(checkin.coins)),
                  ),
                ),
              if (_msg != null) ...[const SizedBox(height: 6), Semantics(liveRegion: true, child: Text(_msg!, style: onCobalt))],
              if (w.streakBonus > 0) ...[
                const SizedBox(height: 6),
                Text(context.l10n.accStreakBonus(w.streakLength, w.streakBonus), style: onCobalt),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _EarnCard extends ConsumerWidget {
  const _EarnCard({required this.rule, required this.onInvite});
  final CoinRule rule;
  final VoidCallback onInvite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = _earnUi(context.l10n)[rule.type];
    final c = context.qj;
    final done = rule.leftToday <= 0;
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
              child: QjIcon(ui?.icon ?? QjIcons.coin, size: 20, color: c.cobalt),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ref.watch(enumsProvider).label(Enums.coinEarnType, rule.type), style: context.text.titleSmall),
                  if (ui != null) Text(ui.text, style: context.text.bodySmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        rule.type == 'game_badge' ? context.l10n.accPerBadge : '+${rule.coins}',
                        style: context.text.titleSmall?.copyWith(color: c.mintInk),
                      ),
                      Text(context.l10n.accUsedToday(rule.usedToday, rule.dailyCap), style: context.text.bodySmall),
                      if (rule.weeklyCap > 0) Text(context.l10n.accUsedWeek(rule.usedWeek, rule.weeklyCap), style: context.text.bodySmall),
                      if (done)
                        Tag(context.l10n.accDoneToday, icon: QjIcons.check, tone: TagTone.good)
                      else if (ui != null && ui.go != null)
                        FilledButton.tonal(onPressed: () => ui.href == null ? onInvite() : context.push(ui.href!), child: Text(ui.go!)),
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

class _HistoryTab extends ConsumerWidget {
  const _HistoryTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    return PagedList<CoinEntry>(
      queryKey: 'coins',
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      separator: 0,
      load: ref.read(rewardsRepositoryProvider).history,
      empty: EmptyState(icon: QjIcons.coin, title: context.l10n.accNoCoinsYet, message: context.l10n.accNoCoinsYetBody),
      itemBuilder: (context, e) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: QjIcon(
          e.type != null
              ? (_earnUi(context.l10n)[e.type]?.icon ?? QjIcons.coin)
              : switch (e.kind) {
                  'expire' => QjIcons.clock,
                  'spend' => QjIcons.store,
                  'refund' => QjIcons.rotate,
                  'reverse' => QjIcons.history,
                  _ => QjIcons.coin,
                },
          size: 20,
          color: c.cobalt,
        ),
        title: Text(
          e.note ?? (e.type != null ? enums.label(Enums.coinEarnType, e.type) : context.l10n.accCoins),
          style: context.text.titleSmall,
        ),
        subtitle: Text(switch (e.kind) {
          'adjust' => context.l10n.accByTeam(Fmt.ago(e.createdAt), ref.read(settingsProvider).siteName),
          'spend' => context.l10n.accSpentAgo(Fmt.ago(e.createdAt)),
          'refund' => context.l10n.accRefundedAgo(Fmt.ago(e.createdAt)),
          'reverse' => context.l10n.accReversedAgo(Fmt.ago(e.createdAt)),
          _ => Fmt.ago(e.createdAt),
        }),
        trailing: Text(signedCoins(e.amount), style: context.text.titleSmall?.copyWith(color: e.amount > 0 ? c.mint : c.ink2)),
      ),
    );
  }
}

class _InviteTab extends ConsumerWidget {
  const _InviteTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final siteUrl = ref.watch(siteUrlProvider).replaceFirst(RegExp(r'/$'), '');
    final siteName = ref.watch(settingsProvider).siteName;
    return KeepData(
      value: ref.watch(inviteProvider),
      onRetry: () => ref.invalidate(inviteProvider),
      data: (inv) {
        final link = '$siteUrl${inv.path}';
        return RefreshIndicator(
          onRefresh: () => ref.refresh(inviteProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionTitle(context.l10n.accTabInvite),
                      Text(
                        inv.coins > 0 ? context.l10n.accInviteOffer(inv.coins, inv.windowDays) : context.l10n.accInvitePaused,
                        style: context.text.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      InviteShare(link: link, code: inv.code, siteName: siteName),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionTitle(context.l10n.accYourInvites),
              if (inv.invites.isEmpty)
                Text(context.l10n.accNoInvites, style: context.text.bodyMedium)
              else
                Card(
                  child: Column(
                    children: [
                      for (final f in inv.invites)
                        ListTile(
                          leading: QjIcon(QjIcons.user, size: 20, color: context.qj.cobalt),
                          title: Text(f.name, style: context.text.titleSmall),
                          subtitle: Text(
                            [
                              context.l10n.accInviteJoined(Fmt.ago(f.createdAt)),
                              if (f.status == 'pending') context.l10n.accInviteWaiting,
                              if (f.reason != null) enums.label(Enums.inviteRejectReason, f.reason),
                            ].join(' · '),
                          ),
                          trailing: Tag(
                            enums.label(Enums.inviteStatus, f.status),
                            tone: switch (f.status) {
                              'rewarded' => TagTone.good,
                              'pending' => TagTone.brand,
                              _ => TagTone.neutral,
                            },
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// The invite link with Copy, WhatsApp and Email (web InviteShare).
// shortcut: no platform share sheet, as no share package is installed; add share_plus for a "More" button.
class InviteShare extends StatefulWidget {
  const InviteShare({super.key, required this.link, required this.code, required this.siteName});
  final String link, code, siteName;

  @override
  State<InviteShare> createState() => _InviteShareState();
}

class _InviteShareState extends State<InviteShare> {
  var _copied = false;

  String get _text => context.l10n.accInviteShareText(widget.siteName, widget.link);

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.link));
    if (!mounted) return;
    setState(() => _copied = true);
    showMessage(context, context.l10n.accLinkCopied);
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  Future<void> _open(Uri uri) async {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) showMessage(context, context.l10n.accCouldNotOpen);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 6, 6),
          decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(QjRadius.md)),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(widget.link.replaceFirst(RegExp('^https?://'), ''), style: context.text.titleSmall),
                    Text(context.l10n.accInviteCode(widget.code), style: context.text.bodySmall),
                  ],
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: _copy,
                icon: QjIcon(_copied ? QjIcons.check : QjIcons.copy, size: 16),
                label: Text(_copied ? context.l10n.accCopied : context.l10n.accCopy),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => _open(Uri.parse('https://wa.me/?text=${Uri.encodeComponent(_text)}')),
              icon: const QjIcon(QjIcons.wa, size: 16),
              label: const Text('WhatsApp'),
            ),
            OutlinedButton.icon(
              onPressed: () => _open(
                Uri(
                  scheme: 'mailto',
                  query: 'subject=${Uri.encodeComponent(context.l10n.accJoinMeOn(widget.siteName))}&body=${Uri.encodeComponent(_text)}',
                ),
              ),
              icon: const QjIcon(QjIcons.mail, size: 16),
              label: Text(context.l10n.accEmail),
            ),
          ],
        ),
      ],
    );
  }
}
