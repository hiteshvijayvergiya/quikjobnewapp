import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/features/auth/other_sign_ins.dart';

void main() {
  test('the S256 challenge matches the RFC 7636 example', () {
    expect(challengeOf('dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk'), 'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM');
  });

  test('a verifier is 43 url-safe characters and new each time', () {
    final a = newVerifier(), b = newVerifier();
    expect(a, matches(RegExp(r'^[A-Za-z0-9_-]{43}$')));
    expect(a, isNot(b));
  });
}
