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
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import 'account_widgets.dart';
import 'rewards_repository.dart';

/// How each way to earn shows: icon, what to do, and where to do it (EARN_UI on the web). [go] null: no button.
const _earnUi = {
  'daily_checkin': (icon: QjIcons.cal, text: 'Check in every day. Keep a streak for a bonus.', go: null, href: null),
  'game_play': (icon: QjIcons.game, text: 'Finish any game while logged in.', go: 'Play', href: '/games'),
  'game_win': (icon: QjIcons.award, text: 'Reach a new level in a game, or play the daily game.', go: 'Play', href: '/games'),
  'game_badge': (icon: QjIcons.trophy, text: 'Earn a game badge. Each badge pays once.', go: 'See games', href: '/games'),
  'invite': (icon: QjIcons.users, text: 'Paid when your friend joins with your link and verifies their number.', go: 'Invite', href: null),
};

const _tabs = ['earn', 'history', 'invite'];

/// /account/rewards (the design's /rewards): coins, the daily check-in and ways to earn, the history, and the invite
/// link (web /account/rewards). [tab] is earn, history or invite, as ?tab= on the web.
class RewardsScreen extends ConsumerStatefulWidget {
  const RewardsScreen({super.key, this.tab});
  final String? tab;

  @override
  ConsumerState<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends ConsumerState<RewardsScreen> with SingleTickerProviderStateMixin {
  late final _tab = TabController(length: _tabs.length, vsync: this, initialIndex: _tabs.contains(widget.tab) ? _tabs.indexOf(widget.tab!) : 0);

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AccountPage(
    title: 'Coins and rewards',
    bottom: TabBar(
      controller: _tab,
      tabs: const [
        Tab(text: 'Earn'),
        Tab(text: 'History'),
        Tab(text: 'Invite friends'),
      ],
    ),
    body: TabBarView(
      controller: _tab,
      children: [
        _EarnTab(onInvite: () => _tab.animateTo(2)),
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
    child: Text(
      "Coins are not money. They can't be cashed out or sent to someone else"
      '${expiryDays > 0 ? ', and they expire $expiryDays days after you earn them, oldest first' : ''}. '
      'Each way to earn pays up to its daily limit.',
      style: context.text.bodySmall,
    ),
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
              const Callout(
                tone: CalloutTone.warn,
                title: 'Earning is paused on your account.',
                text: 'You keep your coins. If you think this is a mistake, contact support.',
              ),
            ],
            const SizedBox(height: 16),
            _SectionTitle('Ways to earn'),
            if (rules.isEmpty)
              const EmptyState(
                icon: QjIcons.coin,
                title: 'No ways to earn right now',
                message: 'Check back soon: new ways to earn coins are on the way.',
              )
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
    final onCobalt = context.text.bodySmall?.copyWith(color: Colors.white.withValues(alpha: .85));
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: c.cobalt, borderRadius: BorderRadius.circular(QjRadius.lg)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: 'Your coins: ${Fmt.grouped(w.balance)}',
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your coins', style: onCobalt),
                Row(
                  children: [
                    const QjIcon(QjIcons.coin, size: 28, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      Fmt.grouped(w.balance),
                      style: context.text.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text('${Fmt.grouped(w.lifetimeEarned)} earned in total', style: onCobalt),
          const SizedBox(height: 16),
          Text(
            w.streakDays > 0 ? '${w.streakDays} ${w.streakDays == 1 ? 'day' : 'days'} in a row' : 'Start a streak',
            style: context.text.titleSmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Semantics(
            label: 'Streak: ${w.streakDays} of ${w.streakLength} days',
            excludeSemantics: true,
            child: Row(
              children: [
                for (var i = 0; i < boxes.length; i++)
                  Expanded(
                    child: Container(
                      height: 34,
                      margin: EdgeInsets.only(right: i == boxes.length - 1 ? 0 : 6),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: boxes[i] ? c.marigold : Colors.white.withValues(alpha: .15),
                        borderRadius: BorderRadius.circular(QjRadius.sm),
                      ),
                      child: i == boxes.length - 1
                          ? QjIcon(QjIcons.gift, size: 16, color: boxes[i] ? c.ink : Colors.white)
                          : boxes[i]
                          ? QjIcon(QjIcons.check, size: 16, color: c.ink)
                          : Text('${i + 1}', style: context.text.labelMedium?.copyWith(color: Colors.white)),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (checkin == null)
            Text('Daily check-in is off for now.', style: onCobalt)
          else
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: c.cobalt),
                onPressed: w.checkedInToday || w.paused || _busy ? null : _checkin,
                icon: _busy
                    ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                    : QjIcon(w.checkedInToday ? QjIcons.check : QjIcons.coin, size: 16, color: c.cobalt),
                label: Text(w.checkedInToday ? 'Checked in today' : 'Check in · +${checkin.coins}'),
              ),
            ),
          if (_msg != null) ...[const SizedBox(height: 6), Semantics(liveRegion: true, child: Text(_msg!, style: onCobalt))],
          if (w.streakBonus > 0) ...[
            const SizedBox(height: 6),
            Text('Day ${w.streakLength} of a streak pays ${w.streakBonus} coins.', style: onCobalt),
          ],
        ],
      ),
    );
  }
}

class _EarnCard extends ConsumerWidget {
  const _EarnCard({required this.rule, required this.onInvite});
  final CoinRule rule;
  final VoidCallback onInvite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = _earnUi[rule.type];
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
                      Text(rule.type == 'game_badge' ? 'Per badge' : '+${rule.coins}', style: context.text.titleSmall?.copyWith(color: c.mint)),
                      Text('${rule.usedToday} of ${rule.dailyCap} today', style: context.text.bodySmall),
                      if (done)
                        const Tag('Done today', icon: QjIcons.check, tone: TagTone.good)
                      else if (ui != null && ui.go != null)
                        FilledButton.tonal(onPressed: () => rule.type == 'invite' ? onInvite() : context.push(ui.href!), child: Text(ui.go!)),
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
      empty: const EmptyState(
        icon: QjIcons.coin,
        title: 'No coins yet',
        message: 'Check in today, play a game or invite a friend to earn your first coins.',
      ),
      itemBuilder: (context, e) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: QjIcon(
          e.type != null ? (_earnUi[e.type]?.icon ?? QjIcons.coin) : (e.kind == 'expire' ? QjIcons.clock : QjIcons.coin),
          size: 20,
          color: c.cobalt,
        ),
        title: Text(e.note ?? (e.type != null ? enums.label(Enums.coinEarnType, e.type) : 'Coins'), style: context.text.titleSmall),
        subtitle: Text('${Fmt.ago(e.createdAt)}${e.kind == 'adjust' ? ' · by the ${ref.read(settingsProvider).siteName} team' : ''}'),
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
    final siteUrl = ref.watch(configProvider).siteUrl.replaceFirst(RegExp(r'/$'), '');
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
                      const _SectionTitle('Invite friends'),
                      Text(
                        inv.coins > 0
                            ? '${inv.coins} coins for each friend who joins with your link and verifies their mobile number within ${inv.windowDays} days.'
                            : 'Invite rewards are paused right now. Friends can still join with your link.',
                        style: context.text.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      InviteShare(link: link, code: inv.code, siteName: siteName),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const _SectionTitle('Your invites'),
              if (inv.invites.isEmpty)
                Text('Nobody yet. Friends who join with your link show up here.', style: context.text.bodyMedium)
              else
                Card(
                  child: Column(
                    children: [
                      for (final f in inv.invites)
                        ListTile(
                          leading: QjIcon(QjIcons.user, size: 20, color: context.qj.cobalt),
                          title: Text(f.name, style: context.text.titleSmall),
                          subtitle: Text(
                            'Joined ${Fmt.ago(f.createdAt)}'
                            '${f.status == 'pending' ? ' · waiting for them to verify their number' : ''}'
                            '${f.reason != null ? ' · ${enums.label(Enums.inviteRejectReason, f.reason)}' : ''}',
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

  String get _text => "I find jobs, homes and good deals near me on ${widget.siteName}. It's free. Join with my link: ${widget.link}";

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.link));
    if (!mounted) return;
    setState(() => _copied = true);
    showMessage(context, 'Link copied');
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  Future<void> _open(Uri uri) async {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) showMessage(context, 'Could not open it. Copy the link instead.');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
          decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(QjRadius.md)),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(widget.link.replaceFirst(RegExp('^https?://'), ''), style: context.text.titleSmall),
                    Text('code ${widget.code}', style: context.text.bodySmall),
                  ],
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: _copy,
                icon: QjIcon(_copied ? QjIcons.check : QjIcons.copy, size: 16),
                label: Text(_copied ? 'Copied' : 'Copy'),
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
                Uri(scheme: 'mailto', query: 'subject=${Uri.encodeComponent('Join me on ${widget.siteName}')}&body=${Uri.encodeComponent(_text)}'),
              ),
              icon: const QjIcon(QjIcons.mail, size: 16),
              label: const Text('Email'),
            ),
          ],
        ),
      ],
    );
  }
}
