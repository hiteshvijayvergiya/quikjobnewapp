import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/app/router.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/preferences_screen.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/notifications/push.dart';
import 'package:quikjob/features/notifications/push_phone.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

class _Phone implements PushPhone {
  _Phone({this.isAllowed = true, this.answer = true});
  bool isAllowed, answer;
  var asked = 0, settingsOpened = 0, deleted = 0;
  final shown = <PushMessage>[];
  final newTokensCtl = StreamController<String>.broadcast();
  final receivedCtl = StreamController<PushMessage>.broadcast();
  final tapsCtl = StreamController<PushData>();

  @override
  Future<bool> get ready async => true;
  @override
  Future<bool> allowed() async => isAllowed;
  @override
  Future<bool> ask() async {
    asked++;
    return isAllowed = answer;
  }

  @override
  Future<void> openSettings() async => settingsOpened++;
  @override
  Future<String?> token() async => 'token-1';
  @override
  Future<void> deleteToken() async => deleted++;
  @override
  Stream<String> get newTokens => newTokensCtl.stream;
  @override
  Stream<PushMessage> get received => receivedCtl.stream;
  @override
  Stream<PushData> get taps => tapsCtl.stream;
  @override
  Future<void> show(PushMessage m) async => shown.add(m);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// What the API was told: a token, or null for "no more pushes".
  late List<String?> sent;
  late bool apiDown;
  setUp(() {
    sent = [];
    apiDown = false;
  });

  Future<ProviderContainer> start(_Phone phone, {Map<String, Object> prefs = const {}, String? token = 't1'}) async {
    final c = await testContainer(
      fakeApi({
        '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
        '/v1/auth/logout': (_) => apiDown ? apiError(500, 'internal', 'Down') : ok({'ok': true}),
        '/v1/me/notifications/unread-count': (_) => ok({'unreadCount': 0}),
        '/v1/me/push-token': (http.Request r) {
          if (apiDown) return apiError(500, 'internal', 'Down');
          sent.add(r.method == 'PUT' ? (jsonDecode(r.body) as Map)['token'] as String : null);
          return ok({'ok': true});
        },
      }),
      token: token,
      prefs: prefs,
      overrides: [pushPhoneProvider.overrideWithValue(phone), chatLiveProvider.overrideWithValue(null)],
    );
    addTearDown(c.dispose);
    await c.read(sessionProvider.future);
    c.listen(pushProvider, (_, _) {});
    return c;
  }

  test('signed in: asks once, gives the API the token, and follows a new token', () async {
    final phone = _Phone(isAllowed: false);
    final c = await start(phone);
    expect(await c.read(pushProvider.future), PushState.on);
    expect(phone.asked, 1);
    expect(sent, ['token-1']);
    phone.newTokensCtl.add('token-2');
    await pumpEventQueue();
    expect(sent, ['token-1', 'token-2']);
  });

  test('a "no" is not asked again; allowing it in the phone settings turns it on', () async {
    final phone = _Phone(isAllowed: false, answer: false);
    final c = await start(phone);
    expect(await c.read(pushProvider.future), PushState.blocked);
    c.invalidate(pushProvider);
    expect(await c.read(pushProvider.future), PushState.blocked);
    expect(phone.asked, 1);
    expect(sent, isEmpty);
    phone.isAllowed = true;
    await c.read(pushProvider.notifier).recheck();
    expect(c.read(pushProvider).value, PushState.on);
    expect(sent, ['token-1']);
  });

  test('turning off tells the API and stays off after a restart, for this person only', () async {
    final c = await start(_Phone());
    await c.read(pushProvider.future);
    await c.read(pushProvider.notifier).turnOff();
    expect((c.read(pushProvider).value, sent.last), (PushState.off, null));
    c.invalidate(pushProvider);
    expect(await c.read(pushProvider.future), PushState.off);
    final other = await start(_Phone(), prefs: {'push.off': 99});
    expect(await other.read(pushProvider.future), PushState.on);
  });

