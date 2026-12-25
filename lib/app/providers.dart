import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../core/analytics/tracker.dart';
import '../core/api/api_client.dart';
import '../core/api/token_store.dart';
import '../core/config/cached_json.dart';
import '../core/config/enum_labels.g.dart';
import '../core/config/enums.dart';
import '../core/config/public_settings.dart';
import '../core/validation/validators.dart';
import '../features/auth/session.dart';
import 'config.dart';
import 'locale.dart';

/// Dependencies every feature reads. Tests override the first four.
final configProvider = Provider<AppConfig>((ref) => AppConfig.fromEnvironment());
final tokenStoreProvider = Provider<TokenStore>((ref) => SecureTokenStore());
final prefsProvider = Provider<SharedPreferences>((ref) => throw StateError('prefsProvider is set in main()'));
final httpClientProvider = Provider<http.Client>((ref) => http.Client());

final apiProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(configProvider);
  final tokens = ref.watch(tokenStoreProvider);
  final api = ApiClient(
    baseUrl: config.apiBaseUrl,
    readToken: tokens.read,
    httpClient: ref.watch(httpClientProvider),
    timeout: config.timeout,
    retries: config.retries,
    // the server ended this session (signed out elsewhere, expired): drop it here too
    onUnauthenticated: () => ref.read(sessionProvider.notifier).expired(),
    log: kDebugMode ? (line) => debugPrint('[api] $line') : null,
    client: SessionController.clientKind,
  );
  return api;
});

/// What the app needs before the first screen: enum labels and public settings.
class AppData {
  const AppData({required this.enums, required this.settings});
  final EnumRegistry enums;
  final PublicSettings settings;
}

final appDataProvider = FutureProvider<AppData>((ref) async {
  final loader = CachedJsonLoader(api: ref.watch(apiProvider), prefs: ref.watch(prefsProvider), bundle: rootBundle);
  final (enums, settings) = await (
    loader.load(path: '/v1/meta/enums', cacheKey: 'cache.enums', asset: 'assets/fallback/enums.json'),
    loader.load(path: '/v1/settings/public', cacheKey: 'cache.settings', asset: 'assets/fallback/public_settings.json'),
  ).wait;
  return AppData(enums: EnumRegistry.fromJson(enums.$1), settings: PublicSettings(settings.$1));
});

/// Read only after the splash screen: the router holds every other screen until appDataProvider is ready.
final enumsProvider = Provider<EnumRegistry>((ref) {
  final locale = ref.watch(screenLocaleProvider);
  return ref.watch(appDataProvider).requireValue.enums.translated(enumLabels[locale.toString()]);
});
final settingsProvider = Provider<PublicSettings>((ref) => ref.watch(appDataProvider).requireValue.settings);
final validatorsProvider = Provider<Validators>((ref) => Validators(ref.watch(settingsProvider)));

/// Usage events (views, searches) for POST /v1/events. Read only after start-up data is loaded.
final trackerProvider = Provider<Tracker>(
  (ref) => Tracker(
    api: ref.watch(apiProvider),
    prefs: ref.watch(prefsProvider),
    client: SessionController.clientKind,
    batchMax: () => ref.read(settingsProvider).analyticsBatchMax,
  ),
);

/// Bumped after any write to the person's own ads or local jobs (post, edit, sold, hide, delete, renew, filled), so
/// "My ads", "My local posts" and their performance cards load again wherever they are open.
final myPostsChangedProvider = NotifierProvider<Bumps, int>(Bumps.new);

/// A counter to watch: each [bump] tells the watchers to load again.
class Bumps extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

/// Bumped each time the Post tab is tapped, so a finished post ("Your ad is live") gives way to a fresh form.
final postTabOpenedProvider = NotifierProvider<Bumps, int>(Bumps.new);
