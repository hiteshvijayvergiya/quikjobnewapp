import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/app/router.dart';

String? go(String path, {bool ready = true, bool signedIn = false, bool onboarded = true}) =>
    redirectFor(uri: Uri.parse(path), ready: ready, signedIn: signedIn, onboarded: onboarded);

void main() {
  test('everything waits on the splash until start-up data is in, keeping the target', () {
    expect(go('/jobs/react-dev-1', ready: false), '/splash?from=%2Fjobs%2Freact-dev-1');
    expect(go('/splash', ready: false), isNull);
  });

  test('after the splash: the kept target, or onboarding on the very first run', () {
    expect(go('/splash?from=%2Fad%2Fsofa'), '/ad/sofa');
    expect(go('/splash'), '/');
    expect(go('/splash', onboarded: false), '/onboarding');
    // a deep link is not interrupted by onboarding
    expect(go('/splash?from=%2Fjobs%2Fx', onboarded: false), '/jobs/x');
    // never a full URL from outside
    expect(go('/splash?from=https%3A%2F%2Fevil.example'), '/');
  });

  test('account pages ask to sign in and come back', () {
    expect(go('/jobs/react-dev-1/apply'), '/auth/login?from=%2Fjobs%2Freact-dev-1%2Fapply');
    expect(go('/jobs/react-dev-1/apply', signedIn: true), isNull);
    expect(go('/auth/verify-otp?purpose=verify_phone'), startsWith('/auth/login?from='));
    expect(go('/account/password'), startsWith('/auth/login'));
  });

  test('public pages stay open when signed out', () {
    for (final p in ['/', '/jobs', '/jobs/react-dev-1', '/ads/cars', '/ad/sofa', '/account', '/auth/login']) {
      expect(go(p), isNull, reason: p);
    }
  });
}
