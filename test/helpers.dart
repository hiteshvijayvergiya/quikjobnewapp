import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart' show WidgetTester, addTearDown;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quikjob/app/config.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/api/token_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The bundled copies double as the API's answers in tests.
final enumsJson = jsonDecode(File('assets/fallback/enums.json').readAsStringSync()) as Map<String, dynamic>;
final settingsJson = jsonDecode(File('assets/fallback/public_settings.json').readAsStringSync()) as Map<String, dynamic>;

http.Response ok(Object data, {Map<String, dynamic>? meta}) =>
    http.Response(jsonEncode({'data': data, 'meta': ?meta}), 200, headers: {'content-type': 'application/json; charset=utf-8'});

http.Response apiError(int status, String code, String message, {Map<String, List<String>>? fieldErrors}) => http.Response(
  jsonEncode({
    'error': {'code': code, 'message': message, 'fieldErrors': ?fieldErrors, 'requestId': 'test'},
  }),
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

/// Start-up answers every test needs; [routes] add the screen's own by path.
MockClientHandler fakeApi(Map<String, http.Response Function(http.Request req)> routes) => (req) async {
  final path = req.url.path;
  if (routes[path] case final handler?) return handler(req);
  if (path == '/v1/meta/enums') return ok(enumsJson);
  if (path == '/v1/settings/public') return ok(settingsJson);
  return apiError(404, 'not_found', 'Not found');
};

/// A container wired to a fake API, with start-up data already loaded.
Future<ProviderContainer> testContainer(
  MockClientHandler api, {
  Map<String, Object> prefs = const {},
  String? token,
  List<Override> overrides = const [],
  Locale autoLocale = const Locale('en'),
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final container = ProviderContainer(
    overrides: [
      prefsProvider.overrideWithValue(await SharedPreferences.getInstance()),
      tokenStoreProvider.overrideWithValue(MemoryTokenStore(token)),
      httpClientProvider.overrideWithValue(MockClient(api)),
      // the auto language depends on the machine's region and clock: pin it
      autoLocaleProvider.overrideWithValue(autoLocale),
      configProvider.overrideWithValue(AppConfig(apiBaseUrl: Uri.parse('http://api.test'), env: 'test', retries: 0)),
      ...overrides,
    ],
    retry: (_, _) => null,
  );
  await container.read(appDataProvider.future);
  return container;
}

/// Records what MainActivity's browser channel is asked to open, as "open URL" or "tab URL".
List<String> mockBrowser(WidgetTester tester) {
  final opened = <String>[];
  const channel = MethodChannel('quikjob/browser');
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    opened.add('${call.method} ${call.arguments}');
    return true;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  return opened;
}
