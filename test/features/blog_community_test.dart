import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/blog/blog_community.dart';
import 'package:quikjob/features/blog/blog_mine_screens.dart';
import 'package:quikjob/features/blog/blog_post_screen.dart';
import 'package:quikjob/features/blog/blog_repository.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _post({int? authorId = 9}) => {
  'id': 5,
  'slug': 'first-job-tips',
  'title': 'Tips for your first job',
  'excerpt': 'What to expect.',
  'coverUrl': null,
  'category': null,
  'tags': <Object>[],
  'author': {'id': authorId, 'name': 'Asha Verma'},
  'publishedAt': '2026-12-01T10:00:00Z',
  'updatedAt': '2026-12-02T10:00:00Z',
  'readingMinutes': 4,
  'viewCount': 30,
  'likeCount': 2,
  'commentCount': 1,
  'byMember': true,
  'bodyHtml': '<p>Be on time.</p>',
  'faq': <Object>[],
  'related': <Object>[],
};

Map<String, dynamic> _comment(int id, {int? parentId, String status = 'visible', bool mine = false, List<Object> replies = const []}) => {
  'id': id,
  'parentId': parentId,
  'author': {'id': 4, 'name': 'Ravi'},
  'body': 'Comment $id',
  'status': status,
  'likeCount': 0,
  'createdAt': '2026-12-20T10:00:00Z',
  'liked': false,
  'mine': mine,
  'replies': replies,
};

Widget _app(ProviderContainer c, String start, {List<GoRoute> extra = const []}) => UncontrolledProviderScope(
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
        GoRoute(
          path: '/auth/login',
          builder: (_, s) => Scaffold(body: Text('Login from ${s.uri.queryParameters['from']}')),
        ),
        ...extra,
      ],
    ),
  ),
);

