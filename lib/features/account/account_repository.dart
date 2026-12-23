import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../../l10n/l10n.dart';
import '../local_jobs/my_local_jobs_repository.dart' show Place;

/// The signed-in person's profile (Profile in shared/src/schemas/account.ts).
class Profile {
  const Profile({
    required this.id,
    required this.name,
    this.accountType,
    this.headline,
    this.bio,
    this.city,
    this.avatarUrl,
    this.email,
    this.phone,
    this.emailVerified = false,
    this.phoneVerified = false,
    this.hasPassword = false,
    this.passwordChangedAt,
  });

  factory Profile.fromJson(Json j) {
    final city = j.obj('city');
    return Profile(
      id: j.integer('id'),
      name: j.str('name'),
      accountType: j.strOr('accountType'),
      headline: j.strOr('headline'),
      bio: j.strOr('bio'),
      city: city == null ? null : Place(city.integer('id'), city.str('name'), city.strOr('regionName')),
      avatarUrl: j.obj('avatar')?.strOr('url'),
      email: j.strOr('email'),
      phone: j.strOr('phone'),
      emailVerified: j.flag('emailVerified'),
      phoneVerified: j.flag('phoneVerified'),
      hasPassword: j.flag('hasPassword'),
      passwordChangedAt: j.time('passwordChangedAt'),
    );
  }

  final int id;
  final String name;
  final String? accountType, headline, bio, avatarUrl, email, phone;
  final Place? city;
  final bool emailVerified, phoneVerified, hasPassword;
  final DateTime? passwordChangedAt;
}

/// One place the person is signed in (AccountSession in shared).
class AccountSession {
  const AccountSession({required this.id, required this.client, this.deviceName, this.userAgent, this.ip, this.lastSeenAt, this.current = false});

  factory AccountSession.fromJson(Json j) => AccountSession(
    id: j.integer('id'),
    client: j.str('client'),
    deviceName: j.strOr('deviceName'),
    userAgent: j.strOr('userAgent'),
    ip: j.strOr('ip'),
    lastSeenAt: j.time('lastSeenAt'),
    current: j.flag('current'),
  );

  final int id;

  /// ClientKind: web, admin, android, ios.
  final String client;
  final String? deviceName, userAgent, ip;
  final DateTime? lastSeenAt;
  final bool current;

  bool get isPhone => client == 'android' || client == 'ios';
}

/// A short name for a signed-in device, as deviceLabel on the web: the name the app sent, else browser and system
/// from the user agent ("Chrome on Windows"), else the kind of client.
String deviceLabel(AccountSession s, String clientLabel) {
  if (s.deviceName != null && s.deviceName!.isNotEmpty) return s.deviceName!;
  final ua = s.userAgent ?? '';
  // order matters: Edge and Opera also say "Chrome", Chrome also says "Safari"
  const browsers = [
    ('Edg/', 'Edge'),
    ('OPR/', 'Opera'),
    ('SamsungBrowser', 'Samsung Internet'),
    ('Firefox/', 'Firefox'),
    ('Chrome/', 'Chrome'),
    ('Safari/', 'Safari'),
  ];
  final systems = [
    (RegExp('Android'), 'Android'),
    (RegExp('iPhone|iPad'), 'iPhone'),
    (RegExp('Windows'), 'Windows'),
    (RegExp('Mac OS X'), 'Mac'),
    (RegExp('Linux'), 'Linux'),
  ];
  final b = browsers.where((x) => ua.contains(x.$1)).firstOrNull?.$2;
  final o = systems.where((x) => x.$1.hasMatch(ua)).firstOrNull?.$2;
  if (b != null && o != null) return appL10n.accDeviceOn(b, o);
  return b ?? o ?? clientLabel;
}

/// "+91 98765 43210" from a stored number (showPhone on the web).
String showPhone(String phone, String countryCode) =>
    '+$countryCode ${phone.length == 10 ? '${phone.substring(0, 5)} ${phone.substring(5)}' : phone}';

/// Notification and privacy choices: only the topics and options that apply to this account type.
class Preferences {
  const Preferences(this.notifications, this.privacy);

  factory Preferences.fromJson(Json j) => Preferences(
    {
      for (final e in (j.obj('notifications') ?? const {}).entries) e.key: [for (final c in e.value as List) '$c'],
    },
    {for (final e in (j.obj('privacy') ?? const {}).entries) e.key: e.value == true},
  );

  /// NotificationTopic -> the NotificationChannels that are on.
  final Map<String, List<String>> notifications;

  /// PrivacyOption -> on or off.
  final Map<String, bool> privacy;
}

/// The two ways to reach a person; each is changed with a code sent to the new one.
enum ContactKind { phone, email }

/// The account screens' API (api routes/account.ts, all under /v1/me).
/// Two-step verification state (TwoFactorStatus in shared). [available] false: set-ups are switched off for now.
class TwoFactorStatus {
  const TwoFactorStatus({required this.enabled, this.enabledAt, this.backupCodesLeft = 0, this.available = true, this.needsPassword = false});

