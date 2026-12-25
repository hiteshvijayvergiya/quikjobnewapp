import '../l10n/l10n.dart';

/// Number and date formats the screens share. Indian grouping (1,10,000) and lakh / crore short forms,
/// as on the web. Small and local on purpose: the intl package would be a large dependency for this.
abstract final class Fmt {
  static String currencySymbol(String currency) => switch (currency) {
    'INR' => '₹',
    'AED' => 'AED ',
    'USD' => r'$',
    _ => '$currency ',
  };

  /// 110000 -> 1,10,000 (Indian grouping for INR, thousands for the rest).
  static String grouped(num value, {String currency = 'INR'}) {
    final whole = value.round().abs().toString();
    final sign = value < 0 ? '-' : '';
    if (whole.length <= 3) return '$sign$whole';
    final last3 = whole.substring(whole.length - 3);
    var rest = whole.substring(0, whole.length - 3);
    final size = currency == 'INR' ? 2 : 3;
    final parts = <String>[];
    while (rest.length > size) {
      parts.insert(0, rest.substring(rest.length - size));
      rest = rest.substring(0, rest.length - size);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    return '$sign${parts.join(',')},$last3';
  }

  /// A translated count with grouping: "1284 ads" -> "1,284 ads".
  static String counted(int count, String Function(int) words) => words(count).replaceFirst('$count', grouped(count));

  /// Full amount with symbol: ₹1,10,000.
  static String money(num amount, String currency) => '${currencySymbol(currency)}${grouped(amount, currency: currency)}';

  /// Short amount for cards: ₹11.4 L, ₹5.25 L, ₹1.2 Cr, ₹45,000. Other currencies stay grouped.
  static String moneyShort(num amount, String currency) {
    if (currency != 'INR') return money(amount, currency);
    if (amount >= 10000000) return '₹${_trim(amount / 10000000)} Cr';
    if (amount >= 100000) return '₹${_trim(amount / 100000)} L';
    return money(amount, currency);
  }

  /// A min-max range in the short form: ₹60,000–1.1 L.
  static String range(num? min, num? max, String currency) {
    if (min != null && max != null && min != max) {
      final text = '${moneyShort(min, currency)}–${moneyShort(max, currency).replaceFirst(currencySymbol(currency), '')}';
      // marked as left-to-right, or an Urdu line shows the higher pay first
      return appL10n.localeName == 'ur' ? '\u2066$text\u2069' : text;
    }
    final one = min ?? max;
    return one == null ? '' : moneyShort(one, currency);
  }

  /// Two decimals at most, as the web's inr(): one would round ₹5,25,000 up to "5.3 L".
  static String _trim(double v) => v.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

  /// "just now", "5 min ago", "2 h ago", "3 d ago", then the date.
  static String ago(DateTime? time, {DateTime? now}) {
    if (time == null) return '';
    final d = (now ?? DateTime.now()).difference(time);
    if (d.inMinutes < 1) return appL10n.fmtJustNow;
    if (d.inHours < 1) return appL10n.fmtMinAgo(d.inMinutes);
    if (d.inDays < 1) return appL10n.fmtHoursAgo(d.inHours);
    if (d.inDays < 30) return appL10n.fmtDaysAgo(d.inDays);
    return date(time);
  }

  /// 18 Dec 2026, in the device's local time.
  static String date(DateTime time) {
    final t = time.toLocal();
    return '${t.day} ${appL10n.fmtMonths.split(',')[t.month - 1]} ${t.year}';
  }

  /// Years of experience: "Fresher", "2–5 yrs", "3+ yrs".
  static String experience(int? min, int? max) {
    if (min == null && max == null) return '';
    if ((min ?? 0) == 0 && (max ?? 0) == 0) return appL10n.fmtFresher;
    if (max == null) return appL10n.fmtYearsPlus(min!);
    if (min == null || min == max) return appL10n.fmtYears(max);
    return appL10n.fmtYearsRange(min, max);
  }
}
