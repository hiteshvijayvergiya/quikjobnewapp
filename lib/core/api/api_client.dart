import 'dart:async';
import 'dart:convert';
import 'dart:io' show SocketException, HttpException;
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../config/app_update.dart';
import 'api_error.dart';
import '../../l10n/l10n.dart';

/// A successful answer: the `data` of the envelope and, for lists, its `meta`.
class ApiResult {
  const ApiResult(this.data, [this.meta]);
  final Object? data;
  final Map<String, dynamic>? meta;

  Map<String, dynamic> get map => data as Map<String, dynamic>;
  List<dynamic> get list => data as List<dynamic>;

  /// Total rows for a paged list (meta.total), 0 when absent.
  int get total => (meta?['total'] as num?)?.toInt() ?? 0;
}

typedef TokenReader = Future<String?> Function();
typedef ApiLog = void Function(String line);

/// Talks to the v2 API the same way the web does: JSON in, `{data}` / `{error}` out,
/// with the session token as a Bearer header (clientKind android/ios get a token, not a cookie).
class ApiClient {
  ApiClient({
    required this.baseUrl,
    required this.readToken,
    http.Client? httpClient,
    this.timeout = const Duration(seconds: 15),
    this.retries = 2,
    this.onUnauthenticated,
    ApiLog? log,
    this.retryDelay = const Duration(milliseconds: 400),
    this.client,
  }) : _http = httpClient ?? http.Client(),
       _log = log ?? ((_) {});

  final Uri baseUrl;
  final TokenReader readToken;
  final Duration timeout;
  final int retries;
  final Duration retryDelay;

  /// android or ios, sent as x-qj-client: the API skips the website's robot check for the app.
  final String? client;

  /// Called when a request that carried a token comes back 401: the session ended on the server.
  final void Function()? onUnauthenticated;
  final http.Client _http;
  final ApiLog _log;

  Future<ApiResult> get(String path, {Map<String, Object?>? query}) => send('GET', path, query: query);
  Future<ApiResult> post(String path, [Object? body]) => send('POST', path, body: body ?? const <String, Object?>{});
  Future<ApiResult> put(String path, [Object? body]) => send('PUT', path, body: body);
  Future<ApiResult> patch(String path, Object? body) => send('PATCH', path, body: body);
  Future<ApiResult> delete(String path) => send('DELETE', path);

  /// One JSON request. Reads (and idempotent writes) are retried on network failures and 502-504;
  /// POST never is, so an apply or a sign-up cannot be sent twice.
  Future<ApiResult> send(String method, String path, {Map<String, Object?>? query, Object? body}) async {
    final uri = resolve(path, query);
    final headers = <String, String>{'accept': 'application/json', 'x-qj-client': ?client};
    // kept on the push token, so staff can remind people on an old app to update
    if (client != null && appVersion.isNotEmpty) headers['x-qj-app-version'] = appVersion;
    if (body != null) headers['content-type'] = 'application/json';
    final token = await readToken();
    if (token != null) headers['authorization'] = 'Bearer $token';
    final encoded = body == null ? null : jsonEncode(body);

    final res = await _withRetry(method, uri, () {
      final req = http.Request(method, uri)..headers.addAll(headers);
      if (encoded != null) req.body = encoded;
      return req;
    });
    return _parse(res, sentToken: token != null);
  }

  /// Sends raw bytes (an upload) to an API path or a bucket link. The token goes only to our own API.
  Future<void> putBytes(String urlOrPath, Uint8List bytes, {Map<String, String> headers = const {}, bool withAuth = false}) async {
    final uri = resolve(urlOrPath);
    final h = {...headers};
    String? token;
    if (withAuth && _isOwnApi(uri)) {
      token = await readToken();
      if (token != null) h['authorization'] = 'Bearer $token';
    }
    final res = await _withRetry(
      'PUT',
      uri,
      () => http.Request('PUT', uri)
        ..headers.addAll(h)
        ..bodyBytes = bytes,
    );
    if (res.statusCode >= 200 && res.statusCode < 300) return;
    // our API answers with the error envelope; a bucket answers with XML, so fall back to a plain message
    if (_isOwnApi(uri)) _parse(res, sentToken: token != null);
    throw ApiException(ApiErrorCode.internal, appL10n.apiUploadFailed, status: res.statusCode);
  }

