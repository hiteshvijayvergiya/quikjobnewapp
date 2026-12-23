import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quikjob/app/config.dart';
import 'package:quikjob/core/api/api_client.dart';
import 'package:quikjob/core/config/cached_json.dart';
import 'package:quikjob/core/config/enums.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Bundle extends CachingAssetBundle {
  _Bundle(this.files);
  final Map<String, String> files;

  @override
  Future<ByteData> load(String key) async => ByteData.sublistView(Uint8List.fromList(utf8.encode(files[key]!)));
}

ApiClient _api(MockClientHandler h) =>
    ApiClient(baseUrl: Uri.parse('http://api.test'), readToken: () async => null, httpClient: MockClient(h), retries: 0);

void main() {
  test('a live build refuses an API address without https', () {
    AppConfig at(String url, String env) => AppConfig(apiBaseUrl: Uri.parse(url), env: env);
    expect(() => at('http://api.example.com', 'prod').checked(), throwsStateError);
    expect(at('https://api.example.com', 'prod').checked().env, 'prod');
    expect(at('http://192.168.1.5:4000', 'lan').checked().env, 'lan');
  });

  group('EnumRegistry', () {
    final enums = EnumRegistry.fromJson({
      'WorkMode': [
        {'value': 'office', 'label': 'Work from office'},
        {'value': 'remote', 'label': 'Work from home'},
      ],
    });

    test('labels come from the served enums', () {
      expect(enums.label(Enums.workMode, 'remote'), 'Work from home');
      expect(enums.options(Enums.workMode).map((o) => o.value), ['office', 'remote']);
    });

    test('an unknown value or enum stays readable instead of failing', () {
      expect(enums.label(Enums.workMode, 'four_day_week'), 'Four day week');
      expect(enums.options('Nope'), isEmpty);
      expect(enums.label(Enums.workMode, null), '');
    });

    test('the bundled fallback has every enum name the app uses', () async {
      final bundled = EnumRegistry.fromJson(jsonDecode(File('assets/fallback/enums.json').readAsStringSync()) as Map<String, dynamic>);
      for (final name in [
        Enums.accountType,
        Enums.errorCode,
        Enums.vertical,
        Enums.workMode,
        Enums.employmentType,
        Enums.hiringType,
        Enums.salaryPeriod,
        Enums.education,
        Enums.questionType,
        Enums.jobSort,
        Enums.listingSort,
        Enums.listingPriceType,
        Enums.listingPricePer,
        Enums.listingSellerKind,
        Enums.otpPurpose,
        Enums.accountStatus,
      ]) {
        expect(bundled.options(name), isNotEmpty, reason: name);
      }
    });
  });

  group('CachedJsonLoader', () {
    late SharedPreferences prefs;
    final bundle = _Bundle({'a.json': '{"from":"bundle"}'});

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });

    Future<(Map<String, dynamic>, JsonSource)> load(ApiClient api) =>
        CachedJsonLoader(api: api, prefs: prefs, bundle: bundle).load(path: '/v1/x', cacheKey: 'k', asset: 'a.json');

    test('uses the API and keeps a copy', () async {
      final (data, source) = await load(_api((_) async => http.Response('{"data":{"from":"api"}}', 200)));
      expect((data['from'], source), ('api', JsonSource.network));
      expect(prefs.getString('k'), '{"from":"api"}');
    });

    test('offline: the last good copy, then the bundled one', () async {
      final down = _api((_) async => throw http.ClientException('down'));
      expect((await load(down)).$2, JsonSource.bundled);
      await prefs.setString('k', '{"from":"cache"}');
      final (data, source) = await load(down);
      expect((data['from'], source), ('cache', JsonSource.cache));
    });

    testWidgets('slow: opens with the saved copy after 4 s and keeps the late answer for next time', (tester) async {
      await prefs.setString('k', '{"from":"cache"}');
      final answer = Completer<http.Response>();
      (Map<String, dynamic>, JsonSource)? got;
      unawaited(load(_api((_) => answer.future)).then((v) => got = v));
      await tester.pump(const Duration(seconds: 3));
      expect(got, isNull);
      await tester.pump(const Duration(seconds: 1));
      expect(got?.$2, JsonSource.cache);
      answer.complete(http.Response('{"data":{"from":"api"}}', 200));
      await tester.pump(const Duration(milliseconds: 100));
      expect(prefs.getString('k'), '{"from":"api"}');
    });
  });
}
