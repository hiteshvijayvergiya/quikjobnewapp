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

  /// Full amount with symbol: ₹1,10,000.
  static String money(num amount, String currency) => '${currencySymbol(currency)}${grouped(amount, currency: currency)}';

  /// Short amount for cards: ₹11.4 L, ₹1.2 Cr, ₹45,000. Other currencies stay grouped.
  static String moneyShort(num amount, String currency) {
    if (currency != 'INR') return money(amount, currency);
    if (amount >= 10000000) return '₹${_trim(amount / 10000000)} Cr';
    if (amount >= 100000) return '₹${_trim(amount / 100000)} L';
    return money(amount, currency);
  }

  /// A min-max range in the short form: ₹60,000–1.1 L.
  static String range(num? min, num? max, String currency) {
    if (min != null && max != null && min != max) {
      return '${moneyShort(min, currency)}–${moneyShort(max, currency).replaceFirst(currencySymbol(currency), '')}';
    }
    final one = min ?? max;
    return one == null ? '' : moneyShort(one, currency);
  }

  static String _trim(double v) {
    final s = v.toStringAsFixed(v >= 100 ? 0 : 1);
    return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
  }

  /// "just now", "5 min ago", "2 h ago", "3 d ago", then the date.
  static String ago(DateTime? time, {DateTime? now}) {
    if (time == null) return '';
    final d = (now ?? DateTime.now()).difference(time);
    if (d.inMinutes < 1) return 'just now';
    if (d.inHours < 1) return '${d.inMinutes} min ago';
    if (d.inDays < 1) return '${d.inHours} h ago';
    if (d.inDays < 30) return '${d.inDays} d ago';
    return date(time);
  }

  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  /// 18 Dec 2026, in the device's local time.
  static String date(DateTime time) {
    final t = time.toLocal();
    return '${t.day} ${_months[t.month - 1]} ${t.year}';
  }

  /// Years of experience: "Fresher", "2–5 yrs", "3+ yrs".
  static String experience(int? min, int? max) {
    if (min == null && max == null) return '';
    if ((min ?? 0) == 0 && (max ?? 0) == 0) return 'Fresher';
    if (max == null) return '$min+ yrs';
    if (min == null || min == max) return '$max yrs';
    return '$min–$max yrs';
  }
}
