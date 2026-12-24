import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/locale.dart';
import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../tools/site_page.dart';

/// A training course on another website (Course of GET /v1/courses).
class Course {
  const Course({
    required this.slug,
    required this.title,
    required this.provider,
    required this.level,
    required this.language,
    required this.currency,
    required this.paidLink,
    this.price,
    this.duration,
    this.pictureUrl,
    this.pictureAlt,
  });

  factory Course.fromJson(Json j) => Course(
    slug: j.str('slug'),
    title: j.str('title'),
    provider: j.str('provider'),
    level: j.str('level'),
    language: j.str('language'),
    currency: j.str('currency'),
    paidLink: j.flag('paidLink'),
    price: j.numOr('price'),
    duration: j.strOr('duration'),
    pictureUrl: j.strOr('pictureUrl'),
    pictureAlt: j.strOr('pictureAlt'),
  );

  final String slug, title, provider, level, currency;

  /// The language it is taught in, as the API writes it (hi_Latn).
  final String language;

  /// The provider pays for sign-ups through the link, so the card says so.
  final bool paidLink;

  /// Null: free.
  final num? price;
  final String? duration, pictureUrl, pictureAlt;
}

/// Courses that teach one of these skills (slugs, comma-separated), best match first; as many as staff set.
final _coursesProvider = FutureProvider.autoDispose.family<List<Course>, String>((ref, skills) async {
  final count = ref.watch(settingsProvider).trainingBlockCount;
  if (skills.isEmpty || count == 0) return const [];
  final res = await ref.watch(apiProvider).get('/v1/courses', query: {'skills': skills, 'size': count});
  return [for (final j in res.list) Course.fromJson(j as Json)];
});

/// "Learn these skills" on a job, as on the website. Nothing at all while loading, when no course fits, or when it fails:
/// the job is what the person came for.
class CourseBlock extends ConsumerWidget {
  const CourseBlock(this.skills, {super.key});
  final List<String> skills;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(_coursesProvider(skills.join(','))).value ?? const [];
    if (courses.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 10),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            children: [
              Semantics(header: true, child: Text(l10n.coursesTitle, style: context.text.titleLarge)),
              TextButton(onPressed: () => openWebPage(context, ref, 'training'), child: Text(l10n.coursesAll)),
            ],
          ),
        ),
        for (final course in courses) Padding(padding: const EdgeInsets.only(bottom: 12), child: _CourseCard(course)),
      ],
    );
  }
}

class _CourseCard extends ConsumerStatefulWidget {
  const _CourseCard(this.course);
  final Course course;

  @override
  ConsumerState<_CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends ConsumerState<_CourseCard> {
  bool _busy = false;

  /// The API counts the click and answers with the provider's address, so a link staff changed is never stale here.
  Future<void> _open() async {
    if (_busy) return;
    setState(() => _busy = true);
    final failed = context.l10n.toolsCouldNotOpenPage;
    String? message;
    try {
      final res = await ref.read(apiProvider).post('/v1/courses/${Uri.encodeComponent(widget.course.slug)}/open');
      final uri = Uri.tryParse(res.map.str('url'));
      final opened =
          uri != null && uri.scheme == 'https' && await launchUrl(uri, mode: LaunchMode.externalApplication).catchError((Object _) => false);
      if (!opened) message = failed;
    } on ApiException catch (e) {
      message = e.formMessage;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (message != null) showMessage(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.course;
    final c = context.qj;
    final l10n = context.l10n;
    final [language, ...script] = t.language.split('_');
    final facts = [
      ref.watch(enumsProvider).label(Enums.courseLevel, t.level),
      languageName(Locale.fromSubtags(languageCode: language, scriptCode: script.firstOrNull)),
      ?t.duration,
    ].join(' · ');
    final icon = Container(
      width: 56,
      height: 56,
      alignment: Alignment.center,
      color: c.cobalt50,
      child: QjIcon(QjIcons.grad, size: 26, color: c.cobalt),
    );
    return TapCard(
      onTap: _open,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(QjRadius.md),
              child: t.pictureUrl == null
                  ? icon
                  : Image.network(
                      ref.watch(configProvider).mediaUrl(t.pictureUrl!),
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      semanticLabel: t.pictureAlt,
                      excludeFromSemantics: t.pictureAlt == null,
                      errorBuilder: (_, _, _) => icon,
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.title, style: context.text.titleMedium),
                  const SizedBox(height: 2),
                  Text(t.provider, style: context.text.bodySmall?.copyWith(color: c.ink2)),
                  const SizedBox(height: 6),
                  Text(facts, style: context.text.bodySmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(t.price == null ? l10n.coursesFree : Fmt.money(t.price!, t.currency), style: context.text.titleSmall),
                      Text(l10n.coursesOpen, style: context.text.labelLarge?.copyWith(color: c.cobalt)),
                    ],
                  ),
                  if (t.paidLink) ...[const SizedBox(height: 6), Text(l10n.coursesPaidLink, style: context.text.bodySmall)],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
