import '../config/shared_consts.g.dart';
import '../config/public_settings.dart';
import '../../l10n/l10n.dart';

/// Client-side checks that mirror shared/src/validation/core.ts and shared/src/schemas/auth.ts, with the
/// same messages and the limits from public settings. The API checks again; these only save a round trip.
/// Each returns null when the value is fine, else the message to show (TextFormField validator shape).
class Validators {
  const Validators(this.settings);

  final PublicSettings settings;

  /// text(label, {min, max}) in shared: trims and collapses inner spaces first.
  static String? text(String? raw, String label, {int min = 1, required int max}) {
    final v = collapse(raw ?? '');
    if (v.length < min) return min <= 1 ? appL10n.valEnter(label) : appL10n.valMinChars(_capital(label), min);
    if (v.length > max) return appL10n.valMaxChars(_capital(label), max);
    return null;
  }

  static String collapse(String v) => v.trim().replaceAll(RegExp(r'\s+'), ' ');

  String? name(String? v) => text(v, appL10n.valYourName, min: 2, max: FieldMax.personName);

  // Close to zod's email check; the API has the final word.
  static final _email = RegExp(r"^(?!\.)(?!.*\.\.)[A-Za-z0-9_'+\-.]*[A-Za-z0-9_+\-]@([A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$");

  static String? email(String? raw) {
    final v = (raw ?? '').trim().toLowerCase();
    if (v.isEmpty) return appL10n.valEmailEmpty;
    if (v.length > FieldMax.signInId) return appL10n.valEmailLong;
    if (!_email.hasMatch(v)) return appL10n.valEmailBad;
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
    if (raw == null || raw.trim().isEmpty) return appL10n.valPhoneEmpty;
    final v = normalizePhone(raw);
    final bad = appL10n.valPhoneBad(settings.phoneExample);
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
    if (p.isEmpty) return appL10n.valPasswordEmpty;
    if (p.length < settings.passwordMin) return appL10n.valPasswordMin(settings.passwordMin);
    if (p.length > settings.passwordMax) return appL10n.valPasswordMax(settings.passwordMax);
    if (p.split('').toSet().length <= 1) return appL10n.valPasswordRepeat;
    return null;
  }

  /// Sign-in checks only that it is there and not over the upper length (older passwords may be shorter).
  String? loginPassword(String? v) {
    final p = v ?? '';
    if (p.isEmpty) return appL10n.valLoginPasswordEmpty;
    if (p.length > settings.passwordMax) return appL10n.valLoginWrong;
    return null;
  }

  /// An email (has an @) or a mobile number, like parseIdentifier in shared.
  String? identifier(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return appL10n.valIdentifierEmpty;
    if (v.length > FieldMax.signInId) return appL10n.valIdentifierLong;
    return v.contains('@') ? email(v) : phone(v);
  }

  /// Where a sign-in code or reset link can go: email only while codes by SMS are off.
  String? codeContact(String? raw) => settings.smsCodes ? identifier(raw) : email(raw);

  String? otp(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return appL10n.valOtpEmpty;
    return RegExp('^\\d{${settings.otpLength}}\$').hasMatch(v) ? null : appL10n.valOtpBad(settings.otpLength);
  }

  /// An authenticator code or a backup code, as secondFactorCode in shared reads them (spaces and dashes ignored).
  String? secondFactor(String? raw) {
    final v = (raw ?? '').replaceAll(RegExp(r'[\s-]'), '').toLowerCase();
    return RegExp(r'^(\d{6}|[a-z2-7]{10})$').hasMatch(v) ? null : appL10n.valSecondFactor;
  }

  static String _capital(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}