void main() {
  test('parsers: me, comments with replies, member posts and the new card fields', () {
    final me = BlogMe.fromJson({'liked': true, 'saved': false, 'following': null, 'likeCount': 3, 'commentBlock': 'Comments are closed.'});
    expect((me.liked, me.saved, me.following, me.likeCount, me.commentBlock), (true, false, null, 3, 'Comments are closed.'));

    final c = BlogComment.fromJson(_comment(1, replies: [_comment(2, parentId: 1, status: 'held', mine: true)]));
    expect(c.replies.single.parentId, 1);
    expect(c.replies.single.held, isTrue);
    expect(c.replies.single.mine, isTrue);
    expect(c.copyWith(liked: true, likeCount: 1).replies, hasLength(1));

    final p = MemberBlogPost.fromJson({
      'id': 8,
      'slug': 'my-post',
      'title': 'My post',
      'status': 'published',
      'review': {'reason': null, 'note': null, 'at': null},
      'pendingRevision': {'id': 2, 'createdAt': '2026-12-20T10:00:00Z'},
      'lastRevision': {'status': 'rejected', 'reason': 'spam', 'note': 'Too many links', 'at': '2026-12-19T10:00:00Z'},
      'viewCount': 10,
      'likeCount': 1,
      'commentCount': 0,
    });
    expect((p.live, p.hasPendingEdit, p.lastEditStatus, p.lastEditReason), (true, true, 'rejected', 'spam'));

    final card = BlogPostCard.fromJson(_post());
    expect((card.authorId, card.likeCount, card.commentCount, card.byMember), (9, 2, 1, true));
    expect(BlogPostCard.fromJson(_post(authorId: null)).authorId, isNull);
  });

  test('new plural strings show zero as zero', () {
    for (final locale in [const Locale('en'), const Locale('hi'), hinglish, const Locale('bn'), const Locale('ta')]) {
      final l = lookupAppLocalizations(locale);
      expect(l.blogCommentCount(0), startsWith('0'), reason: '$locale');
      expect(l.blogLikeCount(0), startsWith('0'), reason: '$locale');
      expect(l.blogCommentCount(1), startsWith('1'), reason: '$locale');
    }
  });

  testWidgets('guest: sees counts and comments, and Like sends them to log in', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/blog/posts/first-job-tips': (_) => ok(_post()),
        '/v1/blog/posts/first-job-tips/me': (_) =>
            ok({'liked': false, 'saved': false, 'following': null, 'likeCount': 2, 'commentBlock': null}),
        '/v1/blog/posts/first-job-tips/comments': (_) => ok([_comment(1)], meta: {'page': 1, 'size': 20, 'total': 1}),
      }),
    );
    await tester.pumpWidget(_app(c, '/blog/first-job-tips'));
    await tester.pumpAndSettle();

    expect(find.text('2 likes'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Comment 1'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text('Log in to like, save and comment.'), findsOneWidget);
    // a guest sees Follow on a member's post
    expect(find.text('Follow'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('2 likes'), -300, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('2 likes'));
    await tester.pumpAndSettle();
    expect(find.text('Login from /blog/first-job-tips'), findsOneWidget);
  });

  testWidgets('signed in: like, write a comment that waits for review, and follow', (tester) async {
    final sent = <String, Object?>{};
    final c = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) =>
            ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi', 'emailVerified': true, 'phoneVerified': false}),
        '/v1/blog/posts/first-job-tips': (_) => ok(_post()),
        '/v1/blog/posts/first-job-tips/me': (_) =>
            ok({'liked': false, 'saved': false, 'following': false, 'likeCount': 2, 'commentBlock': null}),
        '/v1/blog/posts/first-job-tips/like': (req) {
          sent['like'] = req.method;
          return ok({'on': true, 'count': 3});
        },
        '/v1/blog/posts/first-job-tips/comments': (req) {
          if (req.method == 'GET') return ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0});
          sent['comment'] = jsonDecode(req.body);
          return http.Response(
            jsonEncode({'data': _comment(11, status: 'held', mine: true)..['body'] = 'Very useful, thanks'}),
            201,
            headers: {'content-type': 'application/json'},
          );
        },
        '/v1/blog/authors/9/follow': (req) {
          sent['follow'] = req.method;
          return ok({'following': true, 'followers': 5});
        },
      }),
      token: 't1',
    );
    await c.read(sessionProvider.future);
    await tester.pumpWidget(_app(c, '/blog/first-job-tips'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('2 likes'));
    await tester.pumpAndSettle();
    expect(sent['like'], 'POST');
    expect(find.text('3 likes'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Post comment'), 300, scrollable: find.byType(Scrollable).first);
    // too short for blog.comment_min: nothing is sent
    await tester.enterText(find.widgetWithText(TextField, 'Write a comment'), 'a');
    await tester.tap(find.text('Post comment'));
    await tester.pumpAndSettle();
    expect(sent['comment'], isNull);
    expect(find.textContaining('Write at least'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Write a comment'), '  Very useful, thanks ');
    await tester.tap(find.text('Post comment'));
    await tester.pumpAndSettle();
    expect(sent['comment'], {'body': 'Very useful, thanks'});
    expect(find.text('Very useful, thanks'), findsOneWidget);
    expect(find.text('Waiting for review'), findsOneWidget);

    await tester.ensureVisible(find.text('Follow'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();
    expect(sent['follow'], 'POST');
    expect(find.text('Following'), findsOneWidget);
  });

  testWidgets('my posts: status, the reviewer reason and a pending edit', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) =>
            ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi', 'emailVerified': true, 'phoneVerified': false}),
        '/v1/me/blog/posts': (_) => ok([
          {
            'id': 1,
            'slug': 'a',
            'title': 'Not this one',
            'status': 'rejected',
            'review': {'reason': 'spam', 'note': 'Too many links', 'at': null},
          },
          {
            'id': 2,
            'slug': 'b',
            'title': 'Live one',
            'status': 'published',
            'pendingRevision': {'id': 4, 'createdAt': '2026-12-20T10:00:00Z'},
            'viewCount': 3,
          },
        ]),
      }),
      token: 't1',
    );
    await c.read(sessionProvider.future);
    await tester.pumpWidget(
      _app(
        c,
        '/mine',
        extra: [GoRoute(path: '/mine', builder: (_, _) => const MyBlogPostsScreen())],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Not approved: Spam or advertising · Too many links'), findsOneWidget);
    expect(find.text('Your latest edit is waiting for review. Readers see the old text until then.'), findsOneWidget);
    expect(find.text('Write on the website'), findsOneWidget);
    expect(find.text('Published'), findsOneWidget);
  });
}
