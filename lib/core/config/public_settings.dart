/// The public settings (/v1/settings/public) the app reads: limits and patterns staff set in admin.
/// Defaults below only cover a key missing from an older API; the real values always come from the server.
class PublicSettings {
  const PublicSettings(this._values);

  final Map<String, dynamic> _values;

  int _int(String key, int fallback) => (_values[key] as num?)?.toInt() ?? fallback;
  String _str(String key, String fallback) => _values[key] is String ? _values[key] as String : fallback;
  bool _bool(String key, bool fallback) => _values[key] is bool ? _values[key] as bool : fallback;

  String get siteName => _str('general.site_name', 'QuikJob');
  String get supportEmail => _str('general.support_email', '');
  bool get maintenance => _bool('general.maintenance', false);
  bool get signupOpen => _bool('accounts.signup_open', true);

  int get passwordMin => _int('accounts.password_min', 8);
  int get passwordMax => _int('accounts.password_max', 128);
  String get phoneCountryCode => _str('accounts.phone_country_code', '91');
  String get phonePattern => _str('accounts.phone_pattern', r'^[6-9]\d{9}$');
  String get phoneExample => _str('accounts.phone_example', '9876543210');
  int get otpLength => _int('accounts.otp_length', 6);
  int get otpResendSec => _int('accounts.otp_resend_sec', 60);

  int get jobsPageSize => _int('jobs.page_size', 20);
  int get listingsPageSize => _int('listings.page_size', 20);
  int get localJobsPageSize => _int('local_jobs.page_size', 10);
  int get blogPageSize => _int('blog.page_size', 12);

  /// Most events in one POST /v1/events.
  int get analyticsBatchMax => _int('analytics.batch_max', 50);

  int get resumeMaxMb => _int('media.resume_max_mb', 5);
  List<String> get resumeTypes => _list('media.resume_types', 'pdf,doc,docx');

  /// Chat attachments: media.chat_types names MEDIA_TYPES keys (jpeg, png, webp, gif, pdf, doc, docx).
  int get chatMaxMb => _int('media.chat_max_mb', 10);
  List<String> get chatTypes => _list('media.chat_types', 'jpeg,png,webp,pdf,doc,docx');

  int get chatMessageMax => _int('chats.message_max', 1000);
  int get chatPageSize => _int('chats.page_size', 30);

  List<String> _list(String key, String fallback) =>
      _str(key, fallback).split(',').map((s) => s.trim().toLowerCase()).where((s) => s.isNotEmpty).toList();
}
