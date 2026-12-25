import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ads/banner_ads.dart';
import 'package:quikjob/core/config/app_update.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/bootstrap/update_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

PublicSettings _s({String min = '', String latest = '', String iosMin = ''}) => PublicSettings({
  'app.android_min_version': min,
  'app.android_latest_version': latest,
  'app.ios_min_version': iosMin,
  'app.ios_latest_version': '',
});

Widget _app(Widget home, {Locale locale = const Locale('en')}) => ProviderScope(
  child: MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    home: home,
  ),
);

void main() {
  group('appUpdateFor', () {
    test('compares dotted versions by number', () {
      expect(compareVersions('2.10.0', '2.9.3'), 1);
      expect(compareVersions('1.1', '1.1.0'), 0);
      expect(compareVersions('1.0.9', '1.1'), -1);
    });

    test('force below the lowest, soft below the newest, nothing otherwise', () {
      expect(
        appUpdateFor(
          _s(min: '1.2.0', latest: '1.3.0'),
          ios: false,
          version: '1.1.9',
        ),
        AppUpdate.force,
      );
      expect(
        appUpdateFor(
          _s(min: '1.2.0', latest: '1.3.0'),
          ios: false,
          version: '1.2.5',
        ),
        AppUpdate.soft,
      );
      expect(
        appUpdateFor(
          _s(min: '1.2.0', latest: '1.3.0'),
          ios: false,
          version: '1.3.0',
        ),
        AppUpdate.none,
      );
      // each platform has its own versions; empty settings or an unknown version never block
      expect(appUpdateFor(_s(iosMin: '9.0'), ios: false, version: '1.0.0'), AppUpdate.none);
      expect(appUpdateFor(_s(iosMin: '9.0'), ios: true, version: '1.0.0'), AppUpdate.force);
      expect(appUpdateFor(_s(min: '1.2.0'), ios: false, version: ''), AppUpdate.none);
    });
  });

  test('app.ads_on off hides the app banner only', () {
    final s = PublicSettings({
      'ads.enabled': true,
      'app.ads_on': false,
      'ads.admob_banner_android': 'ca-app-pub-1234567890123456/1234567890',
      'ads.feed_every': 8,
    });
    expect(appBanner(s, null, now: DateTime.utc(2026, 12, 25)), isNull);
  });

  testWidgets('the forced update screen names the app and offers the store', (tester) async {
    await tester.pumpWidget(
      _app(UpdateScreen(settings: PublicSettings({'general.site_name': 'QuikJob', 'app.android_store_url': 'http://not-https'}))),
    );
    await tester.pumpAndSettle();
    expect(find.text('Update QuikJob to go on'), findsOneWidget);
    await tester.tap(find.text('Update now'));
    await tester.pumpAndSettle();
    // a store link that is not https is never opened
    expect(find.text('Could not open the app store. Update the app from there.'), findsOneWidget);
  });

  testWidgets('the soft prompt can be closed for this run', (tester) async {
    await tester.pumpWidget(
      _app(
        SoftUpdate(
          settings: const PublicSettings({}),
          child: const Scaffold(body: Text('home')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('A new version is ready'), findsOneWidget);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(find.text('A new version is ready'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('update texts fit in every language', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        _app(
          UpdateScreen(key: UniqueKey(), settings: const PublicSettings({})),
          locale: locale,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
