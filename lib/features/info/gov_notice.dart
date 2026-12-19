import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';

/// The official source the API sends as `govSource` on blog posts and games (GovSource in shared).
class GovSource {
  const GovSource(this.name, this.url);
  final String name, url;

  /// Null when missing, or not a named https link (the app opens nothing else).
  static GovSource? fromJson(Json? j) {
    final name = j?['name'], url = j?['url'];
    return name is String && name.isNotEmpty && url is String && url.startsWith('https://') ? GovSource(name, url) : null;
  }

  String get host => url.replaceFirst('https://', '');
}

/// Opens an official site in the phone's browser.
Future<void> openOfficial(BuildContext context, String url) async {
  final opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication).catchError((Object _) => false);
  if (!opened && context.mounted) showMessage(context, 'Could not open $url');
}

/// "Not a government entity" note with the official source, next to government information (Google Play Misleading
/// Claims policy). Same text as the web's GovNotice.
class GovNotice extends ConsumerWidget {
  const GovNotice(this.source, {super.key});
  final GovSource source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    final site = ref.watch(settingsProvider).siteName;
    return Semantics(
      container: true,
      label: 'Official source',
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: c.cobalt50, borderRadius: BorderRadius.circular(QjRadius.md)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QjIcon(QjIcons.info, size: 20, color: c.cobalt),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$site is a private platform and does not represent any government entity. '
                    'This information is for general guidance; check the official source for the latest rules.',
                    style: context.text.bodySmall,
                  ),
                  TextButton(
                    style: TextButton.styleFrom(padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
                    onPressed: () => openOfficial(context, source.url),
                    child: Text('Official source: ${source.name} (${source.host})', textAlign: TextAlign.start),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
                    onPressed: () => context.push('/disclaimer'),
                    child: const Text('Disclaimer and all official sources'),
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
