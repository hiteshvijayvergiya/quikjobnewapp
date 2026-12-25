import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';
import 'package:quikjob/features/auth/session.dart';
import 'package:quikjob/features/chats/chat_live.dart';
import 'package:quikjob/features/matching/matching_screens.dart';
import 'package:quikjob/l10n/l10n.dart';

import '../helpers.dart';

Map<String, dynamic> _job(int id) => {
  'id': id,
  'slug': 'driver-$id',
  'title': 'Van driver $id',
  'company': {'name': 'Asha Travels', 'verified': true},
  'city': {'slug': 'indore', 'name': 'Indore'},
};

Future<ProviderContainer> _signedIn(Map<String, http.Response Function(http.Request)> routes) async {
  final c = await testContainer(
    fakeApi({
      '/v1/auth/me': (_) => ok({'id': 3, 'accountType': 'seeker', 'status': 'active', 'name': 'Ravi Kumar'}),
      ...routes,
    }),
    token: 't1',
    overrides: [chatLiveProvider.overrideWithValue(null)],
  );
  addTearDown(c.dispose);
  await c.read(sessionProvider.future);
  return c;
}

Widget _host(ProviderContainer c, String start) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    theme: buildTheme(Brightness.light),
    routerConfig: GoRouter(
      initialLocation: start,
      routes: [
        GoRoute(path: '/employee/jobs-for-you', builder: (_, _) => const JobsForYouScreen()),
        GoRoute(path: '/employee/invites', builder: (_, _) => const InvitesScreen()),
        GoRoute(path: '/employee/profile', builder: (_, _) => const Scaffold(body: Text('Profile'))),
      ],
    ),
  ),
);

void main() {
  testWidgets('invitations: accept sends the answer and the list loads again', (tester) async {
    final answers = <Object?>[];
    var status = 'pending';
    final c = await _signedIn({
      '/v1/me/invites': (_) => ok(
        [
          {'id': 9, 'status': status, 'message': 'Your driving fits us', 'job': _job(31), 'createdAt': '2026-12-20T10:00:00Z'},
        ],
        meta: {'total': 1},
      ),
      '/v1/me/profile-views': (_) => ok({'companies': 4, 'days': 30}),
      '/v1/me/invites/9/answer': (req) {
        answers.add(jsonDecode(req.body));
        status = 'accepted';
        return ok({'id': 9, 'status': 'accepted'});
      },
    });
    await tester.pumpWidget(_host(c, '/employee/invites'));
    await tester.pumpAndSettle();

    expect(find.text('Van driver 31'), findsOneWidget);
    expect(find.text('Your driving fits us'), findsOneWidget);
    expect(find.text('Companies that opened your profile in the last 30 days: 4'), findsOneWidget);
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();
    expect(answers, [
      {'accept': true},
    ]);
    expect(find.text('Accept'), findsNothing);
  });

  testWidgets('jobs for you: a thin profile asks to fill it in', (tester) async {
    final c = await _signedIn({
      '/v1/me/jobs-for-you': (_) => ok(const <Object>[], meta: {'total': 0, 'thinProfile': true}),
    });
    await tester.pumpWidget(_host(c, '/employee/jobs-for-you'));
    await tester.pumpAndSettle();
    expect(find.text('Add your skills and the job you want, and we will pick jobs for you.'), findsOneWidget);
    await tester.tap(find.text('Fill in your profile'));
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsOneWidget);
  });
}
