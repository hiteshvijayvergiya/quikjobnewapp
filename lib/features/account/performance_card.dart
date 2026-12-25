import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';

/// GET /v1/me/performance (MyPerformance in shared/src/schemas/analytics-hub.ts): the seller's own numbers.
/// Only the parts the app shows are read; a part is null when the person has nothing there.
class MyPerformance {
  const MyPerformance({required this.days, this.listings, this.localJobs});

  factory MyPerformance.fromJson(Json j) {
    final from = DateTime.parse(j.str('from')), to = DateTime.parse(j.str('to'));
    return MyPerformance(days: to.difference(from).inDays + 1, listings: j.obj('listings'), localJobs: j.obj('localJobs'));
  }

  final int days;
  final Json? listings, localJobs;
}

final myPerformanceProvider = FutureProvider.autoDispose<MyPerformance>(
  (ref) async {
    ref.watch(myPostsChangedProvider);
    return MyPerformance.fromJson((await ref.watch(apiProvider).get('/v1/me/performance')).map);
  },
);

enum PerformancePart { listings, localJobs }

/// The web's Performance card (web/src/components/analytics/Performance.tsx) for my ads or my local jobs.
/// Nothing while it loads, on an error, or when the person has no numbers in that part.
class PerformanceCard extends ConsumerWidget {
  const PerformanceCard(this.part, {super.key, this.onStatus});
  final PerformancePart part;

  /// Opens a status tab of the list below (live, sold), like the web card's links to ?status=.
  final void Function(String status)? onStatus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(myPerformanceProvider).value;
    final data = p == null ? null : (part == PerformancePart.listings ? p.listings : p.localJobs);
    if (p == null || data == null) return const SizedBox.shrink();
    final l = context.l10n;
    String n(String key) => Fmt.grouped(data.intOr(key) ?? 0);
    void chats() => context.push('/chats');
    void status(String s) => onStatus?.call(s);

    final List<(String, String, VoidCallback?)> stats;
    var slow = false;
    if (part == PerformancePart.listings) {
      final rate = data.numOr('replyRate'), reply = data.numOr('medianReplyMin');
      stats = [
        (l.perfLive, n('live'), () => status('active')),
        (l.perfViews, n('views'), null),
        (l.perfChats, n('chats'), chats),
        (l.perfAnswered, rate == null ? '—' : '${(rate * 100).round()}%', chats),
        (l.perfReplyTime, _minutes(reply, l), chats),
        (l.perfNumbers, n('phoneReveals'), null),
        (l.perfOffers, n('offers'), chats),
        (l.perfSold, n('sold'), () => status('sold')),
      ];
      slow = (data.intOr('chats') ?? 0) > 0 && ((rate ?? 0) < 0.5 || (reply ?? 0) > 60);
    } else {
      stats = [
        (l.perfLive, n('live'), () => status('active')),
        (l.perfViews, n('views'), null),
        (l.perfCalls, n('contacts'), null),
        (l.perfInterested, n('interests'), null),
        (l.perfFilled, n('filled'), () => status('closed')),
      ];
    }

    final c = context.qj;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(header: true, child: Text(l.perfHead(p.days), style: context.text.titleMedium)),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, box) {
                  // two boxes a row on a phone, more on wider screens; each at least 140 wide, as on the web
                  final cols = (box.maxWidth / 150).floor().clamp(2, 4);
                  final w = (box.maxWidth - 8 * (cols - 1)) / cols;
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (label, value, onTap) in stats)
                        SizedBox(
                          width: w,
                          child: Material(
                            color: c.surface2,
                            borderRadius: BorderRadius.circular(QjRadius.md),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: onTap,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(label, style: context.text.bodySmall?.copyWith(color: c.ink3)),
                                    const SizedBox(height: 2),
                                    Text(value, style: context.text.titleLarge),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              if (slow) ...[
                const SizedBox(height: 10),
                Text(l.perfTip, style: context.text.bodySmall?.copyWith(color: c.ink2)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

String _minutes(num? v, AppLocalizations l) {
  if (v == null) return '—';
  if (v >= 120) return '${(v / 60).toStringAsFixed(1).replaceFirst(RegExp(r'\.0$'), '')} ${l.perfHours}';
  return '${Fmt.grouped(v.round())} ${l.perfMin}';
}
