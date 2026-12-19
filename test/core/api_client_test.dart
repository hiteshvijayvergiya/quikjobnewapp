import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quikjob/core/api/api_client.dart';
import 'package:quikjob/core/api/api_error.dart';

http.Response json(Object body, int status) => http.Response(jsonEncode(body), status, headers: {'content-type': 'application/json; charset=utf-8'});

ApiClient client(MockClientHandler handler, {String? token, void Function()? onUnauth, List<String>? log}) => ApiClient(
  baseUrl: Uri.parse('http://api.test:4000'),
  readToken: () async => token,
  httpClient: MockClient(handler),
  onUnauthenticated: onUnauth,
  log: log?.add,
  retryDelay: Duration.zero,
);

void main() {
  group('envelope', () {
    test('returns data and meta of a list', () async {
      final api = client(
        (_) async => json({
          'data': [
            {'id': 1},
          ],
          'meta': {'page': 1, 'size': 20, 'total': 42},
        }, 200),
      );
      final res = await api.get('/v1/jobs');
      expect(res.list, hasLength(1));
      expect(res.total, 42);
    });

    test('turns the error envelope into ApiException with field errors and request id', () async {
      final api = client(
        (_) async => json({
          'error': {
            'code': 'validation',
            'message': 'Some fields need a fix',
            'fieldErrors': {
              'phone': ['Enter a valid mobile number, like 9876543210.'],
              '_form': ['Fix the form.'],
            },
            'requestId': 'req-1',
          },
        }, 422),
      );
      final e = await api.post('/v1/auth/signup', {}).then<ApiException?>((_) => null, onError: (Object e) => e as ApiException);
      expect(e!.code, ApiErrorCode.validation);
      expect(e.status, 422);
      expect(e.fieldError('phone'), 'Enter a valid mobile number, like 9876543210.');
      expect(e.formMessage, 'Fix the form.');
      expect(e.requestId, 'req-1');
    });

    test('maps every shared ErrorCode and treats unknown codes as internal', () {
      expect(ApiErrorCode.fromWire('not_found'), ApiErrorCode.notFound);
      expect(ApiErrorCode.fromWire('bad_state'), ApiErrorCode.badState);
      expect(ApiErrorCode.fromWire('rate_limited'), ApiErrorCode.rateLimited);
      expect(ApiErrorCode.fromWire('limit_reached'), ApiErrorCode.limitReached);
      expect(ApiErrorCode.fromWire('something_new'), ApiErrorCode.internal);
      // same set as shared/src/errors.ts
      expect(ApiErrorCode.values.map((c) => c.wire).toSet(), {
        'validation',
        'unauthenticated',
        'forbidden',
        'not_found',
        'conflict',
        'bad_state',
        'rate_limited',
        'limit_reached',
        'internal',
      });
    });

    test('a body that is not our envelope becomes a plain error by status', () async {
      final notFound = client((_) async => http.Response('<html>nope</html>', 404));
      await expectLater(notFound.get('/v1/x'), throwsA(isA<ApiException>().having((e) => e.code, 'code', ApiErrorCode.notFound)));
      final broken = client((_) async => http.Response('oops', 500));
      await expectLater(broken.get('/v1/x'), throwsA(isA<ApiException>().having((e) => e.code, 'code', ApiErrorCode.internal)));
    });
  });

  group('auth', () {
    test('sends the token as a Bearer header', () async {
      String? auth;
      final api = client((req) async {
        auth = req.headers['authorization'];
        return json({'data': <String, Object?>{}}, 200);
      }, token: 'secret-token');
      await api.get('/v1/auth/me');
      expect(auth, 'Bearer secret-token');
    });

    test('a 401 on a request with a token ends the session', () async {
      var ended = false;
      final api = client(
        (_) async => json({
          'error': {'code': 'unauthenticated', 'message': 'Sign in to continue'},
        }, 401),
        token: 't',
        onUnauth: () => ended = true,
      );
      await expectLater(api.get('/v1/auth/me'), throwsA(isA<ApiException>()));
      expect(ended, isTrue);
    });

    test('a 401 without a token (wrong password) does not', () async {
      var ended = false;
      final api = client(
        (_) async => json({
          'error': {'code': 'unauthenticated', 'message': 'Wrong'},
        }, 401),
        onUnauth: () => ended = true,
      );
      await expectLater(api.post('/v1/auth/login', {}), throwsA(isA<ApiException>()));
      expect(ended, isFalse);
    });
  });

  group('retry and network', () {
    test('retries a GET on 503 and then succeeds', () async {
      var calls = 0;
      final api = client((_) async => ++calls < 3 ? http.Response('', 503) : json({'data': 'ok'}, 200));
      expect((await api.get('/v1/jobs')).data, 'ok');
      expect(calls, 3);
    });

    test('never retries a POST', () async {
      var calls = 0;
      final api = client((_) async {
        calls++;
        return http.Response('', 503);
      });
      await expectLater(api.post('/v1/jobs/1/apply', {}), throwsA(isA<ApiException>()));
      expect(calls, 1);
    });

    test('no connection becomes a network ApiException after the retries', () async {
      var calls = 0;
      final api = client((_) async {
        calls++;
        throw const SocketException('down');
      });
      await expectLater(api.get('/v1/jobs'), throwsA(isA<ApiException>().having((e) => e.isNetwork, 'isNetwork', isTrue)));
      expect(calls, 3);
    });
  });

  test('joins list filters with commas and drops nulls', () {
    final api = client((_) async => json({}, 200));
    final uri = api.resolve('/v1/jobs', {
      'type': {'full_time', 'contract'},
      'city': null,
      'page': 2,
    });
    expect(uri.queryParameters, {'type': 'full_time,contract', 'page': '2'});
  });

  test('logs method, path, status and time, never the token or query', () async {
    final log = <String>[];
    final api = client((_) async => json({'data': <String, Object?>{}}, 200), token: 'secret-token', log: log);
    await api.get('/v1/jobs', query: {'q': 'private search'});
    expect(log.single, startsWith('GET /v1/jobs -> 200'));
    expect(log.join(), isNot(contains('secret-token')));
    expect(log.join(), isNot(contains('private')));
  });

  test('uploads send the token only to our own API', () async {
    final seen = <String, String?>{};
    final api = client((req) async {
      seen[req.url.host] = req.headers['authorization'];
      return http.Response('', 200);
    }, token: 't');
    await api.putBytes('/v1/media/1/content', utf8.encode('x'), withAuth: true);
    await api.putBytes('https://bucket.example/abc', utf8.encode('x'), withAuth: true);
    expect(seen, {'api.test': 'Bearer t', 'bucket.example': null});
  });
}
