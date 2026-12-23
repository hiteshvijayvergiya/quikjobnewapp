import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../auth/session.dart';
import 'push_phone.dart';

/// blocked: the phone's own settings do not let QuikJob show notifications.
enum PushState { unavailable, off, blocked, on }

/// Pop-ups on this phone for the signed-in person (the web's lib/push.ts). On by default: the phone asks once, after
/// the first sign-in. The API keeps one token per session and drops it on sign-out.
final pushProvider = AsyncNotifierProvider<PushController, PushState>(PushController.new);

class PushController extends AsyncNotifier<PushState> {
  /// The account id that turned pop-ups off here, so the next person on this phone starts with their own choice.
  static const _offKey = 'push.off';
  static const _askedKey = 'push.asked';

  /// The API may hold this phone's token, from this sign-in or an earlier one.
  static const _sentKey = 'push.sent';

  /// This sign-in has given the API its token.
  var _registered = false;

  PushPhone get _phone => ref.read(pushPhoneProvider);

  @override
  Future<PushState> build() async {
    final me = ref.watch(sessionProvider.select((s) => s.value?.id));
    final prefs = ref.watch(prefsProvider);
    if (!await _phone.ready) return PushState.unavailable;
    if (me == null) {
      await _forget();
      return PushState.unavailable;
    }
    final sub = _phone.newTokens.listen((t) {
      if (state.value == PushState.on) unawaited(_quietly(() => _send(t)));
    });
    ref.onDispose(sub.cancel);
    if (prefs.getInt(_offKey) == me) return PushState.off;
    var allowed = await _phone.allowed();
    if (!allowed && !(prefs.getBool(_askedKey) ?? false)) {
      await prefs.setBool(_askedKey, true);
      allowed = await _phone.ask();
    }
    if (!allowed) return PushState.blocked;
    // offline or Firebase unreachable: the next start or return to the app tries again
    await _quietly(_register);
    return PushState.on;
  }

  /// The person came back to the app, maybe from the phone's settings.
  Future<void> recheck() async {
    final now = state.value;
    if (now != PushState.on && now != PushState.blocked) return;
    final allowed = await _phone.allowed();
    if (!ref.mounted) return;
    state = AsyncData(allowed ? PushState.on : PushState.blocked);
    if (allowed && !_registered) await _quietly(_register);
  }

  /// Throws when Firebase or the API fails.
  Future<void> turnOn() async {
    if (!await _phone.allowed() && !await _phone.ask()) {
      state = const AsyncData(PushState.blocked);
      return;
    }
    await _register();
    await ref.read(prefsProvider).remove(_offKey);
    state = const AsyncData(PushState.on);
  }

  Future<void> turnOff() async {
    final me = ref.read(sessionProvider).value?.id;
    if (me == null) return;
    await ref.read(apiProvider).delete('/v1/me/push-token');
    await ref.read(prefsProvider).setInt(_offKey, me);
    await ref.read(prefsProvider).remove(_sentKey);
    state = const AsyncData(PushState.off);
  }

  Future<void> _register() async {
    final token = await _phone.token();
    if (token == null) throw StateError('Firebase gave no push token.');
    await _send(token);
  }

  Future<void> _send(String token) async {
    await ref.read(apiProvider).put('/v1/me/push-token', {'token': token});
    _registered = true;
    await ref.read(prefsProvider).setBool(_sentKey, true);
  }

  /// Signed out. The API drops the token itself, but not when it could not be reached: end it here as well, or this
  /// phone would keep showing the last person's messages.
  Future<void> _forget() async {
    final prefs = ref.read(prefsProvider);
    if (!(prefs.getBool(_sentKey) ?? false)) return;
    // a stored sign-in that is still loading, or could not load offline, is not a sign-out
    if (await ref.read(tokenStoreProvider).read() != null) return;
    await _quietly(() async {
      await _phone.deleteToken();
      await prefs.remove(_sentKey);
    });
  }

  Future<void> _quietly(Future<void> Function() run) async {
    try {
      await run();
    } catch (e) {
      debugPrint('[push] ${e.runtimeType}');
    }
  }
}

/// Where a tapped pop-up leads: a notification's own link (the inbox when it has none), or the chat.
String pushPath(PushData d) {
  final path = d['notificationId'] == null ? d['url'] : d['link'];
  return path is String && path.isNotEmpty ? path : '/notifications';
}
