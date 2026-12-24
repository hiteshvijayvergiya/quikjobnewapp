import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/media/media_repository.dart';
import 'package:quikjob/features/trust/feedback_screen.dart';
import 'package:quikjob/features/trust/my_reviews_screen.dart';
import 'package:quikjob/features/trust/reviews_section.dart';
import 'package:quikjob/features/trust/verification_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

const _me = {
  'id': 3,
  'accountType': 'seller',
  'status': 'active',
  'name': 'Ravi Kumar',
  'email': 'ravi@example.com',
  'emailVerified': true,
  'phoneVerified': false,
};

Map<String, dynamic> _body(http.Request req) => jsonDecode(req.body) as Map<String, dynamic>;

Map<String, dynamic> _review(int id, {Map<String, dynamic> more = const {}}) => {
  'id': id,
  'stars': 4,
  'title': 'Fair interview',
  'text': 'They answered every question I had.',
  'relation': 'applied',
  'author': null,
  'createdAt': '2026-12-20T10:00:00Z',
  'reply': null,
  ...more,
};

/// [screen] with a tall window, so the whole form is on it.
Future<void> _open(
  WidgetTester tester,
  Widget screen,
  Map<String, http.Response Function(http.Request)> routes, {
  bool signedIn = true,
  List<PickedFile>? files,
}) async {
  tester.view.physicalSize = const Size(400, 2200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final c = await testContainer(
    fakeApi({if (signedIn) '/v1/auth/me': (_) => ok(_me), ...routes}),
    token: signedIn ? 't1' : null,
    overrides: [if (files != null) pickFilesProvider.overrideWithValue((_) async => files)],
  );
  addTearDown(c.dispose);
  await c.read(sessionProvider.future);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp.router(
        localizationsDelegates: appLocalizationsDelegates,
        theme: buildTheme(Brightness.light),
        routerConfig: GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => screen),
            GoRoute(
              path: '/auth/login',
              builder: (_, _) => const Scaffold(body: Text('Log in page')),
            ),
          ],
        ),
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  test('document numbers follow the shared rules', () {
    const s = PublicSettings({});
    expect(documentNumberError('identity', 'abcde 1234 f', s), isNull);
    expect(documentNumberError('identity', '1234 5678 9012', s), appL10n.valAadhaar);
    expect(documentNumberError('company', '1234-5678-9012-3456', s), appL10n.valAadhaar);
    expect(documentNumberError('gst', '23abcde1234f1z5', s), isNull);
    expect(documentNumberError('gst', '23ABCDE', s), appL10n.valDocNumber);
  });

  test('zero days and reviews show as zero in every language', () {
    for (final locale in appLanguages) {
      final l = lookupAppLocalizations(locale);
      for (final word in [l.reviewCount(0), l.reviewEditDays(0), l.verifyKeepDays(0)]) {
        expect(word, contains('0'), reason: '$locale');
      }
      expect(l.reviewCount(5), contains('5'), reason: '$locale');
    }
  });

  testWidgets('sending an identity document checks the form, uploads, then sends', (tester) async {
    Map<String, dynamic>? sent;
    var pending = false;
    await _open(
      tester,
      const VerificationScreen(),
      {
        '/v1/me/verifications': (_) => ok({
          'kinds': [
            {
              'kind': 'identity',
              'canSend': !pending,
              'latest': pending
                  ? {
                      'id': 9,
                      'kind': 'identity',
                      'status': 'pending',
                      'documentType': 'pan',
                      'numberEnd': '234F',
                      'createdAt': '2026-12-20T10:00:00Z',
                      'decidedAt': null,
                    }
                  : null,
            },
          ],
          'company': null,
          'needsCompany': false,
        }),
        '/v1/media': (req) {
          expect(_body(req)['purpose'], 'verification_document');
          return ok({
            'media': {'id': 'm1'},
            'upload': {'url': '/v1/media/m1/content', 'method': 'PUT', 'headers': <String, String>{}, 'withAuth': true},
          });
        },
        '/v1/media/m1/content': (_) => ok({}),
        '/v1/media/m1/complete': (_) => ok({'id': 'm1'}),
        '/v1/me/verifications/identity': (req) {
          sent = _body(req);
          pending = true;
          return ok({'kinds': <Object>[], 'company': null, 'needsCompany': false});
        },
      },
      files: [
        (name: 'pan.jpg', size: 3, read: () async => Uint8List.fromList([1, 2, 3])),
      ],
    );
    await tester.tap(find.text('Send documents'));
    await _settle(tester);
    expect(find.text('Do not send your Aadhaar card. We do not accept it.'), findsOneWidget);
    await tester.tap(find.text('Send for a check'));
    await _settle(tester);
    expect(find.text('Agree to the check first.'), findsOneWidget);
    expect(find.text('Pick the document you are sending.'), findsOneWidget);
    expect(sent, isNull);

    await tester.tap(find.text('PAN card'));
    await tester.enterText(find.byType(TextField), 'abcde1234f');
    await tester.tap(find.text('Add a file'));
    await _settle(tester);
    expect(find.text('pan.jpg'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(find.text('Send for a check'));
    await _settle(tester);
    expect(sent, {
      'documentType': 'pan',
      'number': 'ABCDE1234F',
      'mediaIds': ['m1'],
      'consent': true,
    });
    expect(find.text('Waiting for a check'), findsOneWidget);
    expect(find.text('Take back'), findsOneWidget);
  });

  testWidgets('company reviews: average, writing one, and guests go to log in', (tester) async {
    Map<String, dynamic>? sent;
    final routes = <String, http.Response Function(http.Request)>{
      '/v1/reviews/company/7': (_) => ok(
        [_review(1)],
        meta: {
          'page': 1,
          'size': 5,
          'total': 4,
          'summary': {
            'count': 4,
            'average': 4.3,
            'byStars': [0, 0, 1, 1, 2],
          },
        },
      ),
      '/v1/me/reviews/company/7': (req) {
        if (req.method == 'GET') return ok({'mine': null, 'canWrite': true});
        sent = _body(req);
        return ok(
          _review(2, more: {'subject': 'company', 'subjectId': 7, 'subjectName': 'Test Works', 'status': 'pending', 'canEdit': true}),
        );
      },
    };
    const page = Scaffold(
      body: SingleChildScrollView(
        child: ReviewsSection(subject: (kind: 'company', id: 7), here: '/companies/test-works'),
      ),
    );
    await _open(tester, page, routes);
    expect(find.text('4 reviews'), findsOneWidget);
    expect(find.text('4.3'), findsOneWidget);
    expect(find.textContaining('Applied for a job'), findsOneWidget);
    await tester.tap(find.text('Write a review'));
    await _settle(tester);
    await tester.tap(find.text('Send review'));
    await _settle(tester);
    expect(find.text('Pick 1 to 5 stars.'), findsOneWidget);
    expect(find.text('Write at least 20 characters.'), findsOneWidget);
    await tester.tap(find.byTooltip('5 out of 5'));
    await tester.tap(find.text('Had an interview'));
    await tester.enterText(find.widgetWithText(TextField, 'Title'), 'Good team');
    await tester.enterText(find.widgetWithText(TextField, 'Your review'), 'The interview was short and clear.');
    await tester.tap(find.text('Send review'));
    await _settle(tester);
    expect(sent, {'stars': 5, 'title': 'Good team', 'text': 'The interview was short and clear.', 'relation': 'interviewed'});
    expect(find.text('Thank you. Our team reads it before it is shown.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await _open(tester, page, routes, signedIn: false);
    await tester.tap(find.text('Write a review'));
    await _settle(tester);
    expect(find.text('Log in page'), findsOneWidget);
  });

  testWidgets('my reviews shows why one is hidden and lets a seller answer once', (tester) async {
    String? answer;
    await _open(tester, const MyReviewsScreen(), {
      '/v1/me/reviews': (_) => ok({
        'toWrite': <Object>[],
        'written': [
          _review(
            1,
            more: {
              'subject': 'company',
              'subjectId': 7,
              'subjectName': 'Test Works',
              'status': 'hidden',
              'hideReason': 'contact',
              'hideNote': null,
              'canEdit': true,
            },
          ),
        ],
        'received': [
          _review(
            5,
            more: {
              'subject': 'seller',
              'title': null,
              'relation': null,
              'author': 'Asha S.',
              'canReply': answer == null,
              'replyStatus': answer == null ? null : 'pending',
              'replyText': answer,
            },
          ),
        ],
      }),
      '/v1/me/reviews/5/reply': (req) {
        answer = _body(req)['text'] as String;
        return ok({'toWrite': <Object>[], 'written': <Object>[], 'received': <Object>[]});
      },
    });
    expect(find.text('Phone number, email or link in the text'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Answer'));
    await _settle(tester);
    await tester.enterText(find.byType(TextField), 'Thank you for buying.');
    await tester.tap(find.widgetWithText(FilledButton, 'Answer'));
    await _settle(tester);
    expect(answer, 'Thank you for buying.');
    expect(find.text('Your answer'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Answer'), findsNothing);
  });

  testWidgets('feedback needs stars and words, then thanks', (tester) async {
    Map<String, dynamic>? sent;
    await _open(tester, const FeedbackScreen(), {
      '/v1/me/feedback': (req) {
        sent = _body(req);
        return ok({'sent': true});
      },
    });
    await tester.tap(find.widgetWithText(FilledButton, 'Send feedback'));
    await tester.pump();
    expect(find.text('Pick 1 to 5 stars.'), findsOneWidget);
    await tester.tap(find.byTooltip('2 out of 5'));
    await tester.enterText(find.byType(TextField), 'Search is slow.');
    await tester.tap(find.widgetWithText(FilledButton, 'Send feedback'));
    await _settle(tester);
    expect(sent, {'stars': 2, 'text': 'Search is slow.'});
    expect(find.text('Thank you. Our team reads every message.'), findsOneWidget);
  });
}
