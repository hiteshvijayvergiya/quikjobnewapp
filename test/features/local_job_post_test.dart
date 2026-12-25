import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/core/validation/attributes.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/local_jobs/local_job_form_rules.dart';
import 'package:quikjob/features/local_jobs/local_job_form_screen.dart';
import 'package:quikjob/features/local_jobs/my_local_jobs_repository.dart';
import 'package:quikjob/features/local_jobs/my_local_jobs_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

/// The driver category's own fields, as GET /v1/catalog/categories/:id serves them.
final _fields = [
  {
    'key': 'experience',
    'label': 'Experience',
    'type': 'select',
    'options': [
      {'value': 'fresher', 'label': 'Fresher'},
      {'value': 'one_three', 'label': '1-3 years'},
    ],
    'required': true,
    'min': null,
    'max': null,
    'unit': null,
    'hint': null,
    'active': true,
  },
  {
    'key': 'licence_years',
    'label': 'Licence held',
    'type': 'number',
    'options': <Object>[],
    'required': true,
    'min': 1,
    'max': 30,
    'unit': 'years',
    'hint': null,
    'active': true,
  },
  {
    'key': 'own_vehicle',
    'label': 'Own vehicle',
    'type': 'bool',
    'options': <Object>[],
    'required': false,
    'min': null,
    'max': null,
    'unit': null,
    'hint': null,
    'active': true,
  },
  {
    'key': 'retired',
    'label': 'Old field',
    'type': 'text',
    'options': <Object>[],
    'required': true,
    'min': null,
    'max': null,
    'unit': null,
    'hint': null,
    'active': false,
  },
];

Map<String, dynamic> _job({
  int id = 41,
  String status = 'pending_review',
  String title = 'Driver needed for school van',
  int interests = 0,
  List<String>? steps,
}) => {
  'id': id,
  'slug': 'driver-needed-indore-$id',
  'title': title,
  'postType': 'hiring',
  'status': status,
  'category': {'id': 2, 'slug': 'driver', 'name': 'Driver', 'icon': 'car'},
  'city': {'id': 1, 'slug': 'indore', 'name': 'Indore'},
  'locality': null,
  'pay': {'min': 12000, 'max': null, 'period': 'month', 'currency': 'INR'},
  'vacancies': 1,
  'shifts': <String>[],
  'urgent': false,
  'startsOn': null,
  'posterName': 'Ravi Kumar',
  'verifiedPoster': true,
  'highlights': <Object>[],
  'publishedAt': null,
  'distanceKm': null,
  'description': 'Morning and afternoon school runs.',
  'attributes': {'experience': 'fresher', 'licence_years': 4},
  'details': <Object>[],
  'expiresAt': null,
  'closedAt': null,
  'viewsCount': 5,
  'contactsCount': 2,
  'interestsCount': interests,
  'savesCount': 1,
  'categoryId': 2,
  'cityId': 1,
  'localityId': null,
  'rejectReason': null,
  'statusNote': null,
  'renewCount': 0,
  'canRenew': false,
  // what the API sends for each status (posterSteps in @qj/shared)
  'steps':
      steps ??
      const {
        'draft': ['edit', 'submit', 'delete'],
        'rejected': ['edit', 'submit', 'delete'],
        'pending_review': ['edit', 'delete'],
        'active': ['edit', 'close', 'delete'],
        'expired': ['edit', 'delete'],
      }[status] ??
      const ['delete'],
  'createdAt': '2026-12-18T10:00:00Z',
};

http.Response _created(Object data) => http.Response(jsonEncode({'data': data}), 201, headers: {'content-type': 'application/json'});

