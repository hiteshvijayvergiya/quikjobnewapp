import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import '../growth/growth_cards.dart';
import 'review_forms.dart';
import 'trust_repository.dart';
import 'trust_widgets.dart';

/// Approved reviews of a company or a seller on their page (web ReviewsPanel): average, list, write, report.
/// A seller's section stays away until there is something to read or write.
class ReviewsSection extends ConsumerStatefulWidget {
  const ReviewsSection({super.key, required this.subject, required this.here});
  final Subject subject;

  /// This page, to come back to after signing in.
  final String here;

  @override
  ConsumerState<ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends ConsumerState<ReviewsSection> {
  /// Pages after the first.
  final _more = <Review>[];
  final _reported = <int>{};
  var _page = 1;
  var _loading = false;

  bool get _company => widget.subject.kind == 'company';

  Future<void> _loadMore() async {
    setState(() => _loading = true);
    try {
      final next = await ref.read(trustRepositoryProvider).reviews(widget.subject, page: _page + 1);
      if (!mounted) return;
      setState(() {
        _page++;
        _more.addAll(next.rows);
      });
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  bool _signedIn() {
    if (ref.read(sessionProvider).value != null) return true;
    context.push(Uri(path: '/auth/login', queryParameters: {'from': widget.here}).toString());
    return false;
  }

  Future<void> _write(Review? mine) async {
    if (!_signedIn()) return;
    final l = context.l10n;
    final saved = await showFormSheet(context, mine == null ? l.reviewWrite : l.reviewEdit, ReviewForm(widget.subject, mine: mine));
    if (!saved || !mounted) return;
    setState(() {
      _more.clear();
      _page = 1;
    });
    ref.invalidate(reviewsProvider(widget.subject));
    ref.invalidate(reviewStateProvider(widget.subject));
  }

  Future<void> _report(int id) async {
    if (!_signedIn()) return;
    final sent = await showFormSheet(context, context.l10n.reviewReportTitle, ReviewReportForm(id));
    if (sent && mounted) setState(() => _reported.add(id));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final list = ref.watch(reviewsProvider(widget.subject)).value;
    // extra on the page: until it is loaded, or when it cannot be, the page shows without it
    if (list == null) return const SizedBox.shrink();
    final guest = ref.watch(sessionProvider).value == null;
    final state = ref.watch(reviewStateProvider(widget.subject)).value;
    final mine = state?.mine;
    final canWrite = state?.canWrite ?? false;
    if (!_company && list.count == 0 && !canWrite && mine == null) return const SizedBox.shrink();
    final ids = <int>{};
    // a review approved since the first page shifts the pages: show each one once
    final rows = [...list.rows, ..._more].where((r) => ids.add(r.id)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Semantics(header: true, child: Text(list.count > 0 ? l.reviewCount(list.count) : l.reviewNone, style: context.text.titleLarge)),
        if (list.average != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              children: [
                Text('${list.average}', style: context.text.headlineMedium),
                const SizedBox(width: 10),
                Stars(list.average!, size: 20),
              ],
            ),
          )
        else if (list.count > 0)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(l.reviewLater, style: context.text.bodySmall),
          ),
        const SizedBox(height: 8),
        if (guest || (mine == null ? canWrite : mine.canEdit))
          OutlinedButton.icon(
            onPressed: () => _write(mine),
            icon: const QjIcon(QjIcons.edit, size: 16),
            label: Text(mine == null ? l.reviewWrite : l.reviewEdit),
          ),
        if (mine == null && !canWrite) Text(_company ? l.reviewWhoCompany : l.reviewWhoSeller, style: context.text.bodySmall),
        const SizedBox(height: 12),
        for (final r in rows)
          ReviewCard(
            r,
            company: _company,
            actions: [
              if (_reported.contains(r.id))
                Text(l.reviewReported, style: context.text.bodySmall)
              else if (r.id != mine?.id)
                TextButton.icon(onPressed: () => _report(r.id), icon: const QjIcon(QjIcons.flag, size: 14), label: Text(l.reviewReport)),
            ],
          ),
        if (list.gate case final gate?)
          GateCard(gate, from: widget.here, onOpened: () => ref.invalidate(reviewsProvider(widget.subject)))
        else if (rows.length < list.count && _page * list.rows.length < list.count)
          OutlinedButton(onPressed: _loading ? null : _loadMore, child: _loading ? const LoadingState(small: true) : Text(l.reviewMore)),
      ],
    );
  }
}
