import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/blog/blog_list_screen.dart';
import 'package:quikjob/features/blog/blog_post_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _card({int id = 5, String slug = 'interview-in-7-days', String title = 'Prepare for an interview in 7 days'}) => {
  'id': id,
  'slug': slug,
  'title': title,
  'excerpt': 'A day-by-day plan.',
  'coverUrl': null,
  'category': {'id': 1, 'slug': 'career', 'name': 'Career'},
  'tags': [
    {'slug': 'interview', 'name': 'interview'},
  ],
  'author': {'id': null, 'name': 'QuikJob'},
  'publishedAt': '2026-12-01T10:00:00Z',
  'updatedAt': '2026-12-02T10:00:00Z',
  'readingMinutes': 6,
  'viewCount': 1200,
};

class _Events {
  final events = <Map<String, dynamic>>[];
  http.Response handle(http.Request req) {
    events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
    return ok({'accepted': 1, 'rejected': 0});
  }
}

Widget _app(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(
          path: '/blog',
          builder: (_, s) => BlogListScreen(tag: s.uri.queryParameters['tag']),
        ),
        GoRoute(
          path: '/blog/:slug',
          builder: (_, s) => BlogPostScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(
          path: '/jobs',
          builder: (_, _) => const Scaffold(body: Text('Jobs page')),
        ),
      ],
    ),
  ),
);

void main() {
  testWidgets('list: categories, a category filter, a search with its event, and the empty state', (tester) async {
    final seen = <Map<String, String>>[];
    final events = _Events();
    final c = await testContainer(
      fakeApi({
        '/v1/events': events.handle,
        '/v1/blog/categories': (_) => ok([
          {'id': 1, 'slug': 'career', 'name': 'Career', 'description': null, 'sort': 0, 'active': true, 'postCount': 3},
          {'id': 2, 'slug': 'empty', 'name': 'Empty one', 'description': null, 'sort': 1, 'active': true, 'postCount': 0},
        ]),
        '/v1/blog/posts': (req) {
          seen.add(req.url.queryParameters);
          final rows = req.url.queryParameters['q'] == 'zzz' ? <Object>[] : [_card()];
          return ok(rows, meta: {'page': 1, 'size': 12, 'total': rows.length});
        },
      }),
    );
    await tester.pumpWidget(_app(c, '/blog'));
    await tester.pumpAndSettle();

    expect(find.text('Prepare for an interview in 7 days'), findsOneWidget);
    expect(find.textContaining('6 min read'), findsOneWidget);
    expect(find.text('Empty one'), findsNothing);
    expect(seen.first['size'], '${settingsJson['blog.page_size']}');

    await tester.tap(find.widgetWithText(FilterChip, 'Career'));
    await tester.pumpAndSettle();
    expect(seen.last, containsPair('category', 'career'));

    await tester.tap(find.text('Newest'));
    await tester.pumpAndSettle();
    // sort labels come from the served BlogSort enum
    await tester.tap(find.text('Most read'));
    await tester.pumpAndSettle();
    expect(seen.last, containsPair('sort', 'popular'));

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('No posts here yet'), findsOneWidget);

    await c.read(trackerProvider).flush();
    expect(events.events.single, {
      'name': 'search',
      'props': {'q': 'zzz', 'section': 'blog', 'results': 0},
    });
  });

  testWidgets('post: renders the HTML body and FAQ, opens own links in the app, and reports blog_view', (tester) async {
    final events = _Events();
    final c = await testContainer(
      fakeApi({
        '/v1/events': events.handle,
        '/v1/blog/posts/interview-in-7-days': (_) => ok({
          ..._card(),
          'bodyHtml': '<h2>Day 1</h2><p>Read the <strong>job post</strong> twice. <a href="/jobs">See jobs</a></p>',
          'faq': [
            {'question': 'Is a week enough?', 'answer': 'For most roles, yes.'},
          ],
          'seo': {'title': null, 'description': null, 'canonicalUrl': null, 'noindex': false},
          'related': <Object>[],
        }),
      }),
    );
    await tester.pumpWidget(_app(c, '/blog/interview-in-7-days'));
    await tester.pumpAndSettle();

    expect(find.text('Prepare for an interview in 7 days'), findsOneWidget);
    expect(find.textContaining('Day 1', findRichText: true), findsOneWidget);
    expect(find.textContaining('job post', findRichText: true), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Is a week enough?'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('Is a week enough?'), findsOneWidget);

    await tester.scrollUntilVisible(find.textContaining('See jobs', findRichText: true), -200, scrollable: find.byType(Scrollable).first);
    await tester.tapOnText(find.textRange.ofSubstring('See jobs'));
    await tester.pumpAndSettle();
    expect(find.text('Jobs page'), findsOneWidget);

    await c.read(trackerProvider).flush();
    expect(events.events.single, {
      'name': 'blog_view',
      'props': {'id': 5, 'category': 'career'},
    });
  });

  testWidgets('post: a missing slug says the page is gone', (tester) async {
    final c = await testContainer(fakeApi({'/v1/blog/posts/gone': (_) => apiError(404, 'not_found', 'No such blog post.')}));
    await tester.pumpWidget(_app(c, '/blog/gone'));
    await tester.pumpAndSettle();
    expect(find.text('Page not found'), findsOneWidget);
    expect(find.text('Go home'), findsOneWidget);
  });

  testWidgets('post: an outside link opens with url_launcher', (tester) async {
    final launched = <String>[];
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      launched.add((call.arguments as Map)['url'] as String);
      return true;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    final c = await testContainer(
      fakeApi({
        '/v1/blog/posts/interview-in-7-days': (_) =>
            ok({..._card(), 'bodyHtml': '<p><a href="https://example.com/guide">Guide</a></p>', 'faq': <Object>[], 'related': <Object>[]}),
      }),
    );
    await tester.pumpWidget(_app(c, '/blog/interview-in-7-days'));
    await tester.pumpAndSettle();
    await tester.tapOnText(find.textRange.ofSubstring('Guide'));
    await tester.pumpAndSettle();
    expect(launched, ['https://example.com/guide']);
  });
}
