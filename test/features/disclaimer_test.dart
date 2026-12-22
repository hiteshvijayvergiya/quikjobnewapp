import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/blog/blog_post_screen.dart';
import 'package:quikjob/features/info/gov_notice.dart';
import 'package:quikjob/features/info/info_screens.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

/// GET /v1/content/disclaimer, trimmed to one source.
const _disclaimer = {
  'title': 'Disclaimer & Official Sources',
  'lastUpdated': 'December 19, 2026',
  'effectiveDate': 'December 19, 2026',
  'introBanner': {'heading': 'QuikJob is not a government website or app.', 'text': 'QuikJob is a private job portal.'},
  'sections': [
    {
      'id': 'official-sources',
      'number': 3,
      'title': 'Official sources',
      'body': [
        {'type': 'p', 'text': 'Government information on QuikJob is based on these official sources:'},
        {
          'type': 'links',
          'items': [
            {'label': 'GST Portal', 'url': 'https://www.gst.gov.in'},
            {'label': 'Not https', 'url': 'http://example.com'},
          ],
        },
      ],
    },
  ],
  'sources': <Object>[],
};

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(
          path: '/blog/:slug',
          builder: (_, s) => BlogPostScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(path: '/disclaimer', builder: (_, _) => const DisclaimerScreen()),
      ],
    ),
  ),
);

void main() {
  test('govSource: only a named https link', () {
    expect(GovSource.fromJson({'name': 'GST Portal', 'url': 'https://www.gst.gov.in'})?.host, 'www.gst.gov.in');
    expect(GovSource.fromJson({'name': 'GST Portal', 'url': 'http://www.gst.gov.in'}), isNull);
    expect(GovSource.fromJson({'name': '', 'url': 'https://www.gst.gov.in'}), isNull);
    expect(GovSource.fromJson(null), isNull);
  });

  testWidgets('a post on a government topic shows the notice, which leads to the disclaimer', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/events': (_) => ok({'accepted': 1, 'rejected': 0}),
        '/v1/content/disclaimer': (_) => ok(_disclaimer),
        '/v1/blog/posts/gst-guide': (_) => ok({
          'id': 9,
          'slug': 'gst-guide',
          'title': 'GST late fee guide',
          'excerpt': '',
          'coverUrl': null,
          'category': null,
          'tags': <Object>[],
          'author': {'id': null, 'name': 'QuikJob'},
          'publishedAt': '2026-12-01T10:00:00Z',
          'updatedAt': '2026-12-01T10:00:00Z',
          'readingMinutes': 3,
          'viewCount': 10,
          'bodyHtml': '<p>Pay on time.</p>',
          'faq': <Object>[],
          'seo': {'title': null, 'description': null, 'canonicalUrl': null, 'noindex': false},
          'related': <Object>[],
          'govSource': {'name': 'GST Portal', 'url': 'https://www.gst.gov.in'},
        }),
      }),
    );
    await tester.pumpWidget(_app(c, '/blog/gst-guide'));
    await tester.pumpAndSettle();

    expect(find.textContaining('does not represent any government entity'), findsOneWidget);
    expect(find.text('Official source: GST Portal (www.gst.gov.in)'), findsOneWidget);

    await tester.tap(find.text('Disclaimer and all official sources'));
    await tester.pumpAndSettle();
    expect(find.text('Disclaimer & Official Sources'), findsOneWidget);
    expect(find.textContaining('is not a government website or app', findRichText: true), findsOneWidget);
    expect(find.text('3. Official sources'), findsOneWidget);
    expect(find.text('GST Portal'), findsOneWidget);
    // a non-https link is never shown
    expect(find.text('Not https'), findsNothing);
  });
}
