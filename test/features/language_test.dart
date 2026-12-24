import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/validation/validators.dart';
import 'package:quikjob/features/account/account_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

void main() {
  test("by phone and country: the phone's language if the app has it, else Hinglish in India, else English", () {
    const ist = Duration(hours: 5, minutes: 30);
    expect(autoLocale(const Locale('en', 'IN'), utcOffset: Duration.zero), hinglish);
    expect(autoLocale(const Locale('en', 'US'), utcOffset: ist), hinglish);
    expect(autoLocale(const Locale('hi', 'IN'), utcOffset: ist), const Locale('hi'));
    expect(autoLocale(const Locale('en', 'US'), utcOffset: const Duration(hours: -5)), const Locale('en'));
    expect(autoLocale(const Locale('en', 'AE'), utcOffset: const Duration(hours: 4)), const Locale('en'));
    expect(autoLocale(const Locale('fr', 'FR'), utcOffset: Duration.zero), const Locale('en'));
    expect(autoLocale(const Locale('fr', 'IN'), utcOffset: ist), hinglish);
    // every Indian language the app has, from a phone set to it, even outside India
    for (final code in ['bn', 'te', 'mr', 'ml', 'pa', 'ur']) {
      expect(autoLocale(Locale(code, 'IN'), utcOffset: ist), Locale(code), reason: code);
    }
    expect(autoLocale(const Locale('bn', 'BD'), utcOffset: const Duration(hours: 6)), const Locale('bn'));
  });

  test('every language has its own name and a fixed place: English, Hinglish, Hindi first', () {
    expect(appLanguages.take(3), [const Locale('en'), hinglish, const Locale('hi')]);
    expect(appLanguages, unorderedEquals(AppLocalizations.supportedLocales));
    final names = appLanguages.map(languageName).toList();
    expect(names.toSet(), hasLength(names.length), reason: 'no two languages share a name');
    expect(languageName(const Locale('bn')), 'বাংলা');
    expect(languageName(const Locale('te')), 'తెలుగు');
    expect(languageName(const Locale('mr')), 'मराठी');
    expect(languageName(const Locale('ur')), 'اردو');
  });

  test('the saved language is read back; an unknown one goes back to auto', () async {
    final hi = await testContainer(fakeApi({}), prefs: {'app.locale': 'hi'});
    expect(hi.read(localeProvider), const Locale('hi'));
    final latn = await testContainer(fakeApi({}), prefs: {'app.locale': 'hi-Latn'});
    expect(latn.read(localeProvider), hinglish);
    final odd = await testContainer(fakeApi({}), prefs: {'app.locale': 'xx'});
    expect(odd.read(localeProvider), isNull);
  });

  test('languages staff turned off are not offered, and a phone that used one shows English', () async {
    expect(offeredLanguages(const {}), appLanguages);
    final c = await testContainer(
      fakeApi({
        '/v1/settings/public': (_) => ok({...settingsJson, 'general.languages': 'hi_Latn, ta'}),
      }),
      prefs: {'app.locale': 'hi'},
    );
    addTearDown(c.dispose);
    expect(c.read(offeredLanguagesProvider), [const Locale('en'), hinglish, const Locale('ta')]);
    expect(c.read(screenLocaleProvider), const Locale('en'));
    await c.read(localeProvider.notifier).set(hinglish);
    expect(c.read(screenLocaleProvider), hinglish);
  });

  testWidgets('Account: switching to Hindi changes the app and is saved; System default clears it', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/jobs': (_) => ok(<Object>[], meta: {'page': 1, 'size': 8, 'total': 0}),
        '/v1/listings': (_) => ok(<Object>[], meta: {'page': 1, 'size': 8, 'total': 0}),
      }),
      prefs: {'onboarding.done': true},
    );
    addTearDown(c.dispose);
    // tall enough that the whole Account list fits without scrolling
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
    await tester.pumpAndSettle();

    Future<void> pick(String name) async {
      await tester.tap(find.byType(LanguagePicker));
      await tester.pumpAndSettle();
      await tester.tap(find.text(name).last);
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    await pick('हिन्दी');

    expect(c.read(prefsProvider).getString('app.locale'), 'hi');
    expect(find.text('भाषा'), findsOneWidget);
    expect(find.text('अकाउंट'), findsWidgets); // app bar and tab
    expect(find.text('Account'), findsNothing);
    // code without a BuildContext follows too
    expect(Validators.email(''), 'अपना ईमेल डालें।');

    await pick('Hinglish');
    expect(c.read(prefsProvider).getString('app.locale'), 'hi-Latn');
    expect(find.text('Account'), findsWidgets); // an English word Hinglish keeps
    expect(find.text('अकाउंट'), findsNothing);

    await pick(lookupAppLocalizations(hinglish).accountLanguageSystem);
    expect(c.read(prefsProvider).getString('app.locale'), isNull);
    // auto is pinned to English in tests
    expect(find.text('Language'), findsOneWidget);
    expect(Validators.email(''), 'Enter your email.');

    await pick('বাংলা');
    expect(c.read(prefsProvider).getString('app.locale'), 'bn');
    expect(find.text('ভাষা'), findsOneWidget);
  });

  testWidgets('with no pick, an Indian phone opens in Hinglish', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/jobs': (_) => ok(<Object>[], meta: {'page': 1, 'size': 8, 'total': 0}),
        '/v1/listings': (_) => ok(<Object>[], meta: {'page': 1, 'size': 8, 'total': 0}),
      }),
      prefs: {'onboarding.done': true},
      autoLocale: hinglish,
    );
    addTearDown(c.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
    await tester.pumpAndSettle();
    expect(appL10n.localeName, 'hi_Latn');
    expect(Validators.email(''), lookupAppLocalizations(hinglish).valEmailEmpty);
    expect(Validators.email(''), isNot('Enter your email.'));
    // Material's own words stay in English, not Devanagari
    final material = MaterialLocalizations.of(tester.element(find.byType(Scaffold).first));
    expect(material.remainingTextFieldCharacterCount(5), '5 characters remaining');
    expect(material.tabLabel(tabIndex: 1, tabCount: 5), 'Tab 1 of 5');
  });

  testWidgets('Urdu reads right to left and the home and account screens fit a 360 dp phone', (tester) async {
    final c = await testContainer(
      fakeApi({
        '/v1/jobs': (_) => ok(<Object>[], meta: {'page': 1, 'size': 8, 'total': 0}),
        '/v1/listings': (_) => ok(<Object>[], meta: {'page': 1, 'size': 8, 'total': 0}),
      }),
      prefs: {'onboarding.done': true, 'app.locale': 'ur'},
    );
    addTearDown(c.dispose);
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(UncontrolledProviderScope(container: c, child: const QuikJobApp()));
    await tester.pumpAndSettle();

    final ur = lookupAppLocalizations(const Locale('ur'));
    expect(Directionality.of(tester.element(find.byType(Scaffold).first)), TextDirection.rtl);
    // an overflow stripe is reported as an exception, so any would fail here
    expect(tester.takeException(), isNull);

    await tester.tap(find.text(ur.navAccount).last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byType(LanguagePicker), 300, scrollable: find.byType(Scrollable).last);
    await tester.pumpAndSettle();
    expect(find.text(ur.accountLanguage), findsOneWidget);
    expect(tester.takeException(), isNull);

    // the sheet lists every language, each in its own script, and scrolls instead of overflowing
    await tester.tap(find.byType(LanguagePicker));
    await tester.pumpAndSettle();
    expect(find.text('Hinglish'), findsOneWidget);
    expect(find.text('اردو'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
