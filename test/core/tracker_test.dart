import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/analytics/tracker.dart';
import 'package:quikjob/features/ads/ads_repository.dart';
import 'package:quikjob/features/jobs/jobs_repository.dart';

import '../helpers.dart';

/// Captures every POST /v1/events body; [answer] decides the reply.
class _Events {
  final batches = <Map<String, dynamic>>[];
  final auth = <String?>[];
  http.Response Function() answer = () => ok({'accepted': 1, 'rejected': 0});

  http.Response handle(http.Request req) {
    batches.add(jsonDecode(req.body) as Map<String, dynamic>);
    auth.add(req.headers['authorization']);
    return answer();
  }

  List<Map<String, dynamic>> get events => [
    for (final b in batches)
      for (final e in b['events'] as List) e as Map<String, dynamic>,
  ];
}

Map<String, dynamic> _listing({bool owner = false, bool preview = false}) => {
  'id': 12,
  'slug': 'swift-dzire-12',
  'title': 'Swift Dzire 2019',
  'vertical': 'cars',
  'category': {'id': 3, 'slug': 'used-cars', 'name': 'Used cars'},
  'city': {'id': 7, 'slug': 'indore', 'name': 'Indore'},
  'description': 'One owner',
  'viewer': {'isOwner': owner, 'preview': preview},
};

/// Reads a detail provider once, keeping it alive until the answer is in (it is autoDispose).
Future<T> _load<T>(ProviderContainer c, FutureProvider<T> p) async {
  final sub = c.listen(p, (_, _) {});
  final v = await c.read(p.future);
  sub.close();
  return v;
}

void main() {
  group('batches', () {
    test('sends up to analytics.batch_max events per upload, with a kept anonymous id and the token', () async {
      final api = _Events();
      final c = await testContainer(
        fakeApi({
          '/v1/events': api.handle,
          '/v1/settings/public': (_) => ok({...settingsJson, 'analytics.batch_max': 3}),
        }),
        token: 'tok',
      );
      final t = c.read(trackerProvider);
      for (var i = 1; i <= 7; i++) {
        t.view('listing_view', i, vertical: 'cars');
      }
      await t.flush();

      expect([for (final b in api.batches) (b['events'] as List).length], [3, 3, 1]);
      expect(api.events.map((e) => (e['props'] as Map)['id']), [1, 2, 3, 4, 5, 6, 7]);
      final ids = api.batches.map((b) => b['anonId']).toSet();
      expect(ids, hasLength(1));
      expect(ids.single, matches(RegExp(r'^[A-Za-z0-9_-]{8,64}$')));
      expect(c.read(prefsProvider).getString(Tracker.anonIdKey), ids.single);
      expect(api.batches.first['client'], 'android');
      expect(api.auth.toSet(), {'Bearer tok'});
      expect(t.pending, 0);
    });

    test('reuses the stored anonymous id and leaves out empty props', () async {
      final api = _Events();
      final c = await testContainer(fakeApi({'/v1/events': api.handle}), prefs: {Tracker.anonIdKey: 'kept-id-123'});
      final t = c.read(trackerProvider)..view('job_view', 4, vertical: 'jobs');
      await t.flush();
      expect(api.batches.single['anonId'], 'kept-id-123');
      expect(api.auth.single, isNull);
      expect(api.events.single, {
        'name': 'job_view',
        'props': {'id': 4, 'vertical': 'jobs'},
      });
    });

    test('offline: events wait for the next flush; a refused batch is dropped, silently', () async {
      final api = _Events();
      final c = await testContainer(fakeApi({'/v1/events': api.handle}));
      final t = c.read(trackerProvider)..view('listing_view', 1);
      api.answer = () => throw http.ClientException('offline');
      await t.flush();
      expect(t.pending, 1);

      api.answer = () => apiError(429, 'rate_limited', 'Too many uploads from this network. Try again later.');
      await t.flush();
      expect(t.pending, 0);
    });

    test('search: only with typed words, with its filters and the result count', () async {
      final api = _Events();
      final c = await testContainer(fakeApi({'/v1/events': api.handle}));
      final t = c.read(trackerProvider)
        ..search('  ', vertical: 'jobs')
        ..search(' React developer ', vertical: 'jobs', city: 'indore', results: 42);
      await t.flush();
      expect(api.events.single, {
        'name': 'search',
        'props': {'q': 'React developer', 'vertical': 'jobs', 'city': 'indore', 'results': 42},
      });
    });

    test('list_view: a page of a list shown, with its place and card count, unknown parts left out', () async {
      final api = _Events();
      final c = await testContainer(fakeApi({'/v1/events': api.handle}));
      final t = c.read(trackerProvider)..listView(vertical: 'cars', city: 'indore', results: 20, page: 2);
      await t.flush();
      expect(api.events.single, {
        'name': 'list_view',
        'props': {'vertical': 'cars', 'city': 'indore', 'results': 20, 'page': 2},
      });
    });
  });

  group('detail views', () {
    test('an ad view carries id, vertical, category and city slugs', () async {
      final api = _Events();
      final c = await testContainer(fakeApi({'/v1/events': api.handle, '/v1/listings/swift-dzire-12': (_) => ok(_listing())}));
      await _load(c, adDetailProvider('swift-dzire-12'));
      await c.read(trackerProvider).flush();
      expect(api.events.single, {
        'name': 'listing_view',
        'props': {'id': 12, 'vertical': 'cars', 'category': 'used-cars', 'city': 'indore'},
      });
    });

    test('the owner and previews are not counted', () async {
      for (final (owner, preview) in [(true, false), (false, true)]) {
        final c = await testContainer(fakeApi({'/v1/listings/swift-dzire-12': (_) => ok(_listing(owner: owner, preview: preview))}));
        await _load(c, adDetailProvider('swift-dzire-12'));
        expect(c.read(trackerProvider).pending, 0, reason: 'owner $owner, preview $preview');
      }
    });

    test('a job view, skipped when the API marks the viewer as owner', () async {
      Map<String, dynamic> job({bool owner = false}) => {
        'id': 21,
        'slug': 'react-developer-21',
        'title': 'React Developer',
        'description': 'Build things',
        'company': {'name': 'Nimbus'},
        'category': {'slug': 'it-software'},
        'city': {'slug': 'chennai', 'name': 'Chennai'},
        if (owner) 'viewer': {'isOwner': true, 'preview': false},
      };
      final api = _Events();
      var owner = false;
      final c = await testContainer(fakeApi({'/v1/events': api.handle, '/v1/jobs/react-developer-21': (_) => ok(job(owner: owner))}));
      await _load(c, jobDetailProvider('react-developer-21'));
      await c.read(trackerProvider).flush();
      expect(api.events.single, {
        'name': 'job_view',
        'props': {'id': 21, 'vertical': 'jobs', 'category': 'it-software', 'city': 'chennai'},
      });

      owner = true;
      c.invalidate(jobDetailProvider('react-developer-21'));
      await _load(c, jobDetailProvider('react-developer-21'));
      expect(c.read(trackerProvider).pending, 0);
    });
  });
}
