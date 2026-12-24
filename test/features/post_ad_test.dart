import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/core/validation/attributes.dart';
import 'package:quikjob/features/ads/my_ads_repository.dart';
import 'package:quikjob/features/ads/my_ads_screen.dart';
import 'package:quikjob/features/ads/post_ad_rules.dart';
import 'package:quikjob/features/ads/post_ad_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/jobs/job_detail_screen.dart';
import 'package:quikjob/features/media/media_repository.dart';
import 'package:quikjob/features/saved/saved_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

/// The mobile category's own fields, as GET /v1/catalog/categories/:id serves them.
final _fields = [
  {
    'key': 'brand',
    'label': 'Brand',
    'type': 'select',
    'options': [
      {'value': 'apple', 'label': 'Apple'},
      {'value': 'samsung', 'label': 'Samsung'},
    ],
    'required': true,
    'min': null,
    'max': null,
    'unit': null,
    'hint': null,
    'active': true,
  },
  {
    'key': 'storage',
    'label': 'Storage',
    'type': 'number',
    'options': <Object>[],
    'required': false,
    'min': 8,
    'max': 2048,
    'unit': 'GB',
    'hint': null,
    'active': true,
  },
];

Map<String, dynamic> _ad({
  int id = 51,
  String status = 'pending_review',
  String title = 'iPhone 13 128 GB with box',
  String per = 'total',
  Object? reject,
  String? expires,
}) => {
  'id': id,
  'slug': 'iphone-13-$id',
  'title': title,
  'vertical': 'mobiles',
  'status': status,
  'category': {'id': 10, 'slug': 'mobile-phones', 'name': 'Mobile phones'},
  'city': {'id': 1, 'slug': 'indore', 'name': 'Indore'},
  'locality': null,
  'price': {'amount': 45000, 'currency': 'INR', 'type': 'negotiable', 'per': per},
  'sellerKind': 'owner',
  'coverUrl': null,
  'photoCount': 1,
  'highlights': <Object>[],
  'verifiedSeller': false,
  'publishedAt': null,
  'distanceKm': null,
  'description': 'Bought in 2023, no scratches, bill and box included.',
  'attributes': {'brand': 'apple'},
  'photos': [
    {'mediaId': 'm-old', 'url': null, 'width': null, 'height': null, 'isCover': true},
  ],
  'categoryId': 10,
  'cityId': 1,
  'localityId': null,
  'expiresAt': expires,
  'viewsCount': 120,
  'chatsCount': 4,
  'savesCount': 9,
  'rejectReason': reject,
  'statusNote': reject == null ? null : 'Use your own photos.',
  'canRenew': null,
  // what the API sends for each status (sellerSteps in @qj/shared)
  'steps':
      const {
        'draft': ['edit', 'submit', 'delete'],
        'rejected': ['edit', 'submit', 'delete'],
        'pending_review': ['edit', 'delete'],
        'active': ['edit', 'sold', 'pause', 'delete'],
        'paused': ['edit', 'resume', 'sold', 'delete'],
        'expired': ['edit', 'sold', 'delete'],
      }[status] ??
      const ['delete'],
  'createdAt': '2026-12-18T10:00:00Z',
};

http.Response _created(Object data) => http.Response(jsonEncode({'data': data}), 201, headers: {'content-type': 'application/json'});

class _Events {
  final events = <Map<String, dynamic>>[];
  http.Response handle(http.Request req) {
    events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
    return ok({'accepted': 1, 'rejected': 0});
  }
}

/// The three upload calls for every picked photo; ids count up.
class _Media {
  var n = 0;
  final completed = <String>[];
  Map<String, http.Response Function(http.Request)> get routes => {
    '/v1/media': (req) {
      n++;
      return _created({
        'media': {'id': 'm$n'},
        'upload': {'url': '/v1/media/m$n/content', 'headers': <String, String>{}, 'withAuth': true},
      });
    },
    for (var i = 1; i <= 9; i++) ...{
      '/v1/media/m$i/content': (_) => ok({'ok': true}),
      '/v1/media/m$i/complete': (_) {
        completed.add('m$i');
        return ok({'id': 'm$i'});
      },
    },
  };
}

