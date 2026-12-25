import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/paged_list.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/ads/ad_card.dart';
import 'package:quikjob/features/local_jobs/local_job_card.dart';
import 'package:quikjob/features/tools/tools_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

void main() {
  test('a kind of work, a tool and an area find their picture by slug', () {
    expect(localWorkArt('house-painter'), 'painter');
    expect(localWorkArt('data-entry'), 'data-entry');
    expect(localWorkArt('astrologer'), 'other-work');
    expect(localWorkArt(null), isNull);
    expect(toolArt('emi-calculator'), 'emi');
    // whole words only: "image-..." is not "age"
    expect(toolArt('image-resizer'), isNull);
    expect(verticalArt('cars'), 'categories/cars');
    expect(verticalArt(null), 'categories/services');
  });

  test('every seeded local-work category has its own picture, and it is in the app', () {
    // the slugs seeded in quikjobnew/api/src/db/seed-data/job-categories.json ("local")
    const seeded = 'driver delivery courier cook kitchen-helper waiter dishwasher housekeeping hotel-staff barista baker security-guard '
        'bouncer watchman maid cook-home babysitter caretaker cleaner sweeper electrician plumber carpenter painter welder mason mechanic '
        'ac-technician mobile-repair fitter fabricator construction helper loader factory-worker machine-operator warehouse packing '
        'office-boy receptionist telecaller data-entry cashier retail-sales salesman store-keeper beautician barber tailor gardener '
        'cobbler laundry photographer nurse ward-boy pharmacist lab-technician teacher trainer farm-worker dairy-worker customer-support other-work';
    final slugs = seeded.split(' ');
    expect(slugs.map(localWorkArt).toSet().length, slugs.length);
    expect(workPictures.where((n) => !File('assets/images/local-work/$n.webp').existsSync()), isEmpty);
  });

  // a missing picture shows as an empty space, not as an error: catch a wrong name here
  test('every picture named in the code is in the app', () {
    final named = RegExp(
      r"""(?:Art\(\s*|icon: |_MenuTile\(|_WebTile\(|art: |: )'((?:account|states|features|ui|tools|pins|categories)/[a-z0-9-]+)'""",
    );
    final scenes = RegExp(r"""(?:scene: |SceneBanner\(\s*)'([a-z-]+)'""");
    final missing = <String>{};
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
      final code = f.readAsStringSync();
      final names = [for (final m in named.allMatches(code)) m[1]!, for (final m in scenes.allMatches(code)) 'scenes/${m[1]}'];
      missing.addAll(names.where((n) => !File('assets/images/$n.webp').existsSync()));
    }
    expect(missing, isEmpty);
  });

  testWidgets('list cards: one across on a phone, two on a tablet', (tester) async {
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    final c = await testContainer(fakeApi({}));
    for (final (width, sideBySide) in [(400.0, false), (800.0, true)]) {
      tester.view.physicalSize = Size(width, 900);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            theme: buildTheme(Brightness.light),
            home: Scaffold(
              body: PagedList<String>(
                key: ValueKey(width),
                queryKey: width,
                load: (_) async => (['one', 'two', 'three'], 3),
                itemBuilder: (_, s) => Card(child: Text(s)),
                empty: const Text('none'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text('one')).dy == tester.getTopLeft(find.text('two')).dy, sideBySide);
      expect(find.text('three'), findsOneWidget);
    }
  });
}