  factory TwoFactorStatus.fromJson(Json j) => TwoFactorStatus(
    enabled: j.flag('enabled'),
    enabledAt: j.time('enabledAt'),
    backupCodesLeft: j.intOr('backupCodesLeft') ?? 0,
    available: j.flag('available'),
    needsPassword: j.flag('needsPassword'),
  );

  final bool enabled;
  final DateTime? enabledAt;
  final int backupCodesLeft;

  /// Turning it on asks for the current password (accounts that have one).
  final bool needsPassword;
  final bool available;
}

class AccountRepository {
  AccountRepository(this._api);
  final ApiClient _api;

  Future<Profile> profile() async => Profile.fromJson((await _api.get('/v1/me/profile')).map);

  /// Only the keys in [change] are touched; null clears an optional one.
  Future<Profile> updateProfile(Json change) async => Profile.fromJson((await _api.patch('/v1/me/profile', change)).map);

  /// Sends a code to the new number or email ([value] in stored form). Returns the seconds to wait before a resend.
  Future<int?> sendCode(ContactKind kind, String value) async =>
      (await _api.post('/v1/me/${kind.name}/code', {kind.name: value})).map.intOr('resendAfterSec');

  /// The right code saves the new contact as verified.
  Future<Profile> confirmContact(ContactKind kind, String value, String code) async =>
      Profile.fromJson((await _api.post('/v1/me/${kind.name}', {kind.name: value, 'code': code.trim()})).map);

  /// While codes by SMS are off: the number is saved without a code, not verified.
  Future<Profile> savePhone(String phone) async => Profile.fromJson((await _api.post('/v1/me/phone', {'phone': phone})).map);

  /// Returns how many other devices were signed out.
  Future<int> changePassword({String? currentPassword, required String newPassword}) async {
    final res = await _api.post('/v1/me/password', {'currentPassword': ?currentPassword, 'newPassword': newPassword});
    return res.map.intOr('sessionsEnded') ?? 0;
  }

  Future<List<AccountSession>> sessions() async => [for (final s in (await _api.get('/v1/me/sessions')).list) AccountSession.fromJson(s as Json)];

  /// True when the ended session was this device's own.
  Future<bool> revokeSession(int id) async => (await _api.delete('/v1/me/sessions/$id')).map.flag('current');

  Future<int> revokeOtherSessions() async => (await _api.post('/v1/me/sessions/revoke-others')).map.intOr('sessionsEnded') ?? 0;

  Future<TwoFactorStatus> twoFactor() async => TwoFactorStatus.fromJson((await _api.get('/v1/me/2fa')).map);

  /// A new secret for the authenticator app: (key to type in, otpauth:// link that opens the app).
  Future<({String secret, String url})> twoFactorSetup() async {
    final j = (await _api.post('/v1/me/2fa/setup')).map;
    return (secret: j.str('secret'), url: j.str('otpauthUrl'));
  }

  /// Turns it on with the app's first code; gives the backup codes, shown once.
  Future<List<String>> twoFactorEnable(String code, {String? password}) async =>
      (await _api.post('/v1/me/2fa/enable', {'code': code.trim(), 'password': ?password})).map.strs('backupCodes');

  Future<void> twoFactorDisable(String code) async {
    await _api.post('/v1/me/2fa/disable', {'code': code.trim()});
  }

  /// Replaces the backup codes; the old ones stop working.
  Future<List<String>> twoFactorNewCodes(String code) async =>
      (await _api.post('/v1/me/2fa/backup-codes', {'code': code.trim()})).map.strs('backupCodes');

  Future<Preferences> preferences() async => Preferences.fromJson((await _api.get('/v1/me/preferences')).map);

  /// A partial change ({notifications: {topic: channels}} or {privacy: {option: on}}); returns all choices.
  Future<Preferences> updatePreferences(Json change) async => Preferences.fromJson((await _api.patch('/v1/me/preferences', change)).map);

  /// Schedules the deletion and ends every session. Returns the time before which a sign-in cancels it.
  Future<DateTime?> deleteAccount({String? password, required String confirm}) async {
    final res = await _api.post('/v1/me/delete', {'password': ?password, 'confirm': confirm.trim()});
    return res.map.time('deleteAfter');
  }
}

final accountRepositoryProvider = Provider<AccountRepository>((ref) => AccountRepository(ref.watch(apiProvider)));

final profileProvider = FutureProvider.autoDispose<Profile>((ref) => ref.watch(accountRepositoryProvider).profile());

final accountSessionsProvider = FutureProvider.autoDispose<List<AccountSession>>((ref) => ref.watch(accountRepositoryProvider).sessions());

final twoFactorProvider = FutureProvider.autoDispose<TwoFactorStatus>((ref) => ref.watch(accountRepositoryProvider).twoFactor());

final preferencesProvider = FutureProvider.autoDispose<Preferences>((ref) => ref.watch(accountRepositoryProvider).preferences());