/// What the form reads: the account, category trees per vertical, the mobile category's fields, and places.
Map<String, http.Response Function(http.Request)> _formApi({String accountType = 'seeker'}) => {
  '/v1/auth/me': (_) => ok({'id': 3, 'accountType': accountType, 'status': 'active', 'name': 'Ravi Kumar', 'phone': '9876543210'}),
  '/v1/catalog/categories': (req) => ok(switch (req.url.queryParameters['vertical']) {
    'mobiles' => [
      {'id': 10, 'slug': 'mobile-phones', 'name': 'Mobile phones', 'children': <Object>[]},
    ],
    'cars' => [
      {
        'id': 20,
        'slug': 'cars',
        'name': 'All cars',
        'children': [
          {'id': 21, 'slug': 'suv', 'name': 'SUV', 'children': <Object>[]},
        ],
      },
    ],
    _ => <Object>[],
  }),
  '/v1/catalog/categories/10': (_) => ok({
    'category': {'id': 10},
    'trail': <Object>[],
    'fields': _fields,
  }),
  '/v1/geo/countries': (_) => ok([
    {'code': 'IN', 'currency': 'INR'},
  ]),
  '/v1/geo/cities': (_) => ok([
    {'id': 1, 'slug': 'indore', 'name': 'Indore', 'regionName': 'Madhya Pradesh'},
  ]),
};

PickedFile _file(String name, {int size = 2000}) => (name: name, size: size, read: () async => Uint8List.fromList([1, 2, 3]));

Future<ProviderContainer> _signedIn(Map<String, http.Response Function(http.Request)> routes, {List<PickedFile> Function()? pick}) async {
  final c = await testContainer(
    fakeApi(routes),
    token: 't1',
    overrides: [chatLiveProvider.overrideWithValue(null), if (pick != null) pickFilesProvider.overrideWithValue((_) async => pick())],
  );
  await c.read(sessionProvider.future);
  return c;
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
          path: '/post',
          builder: (_, s) => PostAdScreen(initialVertical: s.uri.queryParameters['vertical']),
        ),
        GoRoute(
          path: '/my-ads',
          builder: (_, s) => MyAdsScreen(status: s.uri.queryParameters['status']),
        ),
        GoRoute(
          path: '/my-ads/:id/edit',
          builder: (_, s) => PostAdScreen(editId: int.parse(s.pathParameters['id']!)),
        ),
        GoRoute(
          path: '/ad/:slug',
          builder: (_, s) => Scaffold(body: Text('Ad ${s.pathParameters['slug']}')),
        ),
        GoRoute(path: '/saved', builder: (_, _) => const SavedScreen()),
        GoRoute(
          path: '/employee/saved-jobs',
          builder: (_, _) => const SavedScreen(tab: SavedTab.jobs),
        ),
        GoRoute(
          path: '/jobs/:slug',
          builder: (_, s) => JobDetailScreen(slug: s.pathParameters['slug']!),
        ),
        GoRoute(
          path: '/auth/login',
          builder: (_, s) => Scaffold(body: Text('Login from ${s.uri.queryParameters['from']}')),
        ),
      ],
    ),
  ),
);

