import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/core/config/enum_labels.g.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/jobs/job_detail_screen.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _job([Map<String, dynamic> extra = const {}]) => {
  'id': 21,
  'slug': 'cook-21',
  'title': 'Cook',
  'description': 'Cook lunch for forty people.',
  'company': {'name': 'Nimbus'},
  'applyOpen': true,
  ...extra,
};

Future<void> _show(WidgetTester tester, Map<String, dynamic> job, {Locale? locale}) async {
  final c = await testContainer(fakeApi({'/v1/jobs/cook-21': (_) => ok(job)}));
  if (locale != null) await c.read(localeProvider.notifier).set(locale);
  tester.view.physicalSize = const Size(400, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationsDelegates,
        theme: buildTheme(Brightness.light),
        home: const JobDetailScreen(slug: 'cook-21'),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows perks, the interview rounds in order and the documents to bring', (tester) async {
    await _show(
      tester,
      _job({
        'perks': ['food'],
        'interviewSteps': ['phone', 'hr'],
        'documents': ['resume'],
      }),
    );
    expect(find.text('What you get'), findsOneWidget);
    expect(find.text('How the interview goes'), findsOneWidget);
    expect(find.text('Documents to bring'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Phone')).dy, lessThan(tester.getTopLeft(find.text('Hr')).dy));
  });

  group('a walk-in', () {
    final job = _job({
      'hiringType': 'walk_in',
      'employmentType': 'full_time',
      'hiringDetails': {'venue_address': 'Plot 4, Vijay Nagar', 'walkin_from': '2027-01-05', 'walkin_to': ' '},
      'perks': ['food'],
    });
    testWidgets('shows where and when', (tester) async {
      await _show(tester, job);
      expect(find.text('Venue address'), findsOneWidget);
      expect(find.text('Plot 4, Vijay Nagar'), findsOneWidget);
      expect(find.text('5 Jan 2027'), findsOneWidget);
      expect(find.text('Walkin to'), findsNothing);
    });

    testWidgets('has its labels in the picked language', (tester) async {
      await _show(tester, job, locale: const Locale('hi'));
      expect(find.text('वॉक-इन'), findsOneWidget);
      expect(find.text('वॉक-इन की जगह / पता'), findsOneWidget);
      expect(find.text(enumLabels['hi']!['EmploymentType']!['full_time']!), findsOneWidget);
      expect(find.text(enumLabels['hi']!['JobPerk']!['food']!), findsOneWidget);
    });
  });

  testWidgets('leaves those sections out when the job has none', (tester) async {
    await _show(tester, _job());
    expect(find.text('Cook'), findsOneWidget);
    expect(find.text('What you get'), findsNothing);
    expect(find.text('How the interview goes'), findsNothing);
    expect(find.text('Documents to bring'), findsNothing);
  });
}
