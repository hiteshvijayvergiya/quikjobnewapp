import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/core/config/public_settings.dart';
import 'package:quikjob/core/format.dart';
import 'package:quikjob/core/validation/validators.dart';

void main() {
  // the defaults in shared/src/settings.ts
  const india = Validators(
    PublicSettings({
      'accounts.password_min': 8,
      'accounts.password_max': 128,
      'accounts.phone_country_code': '91',
      'accounts.phone_pattern': r'^[6-9]\d{9}$',
      'accounts.phone_example': '9876543210',
      'accounts.otp_length': 6,
    }),
  );

  group('phone (normalizePhone + pattern from settings)', () {
    test('country code, 00 prefix, trunk zero and spaces all reduce to the stored form', () {
      for (final raw in ['+91 98765-43210', '0091 9876543210', '09876543210', '9876543210', '(98765) 43210']) {
        expect(india.normalizePhone(raw), '9876543210', reason: raw);
        expect(india.phone(raw), isNull, reason: raw);
      }
    });

    test('the pattern from settings decides, with the example in the message', () {
      expect(india.phone('5876543210'), 'Enter a valid mobile number, like 9876543210.');
      expect(india.phone('98765'), isNotNull);
      expect(india.phone(''), 'Enter your mobile number.');
    });

    test('another country is only a settings change', () {
      const uae = Validators(
        PublicSettings({'accounts.phone_country_code': '971', 'accounts.phone_pattern': r'^5\d{8}$', 'accounts.phone_example': '501234567'}),
      );
      expect(uae.phone('+971 50 123 4567'), isNull);
      expect(uae.phone('9876543210'), 'Enter a valid mobile number, like 501234567.');
    });
  });

  group('password (lengths from settings)', () {
    test('new password: min, max and not one repeated character', () {
      expect(india.newPassword('short'), 'Use at least 8 characters.');
      expect(india.newPassword('a' * 129), 'Use at most 128 characters.');
      expect(india.newPassword('aaaaaaaa'), 'Use a mix of characters, not one repeated.');
      expect(india.newPassword('good pass 1'), isNull);
    });

    test('sign-in accepts older short passwords', () {
      expect(india.loginPassword('abc'), isNull);
      expect(india.loginPassword(''), 'Enter your password.');
    });
  });

  test('identifier is an email when it has an @, else a mobile number', () {
    expect(india.identifier('Name@Example.com'), isNull);
    expect(india.identifier('name@'), 'Enter a valid email, like name@example.com.');
    expect(india.identifier('9876543210'), isNull);
    expect(india.identifier('12345'), 'Enter a valid mobile number, like 9876543210.');
  });

  test('otp length comes from settings', () {
    expect(india.otp('123456'), isNull);
    expect(india.otp('12345'), 'Enter the 6-digit code.');
    const four = Validators(PublicSettings({'accounts.otp_length': 4}));
    expect(four.otp('1234'), isNull);
  });

  test('text trims and collapses spaces like shared text()', () {
    expect(india.name('  A  '), 'Your name needs at least 2 characters.');
    expect(india.name('Ravi   Kumar'), isNull);
    expect(Validators.text('x' * 81, 'your name', max: 80), 'Your name can be at most 80 characters.');
  });

  group('format', () {
    test('Indian grouping and short forms', () {
      expect(Fmt.money(110000, 'INR'), '₹1,10,000');
      expect(Fmt.money(1234567, 'AED'), 'AED 1,234,567');
      expect(Fmt.moneyShort(1140000, 'INR'), '₹11.4 L');
      expect(Fmt.moneyShort(12000000, 'INR'), '₹1.2 Cr');
      expect(Fmt.moneyShort(525000, 'INR'), '₹5.25 L');
      expect(Fmt.moneyShort(150000000, 'INR'), '₹15 Cr');
      expect(Fmt.range(60000, 110000, 'INR'), '₹60,000–1.1 L');
      expect(Fmt.counted(128400, (n) => '$n ads'), '1,28,400 ads');
    });

    test('experience and time ago', () {
      expect(Fmt.experience(0, 0), 'Fresher');
      expect(Fmt.experience(2, 5), '2–5 yrs');
      final now = DateTime(2026, 12, 19, 12);
      expect(Fmt.ago(now.subtract(const Duration(hours: 2)), now: now), '2 h ago');
      expect(Fmt.ago(now.subtract(const Duration(days: 3)), now: now), '3 d ago');
    });
  });
}
