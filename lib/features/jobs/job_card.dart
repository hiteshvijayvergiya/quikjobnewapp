import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'jobs_repository.dart';

/// Salary line for a job: "₹60,000–1.1 L Per month", or empty when hidden.
String salaryText(Salary? s, EnumRegistry enums) {
  if (s == null) return '';
  final amount = Fmt.range(s.min, s.max, s.currency);
  return amount.isEmpty ? '' : '$amount · ${enums.label(Enums.salaryPeriod, s.period)}';
}

/// The company's logo, or its first letter in a soft square (prototype job cards) when it has none or it fails.
class CompanyBadge extends ConsumerWidget {
  const CompanyBadge(this.name, {super.key, this.size = 44, this.logoUrl});
  final String name;
  final double size;
  final String? logoUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final letter = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: context.qj.mint50, borderRadius: BorderRadius.circular(QjRadius.sm)),
      child: Text(name.isEmpty ? '?' : name.characters.first.toUpperCase(), style: context.text.titleMedium?.copyWith(color: context.qj.mintInk)),
    );
    if (logoUrl == null) return letter;
    return ClipRRect(
      borderRadius: BorderRadius.circular(QjRadius.sm),
      child: Image.network(
        ref.watch(configProvider).mediaUrl(logoUrl!),
        width: size,
        height: size,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => letter,
      ),
    );
  }
}

class JobCardTile extends ConsumerWidget {
  const JobCardTile(this.job, {super.key, this.width});
  final JobCard job;

  /// Set inside horizontal sliders.
  final double? width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final salary = salaryText(job.salary, enums);
    final meta = [
      if (job.place.isNotEmpty) job.place,
      if (job.workMode != null) enums.label(Enums.workMode, job.workMode),
      Fmt.experience(job.experienceMin, job.experienceMax),
    ].where((s) => s.isNotEmpty).join(' · ');

    return SizedBox(
      width: width,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push('/jobs/${job.slug}'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CompanyBadge(job.companyName, logoUrl: job.companyLogoUrl),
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
                                child: Text(
                                  job.companyName,
                                  style: context.text.bodySmall?.copyWith(color: c.ink2),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (job.companyVerified) ...[
                                const SizedBox(width: 4),
                                QjIcon(QjIcons.shield, size: 14, color: c.mint, semanticLabel: context.l10n.jobsVerifiedCompany),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (job.closed) Tag(context.l10n.jobsClosed),
                  ],
                ),
                if (salary.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    salary,
                    style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (meta.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      QjIcon(QjIcons.pin, size: 14, color: c.ink3),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(meta, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  [
                    Fmt.ago(job.publishedAt),
                    if (job.appliesCount > 0) context.l10n.jobsAppliedCount(job.appliesCount),
                  ].where((s) => s.isNotEmpty).join(' · '),
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
