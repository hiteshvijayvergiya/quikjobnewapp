import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/ui/widgets.dart';
import '../auth/session.dart';

/// The website: general.site_url from the public settings, else the build's SITE_URL.
final siteUrlProvider = Provider<String>((ref) => ref.watch(settingsProvider).siteUrl(ref.watch(configProvider).siteUrl));

/// [siteUrl] plus [segments], each one encoded (a slug can never break out of its path segment).
/// Null when the address is not http(s), so a bad setting never opens something else.
Uri? sitePageUri(String siteUrl, List<String> segments, {Map<String, String>? query}) {
  final base = Uri.tryParse(siteUrl.trim());
  if (base == null || !(base.scheme == 'https' || base.scheme == 'http') || base.host.isEmpty) return null;
  return base.replace(pathSegments: [...base.pathSegments.where((s) => s.isNotEmpty), ...segments], queryParameters: query);
}

/// Opens a page of the website in an in-app browser tab (Custom Tabs / SFSafariViewController).
/// Tools and games are React widgets on the web, so the app shows the web page rather than drawing its own.
/// The tab has the phone browser's cookies, not the app's sign-in, so a signed-in person goes through the website's
/// /auth/handoff with a one-time code (scores and coins then land on their account). Any failure opens the page as is.
Future<void> openSitePage(BuildContext context, WidgetRef ref, List<String> segments, {Map<String, String>? query}) async {
  final siteUrl = ref.read(siteUrlProvider);
  final uri = sitePageUri(siteUrl, segments, query: query);
  final target = uri == null ? null : await _signedIn(ref, siteUrl, uri) ?? uri;
  final opened = target != null && await launchUrl(target, mode: LaunchMode.inAppBrowserView).catchError((Object _) => false);
  if (!opened && context.mounted) showMessage(context, 'Could not open this page. Try again.');
}

/// `<site>/auth/handoff?code=…&next=<page path>`, or null for guests and when the API says no.
Future<Uri?> _signedIn(WidgetRef ref, String siteUrl, Uri page) async {
  if (ref.read(sessionProvider).value == null) return null;
  final next = Uri(path: page.path, query: page.hasQuery ? page.query : null).toString();
  try {
    final res = await ref.read(apiProvider).post('/v1/auth/handoff', {'next': next});
    final code = res.map['code'];
    return code is String ? sitePageUri(siteUrl, ['auth', 'handoff'], query: {'code': code, 'next': next}) : null;
  } catch (_) {
    return null;
  }
}
