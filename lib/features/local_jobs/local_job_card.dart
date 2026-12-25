import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/icons.g.dart' show qjIconMarkup;
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'local_jobs_repository.dart';

/// "₹15,000–18,000 · Per month", or "Pay on discussion" when the poster gave no amount.
String payText(LocalJobPay p, EnumRegistry enums) =>
    p.min == null ? appL10n.ljPayOnDiscussion : '${Fmt.range(p.min, p.max, p.currency)} · ${enums.label(Enums.localJobPayPeriod, p.period)}';

/// The category's icon from the catalog when the app has it, else a neutral one (as catIcon on the web).
String categoryIcon(String? icon) => icon != null && qjIconMarkup.containsKey(icon) ? icon : QjIcons.hand;

/// Path of a post, the same as the web: `/local-jobs/post/<slug>`.
String localJobPath(String slug) => '/local-jobs/post/$slug';

/// The kind of work a category's slug names, as a 3D picture under local-work/ (same as the web's workPicture):
/// every current slug has its own, later slugs get the closest by a word, else the toolbox; null for no slug.
String? localWorkArt(String? categorySlug) {
  final s = categorySlug ?? '';
  if (s.isEmpty) return null;
  if (workPictures.contains(s)) return s;
  return _alias[s] ?? _byWord.entries.where((e) => e.key.hasMatch(s)).firstOrNull?.value ?? 'other-work';
}

/// Every picture in assets/images/local-work.
const workPictures = {
  'ac-technician', 'babysitter', 'baker', 'barber', 'barista', 'beautician', 'bouncer', 'caretaker', 'carpenter', 'cashier', //
  'cleaner', 'cobbler', 'construction', 'cook', 'cook-home', 'courier', 'customer-support', 'dairy-worker', 'data-entry', //
  'delivery', 'dishwasher', 'driver', 'electrician', 'fabricator', 'factory-worker', 'farm-worker', 'fitter', 'gardener', //
  'helper', 'hotel-staff', 'house-help', 'housekeeping', 'kitchen-helper', 'lab-technician', 'laundry', 'loader', //
  'machine-operator', 'mason', 'mechanic', 'mobile-repair', 'nurse', 'office-boy', 'other-work', 'packing', 'painter', //
  'pharmacist', 'photographer', 'plumber', 'receptionist', 'retail-sales', 'salesman', 'security', 'store-keeper', //
  'sweeper', 'tailor', 'telecaller', 'trainer', 'tutor', 'waiter', 'ward-boy', 'warehouse', 'watchman', 'welder',
};

/// Current slugs whose picture has an older name.
const _alias = {'security-guard': 'security', 'maid': 'house-help', 'teacher': 'tutor'};
final _byWord = {
  RegExp('chef|cater'): 'cook',
  RegExp('secur|guard'): 'security',
  RegExp('nanny|baby'): 'babysitter',
  RegExp('maid|domestic'): 'house-help',
  RegExp('rider'): 'delivery',
  RegExp('driv'): 'driver',
  RegExp('electric'): 'electrician',
  RegExp('plumb'): 'plumber',
  RegExp('paint'): 'painter',
  RegExp('carpent|wood'): 'carpenter',
  RegExp('stitch'): 'tailor',
  RegExp('repair|technician'): 'mechanic',
  RegExp('beaut|salon|parlou?r'): 'beautician',
  RegExp('garden|mali'): 'gardener',
  RegExp('tutor|teach'): 'tutor',
  RegExp('coach'): 'trainer',
  RegExp('labou?r|shift|mover'): 'helper',
};

/// The kind of work in a soft square; amber for "looking for work" posts.
class LocalJobBadge extends StatelessWidget {
  const LocalJobBadge(this.job, {super.key, this.size = 44});
  final LocalJobCard job;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final art = localWorkArt(job.categorySlug);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: job.seeking ? c.marigold50 : c.cobalt100, borderRadius: BorderRadius.circular(QjRadius.md)),
      child: art != null
          ? Art('local-work/$art', size: size * 0.8)
          : QjIcon(categoryIcon(job.categoryIcon), size: size / 2, color: job.seeking ? c.ink : c.cobalt),
    );
  }
}

class LocalJobCardTile extends ConsumerWidget {
  const LocalJobCardTile(this.job, {super.key, this.width});
  final LocalJobCard job;

  /// Set inside horizontal sliders.
  final double? width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final meta = [job.place, Fmt.ago(job.publishedAt)].where((s) => s.isNotEmpty).join(' · ');
    final highlights = job.highlights.map((h) => h.display).join(' · ');
    final tags = [
      Tag(enums.label(Enums.localJobPostType, job.postType), tone: job.seeking ? TagTone.warn : TagTone.brand),
      if (job.featured && job.live) Tag(context.l10n.adsFeatured, icon: QjIcons.star, tone: TagTone.warn),
      if (job.urgent && job.live) Tag(context.l10n.ljUrgent, icon: QjIcons.zap, tone: TagTone.warn),
    ];

    return SizedBox(
      width: width,
      child: TapCard(
        onTap: () => context.push(localJobPath(job.slug)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LocalJobBadge(job),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(job.title, style: context.text.titleMedium, maxLines: width == null ? 2 : 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Flexible(
                              child: Text(job.posterName, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                            if (job.verifiedPoster) ...[
                              const SizedBox(width: 4),
                              QjIcon(QjIcons.checkCircle, size: 14, color: c.mint, semanticLabel: context.l10n.ljVerifiedNumber),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                payText(job.pay, enums),
                style: context.text.titleLarge,
                maxLines: width == null ? null : 1,
                overflow: width == null ? null : TextOverflow.ellipsis,
              ),
              if (meta.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(meta, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
              if (highlights.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(highlights, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
              const SizedBox(height: 10),
              if (width == null)
                Wrap(spacing: 6, runSpacing: 6, children: [...tags, for (final s in job.shifts.take(2)) Tag(enums.label(Enums.localJobShift, s))])
              else
                // fixed-height slider card: one line only, clipped (not overflowing) at large text sizes
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  child: Row(
                    children: [for (final t in tags) Padding(padding: const EdgeInsetsDirectional.only(end: 6), child: t)],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
