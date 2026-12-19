import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/ui/widgets.dart';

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
Future<void> openSitePage(BuildContext context, WidgetRef ref, List<String> segments, {Map<String, String>? query}) async {
  final uri = sitePageUri(ref.read(siteUrlProvider), segments, query: query);
  final opened = uri != null && await launchUrl(uri, mode: LaunchMode.inAppBrowserView).catchError((Object _) => false);
  if (!opened && context.mounted) showMessage(context, 'Could not open this page. Try again.');
}
