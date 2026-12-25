import 'setting_defaults.g.dart';

/// The public settings (/v1/settings/public) the app reads: limits and patterns staff set in admin.
/// The shared defaults (setting_defaults.g.dart) only cover a key missing from an older API.
class PublicSettings {
  const PublicSettings(this._values);

  final Map<String, dynamic> _values;

  int _int(String key) => ((_values[key] is num ? _values[key] : settingDefaults[key]) as num).toInt();
  String _str(String key) => (_values[key] is String ? _values[key] : settingDefaults[key]) as String;
  bool _bool(String key) => (_values[key] is bool ? _values[key] : settingDefaults[key]) as bool;

  String get siteName => _str('general.site_name');
  String get supportEmail => _str('general.support_email');
  bool get maintenance => _bool('general.maintenance');
  bool get signupOpen => _bool('accounts.signup_open');
  String get defaultCountry => _str('general.default_country');

  /// Codes of the languages staff offer (general.languages, like "en, hi_Latn, ta"); empty means every language.
  Set<String> get languages => {
    for (final code in '${_values['general.languages'] ?? ''}'.split(','))
      if (code.trim().isNotEmpty) code.trim(),
  };

  /// The website address staff set (general.site_url); [fallback] is the build's SITE_URL for an older API.
  String siteUrl(String fallback) => _values['general.site_url'] is String ? _values['general.site_url'] as String : fallback;

  int get passwordMin => _int('accounts.password_min');
  int get passwordMax => _int('accounts.password_max');
  String get phoneCountryCode => _str('accounts.phone_country_code');
  String get phonePattern => _str('accounts.phone_pattern');
  String get phoneExample => _str('accounts.phone_example');

  /// Off: codes and reset links go by email only (AuthPolicy.smsCodes in shared), so screens hide the mobile options.
  bool get smsCodes => _bool('accounts.sms_enabled');

  /// Other ways in; the API reports a provider off until its keys are set.
  bool get googleOn => _bool('accounts.google_on');
  bool get linkedinOn => _bool('accounts.linkedin_on');
  bool get magicLinkOn => _bool('accounts.magic_link_on');
  int get magicLinkMinutes => _int('accounts.magic_link_ttl_min');
  int get otpLength => _int('accounts.otp_length');
  int get otpResendSec => _int('accounts.otp_resend_sec');

  /// Profile "About" length (profileUpdateSchema bioMax) and the days a deleted account can still be restored.
  int get bioMax => _int('accounts.bio_max');
  int get deleteGraceDays => _int('accounts.delete_grace_days');
  int get notificationsPageSize => _int('accounts.notifications_page_size');

  int get jobsPageSize => _int('jobs.page_size');

  /// Jobs for you on the seeker dashboard.
  int get matchDashboardCount => _int('matching.dashboard_count');

  /// A job seeker's career profile limits (jobs.profile_* settings, CareerLimits in shared).
  int get careerSkillsMax => _int('jobs.profile_skills_max');
  int get careerExperiencesMax => _int('jobs.profile_experiences_max');
  int get careerEducationMax => _int('jobs.profile_education_max');
  int get careerPreferencesMax => _int('jobs.profile_preferences_max');
  int get careerTextMax => _int('jobs.profile_text_max');

  /// Courses shown on a job; 0 shows none.
  int get trainingBlockCount => _int('training.block_count');

  int get listingsPageSize => _int('listings.page_size');

  /// A city ad list shorter than this gets nearby and all-India ads under it (GET /v1/listings/nearby); 0 is off.
  int get listingsFallbackBelow => _int('listings.fallback_below');
  int get localJobsPageSize => _int('local_jobs.page_size');
  int get blogPageSize => _int('blog.page_size');

  /// Blog community (blogCommentSchema and the blog.* switches in shared).
  bool get blogCommentsOn => _bool('blog.comments_on');
  int get blogCommentMin => _int('blog.comment_min');
  int get blogCommentMax => _int('blog.comment_max');
  int get blogCommentsPageSize => _int('blog.comments_page_size');
  bool get blogNewsletterOn => _bool('blog.newsletter_on');
  bool get blogMemberPostsOn => _bool('blog.member_posts_on');
  int get toolsPageSize => _int('tools.page_size');
  int get gamesPageSize => _int('games.page_size');

