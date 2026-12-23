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
  String get defaultCountry => _str('general.default_country', 'IN');

  /// The website address staff set (general.site_url); [fallback] is the build's SITE_URL for an older API.
  String siteUrl(String fallback) => _str('general.site_url', fallback);

  int get passwordMin => _int('accounts.password_min', 8);
  int get passwordMax => _int('accounts.password_max', 128);
  String get phoneCountryCode => _str('accounts.phone_country_code', '91');
  String get phonePattern => _str('accounts.phone_pattern', r'^[6-9]\d{9}$');
  String get phoneExample => _str('accounts.phone_example', '9876543210');
  int get otpLength => _int('accounts.otp_length', 6);
  int get otpResendSec => _int('accounts.otp_resend_sec', 60);

  /// Profile "About" length (profileUpdateSchema bioMax) and the days a deleted account can still be restored.
  int get bioMax => _int('accounts.bio_max', 500);
  int get deleteGraceDays => _int('accounts.delete_grace_days', 7);
  int get notificationsPageSize => _int('accounts.notifications_page_size', 20);

  int get jobsPageSize => _int('jobs.page_size', 20);
  int get listingsPageSize => _int('listings.page_size', 20);
  int get localJobsPageSize => _int('local_jobs.page_size', 10);
  int get blogPageSize => _int('blog.page_size', 12);
  int get toolsPageSize => _int('tools.page_size', 48);
  int get gamesPageSize => _int('games.page_size', 48);

  /// Local job post form (localJobWriteLimits in shared) and the poster's free-post and renew rules.
  int get localJobTitleMin => _int('local_jobs.title_min', 5);
  int get localJobTitleMax => _int('local_jobs.title_max', 200);
  int get localJobDescriptionMin => _int('local_jobs.description_min', 15);
  int get localJobDescriptionMax => _int('local_jobs.description_max', 4000);
  int get localJobVacanciesMax => _int('local_jobs.vacancies_max', 100);
  int get localJobFreePosts => _int('local_jobs.free_posts', 5);
  int get localJobFreePostsDays => _int('local_jobs.free_posts_days', 30);
  bool get localJobAutoPublish => _bool('local_jobs.auto_publish', false);
  int get localJobExpiryDays => _int('local_jobs.expiry_days', 30);
  int get localJobRenewWindowDays => _int('local_jobs.renew_window_days', 3);

  /// Post-ad form (listingWriteLimits in shared), photo rules and the seller's renew rule.
  int get listingTitleMin => _int('listings.title_min', 10);
  int get listingTitleMax => _int('listings.title_max', 70);
  int get listingDescriptionMin => _int('listings.description_min', 30);
  int get listingDescriptionMax => _int('listings.description_max', 4000);
  int get listingPhotosMin => _int('listings.photos_min', 1);
  int get listingPhotosMax => _int('listings.photos_max', 20);
  int get listingRenewWindowDays => _int('listings.renew_window_days', 3);
  bool get listingAutoPublish => _bool('listings.auto_publish', true);

  /// Most events in one POST /v1/events.
  int get analyticsBatchMax => _int('analytics.batch_max', 50);

  /// Photos (profile photo): media.image_types names MEDIA_TYPES keys.
  int get imageMaxMb => _int('media.image_max_mb', 5);
  List<String> get imageTypes => _list('media.image_types', 'jpeg,png,webp');

  int get resumeMaxMb => _int('media.resume_max_mb', 5);
  List<String> get resumeTypes => _list('media.resume_types', 'pdf,doc,docx');

  /// Chat attachments: media.chat_types names MEDIA_TYPES keys (jpeg, png, webp, gif, pdf, doc, docx).
  int get chatMaxMb => _int('media.chat_max_mb', 10);
  List<String> get chatTypes => _list('media.chat_types', 'jpeg,png,webp,pdf,doc,docx');

  /// In-app banner ads (shared/src/ads.ts): the AdMob unit staff set in admin, and one ad after every [adsFeedEvery] results.
  bool get adsEnabled => _bool('ads.enabled', false);
  String get admobBannerAndroid => _str('ads.admob_banner_android', '');
  int get adsFeedEvery => _int('ads.feed_every', 8);

  int get chatMessageMax => _int('chats.message_max', 1000);
  int get chatPageSize => _int('chats.page_size', 30);

  List<String> _list(String key, String fallback) =>
      _str(key, fallback).split(',').map((s) => s.trim().toLowerCase()).where((s) => s.isNotEmpty).toList();
}