/// The routes the form reads, plus the screen's own.
Map<String, http.Response Function(http.Request)> _formApi({String? phone = '9876543210'}) => {
  '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar', 'phone': ?phone}),
  '/v1/catalog/categories': (req) {
    expect(req.url.queryParameters['vertical'], 'local_jobs');
    return ok([
      {
        'id': 2,
        'slug': 'driver',
        'name': 'Driver',
        'names': {'hi': 'ड्राइवर'},
        'icon': 'car',
        'children': <Object>[],
      },
      {'id': 3, 'slug': 'cook', 'name': 'Cook', 'names': <String, String>{}, 'icon': 'chef', 'children': <Object>[]},
    ]);
  },
  '/v1/catalog/categories/2': (_) => ok({
    'category': {'id': 2},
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

class _Events {
  final events = <Map<String, dynamic>>[];
  http.Response handle(http.Request req) {
    events.addAll([for (final e in (jsonDecode(req.body) as Map)['events'] as List) e as Map<String, dynamic>]);
    return ok({'accepted': 1, 'rejected': 0});
  }
}

Future<ProviderContainer> _signedIn(Map<String, http.Response Function(http.Request)> routes) async {
  final c = await testContainer(fakeApi(routes), token: 't1');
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
        GoRoute(path: '/local-jobs/post', builder: (_, _) => const LocalJobFormScreen()),
        GoRoute(
          path: '/local-jobs/my',
          builder: (_, s) => MyLocalJobsScreen(status: s.uri.queryParameters['status']),
        ),
        GoRoute(
          path: '/local-jobs/my/:id/edit',
          builder: (_, s) => LocalJobFormScreen(editId: int.parse(s.pathParameters['id']!)),
        ),
        GoRoute(
          path: '/local-jobs/post/:slug',
          builder: (_, s) => Scaffold(body: Text('Post ${s.pathParameters['slug']}')),
        ),
      ],
    ),
  ),
);

/// A tall screen, so every field of a step is built without scrolling.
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

/// Kind of work → details (filled) → pay and place → the check step.
Future<void> _fillToReview(WidgetTester tester) async {
  await _tap(tester, find.text('Driver'));
  await _tap(tester, find.text('Continue'));
  await tester.enterText(find.widgetWithText(TextField, 'Job title *'), 'Driver needed for school van');
  await _tap(tester, find.text('Fresher'));
  await tester.enterText(find.widgetWithText(TextFormField, 'Licence held (years) *'), '4');
  await tester.enterText(find.widgetWithText(TextField, 'Description *'), 'Morning and afternoon school runs.');
  await _tap(tester, find.text('Continue'));
  await tester.enterText(find.widgetWithText(TextField, 'From'), '12,000');
  await _tap(tester, find.text('Type your city'));
  await _tap(tester, find.text('Indore'));
  await _tap(tester, find.text('Continue'));
  expect(find.text('Check your post'), findsOneWidget);
}