  /// Local job post form (localJobWriteLimits in shared) and the poster's free-post and renew rules.
  int get localJobTitleMin => _int('local_jobs.title_min');
  int get localJobTitleMax => _int('local_jobs.title_max');
  int get localJobDescriptionMin => _int('local_jobs.description_min');
  int get localJobDescriptionMax => _int('local_jobs.description_max');
  int get localJobVacanciesMax => _int('local_jobs.vacancies_max');
  int get localJobFreePosts => _int('local_jobs.free_posts');
  int get localJobFreePostsDays => _int('local_jobs.free_posts_days');

  /// Agreed days on local jobs, and saying how they went (off until staff turn it on).
  bool get localWorkOn => _bool('local_jobs.work_on');
  bool get localJobAutoPublish => _bool('local_jobs.auto_publish');
  int get localJobExpiryDays => _int('local_jobs.expiry_days');
  int get localJobRenewWindowDays => _int('local_jobs.renew_window_days');

  /// Post-ad form (listingWriteLimits in shared), photo rules and the seller's renew rule.
  int get listingTitleMin => _int('listings.title_min');
  int get listingTitleMax => _int('listings.title_max');
  int get listingDescriptionMin => _int('listings.description_min');
  int get listingDescriptionMax => _int('listings.description_max');
  int get listingPhotosMin => _int('listings.photos_min');
  int get listingPhotosMax => _int('listings.photos_max');
  int get listingRenewWindowDays => _int('listings.renew_window_days');
  bool get listingAutoPublish => _bool('listings.auto_publish');

  /// Category slugs whose new ads start at "Per month" (rent, PG), comma-separated.
  String get listingMonthlyPriceCategories => _str('listings.monthly_price_categories');

  /// Most events in one POST /v1/events.
  int get analyticsBatchMax => _int('analytics.batch_max');

  /// Photos (profile photo): media.image_types names MEDIA_TYPES keys.
  int get imageMaxMb => _int('media.image_max_mb');
  List<String> get imageTypes => _list('media.image_types');

  int get resumeMaxMb => _int('media.resume_max_mb');
  List<String> get resumeTypes => _list('media.resume_types');

  /// Chat attachments: media.chat_types names MEDIA_TYPES keys (jpeg, png, webp, gif, pdf, doc, docx).
  int get chatMaxMb => _int('media.chat_max_mb');
  List<String> get chatTypes => _list('media.chat_types');

  /// Verification: document files, how many per request, days they are kept after the answer, and number formats.
  int get documentMaxMb => _int('media.document_max_mb');
  List<String> get documentTypes => _list('media.document_types');
  int get verifyFilesMax => _int('verify.files_max');
  int get verifyKeepDays => _int('verify.keep_days');
  String get gstPattern => _str('accounts.gst_pattern');
  String get reraPattern => _str('accounts.rera_pattern');

  /// Reviews: text length, page size and the days a review can be changed.
  int get reviewTextMin => _int('reviews.text_min');
  int get reviewTextMax => _int('reviews.text_max');
  int get reviewPageSize => _int('reviews.page_size');
  int get reviewEditDays => _int('reviews.edit_days');

  /// Longest appeal against an account limit.
  int get appealMax => _int('safety.appeal_max');

  /// In-app banner ads (shared/src/ads.ts): the AdMob unit staff set in admin, and one ad after every [adsFeedEvery] results.
  bool get adsEnabled => _bool('ads.enabled');
  String get admobBannerAndroid => _str('ads.admob_banner_android');
  int get adsFeedEvery => _int('ads.feed_every');

  /// Staff switch for ads in the app only (app.ads_on); ads.enabled still turns every ad off.
  bool get appAdsOn => _bool('app.ads_on');

  /// App versions (app.* settings): below the lowest the app must update, below the newest it is asked to. Empty: no check.
  String get androidMinVersion => _str('app.android_min_version');
  String get androidLatestVersion => _str('app.android_latest_version');
  String get iosMinVersion => _str('app.ios_min_version');
  String get iosLatestVersion => _str('app.ios_latest_version');
  String get androidStoreUrl => _str('app.android_store_url');
  String get iosStoreUrl => _str('app.ios_store_url');

  /// Staff's own words on the update screen; empty uses the app's text.
  String get updateMessage => _str('app.update_message');

  /// The line under the logo on the splash; empty uses the app's text.
  String get splashTagline => _str('app.splash_tagline');

  int get chatMessageMax => _int('chats.message_max');
  int get chatPageSize => _int('chats.page_size');

  /// Seconds between checks for new messages while the live connection is down.
  int get chatPollSec => _int('chats.poll_sec');

  List<String> _list(String key) => _str(key).split(',').map((s) => s.trim().toLowerCase()).where((s) => s.isNotEmpty).toList();
}
