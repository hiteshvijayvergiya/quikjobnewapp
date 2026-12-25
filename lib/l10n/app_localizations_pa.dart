// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get commonBack => 'ਵਾਪਸ';

  @override
  String get commonCancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get commonTryAgain => 'ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get commonLoading => 'ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get commonLogIn => 'ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String get commonCreateAccount => 'ਅਕਾਊਂਟ ਬਣਾਓ';

  @override
  String get commonSave => 'ਸੇਵ ਕਰੋ';

  @override
  String get commonDelete => 'ਮਿਟਾਓ';

  @override
  String get commonClose => 'ਬੰਦ ਕਰੋ';

  @override
  String get commonGoHome => 'ਹੋਮ ’ਤੇ ਜਾਓ';

  @override
  String get commonShowAll => 'ਸਭ ਦਿਖਾਓ';

  @override
  String get commonVerified => 'ਵੈਰੀਫ਼ਾਈਡ';

  @override
  String get commonVerify => 'ਵੈਰੀਫ਼ਾਈ ਕਰੋ';

  @override
  String get commonSomethingWrong => 'ਸਾਡੇ ਪਾਸਿਓਂ ਕੁਝ ਗੜਬੜ ਹੋ ਗਈ';

  @override
  String get commonNotFound => 'ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get commonOffline => 'ਤੁਸੀਂ ਔਫ਼ਲਾਈਨ ਹੋ';

  @override
  String get commonCouldNotLoad => 'ਇਹ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ';

  @override
  String get commonLoadMoreFailed => 'ਹੋਰ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get commonPageNotFound => 'ਪੰਨਾ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get commonPageNotFoundBody => 'ਇਹ ਲਿੰਕ ਪੁਰਾਣਾ ਹੋ ਸਕਦਾ ਹੈ ਜਾਂ ਗ਼ਲਤ ਲਿਖਿਆ ਗਿਆ ਹੈ।';

  @override
  String get commonMaintenance => 'ਅਸੀਂ ਕੁਝ ਹੀ ਮਿੰਟਾਂ ਵਿੱਚ ਵਾਪਸ ਆਵਾਂਗੇ।';

  @override
  String get apiUploadFailed => 'ਅੱਪਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get apiFileLoadFailed => 'ਫ਼ਾਈਲ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get apiTimeout => 'ਸਰਵਰ ਨੇ ਜਵਾਬ ਦੇਣ ਵਿੱਚ ਬਹੁਤ ਦੇਰ ਲਾਈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get apiNoConnection => 'ਸਰਵਰ ਤੱਕ ਨਹੀਂ ਪਹੁੰਚ ਸਕੇ। ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ।';

  @override
  String get fmtJustNow => 'ਹੁਣੇ-ਹੁਣੇ';

  @override
  String fmtMinAgo(int n) {
    return '$n ਮਿੰਟ ਪਹਿਲਾਂ';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n ਘੰਟੇ ਪਹਿਲਾਂ';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n ਦਿਨ ਪਹਿਲਾਂ';
  }

  @override
  String get fmtMonths => 'ਜਨ,ਫ਼ਰ,ਮਾਰਚ,ਅਪ੍ਰੈ,ਮਈ,ਜੂਨ,ਜੁਲਾ,ਅਗ,ਸਤੰ,ਅਕਤੂ,ਨਵੰ,ਦਸੰ';

  @override
  String get fmtFresher => 'ਫ਼ਰੈਸ਼ਰ';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ ਸਾਲ';
  }

  @override
  String fmtYears(int n) {
    return '$n ਸਾਲ';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max ਸਾਲ';
  }

  @override
  String valEnter(String label) {
    return '$label ਭਰੋ।';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label ਵਿੱਚ ਘੱਟੋ-ਘੱਟ $min ਅੱਖਰ ਹੋਣੇ ਚਾਹੀਦੇ ਹਨ।';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ $max ਅੱਖਰ ਹੋ ਸਕਦੇ ਹਨ।';
  }

  @override
  String get valYourName => 'ਆਪਣਾ ਨਾਮ';

  @override
  String get valEmailEmpty => 'ਆਪਣੀ ਈਮੇਲ ਭਰੋ।';

  @override
  String get valEmailLong => 'ਇਹ ਈਮੇਲ ਬਹੁਤ ਲੰਮੀ ਹੈ।';

  @override
  String get valEmailBad => 'ਸਹੀ ਈਮੇਲ ਭਰੋ, ਜਿਵੇਂ name@example.com।';

  @override
  String get valPhoneEmpty => 'ਆਪਣਾ ਮੋਬਾਈਲ ਨੰਬਰ ਭਰੋ।';

  @override
  String valPhoneBad(String example) {
    return 'ਸਹੀ ਮੋਬਾਈਲ ਨੰਬਰ ਭਰੋ, ਜਿਵੇਂ $example।';
  }

  @override
  String get valPasswordEmpty => 'ਪਾਸਵਰਡ ਭਰੋ।';

  @override
  String valPasswordMin(int n) {
    return 'ਘੱਟੋ-ਘੱਟ $n ਅੱਖਰ ਰੱਖੋ।';
  }

  @override
  String valPasswordMax(int n) {
    return 'ਵੱਧ ਤੋਂ ਵੱਧ $n ਅੱਖਰ ਰੱਖੋ।';
  }

  @override
  String get valPasswordRepeat => 'ਵੱਖ-ਵੱਖ ਅੱਖਰ ਰੱਖੋ, ਇੱਕੋ ਅੱਖਰ ਵਾਰ-ਵਾਰ ਨਹੀਂ।';

  @override
  String get valLoginPasswordEmpty => 'ਆਪਣਾ ਪਾਸਵਰਡ ਭਰੋ।';

  @override
  String get valLoginWrong => 'ਈਮੇਲ, ਮੋਬਾਈਲ ਨੰਬਰ ਜਾਂ ਪਾਸਵਰਡ ਗ਼ਲਤ ਹੈ।';

  @override
  String get valIdentifierEmpty => 'ਆਪਣੀ ਈਮੇਲ ਜਾਂ ਮੋਬਾਈਲ ਨੰਬਰ ਭਰੋ।';

  @override
  String get valIdentifierLong => 'ਈਮੇਲ ਜਾਂ ਮੋਬਾਈਲ ਨੰਬਰ ਵੱਧ ਤੋਂ ਵੱਧ 254 ਅੱਖਰਾਂ ਦਾ ਹੋ ਸਕਦਾ ਹੈ।';

  @override
  String get valOtpEmpty => 'ਕੋਡ ਭਰੋ।';

  @override
  String valOtpBad(int n) {
    return '$n ਅੰਕਾਂ ਵਾਲਾ ਕੋਡ ਭਰੋ।';
  }

  @override
  String attrAsText(String label) {
    return '$label ਟੈਕਸਟ ਵਿੱਚ ਭਰੋ।';
  }

  @override
  String attrAsNumber(String label) {
    return '$label ਨੰਬਰ ਵਿੱਚ ਭਰੋ।';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label ਸਾਲ ਵਜੋਂ ਭਰੋ, ਜਿਵੇਂ $year।';
  }

  @override
  String attrAsRange(String label) {
    return '$label ਵਿੱਚ \"ਤੋਂ\" ਅਤੇ \"ਤੱਕ\" ਭਰੋ।';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label ਨੰਬਰਾਂ ਵਿੱਚ ਭਰੋ।';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label ਵਿੱਚ \"ਤੋਂ\" ਦੀ ਕੀਮਤ \"ਤੱਕ\" ਤੋਂ ਵੱਧ ਨਹੀਂ ਹੋ ਸਕਦੀ।';
  }

  @override
  String attrPickOne(String label) {
    return '$label ਲਈ ਕੋਈ ਇੱਕ ਵਿਕਲਪ ਚੁਣੋ।';
  }

  @override
  String attrPickListed(String label) {
    return '$label ਲਈ ਸਿਰਫ਼ ਦਿੱਤੇ ਗਏ ਵਿਕਲਪ ਚੁਣੋ।';
  }

  @override
  String attrYesNo(String label) {
    return '$label ਲਈ ਹਾਂ ਜਾਂ ਨਹੀਂ ਚੁਣੋ।';
  }

  @override
  String attrAsDate(String label) {
    return '$label ਤਾਰੀਖ਼ ਵਜੋਂ ਭਰੋ।';
  }

  @override
  String attrPick(String label) {
    return '$label ਚੁਣੋ।';
  }

  @override
  String get navHome => 'ਹੋਮ';

  @override
  String get navJobs => 'ਨੌਕਰੀਆਂ';

  @override
  String get navPost => 'ਪੋਸਟ ਕਰੋ';

  @override
  String get navChats => 'ਚੈਟ';

  @override
  String get navAccount => 'ਅਕਾਊਂਟ';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count ਅਣਪੜ੍ਹੇ';
  }

  @override
  String get accountNotSignedIn => 'ਤੁਸੀਂ ਸਾਈਨ ਇਨ ਨਹੀਂ ਕੀਤਾ';

  @override
  String get accountSignInPitch => 'ਅਪਲਾਈ ਕਰਨ, ਇਸ਼ਤਿਹਾਰ ਸੇਵ ਕਰਨ ਅਤੇ ਚੈਟ ਕਰਨ ਲਈ ਸਾਈਨ ਇਨ ਕਰੋ।';

  @override
  String get accountMyApplications => 'ਮੇਰੀਆਂ ਅਰਜ਼ੀਆਂ';

  @override
  String get accountSavedJobs => 'ਸੇਵ ਕੀਤੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String get accountSavedAds => 'ਸੇਵ ਕੀਤੇ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get accountMyAds => 'ਮੇਰੇ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get accountMyLocalJobs => 'ਮੇਰੀਆਂ ਲੋਕਲ ਨੌਕਰੀਆਂ';

  @override
  String get accountHelp => 'ਮਦਦ ਅਤੇ ਸਹਾਇਤਾ';

  @override
  String get accountSafety => 'ਸੁਰੱਖਿਆ ਸੁਝਾਅ';

  @override
  String get accountDisclaimer => 'ਬੇਦਾਅਵਾ ਅਤੇ ਸਰੋਤ';

  @override
  String get accountPrivacyPolicy => 'ਪ੍ਰਾਈਵੇਸੀ ਪਾਲਿਸੀ';

  @override
  String get accountTerms => 'ਨਿਯਮ ਅਤੇ ਸ਼ਰਤਾਂ';

  @override
  String get accountProfile => 'ਪ੍ਰੋਫ਼ਾਈਲ';

  @override
  String get accountRewards => 'ਕੌਇਨ ਅਤੇ ਇਨਾਮ';

  @override
  String get accountContact => 'ਫ਼ੋਨ ਅਤੇ ਈਮੇਲ';

  @override
  String get accountPassword => 'ਪਾਸਵਰਡ';

  @override
  String get accountSessions => 'ਤੁਸੀਂ ਕਿੱਥੇ-ਕਿੱਥੇ ਲੌਗ ਇਨ ਹੋ';

  @override
  String get accountNotifications => 'ਸੂਚਨਾਵਾਂ';

  @override
  String get accountPrivacy => 'ਪ੍ਰਾਈਵੇਸੀ';

  @override
  String get accountDelete => 'ਅਕਾਊਂਟ ਮਿਟਾਓ';

  @override
  String get accountSignOut => 'ਸਾਈਨ ਆਊਟ';

  @override
  String get accountSignOutQ => 'ਸਾਈਨ ਆਊਟ ਕਰਨਾ ਹੈ?';

  @override
  String get accountSignOutBody => 'ਤੁਸੀਂ ਕਦੇ ਵੀ ਦੁਬਾਰਾ ਸਾਈਨ ਇਨ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get accountSignedOut => 'ਸਾਈਨ ਆਊਟ ਹੋ ਗਿਆ';

  @override
  String get accountAppearance => 'ਦਿੱਖ';

  @override
  String get accountThemeAuto => 'ਆਟੋ';

  @override
  String get accountThemeLight => 'ਲਾਈਟ';

  @override
  String get accountThemeDark => 'ਡਾਰਕ';

  @override
  String get accountLanguage => 'ਭਾਸ਼ਾ';

  @override
  String get accountLanguageSystem => 'ਆਟੋ';

  @override
  String accountUnreadTooltip(int count) {
    return 'ਅਕਾਊਂਟ, $count ਅਣਪੜ੍ਹੀਆਂ ਸੂਚਨਾਵਾਂ';
  }

  @override
  String get pushTitle => 'ਇਸ ਡਿਵਾਈਸ ’ਤੇ ਸੂਚਨਾਵਾਂ';

  @override
  String get pushOffBody => 'ਨਵੇਂ ਮੈਸੇਜ, ਅਰਜ਼ੀਆਂ ਅਤੇ ਅਲਰਟ ਦੀ ਸੂਚਨਾ ਇੱਥੇ ਹੀ ਲਓ, ਐਪ ਬੰਦ ਹੋਵੇ ਤਾਂ ਵੀ।';

  @override
  String get pushOnBody => 'ਚਾਲੂ ਹੈ। ਹੇਠਾਂ ਐਪ ਵਿੱਚ ਟਿਕ ਕੀਤੇ ਹਰ ਵਿਸ਼ੇ ਦੀ ਸੂਚਨਾ ਇਸ ਡਿਵਾਈਸ ’ਤੇ ਦਿਖੇਗੀ।';

  @override
  String get pushTurnOn => 'ਚਾਲੂ ਕਰੋ';

  @override
  String get pushTurnOff => 'ਬੰਦ ਕਰੋ';

  @override
  String get pushBlocked => 'ਇਸ ਫ਼ੋਨ ’ਤੇ QuikJob ਦੀਆਂ ਸੂਚਨਾਵਾਂ ਬੰਦ ਹਨ। ਫ਼ੋਨ ਦੀ ਸੈਟਿੰਗ ਵਿੱਚ ਇਜਾਜ਼ਤ ਦਿਓ।';

  @override
  String get pushOpenSettings => 'ਫ਼ੋਨ ਸੈਟਿੰਗ ਖੋਲ੍ਹੋ';

  @override
  String get pushFailed => 'ਇਹ ਬਦਲ ਨਹੀਂ ਸਕਿਆ। ਇੰਟਰਨੈੱਟ ਦੇਖੋ ਅਤੇ ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get notifTitle => 'ਸੂਚਨਾਵਾਂ';

  @override
  String get notifLoginTitle => 'ਆਪਣੀਆਂ ਸੂਚਨਾਵਾਂ ਦੇਖਣ ਲਈ ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String get notifEmptyBody => 'ਤੁਹਾਡੇ ਇਸ਼ਤਿਹਾਰਾਂ, ਲੋਕਲ ਨੌਕਰੀਆਂ, ਅਰਜ਼ੀਆਂ, ਆਫ਼ਰਾਂ ਅਤੇ ਕੌਇਨਾਂ ਦੀਆਂ ਅੱਪਡੇਟਾਂ ਇੱਥੇ ਦਿਖਣਗੀਆਂ।';

  @override
  String get notifNothingUnread => 'ਕੁਝ ਵੀ ਅਣਪੜ੍ਹਿਆ ਨਹੀਂ';

  @override
  String get notifReadEverything => 'ਤੁਸੀਂ ਸਭ ਕੁਝ ਪੜ੍ਹ ਲਿਆ ਹੈ।';

  @override
  String get notifEmptyTitle => 'ਹਾਲੇ ਕੋਈ ਸੂਚਨਾ ਨਹੀਂ';

  @override
  String get notifMarkAllRead => 'ਸਭ ਪੜ੍ਹੇ ਵਜੋਂ ਮਾਰਕ ਕਰੋ';

  @override
  String get notifSettings => 'ਸੂਚਨਾ ਸੈਟਿੰਗਾਂ';

  @override
  String notifUnreadCount(int count) {
    return '$count ਅਣਪੜ੍ਹੀਆਂ';
  }

  @override
  String get notifAll => 'ਸਭ';

  @override
  String get notifUnread => 'ਅਣਪੜ੍ਹੀਆਂ';

  @override
  String get notifToday => 'ਅੱਜ';

  @override
  String get notifEarlier => 'ਪਹਿਲਾਂ ਦੀਆਂ';

  @override
  String attrAtLeast(String label, String value) {
    return '$label ਘੱਟੋ-ਘੱਟ $value ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label ਵੱਧ ਤੋਂ ਵੱਧ $value ਹੋ ਸਕਦਾ ਹੈ।';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName ਅੱਪਡੇਟ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get adsBuySellRent => 'ਖ਼ਰੀਦੋ, ਵੇਚੋ ਅਤੇ ਕਿਰਾਏ ’ਤੇ ਦਿਓ';

  @override
  String get adsSearchHint => 'ਕਾਰ, ਫ਼ੋਨ, ਫ਼ਲੈਟ ਖੋਜੋ…';

  @override
  String get adsClearSearch => 'ਖੋਜ ਹਟਾਓ';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਇਸ਼ਤਿਹਾਰ', one: '$count ਇਸ਼ਤਿਹਾਰ', zero: '$count ਇਸ਼ਤਿਹਾਰ');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'ਕੋਈ ਮਿਲਦਾ-ਜੁਲਦਾ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ';

  @override
  String get adsNoMatchBody => 'ਕੁਝ ਹੋਰ ਖੋਜੋ ਜਾਂ ਘੱਟ ਫ਼ਿਲਟਰ ਲਾਓ।';

  @override
  String get adsSold => 'ਵਿਕ ਗਿਆ';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago ਪੋਸਟ ਹੋਇਆ · $views ਵਾਰ ਦੇਖਿਆ';
  }

  @override
  String get adsKeyDetails => 'ਮੁੱਖ ਜਾਣਕਾਰੀ';

  @override
  String get adsDescription => 'ਵੇਰਵਾ';

  @override
  String get adsSeller => 'ਵੇਚਣ ਵਾਲਾ';

  @override
  String get adsSafetyTip =>
      'ਸੁਰੱਖਿਅਤ ਰਹੋ: ਕਿਸੇ ਜਨਤਕ ਥਾਂ ’ਤੇ ਮਿਲੋ ਅਤੇ ਪੈਸੇ ਦੇਣ ਤੋਂ ਪਹਿਲਾਂ ਸਾਮਾਨ ਚੰਗੀ ਤਰ੍ਹਾਂ ਚੈੱਕ ਕਰੋ। ਜਿਸ ਨੂੰ ਤੁਸੀਂ ਮਿਲੇ ਨਹੀਂ, ਉਸ ਨੂੰ ਕਦੇ ਵੀ ਔਨਲਾਈਨ ਟੋਕਨ ਰਕਮ ਨਾ ਭੇਜੋ।';

  @override
  String get adsSimilar => 'ਮਿਲਦੇ-ਜੁਲਦੇ ਇਸ਼ਤਿਹਾਰ';

  @override
  String adsPhotoOf(int n, int total) {
    return 'ਫ਼ੋਟੋ $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date ਤੋਂ ਮੈਂਬਰ';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚਾਲੂ ਇਸ਼ਤਿਹਾਰ',
      one: '$count ਚਾਲੂ ਇਸ਼ਤਿਹਾਰ',
      zero: '$count ਚਾਲੂ ਇਸ਼ਤਿਹਾਰ',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'ਫ਼ੋਨ ਵੈਰੀਫ਼ਾਈਡ';

  @override
  String get adsSavedMsg => 'ਸੇਵ ਕੀਤਾ';

  @override
  String get adsNoNumber => 'ਇਸ ਵੇਚਣ ਵਾਲੇ ਨੇ ਨੰਬਰ ਨਹੀਂ ਦਿੱਤਾ। ਉਨ੍ਹਾਂ ਨਾਲ ਚੈਟ ਕਰੋ।';

  @override
  String adsCallNumber(String phone) {
    return '$phone ’ਤੇ ਕਾਲ ਕਰੋ';
  }

  @override
  String get adsRemoveFromSaved => 'ਸੇਵ ਕੀਤਿਆਂ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get adsCall => 'ਕਾਲ ਕਰੋ';

  @override
  String get adsChat => 'ਚੈਟ ਕਰੋ';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਇਸ਼ਤਿਹਾਰ', one: '$count ਇਸ਼ਤਿਹਾਰ', zero: '$count ਇਸ਼ਤਿਹਾਰ');
    return '$_temp0 · ਸੰਭਾਲੋ, ਰੀਨਿਊ ਕਰੋ ਅਤੇ ਵਿਕਿਆ ਮਾਰਕ ਕਰੋ';
  }

  @override
  String get adsMyAdsIntro => 'ਆਪਣੇ ਇਸ਼ਤਿਹਾਰ ਪੋਸਟ ਕਰੋ, ਸੰਭਾਲੋ ਅਤੇ ਰੀਨਿਊ ਕਰੋ';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" ਜਲਦੀ ਖ਼ਤਮ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get adsRenewToKeep => 'ਇਸ ਨੂੰ ਦਿਖਦਾ ਰੱਖਣ ਲਈ ਮੁਫ਼ਤ ਵਿੱਚ ਰੀਨਿਊ ਕਰੋ।';

  @override
  String get adsPostAnAd => 'ਇਸ਼ਤਿਹਾਰ ਪੋਸਟ ਕਰੋ';

  @override
  String get adsNothingHere => 'ਇੱਥੇ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get adsNoneYet => 'ਤੁਸੀਂ ਹਾਲੇ ਤੱਕ ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਪੋਸਟ ਨਹੀਂ ਕੀਤਾ';

  @override
  String get adsSoldEmpty => 'ਜਿਨ੍ਹਾਂ ਇਸ਼ਤਿਹਾਰਾਂ ਨੂੰ ਤੁਸੀਂ ਵਿਕਿਆ ਮਾਰਕ ਕਰੋਗੇ, ਉਹ ਇੱਥੇ ਦਿਖਣਗੇ।';

  @override
  String get adsStatusEmpty => 'ਇਸ ਸਥਿਤੀ ਵਿੱਚ ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ। ਕੋਈ ਹੋਰ ਟੈਬ ਚੁਣੋ।';

  @override
  String get adsNoneYetBody => 'ਇਸ਼ਤਿਹਾਰ ਪੋਸਟ ਕਰੋ: ਇਹ ਮੁਫ਼ਤ ਹੈ ਅਤੇ ਬੱਸ ਇੱਕ ਮਿੰਟ ਲੱਗਦਾ ਹੈ।';

  @override
  String get adsShowAll => 'ਸਾਰੇ ਇਸ਼ਤਿਹਾਰ ਦਿਖਾਓ';

  @override
  String get adsActPublish => 'ਪ੍ਰਕਾਸ਼ਿਤ ਕਰੋ';

  @override
  String get adsActPublishDone => 'ਭੇਜ ਦਿੱਤਾ। ਛੋਟੀ ਜਿਹੀ ਜਾਂਚ ਤੋਂ ਬਾਅਦ ਇਹ ਲਾਈਵ ਹੋ ਜਾਵੇਗਾ।';

  @override
  String get adsActRenew => 'ਮੁਫ਼ਤ ਰੀਨਿਊ ਕਰੋ';

  @override
  String get adsActRenewDone => 'ਰੀਨਿਊ ਹੋ ਗਿਆ।';

  @override
  String get adsActSold => 'ਵਿਕਿਆ ਮਾਰਕ ਕਰੋ';

  @override
  String get adsActSoldDone => 'ਵਿਕਿਆ ਮਾਰਕ ਕਰ ਦਿੱਤਾ।';

  @override
  String get adsActRented => 'ਕਿਰਾਏ ’ਤੇ ਦਿੱਤਾ ਮਾਰਕ ਕਰੋ';

  @override
  String get adsActRentedDone => 'ਕਿਰਾਏ ’ਤੇ ਦਿੱਤਾ ਮਾਰਕ ਕਰ ਦਿੱਤਾ।';

  @override
  String get adsActPause => 'ਹਾਲੇ ਲਈ ਲੁਕਾਓ';

  @override
  String get adsActPauseDone => 'ਲੁਕਾ ਦਿੱਤਾ। ਹੁਣ ਇਸ ਨੂੰ ਸਿਰਫ਼ ਤੁਸੀਂ ਦੇਖ ਸਕਦੇ ਹੋ।';

  @override
  String get adsActResume => 'ਦੁਬਾਰਾ ਦਿਖਾਓ';

  @override
  String get adsActResumeDone => 'ਦੁਬਾਰਾ ਦਿਖ ਰਿਹਾ ਹੈ।';

  @override
  String get adsActDeleteDone => 'ਮਿਟਾ ਦਿੱਤਾ।';

  @override
  String get adsDeleteQ => 'ਇਹ ਇਸ਼ਤਿਹਾਰ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get adsDeleteBody =>
      'ਇਹ ਖ਼ਰੀਦਦਾਰਾਂ ਲਈ ਤੁਰੰਤ ਹਟ ਜਾਵੇਗਾ ਅਤੇ ਵਾਪਸ ਨਹੀਂ ਲਿਆਂਦਾ ਜਾ ਸਕੇਗਾ। ਮਿਟਾਇਆ ਇਸ਼ਤਿਹਾਰ ਵੀ ਤੁਹਾਡੇ ਮੁਫ਼ਤ ਇਸ਼ਤਿਹਾਰਾਂ ਵਿੱਚ ਗਿਣਿਆ ਜਾਂਦਾ ਹੈ।';

  @override
  String get adsKeepIt => 'ਰਹਿਣ ਦਿਓ';

  @override
  String get adsDeleteAd => 'ਇਸ਼ਤਿਹਾਰ ਮਿਟਾਓ';

  @override
  String get adsMarkSoldQ => 'ਵਿਕਿਆ ਮਾਰਕ ਕਰਨਾ ਹੈ?';

  @override
  String get adsMarkRentedQ => 'ਕਿਰਾਏ ’ਤੇ ਦਿੱਤਾ ਮਾਰਕ ਕਰਨਾ ਹੈ?';

  @override
  String get adsSoldWhere => 'ਇਹ ਕਿੱਥੇ ਵਿਕਿਆ? ਇਸ ਨਾਲ ਅਸੀਂ ਅਗਲੀ ਵਾਰ ਤੁਹਾਨੂੰ ਬਿਹਤਰ ਖ਼ਰੀਦਦਾਰ ਦਿਖਾ ਸਕਾਂਗੇ।';

  @override
  String adsEditToFix(String problems) {
    return '$problems ਇਸ ਨੂੰ ਠੀਕ ਕਰਨ ਲਈ ਇਸ਼ਤਿਹਾਰ ਐਡਿਟ ਕਰੋ।';
  }

  @override
  String get adsNoCity => 'ਹਾਲੇ ਸ਼ਹਿਰ ਨਹੀਂ ਚੁਣਿਆ';

  @override
  String adsPostedAgo(String ago) {
    return '$ago ਪੋਸਟ ਹੋਇਆ';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago ਬਣਾਇਆ';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਵਾਰ ਦੇਖਿਆ', one: '$count ਵਾਰ ਦੇਖਿਆ', zero: '$count ਵਾਰ ਦੇਖਿਆ');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਚੈਟਾਂ', one: '$count ਚੈਟ', zero: '$count ਚੈਟ');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਵਾਰ ਸੇਵ', one: '$count ਵਾਰ ਸੇਵ', zero: '$count ਵਾਰ ਸੇਵ');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'ਅੱਜ ਖ਼ਤਮ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨਾਂ ਵਿੱਚ ਖ਼ਤਮ ਹੋਵੇਗਾ',
      one: '$count ਦਿਨ ਵਿੱਚ ਖ਼ਤਮ ਹੋਵੇਗਾ',
      zero: '$count ਦਿਨਾਂ ਵਿੱਚ ਖ਼ਤਮ ਹੋਵੇਗਾ',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨ ਹੋਰ ਲਾਈਵ ਰਹੇਗਾ',
      one: '$count ਦਿਨ ਹੋਰ ਲਾਈਵ ਰਹੇਗਾ',
      zero: '$count ਦਿਨ ਹੋਰ ਲਾਈਵ ਰਹੇਗਾ',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'ਸਾਡੀ ਟੀਮ ਨੇ ਹਟਾਇਆ।';

  @override
  String get adsFixAndPublish => 'ਇਸ ਨੂੰ ਠੀਕ ਕਰਕੇ ਦੁਬਾਰਾ ਪਬਲਿਸ਼ ਕਰੋ।';

  @override
  String get adsPendingNote => 'ਸਾਡੀ ਟੀਮ ਨਵੇਂ ਇਸ਼ਤਿਹਾਰ ਜਲਦੀ ਚੈੱਕ ਕਰਦੀ ਹੈ। ਲਾਈਵ ਹੁੰਦੇ ਹੀ ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸ ਦੇਵਾਂਗੇ।';

  @override
  String get adsEdit => 'ਸੋਧੋ';

  @override
  String get adsPickCategory => 'ਸ਼੍ਰੇਣੀ ਚੁਣੋ।';

  @override
  String get adsLabelTitle => 'ਇਸ਼ਤਿਹਾਰ ਦਾ ਸਿਰਲੇਖ';

  @override
  String get adsLabelDescription => 'ਵੇਰਵਾ';

  @override
  String get adsPhotosUploading => 'ਫ਼ੋਟੋਆਂ ਅੱਪਲੋਡ ਹੋਣ ਤੱਕ ਰੁਕੋ।';

  @override
  String get adsPhotosFailed => 'ਜੋ ਫ਼ੋਟੋਆਂ ਅੱਪਲੋਡ ਨਹੀਂ ਹੋਈਆਂ, ਉਨ੍ਹਾਂ ਨੂੰ ਹਟਾਓ ਜਾਂ ਦੁਬਾਰਾ ਜੋੜੋ।';

  @override
  String adsPhotosMax(int max) {
    return 'ਵੱਧ ਤੋਂ ਵੱਧ $max ਫ਼ੋਟੋਆਂ ਜੋੜੋ।';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਘੱਟੋ-ਘੱਟ $count ਫ਼ੋਟੋਆਂ ਜੋੜੋ।',
      one: 'ਘੱਟੋ-ਘੱਟ $count ਫ਼ੋਟੋ ਜੋੜੋ।',
      zero: 'ਘੱਟੋ-ਘੱਟ $count ਫ਼ੋਟੋਆਂ ਜੋੜੋ।',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'ਕੀਮਤ ਭਰੋ।';

  @override
  String get adsPickCity => 'ਸੂਚੀ ਵਿੱਚੋਂ ਸ਼ਹਿਰ ਚੁਣੋ।';

  @override
  String get adsStepCategory => 'ਸ਼੍ਰੇਣੀ';

  @override
  String get adsStepCategoryHead => 'ਤੁਸੀਂ ਕੀ ਪੋਸਟ ਕਰ ਰਹੇ ਹੋ?';

  @override
  String get adsStepDetails => 'ਵੇਰਵੇ';

  @override
  String get adsStepDetailsHead => 'ਦੱਸੋ ਕਿ ਤੁਸੀਂ ਕੀ ਵੇਚ ਰਹੇ ਹੋ';

  @override
  String get adsStepPhotos => 'ਫ਼ੋਟੋਆਂ';

  @override
  String get adsAddPhotos => 'ਫ਼ੋਟੋਆਂ ਜੋੜੋ';

  @override
  String get adsStepPrice => 'ਕੀਮਤ ਅਤੇ ਥਾਂ';

  @override
  String get adsStepPriceHead => 'ਕੀਮਤ ਅਤੇ ਥਾਂ ਤੈਅ ਕਰੋ';

  @override
  String get adsStepReview => 'ਸਮੀਖਿਆ';

  @override
  String get adsStepReviewHead => 'ਆਪਣਾ ਇਸ਼ਤਿਹਾਰ ਚੈੱਕ ਕਰੋ';

  @override
  String get adsPostFree => 'ਮੁਫ਼ਤ ਇਸ਼ਤਿਹਾਰ ਪੋਸਟ ਕਰੋ';

  @override
  String get adsEditYourAd => 'ਆਪਣਾ ਇਸ਼ਤਿਹਾਰ ਐਡਿਟ ਕਰੋ';

  @override
  String get adsFieldsFailed => 'ਇਸ ਸ਼੍ਰੇਣੀ ਦੇ ਖ਼ਾਨੇ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੇ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get adsFieldsLoading => 'ਇਸ ਸ਼੍ਰੇਣੀ ਦੇ ਖ਼ਾਨੇ ਲੋਡ ਹੋ ਰਹੇ ਹਨ…';

  @override
  String get adsPhotosOpenFailed => 'ਤੁਹਾਡੀਆਂ ਫ਼ੋਟੋਆਂ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕੀਆਂ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String adsPhotosUpTo(int max) {
    return 'ਇੱਕ ਇਸ਼ਤਿਹਾਰ ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ $max ਫ਼ੋਟੋਆਂ ਲੱਗ ਸਕਦੀਆਂ ਹਨ।';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types ਫ਼ੋਟੋ ਵਰਤੋ।';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: ਫ਼ੋਟੋ ਵੱਧ ਤੋਂ ਵੱਧ $mb MB ਦੀ ਹੋ ਸਕਦੀ ਹੈ।';
  }

  @override
  String get adsFileEmpty => 'ਫ਼ਾਈਲ ਖ਼ਾਲੀ ਹੈ।';

  @override
  String get adsSetCover => 'ਕਵਰ ਫ਼ੋਟੋ ਬਣਾ ਦਿੱਤੀ।';

  @override
  String adsMovedTo(int n) {
    return '$n ਨੰਬਰ ’ਤੇ ਭੇਜ ਦਿੱਤੀ।';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'ਕਦਮ $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'ਕਦਮ $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'ਲਗਭਗ ਇੱਕ ਮਿੰਟ ਲੱਗੇਗਾ';

  @override
  String get adsLimitHit => 'ਤੁਹਾਡੇ ਮੁਫ਼ਤ ਇਸ਼ਤਿਹਾਰਾਂ ਦੀ ਹੱਦ ਪੂਰੀ ਹੋ ਗਈ ਹੈ';

  @override
  String get adsPleaseCheck => 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਇਸ਼ਤਿਹਾਰ ਚੈੱਕ ਕਰੋ';

  @override
  String get adsGoToMyAds => 'ਮੇਰੇ ਇਸ਼ਤਿਹਾਰਾਂ ’ਤੇ ਜਾਓ';

  @override
  String get adsSaveChanges => 'ਬਦਲਾਅ ਸੇਵ ਕਰੋ';

  @override
  String get adsSaveDraft => 'ਡਰਾਫ਼ਟ ਵਜੋਂ ਸੇਵ ਕਰੋ';

  @override
  String get adsPublishAd => 'ਇਸ਼ਤਿਹਾਰ ਪਬਲਿਸ਼ ਕਰੋ';

  @override
  String get adsContinue => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get adsChange => 'ਬਦਲੋ';

  @override
  String get adsChangeCategory => 'ਸ਼੍ਰੇਣੀ ਬਦਲੋ';

  @override
  String get adsTitleLabel => 'ਇਸ਼ਤਿਹਾਰ ਦਾ ਸਿਰਲੇਖ *';

  @override
  String get adsTitleHint => 'ਬ੍ਰਾਂਡ, ਮਾਡਲ ਅਤੇ ਉਹ ਖ਼ਾਸ ਗੱਲ ਜੋ ਖ਼ਰੀਦਦਾਰ ਦੇਖਦੇ ਹਨ';

  @override
  String get adsCheckConnection => 'ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get adsFieldsFailedTitle => 'ਇਸ ਸ਼੍ਰੇਣੀ ਦੇ ਖ਼ਾਨੇ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੇ';

  @override
  String get adsDetailsLoading => 'ਇਸ ਸ਼੍ਰੇਣੀ ਦੀ ਜਾਣਕਾਰੀ ਲੋਡ ਹੋ ਰਹੀ ਹੈ…';

  @override
  String get adsDescriptionLabel => 'ਵੇਰਵਾ *';

  @override
  String get adsDescriptionHint => 'ਹਾਲਤ, ਕਿੰਨਾ ਪੁਰਾਣਾ ਹੈ, ਨਾਲ ਕੀ ਮਿਲੇਗਾ, ਕਿਉਂ ਵੇਚ ਰਹੇ ਹੋ';

  @override
  String get adsDescriptionHelp => 'ਫ਼ੋਨ ਨੰਬਰ ਨਾ ਲਿਖੋ: ਖ਼ਰੀਦਦਾਰ ਚੈਟ ਰਾਹੀਂ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਤੁਹਾਡੇ ਨਾਲ ਗੱਲ ਕਰਨਗੇ।';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'ਘੱਟੋ-ਘੱਟ $min ਅੱਖਰ। ਫ਼ੋਨ ਨੰਬਰ ਨਾ ਲਿਖੋ: ਖ਼ਰੀਦਦਾਰ ਚੈਟ ਰਾਹੀਂ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਤੁਹਾਡੇ ਨਾਲ ਗੱਲ ਕਰਨਗੇ।';
  }

  @override
  String adsPhotosIntro(int max) {
    return '$max ਤੱਕ ਫ਼ੋਟੋਆਂ ਜੋੜੋ। ਪਹਿਲੀ ਫ਼ੋਟੋ ਕਵਰ ਬਣੇਗੀ।';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return '$max ਤੱਕ ਫ਼ੋਟੋਆਂ ਜੋੜੋ, ਘੱਟੋ-ਘੱਟ $min। ਪਹਿਲੀ ਫ਼ੋਟੋ ਕਵਰ ਬਣੇਗੀ।';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'ਫ਼ੋਟੋਆਂ ਜੋੜੋ, $max ਵਿੱਚੋਂ $count ਜੁੜੀਆਂ';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max ਜੁੜੀਆਂ';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · ਹਰ ਫ਼ੋਟੋ $mb MB ਤੱਕ। ਕ੍ਰਮ ਬਦਲਣ ਲਈ ਤੀਰ ਵਰਤੋ; ਪਹਿਲੀ ਫ਼ੋਟੋ ਕਵਰ ਬਣੇਗੀ।';
  }

  @override
  String get adsPrice => 'ਕੀਮਤ';

  @override
  String get adsAmountLabel => 'ਰਕਮ *';

  @override
  String get adsPriceIsFor => 'ਕੀਮਤ ਕਿਸ ਲਈ ਹੈ';

  @override
  String get adsYouAre => 'ਤੁਸੀਂ ਹੋ';

  @override
  String get adsYouAreHint => 'ਲਾਜ਼ਮੀ ਨਹੀਂ। ਖ਼ਾਲੀ ਛੱਡਣ ’ਤੇ ਤੁਹਾਡੇ ਅਕਾਊਂਟ ਦੀ ਕਿਸਮ ਵਰਤੀ ਜਾਵੇਗੀ।';

  @override
  String get adsCity => 'ਸ਼ਹਿਰ';

  @override
  String get adsCityHint => 'ਆਪਣਾ ਸ਼ਹਿਰ ਲਿਖੋ';

  @override
  String get adsLocality => 'ਇਲਾਕਾ ਜਾਂ ਮੁਹੱਲਾ';

  @override
  String get adsLocalityHint => 'ਲਾਜ਼ਮੀ ਨਹੀਂ, ਜਿਵੇਂ ਤੁਹਾਡਾ ਇਲਾਕਾ';

  @override
  String get adsAreaNote => 'ਖ਼ਰੀਦਦਾਰ ਸਿਰਫ਼ ਇਲਾਕਾ ਦੇਖਦੇ ਹਨ, ਤੁਹਾਡਾ ਪੂਰਾ ਪਤਾ ਕਦੇ ਨਹੀਂ।';

  @override
  String get adsYes => 'ਹਾਂ';

  @override
  String get adsNo => 'ਨਹੀਂ';

  @override
  String get adsTitle => 'ਸਿਰਲੇਖ';

  @override
  String get adsPlace => 'ਥਾਂ';

  @override
  String get adsNoneYetShort => 'ਹਾਲੇ ਕੋਈ ਨਹੀਂ';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਫ਼ੋਟੋਆਂ', one: '$count ਫ਼ੋਟੋ', zero: '$count ਫ਼ੋਟੋਆਂ');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'ਜ਼ਿਆਦਾਤਰ ਇਸ਼ਤਿਹਾਰ ਤੁਰੰਤ ਲਾਈਵ ਹੋ ਜਾਂਦੇ ਹਨ; ਕੁਝ ਨੂੰ ਪਹਿਲਾਂ ਸਾਡੀ ਟੀਮ ਚੈੱਕ ਕਰਦੀ ਹੈ।';

  @override
  String get adsReviewNote => 'ਸਾਡੀ ਟੀਮ ਹਰ ਇਸ਼ਤਿਹਾਰ ਪਹਿਲਾਂ ਚੈੱਕ ਕਰਦੀ ਹੈ, ਆਮ ਤੌਰ ’ਤੇ 30 ਮਿੰਟਾਂ ਦੇ ਅੰਦਰ।';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਸ਼੍ਰੇਣੀਆਂ', one: '$count ਸ਼੍ਰੇਣੀ', zero: '$count ਸ਼੍ਰੇਣੀਆਂ');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'ਫ਼ੋਟੋ $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'ਫ਼ੋਟੋ $n, ਕਵਰ';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, ਅੱਪਲੋਡ ਹੋ ਰਹੀ ਹੈ';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, ਨਹੀਂ ਹੋਈ: $error';
  }

  @override
  String get adsUploadFailed => 'ਅੱਪਲੋਡ ਅਸਫਲ';

  @override
  String get adsCover => 'ਕਵਰ';

  @override
  String get adsUploading => 'ਅੱਪਲੋਡ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String adsRemovePhoto(int n) {
    return 'ਫ਼ੋਟੋ $n ਹਟਾਓ';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'ਫ਼ੋਟੋ $n ਪਹਿਲਾਂ ਕਰੋ';
  }

  @override
  String adsMakeCover(int n) {
    return 'ਫ਼ੋਟੋ $n ਨੂੰ ਕਵਰ ਬਣਾਓ';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'ਫ਼ੋਟੋ $n ਬਾਅਦ ਵਿੱਚ ਕਰੋ';
  }

  @override
  String get adsDoneDraft => 'ਡਰਾਫ਼ਟ ਵਜੋਂ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get adsDoneChangesLive => 'ਤੁਹਾਡੇ ਬਦਲਾਅ ਲਾਈਵ ਹਨ';

  @override
  String get adsDoneLive => 'ਤੁਹਾਡਾ ਇਸ਼ਤਿਹਾਰ ਲਾਈਵ ਹੈ';

  @override
  String get adsDoneChangesReview => 'ਤੁਹਾਡੇ ਬਦਲਾਅ ਜਾਂਚ ਵਿੱਚ ਹਨ';

  @override
  String get adsDoneReview => 'ਤੁਹਾਡਾ ਇਸ਼ਤਿਹਾਰ ਜਾਂਚ ਵਿੱਚ ਹੈ';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" ਸੇਵ ਹੋ ਗਿਆ। ਜਦੋਂ ਤਿਆਰ ਹੋਵੋ, ਮੇਰੇ ਇਸ਼ਤਿਹਾਰ ਵਿੱਚੋਂ ਇਸ ਨੂੰ ਪਬਲਿਸ਼ ਕਰੋ।';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" ਹੁਣ ਖ਼ਰੀਦਦਾਰਾਂ ਨੂੰ ਦਿਖ ਰਿਹਾ ਹੈ।';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" ਛੋਟੀ ਜਿਹੀ ਜਾਂਚ ਤੋਂ ਬਾਅਦ ਲਾਈਵ ਹੋਵੇਗਾ। ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸ ਦੇਵਾਂਗੇ।';
  }

  @override
  String get adsDoneSaved => 'ਸੇਵ ਕੀਤਾ';

  @override
  String get adsDonePassed => 'ਪਾਸ ਹੋ ਗਿਆ';

  @override
  String get adsDoneAfterPublish => 'ਪਬਲਿਸ਼ ਕਰਨ ਤੋਂ ਬਾਅਦ';

  @override
  String get adsDoneWithin30 => 'ਆਮ ਤੌਰ ’ਤੇ 30 ਮਿੰਟਾਂ ਵਿੱਚ';

  @override
  String get adsDoneLiveStep => 'ਲਾਈਵ';

  @override
  String get adsDoneBuyersSee => 'ਖ਼ਰੀਦਦਾਰ ਇਸ ਨੂੰ ਦੇਖ ਸਕਦੇ ਹਨ';

  @override
  String get adsDoneThenBuyersSee => 'ਫਿਰ ਖ਼ਰੀਦਦਾਰ ਇਸ ਨੂੰ ਦੇਖ ਸਕਣਗੇ';

  @override
  String get adsSeeYourAd => 'ਆਪਣਾ ਇਸ਼ਤਿਹਾਰ ਦੇਖੋ';

  @override
  String get adsPostAnother => 'ਇੱਕ ਹੋਰ ਇਸ਼ਤਿਹਾਰ ਪੋਸਟ ਕਰੋ';

  @override
  String get savedRemoved => 'ਸੇਵ ਕੀਤਿਆਂ ਵਿੱਚੋਂ ਹਟਾ ਦਿੱਤਾ';

  @override
  String get savedTabAds => 'ਇਸ਼ਤਿਹਾਰ';

  @override
  String get savedTabJobs => 'ਨੌਕਰੀਆਂ';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੇਵ ਕੀਤੇ ਇਸ਼ਤਿਹਾਰ',
      one: '$count ਸੇਵ ਕੀਤਾ ਇਸ਼ਤਿਹਾਰ',
      zero: '$count ਸੇਵ ਕੀਤੇ ਇਸ਼ਤਿਹਾਰ',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੇਵ ਕੀਤੀਆਂ ਨੌਕਰੀਆਂ',
      one: '$count ਸੇਵ ਕੀਤੀ ਨੌਕਰੀ',
      zero: '$count ਸੇਵ ਕੀਤੀਆਂ ਨੌਕਰੀਆਂ',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'ਸੇਵ ਕੀਤੇ';

  @override
  String savedRemoveItem(String title) {
    return '$title ਨੂੰ ਸੇਵ ਕੀਤਿਆਂ ਵਿੱਚੋਂ ਹਟਾਓ';
  }

  @override
  String get savedNoAds => 'ਹਾਲੇ ਕੋਈ ਸੇਵ ਕੀਤਾ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ';

  @override
  String get savedNoAdsBody => 'ਕਿਸੇ ਵੀ ਇਸ਼ਤਿਹਾਰ ’ਤੇ ਦਿਲ ਦਾ ਨਿਸ਼ਾਨ ਦਬਾਓ, ਉਹ ਇੱਥੇ ਸੇਵ ਰਹੇਗਾ ਅਤੇ ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਦੇਖ ਸਕੋਗੇ।';

  @override
  String get savedBrowseAds => 'ਇਸ਼ਤਿਹਾਰ ਦੇਖੋ';

  @override
  String get savedNoJobs => 'ਹਾਲੇ ਕੋਈ ਸੇਵ ਨੌਕਰੀ ਨਹੀਂ';

  @override
  String get savedNoJobsBody => 'ਨੌਕਰੀਆਂ ਸੇਵ ਕਰੋ ਤਾਂ ਜੋ ਉਨ੍ਹਾਂ ਦੀ ਤੁਲਨਾ ਕਰ ਸਕੋ ਅਤੇ ਬਾਅਦ ਵਿੱਚ ਅਪਲਾਈ ਕਰ ਸਕੋ।';

  @override
  String get savedFindJobs => 'ਨੌਕਰੀਆਂ ਲੱਭੋ';

  @override
  String get ljPayOnDiscussion => 'ਤਨਖ਼ਾਹ ਗੱਲਬਾਤ ਨਾਲ ਤੈਅ ਹੋਵੇਗੀ';

  @override
  String get ljVerifiedNumber => 'ਵੈਰੀਫ਼ਾਈਡ ਨੰਬਰ';

  @override
  String get ljUrgent => 'ਤੁਰੰਤ ਲੋੜ';

  @override
  String get ljEnterAmount => 'ਰਕਮ ਭਰੋ।';

  @override
  String get ljWholeAmounts => 'ਪੂਰੀ ਰਕਮ ਭਰੋ, ਦਸ਼ਮਲਵ ਨਹੀਂ।';

  @override
  String ljTooSmall(int n) {
    return 'ਬਹੁਤ ਘੱਟ: ਨੰਬਰ ਘੱਟੋ-ਘੱਟ $n ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';
  }

  @override
  String ljTooBig(int n) {
    return 'ਬਹੁਤ ਜ਼ਿਆਦਾ: ਨੰਬਰ ਵੱਧ ਤੋਂ ਵੱਧ $n ਹੋ ਸਕਦਾ ਹੈ';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'ਘੱਟੋ-ਘੱਟ $n ਅੱਖਰ ਲਿਖੋ।';
  }

  @override
  String get ljPickKind => 'ਕੰਮ ਦੀ ਕਿਸਮ ਚੁਣੋ।';

  @override
  String get ljLabelTitle => 'ਸਿਰਲੇਖ';

  @override
  String get ljLabelDescription => 'ਵੇਰਵਾ';

  @override
  String get ljLabelPosterName => 'ਮਾਲਕ ਜਾਂ ਦੁਕਾਨ ਦਾ ਨਾਮ';

  @override
  String get ljEnterOpenings => 'ਕਿੰਨੇ ਲੋਕਾਂ ਦੀ ਲੋੜ ਹੈ, ਇਹ ਗਿਣਤੀ ਭਰੋ।';

  @override
  String ljMaxOpenings(int n) {
    return 'ਵੱਧ ਤੋਂ ਵੱਧ $n ਅਸਾਮੀਆਂ ਰੱਖੋ।';
  }

  @override
  String get ljLowestPayToo => 'ਘੱਟੋ-ਘੱਟ ਤਨਖ਼ਾਹ ਵੀ ਭਰੋ, ਜਾਂ ਦੋਵੇਂ ਖ਼ਾਲੀ ਛੱਡੋ।';

  @override
  String get ljHighestBelowLowest => 'ਵੱਧ ਤੋਂ ਵੱਧ ਤਨਖ਼ਾਹ, ਘੱਟੋ-ਘੱਟ ਤਨਖ਼ਾਹ ਤੋਂ ਘੱਟ ਨਹੀਂ ਹੋ ਸਕਦੀ।';

  @override
  String get ljPickCity => 'ਸੂਚੀ ਵਿੱਚੋਂ ਸ਼ਹਿਰ ਚੁਣੋ।';

  @override
  String get ljListIntro => 'ਤੁਹਾਡੇ ਨੇੜੇ ਦਿਹਾੜੀ ਅਤੇ ਮਹੀਨੇਵਾਰ ਕੰਮ। ਇੱਕ ਟੈਪ ਵਿੱਚ ਕਾਲ ਕਰੋ, WhatsApp ਕਰੋ ਜਾਂ ਦਿਲਚਸਪੀ ਦਿਖਾਓ।';

  @override
  String get ljSearchHint => 'ਡਰਾਈਵਰ, ਕੁੱਕ, ਡਿਲੀਵਰੀ, ਸਕਿਉਰਿਟੀ';

  @override
  String get ljClearSearch => 'ਖੋਜ ਹਟਾਓ';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਲੋਕਲ ਨੌਕਰੀਆਂ',
      one: '$count ਲੋਕਲ ਨੌਕਰੀ',
      zero: '$count ਲੋਕਲ ਨੌਕਰੀਆਂ',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'ਕੋਈ ਮਿਲਦੀ-ਜੁਲਦੀ ਲੋਕਲ ਨੌਕਰੀ ਨਹੀਂ ਮਿਲੀ';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" ਲਈ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ। ਛੋਟਾ ਸ਼ਬਦ ਜਾਂ ਘੱਟ ਫ਼ਿਲਟਰ ਅਜ਼ਮਾਓ।';
  }

  @override
  String get ljTryFewerFilters => 'ਘੱਟ ਫ਼ਿਲਟਰ ਜਾਂ ਕੋਈ ਹੋਰ ਸ਼ਹਿਰ ਅਜ਼ਮਾਓ।';

  @override
  String get ljReportJob => 'ਇਸ ਨੌਕਰੀ ਦੀ ਸ਼ਿਕਾਇਤ ਕਰੋ';

  @override
  String get ljReportThanks => 'ਧੰਨਵਾਦ। ਸਾਡੀ ਟੀਮ ਸ਼ਿਕਾਇਤ ਵਾਲੀਆਂ ਨੌਕਰੀਆਂ ਦੀ ਜਾਂਚ ਕਰਦੀ ਹੈ ਅਤੇ ਨਿਯਮ ਤੋੜਨ ਵਾਲੀਆਂ ਪੋਸਟਾਂ ਹਟਾ ਦਿੰਦੀ ਹੈ।';

  @override
  String get ljErrNotOpen => 'ਇਹ ਨੌਕਰੀ ਹੁਣ ਖੁੱਲ੍ਹੀ ਨਹੀਂ ਹੈ। ਹੇਠਾਂ ਮਿਲਦੀਆਂ-ਜੁਲਦੀਆਂ ਨੌਕਰੀਆਂ ਦੇਖੋ।';

  @override
  String get ljErrNoNumber => 'ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਨੇ ਨੰਬਰ ਸਾਂਝਾ ਨਹੀਂ ਕੀਤਾ। \"ਮੈਨੂੰ ਦਿਲਚਸਪੀ ਹੈ\" ਦਬਾਓ, ਉਹ ਤੁਹਾਨੂੰ ਕਾਲ ਕਰ ਸਕਦੇ ਹਨ।';

  @override
  String get ljErrAlreadyInterested => 'ਤੁਸੀਂ ਪਹਿਲਾਂ ਹੀ ਦਿਲਚਸਪੀ ਦਿਖਾ ਚੁੱਕੇ ਹੋ। ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਕੋਲ ਤੁਹਾਡਾ ਨੰਬਰ ਹੈ।';

  @override
  String get ljErrForbidden => 'ਤੁਹਾਡਾ ਅਕਾਊਂਟ ਹਾਲੇ ਇਹ ਨਹੀਂ ਕਰ ਸਕਦਾ। ਜੇ ਇਹ ਗ਼ਲਤ ਲੱਗੇ ਤਾਂ ਸਪੋਰਟ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';

  @override
  String get ljFactPaid => 'ਭੁਗਤਾਨ';

  @override
  String get ljFactShift => 'ਸ਼ਿਫ਼ਟ';

  @override
  String get ljFactWorkers => 'ਕਾਮੇ';

  @override
  String get ljFactOpenings => 'ਅਸਾਮੀਆਂ';

  @override
  String get ljFactStarts => 'ਸ਼ੁਰੂਆਤ';

  @override
  String ljOwnerNote(String status) {
    return 'ਇਹ ਤੁਹਾਡੀ ਪੋਸਟ ਹੈ ($status)। ਕਾਮਿਆਂ ਨੂੰ ਇਹ ਇਸੇ ਤਰ੍ਹਾਂ ਦਿਖਦੀ ਹੈ।';
  }

  @override
  String ljStaffPreview(String status) {
    return 'ਸਟਾਫ਼ ਪ੍ਰੀਵਿਊ: $status। ਇਹ ਪੋਸਟ ਸਭ ਨੂੰ ਨਹੀਂ ਦਿਖਦੀ।';
  }

  @override
  String get ljFilled => 'ਭਰ ਗਈ। ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਹੁਣ ਇਸ ਲਈ ਕਾਲਾਂ ਨਹੀਂ ਲੈ ਰਹੇ।';

  @override
  String ljFilledOn(String date) {
    return '$date ਨੂੰ ਭਰ ਗਈ। ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਹੁਣ ਇਸ ਲਈ ਕਾਲਾਂ ਨਹੀਂ ਲੈ ਰਹੇ।';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'ਇਹ ਪੋਸਟ $status ਹੈ। ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਹੁਣ ਇਸ ਲਈ ਕਾਲਾਂ ਨਹੀਂ ਲੈ ਰਹੇ।';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago ਪੋਸਟ ਹੋਈ';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਵਾਰ ਦੇਖੀ ਗਈ',
      one: '$count ਵਾਰ ਦੇਖੀ ਗਈ',
      zero: '$count ਵਾਰ ਦੇਖੀ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'ਕਾਮੇ ਬਾਰੇ';

  @override
  String get ljAboutWork => 'ਕੰਮ ਬਾਰੇ';

  @override
  String get ljLocation => 'ਟਿਕਾਣਾ';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · ਪੂਰਾ ਪਤਾ ਕਾਲ ’ਤੇ ਦੱਸਿਆ ਜਾਵੇਗਾ';
  }

  @override
  String get ljPostedBy => 'ਪੋਸਟ ਕਰਨ ਵਾਲੇ';

  @override
  String get ljMobileVerified => 'ਮੋਬਾਈਲ ਵੈਰੀਫ਼ਾਈਡ';

  @override
  String get ljMobileNotVerified => 'ਮੋਬਾਈਲ ਵੈਰੀਫ਼ਾਈਡ ਨਹੀਂ';

  @override
  String ljMemberSince(int year) {
    return '$year ਤੋਂ ਮੈਂਬਰ';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚਾਲੂ ਪੋਸਟਾਂ',
      one: '$count ਚਾਲੂ ਪੋਸਟ',
      zero: '$count ਚਾਲੂ ਪੋਸਟਾਂ',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date ਤੱਕ ਖੁੱਲ੍ਹੀ';
  }

  @override
  String ljStaySafe(String site) {
    return 'ਸੁਰੱਖਿਅਤ ਰਹੋ: ਦਿਨ ਦੇ ਚਾਨਣ ਵਿੱਚ ਕੰਮ ਵਾਲੀ ਥਾਂ ’ਤੇ ਹੀ ਮਿਲੋ। ਨੌਕਰੀ ਲਈ ਕਦੇ ਵੀ ਕੋਈ ਫ਼ੀਸ, ਡਿਪਾਜ਼ਿਟ ਜਾਂ ਵਰਦੀ ਦੇ ਪੈਸੇ ਨਾ ਦਿਓ। $site ਕਦੇ ਵੀ OTP ਨਹੀਂ ਮੰਗਦਾ।';
  }

  @override
  String get ljSimilarNear => 'ਤੁਹਾਡੇ ਨੇੜੇ ਮਿਲਦੀਆਂ-ਜੁਲਦੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'ਡਾਇਲਰ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ। ਨੰਬਰ ਹੈ $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ। ਨੰਬਰ ਹੈ $phone';
  }

  @override
  String ljInterestSent(String name) {
    return 'ਹੁਣ $name ਕੋਲ ਤੁਹਾਡਾ ਨੰਬਰ ਹੈ। ਜ਼ਿਆਦਾਤਰ ਲੋਕ ਇੱਕ ਦਿਨ ਵਿੱਚ ਕਾਲ ਕਰ ਲੈਂਦੇ ਹਨ।';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'ਨੰਬਰ ਲੁਕਿਆ ਹੈ: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਦਾ ਨੰਬਰ: $phone';
  }

  @override
  String get ljChatPoster => 'ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਨਾਲ ਚੈਟ ਕਰੋ';

  @override
  String get ljSent => 'ਭੇਜ ਦਿੱਤਾ';

  @override
  String get ljInterested => 'ਦਿਲਚਸਪੀ ਹੈ';

  @override
  String get ljIAmInterested => 'ਮੈਨੂੰ ਦਿਲਚਸਪੀ ਹੈ';

  @override
  String ljInterestBody(String name) {
    return '$name ਨੂੰ ਤੁਹਾਡਾ ਨਾਮ ਅਤੇ ਮੋਬਾਈਲ ਨੰਬਰ ਮਿਲੇਗਾ ਅਤੇ ਉਹ ਤੁਹਾਨੂੰ ਕਾਲ ਕਰ ਸਕਦੇ ਹਨ।';
  }

  @override
  String get ljInterestLineLabel => 'ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਲਈ ਇੱਕ ਲਾਈਨ (ਲਾਜ਼ਮੀ ਨਹੀਂ)';

  @override
  String get ljInterestLineHint => 'ਜਿਵੇਂ: ਮੈਨੂੰ 2 ਸਾਲ ਦਾ ਤਜਰਬਾ ਹੈ ਅਤੇ ਮੈਂ ਨੇੜੇ ਹੀ ਰਹਿੰਦਾ ਹਾਂ। ਕੱਲ੍ਹ ਤੋਂ ਕੰਮ ਸ਼ੁਰੂ ਕਰ ਸਕਦਾ ਹਾਂ।';

  @override
  String get ljNeverPay => 'ਨੌਕਰੀ ਲਈ ਕਦੇ ਵੀ ਕੋਈ ਫ਼ੀਸ ਜਾਂ ਡਿਪਾਜ਼ਿਟ ਨਾ ਦਿਓ।';

  @override
  String get ljSend => 'ਭੇਜੋ';

  @override
  String get ljSending => 'ਭੇਜਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get ljPickReason => 'ਕੋਈ ਕਾਰਨ ਚੁਣੋ।';

  @override
  String get ljTellWhatWrong => 'ਦੱਸੋ ਕਿ ਕੀ ਗ਼ਲਤ ਹੈ।';

  @override
  String get ljReportAnonymous => 'ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਨੂੰ ਨਹੀਂ ਦੱਸਿਆ ਜਾਂਦਾ ਕਿ ਸ਼ਿਕਾਇਤ ਕਿਸ ਨੇ ਕੀਤੀ।';

  @override
  String get ljWhatWrong => 'ਕੀ ਗ਼ਲਤ ਹੈ?';

  @override
  String get ljAnythingElse => 'ਕੁਝ ਹੋਰ (ਲਾਜ਼ਮੀ ਨਹੀਂ)';

  @override
  String get ljSendReport => 'ਸ਼ਿਕਾਇਤ ਭੇਜੋ';

  @override
  String ljChooseLabel(String label) {
    return '$label ਚੁਣੋ';
  }

  @override
  String get ljYes => 'ਹਾਂ';

  @override
  String get ljNo => 'ਨਹੀਂ';

  @override
  String get ljFrom => 'ਤੋਂ';

  @override
  String get ljTo => 'ਤੱਕ';

  @override
  String get ljPickDate => 'ਤਾਰੀਖ਼ ਚੁਣੋ';

  @override
  String ljEgYear(int year) {
    return 'ਜਿਵੇਂ $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label ਚੁਣੋ';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place। ਬਦਲੋ';
  }

  @override
  String get ljPick => 'ਚੁਣੋ';

  @override
  String get ljChange => 'ਬਦਲੋ';

  @override
  String get ljNoPlaceMatch => 'ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get ljKeepTyping => 'ਟਾਈਪ ਕਰਦੇ ਰਹੋ, ਜਾਂ ਕੋਈ ਹੋਰ ਸਪੈਲਿੰਗ ਅਜ਼ਮਾਓ।';

  @override
  String get ljCheckForm => 'ਕਿਰਪਾ ਕਰਕੇ ਫ਼ਾਰਮ ਚੈੱਕ ਕਰੋ';

  @override
  String get ljStepKind => 'ਕੰਮ';

  @override
  String get ljStepKindHead => 'ਕਿਸ ਤਰ੍ਹਾਂ ਦਾ ਕੰਮ?';

  @override
  String get ljStepDetails => 'ਵੇਰਵੇ';

  @override
  String get ljStepDetailsHead => 'ਕੰਮ ਬਾਰੇ ਦੱਸੋ';

  @override
  String get ljStepPay => 'ਤਨਖ਼ਾਹ ਅਤੇ ਥਾਂ';

  @override
  String get ljStepPayHead => 'ਤਨਖ਼ਾਹ ਅਤੇ ਥਾਂ';

  @override
  String get ljStepReview => 'ਚੈੱਕ ਕਰੋ';

  @override
  String get ljStepReviewHead => 'ਆਪਣੀ ਪੋਸਟ ਚੈੱਕ ਕਰੋ';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'ਕਦਮ $n/$total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'ਕਦਮ $n/$total · $name';
  }

  @override
  String get ljFreeMinute => 'ਮੁਫ਼ਤ, ਬੱਸ ਇੱਕ ਮਿੰਟ ਲੱਗੇਗਾ';

  @override
  String get ljPostTitle => 'ਲੋਕਲ ਨੌਕਰੀ ਪੋਸਟ ਕਰੋ';

  @override
  String get ljEditTitle => 'ਆਪਣੀ ਪੋਸਟ ਬਦਲੋ';

  @override
  String get ljFieldsFailedLong => 'ਇਸ ਕੰਮ ਦੇ ਸਵਾਲ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੇ। ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get ljFieldsLoading => 'ਇਸ ਕੰਮ ਦੇ ਸਵਾਲ ਲੋਡ ਹੋ ਰਹੇ ਹਨ…';

  @override
  String get ljFieldsFailed => 'ਇਸ ਕੰਮ ਦੇ ਸਵਾਲ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੇ';

  @override
  String get ljCheckConnection => 'ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get ljLimitHit => 'ਤੁਹਾਡੀਆਂ ਮੁਫ਼ਤ ਪੋਸਟਾਂ ਖ਼ਤਮ ਹੋ ਗਈਆਂ ਹਨ';

  @override
  String get ljCheckPost => 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣੀ ਪੋਸਟ ਚੈੱਕ ਕਰੋ';

  @override
  String get ljGoMyPosts => 'ਮੇਰੀਆਂ ਪੋਸਟਾਂ ’ਤੇ ਜਾਓ';

  @override
  String get ljSaveChanges => 'ਬਦਲਾਅ ਸੇਵ ਕਰੋ';

  @override
  String get ljSaveDraft => 'ਡਰਾਫ਼ਟ ਵਿੱਚ ਸੇਵ ਕਰੋ';

  @override
  String get ljPostJob => 'ਨੌਕਰੀ ਪੋਸਟ ਕਰੋ';

  @override
  String get ljContinue => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get ljPostingBecause => 'ਮੈਂ ਪੋਸਟ ਕਰ ਰਿਹਾ/ਰਹੀ ਹਾਂ ਕਿਉਂਕਿ *';

  @override
  String get ljNeedWorker => 'ਮੈਨੂੰ ਕਾਮਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get ljNeedWork => 'ਮੈਨੂੰ ਕੰਮ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get ljKindRequired => 'ਕੰਮ ਦੀ ਕਿਸਮ *';

  @override
  String get ljJobTitleLabel => 'ਨੌਕਰੀ ਦਾ ਸਿਰਲੇਖ *';

  @override
  String get ljTitleHintSeek => 'ਜਿਵੇਂ: ਤਜਰਬੇਕਾਰ ਡਰਾਈਵਰ, ਫੁੱਲ-ਟਾਈਮ ਕੰਮ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get ljTitleHintHire => 'ਜਿਵੇਂ: ਆਪਣੀ ਬਾਈਕ ਵਾਲਾ ਡਿਲੀਵਰੀ ਪਾਰਟਨਰ';

  @override
  String get ljNameLabelSeek => 'ਤੁਹਾਡਾ ਨਾਮ *';

  @override
  String get ljNameLabelHire => 'ਤੁਹਾਡਾ ਨਾਮ ਜਾਂ ਦੁਕਾਨ ਦਾ ਨਾਮ *';

  @override
  String get ljNameHintSeek => 'ਜਿਵੇਂ: ਗੁਰਪ੍ਰੀਤ ਸਿੰਘ';

  @override
  String get ljNameHintHire => 'ਜਿਵੇਂ: ਸ਼੍ਰੀ ਰਿਟੇਲ ਮਾਰਟ';

  @override
  String get ljTiming => 'ਸਮਾਂ';

  @override
  String get ljHowManySeek => 'ਕਿੰਨੇ ਕਾਮੇ (ਤੁਸੀਂ ਅਤੇ ਤੁਹਾਡੀ ਟੀਮ)?';

  @override
  String get ljHowManyHire => 'ਕਿੰਨੇ ਲੋਕ ਚਾਹੀਦੇ ਹਨ?';

  @override
  String ljUpTo(int n) {
    return '$n ਤੱਕ';
  }

  @override
  String get ljStartSeek => 'ਕਦੋਂ ਤੋਂ ਕੰਮ ਸ਼ੁਰੂ ਕਰ ਸਕਦੇ ਹੋ (ਲਾਜ਼ਮੀ ਨਹੀਂ)';

  @override
  String get ljStartHire => 'ਕੰਮ ਕਦੋਂ ਤੋਂ ਸ਼ੁਰੂ ਹੋਵੇਗਾ (ਲਾਜ਼ਮੀ ਨਹੀਂ)';

  @override
  String get ljClearDate => 'ਤਾਰੀਖ਼ ਹਟਾਓ';

  @override
  String get ljUrgentSeek => 'ਤੁਰੰਤ: ਮੈਂ ਹੁਣੇ ਤੋਂ ਕੰਮ ਸ਼ੁਰੂ ਕਰ ਸਕਦਾ/ਸਕਦੀ ਹਾਂ';

  @override
  String get ljUrgentHire => 'ਤੁਰੰਤ: ਮੈਨੂੰ ਅੱਜ ਜਾਂ ਕੱਲ੍ਹ ਕਿਸੇ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get ljDescriptionLabel => 'ਵੇਰਵਾ *';

  @override
  String get ljDescHintSeek => 'ਤੁਹਾਡਾ ਤਜਰਬਾ, ਕਿਹੜੇ ਇਲਾਕਿਆਂ ਵਿੱਚ ਕੰਮ ਕਰ ਸਕਦੇ ਹੋ, ਕਦੋਂ ਵਿਹਲੇ ਹੋ…';

  @override
  String get ljDescHintHire => 'ਕੰਮ ਕੀ ਹੈ, ਸਮਾਂ, ਤਨਖ਼ਾਹ ਕਦੋਂ ਮਿਲੇਗੀ, ਤੁਸੀਂ ਕੀ ਦਿਓਗੇ (ਖਾਣਾ, ਰਹਿਣਾ)…';

  @override
  String ljAtLeastChars(int n) {
    return 'ਘੱਟੋ-ਘੱਟ $n ਅੱਖਰ।';
  }

  @override
  String get ljNoPhoneInDesc => 'ਫ਼ੋਨ ਨੰਬਰ ਨਾ ਲਿਖੋ: ਲੋਕ Call ਅਤੇ WhatsApp ਬਟਨਾਂ ਰਾਹੀਂ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਤੁਹਾਡੇ ਤੱਕ ਪਹੁੰਚਦੇ ਹਨ।';

  @override
  String get ljPayExpect => 'ਤੁਹਾਨੂੰ ਕਿੰਨੀ ਤਨਖ਼ਾਹ ਚਾਹੀਦੀ ਹੈ';

  @override
  String get ljPay => 'ਤਨਖ਼ਾਹ';

  @override
  String get ljUpToOptional => 'ਤੱਕ (ਲਾਜ਼ਮੀ ਨਹੀਂ)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview। \"ਤਨਖ਼ਾਹ ਗੱਲਬਾਤ ਨਾਲ ਤੈਅ ਹੋਵੇਗੀ\" ਲਈ ਦੋਵੇਂ ਖ਼ਾਲੀ ਛੱਡੋ।';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview। \"ਤਨਖ਼ਾਹ ਗੱਲਬਾਤ ਨਾਲ ਤੈਅ ਹੋਵੇਗੀ\" ਲਈ ਦੋਵੇਂ ਖ਼ਾਲੀ ਛੱਡੋ, ਪਰ ਸਾਫ਼ ਤਨਖ਼ਾਹ ਵਾਲੀਆਂ ਪੋਸਟਾਂ ਨੂੰ ਜ਼ਿਆਦਾ ਕਾਲਾਂ ਆਉਂਦੀਆਂ ਹਨ।';
  }

  @override
  String get ljCity => 'ਸ਼ਹਿਰ';

  @override
  String get ljTypeCity => 'ਆਪਣਾ ਸ਼ਹਿਰ ਲਿਖੋ';

  @override
  String get ljLocality => 'ਇਲਾਕਾ ਜਾਂ ਮੁਹੱਲਾ';

  @override
  String get ljLocalityHint => 'ਲਾਜ਼ਮੀ ਨਹੀਂ, ਜਿਵੇਂ ਤੁਹਾਡਾ ਇਲਾਕਾ';

  @override
  String get ljPrivacyNote =>
      'ਲੋਕਾਂ ਨੂੰ ਸਿਰਫ਼ ਇਲਾਕਾ ਦਿਖਦਾ ਹੈ, ਤੁਹਾਡਾ ਪੂਰਾ ਪਤਾ ਕਦੇ ਨਹੀਂ। ਤੁਹਾਡਾ ਨੰਬਰ ਉਦੋਂ ਤੱਕ ਲੁਕਿਆ ਰਹਿੰਦਾ ਹੈ ਜਦੋਂ ਤੱਕ ਕੋਈ ਸਾਈਨ ਇਨ ਕੀਤਾ ਵਿਅਕਤੀ Call ਨਹੀਂ ਦਬਾਉਂਦਾ।';

  @override
  String get ljRowPosting => 'ਪੋਸਟ ਦੀ ਕਿਸਮ';

  @override
  String get ljRowKind => 'ਕੰਮ ਦੀ ਕਿਸਮ';

  @override
  String get ljRowTitle => 'ਸਿਰਲੇਖ';

  @override
  String get ljRowName => 'ਨਾਮ';

  @override
  String get ljRowEmployer => 'ਰੁਜ਼ਗਾਰਦਾਤਾ';

  @override
  String get ljRowPlace => 'ਥਾਂ';

  @override
  String get ljRowDescription => 'ਵੇਰਵਾ';

  @override
  String ljFreePosts(int count, int days) {
    return 'ਤੁਸੀਂ ਹਰ $days ਦਿਨਾਂ ਵਿੱਚ $count ਨੌਕਰੀਆਂ ਮੁਫ਼ਤ ਪੋਸਟ ਕਰ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get ljAutoPublish => 'ਜ਼ਿਆਦਾਤਰ ਪੋਸਟਾਂ ਤੁਰੰਤ ਲਾਈਵ ਹੋ ਜਾਂਦੀਆਂ ਹਨ; ਕੁਝ ਦੀ ਪਹਿਲਾਂ ਜਾਂਚ ਹੁੰਦੀ ਹੈ।';

  @override
  String get ljTeamChecks => 'ਸਾਡੀ ਟੀਮ ਹਰ ਪੋਸਟ ਪਹਿਲਾਂ ਚੈੱਕ ਕਰਦੀ ਹੈ, ਆਮ ਤੌਰ ’ਤੇ 30 ਮਿੰਟਾਂ ਦੇ ਅੰਦਰ।';

  @override
  String get ljAddMobileFirst => 'ਪਹਿਲਾਂ ਆਪਣੇ ਅਕਾਊਂਟ ਵਿੱਚ ਮੋਬਾਈਲ ਨੰਬਰ ਜੋੜੋ';

  @override
  String get ljAddMobileBody => 'ਕਾਮੇ ਇਸੇ ’ਤੇ ਤੁਹਾਨੂੰ ਕਾਲ ਕਰਨਗੇ। ਤੁਸੀਂ ਹੁਣੇ ਫ਼ਾਰਮ ਭਰ ਕੇ ਡਰਾਫ਼ਟ ਸੇਵ ਕਰ ਸਕਦੇ ਹੋ, ਨੰਬਰ ਜੁੜਨ ਤੋਂ ਬਾਅਦ ਭੇਜ ਦਿਓ।';

  @override
  String get ljAddNumber => 'ਆਪਣਾ ਨੰਬਰ ਜੋੜੋ';

  @override
  String get ljDoneDraft => 'ਡਰਾਫ਼ਟ ਵਿੱਚ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get ljDoneChangesLive => 'ਤੁਹਾਡੇ ਬਦਲਾਅ ਲਾਈਵ ਹਨ';

  @override
  String get ljDoneLive => 'ਤੁਹਾਡੀ ਨੌਕਰੀ ਲਾਈਵ ਹੈ';

  @override
  String get ljDoneChangesReview => 'ਤੁਹਾਡੇ ਬਦਲਾਵਾਂ ਦੀ ਜਾਂਚ ਹੋ ਰਹੀ ਹੈ';

  @override
  String get ljDoneReview => 'ਨੌਕਰੀ ਜਾਂਚ ਲਈ ਭੇਜ ਦਿੱਤੀ ਗਈ';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" ਸੇਵ ਹੋ ਗਈ। ਜਦੋਂ ਤਿਆਰ ਹੋਵੋ, \'ਮੇਰੀਆਂ ਪੋਸਟਾਂ\' ਵਿੱਚੋਂ ਭੇਜ ਦਿਓ।';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" ਲਾਈਵ ਹੈ। ਨੇੜੇ ਦੇ ਲੋਕ ਹੁਣ ਤੁਹਾਨੂੰ ਕਾਲ ਜਾਂ WhatsApp ਕਰ ਸਕਦੇ ਹਨ।';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" ਛੋਟੀ ਜਿਹੀ ਜਾਂਚ ਤੋਂ ਬਾਅਦ ਲਾਈਵ ਹੋਵੇਗੀ, ਆਮ ਤੌਰ ’ਤੇ 30 ਮਿੰਟਾਂ ਦੇ ਅੰਦਰ।';
  }

  @override
  String get ljJustNow => 'ਹੁਣੇ-ਹੁਣੇ';

  @override
  String get ljQuickCheck => 'ਸਾਡੀ ਟੀਮ ਦੀ ਛੋਟੀ ਜਿਹੀ ਜਾਂਚ';

  @override
  String get ljPassed => 'ਪੂਰੀ ਹੋਈ';

  @override
  String get ljAfterSend => 'ਭੇਜਣ ਤੋਂ ਬਾਅਦ';

  @override
  String get ljAbout30 => 'ਲਗਭਗ 30 ਮਿੰਟ';

  @override
  String get ljLiveCanCall => 'ਲਾਈਵ: ਲੋਕ ਤੁਹਾਨੂੰ ਕਾਲ ਕਰ ਸਕਦੇ ਹਨ';

  @override
  String get ljNow => 'ਹੁਣ';

  @override
  String get ljWeWillTell => 'ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸਾਂਗੇ';

  @override
  String get ljMyPosts => 'ਮੇਰੀਆਂ ਪੋਸਟਾਂ';

  @override
  String get ljSeeInReview => 'ਜਾਂਚ ਵਿੱਚ ਚੱਲ ਰਹੀਆਂ ਪੋਸਟਾਂ ਦੇਖੋ';

  @override
  String get ljSeeYourPost => 'ਆਪਣੀ ਪੋਸਟ ਦੇਖੋ';

  @override
  String get ljPreviewPost => 'ਆਪਣੀ ਪੋਸਟ ਦਾ ਪ੍ਰੀਵਿਊ ਦੇਖੋ';

  @override
  String get ljPostAnother => 'ਇੱਕ ਹੋਰ ਨੌਕਰੀ ਪੋਸਟ ਕਰੋ';

  @override
  String get ljEmptyActive => 'ਹਾਲੇ ਕੋਈ ਲਾਈਵ ਪੋਸਟ ਨਹੀਂ ਹੈ।';

  @override
  String get ljEmptyPending => 'ਜਾਂਚ ਲਈ ਕੁਝ ਬਾਕੀ ਨਹੀਂ। ਨਵੀਆਂ ਪੋਸਟਾਂ ਸਾਡੀ ਟੀਮ ਦੀ ਜਾਂਚ ਦੌਰਾਨ ਇੱਥੇ ਦਿਖਦੀਆਂ ਹਨ।';

  @override
  String get ljEmptyDraft => 'ਕੋਈ ਡਰਾਫ਼ਟ ਨਹੀਂ।';

  @override
  String get ljEmptyClosed => 'ਜਿਨ੍ਹਾਂ ਪੋਸਟਾਂ ਨੂੰ ਤੁਸੀਂ \'ਭਰ ਗਈ\' ਮਾਰਕ ਕਰੋਗੇ, ਉਹ ਇੱਥੇ ਦਿਖਣਗੀਆਂ।';

  @override
  String get ljEmptyExpired => 'ਕੋਈ ਮਿਆਦ ਪੁੱਗੀ ਪੋਸਟ ਨਹੀਂ।';

  @override
  String get ljEmptyRejected => 'ਕੋਈ ਪੋਸਟ ਨਾਮਨਜ਼ੂਰ ਨਹੀਂ ਹੋਈ।';

  @override
  String get ljEmptyRemoved => 'ਕੋਈ ਪੋਸਟ ਹਟਾਈ ਨਹੀਂ ਗਈ।';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੋਸਟਾਂ · ਨੇੜੇ ਦੇ ਕਾਮੇ ਅਤੇ ਸਟਾਫ਼ ਜਿਨ੍ਹਾਂ ਨੂੰ ਤੁਸੀਂ ਰੱਖ ਰਹੇ ਹੋ',
      one: '$count ਪੋਸਟ · ਨੇੜੇ ਦੇ ਕਾਮੇ ਅਤੇ ਸਟਾਫ਼ ਜਿਨ੍ਹਾਂ ਨੂੰ ਤੁਸੀਂ ਰੱਖ ਰਹੇ ਹੋ',
      zero: '$count ਪੋਸਟਾਂ · ਨੇੜੇ ਦੇ ਕਾਮੇ ਅਤੇ ਸਟਾਫ਼ ਜਿਨ੍ਹਾਂ ਨੂੰ ਤੁਸੀਂ ਰੱਖ ਰਹੇ ਹੋ',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'ਨੇੜੇ ਦਾ ਦਿਹਾੜੀ ਦਾ ਕੰਮ ਅਤੇ ਸਟਾਫ਼ ਜਿਸ ਨੂੰ ਤੁਸੀਂ ਰੱਖ ਰਹੇ ਹੋ';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੋਸਟਾਂ ਜਾਂਚ ਵਿੱਚ',
      one: '$count ਪੋਸਟ ਜਾਂਚ ਵਿੱਚ',
      zero: '$count ਪੋਸਟਾਂ ਜਾਂਚ ਵਿੱਚ',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'ਆਮ ਤੌਰ ’ਤੇ 30 ਮਿੰਟਾਂ ਵਿੱਚ ਲਾਈਵ ਹੋ ਜਾਂਦੀ ਹੈ। ਕਾਮਿਆਂ ਦੀ ਸੁਰੱਖਿਆ ਲਈ ਅਸੀਂ ਤਨਖ਼ਾਹ ਅਤੇ ਜਾਣਕਾਰੀ ਚੈੱਕ ਕਰਦੇ ਹਾਂ।';

  @override
  String get ljMyLocalPosts => 'ਮੇਰੀਆਂ ਲੋਕਲ ਪੋਸਟਾਂ';

  @override
  String get ljNothingHere => 'ਇੱਥੇ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get ljNotPostedYet => 'ਤੁਸੀਂ ਹਾਲੇ ਤੱਕ ਕੋਈ ਨੌਕਰੀ ਪੋਸਟ ਨਹੀਂ ਕੀਤੀ';

  @override
  String get ljPickAnotherTab => 'ਕੋਈ ਹੋਰ ਟੈਬ ਚੁਣੋ।';

  @override
  String get ljPostFreePitch => 'ਲੋਕਲ ਨੌਕਰੀ ਮੁਫ਼ਤ ਪੋਸਟ ਕਰੋ। ਨੇੜੇ ਦੇ ਲੋਕ ਸਿੱਧੇ ਤੁਹਾਨੂੰ ਕਾਲ ਜਾਂ WhatsApp ਕਰਨਗੇ।';

  @override
  String get ljShowAllPosts => 'ਸਾਰੀਆਂ ਪੋਸਟਾਂ ਦਿਖਾਓ';

  @override
  String get ljActSubmit => 'ਜਾਂਚ ਲਈ ਭੇਜੋ';

  @override
  String get ljActSubmitDone => 'ਭੇਜ ਦਿੱਤੀ। ਛੋਟੀ ਜਿਹੀ ਜਾਂਚ ਤੋਂ ਬਾਅਦ ਲਾਈਵ ਹੋਵੇਗੀ।';

  @override
  String get ljActRenew => 'ਮੁਫ਼ਤ ਰੀਨਿਊ ਕਰੋ';

  @override
  String get ljActRenewDone => 'ਰੀਨਿਊ ਹੋ ਗਈ।';

  @override
  String get ljActClose => 'ਭਰ ਗਈ ਮਾਰਕ ਕਰੋ';

  @override
  String get ljActCloseDone => 'ਬੰਦ ਹੋ ਗਈ। ਕਾਮਿਆਂ ਨੂੰ ਦਿਖੇਗਾ ਕਿ ਥਾਂ ਭਰ ਗਈ ਹੈ।';

  @override
  String get ljActDeleteDone => 'ਮਿਟਾ ਦਿੱਤੀ।';

  @override
  String get ljCloseQ => 'ਇਸ ਨੌਕਰੀ ਨੂੰ \'ਭਰ ਗਈ\' ਮਾਰਕ ਕਰਨਾ ਹੈ?';

  @override
  String get ljCloseBody =>
      'ਇਹ ਖੋਜ ਵਿੱਚ ਦਿਖਣੀ ਬੰਦ ਹੋ ਜਾਵੇਗੀ ਅਤੇ ਕਾਮਿਆਂ ਨੂੰ ਦਿਖੇਗਾ ਕਿ ਥਾਂ ਭਰ ਗਈ ਹੈ। ਤੁਹਾਡਾ ਨੰਬਰ ਹੁਣ ਨਹੀਂ ਦਿਖੇਗਾ। ਜੇ ਫਿਰ ਕਿਸੇ ਦੀ ਲੋੜ ਹੋਵੇ ਤਾਂ ਬਾਅਦ ਵਿੱਚ ਰੀਨਿਊ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get ljNotYet => 'ਹਾਲੇ ਨਹੀਂ';

  @override
  String get ljDeleteQ => 'ਇਹ ਪੋਸਟ ਮਿਟਾਉਣੀ ਹੈ?';

  @override
  String get ljDeleteBody => 'ਇਹ ਕਾਮਿਆਂ ਲਈ ਤੁਰੰਤ ਹਟ ਜਾਵੇਗੀ ਅਤੇ ਵਾਪਸ ਨਹੀਂ ਆ ਸਕਦੀ। ਮਿਟਾਈ ਗਈ ਪੋਸਟ ਵੀ ਤੁਹਾਡੀਆਂ ਮੁਫ਼ਤ ਪੋਸਟਾਂ ਵਿੱਚ ਗਿਣੀ ਜਾਂਦੀ ਹੈ।';

  @override
  String get ljKeepIt => 'ਰਹਿਣ ਦਿਓ';

  @override
  String get ljDeletePost => 'ਪੋਸਟ ਮਿਟਾਓ';

  @override
  String get ljEditToFix => 'ਇਸ ਨੂੰ ਠੀਕ ਕਰਨ ਲਈ ਪੋਸਟ ਐਡਿਟ ਕਰੋ।';

  @override
  String get ljNoCityYet => 'ਹਾਲੇ ਕੋਈ ਸ਼ਹਿਰ ਨਹੀਂ';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago ਪੋਸਟ ਹੋਈ';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਕਾਲਾਂ ਅਤੇ WhatsApp',
      one: '$count ਕਾਲ ਜਾਂ WhatsApp',
      zero: '$count ਕਾਲਾਂ ਅਤੇ WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count ਨੂੰ ਦਿਲਚਸਪੀ ਹੈ';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਵਾਰ ਸੇਵ', one: '$count ਵਾਰ ਸੇਵ', zero: '$count ਵਾਰ ਸੇਵ');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'ਅੱਜ ਮਿਆਦ ਪੁੱਗ ਜਾਵੇਗੀ';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨਾਂ ਵਿੱਚ ਮਿਆਦ ਪੁੱਗੇਗੀ',
      one: '$count ਦਿਨ ਵਿੱਚ ਮਿਆਦ ਪੁੱਗੇਗੀ',
      zero: '$count ਦਿਨਾਂ ਵਿੱਚ ਮਿਆਦ ਪੁੱਗੇਗੀ',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨ ਹੋਰ ਲਾਈਵ ਰਹੇਗੀ',
      one: '$count ਦਿਨ ਹੋਰ ਲਾਈਵ ਰਹੇਗੀ',
      zero: '$count ਦਿਨ ਹੋਰ ਲਾਈਵ ਰਹੇਗੀ',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'ਸਾਡੀ ਟੀਮ ਨੇ ਹਟਾ ਦਿੱਤੀ।';

  @override
  String get ljFixAndSend => 'ਇਸ ਨੂੰ ਠੀਕ ਕਰਕੇ ਦੁਬਾਰਾ ਭੇਜੋ।';

  @override
  String get ljTeamChecksPay => 'ਸਾਡੀ ਟੀਮ ਤਨਖ਼ਾਹ ਅਤੇ ਜਾਣਕਾਰੀ ਚੈੱਕ ਕਰਦੀ ਹੈ, ਆਮ ਤੌਰ ’ਤੇ 30 ਮਿੰਟਾਂ ਦੇ ਅੰਦਰ।';

  @override
  String get ljEdit => 'ਸੋਧੋ';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਦਿਲਚਸਪੀ ਦਿਖਾਉਣ ਵਾਲੇ $count ਲੋਕ ਅਤੇ ਉਨ੍ਹਾਂ ਦੇ ਨੰਬਰ ਦੇਖੋ',
      one: 'ਦਿਲਚਸਪੀ ਦਿਖਾਉਣ ਵਾਲਾ $count ਵਿਅਕਤੀ ਅਤੇ ਉਸਦਾ ਨੰਬਰ ਦੇਖੋ',
      zero: 'ਦਿਲਚਸਪੀ ਦਿਖਾਉਣ ਵਾਲੇ $count ਲੋਕ ਅਤੇ ਉਨ੍ਹਾਂ ਦੇ ਨੰਬਰ ਦੇਖੋ',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ';
  }

  @override
  String get ljInterestedPeople => 'ਦਿਲਚਸਪੀ ਦਿਖਾਉਣ ਵਾਲੇ ਲੋਕ';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਹੁਣ ਤੱਕ $count ਲੋਕ · $contacts',
      one: 'ਹੁਣ ਤੱਕ $count ਵਿਅਕਤੀ · $contacts',
      zero: 'ਹੁਣ ਤੱਕ $count ਲੋਕ · $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'ਇਨ੍ਹਾਂ ਨੇ \"ਮੈਨੂੰ ਦਿਲਚਸਪੀ ਹੈ\" ਦਬਾ ਕੇ ਆਪਣਾ ਨੰਬਰ ਸਾਂਝਾ ਕੀਤਾ ਹੈ। ਇਨ੍ਹਾਂ ਨੂੰ ਸਿਰਫ਼ ਇਸੇ ਕੰਮ ਬਾਰੇ ਕਾਲ ਕਰੋ।';

  @override
  String get ljNoNumber => 'ਕੋਈ ਨੰਬਰ ਨਹੀਂ';

  @override
  String get ljCall => 'ਕਾਲ ਕਰੋ';

  @override
  String get ljNobodyYet => 'ਹਾਲੇ ਕੋਈ ਨਹੀਂ';

  @override
  String get ljNobodyActive =>
      'ਜਦੋਂ ਕੋਈ \"ਮੈਨੂੰ ਦਿਲਚਸਪੀ ਹੈ\" ਦਬਾਏਗਾ, ਉਸਦਾ ਨਾਮ ਅਤੇ ਨੰਬਰ ਇੱਥੇ ਦਿਖੇਗਾ। ਜ਼ਿਆਦਾ ਲੋਕਾਂ ਤੱਕ ਪਹੁੰਚਣ ਲਈ ਆਪਣੀ ਪੋਸਟ WhatsApp ’ਤੇ ਸਾਂਝੀ ਕਰੋ।';

  @override
  String get ljNobodyNotLive => 'ਪੋਸਟ ਲਾਈਵ ਹੋਣ ਤੋਂ ਬਾਅਦ ਲੋਕ ਦਿਲਚਸਪੀ ਦਿਖਾ ਸਕਦੇ ਹਨ।';

  @override
  String get chatToday => 'ਅੱਜ';

  @override
  String get chatYesterday => 'ਕੱਲ੍ਹ';

  @override
  String get chatUpdate => 'ਅੱਪਡੇਟ';

  @override
  String get chatNoMessages => 'ਹਾਲੇ ਕੋਈ ਮੈਸੇਜ ਨਹੀਂ';

  @override
  String get chatMessageDeleted => 'ਇਹ ਮੈਸੇਜ ਮਿਟਾ ਦਿੱਤਾ ਗਿਆ';

  @override
  String get chatOffer => 'ਆਫ਼ਰ';

  @override
  String get chatPhoto => 'ਫ਼ੋਟੋ';

  @override
  String get chatFile => 'ਫ਼ਾਈਲ';

  @override
  String chatPreviewMine(String text) {
    return 'ਤੁਸੀਂ: $text';
  }

  @override
  String get chatMute8h => '8 ਘੰਟਿਆਂ ਲਈ ਮਿਊਟ ਕਰੋ';

  @override
  String get chatMuteWeek => 'ਇੱਕ ਹਫ਼ਤੇ ਲਈ ਮਿਊਟ ਕਰੋ';

  @override
  String get chatMuteForever => 'ਜਦੋਂ ਤੱਕ ਮੈਂ ਵਾਪਸ ਚਾਲੂ ਨਾ ਕਰਾਂ, ਮਿਊਟ ਰੱਖੋ';

  @override
  String get chatFilesOpenFailed => 'ਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕੀਆਂ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String chatFileTypes(String types) {
    return 'ਤੁਸੀਂ $types ਫ਼ਾਈਲਾਂ ਭੇਜ ਸਕਦੇ ਹੋ।';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'ਫ਼ਾਈਲ ਵੱਧ ਤੋਂ ਵੱਧ $mb MB ਦੀ ਹੋ ਸਕਦੀ ਹੈ।';
  }

  @override
  String get chatFileEmpty => 'ਇਹ ਫ਼ਾਈਲ ਖ਼ਾਲੀ ਹੈ।';

  @override
  String chatAcceptQ(String amount) {
    return '$amount ਦਾ ਆਫ਼ਰ ਮਨਜ਼ੂਰ ਕਰਨਾ ਹੈ?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name ਨੂੰ ਤੁਰੰਤ ਦੱਸ ਦਿੱਤਾ ਜਾਵੇਗਾ। ਕਿਸੇ ਸੁਰੱਖਿਅਤ ਥਾਂ ’ਤੇ ਮਿਲੋ ਅਤੇ ਪੈਸੇ ਦੇਣ ਜਾਂ ਸਾਮਾਨ ਸੌਂਪਣ ਤੋਂ ਪਹਿਲਾਂ ਸਭ ਕੁਝ ਚੰਗੀ ਤਰ੍ਹਾਂ ਚੈੱਕ ਕਰੋ।';
  }

  @override
  String get chatAcceptOffer => 'ਆਫ਼ਰ ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get chatDeclineQ => 'ਇਹ ਆਫ਼ਰ ਠੁਕਰਾਉਣਾ ਹੈ?';

  @override
  String chatDeclineBody(String name) {
    return 'ਜਦੋਂ ਤੱਕ ਆਫ਼ਰ ਬਾਕੀ ਹਨ, $name ਨਵਾਂ ਆਫ਼ਰ ਭੇਜ ਸਕਦੇ ਹਨ।';
  }

  @override
  String get chatDecline => 'ਠੁਕਰਾਓ';

  @override
  String get chatWithdrawQ => 'ਆਪਣਾ ਆਫ਼ਰ ਵਾਪਸ ਲੈਣਾ ਹੈ?';

  @override
  String get chatWithdrawBody => 'ਜਦੋਂ ਤੱਕ ਆਫ਼ਰ ਬਾਕੀ ਹਨ, ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਨਵਾਂ ਆਫ਼ਰ ਦੇ ਸਕਦੇ ਹੋ।';

  @override
  String get chatWithdraw => 'ਵਾਪਸ ਲਓ';

  @override
  String get chatUnmute => 'ਅਨਮਿਊਟ ਕਰੋ';

  @override
  String get chatArchive => 'ਚੈਟ ਆਰਕਾਈਵ ਕਰੋ';

  @override
  String get chatUnarchive => 'ਵਾਪਸ ਇਨਬਾਕਸ ਵਿੱਚ ਲੈ ਜਾਓ';

  @override
  String chatReportWho(String name) {
    return '$name ਦੀ ਸ਼ਿਕਾਇਤ ਕਰੋ';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name ਨੂੰ ਅਨਬਲੌਕ ਕਰੋ';
  }

  @override
  String chatBlockWho(String name) {
    return '$name ਨੂੰ ਬਲੌਕ ਕਰੋ';
  }

  @override
  String get chatReportThanks => 'ਧੰਨਵਾਦ। ਸਾਡੀ ਟੀਮ ਸ਼ਿਕਾਇਤ ਵਾਲੀਆਂ ਚੈਟਾਂ ਪੜ੍ਹਦੀ ਹੈ ਅਤੇ ਨਿਯਮ ਤੋੜਨ ਵਾਲਿਆਂ ਨੂੰ ਬਲੌਕ ਕਰਦੀ ਹੈ।';

  @override
  String chatBlockQ(String name) {
    return '$name ਨੂੰ ਬਲੌਕ ਕਰਨਾ ਹੈ?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name ਤੁਹਾਨੂੰ ਕਿਸੇ ਵੀ ਚੈਟ ਵਿੱਚ ਮੈਸੇਜ ਜਾਂ ਆਫ਼ਰ ਨਹੀਂ ਭੇਜ ਸਕਣਗੇ। ਉਨ੍ਹਾਂ ਨੂੰ ਇਸ ਬਾਰੇ ਨਹੀਂ ਦੱਸਿਆ ਜਾਵੇਗਾ। ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਇੱਥੋਂ ਹੀ ਅਨਬਲੌਕ ਕਰ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get chatBlock => 'ਬਲੌਕ ਕਰੋ';

  @override
  String get chatLoadingChat => 'ਚੈਟ ਲੋਡ ਹੋ ਰਹੀ ਹੈ';

  @override
  String get chatUnavailable => 'ਇਹ ਚੈਟ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get chatUnavailableBody => 'ਹੋ ਸਕਦਾ ਹੈ ਇਸ ਨੂੰ ਹਟਾ ਦਿੱਤਾ ਗਿਆ ਹੋਵੇ, ਜਾਂ ਇਹ ਤੁਹਾਡੀ ਚੈਟ ਨਾ ਹੋਵੇ।';

  @override
  String get chatPhoneVerified => 'ਫ਼ੋਨ ਵੈਰੀਫ਼ਾਈਡ';

  @override
  String chatMemberSince(int year) {
    return '$year ਤੋਂ ਮੈਂਬਰ';
  }

  @override
  String get chatMuted => 'ਮਿਊਟ';

  @override
  String get chatArchived => 'ਆਰਕਾਈਵ';

  @override
  String get chatOptions => 'ਚੈਟ ਦੇ ਵਿਕਲਪ';

  @override
  String get chatDismiss => 'ਹਟਾਓ';

  @override
  String get chatBackToChats => 'ਚੈਟਾਂ ’ਤੇ ਵਾਪਸ';

  @override
  String get chatShowOlder => 'ਪੁਰਾਣੇ ਮੈਸੇਜ ਦਿਖਾਓ';

  @override
  String get chatSafetyTip => 'ਸੁਰੱਖਿਅਤ ਰਹੋ: ਭੀੜ ਵਾਲੀ ਥਾਂ ’ਤੇ ਮਿਲੋ, ਪਹਿਲਾਂ ਸਾਮਾਨ ਚੈੱਕ ਕਰੋ, ਅਤੇ ਕਦੇ ਵੀ OTP ਸਾਂਝਾ ਨਾ ਕਰੋ ਜਾਂ ਪਹਿਲਾਂ ਟੋਕਨ ਰਕਮ ਨਾ ਦਿਓ।';

  @override
  String chatSayHi(String name) {
    return '$name ਨੂੰ ਸਤ ਸ੍ਰੀ ਅਕਾਲ ਕਹੋ। ਕੀਮਤ, ਹਾਲਤ ਜਾਂ ਮਿਲਣ ਦੇ ਸਹੀ ਸਮੇਂ ਬਾਰੇ ਪੁੱਛੋ।';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'ਇਹ $type ਹੁਣ $status ਹੈ। ਤੁਸੀਂ ਚੈਟ ਕਰ ਸਕਦੇ ਹੋ, ਪਰ ਆਫ਼ਰ ਬੰਦ ਹਨ।';
  }

  @override
  String get chatQuickReplies => 'ਝਟਪਟ ਜਵਾਬ';

  @override
  String get chatCaptionHint => 'ਹੇਠਾਂ ਕੈਪਸ਼ਨ ਲਿਖੋ, ਜਾਂ ਸਿੱਧਾ ਭੇਜ ਦਿਓ।';

  @override
  String get chatRemoveAttachment => 'ਅਟੈਚਮੈਂਟ ਹਟਾਓ';

  @override
  String get chatAttach => 'ਫ਼ੋਟੋ ਜਾਂ ਫ਼ਾਈਲ ਜੋੜੋ';

  @override
  String get chatAddCaption => 'ਕੈਪਸ਼ਨ ਲਿਖੋ';

  @override
  String get chatTypeMessage => 'ਮੈਸੇਜ ਲਿਖੋ';

  @override
  String get chatSend => 'ਭੇਜੋ';

  @override
  String chatYouBlocked(String name) {
    return 'ਤੁਸੀਂ $name ਨੂੰ ਬਲੌਕ ਕੀਤਾ ਹੈ। ਦੁਬਾਰਾ ਮੈਸੇਜ ਅਤੇ ਆਫ਼ਰ ਭੇਜਣ ਲਈ ਅਨਬਲੌਕ ਕਰੋ।';
  }

  @override
  String chatLocked(String name) {
    return 'ਤੁਸੀਂ ਹਾਲੇ ਇਸ ਚੈਟ ਵਿੱਚ ਮੈਸੇਜ ਨਹੀਂ ਭੇਜ ਸਕਦੇ। ਹੋ ਸਕਦਾ ਹੈ $name ਨੇ ਤੁਹਾਨੂੰ ਬਲੌਕ ਕੀਤਾ ਹੋਵੇ ਜਾਂ ਆਪਣਾ ਅਕਾਊਂਟ ਬੰਦ ਕਰ ਦਿੱਤਾ ਹੋਵੇ, ਜਾਂ ਤੁਹਾਡੀ ਮੈਸੇਜਿੰਗ ਰੋਕੀ ਗਈ ਹੋਵੇ। ਜੇ ਇਹ ਗ਼ਲਤ ਲੱਗੇ ਤਾਂ ਸਪੋਰਟ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
  }

  @override
  String get chatUnblock => 'ਅਨਬਲੌਕ ਕਰੋ';

  @override
  String get chatMakeOfferShort => 'ਆਫ਼ਰ ਦਿਓ';

  @override
  String get chatPriceAgreed => 'ਕੀਮਤ ਤੈਅ ਹੋ ਗਈ';

  @override
  String get chatLoginTitle => 'ਆਪਣੀਆਂ ਚੈਟਾਂ ਦੇਖਣ ਲਈ ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String get chatLoginBody => 'ਆਪਣਾ ਨੰਬਰ ਸਾਂਝਾ ਕੀਤੇ ਬਿਨਾਂ ਵੇਚਣ ਵਾਲਿਆਂ, ਖ਼ਰੀਦਦਾਰਾਂ ਅਤੇ ਪੋਸਟ ਕਰਨ ਵਾਲਿਆਂ ਨਾਲ ਚੈਟ ਕਰੋ।';

  @override
  String get chatLoginOrSignUp => 'ਲੌਗ ਇਨ ਜਾਂ ਸਾਈਨ ਅੱਪ ਕਰੋ';

  @override
  String get chatLoadingChats => 'ਚੈਟਾਂ ਲੋਡ ਹੋ ਰਹੀਆਂ ਹਨ';

  @override
  String get chatNoMatches => 'ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get chatNoChats => 'ਇੱਥੇ ਕੋਈ ਚੈਟ ਨਹੀਂ';

  @override
  String get chatNoMatchesBody => 'ਤੁਹਾਡੀ ਖੋਜ ਨਾਲ ਕੋਈ ਚੈਟ ਨਹੀਂ ਮਿਲੀ। ਕੋਈ ਨਾਮ ਜਾਂ ਇਸ਼ਤਿਹਾਰ ਦਾ ਸਿਰਲੇਖ ਲਿਖ ਕੇ ਦੇਖੋ।';

  @override
  String get chatNoChatsBody => 'ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਕਿਸੇ ਵੀ ਇਸ਼ਤਿਹਾਰ ਜਾਂ ਲੋਕਲ ਨੌਕਰੀ ’ਤੇ \"ਚੈਟ\" ਦਬਾਓ। ਤੁਹਾਡਾ ਨੰਬਰ ਲੁਕਿਆ ਰਹੇਗਾ।';

  @override
  String chatNothingUnder(String filter) {
    return 'ਹਾਲੇ $filter ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਹੈ।';
  }

  @override
  String get chatBrowseAds => 'ਇਸ਼ਤਿਹਾਰ ਦੇਖੋ';

  @override
  String get chatSearchHint => 'ਨਾਮ ਜਾਂ ਇਸ਼ਤਿਹਾਰ ਨਾਲ ਖੋਜੋ';

  @override
  String get chatFilterShow => 'ਦਿਖਾਓ';

  @override
  String get chatFilterAbout => 'ਕਿਸ ਬਾਰੇ';

  @override
  String get chatEverything => 'ਸਾਰੀਆਂ';

  @override
  String chatUnreadCount(String count) {
    return '$count ਅਣਪੜ੍ਹੀਆਂ';
  }

  @override
  String get chatBlocked => 'ਬਲੌਕ ਕੀਤਾ';

  @override
  String get chatOfferWaiting => 'ਇੱਕ ਆਫ਼ਰ ਤੁਹਾਡੀ ਉਡੀਕ ਕਰ ਰਿਹਾ ਹੈ';

  @override
  String get chatSignInEnded => 'ਤੁਹਾਡਾ ਸਾਈਨ ਇਨ ਖ਼ਤਮ ਹੋ ਗਿਆ ਹੈ। ਚੈਟ ਜਾਰੀ ਰੱਖਣ ਲਈ ਦੁਬਾਰਾ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get chatNoLongerAvailable => 'ਇਹ ਹੁਣ ਉਪਲਬਧ ਨਹੀਂ ਹੈ। ਨਵੀਂ ਜਾਣਕਾਰੀ ਦੇਖਣ ਲਈ ਹੇਠਾਂ ਖਿੱਚੋ।';

  @override
  String chatRiskWarning(String flags) {
    return 'ਸਾਵਧਾਨ ਰਹੋ: ਇਸ ਮੈਸੇਜ ਵਿੱਚ $flags ਹੈ। ਗੱਲਬਾਤ ਇੱਥੇ ਹੀ ਰੱਖੋ, ਕਦੇ ਵੀ ਪਹਿਲਾਂ ਪੈਸੇ ਨਾ ਦਿਓ ਅਤੇ ਕਦੇ ਵੀ OTP ਸਾਂਝਾ ਨਾ ਕਰੋ।';
  }

  @override
  String get chatAnd => ' ਅਤੇ ';

  @override
  String get chatNotSent => 'ਨਹੀਂ ਭੇਜਿਆ ਗਿਆ · ਦੁਬਾਰਾ ਭੇਜਣ ਲਈ ਦਬਾਓ';

  @override
  String get chatEdited => 'ਬਦਲਿਆ ਗਿਆ · ';

  @override
  String get chatSending => 'ਭੇਜਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get chatRead => 'ਪੜ੍ਹ ਲਿਆ';

  @override
  String get chatSent => 'ਭੇਜਿਆ ਗਿਆ';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'ਤੁਹਾਡਾ ਆਫ਼ਰ: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name ਦਾ ਆਫ਼ਰ: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'ਤੁਹਾਡਾ ਕਾਊਂਟਰ ਆਫ਼ਰ';

  @override
  String chatCounterFrom(String name) {
    return '$name ਦਾ ਕਾਊਂਟਰ ਆਫ਼ਰ';
  }

  @override
  String get chatOfferFromYou => 'ਤੁਹਾਡਾ ਆਫ਼ਰ';

  @override
  String chatOfferFrom(String name) {
    return '$name ਦਾ ਆਫ਼ਰ';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time ਤੱਕ ਖੁੱਲ੍ਹਾ';
  }

  @override
  String chatPhotoSem(String name) {
    return 'ਫ਼ੋਟੋ $name';
  }

  @override
  String get chatSavePhoto => 'ਫ਼ੋਟੋ ਸੇਵ ਕਰੋ';

  @override
  String get chatPhotoFailed => 'ਫ਼ੋਟੋ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String chatSavedFile(String name) {
    return '$name ਸੇਵ ਹੋ ਗਈ';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name ਡਾਊਨਲੋਡ ਕਰੋ, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min ਤੋਂ $max ਦੇ ਵਿਚਕਾਰ।';
  }

  @override
  String get chatEnterAmount => 'ਰਕਮ ਭਰੋ।';

  @override
  String get chatCounterTitle => 'ਕਾਊਂਟਰ ਆਫ਼ਰ ਭੇਜੋ';

  @override
  String get chatMakeOfferTitle => 'ਆਫ਼ਰ ਦਿਓ';

  @override
  String chatTheyOffered(String amount) {
    return 'ਉਹਨਾਂ ਨੇ $amount ਦਾ ਆਫ਼ਰ ਦਿੱਤਾ ਹੈ। ਤੁਸੀਂ ਕਿੰਨੇ ਵਿੱਚ ਮੰਨੋਗੇ?';
  }

  @override
  String get chatOfferIntro => 'ਵੇਚਣ ਵਾਲਾ ਇਸਨੂੰ ਮੰਨ ਸਕਦਾ ਹੈ, ਠੁਕਰਾ ਸਕਦਾ ਹੈ ਜਾਂ ਕਾਊਂਟਰ ਆਫ਼ਰ ਦੇ ਸਕਦਾ ਹੈ।';

  @override
  String chatYourOfferLabel(String currency) {
    return 'ਤੁਹਾਡਾ ਆਫ਼ਰ ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਇਸ ਚੈਟ ਵਿੱਚ $count ਆਫ਼ਰ ਬਾਕੀ ਹਨ।',
      one: 'ਇਸ ਚੈਟ ਵਿੱਚ ਇਹ ਤੁਹਾਡਾ ਆਖ਼ਰੀ ਆਫ਼ਰ ਹੈ।',
      zero: 'ਇਸ ਚੈਟ ਵਿੱਚ ਕੋਈ ਆਫ਼ਰ ਬਾਕੀ ਨਹੀਂ ਹੈ।',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'ਕਾਊਂਟਰ ਆਫ਼ਰ ਭੇਜੋ';

  @override
  String get chatSendOffer => 'ਆਫ਼ਰ ਭੇਜੋ';

  @override
  String get chatPickReason => 'ਕੋਈ ਕਾਰਨ ਚੁਣੋ।';

  @override
  String get chatTellWrong => 'ਦੱਸੋ ਕਿ ਕੀ ਗ਼ਲਤ ਹੈ।';

  @override
  String get chatReportTitle => 'ਇਸ ਚੈਟ ਦੀ ਸ਼ਿਕਾਇਤ ਕਰੋ';

  @override
  String chatReportIntro(String name) {
    return '$name ਨੂੰ ਨਹੀਂ ਦੱਸਿਆ ਜਾਵੇਗਾ ਕਿ ਸ਼ਿਕਾਇਤ ਕਿਸਨੇ ਕੀਤੀ। ਸਾਡੀ ਟੀਮ ਸ਼ਿਕਾਇਤ ਵਾਲੀਆਂ ਚੈਟਾਂ ਪੜ੍ਹਦੀ ਹੈ।';
  }

  @override
  String get chatWhatWrong => 'ਕੀ ਗ਼ਲਤ ਹੈ?';

  @override
  String get chatAnythingElse => 'ਕੁਝ ਹੋਰ (ਲੋੜ ਨਹੀਂ)';

  @override
  String get chatSendReport => 'ਸ਼ਿਕਾਇਤ ਭੇਜੋ';

  @override
  String get authShowPassword => 'ਪਾਸਵਰਡ ਦਿਖਾਓ';

  @override
  String get authHidePassword => 'ਪਾਸਵਰਡ ਲੁਕਾਓ';

  @override
  String get authCheckMessages => 'ਆਪਣੇ ਮੈਸੇਜ ਦੇਖੋ';

  @override
  String get authResetOnWay => 'ਜੇ ਕੋਈ ਅਕਾਊਂਟ ਮਿਲਦਾ ਹੈ, ਤਾਂ ਰੀਸੈੱਟ ਲਿੰਕ ਭੇਜਿਆ ਜਾ ਰਿਹਾ ਹੈ।';

  @override
  String get authOpenResetLink => 'ਲਿੰਕ ਖੋਲ੍ਹ ਕੇ ਨਵਾਂ ਪਾਸਵਰਡ ਬਣਾਓ, ਫਿਰ ਇੱਥੇ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get authBackToLogin => 'ਲੌਗ ਇਨ ’ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds ਸਕਿੰਟ ਵਿੱਚ ਫਿਰ ਭੇਜੋ';
  }

  @override
  String get authSendAgain => 'ਫਿਰ ਭੇਜੋ';

  @override
  String get authForgotTitle => 'ਪਾਸਵਰਡ ਭੁੱਲ ਗਏ?';

  @override
  String get authForgotBody => 'ਆਪਣੀ ਈਮੇਲ ਜਾਂ ਮੋਬਾਈਲ ਨੰਬਰ ਪਾਓ, ਅਸੀਂ ਤੁਹਾਨੂੰ ਰੀਸੈੱਟ ਲਿੰਕ ਭੇਜ ਦਿਆਂਗੇ।';

  @override
  String get authForgotBodyEmail => 'ਆਪਣੀ ਈਮੇਲ ਪਾਓ, ਅਸੀਂ ਤੁਹਾਨੂੰ ਰੀਸੈੱਟ ਲਿੰਕ ਭੇਜ ਦਿਆਂਗੇ।';

  @override
  String get authIdentifierLabel => 'ਈਮੇਲ ਜਾਂ ਮੋਬਾਈਲ ਨੰਬਰ';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com ਜਾਂ $phone';
  }

  @override
  String get authSendResetLink => 'ਰੀਸੈੱਟ ਲਿੰਕ ਭੇਜੋ';

  @override
  String get authRestored => 'ਜੀ ਆਇਆਂ ਨੂੰ ਫਿਰ ਤੋਂ। ਤੁਹਾਡਾ ਅਕਾਊਂਟ ਮੁੜ ਚਾਲੂ ਹੋ ਗਿਆ ਹੈ ਅਤੇ ਇਸਨੂੰ ਮਿਟਾਉਣਾ ਰੱਦ ਹੋ ਗਿਆ ਹੈ।';

  @override
  String get authWelcomeBack => 'ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ';

  @override
  String get authLoginPitch => 'ਨੌਕਰੀ ਲਈ ਅਪਲਾਈ ਕਰਨ, ਸਟਾਫ਼ ਰੱਖਣ, ਖ਼ਰੀਦਦਾਰਾਂ ਨਾਲ ਚੈਟ ਕਰਨ ਅਤੇ ਮੁਫ਼ਤ ਇਸ਼ਤਿਹਾਰ ਪਾਉਣ ਲਈ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get authSignInToContinue => 'ਅੱਗੇ ਵਧਣ ਲਈ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get authForgotLink => 'ਪਾਸਵਰਡ ਭੁੱਲ ਗਏ?';

  @override
  String get authLoggingIn => 'ਲੌਗ ਇਨ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get authLoginWithOtp => 'ਇਸਦੀ ਥਾਂ OTP ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String get authNewHere => 'ਪਹਿਲੀ ਵਾਰ ਆਏ ਹੋ?';

  @override
  String get authCreateFreeAccount => 'ਮੁਫ਼ਤ ਅਕਾਊਂਟ ਬਣਾਓ';

  @override
  String get authCodeTitle => 'ਕੋਡ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String authCodeBodyEmail(int digits) {
    return 'ਅਸੀਂ ਤੁਹਾਡੀ ਈਮੇਲ ’ਤੇ $digits ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਾਂਗੇ। ਪਾਸਵਰਡ ਦੀ ਲੋੜ ਨਹੀਂ।';
  }

  @override
  String authCodeBody(int digits) {
    return 'ਅਸੀਂ ਤੁਹਾਡੀ ਈਮੇਲ ਜਾਂ ਮੋਬਾਈਲ ਨੰਬਰ ’ਤੇ $digits ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਾਂਗੇ। ਪਾਸਵਰਡ ਦੀ ਲੋੜ ਨਹੀਂ।';
  }

  @override
  String get authSendCode => 'ਕੋਡ ਭੇਜੋ';

  @override
  String get authLoginWithPassword => 'ਇਸਦੀ ਥਾਂ ਪਾਸਵਰਡ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String get authEnterCode => 'ਕੋਡ ਪਾਓ';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'ਅਸੀਂ $to ’ਤੇ $digits ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਿਆ ਹੈ।';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'ਅਸੀਂ ਤੁਹਾਨੂੰ $digits ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਿਆ ਹੈ।';
  }

  @override
  String get authCode => 'ਕੋਡ';

  @override
  String get authVerifyLogin => 'ਪੁਸ਼ਟੀ ਕਰੋ ਅਤੇ ਲੌਗ ਇਨ ਕਰੋ';

  @override
  String get authChecking => 'ਜਾਂਚ ਹੋ ਰਹੀ ਹੈ';

  @override
  String authResendIn(int seconds) {
    return '$seconds ਸਕਿੰਟ ਵਿੱਚ ਦੁਬਾਰਾ ਭੇਜੋ';
  }

  @override
  String get authResendCode => 'ਕੋਡ ਦੁਬਾਰਾ ਭੇਜੋ';

  @override
  String get authUseDifferent => 'ਕੋਈ ਹੋਰ ਈਮੇਲ ਜਾਂ ਨੰਬਰ ਵਰਤੋ';

  @override
  String get authPhoneVerified => 'ਮੋਬਾਈਲ ਨੰਬਰ ਦੀ ਪੁਸ਼ਟੀ ਹੋ ਗਈ';

  @override
  String get authEmailVerified => 'ਈਮੇਲ ਦੀ ਪੁਸ਼ਟੀ ਹੋ ਗਈ';

  @override
  String get authVerifyContinue => 'ਪੁਸ਼ਟੀ ਕਰੋ ਅਤੇ ਅੱਗੇ ਵਧੋ';

  @override
  String get authSendNewCode => 'ਨਵਾਂ ਕੋਡ ਭੇਜੋ';

  @override
  String get authDoLater => 'ਇਹ ਬਾਅਦ ਵਿੱਚ ਕਰੋ';

  @override
  String get authSignupPaused => 'ਨਵੇਂ ਸਾਈਨ-ਅੱਪ ਹਾਲੇ ਬੰਦ ਹਨ';

  @override
  String get authSignupPausedBody => 'ਹਾਲੇ ਨਵੇਂ ਅਕਾਊਂਟ ਨਹੀਂ ਬਣ ਸਕਦੇ। ਕਿਰਪਾ ਕਰਕੇ ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get authSignupTitle => 'ਆਪਣਾ ਮੁਫ਼ਤ ਅਕਾਊਂਟ ਬਣਾਓ';

  @override
  String get authSignupBody => 'ਤੁਸੀਂ ਸਭ ਤੋਂ ਪਹਿਲਾਂ ਕੀ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ? ਬਾਕੀ ਸਭ ਵੀ ਤੁਸੀਂ ਇਸੇ ਅਕਾਊਂਟ ਨਾਲ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get authHaveAccount => 'ਪਹਿਲਾਂ ਤੋਂ ਅਕਾਊਂਟ ਹੈ?';

  @override
  String get authFewDetails => 'ਕੁਝ ਜਾਣਕਾਰੀ';

  @override
  String authSigningUpAs(String type) {
    return '$type ਵਜੋਂ ਸਾਈਨ ਅੱਪ ਕਰ ਰਹੇ ਹੋ।';
  }

  @override
  String get authYourName => 'ਤੁਹਾਡਾ ਨਾਮ';

  @override
  String get authMobileNumber => 'ਮੋਬਾਈਲ ਨੰਬਰ';

  @override
  String get authEmail => 'ਈਮੇਲ';

  @override
  String get authCreatingAccount => 'ਅਕਾਊਂਟ ਬਣ ਰਿਹਾ ਹੈ';

  @override
  String authStepOf(int step, int total) {
    return 'ਪੜਾਅ $step/$total';
  }

  @override
  String get onbSkip => 'ਛੱਡੋ';

  @override
  String get onbGoHome => 'ਮੇਰੇ ਹੋਮ ’ਤੇ ਜਾਓ';

  @override
  String get onbNext => 'ਅੱਗੇ';

  @override
  String get onbGetStarted => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get onbJobsTitle => 'ਤੁਹਾਡੇ ਨੇੜੇ ਨੌਕਰੀਆਂ, ਅੱਜ ਹੀ';

  @override
  String get onbJobsBody => 'ਤੁਹਾਡੇ ਸ਼ਹਿਰ ਵਿੱਚ ਫੁੱਲ-ਟਾਈਮ ਅਤੇ ਪਾਰਟ-ਟਾਈਮ ਨੌਕਰੀਆਂ। ਇੱਕ ਟੈਪ ਵਿੱਚ ਅਪਲਾਈ ਕਰੋ ਅਤੇ ਮਾਲਕ ਨਾਲ ਚੈਟ ਕਰੋ।';

  @override
  String get onbLocalTitle => 'ਰੋਜ਼ ਦਾ ਕੰਮ, ਘਰ ਦੇ ਨੇੜੇ';

  @override
  String get onbLocalBody => 'ਕੁੱਕ, ਡਰਾਈਵਰ, ਇਲੈਕਟ੍ਰੀਸ਼ੀਅਨ, ਹੈਲਪਰ: ਮਿੰਟਾਂ ਵਿੱਚ ਲੋਕਲ ਕੰਮ ਜਾਂ ਕਾਮਾ ਲੱਭੋ।';

  @override
  String get onbSellTitle => 'ਨੇੜੇ-ਤੇੜੇ ਖ਼ਰੀਦੋ ਅਤੇ ਵੇਚੋ';

  @override
  String get onbSellBody => 'ਜੋ ਚੀਜ਼ ਹੁਣ ਕੰਮ ਦੀ ਨਹੀਂ, ਉਸਨੂੰ ਵੇਚੋ ਅਤੇ ਆਪਣੇ ਇਲਾਕੇ ਦੇ ਲੋਕਾਂ ਤੋਂ ਵਧੀਆ ਡੀਲ ਲੱਭੋ।';

  @override
  String get onbSafeTitle => 'ਸੁਰੱਖਿਅਤ ਵੀ, ਮਜ਼ੇਦਾਰ ਵੀ';

  @override
  String get onbSafeBody => 'ਵੈਰੀਫ਼ਾਈਡ ਬੈਜ ਦੇਖੋ, ਐਪ ਦੇ ਅੰਦਰ ਹੀ ਚੈਟ ਕਰੋ, ਅਤੇ ਗੇਮਾਂ ਖੇਡ ਕੇ ਪ੍ਰੀਮੀਅਮ ਲਈ ਕੌਇਨ ਕਮਾਓ।';

  @override
  String get onbWhereTitle => 'ਤੁਸੀਂ ਕਿੱਥੇ ਹੋ?';

  @override
  String get onbWhereBody => 'ਅਸੀਂ ਪਹਿਲਾਂ ਤੁਹਾਡੇ ਨੇੜੇ ਦੇ ਇਸ਼ਤਿਹਾਰ ਅਤੇ ਨੌਕਰੀਆਂ ਦਿਖਾਉਂਦੇ ਹਾਂ। ਤੁਸੀਂ ਇਸਨੂੰ ਕਦੇ ਵੀ ਬਦਲ ਸਕਦੇ ਹੋ।';

  @override
  String get onbSearchCity => 'ਆਪਣਾ ਸ਼ਹਿਰ ਖੋਜੋ';

  @override
  String onbNoCity(String query) {
    return '\"$query\" ਨਾਲ ਕੋਈ ਸ਼ਹਿਰ ਨਹੀਂ ਮਿਲਿਆ।';
  }

  @override
  String get accMobileSaved => 'ਮੋਬਾਈਲ ਨੰਬਰ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get accEmailSaved => 'ਈਮੇਲ ਸੇਵ ਹੋ ਗਈ';

  @override
  String get accContactIntro => 'ਖ਼ਰੀਦਦਾਰ, ਮਾਲਕ ਅਤੇ ਕਾਮੇ ਤੁਹਾਡੇ ਨਾਲ ਤੁਹਾਡੇ ਨੰਬਰ ’ਤੇ ਸੰਪਰਕ ਕਰਦੇ ਹਨ। ਤੁਸੀਂ ਦੋਹਾਂ ਵਿੱਚੋਂ ਕਿਸੇ ਨਾਲ ਵੀ ਲੌਗ ਇਨ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get accMobileSavedBody => 'ਇਸਦੀ ਪੁਸ਼ਟੀ ਹੋ ਗਈ ਹੈ ਅਤੇ ਹੁਣ ਇਹ ਤੁਹਾਡੇ ਅਕਾਊਂਟ ਵਿੱਚ ਜੁੜ ਗਿਆ ਹੈ।';

  @override
  String get accEmailSavedBody => 'ਇਸਦੀ ਪੁਸ਼ਟੀ ਹੋ ਗਈ ਹੈ ਅਤੇ ਹੁਣ ਇਹ ਤੁਹਾਡੇ ਅਕਾਊਂਟ ਵਿੱਚ ਜੁੜ ਗਈ ਹੈ। ਅਗਲੀ ਵਾਰ ਇਸ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get accMobileNumber => 'ਮੋਬਾਈਲ ਨੰਬਰ';

  @override
  String get accEmail => 'ਈਮੇਲ';

  @override
  String get accNotAddedYet => 'ਹਾਲੇ ਜੋੜਿਆ ਨਹੀਂ';

  @override
  String accContactVerified(String value) {
    return '$value · ਪੁਸ਼ਟੀ ਹੋਈ';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · ਪੁਸ਼ਟੀ ਨਹੀਂ ਹੋਈ';
  }

  @override
  String get accChange => 'ਬਦਲੋ';

  @override
  String get accAddNumber => 'ਨੰਬਰ ਜੋੜੋ';

  @override
  String get accAddEmail => 'ਈਮੇਲ ਜੋੜੋ';

  @override
  String get accNewMobileNumber => 'ਨਵਾਂ ਮੋਬਾਈਲ ਨੰਬਰ';

  @override
  String get accNewEmail => 'ਨਵੀਂ ਈਮੇਲ';

  @override
  String accCodeNoteNumber(int n) {
    return 'ਅਸੀਂ ਇਸ ’ਤੇ $n ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਾਂਗੇ। ਕੋਡ ਪਾਉਣ ਤੱਕ ਤੁਹਾਡਾ ਮੌਜੂਦਾ ਨੰਬਰ ਹੀ ਰਹੇਗਾ।';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'ਅਸੀਂ ਇਸ ’ਤੇ $n ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਾਂਗੇ। ਕੋਡ ਪਾਉਣ ਤੱਕ ਤੁਹਾਡੀ ਮੌਜੂਦਾ ਈਮੇਲ ਹੀ ਰਹੇਗੀ।';
  }

  @override
  String get accSendCode => 'ਕੋਡ ਭੇਜੋ';

  @override
  String get accSending => 'ਭੇਜਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get accCheckNewNumber => 'ਆਪਣਾ ਨਵਾਂ ਨੰਬਰ ਦੇਖੋ';

  @override
  String get accCheckNewEmail => 'ਆਪਣੀ ਨਵੀਂ ਈਮੇਲ ਦੇਖੋ';

  @override
  String accCodeSentTo(int n, String target) {
    return 'ਅਸੀਂ $target ’ਤੇ $n ਅੰਕਾਂ ਦਾ ਕੋਡ ਭੇਜਿਆ ਹੈ।';
  }

  @override
  String get accCode => 'ਕੋਡ';

  @override
  String get accVerifyAndSave => 'ਪੁਸ਼ਟੀ ਕਰੋ ਅਤੇ ਸੇਵ ਕਰੋ';

  @override
  String get accChecking => 'ਜਾਂਚ ਹੋ ਰਹੀ ਹੈ';

  @override
  String get accUseDifferentNumber => 'ਕੋਈ ਹੋਰ ਨੰਬਰ ਵਰਤੋ';

  @override
  String get accUseDifferentEmail => 'ਕੋਈ ਹੋਰ ਈਮੇਲ ਵਰਤੋ';

  @override
  String accResendIn(int seconds) {
    return '$seconds ਸਕਿੰਟ ਵਿੱਚ ਦੁਬਾਰਾ ਭੇਜੋ';
  }

  @override
  String get accSendNewCode => 'ਨਵਾਂ ਕੋਡ ਭੇਜੋ';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'ਪੁਸ਼ਟੀ ਲਈ $word ਲਿਖੋ।';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'ਪੁਸ਼ਟੀ ਲਈ $word ਲਿਖੋ';
  }

  @override
  String get accDeleteForGoodQ => 'ਕੀ ਤੁਸੀਂ ਆਪਣਾ ਅਕਾਊਂਟ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get accDeleteForGood => 'ਆਪਣਾ ਅਕਾਊਂਟ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਓ';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ਦਿਨਾਂ', one: '$days ਦਿਨ', zero: '$days ਦਿਨ');
    return 'ਤੁਸੀਂ ਹਰ ਡਿਵਾਈਸ ਤੋਂ ਲੌਗ ਆਊਟ ਹੋ ਜਾਓਗੇ। ਰੱਦ ਕਰਨ ਲਈ $_temp0 ਦੇ ਅੰਦਰ ਲੌਗ ਇਨ ਕਰੋ। ਉਸ ਤੋਂ ਬਾਅਦ ਇਸਨੂੰ ਵਾਪਸ ਨਹੀਂ ਲਿਆ ਜਾ ਸਕਦਾ।';
  }

  @override
  String get accDeleteMyAccount => 'ਮੇਰਾ ਅਕਾਊਂਟ ਮਿਟਾਓ';

  @override
  String get accDeleteScheduled => 'ਤੁਹਾਡਾ ਅਕਾਊਂਟ ਮਿਟਾਉਣ ਲਈ ਤੈਅ ਕਰ ਦਿੱਤਾ ਗਿਆ ਹੈ';

  @override
  String accDeleteScheduledBody(String when) {
    return 'ਤੁਸੀਂ ਹਰ ਥਾਂ ਤੋਂ ਲੌਗ ਆਊਟ ਹੋ ਗਏ ਹੋ ਅਤੇ ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ ਅਤੇ ਪੋਸਟਾਂ ਲੁਕਾ ਦਿੱਤੀਆਂ ਗਈਆਂ ਹਨ। ਮਨ ਬਦਲ ਗਿਆ? $when ਤੋਂ ਪਹਿਲਾਂ ਲੌਗ ਇਨ ਕਰੋ, ਮਿਟਾਉਣਾ ਰੱਦ ਹੋ ਜਾਵੇਗਾ।';
  }

  @override
  String get accDeleteUndoWindowEnd => 'ਵਾਪਸੀ ਦੀ ਸਮਾਂ-ਸੀਮਾ ਖ਼ਤਮ ਹੋਣ';

  @override
  String get accGoToHomePage => 'ਹੋਮ ਪੇਜ ’ਤੇ ਜਾਓ';

  @override
  String get accDeleteReadWhat => 'ਪੜ੍ਹੋ ਕਿ ਕੀ ਮਿਟਾਇਆ ਜਾਂਦਾ ਹੈ ਅਤੇ ਕੀ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get accDeleteBullet1 =>
      'ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ, ਇਸ਼ਤਿਹਾਰ ਅਤੇ ਲੋਕਲ ਨੌਕਰੀ ਦੀਆਂ ਪੋਸਟਾਂ ਤੁਰੰਤ ਲੁਕਾ ਦਿੱਤੀਆਂ ਜਾਣਗੀਆਂ, ਅਤੇ ਤੁਸੀਂ ਹਰ ਡਿਵਾਈਸ ਤੋਂ ਲੌਗ ਆਊਟ ਹੋ ਜਾਓਗੇ।';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ਦਿਨਾਂ', one: '$days ਦਿਨ', zero: '$days ਦਿਨ');
    return 'ਰੱਦ ਕਰਨ ਲਈ $_temp0 ਦੇ ਅੰਦਰ ਲੌਗ ਇਨ ਕਰੋ। ਉਸ ਤੋਂ ਬਾਅਦ ਇਸਨੂੰ ਵਾਪਸ ਨਹੀਂ ਲਿਆ ਜਾ ਸਕਦਾ।';
  }

  @override
  String get accDeleteBullet3 => 'ਪੇਡ ਪਲਾਨ ਦੇ ਪੈਸੇ ਵਾਪਸ ਨਹੀਂ ਹੋਣਗੇ।';

  @override
  String get accYourPassword => 'ਤੁਹਾਡਾ ਪਾਸਵਰਡ';

  @override
  String get accPasswordAgainEmpty => 'ਨਵਾਂ ਪਾਸਵਰਡ ਫਿਰ ਲਿਖੋ।';

  @override
  String get accPasswordMismatch => 'ਦੋਵੇਂ ਪਾਸਵਰਡ ਇੱਕੋ ਜਿਹੇ ਨਹੀਂ ਹਨ।';

  @override
  String get accCurrentPasswordEmpty => 'ਆਪਣਾ ਮੌਜੂਦਾ ਪਾਸਵਰਡ ਪਾਓ।';

  @override
  String get accCurrentPasswordWrong => 'ਇਹ ਤੁਹਾਡਾ ਮੌਜੂਦਾ ਪਾਸਵਰਡ ਨਹੀਂ ਹੈ।';

  @override
  String get accSetPassword => 'ਪਾਸਵਰਡ ਬਣਾਓ';

  @override
  String get accChangePassword => 'ਪਾਸਵਰਡ ਬਦਲੋ';

  @override
  String accPasswordLastChanged(String ago) {
    return 'ਆਖ਼ਰੀ ਵਾਰ $ago ਬਦਲਿਆ ਗਿਆ।';
  }

  @override
  String get accPasswordIntroChange => 'ਅਜਿਹਾ ਪਾਸਵਰਡ ਰੱਖੋ ਜੋ ਤੁਸੀਂ ਹੋਰ ਕਿਤੇ ਨਹੀਂ ਵਰਤਦੇ। ਬਾਕੀ ਡਿਵਾਈਸਾਂ ਤੋਂ ਤੁਸੀਂ ਲੌਗ ਆਊਟ ਹੋ ਜਾਓਗੇ।';

  @override
  String get accPasswordIntroSet => 'ਆਪਣੇ ਈਮੇਲ ਜਾਂ ਨੰਬਰ ਅਤੇ ਇਸ ਪਾਸਵਰਡ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get accCurrentPassword => 'ਮੌਜੂਦਾ ਪਾਸਵਰਡ';

  @override
  String get accNewPassword => 'ਨਵਾਂ ਪਾਸਵਰਡ';

  @override
  String get accPasswordMustDiffer => 'ਨਵਾਂ ਪਾਸਵਰਡ ਮੌਜੂਦਾ ਪਾਸਵਰਡ ਤੋਂ ਵੱਖਰਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get accTypeItAgain => 'ਫਿਰ ਲਿਖੋ';

  @override
  String get accForgotCurrentPassword => 'ਮੌਜੂਦਾ ਪਾਸਵਰਡ ਭੁੱਲ ਗਏ?';

  @override
  String get accUpdatePassword => 'ਪਾਸਵਰਡ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get accSetPasswordButton => 'ਪਾਸਵਰਡ ਸੈੱਟ ਕਰੋ';

  @override
  String get accStrongPasswordHas => 'ਮਜ਼ਬੂਤ ਪਾਸਵਰਡ ਵਿੱਚ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String accRuleMinChars(int min) {
    return 'ਘੱਟੋ-ਘੱਟ $min ਅੱਖਰ';
  }

  @override
  String get accRuleNumber => 'ਇੱਕ ਅੰਕ';

  @override
  String get accRuleSymbol => 'ਇੱਕ ਚਿੰਨ੍ਹ, ਜਿਵੇਂ ! ਜਾਂ -';

  @override
  String get accPasswordTip => 'ਤਿੰਨ ਵੱਖਰੇ ਸ਼ਬਦ ਅਤੇ ਇੱਕ ਅੰਕ, ਜਿਵੇਂ mango-river-42, ਮਜ਼ਬੂਤ ਵੀ ਹੁੰਦੇ ਹਨ ਅਤੇ ਯਾਦ ਰੱਖਣ ਵਿੱਚ ਸੌਖੇ ਵੀ।';

  @override
  String get accPasswordChanged => 'ਪਾਸਵਰਡ ਬਦਲ ਗਿਆ';

  @override
  String get accPasswordChangedBody => 'ਅਗਲੀ ਵਾਰ ਲੌਗ ਇਨ ਕਰਦੇ ਸਮੇਂ ਨਵਾਂ ਪਾਸਵਰਡ ਵਰਤੋ।';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਡਿਵਾਈਸਾਂ',
      one: '$count ਹੋਰ ਡਿਵਾਈਸ',
      zero: '$count ਹੋਰ ਡਿਵਾਈਸਾਂ',
    );
    return 'ਅਸੀਂ ਤੁਹਾਨੂੰ $_temp0 ਤੋਂ ਲੌਗ ਆਊਟ ਕਰ ਦਿੱਤਾ ਹੈ।';
  }

  @override
  String get accSeeWhereLoggedIn => 'ਦੇਖੋ ਤੁਸੀਂ ਕਿੱਥੇ-ਕਿੱਥੇ ਲੌਗ ਇਨ ਹੋ';

  @override
  String accRuleDone(String label) {
    return '$label: ਹੋ ਗਿਆ';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: ਹਾਲੇ ਨਹੀਂ';
  }

  @override
  String get accPrivacyHelpShowPhone => 'ਬੰਦ ਹੋਣ ’ਤੇ ਖ਼ਰੀਦਦਾਰ ਸਿਰਫ਼ ਚੈਟ ਰਾਹੀਂ ਸੰਪਰਕ ਕਰ ਸਕਣਗੇ';

  @override
  String get accPrivacyHelpShowOnline => 'ਦੂਜਿਆਂ ਨੂੰ ਚੈਟ ਵਿੱਚ \"ਔਨਲਾਈਨ\" ਦਿਸੇਗਾ';

  @override
  String get accPrivacyHelpPersonalisedAds => 'ਮੇਰੀ ਗਤੀਵਿਧੀ ਮੁਤਾਬਕ ਕੰਮ ਦੇ ਇਸ਼ਤਿਹਾਰ ਦਿਖਾਓ';

  @override
  String get accPrivacyHelpSearchable => 'ਮਾਲਕਾਂ ਦੀ ਖੋਜ ਵਿੱਚ ਤੁਹਾਡਾ ਰੈਜ਼ਿਊਮੇ ਦਿਸੇਗਾ';

  @override
  String get accPrivacyHelpWhatsapp => 'ਕੋਡ ਅਤੇ ਅੱਪਡੇਟ WhatsApp \'ਤੇ, ਸਿਰਫ਼ ਇਸਨੂੰ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ';

  @override
  String accSavedAnnounce(String what) {
    return '$what। ਸੇਵ ਹੋ ਗਿਆ।';
  }

  @override
  String get accNotifIntro => 'ਚੁਣੋ ਕਿ ਤੁਹਾਨੂੰ ਕਿਸ ਬਾਰੇ ਅਤੇ ਕਿੱਥੇ ਸੂਚਨਾ ਮਿਲੇ। ਬਦਲਾਅ ਆਪਣੇ-ਆਪ ਸੇਵ ਹੋ ਜਾਂਦੇ ਹਨ।';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$topic, $channel ਰਾਹੀਂ';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$topic, $channel ਰਾਹੀਂ ਚਾਲੂ';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$topic, $channel ਰਾਹੀਂ ਬੰਦ';
  }

  @override
  String get accSafetyMessagesAlways => 'ਤੁਹਾਡੇ ਅਕਾਊਂਟ ਦੀ ਸੁਰੱਖਿਆ ਨਾਲ ਜੁੜੇ ਮੈਸੇਜ, ਜਿਵੇਂ ਲੌਗ ਇਨ ਕੋਡ, ਹਮੇਸ਼ਾ ਭੇਜੇ ਜਾਂਦੇ ਹਨ।';

  @override
  String get accPrivacyIntro => 'ਤੈਅ ਕਰੋ ਕਿ ਦੂਜਿਆਂ ਨੂੰ ਕੀ ਦਿਸੇ। ਬਦਲਾਅ ਆਪਣੇ-ਆਪ ਸੇਵ ਹੋ ਜਾਂਦੇ ਹਨ।';

  @override
  String accOptionOn(String option) {
    return '$option ਚਾਲੂ';
  }

  @override
  String accOptionOff(String option) {
    return '$option ਬੰਦ';
  }

  @override
  String get accLabelHeadline => 'ਹੈੱਡਲਾਈਨ';

  @override
  String get accLabelBio => 'ਆਪਣੇ ਬਾਰੇ ਕੁਝ ਲਾਈਨਾਂ';

  @override
  String get accPhotosOpenFailed => 'ਤੁਹਾਡੀਆਂ ਫ਼ੋਟੋਆਂ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕੀਆਂ। ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String accPhotoType(String types) {
    return '$types ਫ਼ੋਟੋ ਵਰਤੋ।';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'ਫ਼ੋਟੋ ਵੱਧ ਤੋਂ ਵੱਧ $mb MB ਦੀ ਹੋ ਸਕਦੀ ਹੈ।';
  }

  @override
  String get accFileEmpty => 'ਫ਼ਾਈਲ ਖ਼ਾਲੀ ਹੈ।';

  @override
  String get accPhotoSaved => 'ਫ਼ੋਟੋ ਸੇਵ ਹੋ ਗਈ';

  @override
  String get accAddPhoto => 'ਫ਼ੋਟੋ ਜੋੜੋ';

  @override
  String get accChangePhoto => 'ਫ਼ੋਟੋ ਬਦਲੋ';

  @override
  String get accNoMobile => 'ਮੋਬਾਈਲ ਨੰਬਰ ਨਹੀਂ ਹੈ';

  @override
  String get accMobileVerified => 'ਮੋਬਾਈਲ ਦੀ ਪੁਸ਼ਟੀ ਹੋਈ';

  @override
  String get accMobileNotVerified => 'ਮੋਬਾਈਲ ਦੀ ਪੁਸ਼ਟੀ ਨਹੀਂ ਹੋਈ';

  @override
  String get accEmailVerified => 'ਈਮੇਲ ਦੀ ਪੁਸ਼ਟੀ ਹੋਈ';

  @override
  String get accEmailNotVerified => 'ਈਮੇਲ ਦੀ ਪੁਸ਼ਟੀ ਨਹੀਂ ਹੋਈ';

  @override
  String get accProfileUpdated => 'ਪ੍ਰੋਫ਼ਾਈਲ ਅੱਪਡੇਟ ਹੋ ਗਈ';

  @override
  String get accPersonalDetails => 'ਨਿੱਜੀ ਵੇਰਵੇ';

  @override
  String get accFullName => 'ਪੂਰਾ ਨਾਮ';

  @override
  String get accCity => 'ਸ਼ਹਿਰ';

  @override
  String get accTypeYourCity => 'ਆਪਣਾ ਸ਼ਹਿਰ ਲਿਖੋ';

  @override
  String get accHeadline => 'ਹੈੱਡਲਾਈਨ';

  @override
  String get accHeadlineHint => 'ਜਿਵੇਂ ਡਰਾਈਵਰ, 5 ਸਾਲ · ਪੁਰਾਣੇ ਫ਼ੋਨ ਵੇਚਦਾ ਹਾਂ';

  @override
  String get accHeadlineHelp => 'ਤੁਸੀਂ ਕੀ ਕਰਦੇ ਹੋ, ਇੱਕ ਲਾਈਨ ਵਿੱਚ। ਇਹ ਉਹਨਾਂ ਲੋਕਾਂ ਨੂੰ ਦਿਸਦਾ ਹੈ ਜਿਨ੍ਹਾਂ ਨਾਲ ਤੁਸੀਂ ਚੈਟ ਕਰਦੇ ਹੋ।';

  @override
  String get accAbout => 'ਤੁਹਾਡੇ ਬਾਰੇ';

  @override
  String get accAboutHint => 'ਆਪਣੇ ਬਾਰੇ ਕੁਝ ਲਾਈਨਾਂ';

  @override
  String get accUnsavedChanges => 'ਬਦਲਾਅ ਸੇਵ ਨਹੀਂ ਹੋਏ';

  @override
  String get accAllChangesSaved => 'ਸਾਰੇ ਬਦਲਾਅ ਸੇਵ ਹੋ ਗਏ';

  @override
  String get accSaveChanges => 'ਬਦਲਾਅ ਸੇਵ ਕਰੋ';

  @override
  String get accSaving => 'ਸੇਵ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get accAddMobileHint => 'ਨੰਬਰ ਜੋੜੋ ਤਾਂ ਜੋ ਖ਼ਰੀਦਦਾਰ, ਮਾਲਕ ਅਤੇ ਕਾਮੇ ਤੁਹਾਨੂੰ ਕਾਲ ਕਰ ਸਕਣ';

  @override
  String get accAddEmailHint => 'ਈਮੇਲ ਜੋੜੋ ਤਾਂ ਜੋ ਤੁਸੀਂ ਇਸ ਨਾਲ ਲੌਗ ਇਨ ਕਰ ਸਕੋ ਅਤੇ ਅੱਪਡੇਟ ਲੈ ਸਕੋ';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system ’ਤੇ $browser';
  }

  @override
  String get accLogOut => 'ਲੌਗ ਆਊਟ ਕਰੋ';

  @override
  String get accLoggedOutHere => 'ਇਸ ਡਿਵਾਈਸ ਤੋਂ ਲੌਗ ਆਊਟ ਹੋ ਗਿਆ';

  @override
  String get accLogOutThisDeviceQ => 'ਇਸ ਡਿਵਾਈਸ ਤੋਂ ਲੌਗ ਆਊਟ ਕਰਨਾ ਹੈ?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device ਤੋਂ ਲੌਗ ਆਊਟ ਕਰਨਾ ਹੈ?';
  }

  @override
  String get accLogOutOneBody => 'ਇਸਨੂੰ ਵਰਤਣ ਵਾਲੇ ਨੂੰ ਫਿਰ ਤੋਂ ਲੌਗ ਇਨ ਕਰਨਾ ਪਵੇਗਾ।';

  @override
  String get accDeviceLoggedOut => 'ਉਹ ਡਿਵਾਈਸ ਲੌਗ ਆਊਟ ਹੋ ਗਿਆ।';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਡਿਵਾਈਸਾਂ',
      one: '$count ਹੋਰ ਡਿਵਾਈਸ',
      zero: '$count ਹੋਰ ਡਿਵਾਈਸਾਂ',
    );
    return '$_temp0 ਤੋਂ ਲੌਗ ਆਊਟ ਕਰਨਾ ਹੈ?';
  }

  @override
  String get accLogOutOthersBody => 'ਉਹਨਾਂ ਨੂੰ ਵਰਤਣ ਵਾਲਿਆਂ ਨੂੰ ਫਿਰ ਤੋਂ ਲੌਗ ਇਨ ਕਰਨਾ ਪਵੇਗਾ। ਤੁਸੀਂ ਇੱਥੇ ਲੌਗ ਇਨ ਰਹੋਗੇ।';

  @override
  String get accLoggedOutOthersDone => 'ਬਾਕੀ ਸਾਰੀਆਂ ਡਿਵਾਈਸਾਂ ਤੋਂ ਲੌਗ ਆਊਟ ਹੋ ਗਿਆ।';

  @override
  String get accLogOutEverywhereQ => 'ਹਰ ਥਾਂ ਤੋਂ ਲੌਗ ਆਊਟ ਕਰਨਾ ਹੈ?';

  @override
  String get accLogOutEverywhereBody => 'ਹਰ ਡਿਵਾਈਸ ’ਤੇ, ਇਸ ’ਤੇ ਵੀ, ਫਿਰ ਤੋਂ ਲੌਗ ਇਨ ਕਰਨਾ ਪਵੇਗਾ।';

  @override
  String get accLoggedOutEverywhere => 'ਹਰ ਥਾਂ ਤੋਂ ਲੌਗ ਆਊਟ ਹੋ ਗਿਆ';

  @override
  String get accSessionsIntro => 'ਕੋਈ ਡਿਵਾਈਸ ਪਛਾਣ ਵਿੱਚ ਨਹੀਂ ਆ ਰਿਹਾ? ਉਸਨੂੰ ਲੌਗ ਆਊਟ ਕਰੋ ਅਤੇ ਆਪਣਾ ਪਾਸਵਰਡ ਬਦਲੋ।';

  @override
  String get accLogOutAllOthers => 'ਬਾਕੀ ਸਾਰੀਆਂ ਡਿਵਾਈਸਾਂ ਤੋਂ ਲੌਗ ਆਊਟ ਕਰੋ';

  @override
  String get accLogOutEverywhere => 'ਹਰ ਥਾਂ ਤੋਂ ਲੌਗ ਆਊਟ ਕਰੋ';

  @override
  String get accActiveNow => 'ਹੁਣ ਚਾਲੂ';

  @override
  String accLastUsed(String ago) {
    return 'ਆਖ਼ਰੀ ਵਾਰ $ago ਵਰਤਿਆ';
  }

  @override
  String get accThisDevice => 'ਇਹ ਡਿਵਾਈਸ';

  @override
  String accLogOutDevice(String device) {
    return '$device ਤੋਂ ਲੌਗ ਆਊਟ ਕਰੋ';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins ਕੌਇਨ';
  }

  @override
  String get accEarningPaused => 'ਤੁਹਾਡੇ ਅਕਾਊਂਟ ’ਤੇ ਕੌਇਨ ਕਮਾਉਣਾ ਫ਼ਿਲਹਾਲ ਰੁਕਿਆ ਹੋਇਆ ਹੈ।';

  @override
  String get accCheckinDuplicate => 'ਅੱਜ ਦਾ ਚੈੱਕ-ਇਨ ਹੋ ਚੁੱਕਾ ਹੈ।';

  @override
  String get accCheckinNothing => 'ਹਾਲੇ ਚੈੱਕ-ਇਨ ’ਤੇ ਕੋਈ ਕੌਇਨ ਨਹੀਂ ਮਿਲ ਰਹੇ।';

  @override
  String get accEarnCheckin => 'ਰੋਜ਼ ਚੈੱਕ-ਇਨ ਕਰੋ। ਲਗਾਤਾਰ ਕਰਦੇ ਰਹੋ ਅਤੇ ਬੋਨਸ ਪਾਓ।';

  @override
  String get accEarnGamePlay => 'ਲੌਗ ਇਨ ਰਹਿੰਦੇ ਹੋਏ ਕੋਈ ਵੀ ਗੇਮ ਪੂਰੀ ਕਰੋ।';

  @override
  String get accEarnGameWin => 'ਕਿਸੇ ਗੇਮ ਵਿੱਚ ਨਵਾਂ ਲੈਵਲ ਪਾਰ ਕਰੋ, ਜਾਂ ਅੱਜ ਦੀ ਗੇਮ ਖੇਡੋ।';

  @override
  String get accEarnGameBadge => 'ਗੇਮ ਦਾ ਬੈਜ ਜਿੱਤੋ। ਹਰ ਬੈਜ ’ਤੇ ਇੱਕ ਵਾਰ ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';

  @override
  String get accEarnInvite => 'ਜਦੋਂ ਤੁਹਾਡਾ ਦੋਸਤ ਤੁਹਾਡੇ ਲਿੰਕ ਨਾਲ ਜੁੜ ਕੇ ਆਪਣੇ ਨੰਬਰ ਦੀ ਪੁਸ਼ਟੀ ਕਰੇ, ਤਾਂ ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';

  @override
  String get accPlay => 'ਖੇਡੋ';

  @override
  String get accSeeGames => 'ਗੇਮਾਂ ਦੇਖੋ';

  @override
  String get accInvite => 'ਸੱਦਾ ਦਿਓ';

  @override
  String get accTabEarn => 'ਕਮਾਓ';

  @override
  String get accTabHistory => 'ਇਤਿਹਾਸ';

  @override
  String get accTabInvite => 'ਦੋਸਤਾਂ ਨੂੰ ਸੱਦੋ';

  @override
  String get accRulesNote =>
      'ਕੌਇਨ ਪੈਸੇ ਨਹੀਂ ਹਨ। ਇਹਨਾਂ ਨੂੰ ਕੈਸ਼ ਨਹੀਂ ਕਰਵਾਇਆ ਜਾ ਸਕਦਾ ਅਤੇ ਨਾ ਹੀ ਕਿਸੇ ਹੋਰ ਨੂੰ ਭੇਜਿਆ ਜਾ ਸਕਦਾ ਹੈ। ਹਰ ਤਰੀਕੇ ਨਾਲ ਰੋਜ਼ ਦੀ ਤੈਅ ਸੀਮਾ ਤੱਕ ਹੀ ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';

  @override
  String accRulesNoteExpiry(int days) {
    return 'ਕੌਇਨ ਪੈਸੇ ਨਹੀਂ ਹਨ। ਇਹਨਾਂ ਨੂੰ ਕੈਸ਼ ਨਹੀਂ ਕਰਵਾਇਆ ਜਾ ਸਕਦਾ ਅਤੇ ਨਾ ਹੀ ਕਿਸੇ ਹੋਰ ਨੂੰ ਭੇਜਿਆ ਜਾ ਸਕਦਾ ਹੈ, ਅਤੇ ਕਮਾਉਣ ਤੋਂ $days ਦਿਨ ਬਾਅਦ ਇਹ ਖ਼ਤਮ ਹੋ ਜਾਂਦੇ ਹਨ, ਸਭ ਤੋਂ ਪੁਰਾਣੇ ਪਹਿਲਾਂ। ਹਰ ਤਰੀਕੇ ਨਾਲ ਰੋਜ਼ ਦੀ ਤੈਅ ਸੀਮਾ ਤੱਕ ਹੀ ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';
  }

  @override
  String get accPausedBody => 'ਤੁਹਾਡੇ ਕੌਇਨ ਤੁਹਾਡੇ ਕੋਲ ਹੀ ਰਹਿਣਗੇ। ਜੇ ਤੁਹਾਨੂੰ ਲੱਗਦਾ ਹੈ ਕਿ ਇਹ ਗ਼ਲਤੀ ਹੈ, ਤਾਂ ਸਪੋਰਟ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';

  @override
  String get accWaysToEarn => 'ਕਮਾਉਣ ਦੇ ਤਰੀਕੇ';

  @override
  String get accNoWaysToEarn => 'ਹਾਲੇ ਕਮਾਉਣ ਦਾ ਕੋਈ ਤਰੀਕਾ ਨਹੀਂ ਹੈ';

  @override
  String get accNoWaysToEarnBody => 'ਜਲਦੀ ਫਿਰ ਦੇਖੋ: ਕੌਇਨ ਕਮਾਉਣ ਦੇ ਨਵੇਂ ਤਰੀਕੇ ਆ ਰਹੇ ਹਨ।';

  @override
  String accYourCoinsLabel(String amount) {
    return 'ਤੁਹਾਡੇ ਕੌਇਨ: $amount';
  }

  @override
  String get accYourCoins => 'ਤੁਹਾਡੇ ਕੌਇਨ';

  @override
  String accEarnedTotal(String amount) {
    return 'ਕੁੱਲ $amount ਕਮਾਏ';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'ਲਗਾਤਾਰ $days ਦਿਨ', one: 'ਲਗਾਤਾਰ $days ਦਿਨ', zero: 'ਲਗਾਤਾਰ $days ਦਿਨ');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'ਸਟ੍ਰੀਕ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String accStreakLabel(int days, int length) {
    return 'ਸਟ੍ਰੀਕ: $length ਵਿੱਚੋਂ $days ਦਿਨ';
  }

  @override
  String get accCheckinOff => 'ਰੋਜ਼ਾਨਾ ਚੈੱਕ-ਇਨ ਹਾਲੇ ਬੰਦ ਹੈ।';

  @override
  String get accCheckedInToday => 'ਅੱਜ ਚੈੱਕ-ਇਨ ਹੋ ਗਿਆ';

  @override
  String accCheckinButton(int coins) {
    return 'ਚੈੱਕ-ਇਨ ਕਰੋ · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'ਸਟ੍ਰੀਕ ਦੇ ਦਿਨ $day ’ਤੇ $coins ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';
  }

  @override
  String get accPerBadge => 'ਹਰ ਬੈਜ ’ਤੇ';

  @override
  String accUsedToday(int used, int cap) {
    return 'ਅੱਜ $cap ਵਿੱਚੋਂ $used';
  }

  @override
  String get accDoneToday => 'ਅੱਜ ਹੋ ਗਿਆ';

  @override
  String get accNoCoinsYet => 'ਹਾਲੇ ਕੋਈ ਕੌਇਨ ਨਹੀਂ';

  @override
  String get accNoCoinsYetBody => 'ਆਪਣੇ ਪਹਿਲੇ ਕੌਇਨ ਕਮਾਉਣ ਲਈ ਅੱਜ ਚੈੱਕ-ਇਨ ਕਰੋ, ਕੋਈ ਗੇਮ ਖੇਡੋ ਜਾਂ ਕਿਸੇ ਦੋਸਤ ਨੂੰ ਸੱਦੋ।';

  @override
  String get accCoins => 'ਕੌਇਨ';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site ਟੀਮ ਵੱਲੋਂ';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'ਹਰ ਉਸ ਦੋਸਤ ਲਈ $coins ਕੌਇਨ, ਜੋ ਤੁਹਾਡੇ ਲਿੰਕ ਨਾਲ ਜੁੜ ਕੇ $days ਦਿਨਾਂ ਦੇ ਅੰਦਰ ਆਪਣੇ ਮੋਬਾਈਲ ਨੰਬਰ ਦੀ ਪੁਸ਼ਟੀ ਕਰੇ।';
  }

  @override
  String get accInvitePaused => 'ਦੋਸਤਾਂ ਨੂੰ ਸੱਦਣ ਦਾ ਇਨਾਮ ਹਾਲੇ ਰੁਕਿਆ ਹੋਇਆ ਹੈ। ਦੋਸਤ ਫਿਰ ਵੀ ਤੁਹਾਡੇ ਲਿੰਕ ਨਾਲ ਜੁੜ ਸਕਦੇ ਹਨ।';

  @override
  String get accYourInvites => 'ਤੁਹਾਡੇ ਸੱਦੇ';

  @override
  String get accNoInvites => 'ਹਾਲੇ ਕੋਈ ਨਹੀਂ। ਜੋ ਦੋਸਤ ਤੁਹਾਡੇ ਲਿੰਕ ਨਾਲ ਜੁੜਨਗੇ, ਉਹ ਇੱਥੇ ਦਿਸਣਗੇ।';

  @override
  String accInviteJoined(String ago) {
    return '$ago ਜੁੜੇ';
  }

  @override
  String get accInviteWaiting => 'ਉਹਨਾਂ ਦੇ ਨੰਬਰ ਦੀ ਪੁਸ਼ਟੀ ਦੀ ਉਡੀਕ ਹੈ';

  @override
  String accInviteShareText(String site, String link) {
    return 'ਮੈਂ $site ’ਤੇ ਆਪਣੇ ਨੇੜੇ ਨੌਕਰੀਆਂ, ਘਰ ਅਤੇ ਵਧੀਆ ਡੀਲਾਂ ਲੱਭਦਾ ਹਾਂ। ਇਹ ਮੁਫ਼ਤ ਹੈ। ਮੇਰੇ ਲਿੰਕ ਨਾਲ ਜੁੜੋ: $link';
  }

  @override
  String get accLinkCopied => 'ਲਿੰਕ ਕਾਪੀ ਹੋ ਗਿਆ';

  @override
  String get accCouldNotOpen => 'ਇਹ ਖੁੱਲ੍ਹ ਨਹੀਂ ਸਕਿਆ। ਇਸਦੀ ਥਾਂ ਲਿੰਕ ਕਾਪੀ ਕਰ ਲਓ।';

  @override
  String accInviteCode(String code) {
    return 'ਕੋਡ $code';
  }

  @override
  String get accCopied => 'ਕਾਪੀ ਹੋ ਗਿਆ';

  @override
  String get accCopy => 'ਕਾਪੀ';

  @override
  String accJoinMeOn(String site) {
    return '$site ’ਤੇ ਮੇਰੇ ਨਾਲ ਜੁੜੋ';
  }

  @override
  String get jobsApplyTitle => 'ਅਰਜ਼ੀ ਦਿਓ';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'ਸਿਰਫ਼ $role ਅਕਾਊਂਟ ਨਾਲ ਅਪਲਾਈ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'ਤੁਸੀਂ $role ਵਜੋਂ ਸਾਈਨ ਇਨ ਕੀਤਾ ਹੈ।';
  }

  @override
  String jobsResumeType(String types) {
    return '$types ਫ਼ਾਈਲ ਹੀ ਲਗਾਓ।';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'ਫ਼ਾਈਲ ਵੱਧ ਤੋਂ ਵੱਧ $mb MB ਦੀ ਹੋ ਸਕਦੀ ਹੈ।';
  }

  @override
  String get jobsResumeEmpty => 'ਫ਼ਾਈਲ ਖ਼ਾਲੀ ਹੈ।';

  @override
  String get jobsApplicationSent => 'ਅਰਜ਼ੀ ਭੇਜ ਦਿੱਤੀ ਗਈ';

  @override
  String get jobsAnswerThis => 'ਇਸ ਸਵਾਲ ਦਾ ਜਵਾਬ ਦਿਓ।';

  @override
  String get jobsResume => 'ਰੈਜ਼ਿਊਮੇ';

  @override
  String jobsUploadingFile(String name) {
    return '$name ਅੱਪਲੋਡ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get jobsUploadResume => 'ਰੈਜ਼ਿਊਮੇ ਅੱਪਲੋਡ ਕਰੋ (ਲੋੜ ਨਹੀਂ)';

  @override
  String get jobsCoverNoteName => 'ਕਵਰ ਨੋਟ';

  @override
  String get jobsCoverNoteLabel => 'ਕਵਰ ਨੋਟ (ਲੋੜ ਨਹੀਂ)';

  @override
  String get jobsCoverNoteHint => 'ਤੁਸੀਂ ਇਸ ਨੌਕਰੀ ਲਈ ਸਹੀ ਕਿਉਂ ਹੋ?';

  @override
  String get jobsSendApplication => 'ਅਰਜ਼ੀ ਭੇਜੋ';

  @override
  String get jobsSending => 'ਭੇਜੀ ਜਾ ਰਹੀ ਹੈ';

  @override
  String get jobsYourAnswerName => 'ਤੁਹਾਡਾ ਜਵਾਬ';

  @override
  String get jobsYes => 'ਹਾਂ';

  @override
  String get jobsNo => 'ਨਹੀਂ';

  @override
  String get jobsVerifiedCompany => 'ਪੁਸ਼ਟੀ ਕੀਤੀ ਕੰਪਨੀ';

  @override
  String get jobsClosed => 'ਬੰਦ';

  @override
  String jobsAppliedCount(int count) {
    return '$count ਨੇ ਅਪਲਾਈ ਕੀਤਾ';
  }

  @override
  String get jobsLocation => 'ਟਿਕਾਣਾ';

  @override
  String get jobsJobType => 'ਨੌਕਰੀ ਦੀ ਕਿਸਮ';

  @override
  String get jobsWorkMode => 'ਕੰਮ ਦਾ ਤਰੀਕਾ';

  @override
  String get jobsExperience => 'ਤਜਰਬਾ';

  @override
  String get jobsEducation => 'ਸਿੱਖਿਆ';

  @override
  String get jobsOpenings => 'ਅਸਾਮੀਆਂ';

  @override
  String get jobsHiring => 'ਭਰਤੀ';

  @override
  String get jobsNoLongerTaking => 'ਹੁਣ ਅਰਜ਼ੀਆਂ ਨਹੀਂ ਲਈਆਂ ਜਾ ਰਹੀਆਂ';

  @override
  String get jobsSkills => 'ਹੁਨਰ';

  @override
  String get jobsAboutJob => 'ਨੌਕਰੀ ਬਾਰੇ';

  @override
  String get jobsRequirements => 'ਲੋੜਾਂ';

  @override
  String get jobsResponsibilities => 'ਜ਼ਿੰਮੇਵਾਰੀਆਂ';

  @override
  String get jobsPerks => 'ਤੁਹਾਨੂੰ ਕੀ ਮਿਲੇਗਾ';

  @override
  String get jobsDocuments => 'ਨਾਲ ਲਿਆਉਣ ਵਾਲੇ ਦਸਤਾਵੇਜ਼';

  @override
  String get jobsDocumentsNote => 'ਇਹ ਇੰਟਰਵਿਊ ਜਾਂ ਜੁਆਇਨਿੰਗ ਵੇਲੇ ਦਿਖਾਓ। ਉਸ ਤੋਂ ਪਹਿਲਾਂ ਕਾਪੀ ਨਾ ਭੇਜੋ ਅਤੇ ਪੈਸੇ ਨਾ ਦਿਓ।';

  @override
  String get jobsInterviewSteps => 'ਇੰਟਰਵਿਊ ਕਿਵੇਂ ਹੋਵੇਗਾ';

  @override
  String get jobsBenefits => 'ਲਾਭ';

  @override
  String get jobsSimilarJobs => 'ਮਿਲਦੀਆਂ-ਜੁਲਦੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String get jobsSaved => 'ਨੌਕਰੀ ਸੇਵ ਹੋ ਗਈ';

  @override
  String get jobsRemovedFromSaved => 'ਸੇਵ ਕੀਤੀ ਸੂਚੀ ਵਿੱਚੋਂ ਹਟਾ ਦਿੱਤੀ';

  @override
  String get jobsRemoveFromSaved => 'ਸੇਵ ਕੀਤੀ ਸੂਚੀ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get jobsSaveJob => 'ਨੌਕਰੀ ਸੇਵ ਕਰੋ';

  @override
  String get jobsApplyNow => 'ਹੁਣੇ ਅਪਲਾਈ ਕਰੋ';

  @override
  String get jobsApplicationsClosed => 'ਅਰਜ਼ੀਆਂ ਬੰਦ ਹਨ';

  @override
  String get jobsFindNext => 'ਆਪਣੀ ਅਗਲੀ ਨੌਕਰੀ ਲੱਭੋ';

  @override
  String get jobsSearchHint => 'ਨੌਕਰੀ ਦਾ ਨਾਮ, ਹੁਨਰ ਜਾਂ ਕੰਪਨੀ';

  @override
  String get jobsClearSearch => 'ਖੋਜ ਸਾਫ਼ ਕਰੋ';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਨੌਕਰੀਆਂ', one: '$count ਨੌਕਰੀ', zero: '$count ਨੌਕਰੀਆਂ');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'ਕੋਈ ਨੌਕਰੀ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get jobsNoMatchBody => 'ਘੱਟ ਫ਼ਿਲਟਰ ਲਗਾਓ ਜਾਂ ਕੁਝ ਹੋਰ ਖੋਜੋ।';

  @override
  String get jobsAppsForSeekers => 'ਅਰਜ਼ੀਆਂ ਸਿਰਫ਼ ਨੌਕਰੀ ਲੱਭਣ ਵਾਲਿਆਂ ਲਈ ਹਨ';

  @override
  String get jobsAppsForSeekersBody => 'ਤੁਸੀਂ ਬਿਜ਼ਨਸ ਅਕਾਊਂਟ ਨਾਲ ਸਾਈਨ ਇਨ ਕੀਤਾ ਹੈ। ਆਪਣੀਆਂ ਅਰਜ਼ੀਆਂ ਦੇਖਣ ਲਈ ਨੌਕਰੀ ਲੱਭਣ ਵਾਲੇ ਅਕਾਊਂਟ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get jobsTrackEvery => 'ਜਿਹਨਾਂ ਨੌਕਰੀਆਂ ਲਈ ਅਪਲਾਈ ਕੀਤਾ, ਸਭ ਦੀ ਖ਼ਬਰ ਇੱਥੇ ਰੱਖੋ';

  @override
  String get jobsAll => 'ਸਭ';

  @override
  String get jobsNothingInList => 'ਇਸ ਸੂਚੀ ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get jobsTryAnotherStage => 'ਕੋਈ ਹੋਰ ਪੜਾਅ ਚੁਣੋ।';

  @override
  String get jobsNoApplications => 'ਹਾਲੇ ਕੋਈ ਅਰਜ਼ੀ ਨਹੀਂ';

  @override
  String get jobsNoApplicationsBody => 'ਕਿਸੇ ਨੌਕਰੀ ਲਈ ਅਪਲਾਈ ਕਰੋ ਅਤੇ ਹਰ ਕਦਮ ਇੱਥੇ ਦੇਖੋ: ਦੇਖੀ ਗਈ, ਸ਼ਾਰਟਲਿਸਟ, ਇੰਟਰਵਿਊ, ਨੌਕਰੀ ਮਿਲੀ।';

  @override
  String get jobsFindJobs => 'ਨੌਕਰੀਆਂ ਲੱਭੋ';

  @override
  String get jobsMyApplications => 'ਮੇਰੀਆਂ ਅਰਜ਼ੀਆਂ';

  @override
  String get jobsWithdrawQ => 'ਆਪਣੀ ਅਰਜ਼ੀ ਵਾਪਸ ਲੈਣੀ ਹੈ?';

  @override
  String jobsWithdrawBody(String title) {
    return 'ਫਿਰ $title ਲਈ ਤੁਹਾਡੇ ਬਾਰੇ ਵਿਚਾਰ ਨਹੀਂ ਹੋਵੇਗਾ। ਇਸਨੂੰ ਵਾਪਸ ਨਹੀਂ ਬਦਲਿਆ ਜਾ ਸਕਦਾ।';
  }

  @override
  String get jobsKeepIt => 'ਰਹਿਣ ਦਿਓ';

  @override
  String get jobsWithdraw => 'ਵਾਪਸ ਲਓ';

  @override
  String get jobsWithdrawn => 'ਅਰਜ਼ੀ ਵਾਪਸ ਲੈ ਲਈ ਗਈ';

  @override
  String get jobsRejectedNote => 'ਇਸ ਵਾਰ ਚੋਣ ਨਹੀਂ ਹੋਈ। ਮਾਲਕ ਨੇ ਦੂਜੇ ਉਮੀਦਵਾਰਾਂ ਨੂੰ ਚੁਣਿਆ ਹੈ।';

  @override
  String get jobsWithdrewNote => 'ਤੁਸੀਂ ਇਹ ਅਰਜ਼ੀ ਵਾਪਸ ਲੈ ਲਈ ਹੈ।';

  @override
  String jobsAppliedAgo(String ago) {
    return 'ਅਪਲਾਈ ਕੀਤਾ: $ago';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return 'ਅੱਪਡੇਟ: $ago';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'ਪੜਾਅ: $stage';
  }

  @override
  String get companyCity => 'ਸ਼ਹਿਰ';

  @override
  String get companyTypeCity => 'ਸ਼ਹਿਰ ਦਾ ਨਾਮ ਲਿਖੋ';

  @override
  String companyClearFilter(String label) {
    return '$label ਹਟਾਓ';
  }

  @override
  String get companyIntro => 'ਕੰਪਨੀਆਂ ਦੀਆਂ ਪ੍ਰੋਫ਼ਾਈਲਾਂ ਅਤੇ ਖੁੱਲ੍ਹੀਆਂ ਨੌਕਰੀਆਂ। ਸਿੱਧਾ ਅਪਲਾਈ ਕਰੋ, ਬਿਲਕੁਲ ਮੁਫ਼ਤ।';

  @override
  String get companyNameHint => 'ਕੰਪਨੀ ਦਾ ਨਾਮ';

  @override
  String get companyIndustry => 'ਉਦਯੋਗ';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਕੰਪਨੀਆਂ ਮਿਲੀਆਂ',
      one: '$count ਕੰਪਨੀ ਮਿਲੀ',
      zero: '$count ਕੰਪਨੀਆਂ ਮਿਲੀਆਂ',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'ਹੁਣ ਭਰਤੀ ਕਰ ਰਹੀਆਂ ਕੰਪਨੀਆਂ';

  @override
  String get companiesNoMatch => 'ਕੋਈ ਕੰਪਨੀ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get companiesNoneYet => 'ਹਾਲੇ ਕੋਈ ਕੰਪਨੀ ਨਹੀਂ';

  @override
  String get companiesNoMatchBody => 'ਛੋਟਾ ਨਾਮ ਲਿਖੋ ਜਾਂ ਘੱਟ ਫ਼ਿਲਟਰ ਲਗਾਓ।';

  @override
  String get companiesNoneYetBody => 'ਕੰਪਨੀਆਂ ਜੁੜਦੇ ਹੀ ਇੱਥੇ ਦਿਸਣਗੀਆਂ।';

  @override
  String get companiesClearAll => 'ਸਾਰੇ ਫ਼ਿਲਟਰ ਹਟਾਓ';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਖੁੱਲ੍ਹੀਆਂ ਨੌਕਰੀਆਂ',
      one: '$count ਖੁੱਲ੍ਹੀ ਨੌਕਰੀ',
      zero: '$count ਖੁੱਲ੍ਹੀਆਂ ਨੌਕਰੀਆਂ',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'ਕੰਪਨੀ';

  @override
  String companyCouldNotOpen(String url) {
    return '$url ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ';
  }

  @override
  String get companySize => 'ਕੰਪਨੀ ਦਾ ਆਕਾਰ';

  @override
  String get companyFounded => 'ਸਥਾਪਨਾ';

  @override
  String get companyHeadquarters => 'ਮੁੱਖ ਦਫ਼ਤਰ';

  @override
  String get companyType => 'ਕਿਸਮ';

  @override
  String get companyWebsite => 'ਵੈੱਬਸਾਈਟ';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਨੌਕਰੀਆਂ ਪੋਸਟ ਕੀਤੀਆਂ',
      one: '$count ਨੌਕਰੀ ਪੋਸਟ ਕੀਤੀ',
      zero: '$count ਨੌਕਰੀਆਂ ਪੋਸਟ ਕੀਤੀਆਂ',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name ਬਾਰੇ';
  }

  @override
  String companyNoDescription(String name) {
    return '$name ਨੇ ਹਾਲੇ ਤੱਕ ਕੋਈ ਜਾਣਕਾਰੀ ਨਹੀਂ ਜੋੜੀ।';
  }

  @override
  String get companyMission => 'ਮਿਸ਼ਨ';

  @override
  String get companyBenefits => 'ਲਾਭ';

  @override
  String companyJobsAt(String name) {
    return '$name ਵਿੱਚ ਨੌਕਰੀਆਂ';
  }

  @override
  String get companyNoOpenJobs => 'ਹਾਲੇ ਕੋਈ ਖੁੱਲ੍ਹੀ ਨੌਕਰੀ ਨਹੀਂ';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name ਦੀਆਂ ਨਵੀਆਂ ਨੌਕਰੀਆਂ ਇੱਥੇ ਅਤੇ ਨੌਕਰੀਆਂ ਵਾਲੇ ਪੇਜ ’ਤੇ ਦਿਸਣਗੀਆਂ।';
  }

  @override
  String get companyBrowseAllJobs => 'ਸਾਰੀਆਂ ਨੌਕਰੀਆਂ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String blogMinRead(int n) {
    return '$n ਮਿੰਟ ਦੀ ਪੜ੍ਹਾਈ';
  }

  @override
  String get blogAll => 'ਸਭ';

  @override
  String get blogIntro => 'ਨੌਕਰੀ ਦੀ ਭਾਲ, ਪੈਸੇ ਅਤੇ ਰੋਜ਼ ਦੇ ਕੰਮ ਨਾਲ ਜੁੜੀਆਂ ਕੰਮ ਦੀਆਂ ਗੱਲਾਂ।';

  @override
  String get blogSearchHint => 'ਬਲੌਗ ਵਿੱਚ ਖੋਜੋ';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਪੋਸਟਾਂ', one: '$count ਪੋਸਟ', zero: '$count ਪੋਸਟਾਂ');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'ਬਲੌਗ';

  @override
  String get blogEmptyTitle => 'ਇੱਥੇ ਹਾਲੇ ਕੋਈ ਪੋਸਟ ਨਹੀਂ';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" ਲਈ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ। ਛੋਟਾ ਸ਼ਬਦ ਵਰਤੋ ਜਾਂ ਕੋਈ ਸ਼੍ਰੇਣੀ ਦੇਖੋ।';
  }

  @override
  String get blogEmptyBody => 'ਕੋਈ ਸ਼੍ਰੇਣੀ ਦੇਖੋ ਜਾਂ ਸਾਰੀਆਂ ਪੋਸਟਾਂ ਦੇਖੋ।';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਵਾਰ ਪੜ੍ਹੀ ਗਈ',
      one: '$count ਵਾਰ ਪੜ੍ਹੀ ਗਈ',
      zero: '$count ਵਾਰ ਪੜ੍ਹੀ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String get blogFaq => 'ਅਕਸਰ ਪੁੱਛੇ ਜਾਣ ਵਾਲੇ ਸਵਾਲ';

  @override
  String get blogWrittenBy => 'ਲੇਖਕ';

  @override
  String get blogReadNext => 'ਅੱਗੇ ਪੜ੍ਹੋ';

  @override
  String get gamesIntro => 'ਦਿਮਾਗ, ਸ਼ਬਦ, ਯਾਦਦਾਸ਼ਤ ਅਤੇ ਆਮ ਗਿਆਨ ਦੀਆਂ ਮੁਫ਼ਤ ਗੇਮਾਂ। ਜਿਵੇਂ-ਜਿਵੇਂ ਅੱਗੇ ਵਧੋਗੇ, ਲੈਵਲ ਔਖੇ ਹੁੰਦੇ ਜਾਣਗੇ।';

  @override
  String get gamesAll => 'ਸਾਰੀਆਂ ਗੇਮਾਂ';

  @override
  String get gamesTitle => 'ਗੇਮਜ਼';

  @override
  String get gamesEmptyTitle => 'ਇੱਥੇ ਹਾਲੇ ਕੋਈ ਗੇਮ ਨਹੀਂ';

  @override
  String get gamesEmptyBody => 'ਕੋਈ ਹੋਰ ਸ਼੍ਰੇਣੀ ਦੇਖੋ।';

  @override
  String get gamesCoins => 'ਕੌਇਨ';

  @override
  String get gamesDayStreak => 'ਦਿਨਾਂ ਦੀ ਸਟ੍ਰੀਕ';

  @override
  String get gamesPlayToday => 'ਸਟ੍ਰੀਕ ਬਣਾਈ ਰੱਖਣ ਲਈ ਅੱਜ ਖੇਡੋ';

  @override
  String get gamesBestStreak => 'ਸਭ ਤੋਂ ਲੰਬੀ ਸਟ੍ਰੀਕ';

  @override
  String get gamesPlays => 'ਵਾਰ ਖੇਡਿਆ';

  @override
  String get gamesGuestPitch => 'ਸਟ੍ਰੀਕ ਬਣਾਈ ਰੱਖਣ, ਕੌਇਨ ਕਮਾਉਣ ਅਤੇ ਲੀਡਰਬੋਰਡ ਵਿੱਚ ਆਉਣ ਲਈ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String gamesDaily(String date) {
    return 'ਅੱਜ ਦਾ ਚੈਲੇਂਜ · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count ਵਾਰ ਖੇਡੀ ਗਈ';
  }

  @override
  String gamesBest(String score) {
    return 'ਬੈਸਟ $score';
  }

  @override
  String get gamesGame => 'ਗੇਮ';

  @override
  String get gamesSeeAll => 'ਸਾਰੀਆਂ ਗੇਮਾਂ ਦੇਖੋ';

  @override
  String gamesYourBest(String score) {
    return 'ਤੁਹਾਡਾ ਬੈਸਟ $score';
  }

  @override
  String get gamesNotAvailable => 'ਇਹ ਗੇਮ ਹਾਲੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get gamesTryAnother => 'ਹਾਲੇ ਕੋਈ ਹੋਰ ਗੇਮ ਖੇਡੋ।';

  @override
  String get gamesPlay => 'ਖੇਡੋ';

  @override
  String get gamesOpensInTab => 'ਐਪ ਦੇ ਅੰਦਰ ਹੀ ਬ੍ਰਾਊਜ਼ਰ ਟੈਬ ਵਿੱਚ ਖੁੱਲ੍ਹੇਗੀ।';

  @override
  String get toolsCouldNotOpenPage => 'ਇਹ ਪੇਜ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ। ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get toolsTool => 'ਟੂਲ';

  @override
  String get toolsSeeAll => 'ਸਾਰੇ ਟੂਲ ਦੇਖੋ';

  @override
  String get toolsNotAvailable => 'ਇਹ ਟੂਲ ਹਾਲੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get toolsNotAvailableBody => 'ਇਸਨੂੰ ਅੱਪਡੇਟ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ। ਹਾਲੇ ਕੋਈ ਹੋਰ ਟੂਲ ਵਰਤੋ।';

  @override
  String get toolsOpen => 'ਟੂਲ ਖੋਲ੍ਹੋ';

  @override
  String get toolsAllChip => 'ਸਭ';

  @override
  String get toolsIntro => 'ਕੈਲਕੁਲੇਟਰ, ਕਨਵਰਟਰ, ਟੈਕਸਟ, ਇਮੇਜ ਅਤੇ ਡਿਵੈਲਪਰ ਟੂਲ। ਸਾਈਨ-ਅੱਪ ਦੀ ਲੋੜ ਨਹੀਂ।';

  @override
  String get toolsSearchHint => 'ਟੂਲ ਖੋਜੋ, ਜਿਵੇਂ EMI ਜਾਂ GST';

  @override
  String get toolsMostUsed => 'ਸਭ ਤੋਂ ਵੱਧ ਵਰਤੇ ਜਾਂਦੇ';

  @override
  String toolsResultsFor(String term) {
    return '“$term” ਦੇ ਨਤੀਜੇ';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” ਦੇ ਨਤੀਜੇ · $count';
  }

  @override
  String get toolsAll => 'ਸਾਰੇ ਟੂਲ';

  @override
  String toolsAllCount(int count) {
    return 'ਸਾਰੇ ਟੂਲ · $count';
  }

  @override
  String get toolsTitle => 'ਮੁਫ਼ਤ ਟੂਲ';

  @override
  String get toolsEmptyTitle => 'ਇੱਥੇ ਕੋਈ ਟੂਲ ਨਹੀਂ';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" ਲਈ ਹਾਲੇ ਕੋਈ ਟੂਲ ਨਹੀਂ ਹੈ। ਕੋਈ ਹੋਰ ਸ਼ਬਦ ਵਰਤੋ ਜਾਂ ਕੋਈ ਸ਼੍ਰੇਣੀ ਦੇਖੋ।';
  }

  @override
  String get toolsEmptyBody => 'ਇਸਦੀ ਥਾਂ ਕੋਈ ਸ਼੍ਰੇਣੀ ਦੇਖੋ।';

  @override
  String toolsUseCount(String count) {
    return '$count ਵਾਰ ਵਰਤਿਆ ਗਿਆ';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ';
  }

  @override
  String get infoOfficialSource => 'ਸਰਕਾਰੀ ਸਰੋਤ';

  @override
  String infoGovNotice(String site) {
    return '$site ਇੱਕ ਨਿੱਜੀ ਪਲੈਟਫ਼ਾਰਮ ਹੈ ਅਤੇ ਕਿਸੇ ਵੀ ਸਰਕਾਰੀ ਸੰਸਥਾ ਦੀ ਨੁਮਾਇੰਦਗੀ ਨਹੀਂ ਕਰਦਾ। ਇਹ ਜਾਣਕਾਰੀ ਸਿਰਫ਼ ਆਮ ਸੇਧ ਲਈ ਹੈ; ਤਾਜ਼ਾ ਨਿਯਮਾਂ ਲਈ ਸਰਕਾਰੀ ਸਰੋਤ ਜ਼ਰੂਰ ਦੇਖੋ।';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'ਸਰਕਾਰੀ ਸਰੋਤ: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'ਬੇਦਾਅਵਾ ਅਤੇ ਸਾਰੇ ਸਰਕਾਰੀ ਸਰੋਤ';

  @override
  String get homeSearch => 'ਖੋਜੋ';

  @override
  String get homeNotifications => 'ਸੂਚਨਾਵਾਂ';

  @override
  String homeNotificationsUnread(int count) {
    return 'ਸੂਚਨਾਵਾਂ, $count ਨਹੀਂ ਪੜ੍ਹੀਆਂ';
  }

  @override
  String get homeGuestTitle => 'ਤੁਹਾਡੇ ਨੇੜੇ ਨੌਕਰੀਆਂ, ਘਰ ਅਤੇ ਵਧੀਆ ਡੀਲਾਂ';

  @override
  String homeGoodMorning(String name) {
    return 'ਸ਼ੁਭ ਸਵੇਰ, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'ਸਤਿ ਸ੍ਰੀ ਅਕਾਲ, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'ਸ਼ੁਭ ਸ਼ਾਮ, $name';
  }

  @override
  String get homeWhatsNew => 'ਦੇਖੋ ਅੱਜ ਕੀ ਨਵਾਂ ਹੈ।';

  @override
  String homeWhatsNewIn(String city) {
    return 'ਦੇਖੋ ਅੱਜ $city ਵਿੱਚ ਤੁਹਾਡੇ ਲਈ ਕੀ ਨਵਾਂ ਹੈ।';
  }

  @override
  String get homeLatestJobs => 'ਨਵੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String homeJobsIn(String city) {
    return '$city ਵਿੱਚ ਨੌਕਰੀਆਂ';
  }

  @override
  String get homeAllJobs => 'ਸਾਰੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String get homeFreshAds => 'ਨਵੇਂ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get homeFreshAdsNear => 'ਤੁਹਾਡੇ ਨੇੜੇ ਦੇ ਨਵੇਂ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get homeSeeAll => 'ਸਭ ਦੇਖੋ';

  @override
  String get homePickCity => 'ਸ਼ਹਿਰ ਚੁਣੋ';

  @override
  String get homeOneAccount => 'ਇੱਕ ਮੁਫ਼ਤ ਅਕਾਊਂਟ';

  @override
  String get homeOneAccountBody => 'ਨੌਕਰੀਆਂ ਲਈ ਅਪਲਾਈ ਕਰੋ, ਇਸ਼ਤਿਹਾਰ ਸੇਵ ਕਰੋ ਅਤੇ ਵੇਚਣ ਵਾਲਿਆਂ ਨਾਲ ਚੈਟ ਕਰੋ।';

  @override
  String get homeNothingYet => 'ਇੱਥੇ ਹਾਲੇ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get homeHeroLine1 => 'ਕੰਮ ਵੀ।';

  @override
  String get homeHeroLine2 => 'ਸਾਮਾਨ ਵੀ।';

  @override
  String get homeHeroLine3 => 'ਸਭ ਨੇੜੇ।';

  @override
  String get homeHeroSub => 'ਤੁਹਾਡੇ ਨੇੜੇ ਨੌਕਰੀਆਂ, ਰੋਜ਼ ਦਾ ਕੰਮ ਅਤੇ ਵਧੀਆ ਡੀਲਾਂ।';

  @override
  String get homeSearchHint => 'ਘਰ, ਨੌਕਰੀਆਂ, ਕਾਰਾਂ, ਫ਼ੋਨ ਖੋਜੋ…';

  @override
  String get homeExplore => 'ਸ਼੍ਰੇਣੀ ਮੁਤਾਬਕ ਦੇਖੋ';

  @override
  String get homeLocalWork => 'ਅੱਜ ਦਾ ਕੰਮ: ਰੋਜ਼ਾਨਾ ਕੰਮ';

  @override
  String get homeAllLocalWork => 'ਸਾਰਾ ਲੋਕਲ ਕੰਮ';

  @override
  String get homeTrustTitle => 'ਭਾਰਤ ਦਾ ਭਰੋਸੇਮੰਦ ਲੋਕਲ ਬਾਜ਼ਾਰ';

  @override
  String get homeTrust1Title => 'ਵੈਰੀਫ਼ਾਈਡ ਲੋਕ';

  @override
  String get homeTrust1 => 'ਹਰ ਪੋਸਟ ’ਤੇ ਜਾਂਚੇ ਗਏ ਫ਼ੋਨ ਨੰਬਰ ਅਤੇ ਕੰਪਨੀਆਂ ਦਿਖਾਈਆਂ ਜਾਂਦੀਆਂ ਹਨ।';

  @override
  String get homeTrust2Title => 'ਨੰਬਰ ਦਿੱਤੇ ਬਿਨਾਂ ਚੈਟ';

  @override
  String get homeTrust2 => 'ਪਹਿਲਾਂ QuikJob ਦੇ ਅੰਦਰ ਗੱਲ ਕਰੋ; ਨੰਬਰ ਉਦੋਂ ਹੀ ਦਿਓ ਜਦੋਂ ਤੁਸੀਂ ਚਾਹੋ।';

  @override
  String get homeTrust3Title => 'ਪੋਸਟ ਕਰਨਾ ਹਮੇਸ਼ਾ ਮੁਫ਼ਤ';

  @override
  String get homeTrust3 => 'ਨੌਕਰੀਆਂ, ਰੋਜ਼ ਦਾ ਕੰਮ ਅਤੇ ਇਸ਼ਤਿਹਾਰ, ਇੱਕ ਮਿੰਟ ਵਿੱਚ ਬਿਨਾਂ ਕਿਸੇ ਖ਼ਰਚੇ ਦੇ।';

  @override
  String get tfTitle => 'ਟੂ-ਸਟੈੱਪ ਵੈਰੀਫ਼ਿਕੇਸ਼ਨ';

  @override
  String get tfAppBody => 'ਆਪਣੀ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਖੋਲ੍ਹੋ ਅਤੇ ਇਸ ਅਕਾਊਂਟ ਲਈ ਦਿਸ ਰਿਹਾ 6 ਅੰਕਾਂ ਦਾ ਕੋਡ ਪਾਓ।';

  @override
  String get tfBackupBody => 'ਇਸਨੂੰ ਚਾਲੂ ਕਰਨ ਵੇਲੇ ਸੇਵ ਕੀਤੇ ਬੈਕਅੱਪ ਕੋਡਾਂ ਵਿੱਚੋਂ ਇੱਕ ਪਾਓ। ਹਰ ਕੋਡ ਇੱਕ ਵਾਰ ਹੀ ਚੱਲਦਾ ਹੈ।';

  @override
  String get tfAppLabel => 'ਐਪ ਵਾਲਾ ਕੋਡ';

  @override
  String get tfBackupLabel => 'ਬੈਕਅੱਪ ਕੋਡ';

  @override
  String get tfUseBackup => 'ਫ਼ੋਨ ਗੁਆਚ ਗਿਆ? ਬੈਕਅੱਪ ਕੋਡ ਵਰਤੋ';

  @override
  String get tfUseApp => 'ਇਸਦੀ ਥਾਂ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਵਰਤੋ';

  @override
  String get tfExpiredTitle => 'ਫਿਰ ਤੋਂ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get tfExpiredBody => 'ਇਸ ਸਾਈਨ ਇਨ ਵਿੱਚ ਬਹੁਤ ਦੇਰ ਹੋਈ ਜਾਂ ਕਈ ਵਾਰ ਗ਼ਲਤ ਕੋਡ ਪਾਇਆ ਗਿਆ। ਨਵਾਂ ਮੌਕਾ ਲੈਣ ਲਈ ਆਪਣੀ ਜਾਣਕਾਰੀ ਫਿਰ ਪਾਓ।';

  @override
  String get tfBackToLogin => 'ਲੌਗ ਇਨ ’ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String get valSecondFactor => 'ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਦਾ 6 ਅੰਕਾਂ ਦਾ ਕੋਡ ਜਾਂ ਬੈਕਅੱਪ ਕੋਡ ਪਾਓ।';

  @override
  String get valTotp => 'ਐਪ ਦਾ 6 ਅੰਕਾਂ ਦਾ ਕੋਡ ਪਾਓ।';

  @override
  String get tfPitch => 'ਹਰ ਲੌਗ ਇਨ ’ਤੇ ਤੁਹਾਡੇ ਫ਼ੋਨ ਦਾ ਇੱਕ ਕੋਡ, ਤਾਂ ਜੋ ਸਿਰਫ਼ ਪਾਸਵਰਡ ਨਾਲ ਕੋਈ ਅੰਦਰ ਨਾ ਆ ਸਕੇ।';

  @override
  String get tfOnTitle => 'ਟੂ-ਸਟੈੱਪ ਵੈਰੀਫ਼ਿਕੇਸ਼ਨ ਚਾਲੂ ਹੈ';

  @override
  String get tfOffTitle => 'ਟੂ-ਸਟੈੱਪ ਵੈਰੀਫ਼ਿਕੇਸ਼ਨ ਬੰਦ ਹੈ';

  @override
  String get tfOffBody =>
      'ਕਿਸੇ ਮੁਫ਼ਤ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਨਾਲ ਇਸਨੂੰ ਚਾਲੂ ਕਰੋ। ਜੇ ਕਿਸੇ ਨੂੰ ਤੁਹਾਡਾ ਪਾਸਵਰਡ ਪਤਾ ਲੱਗ ਵੀ ਜਾਵੇ, ਤਾਂ ਤੁਹਾਡੇ ਫ਼ੋਨ ਤੋਂ ਬਿਨਾਂ ਉਹ ਲੌਗ ਇਨ ਨਹੀਂ ਕਰ ਸਕੇਗਾ।';

  @override
  String get tfUnavailable => 'ਟੂ-ਸਟੈੱਪ ਵੈਰੀਫ਼ਿਕੇਸ਼ਨ ਹਾਲੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ। ਕਿਰਪਾ ਕਰਕੇ ਬਾਅਦ ਵਿੱਚ ਫਿਰ ਦੇਖੋ।';

  @override
  String get tfTurnOn => 'ਚਾਲੂ ਕਰੋ';

  @override
  String get tfTurnOff => 'ਬੰਦ ਕਰੋ';

  @override
  String get tfTurnedOff => 'ਟੂ-ਸਟੈੱਪ ਵੈਰੀਫ਼ਿਕੇਸ਼ਨ ਬੰਦ ਹੋ ਗਈ।';

  @override
  String get tfAppRow => 'ਔਥੈਂਟੀਕੇਟਰ ਐਪ';

  @override
  String tfOnSince(String when) {
    return '$when ਚਾਲੂ ਕੀਤੀ। ਹਰ ਲੌਗ ਇਨ ’ਤੇ ਇਸਦਾ ਕੋਡ ਮੰਗਿਆ ਜਾਂਦਾ ਹੈ।';
  }

  @override
  String get tfBackupRow => 'ਬੈਕਅੱਪ ਕੋਡ';

  @override
  String tfCodesLeft(int n) {
    return '$n ਕੋਡ ਹਾਲੇ ਬਾਕੀ ਹਨ।';
  }

  @override
  String get tfNoneLeft => 'ਕੋਈ ਕੋਡ ਬਾਕੀ ਨਹੀਂ। ਹੁਣੇ ਨਵੇਂ ਕੋਡ ਲਓ।';

  @override
  String get tfNewCodes => 'ਨਵੇਂ ਬੈਕਅੱਪ ਕੋਡ';

  @override
  String get tfOffWarning => 'ਫਿਰ ਤੁਹਾਡਾ ਅਕਾਊਂਟ ਸਿਰਫ਼ ਪਾਸਵਰਡ ਜਾਂ ਲੌਗ ਇਨ ਕੋਡ ਨਾਲ ਸੁਰੱਖਿਅਤ ਰਹੇਗਾ।';

  @override
  String get tfSetupTitle => 'ਆਪਣੀ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਸੈੱਟ ਕਰੋ';

  @override
  String get tfStep1 => 'ਇੱਕ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਇੰਸਟਾਲ ਕਰੋ';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator ਜਾਂ Authy, Play Store ਅਤੇ App Store ’ਤੇ ਮੁਫ਼ਤ।';

  @override
  String tfStep2(String site) {
    return 'ਐਪ ਵਿੱਚ $site ਜੋੜੋ';
  }

  @override
  String get tfStep2Body => 'ਐਪ ਖੋਲ੍ਹਣ ਲਈ ਬਟਨ ਦਬਾਓ। ਜੇ ਨਾ ਖੁੱਲ੍ਹੇ, ਤਾਂ ਕੀ ਕਾਪੀ ਕਰਕੇ ਐਪ ਵਿੱਚ ਆਪ ਪਾਓ।';

  @override
  String get tfOpenApp => 'ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get tfNoApp => 'ਕੋਈ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਨਹੀਂ ਮਿਲੀ। Play Store ਤੋਂ ਇੱਕ ਇੰਸਟਾਲ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get tfKeyLabel => 'ਕੀ';

  @override
  String get tfCopyKey => 'ਕੀ ਕਾਪੀ ਕਰੋ';

  @override
  String get tfKeyCopied => 'ਕੀ ਕਾਪੀ ਹੋ ਗਈ';

  @override
  String get tfStep3 => 'ਐਪ ਵਿੱਚ ਦਿਸ ਰਿਹਾ 6 ਅੰਕਾਂ ਦਾ ਕੋਡ ਪਾਓ';

  @override
  String get tfSaveTitle => 'ਆਪਣੇ ਬੈਕਅੱਪ ਕੋਡ ਸੇਵ ਕਰੋ';

  @override
  String get tfSaveBody =>
      'ਜੇ ਫ਼ੋਨ ਗੁਆਚ ਜਾਵੇ, ਤਾਂ ਇਹਨਾਂ ਵਿੱਚੋਂ ਹਰ ਕੋਡ ਨਾਲ ਇੱਕ ਵਾਰ ਲੌਗ ਇਨ ਕਰ ਸਕਦੇ ਹੋ। ਇਹਨਾਂ ਨੂੰ ਕਿਸੇ ਸੁਰੱਖਿਅਤ ਥਾਂ ਰੱਖੋ, ਜਿਵੇਂ ਪਾਸਵਰਡ ਮੈਨੇਜਰ ਜਾਂ ਪ੍ਰਿੰਟ ਕੀਤੀ ਕਾਪੀ। ਇਹ ਦੁਬਾਰਾ ਨਹੀਂ ਦਿਖਾਏ ਜਾਣਗੇ।';

  @override
  String get tfCopyAll => 'ਸਭ ਕਾਪੀ ਕਰੋ';

  @override
  String get tfCodesCopied => 'ਬੈਕਅੱਪ ਕੋਡ ਕਾਪੀ ਹੋ ਗਏ';

  @override
  String get tfSaved => 'ਮੈਂ ਸੇਵ ਕਰ ਲਏ';

  @override
  String get tfConfirmOffTitle => 'ਟੂ-ਸਟੈੱਪ ਵੈਰੀਫ਼ਿਕੇਸ਼ਨ ਬੰਦ ਕਰੋ';

  @override
  String get tfConfirmOffBody => 'ਇਹ ਤੁਸੀਂ ਹੀ ਹੋ, ਇਹ ਪੱਕਾ ਕਰਨ ਲਈ ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਦਾ ਕੋਡ ਜਾਂ ਬੈਕਅੱਪ ਕੋਡ ਪਾਓ।';

  @override
  String get tfConfirmNewTitle => 'ਨਵੇਂ ਬੈਕਅੱਪ ਕੋਡ ਲਓ';

  @override
  String get tfConfirmNewBody => 'ਤੁਹਾਡੇ ਪੁਰਾਣੇ ਬੈਕਅੱਪ ਕੋਡ ਕੰਮ ਕਰਨਾ ਬੰਦ ਕਰ ਦੇਣਗੇ। ਔਥੈਂਟੀਕੇਟਰ ਐਪ ਦਾ ਕੋਡ ਜਾਂ ਕੋਈ ਬੈਕਅੱਪ ਕੋਡ ਪਾਓ।';

  @override
  String get tfConfirmLabel => 'ਐਪ ਕੋਡ ਜਾਂ ਬੈਕਅੱਪ ਕੋਡ';

  @override
  String pnTitle(int percent) {
    return 'ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ $percent% ਪੂਰੀ ਹੈ';
  }

  @override
  String pnNext(String step) {
    return 'ਅਗਲਾ ਕਦਮ: $step';
  }

  @override
  String get pnNotNow => 'ਹਾਲੇ ਨਹੀਂ';

  @override
  String get pnFinish => 'ਆਪਣੀ ਪ੍ਰੋਫ਼ਾਈਲ ਪੂਰੀ ਕਰੋ';

  @override
  String get pnPhone => 'ਆਪਣਾ ਮੋਬਾਈਲ ਨੰਬਰ ਵੈਰੀਫ਼ਾਈ ਕਰੋ';

  @override
  String get pnPhoneHint => 'ਖ਼ਰੀਦਦਾਰ ਅਤੇ ਮਾਲਕ ਵੈਰੀਫ਼ਾਈਡ ਨੰਬਰ ’ਤੇ ਭਰੋਸਾ ਕਰਦੇ ਹਨ।';

  @override
  String get pnPhoto => 'ਪ੍ਰੋਫ਼ਾਈਲ ਫ਼ੋਟੋ ਲਗਾਓ';

  @override
  String get pnPhotoHint => 'ਫ਼ੋਟੋ ਨਾਲ ਚੈਟ ਵਧੇਰੇ ਭਰੋਸੇਮੰਦ ਲੱਗਦੀ ਹੈ।';

  @override
  String get pnCity => 'ਆਪਣਾ ਸ਼ਹਿਰ ਚੁਣੋ';

  @override
  String get pnCityHint => 'ਅਸੀਂ ਪਹਿਲਾਂ ਤੁਹਾਡੇ ਨੇੜੇ ਦੀਆਂ ਨੌਕਰੀਆਂ ਅਤੇ ਇਸ਼ਤਿਹਾਰ ਦਿਖਾਉਂਦੇ ਹਾਂ।';

  @override
  String get pnHeadline => 'ਹੈੱਡਲਾਈਨ ਜੋੜੋ';

  @override
  String get pnHeadlineHint => 'ਇੱਕ ਲਾਈਨ, ਜਿਵੇਂ \"ਡਰਾਈਵਰ, 5 ਸਾਲ\"।';

  @override
  String get pnAbout => 'ਆਪਣੇ ਬਾਰੇ ਕੁਝ ਲਾਈਨਾਂ ਲਿਖੋ';

  @override
  String get pnAboutHint => 'ਤੁਹਾਡਾ ਕੰਮ, ਹੁਨਰ ਜਾਂ ਤੁਸੀਂ ਕੀ ਵੇਚਦੇ ਹੋ।';

  @override
  String get pnEmail => 'ਆਪਣੀ ਈਮੇਲ ਵੈਰੀਫ਼ਾਈ ਕਰੋ';

  @override
  String get pnEmailHint => 'ਅੱਪਡੇਟ ਲਈ ਅਤੇ ਅਕਾਊਂਟ ਵਾਪਸ ਲੈਣ ਲਈ।';

  @override
  String get pnPassword => 'ਪਾਸਵਰਡ ਬਣਾਓ';

  @override
  String get pnPasswordHint => 'ਕੋਡ ਦੀ ਉਡੀਕ ਕੀਤੇ ਬਿਨਾਂ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get accTabShop => 'ਖ਼ਰਚੋ';

  @override
  String get shopTitle => 'ਆਪਣੇ ਕੌਇਨ ਖ਼ਰਚੋ';

  @override
  String get shopIntro => 'ਕੌਇਨਾਂ ਨਾਲ ਐਪ ਵਿੱਚ ਕੁਝ ਦਿਨਾਂ ਲਈ ਖ਼ਾਸ ਸਹੂਲਤਾਂ ਮਿਲਦੀਆਂ ਹਨ। ਇਹਨਾਂ ਦੀ ਕੋਈ ਪੈਸੇ ਵਾਲੀ ਕੀਮਤ ਨਹੀਂ ਹੈ।';

  @override
  String shopBalance(String coins) {
    return 'ਤੁਹਾਡੇ ਕੋਲ $coins ਕੌਇਨ ਹਨ';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ਦਿਨ', one: '$days ਦਿਨ', zero: '$days ਦਿਨ');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price ਕੌਇਨ';
  }

  @override
  String shopUse(String price) {
    return '$price ਕੌਇਨ ਲਗਾਓ';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: '$coins ਕੌਇਨ ਹੋਰ ਚਾਹੀਦੇ ਹਨ',
      one: '$coins ਕੌਇਨ ਹੋਰ ਚਾਹੀਦਾ ਹੈ',
      zero: '$coins ਕੌਇਨ ਹੋਰ ਚਾਹੀਦੇ ਹਨ',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'ਹਾਲੇ ਦੁਕਾਨ ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get shopEmptyBody => 'ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਦੇਖੋ।';

  @override
  String get shopOnNow => 'ਹੁਣ ਚਾਲੂ';

  @override
  String shopAdFreeUntil(String date) {
    return '$date ਤੱਕ ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'ਬੂਸਟ: $title, $date ਤੱਕ';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price ਕੌਇਨ ਖ਼ਰਚਣੇ ਹਨ?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$name, $days ਲਈ।';
  }

  @override
  String shopConfirmAd(String title) {
    return 'ਇਸ਼ਤਿਹਾਰ: $title';
  }

  @override
  String get shopConfirmNote => 'ਖ਼ਰਚੇ ਕੌਇਨ ਵਾਪਸ ਨਹੀਂ ਮਿਲਦੇ।';

  @override
  String get shopSpend => 'ਕੌਇਨ ਖ਼ਰਚੋ';

  @override
  String shopDoneBoost(String date) {
    return 'ਤੁਹਾਡਾ ਇਸ਼ਤਿਹਾਰ $date ਤੱਕ ਬੂਸਟ ਹੈ।';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date ਤੱਕ ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ ਦਿਸੇਗਾ।';
  }

  @override
  String get shopPickAd => 'ਬੂਸਟ ਲਈ ਇਸ਼ਤਿਹਾਰ ਚੁਣੋ';

  @override
  String get shopNoLiveAds => 'ਕੋਈ ਚਾਲੂ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ';

  @override
  String get shopNoLiveAdsBody => 'ਸਿਰਫ਼ ਚਾਲੂ ਇਸ਼ਤਿਹਾਰ ਹੀ ਬੂਸਟ ਹੋ ਸਕਦਾ ਹੈ। ਪਹਿਲਾਂ ਇੱਕ ਪੋਸਟ ਕਰੋ।';

  @override
  String shopBoosting(String title) {
    return 'ਬੂਸਟ ਹੋਵੇਗਾ: $title';
  }

  @override
  String get shopPickAnother => 'ਕੋਈ ਹੋਰ ਚੁਣੋ';

  @override
  String get adsBoost => 'ਬੂਸਟ ਕਰੋ';

  @override
  String adsBoostedUntil(String date) {
    return '$date ਤੱਕ ਬੂਸਟ';
  }

  @override
  String get adsFeatured => 'ਫੀਚਰਡ';

  @override
  String accSpentAgo(String ago) {
    return 'ਦੁਕਾਨ ਵਿੱਚ ਖ਼ਰਚੇ · $ago';
  }

  @override
  String get alertsJobTitle => 'ਜੌਬ ਅਲਰਟ';

  @override
  String get alertsAdTitle => 'ਸੇਵ ਕੀਤੀਆਂ ਖੋਜਾਂ';

  @override
  String get alertsCreate => 'ਅਲਰਟ ਬਣਾਓ';

  @override
  String get alertsSaveSearch => 'ਖੋਜ ਸੇਵ ਕਰੋ';

  @override
  String get alertsCreateJobTitle => 'ਜੌਬ ਅਲਰਟ ਬਣਾਓ';

  @override
  String get alertsSaveSearchTitle => 'ਇਹ ਖੋਜ ਸੇਵ ਕਰੋ';

  @override
  String get alertsJobHint => 'ਇਹਨਾਂ ਫ਼ਿਲਟਰਾਂ ਨਾਲ ਮਿਲਦੀਆਂ ਨਵੀਆਂ ਨੌਕਰੀਆਂ ਆਉਣ ’ਤੇ ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸਾਂਗੇ।';

  @override
  String get alertsAdHint => 'ਇਸ ਖੋਜ ਨਾਲ ਮਿਲਦੇ ਨਵੇਂ ਇਸ਼ਤਿਹਾਰ ਆਉਣ ’ਤੇ ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸਾਂਗੇ।';

  @override
  String get alertsNameLabel => 'ਨਾਮ';

  @override
  String get alertsNameField => 'ਨਾਮ';

  @override
  String get alertsHowOftenLabel => 'ਕਿੰਨੀ ਵਾਰ';

  @override
  String get alertsJobCreated => 'ਜੌਬ ਅਲਰਟ ਬਣ ਗਿਆ';

  @override
  String get alertsSearchSaved => 'ਖੋਜ ਸੇਵ ਹੋ ਗਈ';

  @override
  String get alertsAllJobs => 'ਸਾਰੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String get alertsAllAds => 'ਸਾਰੇ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get alertsForSeekers => 'ਜੌਬ ਅਲਰਟ ਨੌਕਰੀ ਲੱਭਣ ਵਾਲਿਆਂ ਲਈ ਹਨ';

  @override
  String get alertsForSeekersBody => 'ਤੁਸੀਂ ਬਿਜ਼ਨਸ ਅਕਾਊਂਟ ਨਾਲ ਸਾਈਨ ਇਨ ਹੋ। ਜੌਬ ਅਲਰਟ ਲੈਣ ਲਈ ਨੌਕਰੀ ਲੱਭਣ ਵਾਲੇ ਅਕਾਊਂਟ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get alertsJobEmpty => 'ਹਾਲੇ ਕੋਈ ਜੌਬ ਅਲਰਟ ਨਹੀਂ';

  @override
  String get alertsJobEmptyBody => 'ਨੌਕਰੀਆਂ ਖੋਜੋ, ਫਿਰ “ਅਲਰਟ ਬਣਾਓ” ਦਬਾਓ। ਨਵੀਆਂ ਨੌਕਰੀਆਂ ਮਿਲਣ ’ਤੇ ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸਾਂਗੇ।';

  @override
  String get alertsAdEmpty => 'ਕੋਈ ਸੇਵ ਕੀਤੀ ਖੋਜ ਨਹੀਂ';

  @override
  String get alertsAdEmptyBody => 'ਇਸ਼ਤਿਹਾਰ ਖੋਜੋ, ਫਿਰ “ਖੋਜ ਸੇਵ ਕਰੋ” ਦਬਾਓ। ਕੁਝ ਨਵਾਂ ਮਿਲਣ ’ਤੇ ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸਾਂਗੇ।';

  @override
  String get alertsSearchAds => 'ਇਸ਼ਤਿਹਾਰ ਖੋਜੋ';

  @override
  String alertsLastSent(String date) {
    return 'ਆਖ਼ਰੀ ਅਲਰਟ $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date ਨੂੰ ਸੇਵ ਕੀਤੀ';
  }

  @override
  String alertsOnFor(String name) {
    return '$name ਦੇ ਅਲਰਟ';
  }

  @override
  String alertsDelete(String name) {
    return '$name ਮਿਟਾਓ';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” ਮਿਟਾਉਣਾ ਹੈ?';
  }

  @override
  String get alertsDeleteBody => 'ਇਸਦੇ ਅਲਰਟ ਆਉਣੇ ਬੰਦ ਹੋ ਜਾਣਗੇ।';

  @override
  String get alertsDeleted => 'ਮਿਟਾ ਦਿੱਤਾ';

  @override
  String get alertsJobMatches => 'ਮਿਲਦੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String get alertsAdMatches => 'ਮਿਲਦੇ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get alertsNoMatches => 'ਹਾਲੇ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get alertsNoMatchesBody => 'ਕੁਝ ਨਵਾਂ ਆਉਣ ’ਤੇ ਅਸੀਂ ਤੁਹਾਨੂੰ ਦੱਸਾਂਗੇ।';

  @override
  String get jobsNeverPay => 'ਨੌਕਰੀ ਲਈ ਕਦੇ ਪੈਸੇ ਨਾ ਦਿਓ। ਅਸਲੀ ਮਾਲਕ ਫ਼ੀਸ, ਡਿਪਾਜ਼ਿਟ ਜਾਂ ਵਰਦੀ ਦੇ ਪੈਸੇ ਨਹੀਂ ਮੰਗਦੇ।';

  @override
  String get gamesEarnTitle => 'ਖੇਡੋ ਅਤੇ ਕੌਇਨ ਕਮਾਓ';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'ਹਰ ਪੂਰੀ ਕੀਤੀ ਗੇਮ ’ਤੇ +$coins ਕੌਇਨ (ਦਿਨ ਵਿੱਚ $cap ਗੇਮਾਂ ਤੱਕ)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'ਨਵਾਂ ਲੈਵਲ ਜਾਂ ਅੱਜ ਦਾ ਚੈਲੇਂਜ ਪੂਰਾ ਕਰਨ ’ਤੇ +$coins ਕੌਇਨ';
  }

  @override
  String get gamesEarnBadge => 'ਬੈਜ ਜਿੱਤਣ ’ਤੇ ਵਾਧੂ ਕੌਇਨ';

  @override
  String get gamesEarnSpend => 'ਕੌਇਨ ਪੈਸੇ ਨਹੀਂ ਹਨ। ਇਹਨਾਂ ਨੂੰ ਐਪ ਵਿੱਚ ਇਸ਼ਤਿਹਾਰ-ਮੁਕਤ ਸਮੇਂ ਅਤੇ ਆਪਣੇ ਇਸ਼ਤਿਹਾਰ ਬੂਸਟ ਕਰਨ ਲਈ ਵਰਤੋ।';

  @override
  String get gamesEarnShop => 'ਕੌਇਨਾਂ ਨਾਲ ਕੀ ਮਿਲਦਾ ਹੈ';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins ਕੌਇਨ';
  }

  @override
  String get toolsBreakTitle => 'ਥੋੜ੍ਹਾ ਬ੍ਰੇਕ ਲਓ: ਇੱਕ ਗੇਮ ਖੇਡੋ';

  @override
  String get toolsBreakTitleEarn => 'ਥੋੜ੍ਹਾ ਬ੍ਰੇਕ ਲਓ: ਗੇਮ ਖੇਡੋ ਅਤੇ ਕੌਇਨ ਕਮਾਓ';

  @override
  String get toolsBreakBody => 'ਛੋਟੀਆਂ ਸ਼ਬਦ, ਯਾਦਦਾਸ਼ਤ ਅਤੇ ਦਿਮਾਗੀ ਗੇਮਾਂ।';

  @override
  String get bannerAdLabel => 'ਇਸ਼ਤਿਹਾਰ';

  @override
  String get accountVerification => 'ਪੁਸ਼ਟੀ';

  @override
  String get accountReviews => 'ਰਿਵਿਊ';

  @override
  String get accountFeedback => 'ਫੀਡਬੈਕ ਭੇਜੋ';

  @override
  String get verifyIntro => 'ਸਾਡੀ ਟੀਮ ਤੁਹਾਡਾ ਦਸਤਾਵੇਜ਼ ਜਾਂਚ ਕੇ ਪੁਸ਼ਟੀ ਦਾ ਨਿਸ਼ਾਨ ਲਗਾਉਂਦੀ ਹੈ।';

  @override
  String get verifyNoneTitle => 'ਤੁਹਾਡੇ ਖਾਤੇ ਲਈ ਹਾਲੇ ਕੋਈ ਜਾਂਚ ਨਹੀਂ ਹੈ';

  @override
  String get verifyNoneText => 'ਪਹਿਲਾਂ ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਜਾਂ ਲੋਕਲ ਜੌਬ ਪੋਸਟ ਕਰੋ। ਫਿਰ ਤੁਸੀਂ ਇੱਥੇ ਪਛਾਣ ਦੀ ਜਾਂਚ ਮੰਗ ਸਕਦੇ ਹੋ।';

  @override
  String get verifyCompanyFirst => 'ਪਹਿਲਾਂ ਆਪਣੀ ਕੰਪਨੀ ਬਣਾਓ। ਫਿਰ ਤੁਸੀਂ ਉਸਦੇ ਕਾਗਜ਼ ਇੱਥੇ ਭੇਜ ਸਕਦੇ ਹੋ।';

  @override
  String get verifyCreateCompany => 'ਕੰਪਨੀ ਬਣਾਓ';

  @override
  String get verifyIdentityHint => 'ਤੁਹਾਡੇ ਇਸ਼ਤਿਹਾਰਾਂ ਅਤੇ ਲੋਕਲ ਜੌਬਾਂ ਉੱਤੇ ਤੁਹਾਡੇ ਨਾਮ ਨਾਲ ਨਿਸ਼ਾਨ ਦਿਸਦਾ ਹੈ।';

  @override
  String verifyCompanyHint(String name) {
    return '$name ਲਈ ਪੁਸ਼ਟੀ ਦਾ ਨਿਸ਼ਾਨ ਦਿਸਦਾ ਹੈ।';
  }

  @override
  String get verifySend => 'ਦਸਤਾਵੇਜ਼ ਭੇਜੋ';

  @override
  String get verifyAgain => 'ਦੁਬਾਰਾ ਭੇਜੋ';

  @override
  String get verifyWithdraw => 'ਵਾਪਸ ਲਓ';

  @override
  String get verifyWithdrawQ => 'ਇਹ ਬੇਨਤੀ ਵਾਪਸ ਲੈਣੀ ਹੈ?';

  @override
  String get verifyWithdrawText => 'ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਹੁਣੇ ਮਿਟਾ ਦਿੱਤੇ ਜਾਣਗੇ। ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਭੇਜ ਸਕਦੇ ਹੋ।';

  @override
  String verifyNumberEnd(String end) {
    return 'ਨੰਬਰ ਦੇ ਅੰਤ ਵਿੱਚ $end';
  }

  @override
  String get verifyDocType => 'ਕਿਹੜਾ ਦਸਤਾਵੇਜ਼?';

  @override
  String get verifyNumber => 'ਦਸਤਾਵੇਜ਼ ਉੱਤੇ ਲਿਖਿਆ ਨੰਬਰ';

  @override
  String get verifyFiles => 'ਦਸਤਾਵੇਜ਼ ਦੀ ਫੋਟੋ ਜਾਂ PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, ਹਰ ਫਾਈਲ $mb MB ਤੱਕ';
  }

  @override
  String get verifyAdd => 'ਫਾਈਲ ਜੋੜੋ';

  @override
  String get verifyUploading => 'ਅਪਲੋਡ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String verifyRemove(String name) {
    return '$name ਹਟਾਓ';
  }

  @override
  String get verifyNoAadhaar => 'ਆਪਣਾ ਆਧਾਰ ਕਾਰਡ ਨਾ ਭੇਜੋ। ਅਸੀਂ ਉਸਨੂੰ ਮਨਜ਼ੂਰ ਨਹੀਂ ਕਰਦੇ।';

  @override
  String get verifyPrivate => 'ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਸਿਰਫ਼ ਸਾਡੀ ਜਾਂਚ ਟੀਮ, ਸਿਰਫ਼ ਇਸ ਜਾਂਚ ਲਈ ਖੋਲ੍ਹ ਸਕਦੀ ਹੈ, ਅਤੇ ਹਰ ਵਾਰ ਖੋਲ੍ਹਣਾ ਦਰਜ ਹੁੰਦਾ ਹੈ।';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਜਵਾਬ ਤੋਂ $n ਦਿਨ ਬਾਅਦ ਅਸੀਂ ਉਹਨਾਂ ਨੂੰ ਮਿਟਾ ਦਿੰਦੇ ਹਾਂ ਅਤੇ ਨੰਬਰ ਦੇ ਸਿਰਫ਼ ਆਖਰੀ ਅੱਖਰ ਰੱਖਦੇ ਹਾਂ।',
      one: 'ਜਵਾਬ ਤੋਂ $n ਦਿਨ ਬਾਅਦ ਅਸੀਂ ਉਹਨਾਂ ਨੂੰ ਮਿਟਾ ਦਿੰਦੇ ਹਾਂ ਅਤੇ ਨੰਬਰ ਦੇ ਸਿਰਫ਼ ਆਖਰੀ ਅੱਖਰ ਰੱਖਦੇ ਹਾਂ।',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'ਮੈਂ ਸਹਿਮਤ ਹਾਂ ਕਿ $site ਮੇਰੀ ਜਾਣਕਾਰੀ ਜਾਂਚਣ ਲਈ ਇਹ ਦਸਤਾਵੇਜ਼ ਵਰਤੇ।';
  }

  @override
  String get verifySubmit => 'ਜਾਂਚ ਲਈ ਭੇਜੋ';

  @override
  String get verifySent => 'ਭੇਜ ਦਿੱਤਾ। ਸਾਡਾ ਜਵਾਬ ਤੁਹਾਨੂੰ ਸੂਚਨਾਵਾਂ ਵਿੱਚ ਮਿਲੇਗਾ।';

  @override
  String get verifyBadge => 'ਪਛਾਣ ਵੈਰੀਫ਼ਾਈਡ';

  @override
  String reviewScore(int n) {
    return '5 ਵਿੱਚੋਂ $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ਰਿਵਿਊ', one: '$n ਰਿਵਿਊ');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'ਹੋਰ ਰਿਵਿਊ ਆਉਣ ਤੇ ਔਸਤ ਦਿਸੇਗੀ।';

  @override
  String get reviewNone => 'ਹਾਲੇ ਕੋਈ ਰਿਵਿਊ ਨਹੀਂ';

  @override
  String get reviewWrite => 'ਰਿਵਿਊ ਲਿਖੋ';

  @override
  String get reviewEdit => 'ਆਪਣਾ ਰਿਵਿਊ ਬਦਲੋ';

  @override
  String get reviewDelete => 'ਰਿਵਿਊ ਮਿਟਾਓ';

  @override
  String get reviewDeleteQ => 'ਇਹ ਰਿਵਿਊ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get reviewDeleteText => 'ਇਹ ਉਸ ਪੰਨੇ ਤੋਂ ਵੀ ਹਟ ਜਾਵੇਗਾ ਜਿੱਥੇ ਲੋਕ ਇਸਨੂੰ ਪੜ੍ਹਦੇ ਹਨ।';

  @override
  String get reviewStars => 'ਤੁਹਾਡੀ ਰੇਟਿੰਗ';

  @override
  String get reviewHeading => 'ਸਿਰਲੇਖ';

  @override
  String get reviewText => 'ਤੁਹਾਡਾ ਰਿਵਿਊ';

  @override
  String get reviewHintCompany => 'ਉੱਥੇ ਅਰਜ਼ੀ ਦੇਣਾ ਜਾਂ ਕੰਮ ਕਰਨਾ ਕਿਹੋ ਜਿਹਾ ਰਿਹਾ? ਨਾਮ ਅਤੇ ਫ਼ੋਨ ਨੰਬਰ ਨਾ ਲਿਖੋ।';

  @override
  String get reviewHintSeller => 'ਕੀ ਚੀਜ਼ ਦੱਸੇ ਮੁਤਾਬਕ ਸੀ ਅਤੇ ਸੌਦਾ ਠੀਕ ਰਿਹਾ? ਫ਼ੋਨ ਨੰਬਰ ਨਾ ਲਿਖੋ।';

  @override
  String get reviewRelation => 'ਤੁਸੀਂ ਇਸ ਕੰਪਨੀ ਨੂੰ ਕਿਵੇਂ ਜਾਣਦੇ ਹੋ?';

  @override
  String get reviewSend => 'ਰਿਵਿਊ ਭੇਜੋ';

  @override
  String get reviewSentCheck => 'ਧੰਨਵਾਦ। ਦਿਖਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਸਾਡੀ ਟੀਮ ਇਸਨੂੰ ਪੜ੍ਹਦੀ ਹੈ।';

  @override
  String get reviewSentLive => 'ਧੰਨਵਾਦ। ਤੁਹਾਡਾ ਰਿਵਿਊ ਹੁਣ ਦਿਸ ਰਿਹਾ ਹੈ।';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਤੁਸੀਂ ਇਸਨੂੰ $n ਦਿਨ ਤੱਕ ਬਦਲ ਸਕਦੇ ਹੋ।',
      one: 'ਤੁਸੀਂ ਇਸਨੂੰ $n ਦਿਨ ਤੱਕ ਬਦਲ ਸਕਦੇ ਹੋ।',
    );
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'ਤੁਹਾਡਾ ਨਾਮ ਨਹੀਂ ਦਿਖਾਇਆ ਜਾਂਦਾ।';

  @override
  String get reviewShortName => 'ਸਿਰਫ਼ ਤੁਹਾਡਾ ਪਹਿਲਾ ਨਾਮ ਅਤੇ ਇੱਕ ਅੱਖਰ ਦਿਸਦਾ ਹੈ।';

  @override
  String get reviewAnswerCompany => 'ਕੰਪਨੀ ਦਾ ਜਵਾਬ';

  @override
  String get reviewAnswerSeller => 'ਵੇਚਣ ਵਾਲੇ ਦਾ ਜਵਾਬ';

  @override
  String get reviewAnswer => 'ਜਵਾਬ ਦਿਓ';

  @override
  String get reviewYourAnswer => 'ਤੁਹਾਡਾ ਜਵਾਬ';

  @override
  String get reviewAnswerHint => 'ਤੁਸੀਂ ਇੱਕ ਵਾਰ ਜਵਾਬ ਦੇ ਸਕਦੇ ਹੋ। ਦਿਖਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਸਾਡੀ ਟੀਮ ਪੜ੍ਹਦੀ ਹੈ।';

  @override
  String get reviewReport => 'ਸ਼ਿਕਾਇਤ ਕਰੋ';

  @override
  String get reviewReportTitle => 'ਇਸ ਰਿਵਿਊ ਵਿੱਚ ਕੀ ਗਲਤ ਹੈ?';

  @override
  String get reviewNote => 'ਹੋਰ ਦੱਸੋ';

  @override
  String get reviewReported => 'ਧੰਨਵਾਦ। ਸਾਡੀ ਟੀਮ ਇਸਨੂੰ ਦੇਖੇਗੀ।';

  @override
  String get reviewWhoCompany => 'ਇਸ ਕੰਪਨੀ ਵਿੱਚ ਅਰਜ਼ੀ ਦੇਣ ਵਾਲੇ ਲੋਕ ਰਿਵਿਊ ਲਿਖ ਸਕਦੇ ਹਨ।';

  @override
  String get reviewWhoSeller => 'ਵੇਚਣ ਵਾਲੇ ਵੱਲੋਂ ਪੱਕੇ ਕੀਤੇ ਖ਼ਰੀਦਦਾਰ ਰਿਵਿਊ ਲਿਖ ਸਕਦੇ ਹਨ।';

  @override
  String get reviewIntro => 'ਤੁਹਾਡੇ ਲਿਖੇ ਰਿਵਿਊ, ਅਤੇ ਤੁਹਾਡੇ ਜਾਂ ਤੁਹਾਡੀ ਕੰਪਨੀ ਬਾਰੇ ਰਿਵਿਊ।';

  @override
  String get reviewToWrite => 'ਸੌਦਾ ਕਿਹੋ ਜਿਹਾ ਰਿਹਾ?';

  @override
  String reviewBought(String title) {
    return 'ਤੁਸੀਂ $title ਖਰੀਦਿਆ';
  }

  @override
  String get reviewWritten => 'ਤੁਹਾਡੇ ਲਿਖੇ ਰਿਵਿਊ';

  @override
  String get reviewReceived => 'ਤੁਹਾਡੇ ਬਾਰੇ ਰਿਵਿਊ';

  @override
  String get reviewWrittenNone => 'ਕਿਸੇ ਕੰਪਨੀ ਦੀ ਨੌਕਰੀ ਲਈ ਅਰਜ਼ੀ ਤੋਂ ਬਾਅਦ ਉਸਦਾ, ਅਤੇ ਸੌਦੇ ਤੋਂ ਬਾਅਦ ਵੇਚਣ ਵਾਲੇ ਦਾ ਰਿਵਿਊ ਲਿਖ ਸਕਦੇ ਹੋ।';

  @override
  String get reviewReceivedNone => 'ਤੁਹਾਡੇ ਜਾਂ ਤੁਹਾਡੀ ਕੰਪਨੀ ਬਾਰੇ ਮਨਜ਼ੂਰ ਰਿਵਿਊ ਇੱਥੇ ਦਿਸਣਗੇ।';

  @override
  String get reviewMore => 'ਹੋਰ ਰਿਵਿਊ';

  @override
  String get feedbackIntro => 'ਦੱਸੋ ਕੀ ਚੰਗਾ ਹੈ ਅਤੇ ਕੀ ਨਹੀਂ। ਇਸਨੂੰ ਸਿਰਫ਼ ਸਾਡੀ ਟੀਮ ਪੜ੍ਹਦੀ ਹੈ।';

  @override
  String feedbackStars(String site) {
    return 'ਤੁਹਾਨੂੰ $site ਕਿਹੋ ਜਿਹਾ ਲੱਗਦਾ ਹੈ?';
  }

  @override
  String get feedbackText => 'ਤੁਹਾਡੀ ਗੱਲ';

  @override
  String get feedbackThanks => 'ਧੰਨਵਾਦ। ਸਾਡੀ ਟੀਮ ਹਰ ਸੁਨੇਹਾ ਪੜ੍ਹਦੀ ਹੈ।';

  @override
  String get soldWho => 'ਇਸਨੂੰ ਕਿਸਨੇ ਖਰੀਦਿਆ? ਫਿਰ ਉਹ ਸੌਦੇ ਦਾ ਰਿਵਿਊ ਲਿਖ ਸਕਣਗੇ।';

  @override
  String get soldSkip => 'ਮੈਂ ਨਹੀਂ ਦੱਸਣਾ ਚਾਹੁੰਦਾ';

  @override
  String get valAadhaar => 'ਇਹ ਆਧਾਰ ਨੰਬਰ ਲੱਗਦਾ ਹੈ। ਅਸੀਂ ਆਧਾਰ ਮਨਜ਼ੂਰ ਨਹੀਂ ਕਰਦੇ। ਕੋਈ ਹੋਰ ਦਸਤਾਵੇਜ਼ ਦਿਓ।';

  @override
  String get valDocNumber => 'ਨੰਬਰ ਉਵੇਂ ਹੀ ਲਿਖੋ ਜਿਵੇਂ ਦਸਤਾਵੇਜ਼ ਉੱਤੇ ਹੈ।';

  @override
  String get valDocType => 'ਉਹ ਦਸਤਾਵੇਜ਼ ਚੁਣੋ ਜੋ ਤੁਸੀਂ ਭੇਜ ਰਹੇ ਹੋ।';

  @override
  String get valDocFiles => 'ਦਸਤਾਵੇਜ਼ ਦੀ ਫੋਟੋ ਜਾਂ PDF ਜੋੜੋ।';

  @override
  String get valDocConsent => 'ਪਹਿਲਾਂ ਜਾਂਚ ਲਈ ਸਹਿਮਤੀ ਦਿਓ।';

  @override
  String get valStars => '1 ਤੋਂ 5 ਸਟਾਰ ਚੁਣੋ।';

  @override
  String get valRelation => 'ਚੁਣੋ ਕਿ ਤੁਸੀਂ ਇਸ ਕੰਪਨੀ ਨੂੰ ਕਿਵੇਂ ਜਾਣਦੇ ਹੋ।';

  @override
  String get valReviewReason => 'ਕਾਰਨ ਚੁਣੋ।';

  @override
  String get valReviewWrong => 'ਦੱਸੋ ਕੀ ਗਲਤ ਹੈ।';

  @override
  String valTooShort(int n) {
    return 'ਘੱਟੋ-ਘੱਟ $n ਅੱਖਰ ਲਿਖੋ।';
  }

  @override
  String get accountLimits => 'ਖਾਤੇ ਉੱਤੇ ਰੋਕ';

  @override
  String get limitsIntro => 'ਸਾਡੀ ਟੀਮ ਨੇ ਤੁਹਾਡੇ ਖਾਤੇ ਉੱਤੇ ਕੀ ਰੋਕਿਆ ਹੈ, ਕਿਉਂ, ਅਤੇ ਕਦੋਂ ਤੱਕ।';

  @override
  String get limitsNone => 'ਕੋਈ ਰੋਕ ਨਹੀਂ';

  @override
  String get limitsNoneText => 'ਤੁਸੀਂ ਪਹਿਲਾਂ ਵਾਂਗ ਪੋਸਟ, ਮੈਸੇਜ ਅਤੇ ਅਰਜ਼ੀ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get limitsPaused => 'ਰੋਕਿਆ ਗਿਆ';

  @override
  String limitsUntil(String date) {
    return '$date ਤੱਕ';
  }

  @override
  String get limitsUntilLifted => 'ਜਦੋਂ ਤੱਕ ਸਾਡੀ ਟੀਮ ਨਾ ਹਟਾਏ';

  @override
  String limitsEndedOn(String date) {
    return '$date ਨੂੰ ਖਤਮ';
  }

  @override
  String get limitsWhy => 'ਕਾਰਨ';

  @override
  String get limitsTeam => 'ਸਾਡੀ ਟੀਮ ਵੱਲੋਂ';

  @override
  String get limitsAppealTitle => 'ਅਪੀਲ ਕਰੋ';

  @override
  String get limitsAppealHint => 'ਹਰ ਰੋਕ ਉੱਤੇ ਇੱਕ ਵਾਰ ਅਪੀਲ ਕਰ ਸਕਦੇ ਹੋ। ਆਪਣੇ ਸ਼ਬਦਾਂ ਵਿੱਚ ਦੱਸੋ ਕਿ ਕੀ ਹੋਇਆ ਸੀ।';

  @override
  String get limitsAppealLabel => 'ਤੁਹਾਡੀ ਅਪੀਲ';

  @override
  String get limitsSend => 'ਅਪੀਲ ਭੇਜੋ';

  @override
  String get limitsSent => 'ਅਪੀਲ ਭੇਜ ਦਿੱਤੀ ਗਈ। ਸਾਡੀ ਟੀਮ ਪੜ੍ਹ ਕੇ ਇੱਥੇ ਹੀ ਜਵਾਬ ਦੇਵੇਗੀ।';

  @override
  String get limitsAnswer => 'ਸਾਡਾ ਜਵਾਬ';

  @override
  String get limitsBanner => 'ਤੁਹਾਡੇ ਖਾਤੇ ਉੱਤੇ ਕੁਝ ਚੀਜ਼ਾਂ ਰੋਕੀਆਂ ਗਈਆਂ ਹਨ।';

  @override
  String get limitsBannerLink => 'ਕਾਰਨ ਵੇਖੋ ਅਤੇ ਅਪੀਲ ਕਰੋ';

  @override
  String get coursesTitle => 'ਇਹ ਹੁਨਰ ਸਿੱਖੋ';

  @override
  String get coursesAll => 'ਸਾਰੇ ਕੋਰਸ';

  @override
  String get coursesOpen => 'ਕੋਰਸ ਦੇਖੋ';

  @override
  String get coursesFree => 'ਮੁਫ਼ਤ';

  @override
  String get coursesPaidLink => 'ਪੇਡ ਲਿੰਕ: ਤੁਹਾਡੇ ਜੁੜਨ ’ਤੇ ਸਾਨੂੰ ਕਮਾਈ ਹੋ ਸਕਦੀ ਹੈ';

  @override
  String gateMore(String count) {
    return '$count ਹੋਰ';
  }

  @override
  String get festivalSee => 'ਪੂਰੀ ਜਾਣਕਾਰੀ ਵੇਖੋ';

  @override
  String festivalCoins(String times) {
    return 'ਹੁਣ ਚੈੱਕ-ਇਨ ਅਤੇ ਗੇਮਾਂ \'ਤੇ $times ਗੁਣਾ ਕੌਇਨ ਮਿਲ ਰਹੇ ਹਨ।';
  }

  @override
  String moveTitle(String city) {
    return '$city ਜਾ ਰਹੇ ਹੋ?';
  }

  @override
  String get moveBody => 'ਉੱਥੋਂ ਦੇ ਚਾਲੂ ਇਸ਼ਤਿਹਾਰ, ਜੋ ਵਸਣ ਵਿੱਚ ਕੰਮ ਆਉਣਗੇ।';

  @override
  String get moveRooms => 'ਕਮਰੇ ਅਤੇ ਘਰ';

  @override
  String get moveBikes => 'ਬਾਈਕ';

  @override
  String get moveFurniture => 'ਫ਼ਰਨੀਚਰ';

  @override
  String get ljWorkAgree => 'ਇੱਕ ਦਿਨ ਤੈਅ ਕਰੋ';

  @override
  String get ljWorkAgreeHint => 'ਇਹ ਉਦੋਂ ਹੀ ਕਰੋ ਜਦੋਂ ਤੁਸੀਂ ਦੋਵੇਂ ਰਾਜ਼ੀ ਹੋਵੋ। ਉਸ ਦਿਨ ਤੋਂ ਬਾਅਦ ਤੁਸੀਂ ਦੋਵੇਂ ਦੱਸ ਸਕਦੇ ਹੋ ਕਿ ਕੰਮ ਕਿਵੇਂ ਰਿਹਾ।';

  @override
  String get ljWorkDay => 'ਕੰਮ ਦਾ ਦਿਨ';

  @override
  String get ljWorkSaveDay => 'ਦਿਨ ਸੇਵ ਕਰੋ';

  @override
  String ljWorkAgreed(String date) {
    return 'ਤੈਅ ਦਿਨ: $date';
  }

  @override
  String get ljWorkHow => 'ਕਿਵੇਂ ਰਿਹਾ?';

  @override
  String get ljWorkCame => 'ਕੰਮ ਹੋਇਆ';

  @override
  String get ljWorkNoShow => 'ਦੂਜਾ ਵਿਅਕਤੀ ਨਹੀਂ ਆਇਆ';

  @override
  String get ljWorkNotPaid => 'ਮੈਨੂੰ ਪੈਸੇ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get ljWorkNote => 'ਕੀ ਹੋਇਆ? (ਵਿਕਲਪਿਕ)';

  @override
  String get ljWorkSend => 'ਭੇਜੋ';

  @override
  String ljWorkYouSaid(String what) {
    return 'ਤੁਸੀਂ ਕਿਹਾ: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name ਨੇ ਕਿਹਾ: $what';
  }

  @override
  String get ljWorkAboutCame => 'ਕੰਮ ਹੋਇਆ';

  @override
  String get ljWorkAboutNoShow => 'ਤੁਸੀਂ ਨਹੀਂ ਆਏ';

  @override
  String get ljWorkAboutNotPaid => 'ਉਨ੍ਹਾਂ ਨੂੰ ਪੈਸੇ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get ljWorkWrong => 'ਇਹ ਸਹੀ ਨਹੀਂ ਹੈ';

  @override
  String get ljWorkWrongLabel => 'ਅਸਲ ਵਿੱਚ ਕੀ ਹੋਇਆ?';

  @override
  String ljWorkWrongHint(String date) {
    return 'ਤੁਸੀਂ $date ਤੱਕ ਇੱਕ ਵਾਰ ਇਤਰਾਜ਼ ਕਰ ਸਕਦੇ ਹੋ। ਸਾਡੀ ਟੀਮ ਤੁਹਾਡੀ ਦੋਵਾਂ ਦੀ ਗੱਲ ਪੜ੍ਹਦੀ ਹੈ।';
  }

  @override
  String get ljWorkOpen => 'ਅਜੇ ਕੁਝ ਤੈਅ ਨਹੀਂ ਹੋਇਆ।';

  @override
  String get ljWorkObjected => 'ਸਾਡੀ ਟੀਮ ਇਸਨੂੰ ਦੇਖ ਰਹੀ ਹੈ।';

  @override
  String get ljWorkUpheld => 'ਸਾਡੀ ਟੀਮ ਨੇ ਇਹ ਸ਼ਿਕਾਇਤ ਸਹੀ ਮੰਨੀ।';

  @override
  String get ljWorkOverturned => 'ਸਾਡੀ ਟੀਮ ਨੇ ਇਹ ਸ਼ਿਕਾਇਤ ਨਹੀਂ ਮੰਨੀ।';

  @override
  String ljWorkReason(String text) {
    return 'ਕਾਰਨ: $text';
  }

  @override
  String get adsMayBeGone => 'ਸ਼ਾਇਦ ਹੁਣ ਨਹੀਂ ਹੈ';

  @override
  String get adsMayBeGoneNote => 'ਮਾਲਕ ਨੇ ਕੁਝ ਸਮੇਂ ਤੋਂ ਜਵਾਬ ਨਹੀਂ ਦਿੱਤਾ। ਜਾਣ ਤੋਂ ਪਹਿਲਾਂ ਪੁੱਛ ਲਓ।';

  @override
  String get adsStillAsk => 'ਕੀ ਇਹ ਅਜੇ ਵੀ ਉਪਲਬਧ ਹੈ? ਲੋਕਾਂ ਨੇ ਤੁਹਾਨੂੰ ਲਿਖਿਆ ਪਰ ਜਵਾਬ ਨਹੀਂ ਮਿਲਿਆ।';

  @override
  String get adsStillYes => 'ਹਾਂ, ਅਜੇ ਵੀ ਉਪਲਬਧ ਹੈ';

  @override
  String get ljInterestedJobs => 'ਜਿਨ੍ਹਾਂ ਨੌਕਰੀਆਂ ਵਿੱਚ ਮੇਰੀ ਦਿਲਚਸਪੀ ਹੈ';

  @override
  String get ljInterestedJobsNone => 'ਤੁਸੀਂ ਹਾਲੇ ਤੱਕ ਦਿਲਚਸਪੀ ਨਹੀਂ ਦਿਖਾਈ';

  @override
  String get ljInterestedJobsHow => 'ਕਿਸੇ ਨੌਕਰੀ ’ਤੇ “ਮੈਨੂੰ ਦਿਲਚਸਪੀ ਹੈ” ਦਬਾਓ, ਪੋਸਟ ਕਰਨ ਵਾਲੇ ਨੂੰ ਤੁਹਾਡਾ ਨੰਬਰ ਮਿਲ ਜਾਵੇਗਾ। ਉਹ ਨੌਕਰੀਆਂ ਇੱਥੇ ਦਿਖਣਗੀਆਂ।';

  @override
  String get bannerSponsored => 'ਸਪਾਂਸਰਡ';

  @override
  String get plansTitle => 'ਤੁਹਾਡੇ ਪਲਾਨ';

  @override
  String plansUntil(String day) {
    return '$day ਤੱਕ';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start ਤੋਂ $end ਤੱਕ';
  }

  @override
  String plansCompany(String name) {
    return '$name ਲਈ';
  }

  @override
  String plansAds(int count) {
    return 'ਹਰ ਸੈਕਸ਼ਨ ਵਿੱਚ $count ਹੋਰ ਮੁਫ਼ਤ ਇਸ਼ਤਿਹਾਰ';
  }

  @override
  String plansLocalJobs(int count) {
    return '$count ਹੋਰ ਮੁਫ਼ਤ ਲੋਕਲ ਨੌਕਰੀਆਂ';
  }

  @override
  String plansJobsDay(int count) {
    return 'ਰੋਜ਼ $count ਹੋਰ ਨੌਕਰੀ ਪੋਸਟਾਂ';
  }

  @override
  String get plansNoAds => 'ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ ਦਿਖੇਗਾ';

  @override
  String get cpTitle => 'ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ';

  @override
  String get cpForSeekers => 'ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ ਨੌਕਰੀ ਲੱਭਣ ਵਾਲਿਆਂ ਲਈ ਹੈ';

  @override
  String get cpForSeekersBody => 'ਤੁਸੀਂ ਬਿਜ਼ਨਸ ਖਾਤੇ ਨਾਲ ਲੌਗ ਇਨ ਹੋ। ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ ਬਣਾਉਣ ਲਈ ਨੌਕਰੀ ਲੱਭਣ ਵਾਲੇ ਖਾਤੇ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String cpPercent(int percent) {
    return 'ਤੁਹਾਡੀ ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ $percent% ਪੂਰੀ ਹੈ';
  }

  @override
  String get cpCompleteBody => 'ਮਾਲਕਾਂ ਨੂੰ ਲੋੜੀਂਦੀ ਹਰ ਗੱਲ ਦਿਖਦੀ ਹੈ।';

  @override
  String get cpIncompleteBody => 'ਹੇਠਲੇ ਹਿੱਸੇ ਜੋੜੋ, ਤਾਂ ਜੋ ਮਾਲਕ ਤੁਹਾਨੂੰ ਵਧੀਆ ਸਮਝ ਸਕਣ।';

  @override
  String get cpCompleteProfile => 'ਪ੍ਰੋਫ਼ਾਈਲ ਪੂਰੀ ਕਰੋ';

  @override
  String get cpEditProfile => 'ਪ੍ਰੋਫ਼ਾਈਲ ਬਦਲੋ';

  @override
  String get cpFinish => 'ਆਪਣੀ ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ ਪੂਰੀ ਕਰੋ';

  @override
  String get cpStepResume => 'ਰਿਜ਼ਿਊਮੇ';

  @override
  String get cpStepSkills => 'ਹੁਨਰ';

  @override
  String get cpStepExperience => 'ਕੰਮ ਦਾ ਤਜਰਬਾ';

  @override
  String get cpStepEducation => 'ਪੜ੍ਹਾਈ';

  @override
  String get cpStepPreference => 'ਤੁਹਾਨੂੰ ਚਾਹੀਦੀ ਨੌਕਰੀ';

  @override
  String get cpStepSalary => 'ਉਮੀਦ ਕੀਤੀ ਤਨਖ਼ਾਹ';

  @override
  String get cpStepNotice => 'ਨੋਟਿਸ ਮਿਆਦ';

  @override
  String get cpSaved => 'ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get cpDeleted => 'ਹਟਾ ਦਿੱਤਾ';

  @override
  String cpDeleteQ(String name) {
    return '$name ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String get cpDeleteBody => 'ਇਹ ਤੁਹਾਡੀ ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ ਤੋਂ ਹਟ ਜਾਵੇਗਾ।';

  @override
  String cpListFull(int max) {
    return 'ਹੱਦ ਪੂਰੀ: ਇੱਥੇ $max ਤੱਕ ਰੱਖ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get cpResume => 'ਸੇਵ ਕੀਤਾ ਰਿਜ਼ਿਊਮੇ';

  @override
  String get cpResumeNone => 'ਅਜੇ ਕੋਈ ਰਿਜ਼ਿਊਮੇ ਸੇਵ ਨਹੀਂ। ਇੱਥੇ ਇੱਕ ਸੇਵ ਕਰੋ ਅਤੇ ਹਰ ਅਰਜ਼ੀ ਵਿੱਚ ਵਰਤੋ।';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types ਫ਼ਾਈਲ, $mb MB ਤੱਕ।';
  }

  @override
  String get cpUploadResume => 'ਰਿਜ਼ਿਊਮੇ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get cpResumeReplace => 'ਰਿਜ਼ਿਊਮੇ ਬਦਲੋ';

  @override
  String get cpResumeSaved => 'ਰਿਜ਼ਿਊਮੇ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get cpResumeDeleted => 'ਰਿਜ਼ਿਊਮੇ ਹਟਾ ਦਿੱਤਾ';

  @override
  String get cpResumeDeleteQ => 'ਸੇਵ ਕੀਤਾ ਰਿਜ਼ਿਊਮੇ ਹਟਾਉਣਾ ਹੈ?';

  @override
  String get cpResumeDeleteBody => 'ਜਿਨ੍ਹਾਂ ਮਾਲਕਾਂ ਨੂੰ ਤੁਸੀਂ ਅਰਜ਼ੀ ਭੇਜ ਚੁੱਕੇ ਹੋ, ਉਹ ਮਿਲੀ ਕਾਪੀ ਅਜੇ ਵੀ ਖੋਲ੍ਹ ਸਕਦੇ ਹਨ।';

  @override
  String get cpFilesOpenFailed => 'ਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕੀਆਂ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get cpSkills => 'ਹੁਨਰ';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max ਵਿੱਚੋਂ $count ਜੋੜੇ';
  }

  @override
  String get cpAddSkill => 'ਹੁਨਰ ਜੋੜੋ';

  @override
  String get cpSkillSearch => 'ਹੁਨਰ ਲਿਖੋ, ਜਿਵੇਂ Excel ਜਾਂ ਡਰਾਈਵਿੰਗ';

  @override
  String get cpSkillsFull => 'ਹੁਨਰਾਂ ਦੀ ਹੱਦ ਪੂਰੀ';

  @override
  String cpRemoveSkill(String name) {
    return '$name ਹਟਾਓ';
  }

  @override
  String get cpExperience => 'ਕੰਮ ਦਾ ਤਜਰਬਾ';

  @override
  String get cpFresher => 'ਮੈਂ ਫ੍ਰੈਸ਼ਰ ਹਾਂ';

  @override
  String get cpFresherHelp => 'ਅਜੇ ਕੰਮ ਦਾ ਤਜਰਬਾ ਨਹੀਂ। ਇਸਨੂੰ ਚਾਲੂ ਕਰੋ, ਮਾਲਕਾਂ ਨੂੰ ਪਤਾ ਲੱਗ ਜਾਵੇਗਾ।';

  @override
  String get cpAddExperience => 'ਕੰਮ ਦਾ ਤਜਰਬਾ ਜੋੜੋ';

  @override
  String get cpEditExperience => 'ਕੰਮ ਦਾ ਤਜਰਬਾ ਬਦਲੋ';

  @override
  String get cpJobTitle => 'ਅਹੁਦੇ ਦਾ ਨਾਂ';

  @override
  String get cpJobTitleHint => 'ਜਿਵੇਂ ਸੇਲਜ਼ ਐਗਜ਼ੀਕਿਊਟਿਵ';

  @override
  String get cpValJobTitle => 'ਅਹੁਦੇ ਦਾ ਨਾਂ';

  @override
  String get cpCompany => 'ਕੰਪਨੀ';

  @override
  String get cpValCompany => 'ਕੰਪਨੀ ਦਾ ਨਾਂ';

  @override
  String get cpStarted => 'ਸ਼ੁਰੂ ਕੀਤਾ';

  @override
  String get cpLeft => 'ਛੱਡਿਆ';

  @override
  String get cpMonth => 'ਮਹੀਨਾ';

  @override
  String get cpYear => 'ਸਾਲ';

  @override
  String get cpWorkHereNow => 'ਮੈਂ ਹੁਣ ਇੱਥੇ ਹੀ ਕੰਮ ਕਰਦਾ/ਕਰਦੀ ਹਾਂ';

  @override
  String get cpPresent => 'ਹੁਣ ਤੱਕ';

  @override
  String get cpWhatYouDid => 'ਉੱਥੇ ਤੁਸੀਂ ਕੀ ਕੰਮ ਕੀਤਾ';

  @override
  String get cpWhatYouDidHint => 'ਤੁਹਾਡਾ ਕੰਮ, ਟੂਲ ਅਤੇ ਨਤੀਜੇ';

  @override
  String get cpValWhatYouDid => 'ਕੰਮ ਦੀ ਜਾਣਕਾਰੀ';

  @override
  String get cpPickMonth => 'ਮਹੀਨਾ ਚੁਣੋ।';

  @override
  String get cpStartFuture => 'ਸ਼ੁਰੂਆਤ ਅੱਗੇ ਦੀ ਤਾਰੀਖ਼ ਨਹੀਂ ਹੋ ਸਕਦੀ।';

  @override
  String get cpEndMissing => 'ਛੱਡਣ ਦਾ ਮਹੀਨਾ ਚੁਣੋ, ਜਾਂ \"ਮੈਂ ਹੁਣ ਇੱਥੇ ਹੀ ਕੰਮ ਕਰਦਾ/ਕਰਦੀ ਹਾਂ\" ਚਾਲੂ ਕਰੋ।';

  @override
  String get cpEndBeforeStart => 'ਅੰਤ ਸ਼ੁਰੂਆਤ ਤੋਂ ਪਹਿਲਾਂ ਨਹੀਂ ਹੋ ਸਕਦਾ।';

  @override
  String get cpEndFuture => 'ਅੰਤ ਅੱਗੇ ਦੀ ਤਾਰੀਖ਼ ਨਹੀਂ ਹੋ ਸਕਦਾ।';

  @override
  String get cpEducation => 'ਪੜ੍ਹਾਈ';

  @override
  String get cpEducationNone => 'ਪਹਿਲਾਂ ਆਪਣੀ ਸਭ ਤੋਂ ਉੱਚੀ ਪੜ੍ਹਾਈ ਜੋੜੋ।';

  @override
  String get cpAddEducation => 'ਪੜ੍ਹਾਈ ਜੋੜੋ';

  @override
  String get cpEditEducation => 'ਪੜ੍ਹਾਈ ਬਦਲੋ';

  @override
  String get cpLevel => 'ਪੱਧਰ';

  @override
  String get cpPickLevel => 'ਆਪਣਾ ਪੱਧਰ ਚੁਣੋ।';

  @override
  String get cpCourse => 'ਕੋਰਸ ਜਾਂ ਡਿਗਰੀ';

  @override
  String get cpCourseHint => 'ਜਿਵੇਂ B.Com ਜਾਂ ITI ਇਲੈਕਟ੍ਰੀਸ਼ੀਅਨ';

  @override
  String get cpValCourse => 'ਕੋਰਸ ਜਾਂ ਡਿਗਰੀ';

  @override
  String get cpInstitution => 'ਸਕੂਲ ਜਾਂ ਕਾਲਜ';

  @override
  String get cpValInstitution => 'ਸਕੂਲ ਜਾਂ ਕਾਲਜ ਦਾ ਨਾਂ';

  @override
  String get cpEndYear => 'ਪੂਰਾ ਹੋਣ ਦਾ ਸਾਲ';

  @override
  String get cpEndYearHelp => 'ਅਜੇ ਪੜ੍ਹ ਰਹੇ ਹੋ ਤਾਂ ਖ਼ਾਲੀ ਛੱਡੋ।';

  @override
  String get cpYearBad => 'ਸਾਲ ਭਰੋ।';

  @override
  String get cpYearTooOld => '1950 ਤੋਂ ਬਾਅਦ ਦਾ ਸਾਲ ਭਰੋ।';

  @override
  String get cpYearTooFar => 'ਇਹ ਸਾਲ ਬਹੁਤ ਅੱਗੇ ਦਾ ਹੈ।';

  @override
  String get cpStudying => 'ਅਜੇ ਪੜ੍ਹ ਰਹੇ ਹਨ';

  @override
  String get cpPreferences => 'ਤੁਹਾਨੂੰ ਚਾਹੀਦੀਆਂ ਨੌਕਰੀਆਂ';

  @override
  String cpPreferencesIntro(int max) {
    return '$max ਤੱਕ ਜੋੜੋ। ਕਿਸੇ ਨੂੰ ਰੋਕਣਾ ਹੋਵੇ ਤਾਂ ਬੰਦ ਕਰੋ।';
  }

  @override
  String get cpAddPreference => 'ਚਾਹੀਦੀ ਨੌਕਰੀ ਜੋੜੋ';

  @override
  String get cpEditPreference => 'ਚਾਹੀਦੀ ਨੌਕਰੀ ਬਦਲੋ';

  @override
  String get cpWantedJob => 'ਕਿਹੜੀ ਨੌਕਰੀ ਚਾਹੀਦੀ ਹੈ';

  @override
  String get cpWantedJobHint => 'ਜਿਵੇਂ ਡਿਲੀਵਰੀ ਡਰਾਈਵਰ';

  @override
  String get cpValWantedJob => 'ਚਾਹੀਦੀ ਨੌਕਰੀ';

  @override
  String get cpAnyCity => 'ਕੋਈ ਵੀ ਸ਼ਹਿਰ';

  @override
  String get cpPreferenceActive => 'ਹੁਣ ਇਹੀ ਲੱਭ ਰਹੇ ਹਾਂ';

  @override
  String get cpPayNotice => 'ਤਨਖ਼ਾਹ ਅਤੇ ਜੁਆਇਨਿੰਗ';

  @override
  String get cpExpectedSalary => 'ਹਰ ਮਹੀਨੇ ਉਮੀਦ ਕੀਤੀ ਤਨਖ਼ਾਹ';

  @override
  String get cpExpectedSalaryHelp => 'ਨਹੀਂ ਦੱਸਣਾ ਤਾਂ ਖ਼ਾਲੀ ਛੱਡੋ।';

  @override
  String get cpSalaryTooBig => 'ਇਹ ਰਕਮ ਬਹੁਤ ਵੱਡੀ ਹੈ।';

  @override
  String get cpNotice => 'ਨੋਟਿਸ ਮਿਆਦ';

  @override
  String get cpVisibility => 'ਤੁਹਾਨੂੰ ਕੌਣ ਲੱਭ ਸਕਦਾ ਹੈ';

  @override
  String get cpVisibleSwitch => 'ਮਾਲਕਾਂ ਨੂੰ ਮੇਰੀ ਪ੍ਰੋਫ਼ਾਈਲ ਦਿਖਾਓ';

  @override
  String get cpVisibleHelp =>
      'ਚਾਲੂ ਹੋਣ ’ਤੇ ਉਮੀਦਵਾਰ ਲੱਭਣ ਵਾਲੇ ਮਾਲਕ ਤੁਹਾਡੀ ਕਰੀਅਰ ਪ੍ਰੋਫ਼ਾਈਲ ਦੇਖ ਸਕਦੇ ਹਨ। ਤੁਹਾਡਾ ਫ਼ੋਨ ਨੰਬਰ ਅਤੇ ਈਮੇਲ ਲੁਕੇ ਰਹਿੰਦੇ ਹਨ। ਸ਼ੁਰੂ ਵਿੱਚ ਬੰਦ ਰਹਿੰਦਾ ਹੈ।';

  @override
  String get cpUseSavedResume => 'ਮੇਰਾ ਸੇਵ ਕੀਤਾ ਰਿਜ਼ਿਊਮੇ ਵਰਤੋ';

  @override
  String get cpUploadNewResume => 'ਨਵਾਂ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get dashTitle => 'ਮੇਰਾ ਡੈਸ਼ਬੋਰਡ';

  @override
  String get dashLine => 'ਇੱਕ ਨਜ਼ਰ ਵਿੱਚ ਤੁਹਾਡੀ ਨੌਕਰੀ ਦੀ ਭਾਲ';

  @override
  String get dashApplications => 'ਅਰਜ਼ੀਆਂ';

  @override
  String get dashInProgress => 'ਜਾਰੀ';

  @override
  String get dashInterviews => 'ਇੰਟਰਵਿਊ';

  @override
  String get dashOffers => 'ਆਫ਼ਰ';

  @override
  String get dashAlerts => 'ਨੌਕਰੀ ਅਲਰਟ';

  @override
  String get dashRecentApplications => 'ਹਾਲੀਆ ਅਰਜ਼ੀਆਂ';

  @override
  String get dashSeeAll => 'ਸਭ ਦੇਖੋ';

  @override
  String get dashNoSaved => 'ਕਿਸੇ ਨੌਕਰੀ ’ਤੇ ਬੁੱਕਮਾਰਕ ਦਬਾਓ, ਉਹ ਇੱਥੇ ਦਿਖੇਗੀ।';

  @override
  String get dashVisible => 'ਮਾਲਕ ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ ਲੱਭ ਸਕਦੇ ਹਨ';

  @override
  String get dashHidden => 'ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ ਮਾਲਕਾਂ ਤੋਂ ਲੁਕੀ ਹੈ';

  @override
  String get authOr => 'ਜਾਂ';

  @override
  String get authContinueGoogle => 'Google ਨਾਲ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get authContinueLinkedIn => 'LinkedIn ਨਾਲ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get authEmailLink => 'ਮੈਨੂੰ ਸਾਈਨ-ਇਨ ਲਿੰਕ ਈਮੇਲ ਕਰੋ';

  @override
  String get authEmailLinkHint => 'ਅਸੀਂ ਇੱਕ ਲਿੰਕ ਭੇਜਦੇ ਹਾਂ ਜੋ ਤੁਹਾਨੂੰ ਇੱਕ ਵਾਰ ਸਾਈਨ ਇਨ ਕਰਦਾ ਹੈ। ਪਾਸਵਰਡ ਦੀ ਲੋੜ ਨਹੀਂ।';

  @override
  String get authSendLink => 'ਲਿੰਕ ਭੇਜੋ';

  @override
  String get authLinkSent => 'ਆਪਣੀ ਈਮੇਲ ਦੇਖੋ';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'ਜੇ $email ਵਰਤਣ ਵਾਲਾ ਖਾਤਾ ਹੈ, ਤਾਂ ਸਾਈਨ-ਇਨ ਲਿੰਕ ਆ ਰਿਹਾ ਹੈ। ਇਹ ਇੱਕ ਵਾਰ, $minutes ਮਿੰਟਾਂ ਲਈ ਚੱਲਦਾ ਹੈ।';
  }

  @override
  String get authProviderFinishing => 'ਤੁਹਾਨੂੰ ਸਾਈਨ ਇਨ ਕਰ ਰਹੇ ਹਾਂ…';

  @override
  String get authProviderFailed => 'ਸਾਈਨ ਇਨ ਪੂਰਾ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get authProviderStartAgain => 'ਸਾਈਨ ਇਨ ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String get authProviderNoAccount => 'ਇਸ ਈਮੇਲ ਨਾਲ ਹਾਲੇ ਕੋਈ ਖਾਤਾ ਨਹੀਂ। ਪਹਿਲਾਂ ਸਾਈਨ-ਅੱਪ ਪੇਜ ਤੇ ਇੱਕ ਬਣਾਓ, ਫਿਰ ਇਸਨੂੰ ਲਿੰਕ ਕਰੋ।';

  @override
  String get authMagicTitle => 'ਆਪਣੇ ਲਿੰਕ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get authMagicText => 'ਇਸ ਫ਼ੋਨ ਤੇ ਸਾਈਨ ਇਨ ਕਰਨ ਲਈ ਬਟਨ ਦਬਾਓ। ਲਿੰਕ ਇੱਕ ਵਾਰ ਹੀ ਚੱਲਦਾ ਹੈ।';

  @override
  String get authMagicButton => 'ਮੈਨੂੰ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get sigTitle => 'ਪਾਸਕੀ ਅਤੇ Google';

  @override
  String get sigIntro => 'ਪਾਸਕੀ ਅਤੇ Google ਜਾਂ LinkedIn ਖਾਤੇ ਜੋ ਤੁਹਾਨੂੰ ਸਾਈਨ ਇਨ ਕਰ ਸਕਦੇ ਹਨ।';

  @override
  String get sigPasskeys => 'ਪਾਸਕੀ';

  @override
  String get sigPasskeysNote => 'ਵੈੱਬਸਾਈਟ ਤੇ ਪਾਸਕੀ ਜੋੜੋ। ਇੱਥੇ ਤੁਸੀਂ ਇਸਦਾ ਨਾਮ ਬਦਲ ਜਾਂ ਹਟਾ ਸਕਦੇ ਹੋ।';

  @override
  String get sigNoPasskeys => 'ਹਾਲੇ ਕੋਈ ਪਾਸਕੀ ਨਹੀਂ।';

  @override
  String get sigSynced => 'ਤੁਹਾਡੇ ਡਿਵਾਈਸਾਂ ਤੇ ਸਿੰਕ';

  @override
  String get sigOneDevice => 'ਇੱਕ ਡਿਵਾਈਸ ਤੇ';

  @override
  String get sigNeverUsed => 'ਹਾਲੇ ਵਰਤੀ ਨਹੀਂ';

  @override
  String get sigLinked => 'Google ਅਤੇ LinkedIn';

  @override
  String get sigNoLinked => 'ਕੁਝ ਵੀ ਲਿੰਕ ਨਹੀਂ। ਲਿੰਕ ਕਰਨ ਲਈ ਸਾਈਨ ਇਨ ਵੇਲੇ Google ਜਾਂ LinkedIn ਬਟਨ ਵਰਤੋ।';

  @override
  String get sigRename => 'ਨਾਮ ਬਦਲੋ';

  @override
  String get sigNewName => 'ਪਾਸਕੀ ਦਾ ਨਾਮ';

  @override
  String get sigRemove => 'ਹਟਾਓ';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" ਹਟਾਉਣੀ ਹੈ?';
  }

  @override
  String get sigRemoveBody => 'ਇਸ ਤੋਂ ਬਾਅਦ ਇਹ ਤੁਹਾਨੂੰ ਸਾਈਨ ਇਨ ਨਹੀਂ ਕਰੇਗੀ।';

  @override
  String get blogLike => 'ਪਸੰਦ';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਪਸੰਦ', one: '$count ਪਸੰਦ', zero: '$count ਪਸੰਦ');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'ਪੋਸਟ ਸੇਵ ਕਰੋ';

  @override
  String get blogUnsavePost => 'ਸੇਵ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get blogPostSaved => 'ਪੋਸਟ ਸੇਵ ਹੋ ਗਈ';

  @override
  String get blogPostUnsaved => 'ਸੇਵ ਵਿੱਚੋਂ ਹਟਾ ਦਿੱਤੀ';

  @override
  String get blogFollow => 'ਫਾਲੋ ਕਰੋ';

  @override
  String get blogFollowing => 'ਫਾਲੋ ਕਰ ਰਹੇ ਹੋ';

  @override
  String get blogReportPost => 'ਪੋਸਟ ਦੀ ਸ਼ਿਕਾਇਤ ਕਰੋ';

  @override
  String get blogReportComment => 'ਟਿੱਪਣੀ ਦੀ ਸ਼ਿਕਾਇਤ ਕਰੋ';

  @override
  String get blogReportAnonymous => 'ਸ਼ਿਕਾਇਤ ਕਿਸ ਨੇ ਕੀਤੀ, ਇਹ ਲੇਖਕ ਨੂੰ ਨਹੀਂ ਦੱਸਿਆ ਜਾਂਦਾ।';

  @override
  String get blogReportThanks => 'ਧੰਨਵਾਦ। ਸਾਡੀ ਟੀਮ ਇਸ ਦੀ ਜਾਂਚ ਕਰੇਗੀ।';

  @override
  String get blogComments => 'ਟਿੱਪਣੀਆਂ';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ਟਿੱਪਣੀਆਂ', one: '$count ਟਿੱਪਣੀ', zero: '$count ਟਿੱਪਣੀਆਂ');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'ਟਿੱਪਣੀ ਲਿਖੋ';

  @override
  String get blogReplyHint => 'ਜਵਾਬ ਲਿਖੋ';

  @override
  String get blogPostComment => 'ਟਿੱਪਣੀ ਭੇਜੋ';

  @override
  String get blogReply => 'ਜਵਾਬ ਦਿਓ';

  @override
  String get blogCommentHeld => 'ਤੁਹਾਡੀ ਟਿੱਪਣੀ ਜਾਂਚ ਲਈ ਰੁਕੀ ਹੈ। ਉਦੋਂ ਤੱਕ ਸਿਰਫ਼ ਤੁਸੀਂ ਇਸਨੂੰ ਦੇਖ ਸਕਦੇ ਹੋ।';

  @override
  String get blogCommentHeldTag => 'ਜਾਂਚ ਬਾਕੀ';

  @override
  String get blogCommentsEmpty => 'ਅਜੇ ਕੋਈ ਟਿੱਪਣੀ ਨਹੀਂ। ਪਹਿਲੀ ਟਿੱਪਣੀ ਤੁਸੀਂ ਲਿਖੋ।';

  @override
  String get blogSignInToComment => 'ਪਸੰਦ, ਸੇਵ ਅਤੇ ਟਿੱਪਣੀ ਲਈ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String blogCommentTooShort(int n) {
    return 'ਘੱਟੋ-ਘੱਟ $n ਅੱਖਰ ਲਿਖੋ।';
  }

  @override
  String get blogDeleteCommentQ => 'ਕੀ ਇਹ ਟਿੱਪਣੀ ਹਟਾਉਣੀ ਹੈ?';

  @override
  String get blogDeleteCommentBody => 'ਇਹ ਸਭ ਲਈ ਹਟ ਜਾਵੇਗੀ।';

  @override
  String get blogCommentDeleted => 'ਟਿੱਪਣੀ ਹਟਾ ਦਿੱਤੀ';

  @override
  String get blogMoreComments => 'ਹੋਰ ਟਿੱਪਣੀਆਂ ਦੇਖੋ';

  @override
  String get blogMyPosts => 'ਮੇਰੀਆਂ ਬਲੌਗ ਪੋਸਟਾਂ';

  @override
  String get blogSavedPosts => 'ਸੇਵ ਕੀਤੀਆਂ ਪੋਸਟਾਂ';

  @override
  String get blogMyPostsIntro => 'ਤੁਹਾਡੀਆਂ ਪੋਸਟਾਂ ਅਤੇ ਹਰ ਇੱਕ ਦੀ ਜਾਂਚ ਕਿੱਥੇ ਤੱਕ ਪਹੁੰਚੀ। ਲਿਖਣਾ ਅਤੇ ਬਦਲਣਾ ਵੈੱਬਸਾਈਟ ਉੱਤੇ ਹੁੰਦਾ ਹੈ।';

  @override
  String get blogWriteOnWeb => 'ਵੈੱਬਸਾਈਟ ਉੱਤੇ ਲਿਖੋ';

  @override
  String get blogMyPostsEmpty => 'ਤੁਸੀਂ ਅਜੇ ਕੋਈ ਪੋਸਟ ਨਹੀਂ ਲਿਖੀ';

  @override
  String get blogMyPostsEmptyBody => 'ਨੌਕਰੀ ਅਤੇ ਕੰਮ ਬਾਰੇ ਜੋ ਜਾਣਦੇ ਹੋ, ਸਾਂਝਾ ਕਰੋ। ਹਰ ਪੋਸਟ ਲਾਈਵ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਜਾਂਚੀ ਜਾਂਦੀ ਹੈ।';

  @override
  String get blogSavedEmpty => 'ਅਜੇ ਕੋਈ ਸੇਵ ਕੀਤੀ ਪੋਸਟ ਨਹੀਂ';

  @override
  String get blogSavedEmptyBody => 'ਬਾਅਦ ਵਿੱਚ ਪੜ੍ਹਨ ਲਈ ਪੋਸਟ ਉੱਤੇ ਬੁੱਕਮਾਰਕ ਦਬਾਓ।';

  @override
  String get blogEditPending => 'ਤੁਹਾਡੀ ਨਵੀਂ ਤਬਦੀਲੀ ਜਾਂਚ ਲਈ ਰੁਕੀ ਹੈ। ਉਦੋਂ ਤੱਕ ਪਾਠਕਾਂ ਨੂੰ ਪੁਰਾਣੀ ਲਿਖਤ ਦਿਸੇਗੀ।';

  @override
  String blogEditRejected(String reason) {
    return 'ਤੁਹਾਡੀ ਪਿਛਲੀ ਤਬਦੀਲੀ ਮਨਜ਼ੂਰ ਨਹੀਂ ਹੋਈ: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'ਮਨਜ਼ੂਰ ਨਹੀਂ ਹੋਈ: $reason';
  }

  @override
  String get blogNewsletter => 'ਹਫ਼ਤਾਵਾਰੀ ਬਲੌਗ ਈਮੇਲ';

  @override
  String blogNewsletterBody(String email) {
    return 'ਹਫ਼ਤੇ ਵਿੱਚ ਇੱਕ ਵਾਰ, ਸਭ ਤੋਂ ਵਧੀਆ ਨਵੀਆਂ ਪੋਸਟਾਂ $email ਉੱਤੇ।';
  }

  @override
  String get blogNewsletterNeedsEmail => 'ਇਹ ਲੈਣ ਲਈ ਈਮੇਲ ਪਤਾ ਜੋੜੋ ਅਤੇ ਤਸਦੀਕ ਕਰੋ।';

  @override
  String get blogNewsletterOn => 'ਤੁਹਾਨੂੰ ਹਫ਼ਤਾਵਾਰੀ ਬਲੌਗ ਈਮੇਲ ਮਿਲੇਗੀ।';

  @override
  String get blogNewsletterOff => 'ਹਫ਼ਤਾਵਾਰੀ ਬਲੌਗ ਈਮੇਲ ਬੰਦ ਕਰ ਦਿੱਤੀ।';

  @override
  String get matchForYou => 'ਤੁਹਾਡੇ ਲਈ ਨੌਕਰੀਆਂ';

  @override
  String get matchForYouLine => 'ਤੁਹਾਡੇ ਹੁਨਰ, ਚਾਹੀ ਨੌਕਰੀ ਅਤੇ ਹਾਲ ਹੀ ਵਿੱਚ ਵੇਖੀਆਂ ਨੌਕਰੀਆਂ ਤੋਂ ਚੁਣੀਆਂ।';

  @override
  String get matchThin => 'ਆਪਣੇ ਹੁਨਰ ਅਤੇ ਚਾਹੀ ਨੌਕਰੀ ਭਰੋ, ਅਸੀਂ ਤੁਹਾਡੇ ਲਈ ਨੌਕਰੀਆਂ ਚੁਣਾਂਗੇ।';

  @override
  String get matchThinAction => 'ਪ੍ਰੋਫ਼ਾਈਲ ਭਰੋ';

  @override
  String get matchNone => 'ਹੁਣ ਕੋਈ ਨੌਕਰੀ ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦੀ। ਹਰ ਰੋਜ਼ ਨਵੀਆਂ ਆਉਂਦੀਆਂ ਹਨ।';

  @override
  String get matchHide => 'ਦਿਲਚਸਪੀ ਨਹੀਂ';

  @override
  String get matchHidden => 'ਲੁਕਾ ਦਿੱਤਾ। ਇਹ ਫਿਰ ਨਹੀਂ ਦਿਸੇਗੀ।';

  @override
  String matchScore(int score) {
    return '$score% ਮੇਲ';
  }

  @override
  String matchWhySkills(int count) {
    return 'ਮੇਲ ਖਾਂਦੇ ਹੁਨਰ: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" ਨਾਲ ਮੇਲ';
  }

  @override
  String matchWhyCity(String name) {
    return '$name ਵਿੱਚ';
  }

  @override
  String get matchWhyRemote => 'ਘਰੋਂ ਕੰਮ';

  @override
  String get matchWhySalary => 'ਤੁਹਾਡੀ ਮੰਗੀ ਤਨਖਾਹ';

  @override
  String matchWhyType(String name) {
    return '$name, ਜਿਵੇਂ ਤੁਸੀਂ ਚਾਹੁੰਦੇ ਹੋ';
  }

  @override
  String get matchWhyExperience => 'ਤੁਹਾਡੇ ਤਜਰਬੇ ਦੇ ਯੋਗ';

  @override
  String get matchWhyBehaviour => 'ਤੁਹਾਡੀਆਂ ਵੇਖੀਆਂ ਨੌਕਰੀਆਂ ਵਰਗੀ';

  @override
  String get matchInvites => 'ਅਪਲਾਈ ਦੇ ਸੱਦੇ';

  @override
  String get matchInvitesLine => 'ਜਿਨ੍ਹਾਂ ਕੰਪਨੀਆਂ ਨੇ ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ ਵੇਖੀ ਅਤੇ ਚਾਹੁੰਦੀਆਂ ਹਨ ਕਿ ਤੁਸੀਂ ਅਪਲਾਈ ਕਰੋ।';

  @override
  String get matchNoInvites => 'ਹਾਲੇ ਕੋਈ ਸੱਦਾ ਨਹੀਂ';

  @override
  String get matchNoInvitesBody => '\"ਮਾਲਕ ਮੇਰੀ ਪ੍ਰੋਫ਼ਾਈਲ ਵੇਖ ਸਕਣ\" ਚਾਲੂ ਕਰੋ ਅਤੇ ਹੁਨਰ ਅੱਪਡੇਟ ਰੱਖੋ।';

  @override
  String get matchAccept => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get matchDecline => 'ਨਾਂਹ ਕਰੋ';

  @override
  String get matchStatusPending => 'ਤੁਹਾਡੇ ਜਵਾਬ ਦੀ ਉਡੀਕ';

  @override
  String get matchStatusAccepted => 'ਮਨਜ਼ੂਰ';

  @override
  String get matchStatusDeclined => 'ਨਾਂਹ ਕੀਤੀ';

  @override
  String matchProfileViews(int count, int days) {
    return 'ਪਿਛਲੇ $days ਦਿਨਾਂ ਵਿੱਚ ਤੁਹਾਡੀ ਪ੍ਰੋਫ਼ਾਈਲ ਖੋਲ੍ਹਣ ਵਾਲੀਆਂ ਕੰਪਨੀਆਂ: $count';
  }

  @override
  String get matchPicked => 'ਤੁਹਾਡੇ ਲਈ ਚੁਣੇ';

  @override
  String get matchPopular => 'ਤੁਹਾਡੇ ਨੇੜੇ ਮਸ਼ਹੂਰ';

  @override
  String updateForceTitle(String siteName) {
    return 'ਅੱਗੇ ਵਧਣ ਲਈ $siteName ਅੱਪਡੇਟ ਕਰੋ';
  }

  @override
  String get updateSoftTitle => 'ਨਵਾਂ ਵਰਜ਼ਨ ਤਿਆਰ ਹੈ';

  @override
  String get updateMessage => 'ਸੁਧਾਰਾਂ ਅਤੇ ਨਵੇਂ ਫੀਚਰਾਂ ਨਾਲ ਨਵਾਂ ਵਰਜ਼ਨ ਤਿਆਰ ਹੈ।';

  @override
  String get updateForceNote => 'ਇਹ ਵਰਜ਼ਨ ਹੁਣ ਨਹੀਂ ਚੱਲਦਾ। ਇੱਕ ਮਿੰਟ ਲੱਗੇਗਾ।';

  @override
  String get updateNow => 'ਹੁਣੇ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get updateLater => 'ਬਾਅਦ ਵਿੱਚ';

  @override
  String get updateStoreFailed => 'ਐਪ ਸਟੋਰ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ। ਉੱਥੋਂ ਐਪ ਅੱਪਡੇਟ ਕਰੋ।';

  @override
  String get accEarnToolUse => 'ਲੌਗ ਇਨ ਹੁੰਦਿਆਂ ਕੋਈ ਵੀ ਮੁਫ਼ਤ ਟੂਲ ਵਰਤੋ। ਹਰ ਟੂਲ ਦਿਨ ਵਿੱਚ ਇੱਕ ਵਾਰ ਕੌਇਨ ਦਿੰਦਾ ਹੈ।';

  @override
  String get accEarnShareVisit => 'ਜਦੋਂ ਕੋਈ ਤੁਹਾਡਾ ਸ਼ੇਅਰ ਕੀਤਾ ਲਿੰਕ ਖੋਲ੍ਹਦਾ ਹੈ ਤਾਂ ਕੌਇਨ ਮਿਲਦੇ ਹਨ। ਤੁਹਾਡੀਆਂ ਆਪਣੀਆਂ ਵਿਜ਼ਿਟਾਂ ਨਹੀਂ ਗਿਣੀਆਂ ਜਾਂਦੀਆਂ।';

  @override
  String get accEarnProfile => 'ਪ੍ਰੋਫਾਈਲ ਦਾ ਹਰ ਹਿੱਸਾ ਭਰੋ। ਇੱਕ ਵਾਰ ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';

  @override
  String get accEarnFirstPost => 'ਆਪਣਾ ਪਹਿਲਾ ਇਸ਼ਤਿਹਾਰ ਜਾਂ ਨੌਕਰੀ ਪਾਓ। ਇੱਕ ਵਾਰ ਕੌਇਨ ਮਿਲਦੇ ਹਨ।';

  @override
  String get accUseTools => 'ਟੂਲ ਦੇਖੋ';

  @override
  String get accEditProfile => 'ਪ੍ਰੋਫਾਈਲ ਐਡਿਟ ਕਰੋ';

  @override
  String get accPostNow => 'ਹੁਣੇ ਪੋਸਟ ਕਰੋ';

  @override
  String accUsedWeek(int used, int cap) {
    return 'ਇਸ ਹਫ਼ਤੇ $cap ਵਿੱਚੋਂ $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'ਨਵੇਂ ਖਾਤੇ $date ਤੋਂ ਕੌਇਨ ਕਮਾਉਣੇ ਸ਼ੁਰੂ ਕਰਦੇ ਹਨ। ਇਸ ਨਾਲ ਨਕਲੀ ਖਾਤੇ ਦੂਰ ਰਹਿੰਦੇ ਹਨ।';
  }

  @override
  String get accFrozenSpend => 'ਕੌਇਨ ਖਰਚਣਾ ਵੀ ਰੋਕਿਆ ਹੋਇਆ ਹੈ।';

  @override
  String accRefundedAgo(String ago) {
    return 'ਨਾ ਵਰਤੇ ਦਿਨਾਂ ਦੇ ਕੌਇਨ ਵਾਪਸ · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'ਟੀਮ ਨੇ ਵਾਪਸ ਲਏ · $ago';
  }

  @override
  String get accRefundNote => 'ਜੇ ਅਨਲੌਕ ਖਤਮ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਪੋਸਟ ਹਟ ਜਾਵੇ, ਤਾਂ ਨਾ ਵਰਤੇ ਕੌਇਨ ਵਾਪਸ ਆਉਂਦੇ ਹਨ।';

  @override
  String get shopPerkBoost => 'ਬੂਸਟ ਕੀਤਾ';

  @override
  String get shopPerkBump => 'ਉੱਪਰ ਲਿਆਂਦਾ';

  @override
  String get shopPerkHighlight => 'ਹਾਈਲਾਈਟ ਕੀਤਾ';

  @override
  String get shopPerkJob => 'ਫੀਚਰਡ ਨੌਕਰੀ';

  @override
  String get shopPerkLocalJob => 'ਫੀਚਰਡ ਲੋਕਲ ਨੌਕਰੀ';

  @override
  String get shopPerkExtraPost => 'ਇੱਕ ਵਾਧੂ ਮੁਫ਼ਤ ਪੋਸਟ';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date ਤੱਕ';
  }

  @override
  String get shopPickPost => 'ਕਿਹੜੀ ਪੋਸਟ?';

  @override
  String get shopNoPosts => 'ਇਸਨੂੰ ਲਗਾਉਣ ਲਈ ਹਾਲੇ ਕੁਝ ਨਹੀਂ';

  @override
  String get shopNoPostsBody => 'ਪਹਿਲਾਂ ਪੋਸਟ ਕਰੋ, ਫਿਰ ਇੱਥੇ ਵਾਪਸ ਆਓ।';

  @override
  String get shopPickSection => 'ਕਿਹੜੇ ਭਾਗ ਵਿੱਚ ਇੱਕ ਹੋਰ ਮੁਫ਼ਤ ਪੋਸਟ ਚਾਹੀਦੀ ਹੈ?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed ਵਿੱਚੋਂ $left ਮੁਫ਼ਤ ਬਾਕੀ',
      one: '$allowed ਵਿੱਚੋਂ $left ਮੁਫ਼ਤ ਬਾਕੀ',
      zero: 'ਸਾਰੀਆਂ $allowed ਮੁਫ਼ਤ ਪੋਸਟਾਂ ਵਰਤੀਆਂ ਗਈਆਂ',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'ਬਾਕੀ ਮੁਫ਼ਤ ਪੋਸਟਾਂ';

  @override
  String shopDoneUntil(String date) {
    return 'ਹੋ ਗਿਆ। ਇਹ $date ਤੱਕ ਚੱਲੇਗਾ।';
  }

  @override
  String shopConfirmOn(String title) {
    return 'ਲਈ: $title';
  }

  @override
  String perfHead(int days) {
    return 'ਪਿਛਲੇ $days ਦਿਨਾਂ ਦੇ ਤੁਹਾਡੇ ਅੰਕੜੇ';
  }

  @override
  String get perfLive => 'ਲਾਈਵ';

  @override
  String get perfViews => 'ਵਿਊ';

  @override
  String get perfChats => 'ਚੈਟ';

  @override
  String get perfAnswered => 'ਜਵਾਬ ਦਿੱਤੇ';

  @override
  String get perfReplyTime => 'ਜਵਾਬ ਦਾ ਆਮ ਸਮਾਂ';

  @override
  String get perfNumbers => 'ਨੰਬਰ ਵੇਖੇ';

  @override
  String get perfOffers => 'ਆਫ਼ਰ';

  @override
  String get perfSold => 'ਇੱਥੇ ਵਿਕਿਆ';

  @override
  String get perfCalls => 'ਕਾਲ ਅਤੇ WhatsApp';

  @override
  String get perfInterested => 'ਦਿਲਚਸਪੀ ਦਿਖਾਈ';

  @override
  String get perfFilled => 'ਭਰ ਗਈ';

  @override
  String get perfMin => 'ਮਿੰਟ';

  @override
  String get perfHours => 'ਘੰਟੇ';

  @override
  String get perfTip => 'ਇੱਕ ਘੰਟੇ ਵਿੱਚ ਜਵਾਬ ਦੇਣ ਨਾਲ ਵੱਧ ਲੋਕ ਗੱਲ ਕਰਦੇ ਹਨ।';

  @override
  String get gamesShare => 'ਸਾਂਝਾ ਕਰੋ';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site ਉੱਤੇ ਮੇਰੇ ਨਾਲ $game ਖੇਡੋ: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'ਆਪਣੀ ਪ੍ਰਾਪਰਟੀ ਬਾਰੇ ਦੱਸੋ';

  @override
  String get adsTitleHintProperty => 'ਕਿਸਮ, ਸਾਈਜ਼ ਅਤੇ ਇਲਾਕਾ, ਜਿਵੇਂ ਬਾਨੇਰ ਵਿੱਚ 2 BHK ਫਲੈਟ';

  @override
  String get adsDescriptionHintProperty => 'ਸਾਈਜ਼, ਮੰਜ਼ਿਲ, ਦਿਸ਼ਾ, ਪਾਰਕਿੰਗ, ਪਾਣੀ ਅਤੇ ਨੇੜੇ ਕੀ ਹੈ';

  @override
  String get adsStepDetailsHeadService => 'ਆਪਣੀ ਸੇਵਾ ਬਾਰੇ ਦੱਸੋ';

  @override
  String get adsTitleHintService => 'ਸੇਵਾ ਅਤੇ ਤੁਸੀਂ ਕਿਹੜੇ ਇਲਾਕਿਆਂ ਵਿੱਚ ਕੰਮ ਕਰਦੇ ਹੋ';

  @override
  String get adsDescriptionHintService => 'ਤੁਸੀਂ ਕੀ ਕਰਦੇ ਹੋ, ਤਜਰਬਾ, ਸਮਾਂ ਅਤੇ ਚਾਰਜ';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date ਜਾਂ ਉਸ ਤੋਂ ਬਾਅਦ ਦੀ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ।';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date ਜਾਂ ਉਸ ਤੋਂ ਪਹਿਲਾਂ ਦੀ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ।';
  }

  @override
  String get adsShare => 'ਸ਼ੇਅਰ ਕਰੋ';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site ’ਤੇ $title: $link';
  }

  @override
  String get adsCopyLink => 'ਲਿੰਕ ਕਾਪੀ ਕਰੋ';

  @override
  String get adsFilters => 'ਫਿਲਟਰ';

  @override
  String adsFiltersOn(int count) {
    return 'ਫਿਲਟਰ ($count)';
  }

  @override
  String get adsFilterCategory => 'ਸ਼੍ਰੇਣੀ';

  @override
  String adsFilterAllIn(String vertical) {
    return 'ਸਾਰੇ $vertical';
  }

  @override
  String get adsFilterPrice => 'ਕੀਮਤ';

  @override
  String get adsFilterMin => 'ਘੱਟੋ-ਘੱਟ';

  @override
  String get adsFilterMax => 'ਵੱਧ ਤੋਂ ਵੱਧ';

  @override
  String get adsFilterPostedBy => 'ਕਿਸ ਨੇ ਪਾਇਆ';

  @override
  String get adsFilterPosted => 'ਕਦੋਂ ਪਾਇਆ';

  @override
  String get adsFilterAnyTime => 'ਕਦੇ ਵੀ';

  @override
  String get adsFilterClear => 'ਸਭ ਹਟਾਓ';

  @override
  String get adsFilterShow => 'ਨਤੀਜੇ ਵੇਖੋ';

  @override
  String get adsFilterRangeBad => 'ਘੱਟੋ-ਘੱਟ, ਵੱਧ ਤੋਂ ਵੱਧ ਨਾਲੋਂ ਵੱਡਾ ਨਹੀਂ ਹੋ ਸਕਦਾ।';

  @override
  String get adsFilterPickSection => 'ਵੇਰਵਿਆਂ ਨਾਲ ਫਿਲਟਰ ਕਰਨ ਲਈ ਉੱਪਰ ਇੱਕ ਸੈਕਸ਼ਨ ਚੁਣੋ।';

  @override
  String adsMoreNear(String city) {
    return '$city ਦੇ ਨੇੜੇ ਹੋਰ ਇਸ਼ਤਿਹਾਰ';
  }

  @override
  String get adsMoreNearBody => 'ਪਹਿਲਾਂ ਨੇੜਲੇ ਸ਼ਹਿਰ, ਫਿਰ ਪੂਰਾ ਭਾਰਤ।';

  @override
  String get adsTakePhoto => 'ਫ਼ੋਟੋ ਖਿੱਚੋ';

  @override
  String adsSearchField(String field) {
    return '$field ਖੋਜੋ';
  }

  @override
  String get adsPickerNoMatch => 'ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ। ਹੋਰ ਸਪੈਲਿੰਗ ਅਜ਼ਮਾਓ।';

  @override
  String get adsSellFaster => 'ਜਲਦੀ ਵੇਚੋ';

  @override
  String get adsSellFasterBody => 'ਕੌਇਨ ਨਾਲ ਇਹ ਇਸ਼ਤਿਹਾਰ ਫੀਚਰ ਕਰੋ: ਕੁਝ ਦਿਨ ਇਹ ਬਾਕੀਆਂ ਤੋਂ ਉੱਪਰ ਦਿਸੇਗਾ।';

  @override
  String get adsBoostWithCoins => 'ਕੌਇਨ ਨਾਲ ਬੂਸਟ ਕਰੋ';

  @override
  String get adsYourAd => 'ਤੁਹਾਡਾ ਇਸ਼ਤਿਹਾਰ';

  @override
  String get adsPostJobsSub => 'ਮਾਲਕਾਂ ਲਈ: ਸਟਾਫ਼ ਰੱਖੋ';

  @override
  String get adsPostLocalSub => 'ਰੋਜ਼ਾਨਾ, ਪਾਰਟ-ਟਾਈਮ ਜਾਂ ਘਰ ਦਾ ਕੰਮ';

  @override
  String get adsNeedEmployer => 'ਨੌਕਰੀ ਪੋਸਟ ਕਰਨ ਲਈ ਰੁਜ਼ਗਾਰਦਾਤਾ ਅਕਾਊਂਟ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get adsNeedEmployerBody =>
      'ਤੁਹਾਡਾ ਅਕਾਊਂਟ ਰੁਜ਼ਗਾਰਦਾਤਾ ਅਕਾਊਂਟ ਨਹੀਂ ਹੈ। ਨੌਕਰੀਆਂ ਪੋਸਟ ਕਰਨ ਅਤੇ ਬਿਨੈਕਾਰ ਵੇਖਣ ਲਈ ਰੁਜ਼ਗਾਰਦਾਤਾ ਅਕਾਊਂਟ ਨਾਲ ਸਾਈਨ ਅੱਪ ਕਰੋ। ਡਰਾਈਵਰ ਜਾਂ ਹੈਲਪਰ ਵਰਗੇ ਲੋਕਲ ਕੰਮ ਲਈ ਲੋਕਲ ਨੌਕਰੀ ਪੋਸਟ ਕਰੋ।';

  @override
  String get adsEmployerOnWeb => 'ਕਰੀਅਰ ਨੌਕਰੀਆਂ ਵੈੱਬਸਾਈਟ ’ਤੇ ਪੋਸਟ ਹੁੰਦੀਆਂ ਹਨ, ਉੱਥੇ ਹੀ ਬਿਨੈਕਾਰ ਵੀ ਦਿਸਦੇ ਹਨ।';

  @override
  String get adsOpenWebsite => 'ਵੈੱਬਸਾਈਟ ਖੋਲ੍ਹੋ';
}