void main() {
  group('rules mirror the shared schema', () {
    final fields = [for (final f in _fields) CategoryField.fromJson(f)].where((f) => f.active).toList();

    test('attributes: required, options, bounds with unit, yes/no, and unknown keys dropped', () {
      final empty = checkAttributes(fields, {});
      expect(empty.errors, {'attributes.experience': 'Pick Experience.', 'attributes.licence_years': 'Enter Licence held.'});

      final bad = checkAttributes(fields, {'experience': 'pilot', 'licence_years': '45', 'own_vehicle': 'maybe'});
      expect(bad.errors, {
        'attributes.experience': 'Pick one of the options for Experience.',
        'attributes.licence_years': 'Licence held can be at most 30 years.',
        'attributes.own_vehicle': 'Choose yes or no for Own vehicle.',
      });

      final good = checkAttributes(fields, {'experience': 'fresher', 'licence_years': '1,2', 'own_vehicle': 'true', 'other': 'x'});
      expect(good.errors, isEmpty);
      expect(good.values, {'experience': 'fresher', 'licence_years': 12, 'own_vehicle': true});
    });

    test('ranges, years, dates, text length and multiselect', () {
      CategoryField f(String type, {num? min, num? max, bool required = false}) => CategoryField(
        key: 'k',
        label: 'Field',
        type: type,
        required: required,
        min: min,
        max: max,
        options: const [FieldOption('a', 'A'), FieldOption('b', 'B')],
      );
      String? err(CategoryField field, Object? v) => checkAttributes([field], {'k': v}, now: DateTime(2026, 12, 19)).errors['attributes.k'];
      expect(err(f('range'), {'min': '9', 'max': '3'}), 'In Field, "from" cannot be more than "to".');
      expect(err(f('range', required: true), {'min': '', 'max': ''}), 'Enter Field.');
      expect(err(f('year'), '2030'), 'Field can be at most 2027.');
      expect(err(f('year'), '20'), 'Enter Field as a year, like 2026.');
      expect(err(f('date'), '2026-02-30'), 'Enter Field as a date.');
      // a date field's min and max count days from today
      expect(err(f('date', min: 0), '2026-12-18'), startsWith('Field can be '));
      expect(err(f('date', min: 0), '2026-12-19'), isNull);
      expect(err(f('date', max: 30), '2027-01-19'), startsWith('Field can be '));
      expect(err(f('text', min: 3), 'ab'), 'Field needs at least 3 characters.');
      expect(err(f('multiselect'), ['a', 'z']), 'Pick only listed options for Field.');
      expect(
        checkAttributes(
          [f('multiselect')],
          {
            'k': ['a', 'a'],
          },
        ).values,
        {
          'k': ['a'],
        },
      );
    });

    test('limits come from settings, and a draft may skip required fields', () {
      final limits = LocalJobLimits.of(
        const PublicSettings({'local_jobs.title_min': 12, 'local_jobs.description_min': 40, 'local_jobs.vacancies_max': 3}),
      );
      final v = LocalJobFormValues()
        ..categoryId = 2
        ..title = 'Driver'
        ..description = 'Short'
        ..posterName = 'R'
        ..vacancies = '4'
        ..payMin = ''
        ..payMax = '500';
      final draft = validateLocalJob(v, fields, limits, send: false);
      expect(draft.errors, {
        'title': 'The title needs at least 12 characters.',
        'description': 'Write at least 40 characters.',
        'posterName': 'The employer or shop name needs at least 2 characters.',
        'vacancies': 'Use at most 3 openings.',
        'payMin': 'Enter the lowest pay too, or leave both empty.',
        'cityId': 'Pick a city from the list.',
      });
      final send = validateLocalJob(v, fields, limits, send: true);
      expect(send.errors.keys, containsAll(['attributes.experience', 'attributes.licence_years']));
      v
        ..payMin = '900'
        ..payMax = '1.5';
      expect(validateLocalJob(v, fields, limits, send: false).errors['payMax'], 'Use whole amounts.');
    });

    test('poster buttons come from the API, in its order', () {
      final j = MyLocalJob.fromJson({
        ..._job(status: 'closed'),
        'steps': ['renew', 'delete'],
      });
      expect(j.steps, ['renew', 'delete']);
      expect(MyLocalJob.fromJson({..._job(status: 'active')}..remove('steps')).steps, isEmpty);
    });
  });

  group('post form', () {
    testWidgets('draws the category fields from the API and checks them before moving on', (tester) async {
      _tall(tester);
      final c = await _signedIn(_formApi());
      await tester.pumpWidget(_app(c, '/local-jobs/post'));
      await tester.pumpAndSettle();

      expect(find.text('What kind of work?'), findsOneWidget);
      expect(find.text('ड्राइवर'), findsOneWidget);
      await _tap(tester, find.text('Driver'));
      await _tap(tester, find.text('Continue'));

      // the category's own fields, in its order; inactive ones are not shown
      expect(find.text('Experience *'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Licence held (years) *'), findsOneWidget);
      expect(find.text('Own vehicle'), findsOneWidget);
      expect(find.text('Old field *'), findsNothing);
      // the poster name starts as the account's name
      expect(find.widgetWithText(TextField, 'Ravi Kumar'), findsOneWidget);

      await _tap(tester, find.text('Continue'));
      expect(find.text('Describe the work'), findsOneWidget, reason: 'stays on the step');
      expect(find.text('Enter the title.'), findsNothing, reason: 'min is from settings, so the message names it');
      expect(find.text('The title needs at least ${settingsJson['local_jobs.title_min']} characters.'), findsOneWidget);
      expect(find.text('Pick Experience.'), findsOneWidget);
      expect(find.text('Enter Licence held.'), findsOneWidget);
      expect(find.text('Write at least ${settingsJson['local_jobs.description_min']} characters.'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Licence held (years) *'), '45');
      await _tap(tester, find.text('Continue'));
      expect(find.text('Licence held can be at most 30 years.'), findsOneWidget);
      expect(find.text('Pick Experience.'), findsOneWidget);
    });

    testWidgets('sent for review: posts the cleaned body, says so, and reports post_created', (tester) async {
      _tall(tester);
      final started = <Object?>[];
      Map<String, dynamic>? sent;
      final events = _Events();
      final c = await _signedIn({
        ..._formApi(),
        '/v1/events': events.handle,
        '/v1/me/started': (req) {
          started.add(jsonDecode(req.body));
          return ok({'ok': true});
        },
        '/v1/me/local-jobs': (req) {
          sent = jsonDecode(req.body) as Map<String, dynamic>;
          return _created(_job());
        },
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      expect(started, [
        {'kind': 'post_local_job'},
      ]);
      // the free-post rule from settings, before sending
      expect(
        find.textContaining(
          'You can post ${settingsJson['local_jobs.free_posts']} jobs free every ${settingsJson['local_jobs.free_posts_days']} days.',
        ),
        findsOneWidget,
      );

      await _tap(tester, find.text('Post job'));
      expect(sent, {
        'postType': 'hiring',
        'categoryId': 2,
        'title': 'Driver needed for school van',
        'description': 'Morning and afternoon school runs.',
        'posterName': 'Ravi Kumar',
        'attributes': {'experience': 'fresher', 'licence_years': 4},
        'vacancies': 1,
        'shifts': <String>[],
        'urgent': false,
        'startsOn': null,
        'payPeriod': 'month',
        'payMin': 12000,
        'payMax': null,
        'cityId': 1,
        'localityId': null,
        'submit': true,
      });
      expect(find.text('Job sent for review'), findsOneWidget);
      expect(find.text('See posts in review'), findsOneWidget);

      await c.read(trackerProvider).flush();
      expect(events.events.single, {
        'name': 'post_created',
        'props': {'subject': 'local_job', 'id': 41, 'vertical': 'local_jobs', 'category': 'driver', 'city': 'indore'},
      });
    });

    testWidgets('live at once: says it is live', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(),
        '/v1/events': (_) => ok({'accepted': 1, 'rejected': 0}),
        '/v1/me/local-jobs': (_) => _created(_job(status: 'active')),
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      await _tap(tester, find.text('Post job'));
      expect(find.text('Your job is live'), findsOneWidget);
      expect(find.text('See your post'), findsOneWidget);
    });

    testWidgets('server fieldErrors land on their fields, on their step', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/local-jobs': (_) => apiError(
          400,
          'validation',
          'Check the form.',
          fieldErrors: {
            'title': ['Remove the phone number from the title.'],
            'attributes.licence_years': ['Licence held must be at least 1 years.'],
          },
        ),
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      await _tap(tester, find.text('Post job'));

      expect(find.text('Describe the work'), findsOneWidget, reason: 'back on the details step');
      expect(find.text('Remove the phone number from the title.'), findsOneWidget);
      expect(find.text('Licence held must be at least 1 years.'), findsOneWidget);
      // typing in a field clears its error
      await tester.enterText(find.widgetWithText(TextField, 'Job title *'), 'Driver needed for a school van');
      await tester.pump();
      expect(find.text('Remove the phone number from the title.'), findsNothing);
    });

    testWidgets('the free-post limit: the API message, and a way to my posts', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/local-jobs': (_) => apiError(409, 'limit_reached', 'You can post 5 free local jobs every 30 days.'),
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      await _tap(tester, find.text('Post job'));
      expect(find.text('You have used your free posts'), findsOneWidget);
      expect(find.text('You can post 5 free local jobs every 30 days.'), findsOneWidget);
      await _tap(tester, find.text('Go to my posts'));
      expect(find.text('My local posts'), findsOneWidget);
    });

    testWidgets('a refusal with no field (banned, no number) shows the API message on the form', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        ..._formApi(phone: null),
        '/v1/me/local-jobs': (_) => apiError(403, 'forbidden', 'Your account cannot post right now.'),
      });
      await tester.pumpWidget(_app(c, '/local-jobs/post'));
      await tester.pumpAndSettle();
      await _fillToReview(tester);
      // no number on the account: said before sending, with the web's wording
      expect(find.text('Add a mobile number to your account first'), findsOneWidget);
      await _tap(tester, find.text('Post job'));
      expect(find.text('Please check your post'), findsOneWidget);
      expect(find.text('Your account cannot post right now.'), findsOneWidget);
    });

    testWidgets('edit: starts filled from the post and PATCHes the change', (tester) async {
      _tall(tester);
      Map<String, dynamic>? patched;
      final c = await _signedIn({
        ..._formApi(),
        '/v1/me/local-jobs/41': (req) {
          if (req.method == 'PATCH') {
            patched = jsonDecode(req.body) as Map<String, dynamic>;
            return ok({..._job(status: 'pending_review'), 'title': patched!['title']});
          }
          return ok(_job(status: 'active'));
        },
      });
      await tester.pumpWidget(_app(c, '/local-jobs/my/41/edit'));
      await tester.pumpAndSettle();
      expect(find.text('Describe the work'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Driver needed for school van'), findsOneWidget);
      await tester.enterText(find.widgetWithText(TextField, 'Job title *'), 'Driver needed for a school van');
      await _tap(tester, find.text('Continue'));
      await _tap(tester, find.text('Continue'));
      await _tap(tester, find.text('Save changes'));
      expect(patched!['title'], 'Driver needed for a school van');
      expect(patched!['attributes'], {'experience': 'fresher', 'licence_years': 4});
      expect(patched!.containsKey('submit'), isFalse);
      expect(find.text('Your changes are in review'), findsOneWidget);
    });
  });

  group('my local jobs', () {
    testWidgets('tabs from statusCounts; delete and close ask first, renew does not', (tester) async {
      _tall(tester);
      final calls = <String>[];
      var rows = [
        _job(id: 41, status: 'active', interests: 2),
        _job(id: 42, status: 'expired', title: 'Cook for a family', steps: ['renew', 'edit', 'delete']),
      ];
      final c = await _signedIn({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/local-jobs': (req) {
          calls.add('list ${req.url.queryParameters['status']}');
          return ok(
            rows,
            meta: {
              'page': 1,
              'size': 10,
              'total': rows.length,
              'statusCounts': {'active': 1, 'expired': 1},
            },
          );
        },
        '/v1/me/local-jobs/41': (req) {
          calls.add('${req.method} 41');
          rows = rows.where((r) => r['id'] != 41).toList();
          return ok({'id': 41, 'deleted': true});
        },
        '/v1/me/local-jobs/42/renew': (req) {
          calls.add('${req.method} 42/renew');
          return ok(_job(id: 42, status: 'active'));
        },
      });
      await tester.pumpWidget(_app(c, '/local-jobs/my'));
      await tester.pumpAndSettle();

      expect(find.text('All 2'), findsOneWidget);
      expect(find.text('Active 1'), findsOneWidget);
      expect(find.text('In review 0'), findsOneWidget);
      expect(find.text('Draft 0'), findsNothing, reason: 'shown only with posts');
      expect(find.text('5 views'), findsNWidgets(2));
      expect(find.text('See 2 interested people and their numbers'), findsOneWidget);

      // delete: cancelled, then confirmed
      await _tap(tester, find.text('Delete').first);
      expect(find.text('Delete this post?'), findsOneWidget);
      await _tap(tester, find.text('Keep it'));
      expect(calls.where((x) => x.startsWith('DELETE')), isEmpty);
      await _tap(tester, find.text('Delete').first);
      await _tap(tester, find.text('Delete post'));
      expect(calls, contains('DELETE 41'));
      expect(find.text('Deleted.'), findsOneWidget);
      expect(find.text('Driver needed for school van'), findsNothing, reason: 'the list loaded again');

      // the expired post's renew needs no confirmation (the row data says it can renew)
      await _tap(tester, find.text('Renew free'));
      expect(calls, contains('POST 42/renew'));

      await _tap(tester, find.text('Active 1'));
      expect(calls.last, 'list active');
    });

    testWidgets('mark as filled asks first, then closes', (tester) async {
      _tall(tester);
      var closed = 0;
      final c = await _signedIn({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/local-jobs': (_) => ok(
          [_job(status: 'active')],
          meta: {
            'page': 1,
            'size': 10,
            'total': 1,
            'statusCounts': {'active': 1},
          },
        ),
        '/v1/me/local-jobs/41/close': (_) {
          closed++;
          return ok(_job(status: 'closed'));
        },
      });
      await tester.pumpWidget(_app(c, '/local-jobs/my'));
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Mark as filled'));
      expect(find.text('Mark this job as filled?'), findsOneWidget);
      await _tap(tester, find.text('Not yet'));
      expect(closed, 0);
      await _tap(tester, find.text('Mark as filled'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Mark as filled'));
      expect(closed, 1);
      expect(find.text('Closed. Workers see it is filled.'), findsOneWidget);
    });

    testWidgets('sending an unfinished draft names what is missing', (tester) async {
      _tall(tester);
      final c = await _signedIn({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/me/local-jobs': (_) => ok(
          [_job(status: 'draft')],
          meta: {
            'page': 1,
            'size': 10,
            'total': 1,
            'statusCounts': {'draft': 1},
          },
        ),
        '/v1/me/local-jobs/41/submit': (_) => apiError(
          400,
          'validation',
          'Check the form.',
          fieldErrors: {
            'attributes.experience': ['Pick Experience.'],
          },
        ),
      });
      await tester.pumpWidget(_app(c, '/local-jobs/my'));
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Send for review'));
      expect(find.text('Pick Experience. Edit the post to fix it.'), findsOneWidget);
    });
  });
}
