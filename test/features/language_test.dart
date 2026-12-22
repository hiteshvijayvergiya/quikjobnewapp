import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/app.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/app/providers.dart';
import 'package:quikjob/core/validation/validators.dart';

import '../helpers.dart';

void main() {
  test('the saved language is read back; an unknown one follows the phone', () async {
    final hi = await testContainer(fakeApi({}), prefs: {'app.locale': 'hi'});
    expect(hi.read(localeProvider), const Locale('hi'));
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

    await tester.tap(find.text('फ़ोन की भाषा'));
    await tester.pumpAndSettle();
    expect(c.read(prefsProvider).getString('app.locale'), isNull);
    // the test device is English
    expect(find.text('Language'), findsOneWidget);
    expect(Validators.email(''), 'Enter your email.');
  });
}
