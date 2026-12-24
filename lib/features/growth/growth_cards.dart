import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart';
import '../tools/site_page.dart';
import 'growth_repository.dart';

/// Stands where a login wall starts (web GateWall): log in, or open it with coins.
class GateCard extends ConsumerStatefulWidget {
  const GateCard(this.gate, {super.key, required this.from, required this.onOpened});
  final GateLock gate;

  /// This page, to come back to after signing in.
  final String from;
  final VoidCallback onOpened;

  @override
  ConsumerState<GateCard> createState() => _GateCardState();
}

class _GateCardState extends ConsumerState<GateCard> {
  var _busy = false;

  Future<void> _open() async {
    setState(() => _busy = true);
    try {
      await ref.read(growthRepositoryProvider).unlock(widget.gate);
      widget.onOpened();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final g = widget.gate;
    final coins = g.coins;
    final short = coins == null || g.balance == null ? 0 : coins - g.balance!;
    final note = [
      if (g.hidden case final n? when n > 0) l.gateMore(Fmt.grouped(n)),
      if (short > 0) l.shopShort(short),
      if (coins != null && !g.signedIn) l.shopPrice(Fmt.grouped(coins)),
      if (g.days case final days?) l.shopDays(days),
    ].join(' · ');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                QjIcon(QjIcons.lock, size: 22, color: context.qj.cobalt),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.title, style: context.text.titleMedium),
                      const SizedBox(height: 4),
                      Text(g.body, style: context.text.bodyMedium),
                      if (note.isNotEmpty) ...[const SizedBox(height: 6), Text(note, style: context.text.bodySmall)],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (!g.signedIn)
              FilledButton(
                onPressed: () => context.push(Uri(path: '/auth/login', queryParameters: {'from': widget.from}).toString()),
                child: Text(l.commonLogIn),
              )
            else if (short > 0)
              FilledButton(onPressed: () => context.push('/account/rewards'), child: Text(l.accWaysToEarn))
            else if (coins != null)
              BusyButton(label: l.shopUse(Fmt.grouped(coins)), busy: _busy, onPressed: _open),
          ],
        ),
      ),
    );
  }
}

/// FestivalAccent in shared: the hue tokens that carry white text in light and dark.
Color _accent(String name) => switch (name) {
  'orange' => QjTokensLight.hueOrange,
  'gold' => QjTokensLight.hueGold,
  'pink' => QjTokensLight.huePink,
  'violet' => QjTokensLight.hueViolet,
  'teal' => QjTokensLight.hueTeal,
  'green' => QjTokensLight.hueGreen,
  'lime' => QjTokensLight.hueLime,
  'slate' => QjTokensLight.hueSlate,
  _ => QjTokensLight.hueBlue,
};

/// The festival greeting on home (web FestivalBanner). Closed: it stays away for the rest of this festival.
class FestivalCard extends ConsumerStatefulWidget {
  const FestivalCard({super.key});

  @override
  ConsumerState<FestivalCard> createState() => _FestivalCardState();
}

class _FestivalCardState extends ConsumerState<FestivalCard> {
  static const _key = 'home.festivalClosed';

  void _close(Festival f) {
    unawaited(ref.read(prefsProvider).setString(_key, f.key));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // extra on the page: an ordinary day, or an answer that never came, shows nothing
    final f = ref.watch(festivalProvider).value;
    if (f == null || ref.read(prefsProvider).getString(_key) == f.key) return const SizedBox.shrink();
    final l = context.l10n;
    final color = _accent(f.accent);
    const white = QjTokensLight.white;
    final picture = switch (f.pictureUrl) {
      null => null,
      // the shared art is a file of the website
      final p when p.startsWith('/') => '${ref.watch(siteUrlProvider).replaceFirst(RegExp(r'/$'), '')}$p',
      final p => ref.watch(configProvider).mediaUrl(p),
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(QjRadius.xl),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (picture != null)
                  Image.network(
                    picture,
                    height: 150,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    excludeFromSemantics: true,
                    // only the close button's row stays
                    errorBuilder: (_, _, _) => const SizedBox(height: 36),
                  ),
                Padding(
                  // the close button's corner stays free when there is no picture
                  padding: EdgeInsetsDirectional.fromSTEB(20, 16, picture == null ? 56 : 20, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(f.title, style: context.text.headlineSmall?.copyWith(color: white)),
                      ),
                      const SizedBox(height: 4),
                      Text(f.body, style: context.text.bodyMedium?.copyWith(color: white)),
                      if (f.coinMultiplier case final times?) ...[
                        const SizedBox(height: 6),
                        Text(l.festivalCoins('$times'), style: context.text.titleSmall?.copyWith(color: white)),
                      ],
                      if (f.link case final link?) ...[
                        const SizedBox(height: 12),
                        FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: white, foregroundColor: color, minimumSize: const Size(0, 46)),
                          onPressed: () => openInternalLink(context, ref, link),
                          child: Text(l.festivalSee),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            PositionedDirectional(
              top: 6,
              end: 6,
              child: IconButton(
                style: IconButton.styleFrom(backgroundColor: color, minimumSize: const Size(44, 44)),
                tooltip: l.commonClose,
                onPressed: () => _close(f),
                icon: const QjIcon(QjIcons.x, size: 18, color: white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// After applying to a job in another city: rooms, bikes and furniture there (web LifeMoveCard).
class LifeMoveView extends StatelessWidget {
  const LifeMoveView(this.move, {super.key, required this.onDone});
  final LifeMove move;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 32),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(liveRegion: true, child: Text(l.jobsApplicationSent, style: context.text.headlineSmall)),
              const SizedBox(height: 12),
              FilledButton(onPressed: onDone, child: Text(l.jobsMyApplications)),
              const SizedBox(height: 28),
              Text(l.moveTitle(move.cityName), style: context.text.titleLarge),
              const SizedBox(height: 4),
              Text(l.moveBody, style: context.text.bodyMedium),
            ],
          ),
        ),
        for (final g in move.groups) ...[
          SectionHeader(
            switch (g.kind) {
              'rooms' => l.moveRooms,
              'bikes' => l.moveBikes,
              _ => l.moveFurniture,
            },
            actionLabel: l.homeSeeAll,
            onAction: () =>
                context.push(Uri(path: '/ads/${g.vertical}', queryParameters: {'city': move.citySlug, 'category': ?g.category}).toString()),
          ),
          CardRail(children: [for (final ad in g.ads) AdCardTile(ad, width: 190)]),
        ],
      ],
    );
  }
}
