import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The `data` part of a push (renderPush in api/src/services/message-templates.ts).
typedef PushData = Map<String, dynamic>;

/// A push that arrived while the app is open.
typedef PushMessage = ({String title, String body, PushData data});

/// What push needs from the phone. Tests use a fake one.
abstract interface class PushPhone {
  /// Starts Firebase once. False when this build or phone cannot get pushes.
  Future<bool> get ready;

  /// The phone lets QuikJob show notifications.
  Future<bool> allowed();

  /// Shows the system's question (Android 13+; older ones allow by default).
  Future<bool> ask();
  Future<void> openSettings();
  Future<String?> token();

  /// No push reaches this phone after this, until [token] makes a new one.
  Future<void> deleteToken();
  Stream<String> get newTokens;
  Stream<PushMessage> get received;

  /// Pop-ups the person tapped, the one that started the app first.
  Stream<PushData> get taps;
  Future<void> show(PushMessage m);
}

final pushPhoneProvider = Provider<PushPhone>((ref) => FirebasePushPhone());

/// One pop-up per chat, holding its newest message; every other notification has its own. The API sets the same
/// tag (fcmTransport), so a newer one replaces the one before it; see [pushId] for the exception.
String pushTag(PushData d) => d['conversationId'] != null ? 'chat-${d['conversationId']}' : 'n-${d['notificationId']}';

/// This app's number for that pop-up. The plugin keeps one tap link per number, so sharing one would send every tap to
/// the newest pop-up's page. Never 0, which is Firebase's.
int pushId(PushData d) {
  final chat = d['conversationId'];
  final n = int.tryParse('${chat ?? d['notificationId']}') ?? 0;
  return n % 0x3fffffff * 2 + (chat != null ? 1 : 2);
}

// shortcut: Android only, as the Firebase project has no iOS app; add one (and its plist) to turn this on for iPhones.
class FirebasePushPhone implements PushPhone {
  /// The old app's channel, so a person who silenced it there stays undisturbed after the update.
  static const _channel = AndroidNotificationChannel('quikjob_default', 'QuikJob notifications', importance: Importance.high);

  final _tray = FlutterLocalNotificationsPlugin();
  final _taps = StreamController<PushData>();
  FirebaseMessaging get _fcm => FirebaseMessaging.instance;

  @override
  late final Future<bool> ready = _start();

  Future<bool> _start() async {
    if (!Platform.isAndroid) return false;
    try {
      // the project's values come from google-services.json at build time
      await Firebase.initializeApp();
    } catch (e) {
      debugPrint('[push] off, no Firebase in this build: ${e.runtimeType}');
      return false;
    }
    await _tray.initialize(
      settings: const InitializationSettings(android: AndroidInitializationSettings('ic_notification')),
      onDidReceiveNotificationResponse: (r) => _tapped(r.payload),
    );
    await _tray.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(_channel);
    // the app was closed: a pop-up from Firebase, or one of our own from before it closed
    if (await _fcm.getInitialMessage() case final m?) _taps.add(m.data);
    final launch = await _tray.getNotificationAppLaunchDetails();
    if (launch != null && launch.didNotificationLaunchApp) _tapped(launch.notificationResponse?.payload);
    FirebaseMessaging.onMessageOpenedApp.listen((m) => _taps.add(m.data));
    return true;
  }

  void _tapped(String? payload) {
    if (payload != null) _taps.add(jsonDecode(payload) as PushData);
  }

  static bool _ok(NotificationSettings s) => s.authorizationStatus == AuthorizationStatus.authorized;

  @override
  Future<bool> allowed() async => _ok(await _fcm.getNotificationSettings());
  @override
  Future<bool> ask() async => _ok(await _fcm.requestPermission());
  @override
  Future<void> openSettings() => _tray.openAppNotificationSettings();
  // Tokens, not the newer installation ids (register()): the API and the website use tokens too.
  @override
  // ignore: deprecated_member_use
  Future<String?> token() => _fcm.getToken();
  @override
  // ignore: deprecated_member_use
  Future<void> deleteToken() => _fcm.deleteToken();
  @override
  // ignore: deprecated_member_use
  Stream<String> get newTokens => _fcm.onTokenRefresh;
  @override
  Stream<PushData> get taps => _taps.stream;

  @override
  Stream<PushMessage> get received => FirebaseMessaging.onMessage
      .where((m) => m.notification?.title != null)
      .map((m) => (title: m.notification!.title!, body: m.notification!.body ?? '', data: m.data));

  /// Firebase shows nothing while the app is open, so the app does.
  @override
  Future<void> show(PushMessage m) async {
    final tag = pushTag(m.data);
    // the same chat's pop-up from Firebase, from when the app was closed
    await _tray.cancel(id: 0, tag: tag);
    await _tray.show(
      id: pushId(m.data),
      title: m.title,
      body: m.body,
      payload: jsonEncode(m.data),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          importance: Importance.high,
          priority: Priority.high,
          tag: tag,
          styleInformation: BigTextStyleInformation(m.body),
        ),
      ),
    );
  }
}
