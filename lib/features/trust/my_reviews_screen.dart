import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_widgets.dart';
import 'review_forms.dart';
import 'trust_repository.dart';
import 'trust_widgets.dart';

/// /account/reviews (web MyReviewsPanel): deals to review, reviews written, and reviews about this person or their
/// company, with one answer each.
class MyReviewsScreen extends ConsumerWidget {
  const MyReviewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return AccountPage(
      title: l.accountReviews,
      icon: 'reviews',
      body: KeepData(
        value: ref.watch(myReviewsProvider),
        onRetry: () => ref.invalidate(myReviewsProvider),
        data: (data) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            PageIntro(l.reviewIntro),
            for (final d in data.toWrite)
              SettingsSection(
                title: l.reviewToWrite,
                icon: QjIcons.star,
                children: [
                  Text(l.reviewBought(d.title), style: context.text.titleSmall),
                  Text(d.sellerName, style: context.text.bodySmall),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => _open(context, ref, l.reviewWrite, ReviewForm((kind: 'seller', id: d.sellerId))),
                    child: Text(l.reviewWrite),
                  ),
                ],
              ),
            _Heading(l.reviewWritten),
            if (data.written.isEmpty) Text(l.reviewWrittenNone, style: context.text.bodyMedium),
            for (final r in data.written)
              ReviewCard(
                r,
                company: r.subject == 'company',
                head: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(r.subjectName, style: context.text.titleMedium),
                    if (r.status != null) ReviewStatusTag(r.status!),
                  ],
                ),
                actions: [
                  if (r.canEdit)
                    TextButton.icon(
                      onPressed: () => _open(context, ref, l.reviewEdit, ReviewForm((kind: r.subject, id: r.subjectId), mine: r)),
                      icon: const QjIcon(QjIcons.edit, size: 14),
                      label: Text(l.reviewEdit),
                    ),
                  TextButton.icon(
                    onPressed: () => _delete(context, ref, r),
                    icon: QjIcon(QjIcons.trash, size: 14, color: context.qj.roseInk),
                    label: Text(l.reviewDelete, style: TextStyle(color: context.qj.roseInk)),
                  ),
                ],
              ),
            _Heading(l.reviewReceived),
            if (data.received.isEmpty) Text(l.reviewReceivedNone, style: context.text.bodyMedium),
            for (final r in data.received)
              ReviewCard(
                r,
                company: r.subject == 'company',
                actions: [
                  if (r.canReply)
                    TextButton.icon(
                      onPressed: () => _open(context, ref, l.reviewYourAnswer, ReviewAnswerForm(r)),
                      icon: const QjIcon(QjIcons.chat, size: 14),
                      label: Text(l.reviewAnswer),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, WidgetRef ref, String title, Widget form) async {
    if (await showFormSheet(context, title, form)) ref.invalidate(myReviewsProvider);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, Review r) async {
    final l = context.l10n;
    if (!await confirmAction(context, title: l.reviewDeleteQ, text: l.reviewDeleteText, ok: l.reviewDelete, danger: true)) return;
    try {
      await ref.read(trustRepositoryProvider).delete(r.id);
      ref.invalidate(myReviewsProvider);
    } on ApiException catch (e) {
      if (context.mounted) showMessage(context, e.formMessage);
    }
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 8),
    child: Semantics(header: true, child: Text(text, style: context.text.titleLarge)),
  );
}
