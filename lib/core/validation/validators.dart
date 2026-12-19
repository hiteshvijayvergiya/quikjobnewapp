import '../config/public_settings.dart';

/// Client-side checks that mirror shared/src/validation/core.ts and shared/src/schemas/auth.ts, with the
/// same messages and the limits from public settings. The API checks again; these only save a round trip.
/// Each returns null when the value is fine, else the message to show (TextFormField validator shape).
class Validators {
  const Validators(this.settings);

  final PublicSettings settings;

  /// text(label, {min, max}) in shared: trims and collapses inner spaces first.
  static String? text(String? raw, String label, {int min = 1, required int max}) {
    final v = collapse(raw ?? '');
    if (v.length < min) return min <= 1 ? 'Enter $label.' : '${_capital(label)} needs at least $min characters.';
    if (v.length > max) return '${_capital(label)} can be at most $max characters.';
    return null;
  }

  static String collapse(String v) => v.trim().replaceAll(RegExp(r'\s+'), ' ');

  String? name(String? v) => text(v, 'your name', min: 2, max: 80);

  // Close to zod's email check; the API has the final word.
  static final _email = RegExp(r"^(?!\.)(?!.*\.\.)[A-Za-z0-9_'+\-.]*[A-Za-z0-9_+\-]@([A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$");

  static String? email(String? raw) {
    final v = (raw ?? '').trim().toLowerCase();
    if (v.isEmpty) return 'Enter your email.';
    if (v.length > 254) return 'This email is too long.';
    if (!_email.hasMatch(v)) return 'Enter a valid email, like name@example.com.';
    return null;
  }

  /// normalizePhone in shared: drops spaces and punctuation, then a leading +CC, 00CC or trunk 0.
  String normalizePhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'[\s\-().]'), '');
    final cc = settings.phoneCountryCode;
    for (final prefix in ['+$cc', '00$cc', '0']) {
      if (digits.startsWith(prefix)) return digits.substring(prefix.length);
    }
    return digits;
  }

  String? phone(String? raw) {
    if (raw == null || raw.trim().isEmpty) return 'Enter your mobile number.';
    final v = normalizePhone(raw);
    final bad = 'Enter a valid mobile number, like ${settings.phoneExample}.';
    // only short digit strings reach the staff-written pattern, as on the server
    if (!RegExp(r'^\d{4,20}$').hasMatch(v)) return bad;
    final RegExp pattern;
    try {
      pattern = RegExp(settings.phonePattern);
    } on FormatException {
      return null; // a pattern this build cannot read: leave the check to the API
    }
    return pattern.hasMatch(v) ? null : bad;
  }

  /// password(policy) in shared: length from settings and not one repeated character.
  String? newPassword(String? v) {
    final p = v ?? '';
    if (p.isEmpty) return 'Enter a password.';
    if (p.length < settings.passwordMin) return 'Use at least ${settings.passwordMin} characters.';
    if (p.length > settings.passwordMax) return 'Use at most ${settings.passwordMax} characters.';
    if (p.split('').toSet().length <= 1) return 'Use a mix of characters, not one repeated.';
    return null;
  }

  /// Sign-in checks only that it is there and not over the upper length (older passwords may be shorter).
  String? loginPassword(String? v) {
    final p = v ?? '';
    if (p.isEmpty) return 'Enter your password.';
    if (p.length > settings.passwordMax) return 'Wrong email, mobile number or password.';
    return null;
  }

  /// An email (has an @) or a mobile number, like parseIdentifier in shared.
  String? identifier(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return 'Enter your email or mobile number.';
    if (v.length > 254) return 'Your email or mobile number can be at most 254 characters.';
    return v.contains('@') ? email(v) : phone(v);
  }

  String? otp(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return 'Enter the code.';
    return RegExp('^\\d{${settings.otpLength}}\$').hasMatch(v) ? null : 'Enter the ${settings.otpLength}-digit code.';
  }

  static String _capital(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}