  /// A private file (GET /v1/media/:id/download): the bytes, with the Bearer token. The API may answer with a
  /// redirect to a short-lived signed storage link; that link is fetched without the token, which is for our API only.
  Future<Uint8List> getBytes(String path) async {
    final uri = resolve(path);
    final token = await readToken();
    final res = await _withRetry('GET', uri, () {
      final req = http.Request('GET', uri)..followRedirects = false;
      if (token != null) req.headers['authorization'] = 'Bearer $token';
      return req;
    });
    final location = res.headers['location'];
    if (res.statusCode >= 300 && res.statusCode < 400 && location != null) {
      final to = uri.resolve(location);
      final file = await _withRetry('GET', to, () => http.Request('GET', to));
      if (file.statusCode >= 200 && file.statusCode < 300) return file.bodyBytes;
      throw ApiException(ApiErrorCode.internal, appL10n.apiFileLoadFailed, status: file.statusCode);
    }
    if (res.statusCode >= 200 && res.statusCode < 300) return res.bodyBytes;
    _parse(res, sentToken: token != null);
    throw ApiException(ApiErrorCode.internal, appL10n.apiFileLoadFailed, status: res.statusCode);
  }

  /// A path like /v1/jobs becomes a full URL on the API; full URLs (bucket links) pass through.
  Uri resolve(String path, [Map<String, Object?>? query]) {
    final base = path.startsWith('http://') || path.startsWith('https://') ? Uri.parse(path) : baseUrl.resolve(path);
    final q = <String, String>{...base.queryParameters};
    query?.forEach((k, v) {
      if (v == null) return;
      if (v is Iterable) {
        if (v.isNotEmpty) q[k] = v.join(','); // the API reads lists as a,b,c
      } else {
        q[k] = '$v';
      }
    });
    return q.isEmpty ? base : base.replace(queryParameters: q);
  }

  bool _isOwnApi(Uri uri) => uri.host == baseUrl.host && uri.port == baseUrl.port;

  Future<http.Response> _withRetry(String method, Uri uri, http.BaseRequest Function() build) async {
    final canRetry = method != 'POST' && method != 'PATCH';
    for (var attempt = 0; ; attempt++) {
      final started = DateTime.now();
      try {
        final streamed = await _http.send(build()).timeout(timeout);
        final res = await http.Response.fromStream(streamed).timeout(timeout);
        // path only: query strings can hold search text, and headers hold the token
        _log('$method ${uri.path} -> ${res.statusCode} (${DateTime.now().difference(started).inMilliseconds} ms)');
        if (canRetry && attempt < retries && const {502, 503, 504}.contains(res.statusCode)) {
          await Future<void>.delayed(retryDelay * (attempt + 1));
          continue;
        }
        return res;
      } on TimeoutException {
        _log('$method ${uri.path} -> timeout');
        if (canRetry && attempt < retries) continue;
        throw ApiException.network(appL10n.apiTimeout);
      } on Exception catch (e) {
        if (e is! SocketException && e is! HttpException && e is! http.ClientException) rethrow;
        _log('$method ${uri.path} -> network error');
        if (canRetry && attempt < retries) {
          await Future<void>.delayed(retryDelay * (attempt + 1));
          continue;
        }
        throw ApiException.network(appL10n.apiNoConnection);
      }
    }
  }

  ApiResult _parse(http.Response res, {required bool sentToken}) {
    final json = _decode(res.bodyBytes);
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (json is Map<String, dynamic> && json.containsKey('data')) {
        return ApiResult(json['data'], json['meta'] as Map<String, dynamic>?);
      }
      return ApiResult(json);
    }
    final err = json is Map<String, dynamic> ? json['error'] : null;
    final ApiException e;
    if (err is Map<String, dynamic> && err['message'] is String) {
      e = ApiException(
        ApiErrorCode.fromWire(err['code']),
        err['message'] as String,
        status: res.statusCode,
        fieldErrors: _fieldErrors(err['fieldErrors']),
        requestId: err['requestId'] as String?,
      );
    } else {
      e = ApiException(
        res.statusCode == 404 ? ApiErrorCode.notFound : ApiErrorCode.internal,
        res.statusCode == 404 ? appL10n.commonNotFound : appL10n.commonSomethingWrong,
        status: res.statusCode,
      );
    }
    if (e.requestId != null) _log('error ${e.code.wire} request ${e.requestId}');
    if (e.code == ApiErrorCode.unauthenticated && sentToken) onUnauthenticated?.call();
    throw e;
  }

  static Object? _decode(Uint8List bytes) {
    if (bytes.isEmpty) return null;
    try {
      return jsonDecode(utf8.decode(bytes));
    } on FormatException {
      return null;
    }
  }

  static Map<String, List<String>> _fieldErrors(Object? raw) {
    if (raw is! Map) return const {};
    return {
      for (final e in raw.entries)
        if (e.value is List) '${e.key}': [for (final m in e.value as List) '$m'],
    };
  }

  void close() => _http.close();
}