void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(900, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

const _title = 'iPhone 13 128 GB with box';
final _addPhotos = find.widgetWithText(OutlinedButton, 'Add photos');
const _description = 'Bought in 2023, no scratches, bill and box included.';

/// Category → details (filled) → one photo → price and place → the check step.
Future<void> _fillToReview(WidgetTester tester, {bool pickVertical = true}) async {
  if (pickVertical) await _tap(tester, find.text('Mobiles & tablets'));
  await _tap(tester, find.text('Mobile phones'));
  await tester.enterText(find.widgetWithText(TextField, 'Ad title *'), _title);
  await _tap(tester, find.text('Apple'));
  await tester.enterText(find.widgetWithText(TextField, 'Description *'), _description);
  await _tap(tester, find.text('Continue'));
  await _tap(tester, _addPhotos);
  await _tap(tester, find.text('Continue'));
  await tester.enterText(find.widgetWithText(TextField, 'Amount *'), '45,000');
  await _tap(tester, find.text('Type your city'));
  await _tap(tester, find.text('Indore'));
  await _tap(tester, find.text('Continue'));
  expect(find.text('Check your ad'), findsOneWidget);
}

void main() {
  group('rules mirror the shared schema', () {
    final fields = [for (final f in _fields) CategoryField.fromJson(f)];
    final limits = AdLimits.of(const PublicSettings({'listings.title_min': 12, 'listings.photos_min': 2, 'listings.photos_max': 3}));

    test('limits come from settings; a draft skips required fields and the photo minimum', () {
      final v = AdFormValues()
        ..categoryId = 10
        ..title = 'iPhone'
        ..description = 'short'
        ..priceType = 'fixed';
      final draft = validateAd(v, fields, limits, publish: false);
      expect(draft.errors, {
        'title': 'The ad title needs at least 12 characters.',
        'description': 'Write at least 30 characters.',
        'price': 'Enter the price.',
        'cityId': 'Pick a city from the list.',
      });
      final publish = validateAd(v, fields, limits, publish: true);
      expect(publish.errors['attributes.brand'], 'Pick Brand.');
      expect(publish.errors['photoIds'], 'Add at least 2 photos.');
    });

    test('photos: uploading, failed and too many are named; only ready ones are sent, in order', () {
      AdPhotoItem p(String id, [PhotoState s = PhotoState.done]) => AdPhotoItem(key: id, mediaId: s == PhotoState.done ? id : null, state: s);
      final v = AdFormValues()..photos = [p('a'), p('b', PhotoState.uploading)];
      expect(validateAd(v, fields, limits, publish: false).errors['photoIds'], 'Wait for the photos to finish uploading.');
      v.photos = [p('a'), p('b', PhotoState.error)];
      expect(validateAd(v, fields, limits, publish: false).errors['photoIds'], 'Remove the photos that failed to upload, or add them again.');
      v.photos = [p('a'), p('b'), p('c'), p('d')];
      expect(validateAd(v, fields, limits, publish: false).errors['photoIds'], 'Add at most 3 photos.');
      v.photos = [p('c'), p('a')];
      expect(validateAd(v, fields, limits, publish: true).body['photoIds'], ['c', 'a']);
    });

    test('price: free sends no amount and a total; priced amounts are whole numbers', () {
      final v = AdFormValues()
        ..priceType = 'free'
        ..price = '500'
        ..pricePer = 'month';
      final free = validateAd(v, fields, limits, publish: false);
      expect(free.errors.containsKey('price'), isFalse);
      expect(free.body['price'], isNull);
      expect(free.body['pricePer'], 'total');
      expect(free.body.containsKey('sellerKind'), isFalse, reason: 'left out: the API uses the account type');
      v
        ..priceType = 'fixed'
        ..price = '1.5';
      expect(validateAd(v, fields, limits, publish: false).errors['price'], 'Use whole amounts.');
      v.price = '1,20,000';
      expect(validateAd(v, fields, limits, publish: false).body['price'], 120000);
    });

    test('seller buttons come from the API, in its order', () {
      final a = SellerAd.fromJson({
        ..._ad(status: 'active'),
        'steps': ['renew', 'edit', 'sold', 'pause', 'delete'],
      });
      expect(a.steps, ['renew', 'edit', 'sold', 'pause', 'delete']);
      expect(SellerAd.fromJson({..._ad(status: 'active')}..remove('steps')).steps, isEmpty);
    });
  });

  group('post an ad', () {
    testWidgets('vertical, then the category tree, then that category\'s fields, checked before moving on', (tester) async {
      _tall(tester);
      final c = await _signedIn(_formApi());
      await tester.pumpWidget(_app(c, '/post'));
      await tester.pumpAndSettle();

      expect(find.text('What are you posting?'), findsOneWidget);
      expect(find.text('Property'), findsNothing, reason: 'a vertical without categories takes no ads');
      // a parent opens its children; only a leaf moves on
      await _tap(tester, find.text('Cars'));
      await _tap(tester, find.text('All cars'));
      expect(find.text('SUV'), findsOneWidget);
      await _tap(tester, find.text('Mobiles & tablets'));
      await _tap(tester, find.text('Mobile phones'));

      expect(find.text('Describe what you are selling'), findsOneWidget);
      expect(find.text('Brand *'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Storage (GB)'), findsOneWidget);

      await _tap(tester, find.text('Continue'));
      expect(find.text('Describe what you are selling'), findsOneWidget, reason: 'stays on the step');
      expect(find.text('The ad title needs at least ${settingsJson['listings.title_min']} characters.'), findsOneWidget);
      expect(find.text('Pick Brand.'), findsOneWidget);
      await tester.enterText(find.widgetWithText(TextFormField, 'Storage (GB)'), '4096');
      await _tap(tester, find.text('Continue'));
      expect(find.text('Storage can be at most 2048 GB.'), findsOneWidget);
    });

    testWidgets('photos: the limit, type and size from settings; upload progress, cover, reorder and remove', (tester) async {
      _tall(tester);
      final media = _Media();
      var picks = [_file('front.jpg'), _file('back.png'), _file('scan.pdf'), _file('huge.jpg', size: 6 * 1024 * 1024)];
      final c = await _signedIn({
        ..._formApi(),
        ...media.routes,
        '/v1/settings/public': (_) => ok({...settingsJson, 'listings.photos_max': 4}),
      }, pick: () => picks);
      await tester.pumpWidget(_app(c, '/post?vertical=mobiles'));
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Mobile phones'));
      await tester.enterText(find.widgetWithText(TextField, 'Ad title *'), _title);
      await _tap(tester, find.text('Apple'));
      await tester.enterText(find.widgetWithText(TextField, 'Description *'), _description);
      await _tap(tester, find.text('Continue'));

      expect(_addPhotos, findsOneWidget);
      expect(find.text('0/4 added'), findsOneWidget);
      // nothing picked yet: publishing needs photos_min
      await _tap(tester, find.text('Continue'));
      expect(find.text('Add at least 1 photo.'), findsOneWidget);

      await tester.tap(_addPhotos);
      await tester.pump();
      await tester.pump();
      expect(find.byType(LinearProgressIndicator), findsWidgets, reason: 'each photo shows its own progress');
      await tester.pumpAndSettle();
      expect(media.completed, ['m1', 'm2'], reason: 'the PDF and the 6 MB photo never upload');
      expect(find.textContaining('huge.jpg: a photo can be at most 5 MB.'), findsOneWidget);
      expect(find.text('Cover'), findsOneWidget);
      expect(find.text('2/4 added'), findsOneWidget);

      // more than the room left: only what fits is taken
      picks = [_file('side.jpg'), _file('top.jpg'), _file('extra.jpg')];
      await _tap(tester, _addPhotos);
      expect(find.text('An ad takes up to 4 photos.'), findsOneWidget);
      expect(media.completed, ['m1', 'm2', 'm3', 'm4']);
      expect(_addPhotos, findsNothing, reason: 'full');

      await _tap(tester, find.byTooltip('Make photo 3 the cover'));
      expect(find.text('Set as the cover photo.'), findsOneWidget);
      await _tap(tester, find.byTooltip('Remove photo 2'));
      expect(find.text('3/4 added'), findsOneWidget);
    });

    testWidgets('sent for review: posts the cleaned body, says so, and reports post_created', (tester) async {
      _tall(tester);
      Map<String, dynamic>? sent;
      final events = _Events();
      final started = <Object?>[];
      final c = await _signedIn({
        ..._formApi(),
        ..._Media().routes,
        '/v1/events': events.handle,
        '/v1/me/started': (req) {
          started.add(jsonDecode(req.body));
          return ok({'ok': true});
        },
        '/v1/me/listings': (req) {
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          return _created(_ad());
        },
      }, pick: () => [_file('front.jpg')]);
      await tester.pumpWidget(_app(c, '/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      expect(started, [
        {'kind': 'post_ad'},
      ], reason: 'told once, past the first step, with nothing from the form');
      await _tap(tester, find.text('Publish ad'));

      expect(sent, {
        'categoryId': 10,
        'title': _title,
        'description': _description,
        'attributes': {'brand': 'apple'},
        'photoIds': ['m1'],
        'priceType': 'negotiable',
        'price': 45000,
        'pricePer': 'total',
        'cityId': 1,
        'localityId': null,
        'submit': true,
      });
      expect(find.text('Your ad is in review'), findsOneWidget);
      await c.read(trackerProvider).flush();
      expect(events.events.single, {
        'name': 'post_created',
        'props': {'subject': 'listing', 'id': 51, 'vertical': 'mobiles', 'category': 'mobile-phones', 'city': 'indore'},
      });
    });

    testWidgets('live at once: says it is live, with a way to the ad; a draft says so too', (tester) async {
      _tall(tester);
      var status = 'active';
      final c = await _signedIn({
        ..._formApi(),
        ..._Media().routes,
        '/v1/events': (_) => ok({'accepted': 1, 'rejected': 0}),
        '/v1/me/listings': (req) {
          expect((jsonDecode(req.body) as Map)['submit'], status != 'draft');
          return _created(_ad(status: status));
        },
      }, pick: () => [_file('front.jpg')]);
      await tester.pumpWidget(_app(c, '/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      await _tap(tester, find.text('Publish ad'));
      expect(find.text('Your ad is live'), findsOneWidget);
      expect(find.text('See your ad'), findsOneWidget);

      await _tap(tester, find.text('Post another ad'));
      status = 'draft';
      // the next ad starts in the same vertical
      await _fillToReview(tester, pickVertical: false);
      await _tap(tester, find.text('Save as draft'));
      expect(find.text('Saved as a draft'), findsOneWidget);
    });

    testWidgets('server fieldErrors land on their fields, on their step', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(),
        ..._Media().routes,
        '/v1/me/listings': (_) => apiError(
          400,
          'validation',
          'Check the form.',
          fieldErrors: {
            'title': ['Remove the phone number from the title.'],
            'attributes.brand': ['Pick one of the options for Brand.'],
          },
        ),
      }, pick: () => [_file('front.jpg')]);
      await tester.pumpWidget(_app(c, '/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      await _tap(tester, find.text('Publish ad'));

      expect(find.text('Describe what you are selling'), findsOneWidget, reason: 'back on the details step');
      expect(find.text('Remove the phone number from the title.'), findsOneWidget);
      expect(find.text('Pick one of the options for Brand.'), findsOneWidget);
      await tester.enterText(find.widgetWithText(TextField, 'Ad title *'), 'iPhone 13, 128 GB, with the box');
      await tester.pump();
      expect(find.text('Remove the phone number from the title.'), findsNothing);
    });

    testWidgets('the free-ad limit and a ban: the API message on the form, and a way to my ads', (tester) async {
      _tall(tester);
      var limit = true;
      final c = await _signedIn({
        ..._formApi(),
        ..._Media().routes,
        '/v1/me/listings': (req) => req.method == 'GET'
            ? ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0, 'statusCounts': <String, int>{}})
            : limit
            ? apiError(409, 'limit_reached', 'You can post 1 free mobiles & tablets ad every 30 days.')
            : apiError(403, 'forbidden', 'Your account cannot post right now.'),
      }, pick: () => [_file('front.jpg')]);
      await tester.pumpWidget(_app(c, '/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);

      limit = false;
      await _tap(tester, find.text('Publish ad'));
      expect(find.text('Please check your ad'), findsOneWidget);
      expect(find.text('Your account cannot post right now.'), findsOneWidget);
      expect(find.text('Go to my ads'), findsNothing);

      limit = true;
      await _tap(tester, find.text('Publish ad'));
      expect(find.text('You have reached your free ad limit'), findsOneWidget);
      expect(find.text('You can post 1 free mobiles & tablets ad every 30 days.'), findsOneWidget);
      await _tap(tester, find.text('Go to my ads'));
      expect(find.text("You haven't posted an ad yet"), findsOneWidget);
    });

    testWidgets('edit: starts filled from the ad, keeps its photo and PATCHes the change', (tester) async {
      _tall(tester);
      Map<String, dynamic>? patched;
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/listings/51': (req) {
          if (req.method == 'PATCH') {
            patched = jsonDecode(req.body) as Map<String, dynamic>;
            return ok(_ad(status: 'pending_review', title: patched!['title'] as String));
          }
          return ok(_ad(status: 'active'));
        },
      });
      await tester.pumpWidget(_app(c, '/my-ads/51/edit'));
      await tester.pumpAndSettle();
      expect(find.text('Describe what you are selling'), findsOneWidget);
      expect(find.text('Mobile phones'), findsOneWidget, reason: 'the category trail from the tree');
      await tester.enterText(find.widgetWithText(TextField, 'Ad title *'), 'iPhone 13, 128 GB, with the box');
      await _tap(tester, find.text('Continue'));
      expect(find.text('Cover'), findsOneWidget);
      await _tap(tester, find.text('Continue'));
      await _tap(tester, find.text('Continue'));
      expect(find.text('Publish ad'), findsNothing, reason: 'a live ad is saved in place');
      await _tap(tester, find.text('Save changes'));
      expect(patched!['title'], 'iPhone 13, 128 GB, with the box');
      expect(patched!['photoIds'], ['m-old']);
      expect(patched!['sellerKind'], 'owner');
      expect(patched!.containsKey('submit'), isFalse);
      expect(find.text('Your changes are in review'), findsOneWidget);
    });
  });

  group('my ads', () {
    testWidgets('tabs with counts, stats, the reject reason; delete and sold ask first, pause does not', (tester) async {
      _tall(tester);
      final calls = <String>[];
      var rows = [_ad(id: 51, status: 'active'), _ad(id: 52, status: 'rejected', title: 'Samsung S21 for parts', reject: 'poor_photos')];
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/listings': (req) {
          calls.add('list ${req.url.queryParameters['status']}');
          return ok(
            rows,
            meta: {
              'page': 1,
              'size': 20,
              'total': rows.length,
              'statusCounts': {'active': 1, 'rejected': 1},
            },
          );
        },
        '/v1/me/listings/51': (req) {
          calls.add('${req.method} 51');
          rows = rows.where((r) => r['id'] != 51).toList();
          return ok({'id': 51, 'deleted': true});
        },
        for (final a in ['sold', 'pause'])
          '/v1/me/listings/51/$a': (req) {
            calls.add('${req.method} 51/$a ${req.body}');
            return ok(_ad(status: a == 'sold' ? 'sold' : 'paused'));
          },
      });
      await tester.pumpWidget(_app(c, '/my-ads'));
      await tester.pumpAndSettle();

      expect(find.text('All 2'), findsOneWidget);
      expect(find.text('Active 1'), findsOneWidget);
      expect(find.text('Rejected 1'), findsOneWidget);
      expect(find.text('Draft 0'), findsNothing, reason: 'shown only with ads');
      expect(find.text('120 views'), findsOneWidget, reason: 'stats only on ads buyers can see');
      expect(find.text('4 chats'), findsOneWidget);
      expect(find.text('Poor or stock photos. Use your own photos. Fix it and publish again.'), findsOneWidget);

      await _tap(tester, find.text('Hide for now'));
      expect(calls, contains('POST 51/pause {}'));
      expect(find.text('Hidden. Only you can see it.'), findsOneWidget);

      // sold: asks where it went, sends the answer
      await _tap(tester, find.text('Mark as sold'));
      expect(find.text('Mark as sold?'), findsOneWidget);
      await _tap(tester, find.text('Cancel'));
      expect(calls.where((x) => x.contains('/sold')), isEmpty);
      await _tap(tester, find.text('Mark as sold'));
      await _tap(tester, find.text('Somewhere else'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Mark as sold'));
      expect(calls, contains('POST 51/sold {"soldWhere":"elsewhere"}'));

      // delete: cancelled, then confirmed
      await _tap(tester, find.text('Delete').first);
      expect(find.text('Delete this ad?'), findsOneWidget);
      await _tap(tester, find.text('Keep it'));
      expect(calls.where((x) => x.startsWith('DELETE')), isEmpty);
      await _tap(tester, find.text('Delete').first);
      await _tap(tester, find.text('Delete ad'));
      expect(calls, contains('DELETE 51'));
      expect(find.text('Deleted.'), findsOneWidget);
      expect(find.text(_title), findsNothing, reason: 'the list loaded again');

      await _tap(tester, find.text('Rejected 1'));
      expect(calls.last, 'list rejected');
    });

    testWidgets('a rent ad says rented; publishing an unfinished draft names what is missing', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/listings': (_) => ok(
          [_ad(id: 51, status: 'active', per: 'month'), _ad(id: 53, status: 'draft')],
          meta: {
            'page': 1,
            'size': 20,
            'total': 2,
            'statusCounts': {'active': 1, 'draft': 1},
          },
        ),
        '/v1/me/listings/53/submit': (_) => apiError(
          400,
          'validation',
          'Check the form.',
          fieldErrors: {
            'photoIds': ['Add at least 1 photo.'],
          },
        ),
      });
      await tester.pumpWidget(_app(c, '/my-ads'));
      await tester.pumpAndSettle();
      expect(find.text('Mark as rented'), findsOneWidget);
      await _tap(tester, find.text('Publish'));
      expect(find.text('Add at least 1 photo. Edit the ad to fix it.'), findsOneWidget);
    });
  });

  group('saved', () {
    Map<String, dynamic> job(int id) => {
      'id': id,
      'slug': 'react-developer-$id',
      'title': 'React Developer $id',
      'description': 'Build things',
      'company': {'name': 'Nimbus'},
      'category': {'slug': 'it-software'},
      'city': {'slug': 'chennai', 'name': 'Chennai'},
      'applyOpen': true,
    };

    testWidgets('saved ads and saved jobs, each with unsave', (tester) async {
      _tall(tester);
      final calls = <String>[];
      var ads = [_ad(id: 51, status: 'active')];
      var jobs = [job(21)];
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/saved-listings': (_) => ok(ads, meta: {'page': 1, 'size': 20, 'total': ads.length}),
        '/v1/me/saved-listings/51': (req) {
          calls.add('${req.method} ad 51');
          ads = [];
          return ok({'listingId': 51, 'saved': false});
        },
        '/v1/me/saved-jobs': (_) => ok(jobs, meta: {'page': 1, 'size': 20, 'total': jobs.length}),
        '/v1/me/saved-jobs/21': (req) {
          calls.add('${req.method} job 21');
          jobs = [];
          return ok({'jobId': 21, 'saved': false});
        },
      });
      await tester.pumpWidget(_app(c, '/saved'));
      await tester.pumpAndSettle();
      expect(find.text('1 saved ad'), findsOneWidget);
      expect(find.text(_title), findsOneWidget);
      await _tap(tester, find.byTooltip('Remove $_title from saved'));
      expect(calls, ['DELETE ad 51']);
      expect(find.text('No saved ads yet'), findsOneWidget);

      await _tap(tester, find.text('Jobs'));
      expect(find.text('React Developer 21'), findsOneWidget);
      await _tap(tester, find.byTooltip('Remove React Developer 21 from saved'));
      expect(calls.last, 'DELETE job 21');
      expect(find.text('No saved jobs yet'), findsOneWidget);
    });

    testWidgets('non-seekers see saved ads only', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(accountType: 'buyer'),
        '/v1/me/saved-listings': (_) => ok(<Object>[], meta: {'page': 1, 'size': 20, 'total': 0}),
      });
      await tester.pumpWidget(_app(c, '/employee/saved-jobs'));
      await tester.pumpAndSettle();
      expect(find.text('Jobs'), findsNothing);
      expect(find.text('No saved ads yet'), findsOneWidget);
    });

    testWidgets('job detail: save reports the save event, unsave does not', (tester) async {
      _tall(tester);
      final events = _Events();
      final calls = <String>[];
      final c = await _signedIn({
        ..._formApi(),
        '/v1/events': events.handle,
        '/v1/jobs/react-developer-21': (_) => ok(job(21)),
        '/v1/me/job-state': (_) => ok({'saved': <int>[], 'applied': <String, String>{}}),
        '/v1/me/saved-jobs/21': (req) {
          calls.add(req.method);
          return ok({'jobId': 21, 'saved': req.method == 'PUT'});
        },
      });
      await tester.pumpWidget(_app(c, '/jobs/react-developer-21'));
      await tester.pumpAndSettle();
      await _tap(tester, find.byTooltip('Save job'));
      expect(find.text('Job saved'), findsOneWidget);
      await _tap(tester, find.byTooltip('Remove from saved'));
      expect(calls, ['PUT', 'DELETE']);
      await c.read(trackerProvider).flush();
      expect(events.events.where((e) => e['name'] == 'save').toList(), [
        {
          'name': 'save',
          'props': {'subject': 'job', 'id': 21, 'vertical': 'jobs', 'category': 'it-software', 'city': 'chennai'},
        },
      ]);
    });

    testWidgets('job detail: an applied job shows its stage instead of Apply now', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(),
        '/v1/jobs/react-developer-21': (_) => ok(job(21)),
        '/v1/me/job-state': (_) => ok({
          'saved': <int>[],
          'applied': {'21': 'shortlisted'},
        }),
      });
      await tester.pumpWidget(_app(c, '/jobs/react-developer-21'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Stage: '), findsOneWidget);
      expect(find.text('Apply now'), findsNothing);
    });

    testWidgets('job detail: a guest is sent to sign in to save', (tester) async {
      _tall(tester);
      final c = await testContainer(fakeApi({'/v1/jobs/react-developer-21': (_) => ok(job(21))}));
      await tester.pumpWidget(_app(c, '/jobs/react-developer-21'));
      await tester.pumpAndSettle();
      await _tap(tester, find.byTooltip('Save job'));
      expect(find.text('Login from /jobs/react-developer-21'), findsOneWidget);
    });
  });
}
