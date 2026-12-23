import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/validation/validators.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

void main() {
  test('by country: Hinglish in India (region or IST clock), Hindi on a Hindi phone, English elsewhere', () {
    const ist = Duration(hours: 5, minutes: 30);
    expect(autoLocale(const Locale('en', 'IN'), utcOffset: Duration.zero), hinglish);
    expect(autoLocale(const Locale('en', 'US'), utcOffset: ist), hinglish);
    expect(autoLocale(const Locale('hi', 'IN'), utcOffset: ist), const Locale('hi'));
    expect(autoLocale(const Locale('en', 'US'), utcOffset: const Duration(hours: -5)), const Locale('en'));
    expect(autoLocale(const Locale('en', 'AE'), utcOffset: const Duration(hours: 4)), const Locale('en'));
    expect(autoLocale(const Locale('ta', 'LK'), utcOffset: Duration.zero), const Locale('en'));
  });

  test('the saved language is read back; an unknown one goes back to auto', () async {
    final hi = await testContainer(fakeApi({}), prefs: {'app.locale': 'hi'});
    expect(hi.read(localeProvider), const Locale('hi'));
    final latn = await testContainer(fakeApi({}), prefs: {'app.locale': 'hi-Latn'});
    expect(latn.read(localeProvider), hinglish);
    final odd = await testContainer(fakeApi({}), prefs: {'app.locale': 'xx'});
    expect(odd.read(localeProvider), isNull);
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

    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();

    expect(c.read(prefsProvider).getString('app.locale'), 'hi');
    expect(find.text('भाषा'), findsOneWidget);
    expect(find.text('अकाउंट'), findsWidgets); // app bar and tab
    expect(find.text('Account'), findsNothing);
    // code without a BuildContext follows too
    expect(Validators.email(''), 'अपना ईमेल डालें।');

    await tester.tap(find.text('Hinglish'));
    await tester.pumpAndSettle();
    expect(c.read(prefsProvider).getString('app.locale'), 'hi-Latn');
    expect(find.text('Account'), findsWidgets); // an English word Hinglish keeps
    expect(find.text('अकाउंट'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, lookupAppLocalizations(hinglish).accountLanguageSystem));
    await tester.pumpAndSettle();
    expect(c.read(prefsProvider).getString('app.locale'), isNull);
    // auto is pinned to English in tests
    expect(find.text('Language'), findsOneWidget);
    expect(Validators.email(''), 'Enter your email.');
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
}