  test('a failed change keeps the state and throws', () async {
    final c = await start(_Phone());
    await c.read(pushProvider.future);
    apiDown = true;
    await expectLater(c.read(pushProvider.notifier).turnOff(), throwsException);
    expect(c.read(pushProvider).value, PushState.on);
  });

  test('offline at the start: the token goes up when the person comes back to the app', () async {
    apiDown = true;
    final c = await start(_Phone());
    expect(await c.read(pushProvider.future), PushState.on);
    apiDown = false;
    await c.read(pushProvider.notifier).recheck();
    await c.read(pushProvider.notifier).recheck();
    expect(sent, ['token-1']);
  });

  test('signing out ends pushes on this phone even when the API cannot be reached; guests never get a token', () async {
    final phone = _Phone();
    final c = await start(phone);
    await c.read(pushProvider.future);
    apiDown = true;
    await c.read(sessionProvider.notifier).logout();
    expect(await c.read(pushProvider.future), PushState.unavailable);
    expect(phone.deleted, 1);

    final guest = _Phone(isAllowed: false);
    final g = await start(guest, token: null);
    expect(await g.read(pushProvider.future), PushState.unavailable);
    expect((guest.asked, guest.deleted), (0, 0));
  });

  test('pushPath and pushTag read what the API sends', () {
    expect(pushPath({'template': 'notification', 'notificationId': '7', 'link': '/my-ads', 'url': '/n/7'}), '/my-ads');
    expect(pushPath({'template': 'notification', 'notificationId': '7', 'link': '', 'url': '/n/7'}), '/notifications');
    expect(pushPath({'template': 'chat.message', 'conversationId': '4', 'url': '/chats/4'}), '/chats/4');
    expect(pushTag({'conversationId': '4'}), 'chat-4');
    expect(pushTag({'notificationId': '7'}), 'n-7');
    // the plugin gives pop-ups with one number the same tap link
    final ids = [
      for (final n in ['1', '2', '1073741822']) ...[
        pushId({'conversationId': n}),
        pushId({'notificationId': n}),
      ],
      0,
    ];
    expect(ids.toSet(), hasLength(ids.length));
    expect(ids.every((i) => i >= 0 && i <= 0x7fffffff), isTrue);
  });

  testWidgets('a tap opens its page once the splash is gone; an open chat gets no pop-up', (tester) async {
    final phone = _Phone();
    final c = await start(phone, prefs: {'onboarding.done': true});
    phone.tapsCtl.add({'notificationId': '7', 'link': '/tools', 'url': '/n/7'});
    await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    final router = c.read(routerProvider);
    expect(router.state.uri.path, '/tools');

    PushMessage chat(int id) => (title: 'Asha', body: 'Hi', data: {'conversationId': '$id', 'url': '/chats/$id'});
    unawaited(router.push('/chats/4'));
    await tester.pump(const Duration(seconds: 1));
    phone.receivedCtl
      ..add(chat(4))
      ..add(chat(5));
    await tester.pump();
    expect(phone.shown.map((m) => m.data['url']), ['/chats/5']);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('settings card: turn off, turn on, and the way to the phone settings, without overflow in any language', (tester) async {
    final phone = _Phone();
    final c = await start(phone);
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Future<void> pump(Locale locale) async {
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            theme: buildTheme(Brightness.light),
            home: const Scaffold(body: SingleChildScrollView(child: PushDeviceCard())),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await pump(const Locale('en'));
    await tester.tap(find.text('Turn off'));
    await tester.pumpAndSettle();
    expect(sent.last, isNull);
    await tester.tap(find.text('Turn on'));
    await tester.pumpAndSettle();
    expect(sent.last, 'token-1');

    phone.isAllowed = false;
    await c.read(pushProvider.notifier).recheck();
    for (final locale in AppLocalizations.supportedLocales) {
      await pump(locale);
      expect(find.text(lookupAppLocalizations(locale).pushBlocked), findsOneWidget);
    }
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    expect(phone.settingsOpened, 1);
  });
}
