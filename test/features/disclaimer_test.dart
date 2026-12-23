import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/blog/blog_post_screen.dart';
import 'package:quikjob/features/info/gov_notice.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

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

  testWidgets('a post on a government topic shows the notice, which leads to the disclaimer on the website', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/events': (_) => ok({'accepted': 1, 'rejected': 0}),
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
    final opened = mockBrowser(tester);
    await tester.pumpWidget(_app(c, '/blog/gst-guide'));
    await tester.pumpAndSettle();

    expect(find.textContaining('does not represent any government entity'), findsOneWidget);
    expect(find.text('Official source: GST Portal (www.gst.gov.in)'), findsOneWidget);

    await tester.tap(find.text('Disclaimer and all official sources'));
    await tester.pumpAndSettle();
    expect(opened, ['open https://quikjob.in/disclaimer']);
  });
}
