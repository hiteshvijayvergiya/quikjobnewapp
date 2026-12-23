/// Build-time settings, passed with `--dart-define-from-file=config/<env>.json` (see README).
/// Nothing here is a secret: everything in an app binary can be read by anyone.
class AppConfig {
  const AppConfig({
    required this.apiBaseUrl,
    required this.env,
    this.siteUrl = 'https://quikjob.in',
    this.timeout = const Duration(seconds: 15),
    this.retries = 2,
  });

  factory AppConfig.fromEnvironment() => AppConfig(
    // 10.0.2.2 is the host machine as seen from the Android emulator.
    apiBaseUrl: Uri.parse(const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:4000')),
    env: const String.fromEnvironment('APP_ENV', defaultValue: 'dev'),
    siteUrl: const String.fromEnvironment('SITE_URL', defaultValue: 'https://quikjob.in'),
  ).checked();

  /// A live build must talk https: over plain http anyone on the same Wi-Fi reads passwords and sign-ins.
  AppConfig checked() {
    if (!isDev && apiBaseUrl.scheme != 'https') throw StateError('API_BASE_URL must be https when APP_ENV is prod.');
    return this;
  }

  final Uri apiBaseUrl;

  /// The website, for links people share (the invite link): the web's SITE_URL.
  final String siteUrl;

  /// dev, lan or prod.
  final String env;
  final Duration timeout;

  /// Extra tries for reads that failed on the network (never for POST).
  final int retries;

  bool get isDev => env != 'prod';

  /// Media URLs come back with the API's own host. In development that is 127.0.0.1, which on the
  /// emulator or a phone is the device itself, so point them at the API host the app uses.
  // shortcut: dev-only host swap; production URLs are CDN links and pass through unchanged.
  String mediaUrl(String url) {
    final u = Uri.tryParse(url);
    if (u == null || !isDev || !(u.host == '127.0.0.1' || u.host == 'localhost')) return url;
    return u.replace(scheme: apiBaseUrl.scheme, host: apiBaseUrl.host, port: apiBaseUrl.port).toString();
  }
}
