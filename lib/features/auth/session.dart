import 'dart:io' show Platform;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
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
  );

  final int id;
  final String? accountType;
  final String status;
  final String name;
  final String? email;
  final String? phone;
  final bool emailVerified;
  final bool phoneVerified;

  bool get isSeeker => accountType == 'seeker';
}

/// `{email}` or `{phone}` for the sign-in code and reset routes (contactFields in shared), in stored form
/// like parseIdentifier: an @ means an email.
Json contactBody(String raw, Validators v) {
  final value = raw.trim();
  return value.contains('@') ? {'email': value.toLowerCase()} : {'phone': v.normalizePhone(value)};
}

/// Who is signed in: null when signed out. Loads /auth/me at start when a token is stored.
final sessionProvider = AsyncNotifierProvider<SessionController, Me?>(SessionController.new);

class SessionController extends AsyncNotifier<Me?> {
  /// The API gives android and ios a token in the body; web gets a cookie instead.
  static String get clientKind => Platform.isIOS ? 'ios' : 'android';

  @override
  Future<Me?> build() async {
    final token = await ref.read(tokenStoreProvider).read();
    if (token == null) return null;
    try {
      return Me.fromJson((await ref.read(apiProvider).get('/v1/auth/me')).map);
    } on ApiException catch (e) {
      // offline at start: keep the token and start signed out; the next call that works restores the session
      if (e.code == ApiErrorCode.unauthenticated) await ref.read(tokenStoreProvider).clear();
      return null;
    }
  }

  /// True when this sign-in cancelled a pending account deletion (`restored` in the answer).
  Future<bool> login({required String identifier, required String password}) =>
      _start('/v1/auth/login', {'identifier': identifier.trim(), 'password': password, 'client': clientKind});

  /// Sign in with the code sent by /v1/auth/login/otp/request; [contact] is from [contactBody].
  Future<bool> loginWithCode({required Json contact, required String code}) =>
      _start('/v1/auth/login/otp/verify', {...contact, 'code': code.trim(), 'client': clientKind});

  /// Fields as signupSchema expects; empty optional fields are left out.
  Future<void> signup({required String accountType, required String name, String? email, String? phone, required String password}) =>
      _start('/v1/auth/signup', {
        'accountType': accountType,
        'name': name,
        if (email != null && email.isNotEmpty) 'email': email,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
        'password': password,
        'client': clientKind,
      });

  Future<bool> _start(String path, Json body) async {
    final data = (await ref.read(apiProvider).post(path, body)).map;
    await ref.read(tokenStoreProvider).write(data.str('token'));
    state = AsyncData(Me.fromJson(data.obj('user')!));
    return data.flag('restored');
  }

  /// After a change on the server (a verified phone): show the fresh account.
  void setMe(Me me) => state = AsyncData(me);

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
