import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/router.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/account/account_screen.dart';
import 'package:quikjob/features/home/home_screen.dart';
import 'package:quikjob/features/tools/site_page.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

void main() {
  testWidgets('a link to a website-only page goes to the browser and leaves home behind', (tester) async {
    final opened = mockBrowser(tester);
    final c = await testContainer(fakeApi({}), prefs: {'onboarding.done': true});
    final router = c.read(routerProvider);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp.router(localizationsDelegates: appLocalizationsDelegates, theme: buildTheme(Brightness.light), routerConfig: router),
      ),
    );
    for (final page in [...webPages, 'area/indore/vijay-nagar']) {
      opened.clear();
      router.go('/$page');
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(opened, ['open https://quikjob.in/$page']);
      expect(find.byType(HomeScreen), findsOneWidget, reason: page);
    }
    // links in mails keep their key; pages the app has never heard of and root pages that are no tool open too
    for (final link in ['/unsubscribe?u=7&k=abc', '/auth/reset-password?token=t0k', '/some/new/page', '/jobs-in-pune?page=2']) {
      opened.clear();
      router.go(link);
      // one more than above: a root page is looked up as a tool first
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(opened, ['open https://quikjob.in$link']);
      expect(find.byType(HomeScreen), findsOneWidget, reason: link);
    }
  });

  testWidgets('account menu: help, safety, disclaimer, privacy and terms open the website; so does a notification link', (tester) async {
    final opened = mockBrowser(tester);
    tester.view.physicalSize = const Size(400, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = await testContainer(fakeApi({}));
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(localizationsDelegates: appLocalizationsDelegates, theme: buildTheme(Brightness.light), home: const AccountScreen()),
      ),
    );
    await tester.pumpAndSettle();
    for (final label in ['Help and support', 'Safety tips', 'Disclaimer and sources', 'Privacy policy', 'Terms and conditions']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }
    expect(opened, [
      for (final p in ['support', 'safety', 'disclaimer', 'privacy', 'terms']) 'open https://quikjob.in/$p',
    ]);

    opened.clear();
    late WidgetRef ref;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          home: Consumer(
            builder: (_, r, _) {
              ref = r;
              return const Scaffold();
            },
          ),
        ),
      ),
    );
    await openInternalLink(tester.element(find.byType(Scaffold)), ref, '/safety');
    expect(opened, ['open https://quikjob.in/safety']);
  });
}
