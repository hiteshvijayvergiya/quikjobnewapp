import 'public_settings.dart';

/// The app's own version, from the build (flutter build sets FLUTTER_BUILD_NAME from pubspec). Empty in tests.
const appVersion = String.fromEnvironment('FLUTTER_BUILD_NAME');

/// Same pattern as APP_VERSION_RE in shared/src/schemas/ops.ts.
final _versionPattern = RegExp(r'^\d{1,4}(\.\d{1,4}){0,3}$');

enum AppUpdate { none, soft, force }

/// -1, 0 or 1 by the dotted numbers ("2.10.0" is after "2.9.3"); compareVersions in shared.
int compareVersions(String a, String b) {
  final pa = a.split('.').map(int.parse).toList();
  final pb = b.split('.').map(int.parse).toList();
  for (var i = 0; i < (pa.length > pb.length ? pa.length : pb.length); i++) {
    final d = (i < pa.length ? pa[i] : 0) - (i < pb.length ? pb[i] : 0);
    if (d != 0) return d > 0 ? 1 : -1;
  }
  return 0;
}

/// Below the lowest version staff allow (app.android_min_version, app.ios_min_version) the app must update; below the newest it is asked to. appUpdateFor in shared.
AppUpdate appUpdateFor(PublicSettings s, {required bool ios, required String version}) {
  if (!_versionPattern.hasMatch(version)) return AppUpdate.none;
  final min = ios ? s.iosMinVersion : s.androidMinVersion;
  final latest = ios ? s.iosLatestVersion : s.androidLatestVersion;
  if (_versionPattern.hasMatch(min) && compareVersions(version, min) < 0) return AppUpdate.force;
  if (_versionPattern.hasMatch(latest) && compareVersions(version, latest) < 0) return AppUpdate.soft;
  return AppUpdate.none;
}
