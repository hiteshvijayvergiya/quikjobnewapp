import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle;
import 'package:shared_preferences/shared_preferences.dart';

import '../api/api_client.dart';

/// Where a loaded value came from, for logs and tests.
enum JsonSource { network, cache, bundled }

/// The longest the start screen waits for one answer. On a slow network the app opens with what it has.
const startWait = Duration(seconds: 4);

/// Loads one JSON document the app needs at start (enums, public settings):
/// the API first, then the last good copy on the device, then the copy bundled in the app.
/// So the app always starts, even offline on its very first run.
class CachedJsonLoader {
  CachedJsonLoader({required this.api, required this.prefs, required this.bundle});

  final ApiClient api;
  final SharedPreferences prefs;
  final AssetBundle bundle;

  Future<(Map<String, dynamic>, JsonSource)> load({required String path, required String cacheKey, required String asset}) async {
    final fresh = api.get(path).then((res) async {
      await prefs.setString(cacheKey, jsonEncode(res.map));
      return res.map;
    });
    try {
      return (await fresh.timeout(startWait), JsonSource.network);
    } on Exception {
      fresh.ignore(); // a late answer is still saved for the next start
      final cached = prefs.getString(cacheKey);
      if (cached != null) {
        try {
          return (jsonDecode(cached) as Map<String, dynamic>, JsonSource.cache);
        } on FormatException {
          // a broken cache is ignored; the bundled copy follows
        }
      }
      return (jsonDecode(await bundle.loadString(asset)) as Map<String, dynamic>, JsonSource.bundled);
    }
  }
}
