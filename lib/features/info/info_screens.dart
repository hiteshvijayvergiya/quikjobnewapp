import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../local_jobs/local_job_form_parts.dart' show FormNote;
import 'gov_notice.dart';

/// The help centre text. The API serves no help content: the web reads web/src/content/info/support.json at build
/// time, and assets/info/support.json is a byte copy of it.
/// shortcut: the copy drifts when the web file changes; serve it from the API (or CMS) once one exists.
final supportContentProvider = FutureProvider<Json>((ref) async {
  final s = ref.watch(settingsProvider);
  final siteUrl = ref.watch(configProvider).siteUrl.replaceFirst(RegExp(r'/$'), '');
  // the same tokens the web's fill() replaces
  final raw = (await rootBundle.loadString('assets/info/support.json'))
      .replaceAll('{site}', s.siteName)
      .replaceAll('{email}', s.supportEmail)
      .replaceAll('{url}', siteUrl);
  return jsonDecode(raw) as Json;
});

const _topicIcon = {'seeker': QjIcons.user, 'employer': QjIcons.building, 'general': QjIcons.help};

AppBar _bar(BuildContext context, String title) => AppBar(
  leading: IconButton(
    tooltip: 'Back',
    onPressed: () => context.canPop() ? context.pop() : context.go('/account'),
    icon: const QjIcon(QjIcons.arrowL, size: 22),
  ),
  title: Text(title),
);

Future<void> _mail(BuildContext context, String email) async {
  if (!await launchUrl(Uri(scheme: 'mailto', path: email)) && context.mounted) showMessage(context, 'Write to $email');
}

/// Help and support (web `/support`, where /help and /faq redirect): the guides and FAQ by topic, and how to reach us.
/// The API has no support form, so contact is by email, as on the web.
class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(supportContentProvider);
    final email = ref.watch(settingsProvider).supportEmail;
    return Scaffold(
      appBar: _bar(context, 'Help and support'),
      body: AsyncBody(
        value: content,
        onRetry: () => ref.invalidate(supportContentProvider),
        data: (c) {
          final contact = c.obj('contact_section') ?? const {};
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              Semantics(header: true, child: Text(c.str('title'), style: context.text.headlineSmall)),
              const SizedBox(height: 6),
              Text(c.str('subtitle'), style: context.text.bodyMedium),
              const SizedBox(height: 20),
              Text(c.str('faq_heading'), style: context.text.titleLarge),
              const SizedBox(height: 4),
              Text(c.str('faq_intro'), style: context.text.bodySmall),
              for (final t in c.objs('tabs')) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    QjIcon(_topicIcon[t.strOr('id')] ?? QjIcons.help, size: 18, color: context.qj.cobalt),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Semantics(header: true, child: Text(t.str('label'), style: context.text.titleMedium)),
                    ),
                  ],
                ),
                if (t.strOr('intro_text') case final intro?)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(intro, style: context.text.bodySmall),
                  ),
                const SizedBox(height: 4),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (final f in t.objs('items'))
                        ExpansionTile(
                          title: Text(f.str('q'), style: context.text.titleSmall),
                          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          expandedAlignment: Alignment.centerLeft,
                          children: [Text(f.str('a'), style: context.text.bodyMedium)],
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(contact.strOr('heading') ?? 'Still need help?', style: context.text.titleMedium),
                      if (contact.strOr('intro') case final intro?) ...[const SizedBox(height: 4), Text(intro, style: context.text.bodySmall)],
                      if (email.isNotEmpty)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const QjIcon(QjIcons.mail, size: 20),
                          title: const Text('Write to us'),
                          subtitle: Text(email),
                          trailing: const QjIcon(QjIcons.right, size: 16),
                          onTap: () => _mail(context, email),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _SafetyBox(
                title: 'Never pay to get a job',
                text: "Real employers don't ask for a fee or deposit.",
                action: TextButton(onPressed: () => context.push('/safety'), child: const Text('Read our safety tips')),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Tip groups of the web's /safety page (the text lives in that page's code, not the API or a content file).
List<(String icon, String title, List<String> items)> _tips(String site) => [
  (
    QjIcons.brief,
    'Looking for a job',
    [
      'Never pay a fee, deposit or uniform charge to get a job. Real employers don’t ask for money.',
      'Check the company page and its verified badge before you apply.',
      'Go to interviews at the workplace in daylight, and tell someone where you are going.',
      'Don’t share bank details, OTPs or copies of your ID before you have a written offer.',
    ],
  ),
  (
    QjIcons.tag,
    'Buying, selling and renting',
    [
      'Meet in a public place, or take someone along for property visits.',
      'Check the item, the property and its papers before you pay.',
      'Never pay a token amount online to someone you haven’t met.',
      'A buyer who “overpays” and asks for the difference back is running a scam.',
    ],
  ),
  (
    QjIcons.lock,
    'Your account',
    [
      'Never share your password or a one-time code, even with someone who says they work for $site.',
      'Keep conversations on $site until you trust the other person.',
      'Log out on shared phones and computers.',
    ],
  ),
];

/// Safety tips (web `/safety`).
class SafetyScreen extends ConsumerWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final c = context.qj;
    return Scaffold(
      appBar: _bar(context, 'Safety tips'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text('Most people on ${s.siteName} are honest. These habits keep you safe from the few who aren’t.', style: context.text.bodyMedium),
          for (final (icon, title, items) in _tips(s.siteName)) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        QjIcon(icon, size: 18, color: c.cobalt),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Semantics(header: true, child: Text(title, style: context.text.titleMedium)),
                        ),
                      ],
                    ),
                    for (final t in items) ...[const SizedBox(height: 10), FormNote(icon: QjIcons.checkCircle, text: t)],
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          _SafetyBox(
            title: 'Something doesn’t feel right?',
            text: s.supportEmail.isEmpty
                ? 'Stop, don’t pay, and tell us.'
                : 'Stop, don’t pay, and tell us. Write to ${s.supportEmail} with the job or ad link.',
            action: Wrap(
              spacing: 8,
              children: [
                if (s.supportEmail.isNotEmpty) TextButton(onPressed: () => _mail(context, s.supportEmail), child: const Text('Write to us')),
                TextButton(onPressed: () => context.push('/support'), child: const Text('Help and support')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SafetyBox extends StatelessWidget {
  const _SafetyBox({required this.title, required this.text, required this.action});
  final String title, text;
  final Widget action;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: context.qj.mint50, borderRadius: BorderRadius.circular(QjRadius.md)),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QjIcon(QjIcons.shield, size: 20, color: context.qj.mint),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleSmall),
              const SizedBox(height: 2),
              Text(text, style: context.text.bodySmall),
              action,
            ],
          ),
        ),
      ],
    ),
  );
}

