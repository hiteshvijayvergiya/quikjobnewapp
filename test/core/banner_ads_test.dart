import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ads/banner_ads.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/ui/paged_list.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/l10n/l10n.dart';

const _unit = 'ca-app-pub-1234567890123456/1234567890';
final _now = DateTime.utc(2026, 12, 23);

PublicSettings _settings({bool enabled = true, String unit = _unit}) =>
    PublicSettings({'ads.enabled': enabled, 'ads.admob_banner_android': unit, 'ads.feed_every': 8});

Me _me({DateTime? adFreeUntil, bool personalised = true}) =>
    Me(id: 1, accountType: 'seeker', status: 'active', name: 'Asha', adFreeUntil: adFreeUntil, personalisedAds: personalised);

void main() {
  group('appBanner', () {
    test('no ad when ads are off, the unit is empty or malformed, or during no-ads time', () {
      expect(appBanner(_settings(enabled: false), null, now: _now), isNull);
      expect(appBanner(_settings(unit: ''), null, now: _now), isNull);
      expect(appBanner(_settings(unit: 'ca-pub-1234567890123456'), null, now: _now), isNull);
      expect(appBanner(_settings(), _me(adFreeUntil: DateTime.utc(2026, 12, 30)), now: _now), isNull);
    });

    test('ended no-ads time shows ads; guests and "personalised ads" off get non-personalised ones', () {
      final b = appBanner(_settings(), _me(adFreeUntil: DateTime.utc(2026, 12, 1)), now: _now, debug: false)!;
      expect((b.unit, b.nonPersonalised, b.feedEvery), (_unit, false, 8));
      expect(appBanner(_settings(), null, now: _now, debug: false)!.nonPersonalised, isTrue);
      expect(appBanner(_settings(), _me(personalised: false), now: _now, debug: false)!.nonPersonalised, isTrue);
    });

    test('debug builds use Google test unit, never the real one', () {
      expect(appBanner(_settings(), null, now: _now, debug: true)!.unit, testBannerUnit);
    });
  });

  test('feedAdPositions: every n-th item, never after the last', () {
    expect(feedAdPositions(20, 8), [7, 15]);
    expect(feedAdPositions(16, 8), [7]);
    expect(feedAdPositions(8, 8), isEmpty);
  });

  group('PagedList ads', () {
    Future<void> pump(WidgetTester tester, {required AppBanner? banner, required int count}) async {
      tester.view.physicalSize = const Size(800, 20000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appBannerProvider.overrideWithValue(banner),
            // consent never answers in a test: the slot keeps its placeholder box
            adsReadyProvider.overrideWith((ref) => Completer<bool>().future),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            theme: buildTheme(Brightness.light),
            home: Scaffold(
              body: PagedList<int>(
                queryKey: 'q',
                load: (_) async => ([for (var i = 0; i < count; i++) i], count),
                itemBuilder: (_, i) => SizedBox(height: 20, child: Text('item $i')),
                empty: const Text('empty'),
                // always 8, so the slots exist and must hide themselves when no ad may show
                adPlace: 'jobs_list',
                adEvery: 8,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets('a banner after every feed_every items, not after the last one', (tester) async {
      await pump(tester, banner: appBanner(_settings(), null, now: _now), count: 20);
      expect(find.text('item 19'), findsOneWidget);
      expect(find.text('Advertisement'), findsNWidgets(2));
      // the box is fixed before the ad arrives, so the list does not jump
      expect(tester.getSize(find.byType(BannerSlot).first).height, greaterThan(100));
    });

    testWidgets('no banner during no-ads time or with no unit', (tester) async {
      await pump(
        tester,
        banner: appBanner(_settings(), _me(adFreeUntil: DateTime.utc(2027)), now: _now),
        count: 20,
      );
      expect(find.text('item 19'), findsOneWidget);
      expect(find.text('Advertisement'), findsNothing);

      await pump(
        tester,
        banner: appBanner(_settings(unit: ''), null, now: _now),
        count: 20,
      );
      expect(find.text('Advertisement'), findsNothing);
    });
  });
}
