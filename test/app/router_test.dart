import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/app/router.dart';

String? go(String path, {bool ready = true, bool signedIn = false, bool onboarded = true}) =>
    redirectFor(uri: Uri.parse(path), ready: ready, signedIn: signedIn, onboarded: onboarded);

void main() {
  test('everything waits on the splash until start-up data is in, keeping the target', () {
    expect(go('/jobs/react-dev-1', ready: false), '/splash?from=%2Fjobs%2Freact-dev-1');
    expect(go('/splash', ready: false), isNull);
    // a link that starts the app carries the site's address
    expect(go('https://quikjob.in/jobs?q=cook', ready: false), '/splash?from=%2Fjobs%3Fq%3Dcook');
    expect(go('https://quikjob.in', ready: false), '/splash?from=%2F');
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
    // a chat link (from a notification) needs the account; the Chats tab itself shows its own sign-in prompt
    expect(go('/chats/9'), '/auth/login?from=%2Fchats%2F9');
    expect(go('/chats/9', signedIn: true), isNull);
    // posting and the poster's own posts; a post's own page stays public
    expect(go('/local-jobs/post'), '/auth/login?from=%2Flocal-jobs%2Fpost');
    expect(go('/local-jobs/my/4/edit'), startsWith('/auth/login?from='));
    expect(go('/local-jobs/post/driver-needed-indore'), isNull);
    // the Post tab, the seller's ads and the saved lists
    expect(go('/post?vertical=cars'), '/auth/login?from=%2Fpost%3Fvertical%3Dcars');
    expect(go('/my-ads/7/edit'), startsWith('/auth/login?from='));
    expect(go('/saved/ads'), startsWith('/auth/login?from='));
    expect(go('/employee/saved-jobs'), startsWith('/auth/login?from='));
    expect(go('/post', signedIn: true), isNull);
  });

  test('public pages stay open when signed out', () {
    for (final p in ['/', '/jobs', '/jobs/react-dev-1', '/ads/cars', '/ad/sofa', '/account', '/chats', '/auth/login']) {
      expect(go(p), isNull, reason: p);
    }
  });
}
