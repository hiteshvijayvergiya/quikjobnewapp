import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/cached_json.dart';
import '../../core/json.dart';
import '../../core/validation/validators.dart';

/// The signed-in person (MeResponse in shared/src/schemas/auth.ts).
class Me {
  const Me({
    required this.id,
    required this.accountType,
    required this.status,
    required this.name,
    this.email,
    this.phone,
    this.emailVerified = false,
    this.phoneVerified = false,
    this.completeness = const ProfileCompleteness(percent: 100, missing: []),
    this.adFreeUntil,
    this.personalisedAds = false,
    this.restrictions = const [],
  });

  factory Me.fromJson(Json j) => Me(
    id: j.integer('id'),
    accountType: j.strOr('accountType'),
    status: j.str('status'),
    name: j.str('name'),
    email: j.strOr('email'),
    phone: j.strOr('phone'),
    emailVerified: j.flag('emailVerified'),
    phoneVerified: j.flag('phoneVerified'),
    completeness: ProfileCompleteness.fromJson(j.obj('completeness')),
    adFreeUntil: j.time('adFreeUntil'),
    personalisedAds: j.flag('personalisedAds'),
    restrictions: j.strs('restrictions'),
  );

  final int id;
  final String? accountType;
  final String status;
  final String name;
  final String? email;
  final String? phone;
  final bool emailVerified;
  final bool phoneVerified;
  final ProfileCompleteness completeness;

  /// No-ads time bought in the coin shop; null when there is none.
  final DateTime? adFreeUntil;

  /// The "Personalised ads" privacy switch; off (or an older API) asks for non-personalised ads.
  final bool personalisedAds;

  /// What our team paused now (RestrictionKind values); empty for most people and with an older API.
  final List<String> restrictions;

  bool get isSeeker => accountType == 'seeker';
}

/// How much of the profile is filled in (ProfileCompleteness in shared): [missing] steps, most useful first.
class ProfileCompleteness {
  const ProfileCompleteness({required this.percent, required this.missing});

  /// An older API without the field counts as complete, so no nudge shows by mistake.
  factory ProfileCompleteness.fromJson(Json? j) => j == null
      ? const ProfileCompleteness(percent: 100, missing: [])
      : ProfileCompleteness(percent: j.integer('percent'), missing: j.strs('missing'));

  final int percent;
  final List<String> missing;
}

/// `{email}` or `{phone}` for the sign-in code and reset routes (contactFields in shared), in stored form
/// like parseIdentifier: an @ means an email.
Json contactBody(String raw, Validators v) {
  final value = raw.trim();
  return value.contains('@') ? {'email': value.toLowerCase()} : {'phone': v.normalizePhone(value)};
}

/// What a sign-in call gave back: a session (and whether it cancelled a pending deletion), or, for an account
/// with an authenticator app, the [challenge] to answer with its code at /v1/auth/2fa/verify.
typedef SignInStep = ({bool restored, String? challenge});

/// Who is signed in: null when signed out. Loads /auth/me at start when a token is stored.
final sessionProvider = AsyncNotifierProvider<SessionController, Me?>(SessionController.new);

class SessionController extends AsyncNotifier<Me?> {
  /// The API gives android and ios a token in the body; web gets a cookie instead.
  static String get clientKind => Platform.isIOS ? 'ios' : 'android';

  @override
  Future<Me?> build() async {
    final token = await ref.read(tokenStoreProvider).read();
    if (token == null) return null;
    final me = ref.read(apiProvider).get('/v1/auth/me').then((res) => Me.fromJson(res.map));
    try {
      return await me.timeout(startWait);
    } on TimeoutException {
      unawaited(me.then((m) => _late(m, token), onError: (_) {}));
      return null;
    } on ApiException catch (e) {
      // offline at start: keep the token and start signed out; [restore] signs in once the network is back
      if (e.code == ApiErrorCode.unauthenticated) await ref.read(tokenStoreProvider).clear();
      return null;
    }
  }

  /// The account answered after the app had opened signed out; skipped if someone signed in or out meanwhile.
  Future<void> _late(Me me, String token) async {
    final now = await ref.read(tokenStoreProvider).read();
    if (ref.mounted && state.value == null && now == token) state = AsyncData(me);
  }

  Future<SignInStep> login({required String identifier, required String password}) =>
      _start('/v1/auth/login', {'identifier': identifier.trim(), 'password': password, 'client': clientKind});

  /// Sign in with the code sent by /v1/auth/login/otp/request; [contact] is from [contactBody].
  Future<SignInStep> loginWithCode({required Json contact, required String code}) =>
      _start('/v1/auth/login/otp/verify', {...contact, 'code': code.trim(), 'client': clientKind});

  /// Second step for an account with an authenticator app: its 6-digit code or a backup code.
  Future<SignInStep> verifyTwoFactor({required String challenge, required String code}) =>
      _start('/v1/auth/2fa/verify', {'challenge': challenge, 'code': code.trim(), 'client': clientKind});

  /// Google or LinkedIn: the one-time code from the app's return link plus the secret only this app run knows.
  Future<SignInStep> exchangeProviderCode({required String code, required String verifier}) =>
      _start('/v1/auth/oauth/app/exchange', {'code': code, 'verifier': verifier, 'client': clientKind});

  /// The emailed sign-in link, opened in the app.
  Future<SignInStep> loginWithLink(String token) => _start('/v1/auth/magic/verify', {'token': token, 'client': clientKind});

  /// Fields as signupSchema expects; empty optional fields are left out.
  Future<void> signup({required String accountType, required String name, String? email, String? phone, required String password}) async =>
      await _start('/v1/auth/signup', {
        'accountType': accountType,
        'name': name,
        if (email != null && email.isNotEmpty) 'email': email,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
        'password': password,
        'client': clientKind,
      });

  Future<SignInStep> _start(String path, Json body) async {
    final data = (await ref.read(apiProvider).post(path, body)).map;
    final challenge = data.obj('twoFactor')?.strOr('challenge');
    if (challenge != null) return (restored: false, challenge: challenge);
    await ref.read(tokenStoreProvider).write(data.str('token'));
    state = AsyncData(Me.fromJson(data.obj('user')!));
    return (restored: data.flag('restored'), challenge: null);
  }

  /// After a change on the server (a verified phone): show the fresh account.
  void setMe(Me me) => state = AsyncData(me);

  /// After a save that changes the profile checklist. Best effort: the save itself already worked.
  Future<void> refresh() async {
    try {
      await reload();
    } on ApiException {
      // the next start loads it again
    }
  }

  /// Back in the app after a start without network: a kept token signs in again.
  Future<void> restore() async {
    if (state.isLoading || state.value != null) return;
    if (await ref.read(tokenStoreProvider).read() != null) await refresh();
  }

  /// Fetches /v1/auth/me again after an account screen changed it (name, number, email).
  Future<void> reload() async => setMe(Me.fromJson((await ref.read(apiProvider).get('/v1/auth/me')).map));

  Future<void> logout() async {
    try {
      await ref.read(apiProvider).post('/v1/auth/logout');
    } on ApiException {
      // signed out here either way; an unreachable server must not keep the person signed in
    }
    await ref.read(tokenStoreProvider).clear();
    state = const AsyncData(null);
  }

  /// The API said the token is no longer valid.
  Future<void> expired() async {
    await ref.read(tokenStoreProvider).clear();
    state = const AsyncData(null);
  }
}