/// GET /v1/content/disclaimer: "not a government entity" and the official sources (the web's /disclaimer).
final disclaimerProvider = FutureProvider.autoDispose<Json>((ref) async => (await ref.watch(apiProvider).get('/v1/content/disclaimer')).map);

/// Disclaimer and official sources (web `/disclaimer`, Google Play Misleading Claims policy).
class DisclaimerScreen extends ConsumerWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    return Scaffold(
      appBar: _bar(context, 'Disclaimer and sources'),
      body: AsyncBody(
        value: ref.watch(disclaimerProvider),
        onRetry: () => ref.invalidate(disclaimerProvider),
        data: (d) {
          final banner = d.obj('introBanner') ?? const {};
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              Semantics(header: true, child: Text(d.str('title'), style: context.text.headlineSmall)),
              const SizedBox(height: 4),
              Text('Last updated ${d.strOr('lastUpdated') ?? ''}', style: context.text.bodySmall),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: c.cobalt50, borderRadius: BorderRadius.circular(QjRadius.md)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    QjIcon(QjIcons.info, size: 20, color: c.cobalt),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${banner.strOr('heading') ?? ''} ',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            TextSpan(text: banner.strOr('text') ?? ''),
                          ],
                        ),
                        style: context.text.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              for (final s in d.objs('sections')) ...[
                const SizedBox(height: 20),
                Semantics(header: true, child: Text('${s.intOr('number') ?? ''}. ${s.str('title')}', style: context.text.titleMedium)),
                for (final b in s.objs('body'))
                  if (b.strOr('type') == 'p')
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(b.str('text'), style: context.text.bodyMedium),
                    )
                  else if (b.strOr('type') == 'links')
                    for (final l in b.objs('items'))
                      if (GovSource.fromJson({'name': l['label'], 'url': l['url']}) case final src?)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          leading: const QjIcon(QjIcons.ext, size: 18),
                          title: Text(src.name, style: context.text.titleSmall),
                          subtitle: Text(src.host, style: context.text.bodySmall?.copyWith(color: c.cobalt)),
                          onTap: () => openOfficial(context, src.url),
                        ),
              ],
            ],
          );
        },
      ),
    );
  }
}
