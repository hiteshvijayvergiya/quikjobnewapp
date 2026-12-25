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

Future<void> _show(WidgetTester tester, Map<String, dynamic> job, {Locale? locale, Object? courses, List<String>? asked}) async {
  final c = await testContainer(
    fakeApi({
      '/v1/jobs/cook-21': (_) => ok(job),
      '/v1/courses': (req) {
        asked?.add(req.url.query);
        return courses == null ? apiError(500, 'internal', 'Broken') : ok(courses);
      },
    }),
  );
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
    expect(tester.getTopLeft(find.text('Phone call')).dy, lessThan(tester.getTopLeft(find.text('HR round')).dy));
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

  group('courses for the skills of the job', () {
    final job = _job({
      'skills': [
        {'slug': 'baking', 'name': 'Baking'},
        {'slug': 'food-safety', 'name': 'Food safety'},
      ],
    });
    final course = {
      'slug': 'bake-bread',
      'title': 'Bake bread at home',
      'provider': 'Test Academy',
      'level': 'beginner',
      'language': 'hi_Latn',
      'price': null,
      'currency': 'INR',
      'paidLink': true,
    };

    testWidgets('show with their price, and say when the link is paid', (tester) async {
      final asked = <String>[];
      await _show(tester, job, courses: [course], asked: asked);
      expect(Uri.splitQueryString(asked.single)['skills'], 'baking,food-safety');
      expect(find.text('Learn these skills'), findsOneWidget);
      expect(find.text('Bake bread at home'), findsOneWidget);
      expect(find.text('Free'), findsOneWidget);
      expect(find.textContaining('Hinglish'), findsOneWidget);
      expect(find.text('Paid link: we may earn if you join'), findsOneWidget);
    });

    testWidgets('leave no trace when there are none', (tester) async {
      await _show(tester, job, courses: const <Object>[]);
      expect(find.text('Learn these skills'), findsNothing);
    });

    testWidgets('leave no trace when the list fails', (tester) async {
      await _show(tester, job);
      expect(find.text('Learn these skills'), findsNothing);
      expect(find.text('Cook'), findsOneWidget);
    });
  });
}
