import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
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
  final failed = context.l10n.toolsCouldNotOpenPage;
  final uri = sitePageUri(siteUrl, segments, query: query);
  final target = uri == null ? null : await _signedIn(ref, siteUrl, uri) ?? uri;
  final opened = target != null && await launchUrl(target, mode: LaunchMode.inAppBrowserView).catchError((Object _) => false);
  if (!opened && context.mounted) showMessage(context, failed);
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

/// Longest path a link may be (SAFE_PATH_MAX in shared/src/schemas/auth.ts).
const safePathMax = 2000;

/// A page on this site and nothing else: mirrors isSafePath in shared/src/schemas/auth.ts. No other host, no
/// protocol-relative "//", no backslash or control characters, and resolving it never leaves the site.
bool isSafePath(String v) {
  if (v.length > safePathMax || !v.startsWith('/') || v.startsWith('//')) return false;
  if (RegExp(r'[\u0000-\u001f\u007f\\]').hasMatch(v)) return false;
  try {
    final url = Uri.parse('http://site.invalid').resolve(v);
    // '/.//evil.com' resolves to '//evil.com', which reads as another host
    return url.host == 'site.invalid' && !url.path.startsWith('//');
  } on FormatException {
    return false;
  }
}

/// Opens a site path from the API (a notification link): the app's own screen when a route matches, else the web
/// page through [openSitePage]. Anything that is not a safe path is ignored.
Future<void> openInternalLink(BuildContext context, WidgetRef ref, String path) async {
  if (!isSafePath(path)) return;
  final uri = Uri.parse(path);
  final router = GoRouter.of(context);
  final match = router.configuration.findMatch(uri);
  if (!match.isError && match.isNotEmpty) {
    unawaited(router.push(path));
    return;
  }
  await openSitePage(context, ref, uri.pathSegments, query: uri.hasQuery ? uri.queryParameters : null);
}
