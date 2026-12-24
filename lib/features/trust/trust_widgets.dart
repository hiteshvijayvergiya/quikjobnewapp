import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'trust_repository.dart';

/// The design's star, filled when [on].
class _Star extends StatelessWidget {
  const _Star(this.on, this.size);
  final bool on;
  final double size;

  @override
  Widget build(BuildContext context) {
    final svg = QjIcon.svgFor(QjIcons.star, size);
    return SvgPicture.string(
      on ? svg.replaceFirst('fill="none"', 'fill="#000"') : svg,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(on ? context.qj.marigold : context.qj.lineStrong, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}

/// A rating as five stars, read out as "4 out of 5".
class Stars extends StatelessWidget {
  const Stars(this.n, {super.key, this.size = 16});
  final num n;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.reviewScore(n.round()),
    child: Row(mainAxisSize: MainAxisSize.min, children: [for (var i = 1; i <= 5; i++) _Star(i <= n.round(), size)]),
  );
}

/// Five star buttons to pick a rating.
class StarPick extends StatelessWidget {
  const StarPick({super.key, required this.label, required this.value, required this.onChanged, this.error});
  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final String? error;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: context.text.titleSmall),
      const SizedBox(height: 4),
      Row(
        children: [
          for (var i = 1; i <= 5; i++)
            Semantics(
              selected: value == i,
              child: IconButton(
                tooltip: context.l10n.reviewScore(i),
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                onPressed: () => onChanged(i),
                icon: _Star(i <= value, 30),
              ),
            ),
        ],
      ),
      FieldError(error),
    ],
  );
}

/// The error under a control that is not a text field.
class FieldError extends StatelessWidget {
  const FieldError(this.text, {super.key});
  final String? text;

  @override
  Widget build(BuildContext context) => text == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Semantics(
            liveRegion: true,
            child: Text(text!, style: context.text.bodySmall?.copyWith(color: context.qj.rose)),
          ),
        );
}

/// Radio rows for one enum under a question, with its error.
class EnumRadios extends ConsumerWidget {
  const EnumRadios({super.key, this.label, required this.enumName, required this.value, required this.onChanged, this.error});
  final String? label, value, error;
  final String enumName;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (label != null) Text(label!, style: context.text.titleSmall),
      RadioGroup<String>(
        groupValue: value,
        onChanged: onChanged,
        child: Column(
          children: [
            for (final o in ref.watch(enumsProvider).options(enumName))
              RadioListTile<String>(value: o.value, title: Text(o.label), contentPadding: EdgeInsets.zero),
          ],
        ),
      ),
      FieldError(error),
    ],
  );
}

/// ReviewStatus as a label.
class ReviewStatusTag extends ConsumerWidget {
  const ReviewStatusTag(this.status, {super.key});
  final String status;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      Tag(ref.watch(enumsProvider).label(Enums.reviewStatus, status), tone: status == 'approved' ? TagTone.good : TagTone.warn);
}

/// One review with its answer; [head] goes above it, [actions] under the text.
class ReviewCard extends ConsumerWidget {
  const ReviewCard(this.r, {super.key, required this.company, this.head, this.actions = const []});
  final Review r;

  /// A company review (its answer comes from the company), else a seller review.
  final bool company;
  final Widget? head;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    // an answer still waiting or hidden is shown to its writer with where it stands
    final own = r.replyStatus != null && r.replyStatus != 'approved';
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (head != null) ...[head!, const SizedBox(height: 8)],
            Wrap(
              spacing: 10,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Stars(r.stars),
                Text(
                  [
                    ?r.author,
                    if (r.relation != null) enums.label(Enums.reviewRelation, r.relation),
                    if (r.createdAt != null) Fmt.date(r.createdAt!),
                  ].join(' · '),
                  style: context.text.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (r.title != null) Text(r.title!, style: context.text.titleSmall),
            Text(r.text, style: context.text.bodyMedium),
            if (r.hideReason != null && r.status == 'hidden')
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  [enums.label(Enums.reviewHideReason, r.hideReason), ?r.hideNote].join('. '),
                  style: context.text.bodySmall?.copyWith(color: c.roseInk),
                ),
              ),
            if (r.reply != null)
              Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(QjRadius.md)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      own ? l.reviewYourAnswer : (company ? l.reviewAnswerCompany : l.reviewAnswerSeller),
                      style: context.text.labelLarge,
                    ),
                    if (own) ...[const SizedBox(height: 4), ReviewStatusTag(r.replyStatus!)],
                    const SizedBox(height: 4),
                    Text(r.reply!, style: context.text.bodyMedium),
                  ],
                ),
              ),
            if (actions.isNotEmpty) ...[const SizedBox(height: 4), Wrap(spacing: 8, children: actions)],
          ],
        ),
      ),
    );
  }
}

/// Opens [child] as a sheet that stays above the keyboard. True when it saved something.
Future<bool> showFormSheet(BuildContext context, String title, Widget child) async =>
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(header: true, child: Text(title, style: context.text.titleLarge)),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    ) ??
    false;
