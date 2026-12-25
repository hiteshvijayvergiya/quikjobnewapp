// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get commonBack => 'ಹಿಂದೆ';

  @override
  String get commonCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get commonTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get commonLoading => 'ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get commonLogIn => 'ಲಾಗ್ ಇನ್';

  @override
  String get commonCreateAccount => 'ಖಾತೆ ರಚಿಸಿ';

  @override
  String get commonSave => 'ಉಳಿಸಿ';

  @override
  String get commonDelete => 'ಅಳಿಸಿ';

  @override
  String get commonClose => 'ಮುಚ್ಚಿ';

  @override
  String get commonGoHome => 'ಮುಖಪುಟಕ್ಕೆ ಹೋಗಿ';

  @override
  String get commonShowAll => 'ಎಲ್ಲವನ್ನೂ ತೋರಿಸಿ';

  @override
  String get commonVerified => 'ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get commonVerify => 'ಪರಿಶೀಲಿಸಿ';

  @override
  String get commonSomethingWrong => 'ನಮ್ಮ ಕಡೆಯಿಂದ ಏನೋ ತಪ್ಪಾಗಿದೆ';

  @override
  String get commonNotFound => 'ಸಿಗಲಿಲ್ಲ';

  @override
  String get commonOffline => 'ನೀವು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿದ್ದೀರಿ';

  @override
  String get commonCouldNotLoad => 'ಇದನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ';

  @override
  String get commonLoadMoreFailed => 'ಇನ್ನಷ್ಟು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get commonPageNotFound => 'ಪುಟ ಸಿಗಲಿಲ್ಲ';

  @override
  String get commonPageNotFoundBody => 'ಈ ಲಿಂಕ್ ಹಳೆಯದಾಗಿರಬಹುದು ಅಥವಾ ತಪ್ಪಾಗಿ ಟೈಪ್ ಆಗಿರಬಹುದು.';

  @override
  String get commonMaintenance => 'ಕೆಲವೇ ನಿಮಿಷಗಳಲ್ಲಿ ಮರಳಿ ಬರುತ್ತೇವೆ.';

  @override
  String get apiUploadFailed => 'ಅಪ್‌ಲೋಡ್ ವಿಫಲವಾಯಿತು. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get apiFileLoadFailed => 'ಫೈಲ್ ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get apiTimeout => 'ಸರ್ವರ್ ತುಂಬಾ ಸಮಯ ತೆಗೆದುಕೊಂಡಿತು. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get apiNoConnection => 'ಸರ್ವರ್ ತಲುಪಲಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get fmtJustNow => 'ಈಗಷ್ಟೇ';

  @override
  String fmtMinAgo(int n) {
    return '$n ನಿಮಿಷ ಹಿಂದೆ';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n ಗಂ ಹಿಂದೆ';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n ದಿ ಹಿಂದೆ';
  }

  @override
  String get fmtMonths => 'ಜನ,ಫೆಬ್ರ,ಮಾರ್ಚ್,ಏಪ್ರಿ,ಮೇ,ಜೂನ್,ಜುಲೈ,ಆಗ,ಸೆಪ್ಟೆಂ,ಅಕ್ಟೋ,ನವೆಂ,ಡಿಸೆಂ';

  @override
  String get fmtFresher => 'ಫ್ರೆಶರ್';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ ವರ್ಷ';
  }

  @override
  String fmtYears(int n) {
    return '$n ವರ್ಷ';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max ವರ್ಷ';
  }

  @override
  String valEnter(String label) {
    return '$label ನಮೂದಿಸಿ.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label ಕನಿಷ್ಠ $min ಅಕ್ಷರಗಳಿರಬೇಕು.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label ಗರಿಷ್ಠ $max ಅಕ್ಷರಗಳಿರಬಹುದು.';
  }

  @override
  String get valYourName => 'ನಿಮ್ಮ ಹೆಸರು';

  @override
  String get valEmailEmpty => 'ನಿಮ್ಮ ಇಮೇಲ್ ನಮೂದಿಸಿ.';

  @override
  String get valEmailLong => 'ಈ ಇಮೇಲ್ ತುಂಬಾ ಉದ್ದವಾಗಿದೆ.';

  @override
  String get valEmailBad => 'ಸರಿಯಾದ ಇಮೇಲ್ ನಮೂದಿಸಿ, ಉದಾ. name@example.com.';

  @override
  String get valPhoneEmpty => 'ನಿಮ್ಮ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ.';

  @override
  String valPhoneBad(String example) {
    return 'ಸರಿಯಾದ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ, ಉದಾ. $example.';
  }

  @override
  String get valPasswordEmpty => 'ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String valPasswordMin(int n) {
    return 'ಕನಿಷ್ಠ $n ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ.';
  }

  @override
  String valPasswordMax(int n) {
    return 'ಗರಿಷ್ಠ $n ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ.';
  }

  @override
  String get valPasswordRepeat => 'ಒಂದೇ ಅಕ್ಷರ ಮತ್ತೆ ಮತ್ತೆ ಬೇಡ, ವಿವಿಧ ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ.';

  @override
  String get valLoginPasswordEmpty => 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String get valLoginWrong => 'ಇಮೇಲ್, ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಅಥವಾ ಪಾಸ್‌ವರ್ಡ್ ತಪ್ಪಾಗಿದೆ.';

  @override
  String get valIdentifierEmpty => 'ನಿಮ್ಮ ಇಮೇಲ್ ಅಥವಾ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ.';

  @override
  String get valIdentifierLong => 'ನಿಮ್ಮ ಇಮೇಲ್ ಅಥವಾ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಗರಿಷ್ಠ 254 ಅಕ್ಷರಗಳಿರಬಹುದು.';

  @override
  String get valOtpEmpty => 'ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String valOtpBad(int n) {
    return '$n ಅಂಕಿಯ ಕೋಡ್ ನಮೂದಿಸಿ.';
  }

  @override
  String attrAsText(String label) {
    return '$label ಅನ್ನು ಪಠ್ಯವಾಗಿ ನಮೂದಿಸಿ.';
  }

  @override
  String attrAsNumber(String label) {
    return '$label ಅನ್ನು ಸಂಖ್ಯೆಯಾಗಿ ನಮೂದಿಸಿ.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label ಅನ್ನು ವರ್ಷವಾಗಿ ನಮೂದಿಸಿ, ಉದಾ. $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$label ಅನ್ನು ಇಂದ ಮತ್ತು ವರೆಗೆ ಎಂದು ನಮೂದಿಸಿ.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label ಅನ್ನು ಸಂಖ್ಯೆಗಳಾಗಿ ನಮೂದಿಸಿ.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label ನಲ್ಲಿ \"ಇಂದ\" ಮೌಲ್ಯ \"ವರೆಗೆ\" ಗಿಂತ ಹೆಚ್ಚಿರಬಾರದು.';
  }

  @override
  String attrPickOne(String label) {
    return '$label ಗಾಗಿ ಒಂದು ಆಯ್ಕೆಯನ್ನು ಆರಿಸಿ.';
  }

  @override
  String attrPickListed(String label) {
    return '$label ಗಾಗಿ ಪಟ್ಟಿಯಲ್ಲಿರುವ ಆಯ್ಕೆಗಳನ್ನು ಮಾತ್ರ ಆರಿಸಿ.';
  }

  @override
  String attrYesNo(String label) {
    return '$label ಗಾಗಿ ಹೌದು ಅಥವಾ ಇಲ್ಲ ಆರಿಸಿ.';
  }

  @override
  String attrAsDate(String label) {
    return '$label ಅನ್ನು ದಿನಾಂಕವಾಗಿ ನಮೂದಿಸಿ.';
  }

  @override
  String attrPick(String label) {
    return '$label ಆರಿಸಿ.';
  }

  @override
  String get navHome => 'ಮುಖಪುಟ';

  @override
  String get navJobs => 'ಉದ್ಯೋಗಗಳು';

  @override
  String get navPost => 'ಪೋಸ್ಟ್';

  @override
  String get navChats => 'ಚಾಟ್‌ಗಳು';

  @override
  String get navAccount => 'ಖಾತೆ';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count ಓದದವು';
  }

  @override
  String get accountNotSignedIn => 'ನೀವು ಸೈನ್ ಇನ್ ಆಗಿಲ್ಲ';

  @override
  String get accountSignInPitch => 'ಅರ್ಜಿ ಹಾಕಲು, ಜಾಹೀರಾತು ಸೇವ್ ಮಾಡಲು ಮತ್ತು ಚಾಟ್ ಮಾಡಲು ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get accountMyApplications => 'ನನ್ನ ಅರ್ಜಿಗಳು';

  @override
  String get accountSavedJobs => 'ಸೇವ್ ಮಾಡಿದ ಉದ್ಯೋಗಗಳು';

  @override
  String get accountSavedAds => 'ಸೇವ್ ಮಾಡಿದ ಜಾಹೀರಾತುಗಳು';

  @override
  String get accountMyAds => 'ನನ್ನ ಜಾಹೀರಾತುಗಳು';

  @override
  String get accountMyLocalJobs => 'ನನ್ನ ಸ್ಥಳೀಯ ಕೆಲಸಗಳು';

  @override
  String get accountHelp => 'ಸಹಾಯ ಮತ್ತು ಬೆಂಬಲ';

  @override
  String get accountSafety => 'ಸುರಕ್ಷತಾ ಸಲಹೆಗಳು';

  @override
  String get accountDisclaimer => 'ಹಕ್ಕು ನಿರಾಕರಣೆ ಮತ್ತು ಮೂಲಗಳು';

  @override
  String get accountPrivacyPolicy => 'ಗೌಪ್ಯತಾ ನೀತಿ';

  @override
  String get accountTerms => 'ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳು';

  @override
  String get accountProfile => 'ಪ್ರೊಫೈಲ್';

  @override
  String get accountRewards => 'ಕಾಯಿನ್‌ಗಳು ಮತ್ತು ಬಹುಮಾನಗಳು';

  @override
  String get accountContact => 'ಫೋನ್ ಮತ್ತು ಇಮೇಲ್';

  @override
  String get accountPassword => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get accountSessions => 'ನೀವು ಎಲ್ಲಿ ಲಾಗ್ ಇನ್ ಆಗಿದ್ದೀರಿ';

  @override
  String get accountNotifications => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get accountPrivacy => 'ಗೌಪ್ಯತೆ';

  @override
  String get accountDelete => 'ಖಾತೆ ಅಳಿಸಿ';

  @override
  String get accountSignOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get accountSignOutQ => 'ಸೈನ್ ಔಟ್ ಮಾಡಬೇಕೇ?';

  @override
  String get accountSignOutBody => 'ನೀವು ಯಾವಾಗ ಬೇಕಾದರೂ ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಬಹುದು.';

  @override
  String get accountSignedOut => 'ಸೈನ್ ಔಟ್ ಆಗಿದೆ';

  @override
  String get accountAppearance => 'ಗೋಚರತೆ';

  @override
  String get accountThemeAuto => 'ಆಟೋ';

  @override
  String get accountThemeLight => 'ಲೈಟ್';

  @override
  String get accountThemeDark => 'ಡಾರ್ಕ್';

  @override
  String get accountLanguage => 'ಭಾಷೆ';

  @override
  String get accountLanguageSystem => 'ಆಟೋ';

  @override
  String accountUnreadTooltip(int count) {
    return 'ಖಾತೆ, $count ಓದದ ಅಧಿಸೂಚನೆಗಳು';
  }

  @override
  String get pushTitle => 'ಈ ಸಾಧನದಲ್ಲಿ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get pushOffBody => 'ಹೊಸ ಮೆಸೇಜ್, ಅರ್ಜಿ ಮತ್ತು ಅಲರ್ಟ್‌ಗಳನ್ನು ಇಲ್ಲೇ ತಿಳಿಯಿರಿ, ಆ್ಯಪ್ ಮುಚ್ಚಿದ್ದರೂ ಸಹ.';

  @override
  String get pushOnBody => 'ಆನ್ ಆಗಿದೆ. ಕೆಳಗೆ ಆ್ಯಪ್‌ನಲ್ಲಿ ಟಿಕ್ ಮಾಡಿದ ಪ್ರತಿ ವಿಷಯ ಈ ಸಾಧನದಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get pushTurnOn => 'ಆನ್ ಮಾಡಿ';

  @override
  String get pushTurnOff => 'ಆಫ್ ಮಾಡಿ';

  @override
  String get pushBlocked => 'ಈ ಫೋನ್‌ನಲ್ಲಿ QuikJob ಅಧಿಸೂಚನೆಗಳು ಆಫ್ ಆಗಿವೆ. ಫೋನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಅನುಮತಿಸಿ.';

  @override
  String get pushOpenSettings => 'ಫೋನ್ ಸೆಟ್ಟಿಂಗ್ ತೆರೆಯಿರಿ';

  @override
  String get pushFailed => 'ಇದನ್ನು ಬದಲಿಸಲು ಆಗಲಿಲ್ಲ. ಇಂಟರ್ನೆಟ್ ನೋಡಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get notifTitle => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get notifLoginTitle => 'ನಿಮ್ಮ ಅಧಿಸೂಚನೆಗಳನ್ನು ನೋಡಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ';

  @override
  String get notifEmptyBody => 'ನಿಮ್ಮ ಜಾಹೀರಾತುಗಳು, ಸ್ಥಳೀಯ ಕೆಲಸಗಳು, ಅರ್ಜಿಗಳು, ಆಫರ್‌ಗಳು ಮತ್ತು ಕಾಯಿನ್‌ಗಳ ಅಪ್‌ಡೇಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get notifNothingUnread => 'ಓದದ್ದು ಏನೂ ಇಲ್ಲ';

  @override
  String get notifReadEverything => 'ನೀವು ಎಲ್ಲವನ್ನೂ ಓದಿದ್ದೀರಿ.';

  @override
  String get notifEmptyTitle => 'ಇನ್ನೂ ಅಧಿಸೂಚನೆಗಳಿಲ್ಲ';

  @override
  String get notifMarkAllRead => 'ಎಲ್ಲವನ್ನೂ ಓದಿದಂತೆ ಗುರುತಿಸಿ';

  @override
  String get notifSettings => 'ಅಧಿಸೂಚನೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String notifUnreadCount(int count) {
    return '$count ಓದದವು';
  }

  @override
  String get notifAll => 'ಎಲ್ಲಾ';

  @override
  String get notifUnread => 'ಓದದವು';

  @override
  String get notifToday => 'ಇಂದು';

  @override
  String get notifEarlier => 'ಹಿಂದಿನವು';

  @override
  String attrAtLeast(String label, String value) {
    return '$label ಕನಿಷ್ಠ $value ಇರಬೇಕು.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label ಗರಿಷ್ಠ $value ಇರಬಹುದು.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName ಅಪ್‌ಡೇಟ್ ಆಗುತ್ತಿದೆ';
  }

  @override
  String get adsBuySellRent => 'ಖರೀದಿಸಿ, ಮಾರಿ ಮತ್ತು ಬಾಡಿಗೆಗೆ ಕೊಡಿ';

  @override
  String get adsSearchHint => 'ಕಾರು, ಫೋನ್, ಫ್ಲಾಟ್ ಹುಡುಕಿ…';

  @override
  String get adsClearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಜಾಹೀರಾತುಗಳು', one: '$count ಜಾಹೀರಾತು', zero: '$count ಜಾಹೀರಾತುಗಳು');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'ಯಾವುದೇ ಜಾಹೀರಾತು ಹೊಂದಿಕೆಯಾಗಿಲ್ಲ';

  @override
  String get adsNoMatchBody => 'ಬೇರೆ ಹುಡುಕಾಟ ಅಥವಾ ಕಡಿಮೆ ಫಿಲ್ಟರ್‌ಗಳನ್ನು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get adsSold => 'ಮಾರಾಟವಾಗಿದೆ';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago ಪೋಸ್ಟ್ ಮಾಡಲಾಗಿದೆ · $views ವೀಕ್ಷಣೆಗಳು';
  }

  @override
  String get adsKeyDetails => 'ಮುಖ್ಯ ವಿವರಗಳು';

  @override
  String get adsDescription => 'ವಿವರಣೆ';

  @override
  String get adsSeller => 'ಮಾರಾಟಗಾರ';

  @override
  String get adsSafetyTip =>
      'ಸುರಕ್ಷಿತವಾಗಿರಿ: ಸಾರ್ವಜನಿಕ ಸ್ಥಳದಲ್ಲಿ ಭೇಟಿಯಾಗಿ ಮತ್ತು ಹಣ ಕೊಡುವ ಮೊದಲು ವಸ್ತುವನ್ನು ಪರಿಶೀಲಿಸಿ. ನೀವು ಭೇಟಿಯಾಗದವರಿಗೆ ಆನ್‌ಲೈನ್‌ನಲ್ಲಿ ಟೋಕನ್ ಹಣ ಎಂದಿಗೂ ಕೊಡಬೇಡಿ.';

  @override
  String get adsSimilar => 'ಇದೇ ರೀತಿಯ ಜಾಹೀರಾತುಗಳು';

  @override
  String adsPhotoOf(int n, int total) {
    return '$total ರಲ್ಲಿ $nನೇ ಫೋಟೋ';
  }

  @override
  String adsMemberSince(String date) {
    return '$date ರಿಂದ ಸದಸ್ಯರು';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಲೈವ್ ಜಾಹೀರಾತುಗಳು',
      one: '$count ಲೈವ್ ಜಾಹೀರಾತು',
      zero: '$count ಲೈವ್ ಜಾಹೀರಾತುಗಳು',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'ಫೋನ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get adsSavedMsg => 'ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get adsNoNumber => 'ಈ ಮಾರಾಟಗಾರರು ಸಂಖ್ಯೆ ಹಂಚಿಕೊಂಡಿಲ್ಲ. ಬದಲಿಗೆ ಅವರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ.';

  @override
  String adsCallNumber(String phone) {
    return '$phone ಗೆ ಕರೆ ಮಾಡಿ';
  }

  @override
  String get adsRemoveFromSaved => 'ಸೇವ್ ಮಾಡಿದ್ದರಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String get adsCall => 'ಕರೆ';

  @override
  String get adsChat => 'ಚಾಟ್';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಜಾಹೀರಾತುಗಳು', one: '$count ಜಾಹೀರಾತು', zero: '$count ಜಾಹೀರಾತುಗಳು');
    return '$_temp0 · ನಿರ್ವಹಿಸಿ, ನವೀಕರಿಸಿ ಮತ್ತು ಮಾರಾಟವಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';
  }

  @override
  String get adsMyAdsIntro => 'ನಿಮ್ಮ ಜಾಹೀರಾತುಗಳನ್ನು ಪೋಸ್ಟ್ ಮಾಡಿ, ನಿರ್ವಹಿಸಿ ಮತ್ತು ನವೀಕರಿಸಿ';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" ಶೀಘ್ರದಲ್ಲೇ ಮುಕ್ತಾಯವಾಗುತ್ತದೆ';
  }

  @override
  String get adsRenewToKeep => 'ಪಟ್ಟಿಯಲ್ಲಿ ಉಳಿಸಲು ಉಚಿತವಾಗಿ ನವೀಕರಿಸಿ.';

  @override
  String get adsPostAnAd => 'ಜಾಹೀರಾತು ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get adsNothingHere => 'ಇಲ್ಲಿ ಏನೂ ಇಲ್ಲ';

  @override
  String get adsNoneYet => 'ನೀವು ಇನ್ನೂ ಯಾವುದೇ ಜಾಹೀರಾತು ಪೋಸ್ಟ್ ಮಾಡಿಲ್ಲ';

  @override
  String get adsSoldEmpty => 'ನೀವು ಮಾರಾಟವಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿದ ಜಾಹೀರಾತುಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get adsStatusEmpty => 'ಈ ಸ್ಥಿತಿಯಲ್ಲಿ ಯಾವುದೇ ಜಾಹೀರಾತು ಇಲ್ಲ. ಬೇರೆ ಟ್ಯಾಬ್ ಆರಿಸಿ.';

  @override
  String get adsNoneYetBody => 'ಜಾಹೀರಾತು ಪೋಸ್ಟ್ ಮಾಡಿ: ಇದು ಉಚಿತ ಮತ್ತು ಒಂದು ನಿಮಿಷ ಸಾಕು.';

  @override
  String get adsShowAll => 'ಎಲ್ಲಾ ಜಾಹೀರಾತುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get adsActPublish => 'ಪ್ರಕಟಿಸಿ';

  @override
  String get adsActPublishDone => 'ಕಳುಹಿಸಲಾಗಿದೆ. ತ್ವರಿತ ಪರಿಶೀಲನೆಯ ನಂತರ ಲೈವ್ ಆಗುತ್ತದೆ.';

  @override
  String get adsActRenew => 'ಉಚಿತವಾಗಿ ನವೀಕರಿಸಿ';

  @override
  String get adsActRenewDone => 'ನವೀಕರಿಸಲಾಗಿದೆ.';

  @override
  String get adsActSold => 'ಮಾರಾಟವಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get adsActSoldDone => 'ಮಾರಾಟವಾಗಿದೆ ಎಂದು ಗುರುತಿಸಲಾಗಿದೆ.';

  @override
  String get adsActRented => 'ಬಾಡಿಗೆಗೆ ಹೋಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get adsActRentedDone => 'ಬಾಡಿಗೆಗೆ ಹೋಗಿದೆ ಎಂದು ಗುರುತಿಸಲಾಗಿದೆ.';

  @override
  String get adsActPause => 'ಸದ್ಯಕ್ಕೆ ಮರೆಮಾಡಿ';

  @override
  String get adsActPauseDone => 'ಮರೆಮಾಡಲಾಗಿದೆ. ನಿಮಗೆ ಮಾತ್ರ ಕಾಣುತ್ತದೆ.';

  @override
  String get adsActResume => 'ಮತ್ತೆ ತೋರಿಸಿ';

  @override
  String get adsActResumeDone => 'ಮತ್ತೆ ಕಾಣುತ್ತಿದೆ.';

  @override
  String get adsActDeleteDone => 'ಅಳಿಸಲಾಗಿದೆ.';

  @override
  String get adsDeleteQ => 'ಈ ಜಾಹೀರಾತನ್ನು ಅಳಿಸಬೇಕೇ?';

  @override
  String get adsDeleteBody =>
      'ಇದು ಖರೀದಿದಾರರಿಗೆ ತಕ್ಷಣ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತದೆ ಮತ್ತು ಮರಳಿ ತರಲಾಗುವುದಿಲ್ಲ. ಅಳಿಸಿದ ಜಾಹೀರಾತು ಕೂಡ ನಿಮ್ಮ ಉಚಿತ ಜಾಹೀರಾತುಗಳಲ್ಲಿ ಎಣಿಕೆಯಾಗುತ್ತದೆ.';

  @override
  String get adsKeepIt => 'ಇರಲಿ';

  @override
  String get adsDeleteAd => 'ಜಾಹೀರಾತು ಅಳಿಸಿ';

  @override
  String get adsMarkSoldQ => 'ಮಾರಾಟವಾಗಿದೆ ಎಂದು ಗುರುತಿಸಬೇಕೇ?';

  @override
  String get adsMarkRentedQ => 'ಬಾಡಿಗೆಗೆ ಹೋಗಿದೆ ಎಂದು ಗುರುತಿಸಬೇಕೇ?';

  @override
  String get adsSoldWhere => 'ಇದು ಎಲ್ಲಿ ಮಾರಾಟವಾಯಿತು? ಮುಂದಿನ ಬಾರಿ ಉತ್ತಮ ಖರೀದಿದಾರರನ್ನು ತೋರಿಸಲು ಇದು ನಮಗೆ ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String adsEditToFix(String problems) {
    return '$problems ಸರಿಪಡಿಸಲು ಜಾಹೀರಾತನ್ನು ಎಡಿಟ್ ಮಾಡಿ.';
  }

  @override
  String get adsNoCity => 'ಇನ್ನೂ ನಗರ ಇಲ್ಲ';

  @override
  String adsPostedAgo(String ago) {
    return '$ago ಪೋಸ್ಟ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago ರಚಿಸಲಾಗಿದೆ';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ವೀಕ್ಷಣೆಗಳು', one: '$count ವೀಕ್ಷಣೆ', zero: '$count ವೀಕ್ಷಣೆಗಳು');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಚಾಟ್‌ಗಳು', one: '$count ಚಾಟ್', zero: '$count ಚಾಟ್‌ಗಳು');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಸೇವ್‌ಗಳು', one: '$count ಸೇವ್', zero: '$count ಸೇವ್‌ಗಳು');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'ಇಂದು ಮುಕ್ತಾಯವಾಗುತ್ತದೆ';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳಲ್ಲಿ ಮುಕ್ತಾಯ',
      one: '$count ದಿನದಲ್ಲಿ ಮುಕ್ತಾಯ',
      zero: '$count ದಿನಗಳಲ್ಲಿ ಮುಕ್ತಾಯ',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ದಿನಗಳು ಲೈವ್',
      one: 'ಇನ್ನೂ $count ದಿನ ಲೈವ್',
      zero: 'ಇನ್ನೂ $count ದಿನಗಳು ಲೈವ್',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'ನಮ್ಮ ತಂಡ ತೆಗೆದುಹಾಕಿದೆ.';

  @override
  String get adsFixAndPublish => 'ಸರಿಪಡಿಸಿ ಮತ್ತೆ ಪ್ರಕಟಿಸಿ.';

  @override
  String get adsPendingNote => 'ನಮ್ಮ ತಂಡ ಹೊಸ ಜಾಹೀರಾತುಗಳನ್ನು ಬೇಗ ಪರಿಶೀಲಿಸುತ್ತದೆ. ಲೈವ್ ಆದಾಗ ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get adsEdit => 'ಸಂಪಾದಿಸಿ';

  @override
  String get adsPickCategory => 'ವರ್ಗವನ್ನು ಆರಿಸಿ.';

  @override
  String get adsLabelTitle => 'ಜಾಹೀರಾತಿನ ಶೀರ್ಷಿಕೆ';

  @override
  String get adsLabelDescription => 'ವಿವರಣೆ';

  @override
  String get adsPhotosUploading => 'ಫೋಟೋಗಳು ಅಪ್‌ಲೋಡ್ ಆಗುವವರೆಗೆ ಕಾಯಿರಿ.';

  @override
  String get adsPhotosFailed => 'ಅಪ್‌ಲೋಡ್ ಆಗದ ಫೋಟೋಗಳನ್ನು ತೆಗೆದುಹಾಕಿ, ಅಥವಾ ಮತ್ತೆ ಸೇರಿಸಿ.';

  @override
  String adsPhotosMax(int max) {
    return 'ಗರಿಷ್ಠ $max ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಕನಿಷ್ಠ $count ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ.',
      one: 'ಕನಿಷ್ಠ $count ಫೋಟೋ ಸೇರಿಸಿ.',
      zero: 'ಕನಿಷ್ಠ $count ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'ಬೆಲೆ ನಮೂದಿಸಿ.';

  @override
  String get adsPickCity => 'ಪಟ್ಟಿಯಿಂದ ನಗರವನ್ನು ಆರಿಸಿ.';

  @override
  String get adsStepCategory => 'ವರ್ಗ';

  @override
  String get adsStepCategoryHead => 'ನೀವು ಏನನ್ನು ಪೋಸ್ಟ್ ಮಾಡುತ್ತಿದ್ದೀರಿ?';

  @override
  String get adsStepDetails => 'ವಿವರಗಳು';

  @override
  String get adsStepDetailsHead => 'ನೀವು ಮಾರುತ್ತಿರುವುದನ್ನು ವಿವರಿಸಿ';

  @override
  String get adsStepPhotos => 'ಫೋಟೋಗಳು';

  @override
  String get adsAddPhotos => 'ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get adsStepPrice => 'ಬೆಲೆ ಮತ್ತು ಸ್ಥಳ';

  @override
  String get adsStepPriceHead => 'ಬೆಲೆ ಮತ್ತು ಸ್ಥಳವನ್ನು ಹೊಂದಿಸಿ';

  @override
  String get adsStepReview => 'ವಿಮರ್ಶೆ';

  @override
  String get adsStepReviewHead => 'ನಿಮ್ಮ ಜಾಹೀರಾತನ್ನು ಪರಿಶೀಲಿಸಿ';

  @override
  String get adsPostFree => 'ಉಚಿತ ಜಾಹೀರಾತು ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get adsEditYourAd => 'ನಿಮ್ಮ ಜಾಹೀರಾತನ್ನು ಎಡಿಟ್ ಮಾಡಿ';

  @override
  String get adsFieldsFailed => 'ಈ ವರ್ಗದ ಫೀಲ್ಡ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get adsFieldsLoading => 'ಈ ವರ್ಗದ ಫೀಲ್ಡ್‌ಗಳು ಲೋಡ್ ಆಗುತ್ತಿವೆ…';

  @override
  String get adsPhotosOpenFailed => 'ನಿಮ್ಮ ಫೋಟೋಗಳನ್ನು ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String adsPhotosUpTo(int max) {
    return 'ಒಂದು ಜಾಹೀರಾತಿಗೆ ಗರಿಷ್ಠ $max ಫೋಟೋಗಳು.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types ಫೋಟೋ ಬಳಸಿ.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: ಒಂದು ಫೋಟೋ ಗರಿಷ್ಠ $mb MB ಇರಬಹುದು.';
  }

  @override
  String get adsFileEmpty => 'ಫೈಲ್ ಖಾಲಿಯಾಗಿದೆ.';

  @override
  String get adsSetCover => 'ಕವರ್ ಫೋಟೋ ಆಗಿ ಹೊಂದಿಸಲಾಗಿದೆ.';

  @override
  String adsMovedTo(int n) {
    return '$nನೇ ಸ್ಥಾನಕ್ಕೆ ಸರಿಸಲಾಗಿದೆ.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'ಹಂತ $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'ಹಂತ $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'ಸುಮಾರು ಒಂದು ನಿಮಿಷ ಸಾಕು';

  @override
  String get adsLimitHit => 'ನಿಮ್ಮ ಉಚಿತ ಜಾಹೀರಾತು ಮಿತಿ ತಲುಪಿದ್ದೀರಿ';

  @override
  String get adsPleaseCheck => 'ದಯವಿಟ್ಟು ನಿಮ್ಮ ಜಾಹೀರಾತನ್ನು ಪರಿಶೀಲಿಸಿ';

  @override
  String get adsGoToMyAds => 'ನನ್ನ ಜಾಹೀರಾತುಗಳಿಗೆ ಹೋಗಿ';

  @override
  String get adsSaveChanges => 'ಬದಲಾವಣೆಗಳನ್ನು ಸೇವ್ ಮಾಡಿ';

  @override
  String get adsSaveDraft => 'ಡ್ರಾಫ್ಟ್ ಆಗಿ ಸೇವ್ ಮಾಡಿ';

  @override
  String get adsPublishAd => 'ಜಾಹೀರಾತು ಪ್ರಕಟಿಸಿ';

  @override
  String get adsContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get adsChange => 'ಬದಲಾಯಿಸಿ';

  @override
  String get adsChangeCategory => 'ವರ್ಗ ಬದಲಿಸಿ';

  @override
  String get adsTitleLabel => 'ಜಾಹೀರಾತಿನ ಶೀರ್ಷಿಕೆ *';

  @override
  String get adsTitleHint => 'ಬ್ರ್ಯಾಂಡ್, ಮಾಡೆಲ್ ಮತ್ತು ಖರೀದಿದಾರರು ಹುಡುಕುವ ಮುಖ್ಯ ವಿಷಯ';

  @override
  String get adsCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get adsFieldsFailedTitle => 'ಈ ವರ್ಗದ ಫೀಲ್ಡ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ';

  @override
  String get adsDetailsLoading => 'ಈ ವರ್ಗದ ವಿವರಗಳು ಲೋಡ್ ಆಗುತ್ತಿವೆ…';

  @override
  String get adsDescriptionLabel => 'ವಿವರಣೆ *';

  @override
  String get adsDescriptionHint => 'ಸ್ಥಿತಿ, ಎಷ್ಟು ಹಳೆಯದು, ಏನೆಲ್ಲಾ ಸೇರಿದೆ, ಯಾಕೆ ಮಾರುತ್ತಿದ್ದೀರಿ';

  @override
  String get adsDescriptionHelp => 'ಫೋನ್ ಸಂಖ್ಯೆ ಸೇರಿಸಬೇಡಿ: ಖರೀದಿದಾರರು ಚಾಟ್ ಮೂಲಕ ಸುರಕ್ಷಿತವಾಗಿ ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತಾರೆ.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'ಕನಿಷ್ಠ $min ಅಕ್ಷರಗಳು. ಫೋನ್ ಸಂಖ್ಯೆ ಸೇರಿಸಬೇಡಿ: ಖರೀದಿದಾರರು ಚಾಟ್ ಮೂಲಕ ಸುರಕ್ಷಿತವಾಗಿ ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತಾರೆ.';
  }

  @override
  String adsPhotosIntro(int max) {
    return 'ಗರಿಷ್ಠ $max ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ. ಮೊದಲ ಫೋಟೋ ಕವರ್ ಆಗಿರುತ್ತದೆ.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return 'ಕನಿಷ್ಠ $min, ಗರಿಷ್ಠ $max ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ. ಮೊದಲ ಫೋಟೋ ಕವರ್ ಆಗಿರುತ್ತದೆ.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ, $max ರಲ್ಲಿ $count ಸೇರಿಸಲಾಗಿದೆ';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max ಸೇರಿಸಲಾಗಿದೆ';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · ಪ್ರತಿಯೊಂದೂ ಗರಿಷ್ಠ $mb MB. ಕ್ರಮ ಬದಲಿಸಲು ಬಾಣಗಳನ್ನು ಬಳಸಿ; ಮೊದಲ ಫೋಟೋ ಕವರ್ ಆಗಿರುತ್ತದೆ.';
  }

  @override
  String get adsPrice => 'ಬೆಲೆ';

  @override
  String get adsAmountLabel => 'ಮೊತ್ತ *';

  @override
  String get adsPriceIsFor => 'ಬೆಲೆ ಇದಕ್ಕಾಗಿ';

  @override
  String get adsYouAre => 'ನೀವು';

  @override
  String get adsYouAreHint => 'ಐಚ್ಛಿಕ. ಖಾಲಿ ಬಿಟ್ಟರೆ, ನಿಮ್ಮ ಖಾತೆಯ ಪ್ರಕಾರವನ್ನು ಬಳಸುತ್ತೇವೆ.';

  @override
  String get adsCity => 'ನಗರ';

  @override
  String get adsCityHint => 'ನಿಮ್ಮ ನಗರವನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get adsLocality => 'ಪ್ರದೇಶ ಅಥವಾ ಬಡಾವಣೆ';

  @override
  String get adsLocalityHint => 'ಐಚ್ಛಿಕ, ಉದಾ. ನಿಮ್ಮ ಪ್ರದೇಶ';

  @override
  String get adsAreaNote => 'ಖರೀದಿದಾರರಿಗೆ ಪ್ರದೇಶ ಮಾತ್ರ ಕಾಣುತ್ತದೆ, ನಿಮ್ಮ ನಿಖರ ವಿಳಾಸ ಎಂದಿಗೂ ಅಲ್ಲ.';

  @override
  String get adsYes => 'ಹೌದು';

  @override
  String get adsNo => 'ಇಲ್ಲ';

  @override
  String get adsTitle => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get adsPlace => 'ಸ್ಥಳ';

  @override
  String get adsNoneYetShort => 'ಇನ್ನೂ ಇಲ್ಲ';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಫೋಟೋಗಳು', one: '$count ಫೋಟೋ', zero: '$count ಫೋಟೋಗಳು');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'ಹೆಚ್ಚಿನ ಜಾಹೀರಾತುಗಳು ತಕ್ಷಣ ಲೈವ್ ಆಗುತ್ತವೆ; ಕೆಲವನ್ನು ಮೊದಲು ನಮ್ಮ ತಂಡ ಪರಿಶೀಲಿಸುತ್ತದೆ.';

  @override
  String get adsReviewNote => 'ನಮ್ಮ ತಂಡ ಪ್ರತಿ ಜಾಹೀರಾತನ್ನು ಮೊದಲು ಪರಿಶೀಲಿಸುತ್ತದೆ, ಸಾಮಾನ್ಯವಾಗಿ 30 ನಿಮಿಷಗಳಲ್ಲಿ.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ವರ್ಗಗಳು', one: '$count ವರ್ಗ', zero: '$count ವರ್ಗಗಳು');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'ಫೋಟೋ $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'ಫೋಟೋ $n, ಕವರ್';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, ಅಪ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, ವಿಫಲವಾಯಿತು: $error';
  }

  @override
  String get adsUploadFailed => 'ಅಪ್‌ಲೋಡ್ ವಿಫಲವಾಗಿದೆ';

  @override
  String get adsCover => 'ಕವರ್';

  @override
  String get adsUploading => 'ಅಪ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String adsRemovePhoto(int n) {
    return 'ಫೋಟೋ $n ತೆಗೆದುಹಾಕಿ';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'ಫೋಟೋ $n ಅನ್ನು ಮುಂದಕ್ಕೆ ಸರಿಸಿ';
  }

  @override
  String adsMakeCover(int n) {
    return 'ಫೋಟೋ $n ಅನ್ನು ಕವರ್ ಮಾಡಿ';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'ಫೋಟೋ $n ಅನ್ನು ಹಿಂದಕ್ಕೆ ಸರಿಸಿ';
  }

  @override
  String get adsDoneDraft => 'ಡ್ರಾಫ್ಟ್ ಆಗಿ ಸೇವ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get adsDoneChangesLive => 'ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಲೈವ್ ಆಗಿವೆ';

  @override
  String get adsDoneLive => 'ನಿಮ್ಮ ಜಾಹೀರಾತು ಲೈವ್ ಆಗಿದೆ';

  @override
  String get adsDoneChangesReview => 'ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಪರಿಶೀಲನೆಯಲ್ಲಿವೆ';

  @override
  String get adsDoneReview => 'ನಿಮ್ಮ ಜಾಹೀರಾತು ಪರಿಶೀಲನೆಯಲ್ಲಿದೆ';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" ಸೇವ್ ಆಗಿದೆ. ನೀವು ಸಿದ್ಧರಾದಾಗ ನನ್ನ ಜಾಹೀರಾತುಗಳಿಂದ ಪ್ರಕಟಿಸಿ.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" ಈಗ ಖರೀದಿದಾರರಿಗೆ ಕಾಣುತ್ತಿದೆ.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" ತ್ವರಿತ ಪರಿಶೀಲನೆಯ ನಂತರ ಲೈವ್ ಆಗುತ್ತದೆ. ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';
  }

  @override
  String get adsDoneSaved => 'ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get adsDonePassed => 'ಪಾಸ್ ಆಗಿದೆ';

  @override
  String get adsDoneAfterPublish => 'ನೀವು ಪ್ರಕಟಿಸಿದ ನಂತರ';

  @override
  String get adsDoneWithin30 => 'ಸಾಮಾನ್ಯವಾಗಿ 30 ನಿಮಿಷಗಳಲ್ಲಿ';

  @override
  String get adsDoneLiveStep => 'ಲೈವ್';

  @override
  String get adsDoneBuyersSee => 'ಖರೀದಿದಾರರು ನೋಡಬಹುದು';

  @override
  String get adsDoneThenBuyersSee => 'ನಂತರ ಖರೀದಿದಾರರು ನೋಡಬಹುದು';

  @override
  String get adsSeeYourAd => 'ನಿಮ್ಮ ಜಾಹೀರಾತು ನೋಡಿ';

  @override
  String get adsPostAnother => 'ಇನ್ನೊಂದು ಜಾಹೀರಾತು ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get savedRemoved => 'ಸೇವ್ ಮಾಡಿದ್ದರಿಂದ ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get savedTabAds => 'ಜಾಹೀರಾತುಗಳು';

  @override
  String get savedTabJobs => 'ಉದ್ಯೋಗಗಳು';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೇವ್ ಮಾಡಿದ ಜಾಹೀರಾತುಗಳು',
      one: '$count ಸೇವ್ ಮಾಡಿದ ಜಾಹೀರಾತು',
      zero: '$count ಸೇವ್ ಮಾಡಿದ ಜಾಹೀರಾತುಗಳು',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೇವ್ ಮಾಡಿದ ಉದ್ಯೋಗಗಳು',
      one: '$count ಸೇವ್ ಮಾಡಿದ ಉದ್ಯೋಗ',
      zero: '$count ಸೇವ್ ಮಾಡಿದ ಉದ್ಯೋಗಗಳು',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'ಉಳಿಸಲಾಗಿದೆ';

  @override
  String savedRemoveItem(String title) {
    return '$title ಅನ್ನು ಸೇವ್ ಮಾಡಿದ್ದರಿಂದ ತೆಗೆದುಹಾಕಿ';
  }

  @override
  String get savedNoAds => 'ಇನ್ನೂ ಯಾವುದೇ ಜಾಹೀರಾತು ಸೇವ್ ಮಾಡಿಲ್ಲ';

  @override
  String get savedNoAdsBody => 'ಯಾವುದೇ ಜಾಹೀರಾತಿನ ಹೃದಯ ಚಿಹ್ನೆ ಒತ್ತಿ, ಅದನ್ನು ಇಲ್ಲಿ ಇಟ್ಟು ನಂತರ ನೋಡಿ.';

  @override
  String get savedBrowseAds => 'ಜಾಹೀರಾತುಗಳನ್ನು ನೋಡಿ';

  @override
  String get savedNoJobs => 'ಇನ್ನೂ ಉಳಿಸಿದ ಉದ್ಯೋಗಗಳಿಲ್ಲ';

  @override
  String get savedNoJobsBody => 'ಉದ್ಯೋಗಗಳನ್ನು ಹೋಲಿಸಲು ಮತ್ತು ನಂತರ ಅರ್ಜಿ ಹಾಕಲು ಸೇವ್ ಮಾಡಿ.';

  @override
  String get savedFindJobs => 'ಉದ್ಯೋಗ ಹುಡುಕಿ';

  @override
  String get ljPayOnDiscussion => 'ಮಾತುಕತೆಯ ಮೇಲೆ ಸಂಬಳ';

  @override
  String get ljVerifiedNumber => 'ಪರಿಶೀಲಿಸಿದ ಸಂಖ್ಯೆ';

  @override
  String get ljUrgent => 'ತುರ್ತು';

  @override
  String get ljEnterAmount => 'ಮೊತ್ತ ನಮೂದಿಸಿ.';

  @override
  String get ljWholeAmounts => 'ಪೂರ್ಣ ಮೊತ್ತಗಳನ್ನು ಬಳಸಿ.';

  @override
  String ljTooSmall(int n) {
    return 'ತುಂಬಾ ಕಡಿಮೆ: ಸಂಖ್ಯೆ >=$n ಇರಬೇಕು';
  }

  @override
  String ljTooBig(int n) {
    return 'ತುಂಬಾ ಹೆಚ್ಚು: ಸಂಖ್ಯೆ <=$n ಇರಬೇಕು';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'ಕನಿಷ್ಠ $n ಅಕ್ಷರಗಳನ್ನು ಬರೆಯಿರಿ.';
  }

  @override
  String get ljPickKind => 'ಕೆಲಸದ ಪ್ರಕಾರವನ್ನು ಆರಿಸಿ.';

  @override
  String get ljLabelTitle => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get ljLabelDescription => 'ವಿವರಣೆ';

  @override
  String get ljLabelPosterName => 'ಉದ್ಯೋಗದಾತ ಅಥವಾ ಅಂಗಡಿಯ ಹೆಸರು';

  @override
  String get ljEnterOpenings => 'ಖಾಲಿ ಹುದ್ದೆಗಳ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ.';

  @override
  String ljMaxOpenings(int n) {
    return 'ಗರಿಷ್ಠ $n ಹುದ್ದೆಗಳು.';
  }

  @override
  String get ljLowestPayToo => 'ಕನಿಷ್ಠ ಸಂಬಳವನ್ನೂ ನಮೂದಿಸಿ, ಅಥವಾ ಎರಡನ್ನೂ ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get ljHighestBelowLowest => 'ಗರಿಷ್ಠ ಸಂಬಳ ಕನಿಷ್ಠಕ್ಕಿಂತ ಕಡಿಮೆ ಇರಬಾರದು.';

  @override
  String get ljPickCity => 'ಪಟ್ಟಿಯಿಂದ ನಗರವನ್ನು ಆರಿಸಿ.';

  @override
  String get ljListIntro => 'ನಿಮ್ಮ ಹತ್ತಿರದ ದಿನಗೂಲಿ ಮತ್ತು ತಿಂಗಳ ಕೆಲಸಗಳು. ಒಂದೇ ಟ್ಯಾಪ್‌ನಲ್ಲಿ ಕರೆ, WhatsApp ಅಥವಾ ಆಸಕ್ತಿ ತೋರಿಸಿ.';

  @override
  String get ljSearchHint => 'ಡ್ರೈವರ್, ಅಡುಗೆಯವರು, ಡೆಲಿವರಿ, ಸೆಕ್ಯುರಿಟಿ';

  @override
  String get ljClearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸ್ಥಳೀಯ ಕೆಲಸಗಳು',
      one: '$count ಸ್ಥಳೀಯ ಕೆಲಸ',
      zero: '$count ಸ್ಥಳೀಯ ಕೆಲಸಗಳು',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'ಯಾವುದೇ ಸ್ಥಳೀಯ ಕೆಲಸ ಹೊಂದಿಕೆಯಾಗಿಲ್ಲ';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" ಗೆ ಏನೂ ಸಿಗಲಿಲ್ಲ. ಚಿಕ್ಕ ಪದ ಅಥವಾ ಕಡಿಮೆ ಫಿಲ್ಟರ್‌ಗಳನ್ನು ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get ljTryFewerFilters => 'ಕಡಿಮೆ ಫಿಲ್ಟರ್‌ಗಳು ಅಥವಾ ಬೇರೆ ನಗರ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get ljReportJob => 'ಈ ಕೆಲಸವನ್ನು ವರದಿ ಮಾಡಿ';

  @override
  String get ljReportThanks => 'ಧನ್ಯವಾದಗಳು. ವರದಿಯಾದ ಕೆಲಸಗಳನ್ನು ನಮ್ಮ ತಂಡ ಪರಿಶೀಲಿಸಿ, ನಿಯಮ ಮುರಿಯುವವನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ.';

  @override
  String get ljErrNotOpen => 'ಈ ಕೆಲಸ ಈಗ ತೆರೆದಿಲ್ಲ. ಕೆಳಗಿನ ಇದೇ ರೀತಿಯ ಕೆಲಸಗಳನ್ನು ನೋಡಿ.';

  @override
  String get ljErrNoNumber => 'ಈ ಪೋಸ್ಟ್ ಮಾಡಿದವರು ಸಂಖ್ಯೆ ಹಂಚಿಕೊಂಡಿಲ್ಲ. \"ನನಗೆ ಆಸಕ್ತಿ ಇದೆ\" ಒತ್ತಿ, ಅವರು ನಿಮಗೆ ಕರೆ ಮಾಡಬಹುದು.';

  @override
  String get ljErrAlreadyInterested => 'ನೀವು ಈಗಾಗಲೇ ಆಸಕ್ತಿ ತೋರಿಸಿದ್ದೀರಿ. ಪೋಸ್ಟ್ ಮಾಡಿದವರ ಬಳಿ ನಿಮ್ಮ ಸಂಖ್ಯೆ ಇದೆ.';

  @override
  String get ljErrForbidden => 'ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಈಗ ಇದನ್ನು ಮಾಡಲಾಗುವುದಿಲ್ಲ. ಇದು ತಪ್ಪು ಎನಿಸಿದರೆ ಸಪೋರ್ಟ್ ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get ljFactPaid => 'ಸಂಬಳ';

  @override
  String get ljFactShift => 'ಶಿಫ್ಟ್';

  @override
  String get ljFactWorkers => 'ಕೆಲಸಗಾರರು';

  @override
  String get ljFactOpenings => 'ಖಾಲಿ ಹುದ್ದೆಗಳು';

  @override
  String get ljFactStarts => 'ಪ್ರಾರಂಭ';

  @override
  String ljOwnerNote(String status) {
    return 'ಇದು ನಿಮ್ಮ ಪೋಸ್ಟ್ ($status). ಕೆಲಸಗಾರರಿಗೆ ಇದು ಹೀಗೆ ಕಾಣುತ್ತದೆ.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'ಸಿಬ್ಬಂದಿ ಪೂರ್ವವೀಕ್ಷಣೆ: $status. ಈ ಪೋಸ್ಟ್ ಸಾರ್ವಜನಿಕವಲ್ಲ.';
  }

  @override
  String get ljFilled => 'ಭರ್ತಿಯಾಗಿದೆ. ಪೋಸ್ಟ್ ಮಾಡಿದವರು ಇದಕ್ಕೆ ಈಗ ಕರೆ ಸ್ವೀಕರಿಸುತ್ತಿಲ್ಲ.';

  @override
  String ljFilledOn(String date) {
    return '$date ರಂದು ಭರ್ತಿಯಾಗಿದೆ. ಪೋಸ್ಟ್ ಮಾಡಿದವರು ಇದಕ್ಕೆ ಈಗ ಕರೆ ಸ್ವೀಕರಿಸುತ್ತಿಲ್ಲ.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'ಈ ಪೋಸ್ಟ್ $status. ಪೋಸ್ಟ್ ಮಾಡಿದವರು ಇದಕ್ಕೆ ಈಗ ಕರೆ ಸ್ವೀಕರಿಸುತ್ತಿಲ್ಲ.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago ಪೋಸ್ಟ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ವೀಕ್ಷಣೆಗಳು', one: '$count ವೀಕ್ಷಣೆ', zero: '$count ವೀಕ್ಷಣೆಗಳು');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'ಕೆಲಸಗಾರರ ಬಗ್ಗೆ';

  @override
  String get ljAboutWork => 'ಕೆಲಸದ ಬಗ್ಗೆ';

  @override
  String get ljLocation => 'ಸ್ಥಳ';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · ನಿಖರ ವಿಳಾಸವನ್ನು ಕರೆಯಲ್ಲಿ ತಿಳಿಸಲಾಗುತ್ತದೆ';
  }

  @override
  String get ljPostedBy => 'ಪೋಸ್ಟ್ ಮಾಡಿದವರು';

  @override
  String get ljMobileVerified => 'ಮೊಬೈಲ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get ljMobileNotVerified => 'ಮೊಬೈಲ್ ಪರಿಶೀಲಿಸಿಲ್ಲ';

  @override
  String ljMemberSince(int year) {
    return '$year ರಿಂದ ಸದಸ್ಯರು';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಲೈವ್ ಪೋಸ್ಟ್‌ಗಳು',
      one: '$count ಲೈವ್ ಪೋಸ್ಟ್',
      zero: '$count ಲೈವ್ ಪೋಸ್ಟ್‌ಗಳು',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date ವರೆಗೆ ತೆರೆದಿದೆ';
  }

  @override
  String ljStaySafe(String site) {
    return 'ಸುರಕ್ಷಿತವಾಗಿರಿ: ಹಗಲಿನಲ್ಲಿ ಕೆಲಸದ ಸ್ಥಳದಲ್ಲೇ ಭೇಟಿಯಾಗಿ. ಕೆಲಸ ಪಡೆಯಲು ಶುಲ್ಕ, ಠೇವಣಿ ಅಥವಾ ಸಮವಸ್ತ್ರದ ಹಣ ಎಂದಿಗೂ ಕೊಡಬೇಡಿ. $site ಎಂದಿಗೂ OTP ಕೇಳುವುದಿಲ್ಲ.';
  }

  @override
  String get ljSimilarNear => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಇದೇ ರೀತಿಯ ಕೆಲಸಗಳು';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'ಡಯಲರ್ ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಸಂಖ್ಯೆ $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಸಂಖ್ಯೆ $phone';
  }

  @override
  String ljInterestSent(String name) {
    return '$name ಅವರ ಬಳಿ ಈಗ ನಿಮ್ಮ ಸಂಖ್ಯೆ ಇದೆ. ಹೆಚ್ಚಿನವರು ಒಂದು ದಿನದೊಳಗೆ ಕರೆ ಮಾಡುತ್ತಾರೆ.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'ಸಂಖ್ಯೆ ಮರೆಮಾಡಲಾಗಿದೆ: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'ಪೋಸ್ಟ್ ಮಾಡಿದವರ ಸಂಖ್ಯೆ: $phone';
  }

  @override
  String get ljChatPoster => 'ಪೋಸ್ಟ್ ಮಾಡಿದವರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ';

  @override
  String get ljSent => 'ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String get ljInterested => 'ಆಸಕ್ತಿ ಇದೆ';

  @override
  String get ljIAmInterested => 'ನನಗೆ ಆಸಕ್ತಿ ಇದೆ';

  @override
  String ljInterestBody(String name) {
    return '$name ಅವರಿಗೆ ನಿಮ್ಮ ಹೆಸರು ಮತ್ತು ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಸಿಗುತ್ತದೆ, ಅವರು ನಿಮಗೆ ಕರೆ ಮಾಡಬಹುದು.';
  }

  @override
  String get ljInterestLineLabel => 'ಪೋಸ್ಟ್ ಮಾಡಿದವರಿಗೆ ಒಂದು ಸಾಲು (ಐಚ್ಛಿಕ)';

  @override
  String get ljInterestLineHint => 'ಉದಾ. ನನಗೆ 2 ವರ್ಷದ ಅನುಭವ ಇದೆ ಮತ್ತು ಹತ್ತಿರದಲ್ಲೇ ಇರುತ್ತೇನೆ. ನಾಳೆಯಿಂದ ಶುರು ಮಾಡಬಹುದು.';

  @override
  String get ljNeverPay => 'ಕೆಲಸ ಪಡೆಯಲು ಎಂದಿಗೂ ಶುಲ್ಕ ಅಥವಾ ಠೇವಣಿ ಕೊಡಬೇಡಿ.';

  @override
  String get ljSend => 'ಕಳುಹಿಸಿ';

  @override
  String get ljSending => 'ಕಳುಹಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get ljPickReason => 'ಒಂದು ಕಾರಣ ಆರಿಸಿ.';

  @override
  String get ljTellWhatWrong => 'ಏನು ತಪ್ಪಾಗಿದೆ ಎಂದು ತಿಳಿಸಿ.';

  @override
  String get ljReportAnonymous => 'ಯಾರು ವರದಿ ಮಾಡಿದರು ಎಂದು ಪೋಸ್ಟ್ ಮಾಡಿದವರಿಗೆ ತಿಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get ljWhatWrong => 'ಏನು ತಪ್ಪಾಗಿದೆ?';

  @override
  String get ljAnythingElse => 'ಬೇರೆ ಏನಾದರೂ (ಐಚ್ಛಿಕ)';

  @override
  String get ljSendReport => 'ವರದಿ ಕಳುಹಿಸಿ';

  @override
  String ljChooseLabel(String label) {
    return '$label ಆರಿಸಿ';
  }

  @override
  String get ljYes => 'ಹೌದು';

  @override
  String get ljNo => 'ಇಲ್ಲ';

  @override
  String get ljFrom => 'ಕನಿಷ್ಠ';

  @override
  String get ljTo => 'ವರೆಗೆ';

  @override
  String get ljPickDate => 'ದಿನಾಂಕ ಆರಿಸಿ';

  @override
  String ljEgYear(int year) {
    return 'ಉದಾ. $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label ಆರಿಸಿ';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. ಬದಲಿಸಿ';
  }

  @override
  String get ljPick => 'ಆರಿಸಿ';

  @override
  String get ljChange => 'ಬದಲಾಯಿಸಿ';

  @override
  String get ljNoPlaceMatch => 'ಹೊಂದಿಕೆ ಇಲ್ಲ';

  @override
  String get ljKeepTyping => 'ಟೈಪ್ ಮಾಡುತ್ತಲೇ ಇರಿ, ಅಥವಾ ಬೇರೆ ಕಾಗುಣಿತ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get ljCheckForm => 'ದಯವಿಟ್ಟು ಫಾರ್ಮ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String get ljStepKind => 'ಕೆಲಸ';

  @override
  String get ljStepKindHead => 'ಯಾವ ರೀತಿಯ ಕೆಲಸ?';

  @override
  String get ljStepDetails => 'ವಿವರಗಳು';

  @override
  String get ljStepDetailsHead => 'ಕೆಲಸವನ್ನು ವಿವರಿಸಿ';

  @override
  String get ljStepPay => 'ಸಂಬಳ ಮತ್ತು ಸ್ಥಳ';

  @override
  String get ljStepPayHead => 'ಸಂಬಳ ಮತ್ತು ಸ್ಥಳ';

  @override
  String get ljStepReview => 'ಪರಿಶೀಲಿಸಿ';

  @override
  String get ljStepReviewHead => 'ನಿಮ್ಮ ಪೋಸ್ಟ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'ಹಂತ $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'ಹಂತ $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'ಉಚಿತ, ಸುಮಾರು ಒಂದು ನಿಮಿಷ ಸಾಕು';

  @override
  String get ljPostTitle => 'ಸ್ಥಳೀಯ ಕೆಲಸ ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get ljEditTitle => 'ನಿಮ್ಮ ಪೋಸ್ಟ್ ಎಡಿಟ್ ಮಾಡಿ';

  @override
  String get ljFieldsFailedLong => 'ಈ ರೀತಿಯ ಕೆಲಸದ ಪ್ರಶ್ನೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get ljFieldsLoading => 'ಈ ರೀತಿಯ ಕೆಲಸದ ಪ್ರಶ್ನೆಗಳು ಲೋಡ್ ಆಗುತ್ತಿವೆ…';

  @override
  String get ljFieldsFailed => 'ಈ ರೀತಿಯ ಕೆಲಸದ ಪ್ರಶ್ನೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ';

  @override
  String get ljCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get ljLimitHit => 'ನಿಮ್ಮ ಉಚಿತ ಪೋಸ್ಟ್‌ಗಳನ್ನು ಬಳಸಿದ್ದೀರಿ';

  @override
  String get ljCheckPost => 'ದಯವಿಟ್ಟು ನಿಮ್ಮ ಪೋಸ್ಟ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String get ljGoMyPosts => 'ನನ್ನ ಪೋಸ್ಟ್‌ಗಳಿಗೆ ಹೋಗಿ';

  @override
  String get ljSaveChanges => 'ಬದಲಾವಣೆಗಳನ್ನು ಸೇವ್ ಮಾಡಿ';

  @override
  String get ljSaveDraft => 'ಡ್ರಾಫ್ಟ್ ಆಗಿ ಸೇವ್ ಮಾಡಿ';

  @override
  String get ljPostJob => 'ಕೆಲಸ ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get ljContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get ljPostingBecause => 'ನಾನು ಪೋಸ್ಟ್ ಮಾಡುತ್ತಿರುವುದು ಏಕೆಂದರೆ *';

  @override
  String get ljNeedWorker => 'ನನಗೆ ಕೆಲಸಗಾರರು ಬೇಕು';

  @override
  String get ljNeedWork => 'ನನಗೆ ಕೆಲಸ ಬೇಕು';

  @override
  String get ljKindRequired => 'ಕೆಲಸದ ಪ್ರಕಾರ *';

  @override
  String get ljJobTitleLabel => 'ಕೆಲಸದ ಶೀರ್ಷಿಕೆ *';

  @override
  String get ljTitleHintSeek => 'ಉದಾ. ಪೂರ್ಣಾವಧಿ ಕೆಲಸ ಹುಡುಕುತ್ತಿರುವ ಅನುಭವಿ ಡ್ರೈವರ್';

  @override
  String get ljTitleHintHire => 'ಉದಾ. ಸ್ವಂತ ಬೈಕ್ ಇರುವ ಡೆಲಿವರಿ ಪಾರ್ಟ್‌ನರ್';

  @override
  String get ljNameLabelSeek => 'ನಿಮ್ಮ ಹೆಸರು *';

  @override
  String get ljNameLabelHire => 'ನಿಮ್ಮ ಹೆಸರು ಅಥವಾ ಅಂಗಡಿಯ ಹೆಸರು *';

  @override
  String get ljNameHintSeek => 'ಉದಾ. ರಮೇಶ್ ಕುಮಾರ್';

  @override
  String get ljNameHintHire => 'ಉದಾ. ಶ್ರೀ ರಿಟೇಲ್ ಮಾರ್ಟ್';

  @override
  String get ljTiming => 'ಸಮಯ';

  @override
  String get ljHowManySeek => 'ಎಷ್ಟು ಕೆಲಸಗಾರರು (ನೀವು ಮತ್ತು ನಿಮ್ಮ ತಂಡ)?';

  @override
  String get ljHowManyHire => 'ಎಷ್ಟು ಜನ?';

  @override
  String ljUpTo(int n) {
    return 'ಗರಿಷ್ಠ $n';
  }

  @override
  String get ljStartSeek => 'ಕೆಲಸ ಶುರು ಮಾಡಲು ಲಭ್ಯವಿರುವ ದಿನ (ಐಚ್ಛಿಕ)';

  @override
  String get ljStartHire => 'ಕೆಲಸ ಶುರುವಾಗುವ ದಿನ (ಐಚ್ಛಿಕ)';

  @override
  String get ljClearDate => 'ದಿನಾಂಕ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get ljUrgentSeek => 'ತುರ್ತು: ನಾನು ತಕ್ಷಣ ಶುರು ಮಾಡಬಹುದು';

  @override
  String get ljUrgentHire => 'ತುರ್ತು: ಇಂದು ಅಥವಾ ನಾಳೆ ಯಾರಾದರೂ ಬೇಕು';

  @override
  String get ljDescriptionLabel => 'ವಿವರಣೆ *';

  @override
  String get ljDescHintSeek => 'ನಿಮ್ಮ ಅನುಭವ, ನೀವು ಕೆಲಸ ಮಾಡಬಲ್ಲ ಪ್ರದೇಶಗಳು, ನೀವು ಯಾವಾಗ ಫ್ರೀ ಇದ್ದೀರಿ…';

  @override
  String get ljDescHintHire => 'ಕೆಲಸ ಏನು, ಸಮಯ, ಸಂಬಳದ ದಿನ, ನೀವು ಏನು ಕೊಡುತ್ತೀರಿ (ಊಟ, ವಸತಿ)…';

  @override
  String ljAtLeastChars(int n) {
    return 'ಕನಿಷ್ಠ $n ಅಕ್ಷರಗಳು.';
  }

  @override
  String get ljNoPhoneInDesc => 'ಫೋನ್ ಸಂಖ್ಯೆ ಸೇರಿಸಬೇಡಿ: ಜನರು ಕರೆ ಮತ್ತು WhatsApp ಬಟನ್‌ಗಳ ಮೂಲಕ ಸುರಕ್ಷಿತವಾಗಿ ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತಾರೆ.';

  @override
  String get ljPayExpect => 'ನೀವು ನಿರೀಕ್ಷಿಸುವ ಸಂಬಳ';

  @override
  String get ljPay => 'ಸಂಬಳ';

  @override
  String get ljUpToOptional => 'ವರೆಗೆ (ಐಚ್ಛಿಕ)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"ಮಾತುಕತೆಯ ಮೇಲೆ ಸಂಬಳ\" ಗಾಗಿ ಎರಡನ್ನೂ ಖಾಲಿ ಬಿಡಿ.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"ಮಾತುಕತೆಯ ಮೇಲೆ ಸಂಬಳ\" ಗಾಗಿ ಎರಡನ್ನೂ ಖಾಲಿ ಬಿಡಿ, ಆದರೆ ಸ್ಪಷ್ಟ ಸಂಬಳವಿರುವ ಪೋಸ್ಟ್‌ಗಳಿಗೆ ಹೆಚ್ಚು ಕರೆಗಳು ಬರುತ್ತವೆ.';
  }

  @override
  String get ljCity => 'ನಗರ';

  @override
  String get ljTypeCity => 'ನಿಮ್ಮ ನಗರವನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get ljLocality => 'ಪ್ರದೇಶ ಅಥವಾ ಬಡಾವಣೆ';

  @override
  String get ljLocalityHint => 'ಐಚ್ಛಿಕ, ಉದಾ. ನಿಮ್ಮ ಪ್ರದೇಶ';

  @override
  String get ljPrivacyNote =>
      'ಜನರಿಗೆ ಪ್ರದೇಶ ಮಾತ್ರ ಕಾಣುತ್ತದೆ, ನಿಮ್ಮ ನಿಖರ ವಿಳಾಸ ಎಂದಿಗೂ ಅಲ್ಲ. ಸೈನ್ ಇನ್ ಆದ ವ್ಯಕ್ತಿ ಕರೆ ಒತ್ತುವವರೆಗೆ ನಿಮ್ಮ ಸಂಖ್ಯೆ ಮರೆಯಾಗಿರುತ್ತದೆ.';

  @override
  String get ljRowPosting => 'ಪೋಸ್ಟ್';

  @override
  String get ljRowKind => 'ಕೆಲಸದ ಪ್ರಕಾರ';

  @override
  String get ljRowTitle => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get ljRowName => 'ಹೆಸರು';

  @override
  String get ljRowEmployer => 'ಉದ್ಯೋಗದಾತ';

  @override
  String get ljRowPlace => 'ಸ್ಥಳ';

  @override
  String get ljRowDescription => 'ವಿವರಣೆ';

  @override
  String ljFreePosts(int count, int days) {
    return 'ಪ್ರತಿ $days ದಿನಗಳಿಗೆ $count ಕೆಲಸಗಳನ್ನು ಉಚಿತವಾಗಿ ಪೋಸ್ಟ್ ಮಾಡಬಹುದು.';
  }

  @override
  String get ljAutoPublish => 'ಹೆಚ್ಚಿನ ಪೋಸ್ಟ್‌ಗಳು ತಕ್ಷಣ ಲೈವ್ ಆಗುತ್ತವೆ; ಕೆಲವನ್ನು ಮೊದಲು ಪರಿಶೀಲಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get ljTeamChecks => 'ನಮ್ಮ ತಂಡ ಪ್ರತಿ ಪೋಸ್ಟ್ ಅನ್ನು ಮೊದಲು ಪರಿಶೀಲಿಸುತ್ತದೆ, ಸಾಮಾನ್ಯವಾಗಿ 30 ನಿಮಿಷಗಳಲ್ಲಿ.';

  @override
  String get ljAddMobileFirst => 'ಮೊದಲು ನಿಮ್ಮ ಖಾತೆಗೆ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಸೇರಿಸಿ';

  @override
  String get ljAddMobileBody => 'ಕೆಲಸಗಾರರು ಅದಕ್ಕೆ ನಿಮಗೆ ಕರೆ ಮಾಡುತ್ತಾರೆ. ಈಗ ಫಾರ್ಮ್ ತುಂಬಿ ಡ್ರಾಫ್ಟ್ ಸೇವ್ ಮಾಡಬಹುದು, ಸಂಖ್ಯೆ ಸೇರಿಸಿದ ನಂತರ ಕಳುಹಿಸಿ.';

  @override
  String get ljAddNumber => 'ನಿಮ್ಮ ಸಂಖ್ಯೆ ಸೇರಿಸಿ';

  @override
  String get ljDoneDraft => 'ಡ್ರಾಫ್ಟ್ ಆಗಿ ಸೇವ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get ljDoneChangesLive => 'ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಲೈವ್ ಆಗಿವೆ';

  @override
  String get ljDoneLive => 'ನಿಮ್ಮ ಕೆಲಸ ಲೈವ್ ಆಗಿದೆ';

  @override
  String get ljDoneChangesReview => 'ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಪರಿಶೀಲನೆಯಲ್ಲಿವೆ';

  @override
  String get ljDoneReview => 'ಕೆಲಸವನ್ನು ಪರಿಶೀಲನೆಗೆ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" ಸೇವ್ ಆಗಿದೆ. ನೀವು ಸಿದ್ಧರಾದಾಗ ನನ್ನ ಪೋಸ್ಟ್‌ಗಳಿಂದ ಕಳುಹಿಸಿ.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" ಲೈವ್ ಆಗಿದೆ. ಹತ್ತಿರದ ಜನರು ಈಗ ನಿಮಗೆ ಕರೆ ಅಥವಾ WhatsApp ಮಾಡಬಹುದು.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" ತ್ವರಿತ ಪರಿಶೀಲನೆಯ ನಂತರ ಲೈವ್ ಆಗುತ್ತದೆ, ಸಾಮಾನ್ಯವಾಗಿ 30 ನಿಮಿಷಗಳಲ್ಲಿ.';
  }

  @override
  String get ljJustNow => 'ಈಗಷ್ಟೇ';

  @override
  String get ljQuickCheck => 'ನಮ್ಮ ತಂಡದಿಂದ ತ್ವರಿತ ಪರಿಶೀಲನೆ';

  @override
  String get ljPassed => 'ಪಾಸ್ ಆಗಿದೆ';

  @override
  String get ljAfterSend => 'ನೀವು ಕಳುಹಿಸಿದ ನಂತರ';

  @override
  String get ljAbout30 => 'ಸುಮಾರು 30 ನಿಮಿಷ';

  @override
  String get ljLiveCanCall => 'ಲೈವ್: ಜನರು ನಿಮಗೆ ಕರೆ ಮಾಡಬಹುದು';

  @override
  String get ljNow => 'ಈಗ';

  @override
  String get ljWeWillTell => 'ನಾವು ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ';

  @override
  String get ljMyPosts => 'ನನ್ನ ಪೋಸ್ಟ್‌ಗಳು';

  @override
  String get ljSeeInReview => 'ಪರಿಶೀಲನೆಯಲ್ಲಿರುವ ಪೋಸ್ಟ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get ljSeeYourPost => 'ನಿಮ್ಮ ಪೋಸ್ಟ್ ನೋಡಿ';

  @override
  String get ljPreviewPost => 'ನಿಮ್ಮ ಪೋಸ್ಟ್‌ನ ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String get ljPostAnother => 'ಇನ್ನೊಂದು ಕೆಲಸ ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get ljEmptyActive => 'ಸದ್ಯಕ್ಕೆ ಯಾವುದೇ ಲೈವ್ ಪೋಸ್ಟ್ ಇಲ್ಲ.';

  @override
  String get ljEmptyPending => 'ಪರಿಶೀಲನೆಗೆ ಏನೂ ಕಾಯುತ್ತಿಲ್ಲ. ನಮ್ಮ ತಂಡ ಪರಿಶೀಲಿಸುವಾಗ ಹೊಸ ಪೋಸ್ಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get ljEmptyDraft => 'ಯಾವುದೇ ಡ್ರಾಫ್ಟ್ ಇಲ್ಲ.';

  @override
  String get ljEmptyClosed => 'ನೀವು ಭರ್ತಿಯಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿದ ಪೋಸ್ಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get ljEmptyExpired => 'ಮುಕ್ತಾಯವಾದ ಪೋಸ್ಟ್‌ಗಳಿಲ್ಲ.';

  @override
  String get ljEmptyRejected => 'ಯಾವುದನ್ನೂ ತಿರಸ್ಕರಿಸಿಲ್ಲ.';

  @override
  String get ljEmptyRemoved => 'ಯಾವುದನ್ನೂ ತೆಗೆದುಹಾಕಿಲ್ಲ.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪೋಸ್ಟ್‌ಗಳು · ಹತ್ತಿರದಲ್ಲಿ ನೀವು ನೇಮಿಸುತ್ತಿರುವ ಕೆಲಸಗಾರರು ಮತ್ತು ಸಿಬ್ಬಂದಿ',
      one: '$count ಪೋಸ್ಟ್ · ಹತ್ತಿರದಲ್ಲಿ ನೀವು ನೇಮಿಸುತ್ತಿರುವ ಕೆಲಸಗಾರರು ಮತ್ತು ಸಿಬ್ಬಂದಿ',
      zero: '$count ಪೋಸ್ಟ್‌ಗಳು · ಹತ್ತಿರದಲ್ಲಿ ನೀವು ನೇಮಿಸುತ್ತಿರುವ ಕೆಲಸಗಾರರು ಮತ್ತು ಸಿಬ್ಬಂದಿ',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'ಹತ್ತಿರದಲ್ಲಿ ನೀವು ನೇಮಿಸುತ್ತಿರುವ ದಿನಗೂಲಿ ಕೆಲಸ ಮತ್ತು ಸಿಬ್ಬಂದಿ';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪೋಸ್ಟ್‌ಗಳು ಪರಿಶೀಲನೆಯಲ್ಲಿ',
      one: '$count ಪೋಸ್ಟ್ ಪರಿಶೀಲನೆಯಲ್ಲಿ',
      zero: '$count ಪೋಸ್ಟ್‌ಗಳು ಪರಿಶೀಲನೆಯಲ್ಲಿ',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'ಸಾಮಾನ್ಯವಾಗಿ 30 ನಿಮಿಷಗಳಲ್ಲಿ ಲೈವ್ ಆಗುತ್ತದೆ. ಕೆಲಸಗಾರರ ಸುರಕ್ಷತೆಗಾಗಿ ನಾವು ಸಂಬಳ ಮತ್ತು ವಿವರಗಳನ್ನು ಪರಿಶೀಲಿಸುತ್ತೇವೆ.';

  @override
  String get ljMyLocalPosts => 'ನನ್ನ ಸ್ಥಳೀಯ ಪೋಸ್ಟ್‌ಗಳು';

  @override
  String get ljNothingHere => 'ಇಲ್ಲಿ ಏನೂ ಇಲ್ಲ';

  @override
  String get ljNotPostedYet => 'ನೀವು ಇನ್ನೂ ಯಾವುದೇ ಕೆಲಸ ಪೋಸ್ಟ್ ಮಾಡಿಲ್ಲ';

  @override
  String get ljPickAnotherTab => 'ಬೇರೆ ಟ್ಯಾಬ್ ಆರಿಸಿ.';

  @override
  String get ljPostFreePitch => 'ಸ್ಥಳೀಯ ಕೆಲಸವನ್ನು ಉಚಿತವಾಗಿ ಪೋಸ್ಟ್ ಮಾಡಿ. ಹತ್ತಿರದ ಜನರು ನೇರವಾಗಿ ಕರೆ ಅಥವಾ WhatsApp ಮಾಡುತ್ತಾರೆ.';

  @override
  String get ljShowAllPosts => 'ಎಲ್ಲಾ ಪೋಸ್ಟ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get ljActSubmit => 'ಪರಿಶೀಲನೆಗೆ ಕಳುಹಿಸಿ';

  @override
  String get ljActSubmitDone => 'ಕಳುಹಿಸಲಾಗಿದೆ. ತ್ವರಿತ ಪರಿಶೀಲನೆಯ ನಂತರ ಲೈವ್ ಆಗುತ್ತದೆ.';

  @override
  String get ljActRenew => 'ಉಚಿತವಾಗಿ ನವೀಕರಿಸಿ';

  @override
  String get ljActRenewDone => 'ನವೀಕರಿಸಲಾಗಿದೆ.';

  @override
  String get ljActClose => 'ಭರ್ತಿಯಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get ljActCloseDone => 'ಮುಚ್ಚಲಾಗಿದೆ. ಇದು ಭರ್ತಿಯಾಗಿದೆ ಎಂದು ಕೆಲಸಗಾರರಿಗೆ ಕಾಣುತ್ತದೆ.';

  @override
  String get ljActDeleteDone => 'ಅಳಿಸಲಾಗಿದೆ.';

  @override
  String get ljCloseQ => 'ಈ ಕೆಲಸ ಭರ್ತಿಯಾಗಿದೆ ಎಂದು ಗುರುತಿಸಬೇಕೇ?';

  @override
  String get ljCloseBody =>
      'ಇದು ಹುಡುಕಾಟದಲ್ಲಿ ಕಾಣುವುದಿಲ್ಲ ಮತ್ತು ಭರ್ತಿಯಾಗಿದೆ ಎಂದು ಕೆಲಸಗಾರರಿಗೆ ಕಾಣುತ್ತದೆ. ನಿಮ್ಮ ಸಂಖ್ಯೆ ಇನ್ನು ತೋರಿಸುವುದಿಲ್ಲ. ಮತ್ತೆ ಯಾರಾದರೂ ಬೇಕಾದರೆ ನಂತರ ನವೀಕರಿಸಬಹುದು.';

  @override
  String get ljNotYet => 'ಇನ್ನೂ ಇಲ್ಲ';

  @override
  String get ljDeleteQ => 'ಈ ಪೋಸ್ಟ್ ಅಳಿಸಬೇಕೇ?';

  @override
  String get ljDeleteBody =>
      'ಇದು ಕೆಲಸಗಾರರಿಗೆ ತಕ್ಷಣ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತದೆ ಮತ್ತು ಮರಳಿ ತರಲಾಗುವುದಿಲ್ಲ. ಅಳಿಸಿದ ಪೋಸ್ಟ್ ಕೂಡ ನಿಮ್ಮ ಉಚಿತ ಪೋಸ್ಟ್‌ಗಳಲ್ಲಿ ಎಣಿಕೆಯಾಗುತ್ತದೆ.';

  @override
  String get ljKeepIt => 'ಇರಲಿ';

  @override
  String get ljDeletePost => 'ಪೋಸ್ಟ್ ಅಳಿಸಿ';

  @override
  String get ljEditToFix => 'ಸರಿಪಡಿಸಲು ಪೋಸ್ಟ್ ಎಡಿಟ್ ಮಾಡಿ.';

  @override
  String get ljNoCityYet => 'ಇನ್ನೂ ನಗರ ಇಲ್ಲ';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago ಪೋಸ್ಟ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಕರೆಗಳು ಮತ್ತು WhatsApp',
      one: '$count ಕರೆ ಅಥವಾ WhatsApp',
      zero: '$count ಕರೆಗಳು ಮತ್ತು WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count ಆಸಕ್ತರು';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಸೇವ್‌ಗಳು', one: '$count ಸೇವ್', zero: '$count ಸೇವ್‌ಗಳು');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'ಇಂದು ಮುಕ್ತಾಯವಾಗುತ್ತದೆ';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳಲ್ಲಿ ಮುಕ್ತಾಯ',
      one: '$count ದಿನದಲ್ಲಿ ಮುಕ್ತಾಯ',
      zero: '$count ದಿನಗಳಲ್ಲಿ ಮುಕ್ತಾಯ',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ದಿನಗಳು ಲೈವ್',
      one: 'ಇನ್ನೂ $count ದಿನ ಲೈವ್',
      zero: 'ಇನ್ನೂ $count ದಿನಗಳು ಲೈವ್',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'ನಮ್ಮ ತಂಡ ತೆಗೆದುಹಾಕಿದೆ.';

  @override
  String get ljFixAndSend => 'ಸರಿಪಡಿಸಿ ಮತ್ತೆ ಕಳುಹಿಸಿ.';

  @override
  String get ljTeamChecksPay => 'ನಮ್ಮ ತಂಡ ಸಂಬಳ ಮತ್ತು ವಿವರಗಳನ್ನು ಪರಿಶೀಲಿಸುತ್ತದೆ, ಸಾಮಾನ್ಯವಾಗಿ 30 ನಿಮಿಷಗಳಲ್ಲಿ.';

  @override
  String get ljEdit => 'ಸಂಪಾದಿಸಿ';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಆಸಕ್ತಿ ತೋರಿಸಿದ $count ಜನರು ಮತ್ತು ಅವರ ಸಂಖ್ಯೆಗಳನ್ನು ನೋಡಿ',
      one: 'ಆಸಕ್ತಿ ತೋರಿಸಿದ $count ವ್ಯಕ್ತಿ ಮತ್ತು ಅವರ ಸಂಖ್ಯೆಯನ್ನು ನೋಡಿ',
      zero: 'ಆಸಕ್ತಿ ತೋರಿಸಿದ $count ಜನರು ಮತ್ತು ಅವರ ಸಂಖ್ಯೆಗಳನ್ನು ನೋಡಿ',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link ತೆರೆಯಲಾಗಲಿಲ್ಲ';
  }

  @override
  String get ljInterestedPeople => 'ಆಸಕ್ತ ಜನರು';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಜನರು · ಇದುವರೆಗೆ $contacts',
      one: '$count ವ್ಯಕ್ತಿ · ಇದುವರೆಗೆ $contacts',
      zero: '$count ಜನರು · ಇದುವರೆಗೆ $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'ಅವರು \"ನನಗೆ ಆಸಕ್ತಿ ಇದೆ\" ಒತ್ತಿ ತಮ್ಮ ಸಂಖ್ಯೆ ಹಂಚಿಕೊಂಡಿದ್ದಾರೆ. ಈ ಕೆಲಸದ ಬಗ್ಗೆ ಮಾತ್ರ ಅವರಿಗೆ ಕರೆ ಮಾಡಿ.';

  @override
  String get ljNoNumber => 'ಸಂಖ್ಯೆ ಇಲ್ಲ';

  @override
  String get ljCall => 'ಕರೆ';

  @override
  String get ljNobodyYet => 'ಇನ್ನೂ ಯಾರೂ ಇಲ್ಲ';

  @override
  String get ljNobodyActive =>
      'ಯಾರಾದರೂ \"ನನಗೆ ಆಸಕ್ತಿ ಇದೆ\" ಒತ್ತಿದಾಗ, ಅವರ ಹೆಸರು ಮತ್ತು ಸಂಖ್ಯೆ ಇಲ್ಲಿ ಕಾಣುತ್ತದೆ. ಹೆಚ್ಚು ಜನರನ್ನು ತಲುಪಲು ನಿಮ್ಮ ಪೋಸ್ಟ್ ಅನ್ನು WhatsApp ನಲ್ಲಿ ಹಂಚಿಕೊಳ್ಳಿ.';

  @override
  String get ljNobodyNotLive => 'ಪೋಸ್ಟ್ ಲೈವ್ ಆದ ನಂತರ ಜನರು ಆಸಕ್ತಿ ತೋರಿಸಬಹುದು.';

  @override
  String get chatToday => 'ಇಂದು';

  @override
  String get chatYesterday => 'ನಿನ್ನೆ';

  @override
  String get chatUpdate => 'ಅಪ್‌ಡೇಟ್';

  @override
  String get chatNoMessages => 'ಇನ್ನೂ ಯಾವುದೇ ಸಂದೇಶ ಇಲ್ಲ';

  @override
  String get chatMessageDeleted => 'ಈ ಸಂದೇಶವನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get chatOffer => 'ಆಫರ್';

  @override
  String get chatPhoto => 'ಫೋಟೋ';

  @override
  String get chatFile => 'ಫೈಲ್';

  @override
  String chatPreviewMine(String text) {
    return 'ನೀವು: $text';
  }

  @override
  String get chatMute8h => '8 ಗಂಟೆಗಳ ಕಾಲ ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get chatMuteWeek => 'ಒಂದು ವಾರ ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get chatMuteForever => 'ನಾನು ಮತ್ತೆ ಆನ್ ಮಾಡುವವರೆಗೆ ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get chatFilesOpenFailed => 'ನಿಮ್ಮ ಫೈಲ್‌ಗಳನ್ನು ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String chatFileTypes(String types) {
    return 'ನೀವು $types ಫೈಲ್‌ಗಳನ್ನು ಕಳುಹಿಸಬಹುದು.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'ಫೈಲ್‌ಗಳು ಗರಿಷ್ಠ $mb MB ಇರಬಹುದು.';
  }

  @override
  String get chatFileEmpty => 'ಫೈಲ್ ಖಾಲಿಯಾಗಿದೆ.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount ಒಪ್ಪಿಕೊಳ್ಳಬೇಕೇ?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name ಅವರಿಗೆ ತಕ್ಷಣ ತಿಳಿಸಲಾಗುತ್ತದೆ. ಸುರಕ್ಷಿತ ಸ್ಥಳದಲ್ಲಿ ಭೇಟಿಯಾಗಿ ಮತ್ತು ಹಣ ಕೊಡುವ ಅಥವಾ ವಸ್ತು ಒಪ್ಪಿಸುವ ಮೊದಲು ಎಲ್ಲವನ್ನೂ ಪರಿಶೀಲಿಸಿ.';
  }

  @override
  String get chatAcceptOffer => 'ಆಫರ್ ಒಪ್ಪಿಕೊಳ್ಳಿ';

  @override
  String get chatDeclineQ => 'ಈ ಆಫರ್ ನಿರಾಕರಿಸಬೇಕೇ?';

  @override
  String chatDeclineBody(String name) {
    return 'ಆಫರ್‌ಗಳು ಬಾಕಿ ಇರುವವರೆಗೆ $name ಹೊಸ ಆಫರ್ ಕಳುಹಿಸಬಹುದು.';
  }

  @override
  String get chatDecline => 'ನಿರಾಕರಿಸಿ';

  @override
  String get chatWithdrawQ => 'ನಿಮ್ಮ ಆಫರ್ ಹಿಂಪಡೆಯಬೇಕೇ?';

  @override
  String get chatWithdrawBody => 'ಆಫರ್‌ಗಳು ಬಾಕಿ ಇರುವವರೆಗೆ ನಂತರ ಹೊಸ ಆಫರ್ ಮಾಡಬಹುದು.';

  @override
  String get chatWithdraw => 'ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get chatUnmute => 'ಅನ್‌ಮ್ಯೂಟ್';

  @override
  String get chatArchive => 'ಚಾಟ್ ಆರ್ಕೈವ್ ಮಾಡಿ';

  @override
  String get chatUnarchive => 'ಇನ್‌ಬಾಕ್ಸ್‌ಗೆ ಮರಳಿ ಸರಿಸಿ';

  @override
  String chatReportWho(String name) {
    return '$name ಅವರನ್ನು ವರದಿ ಮಾಡಿ';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name ಅವರನ್ನು ಅನ್‌ಬ್ಲಾಕ್ ಮಾಡಿ';
  }

  @override
  String chatBlockWho(String name) {
    return '$name ಅವರನ್ನು ಬ್ಲಾಕ್ ಮಾಡಿ';
  }

  @override
  String get chatReportThanks => 'ಧನ್ಯವಾದಗಳು. ವರದಿಯಾದ ಚಾಟ್‌ಗಳನ್ನು ನಮ್ಮ ತಂಡ ಓದಿ, ನಿಯಮ ಮುರಿಯುವವರನ್ನು ಬ್ಲಾಕ್ ಮಾಡುತ್ತದೆ.';

  @override
  String chatBlockQ(String name) {
    return '$name ಅವರನ್ನು ಬ್ಲಾಕ್ ಮಾಡಬೇಕೇ?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name ಯಾವುದೇ ಚಾಟ್‌ನಲ್ಲಿ ನಿಮಗೆ ಸಂದೇಶ ಅಥವಾ ಆಫರ್ ಕಳುಹಿಸಲಾಗುವುದಿಲ್ಲ. ಅವರಿಗೆ ತಿಳಿಸುವುದಿಲ್ಲ. ನಂತರ ಇಲ್ಲಿಂದ ಅನ್‌ಬ್ಲಾಕ್ ಮಾಡಬಹುದು.';
  }

  @override
  String get chatBlock => 'ಬ್ಲಾಕ್ ಮಾಡಿ';

  @override
  String get chatLoadingChat => 'ಚಾಟ್ ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get chatUnavailable => 'ಈ ಚಾಟ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get chatUnavailableBody => 'ಇದನ್ನು ತೆಗೆದುಹಾಕಿರಬಹುದು, ಅಥವಾ ಇದು ನಿಮ್ಮದಲ್ಲ.';

  @override
  String get chatPhoneVerified => 'ಫೋನ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String chatMemberSince(int year) {
    return '$year ರಿಂದ ಸದಸ್ಯರು';
  }

  @override
  String get chatMuted => 'ಮ್ಯೂಟ್ ಆಗಿದೆ';

  @override
  String get chatArchived => 'ಆರ್ಕೈವ್ ಆಗಿದೆ';

  @override
  String get chatOptions => 'ಚಾಟ್ ಆಯ್ಕೆಗಳು';

  @override
  String get chatDismiss => 'ಮುಚ್ಚಿ';

  @override
  String get chatBackToChats => 'ಚಾಟ್‌ಗಳಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get chatShowOlder => 'ಹಳೆಯ ಸಂದೇಶಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get chatSafetyTip =>
      'ಸುರಕ್ಷಿತವಾಗಿರಿ: ಸಾರ್ವಜನಿಕ ಸ್ಥಳದಲ್ಲಿ ಭೇಟಿಯಾಗಿ, ಮೊದಲು ವಸ್ತುವನ್ನು ಪರಿಶೀಲಿಸಿ, ಮತ್ತು ಎಂದಿಗೂ OTP ಹಂಚಿಕೊಳ್ಳಬೇಡಿ ಅಥವಾ ಮುಂಗಡ ಟೋಕನ್ ಹಣ ಕೊಡಬೇಡಿ.';

  @override
  String chatSayHi(String name) {
    return '$name ಅವರಿಗೆ ನಮಸ್ಕಾರ ಹೇಳಿ. ಬೆಲೆ, ಸ್ಥಿತಿ ಅಥವಾ ಭೇಟಿಯಾಗಲು ಸೂಕ್ತ ಸಮಯದ ಬಗ್ಗೆ ಕೇಳಿ.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'ಈ $type $status. ನೀವು ಚಾಟ್ ಮಾಡಬಹುದು; ಆಫರ್‌ಗಳು ಮುಚ್ಚಿವೆ.';
  }

  @override
  String get chatQuickReplies => 'ತ್ವರಿತ ಉತ್ತರಗಳು';

  @override
  String get chatCaptionHint => 'ಕೆಳಗೆ ಶೀರ್ಷಿಕೆ ಸೇರಿಸಿ, ಅಥವಾ ಹಾಗೆಯೇ ಕಳುಹಿಸಿ.';

  @override
  String get chatRemoveAttachment => 'ಲಗತ್ತು ತೆಗೆದುಹಾಕಿ';

  @override
  String get chatAttach => 'ಫೋಟೋ ಅಥವಾ ಫೈಲ್ ಲಗತ್ತಿಸಿ';

  @override
  String get chatAddCaption => 'ಶೀರ್ಷಿಕೆ ಸೇರಿಸಿ';

  @override
  String get chatTypeMessage => 'ಸಂದೇಶ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get chatSend => 'ಕಳುಹಿಸಿ';

  @override
  String chatYouBlocked(String name) {
    return 'ನೀವು $name ಅವರನ್ನು ಬ್ಲಾಕ್ ಮಾಡಿದ್ದೀರಿ. ಮತ್ತೆ ಸಂದೇಶ ಮತ್ತು ಆಫರ್ ಕಳುಹಿಸಲು ಅನ್‌ಬ್ಲಾಕ್ ಮಾಡಿ.';
  }

  @override
  String chatLocked(String name) {
    return 'ಈ ಚಾಟ್‌ನಲ್ಲಿ ಈಗ ನೀವು ಸಂದೇಶ ಕಳುಹಿಸಲಾಗುವುದಿಲ್ಲ. $name ನಿಮ್ಮನ್ನು ಬ್ಲಾಕ್ ಮಾಡಿರಬಹುದು ಅಥವಾ ಖಾತೆ ಮುಚ್ಚಿರಬಹುದು, ಅಥವಾ ನಿಮ್ಮ ಸಂದೇಶ ಕಳುಹಿಸುವಿಕೆ ತಡೆಹಿಡಿಯಲಾಗಿರಬಹುದು. ಇದು ತಪ್ಪು ಎನಿಸಿದರೆ ಸಪೋರ್ಟ್ ಸಂಪರ್ಕಿಸಿ.';
  }

  @override
  String get chatUnblock => 'ಅನ್‌ಬ್ಲಾಕ್';

  @override
  String get chatMakeOfferShort => 'ಆಫರ್ ಮಾಡಿ';

  @override
  String get chatPriceAgreed => 'ಬೆಲೆ ಒಪ್ಪಿಗೆಯಾಗಿದೆ';

  @override
  String get chatLoginTitle => 'ನಿಮ್ಮ ಚಾಟ್‌ಗಳನ್ನು ನೋಡಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ';

  @override
  String get chatLoginBody => 'ನಿಮ್ಮ ಸಂಖ್ಯೆ ಹಂಚಿಕೊಳ್ಳದೆ ಮಾರಾಟಗಾರರು, ಖರೀದಿದಾರರು ಮತ್ತು ಪೋಸ್ಟ್ ಮಾಡಿದವರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ.';

  @override
  String get chatLoginOrSignUp => 'ಲಾಗ್ ಇನ್ ಅಥವಾ ಸೈನ್ ಅಪ್';

  @override
  String get chatLoadingChats => 'ಚಾಟ್‌ಗಳು ಲೋಡ್ ಆಗುತ್ತಿವೆ';

  @override
  String get chatNoMatches => 'ಹೊಂದಿಕೆಗಳಿಲ್ಲ';

  @override
  String get chatNoChats => 'ಇಲ್ಲಿ ಯಾವುದೇ ಚಾಟ್ ಇಲ್ಲ';

  @override
  String get chatNoMatchesBody => 'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಚಾಟ್ ಹೊಂದಿಕೆಯಾಗಿಲ್ಲ. ಹೆಸರು ಅಥವಾ ಜಾಹೀರಾತಿನ ಶೀರ್ಷಿಕೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get chatNoChatsBody => 'ಶುರು ಮಾಡಲು ಯಾವುದೇ ಜಾಹೀರಾತು ಅಥವಾ ಸ್ಥಳೀಯ ಕೆಲಸದಲ್ಲಿ \"ಚಾಟ್\" ಒತ್ತಿ. ನಿಮ್ಮ ಸಂಖ್ಯೆ ಖಾಸಗಿಯಾಗಿರುತ್ತದೆ.';

  @override
  String chatNothingUnder(String filter) {
    return 'ಸದ್ಯಕ್ಕೆ $filter ಅಡಿಯಲ್ಲಿ ಏನೂ ಇಲ್ಲ.';
  }

  @override
  String get chatBrowseAds => 'ಜಾಹೀರಾತುಗಳನ್ನು ನೋಡಿ';

  @override
  String get chatSearchHint => 'ಹೆಸರು ಅಥವಾ ಜಾಹೀರಾತಿನಿಂದ ಹುಡುಕಿ';

  @override
  String get chatFilterShow => 'ತೋರಿಸಿ';

  @override
  String get chatFilterAbout => 'ವಿಷಯ';

  @override
  String get chatEverything => 'ಎಲ್ಲವೂ';

  @override
  String chatUnreadCount(String count) {
    return '$count ಓದದವು';
  }

  @override
  String get chatBlocked => 'ಬ್ಲಾಕ್ ಆಗಿದೆ';

  @override
  String get chatOfferWaiting => 'ಒಂದು ಆಫರ್ ಕಾಯುತ್ತಿದೆ';

  @override
  String get chatSignInEnded => 'ನಿಮ್ಮ ಸೈನ್ ಇನ್ ಮುಗಿದಿದೆ. ಚಾಟ್ ಮುಂದುವರಿಸಲು ಮತ್ತೆ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get chatNoLongerAvailable => 'ಇದು ಈಗ ಲಭ್ಯವಿಲ್ಲ. ಇತ್ತೀಚಿನದನ್ನು ನೋಡಲು ಕೆಳಗೆ ಎಳೆಯಿರಿ.';

  @override
  String chatRiskWarning(String flags) {
    return 'ಎಚ್ಚರಿಕೆ: ಈ ಸಂದೇಶದಲ್ಲಿ $flags ಇದೆ. ಚಾಟ್ ಇಲ್ಲೇ ಇರಲಿ, ಎಂದಿಗೂ ಮುಂಗಡ ಹಣ ಕೊಡಬೇಡಿ ಮತ್ತು OTP ಹಂಚಿಕೊಳ್ಳಬೇಡಿ.';
  }

  @override
  String get chatAnd => ' ಮತ್ತು ';

  @override
  String get chatNotSent => 'ಕಳುಹಿಸಲಾಗಿಲ್ಲ · ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get chatEdited => 'ಎಡಿಟ್ ಮಾಡಲಾಗಿದೆ · ';

  @override
  String get chatSending => 'ಕಳುಹಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get chatRead => 'ಓದಲಾಗಿದೆ';

  @override
  String get chatSent => 'ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'ನಿಮ್ಮ ಆಫರ್: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name ಅವರಿಂದ ಆಫರ್: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'ನಿಮ್ಮಿಂದ ಪ್ರತಿ ಆಫರ್';

  @override
  String chatCounterFrom(String name) {
    return '$name ಅವರಿಂದ ಪ್ರತಿ ಆಫರ್';
  }

  @override
  String get chatOfferFromYou => 'ನಿಮ್ಮಿಂದ ಆಫರ್';

  @override
  String chatOfferFrom(String name) {
    return '$name ಅವರಿಂದ ಆಫರ್';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time ವರೆಗೆ ತೆರೆದಿದೆ';
  }

  @override
  String chatPhotoSem(String name) {
    return 'ಫೋಟೋ $name';
  }

  @override
  String get chatSavePhoto => 'ಫೋಟೋ ಸೇವ್ ಮಾಡಿ';

  @override
  String get chatPhotoFailed => 'ಫೋಟೋ ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ';

  @override
  String chatSavedFile(String name) {
    return '$name ಸೇವ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min ಮತ್ತು $max ನಡುವೆ.';
  }

  @override
  String get chatEnterAmount => 'ಮೊತ್ತ ನಮೂದಿಸಿ.';

  @override
  String get chatCounterTitle => 'ಪ್ರತಿ ಆಫರ್ ಕಳುಹಿಸಿ';

  @override
  String get chatMakeOfferTitle => 'ಆಫರ್ ಮಾಡಿ';

  @override
  String chatTheyOffered(String amount) {
    return 'ಅವರು $amount ಆಫರ್ ಮಾಡಿದ್ದಾರೆ. ನೀವು ಎಷ್ಟಕ್ಕೆ ಒಪ್ಪುತ್ತೀರಿ?';
  }

  @override
  String get chatOfferIntro => 'ಮಾರಾಟಗಾರರು ಇದನ್ನು ಒಪ್ಪಬಹುದು, ನಿರಾಕರಿಸಬಹುದು ಅಥವಾ ಪ್ರತಿ ಆಫರ್ ಮಾಡಬಹುದು.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'ನಿಮ್ಮ ಆಫರ್ ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಈ ಚಾಟ್‌ನಲ್ಲಿ $count ಆಫರ್‌ಗಳು ಬಾಕಿ ಇವೆ.',
      one: 'ಈ ಚಾಟ್‌ನಲ್ಲಿ $count ಆಫರ್ ಮಾತ್ರ ಬಾಕಿ: ಇದೇ ಕೊನೆಯದು.',
      zero: 'ಈ ಚಾಟ್‌ನಲ್ಲಿ ಯಾವುದೇ ಆಫರ್ ಬಾಕಿ ಇಲ್ಲ.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'ಪ್ರತಿ ಆಫರ್ ಕಳುಹಿಸಿ';

  @override
  String get chatSendOffer => 'ಆಫರ್ ಕಳುಹಿಸಿ';

  @override
  String get chatPickReason => 'ಒಂದು ಕಾರಣ ಆರಿಸಿ.';

  @override
  String get chatTellWrong => 'ಏನು ತಪ್ಪಾಗಿದೆ ಎಂದು ತಿಳಿಸಿ.';

  @override
  String get chatReportTitle => 'ಈ ಚಾಟ್ ವರದಿ ಮಾಡಿ';

  @override
  String chatReportIntro(String name) {
    return 'ಯಾರು ವರದಿ ಮಾಡಿದರು ಎಂದು $name ಅವರಿಗೆ ತಿಳಿಸುವುದಿಲ್ಲ. ವರದಿಯಾದ ಚಾಟ್‌ಗಳನ್ನು ನಮ್ಮ ತಂಡ ಓದುತ್ತದೆ.';
  }

  @override
  String get chatWhatWrong => 'ಏನು ತಪ್ಪಾಗಿದೆ?';

  @override
  String get chatAnythingElse => 'ಬೇರೆ ಏನಾದರೂ (ಐಚ್ಛಿಕ)';

  @override
  String get chatSendReport => 'ವರದಿ ಕಳುಹಿಸಿ';

  @override
  String get authShowPassword => 'ಪಾಸ್‌ವರ್ಡ್ ತೋರಿಸಿ';

  @override
  String get authHidePassword => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆಮಾಡಿ';

  @override
  String get authCheckMessages => 'ನಿಮ್ಮ ಸಂದೇಶಗಳನ್ನು ಪರಿಶೀಲಿಸಿ';

  @override
  String get authResetOnWay => 'ಖಾತೆ ಹೊಂದಿಕೆಯಾದರೆ, ರೀಸೆಟ್ ಲಿಂಕ್ ಬರುತ್ತಿದೆ.';

  @override
  String get authOpenResetLink => 'ಹೊಸ ಪಾಸ್‌ವರ್ಡ್ ಹೊಂದಿಸಲು ಲಿಂಕ್ ತೆರೆಯಿರಿ, ನಂತರ ಇಲ್ಲಿ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get authBackToLogin => 'ಲಾಗ್ ಇನ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String authSendAgainIn(int seconds) {
    return '$secondsಸೆ ನಂತರ ಮತ್ತೆ ಕಳುಹಿಸಿ';
  }

  @override
  String get authSendAgain => 'ಮತ್ತೆ ಕಳುಹಿಸಿ';

  @override
  String get authForgotTitle => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿರಾ?';

  @override
  String get authForgotBody => 'ನಿಮ್ಮ ಇಮೇಲ್ ಅಥವಾ ಮೊಬೈಲ್ ನಮೂದಿಸಿ, ನಾವು ರೀಸೆಟ್ ಲಿಂಕ್ ಕಳುಹಿಸುತ್ತೇವೆ.';

  @override
  String get authForgotBodyEmail => 'ನಿಮ್ಮ ಇಮೇಲ್ ನಮೂದಿಸಿ, ನಾವು ರೀಸೆಟ್ ಲಿಂಕ್ ಕಳುಹಿಸುತ್ತೇವೆ.';

  @override
  String get authIdentifierLabel => 'ಇಮೇಲ್ ಅಥವಾ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com ಅಥವಾ $phone';
  }

  @override
  String get authSendResetLink => 'ರೀಸೆಟ್ ಲಿಂಕ್ ಕಳುಹಿಸಿ';

  @override
  String get authRestored => 'ಮರಳಿ ಸ್ವಾಗತ. ನಿಮ್ಮ ಖಾತೆ ಮತ್ತೆ ಸಕ್ರಿಯವಾಗಿದೆ. ಅಳಿಸುವಿಕೆಯನ್ನು ರದ್ದುಗೊಳಿಸಲಾಗಿದೆ.';

  @override
  String get authWelcomeBack => 'ಮತ್ತೆ ಸ್ವಾಗತ';

  @override
  String get authLoginPitch =>
      'ಉದ್ಯೋಗಗಳಿಗೆ ಅರ್ಜಿ ಹಾಕಲು, ಸಿಬ್ಬಂದಿ ನೇಮಿಸಲು, ಖರೀದಿದಾರರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಲು ಮತ್ತು ಉಚಿತ ಜಾಹೀರಾತು ಪೋಸ್ಟ್ ಮಾಡಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get authSignInToContinue => 'ಮುಂದುವರಿಯಲು ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get authForgotLink => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿರಾ?';

  @override
  String get authLoggingIn => 'ಲಾಗ್ ಇನ್ ಆಗುತ್ತಿದೆ';

  @override
  String get authLoginWithOtp => 'ಬದಲಿಗೆ OTP ಯಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ';

  @override
  String get authNewHere => 'ಇಲ್ಲಿ ಹೊಸಬರೇ?';

  @override
  String get authCreateFreeAccount => 'ಉಚಿತ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get authCodeTitle => 'ಕೋಡ್‌ನಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ';

  @override
  String authCodeBodyEmail(int digits) {
    return 'ನಿಮ್ಮ ಇಮೇಲ್‌ಗೆ $digits ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸುತ್ತೇವೆ. ಪಾಸ್‌ವರ್ಡ್ ಬೇಕಿಲ್ಲ.';
  }

  @override
  String authCodeBody(int digits) {
    return 'ನಿಮ್ಮ ಇಮೇಲ್ ಅಥವಾ ಮೊಬೈಲ್ ಸಂಖ್ಯೆಗೆ $digits ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸುತ್ತೇವೆ. ಪಾಸ್‌ವರ್ಡ್ ಬೇಕಿಲ್ಲ.';
  }

  @override
  String get authSendCode => 'ಕೋಡ್ ಕಳುಹಿಸಿ';

  @override
  String get authLoginWithPassword => 'ಬದಲಿಗೆ ಪಾಸ್‌ವರ್ಡ್‌ನಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ';

  @override
  String get authEnterCode => 'ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String authCodeSentTo(int digits, String to) {
    return '$to ಗೆ $digits ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸಿದ್ದೇವೆ.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'ನಿಮಗೆ $digits ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸಿದ್ದೇವೆ.';
  }

  @override
  String get authCode => 'ಕೋಡ್';

  @override
  String get authVerifyLogin => 'ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಲಾಗ್ ಇನ್ ಮಾಡಿ';

  @override
  String get authChecking => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String authResendIn(int seconds) {
    return '$secondsಸೆ ನಂತರ ಮತ್ತೆ ಕಳುಹಿಸಿ';
  }

  @override
  String get authResendCode => 'ಕೋಡ್ ಮತ್ತೆ ಕಳುಹಿಸಿ';

  @override
  String get authUseDifferent => 'ಬೇರೆ ಇಮೇಲ್ ಅಥವಾ ಸಂಖ್ಯೆ ಬಳಸಿ';

  @override
  String get authPhoneVerified => 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get authEmailVerified => 'ಇಮೇಲ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get authVerifyContinue => 'ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಮುಂದುವರಿಯಿರಿ';

  @override
  String get authSendNewCode => 'ಹೊಸ ಕೋಡ್ ಕಳುಹಿಸಿ';

  @override
  String get authDoLater => 'ಇದನ್ನು ನಂತರ ಮಾಡಿ';

  @override
  String get authSignupPaused => 'ಸೈನ್ ಅಪ್ ತಾತ್ಕಾಲಿಕವಾಗಿ ನಿಂತಿದೆ';

  @override
  String get authSignupPausedBody => 'ಸದ್ಯಕ್ಕೆ ಹೊಸ ಖಾತೆಗಳನ್ನು ರಚಿಸಲಾಗುವುದಿಲ್ಲ. ದಯವಿಟ್ಟು ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authSignupTitle => 'ನಿಮ್ಮ ಉಚಿತ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get authSignupBody => 'ಮೊದಲು ನೀವು ಏನು ಮಾಡಲು ಬಯಸುತ್ತೀರಿ? ಉಳಿದದ್ದನ್ನು ಅದೇ ಖಾತೆಯಿಂದ ಮಾಡಬಹುದು.';

  @override
  String get authHaveAccount => 'ಈಗಾಗಲೇ ಖಾತೆ ಇದೆಯೇ?';

  @override
  String get authFewDetails => 'ಕೆಲವು ವಿವರಗಳು';

  @override
  String authSigningUpAs(String type) {
    return '$type ಆಗಿ ಸೈನ್ ಅಪ್ ಆಗುತ್ತಿದ್ದೀರಿ.';
  }

  @override
  String get authYourName => 'ನಿಮ್ಮ ಹೆಸರು';

  @override
  String get authMobileNumber => 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ';

  @override
  String get authEmail => 'ಇಮೇಲ್';

  @override
  String get authCreatingAccount => 'ಖಾತೆ ರಚಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String authStepOf(int step, int total) {
    return 'ಹಂತ $step / $total';
  }

  @override
  String get onbSkip => 'ಸ್ಕಿಪ್';

  @override
  String get onbGoHome => 'ನನ್ನ ಮುಖಪುಟಕ್ಕೆ ಹೋಗಿ';

  @override
  String get onbNext => 'ಮುಂದೆ';

  @override
  String get onbGetStarted => 'ಶುರು ಮಾಡಿ';

  @override
  String get onbJobsTitle => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಉದ್ಯೋಗಗಳು, ಇಂದೇ';

  @override
  String get onbJobsBody => 'ನಿಮ್ಮ ನಗರದಲ್ಲಿ ಪೂರ್ಣಾವಧಿ ಮತ್ತು ಅರೆಕಾಲಿಕ ಉದ್ಯೋಗಗಳು. ಒಂದೇ ಟ್ಯಾಪ್‌ನಲ್ಲಿ ಅರ್ಜಿ ಹಾಕಿ ಮತ್ತು ಉದ್ಯೋಗದಾತರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ.';

  @override
  String get onbLocalTitle => 'ಮನೆಯ ಹತ್ತಿರವೇ ದಿನಗೂಲಿ ಕೆಲಸ';

  @override
  String get onbLocalBody => 'ಅಡುಗೆಯವರು, ಡ್ರೈವರ್, ಎಲೆಕ್ಟ್ರಿಷಿಯನ್, ಸಹಾಯಕ: ನಿಮಿಷಗಳಲ್ಲಿ ಸ್ಥಳೀಯ ಕೆಲಸ ಅಥವಾ ಕೆಲಸಗಾರರನ್ನು ಹುಡುಕಿ.';

  @override
  String get onbSellTitle => 'ಹತ್ತಿರದಲ್ಲೇ ಖರೀದಿಸಿ ಮತ್ತು ಮಾರಿ';

  @override
  String get onbSellBody => 'ನಿಮಗೆ ಬೇಡವಾದದ್ದನ್ನು ಮಾರಿ, ನಿಮ್ಮ ಪ್ರದೇಶದ ಜನರಿಂದ ಒಳ್ಳೆಯ ಡೀಲ್‌ಗಳನ್ನು ಹುಡುಕಿ.';

  @override
  String get onbSafeTitle => 'ಸುರಕ್ಷಿತ, ಜೊತೆಗೆ ಮಜಾ ಕೂಡ';

  @override
  String get onbSafeBody => 'ಪರಿಶೀಲಿತ ಬ್ಯಾಡ್ಜ್ ನೋಡಿ, ಆ್ಯಪ್‌ನೊಳಗೇ ಚಾಟ್ ಮಾಡಿ, ಮತ್ತು ಪ್ರೀಮಿಯಂಗಾಗಿ ಕಾಯಿನ್ ಗಳಿಸಲು ಆಟಗಳನ್ನು ಆಡಿ.';

  @override
  String get onbWhereTitle => 'ನೀವು ಎಲ್ಲಿದ್ದೀರಿ?';

  @override
  String get onbWhereBody => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಜಾಹೀರಾತುಗಳು ಮತ್ತು ಉದ್ಯೋಗಗಳನ್ನು ಮೊದಲು ತೋರಿಸುತ್ತೇವೆ. ಇದನ್ನು ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಿಸಬಹುದು.';

  @override
  String get onbSearchCity => 'ನಿಮ್ಮ ನಗರ ಹುಡುಕಿ';

  @override
  String onbNoCity(String query) {
    return '\"$query\" ಗೆ ಯಾವುದೇ ನಗರ ಹೊಂದಿಕೆಯಾಗಿಲ್ಲ.';
  }

  @override
  String get accMobileSaved => 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಸೇವ್ ಆಗಿದೆ';

  @override
  String get accEmailSaved => 'ಇಮೇಲ್ ಸೇವ್ ಆಗಿದೆ';

  @override
  String get accContactIntro => 'ಖರೀದಿದಾರರು, ಉದ್ಯೋಗದಾತರು ಮತ್ತು ಕೆಲಸಗಾರರು ನಿಮ್ಮ ಸಂಖ್ಯೆಯಲ್ಲಿ ಸಂಪರ್ಕಿಸುತ್ತಾರೆ. ಯಾವುದರಿಂದಲಾದರೂ ಲಾಗ್ ಇನ್ ಮಾಡಬಹುದು.';

  @override
  String get accMobileSavedBody => 'ಇದು ಪರಿಶೀಲಿಸಲ್ಪಟ್ಟಿದೆ ಮತ್ತು ಈಗ ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿದೆ.';

  @override
  String get accEmailSavedBody => 'ಇದು ಪರಿಶೀಲಿಸಲ್ಪಟ್ಟಿದೆ ಮತ್ತು ಈಗ ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿದೆ. ಮುಂದಿನ ಬಾರಿ ಇದರಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get accMobileNumber => 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ';

  @override
  String get accEmail => 'ಇಮೇಲ್';

  @override
  String get accNotAddedYet => 'ಇನ್ನೂ ಸೇರಿಸಿಲ್ಲ';

  @override
  String accContactVerified(String value) {
    return '$value · ಪರಿಶೀಲಿಸಲಾಗಿದೆ';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · ಪರಿಶೀಲಿಸಿಲ್ಲ';
  }

  @override
  String get accChange => 'ಬದಲಾಯಿಸಿ';

  @override
  String get accAddNumber => 'ಸಂಖ್ಯೆ ಸೇರಿಸಿ';

  @override
  String get accAddEmail => 'ಇಮೇಲ್ ಸೇರಿಸಿ';

  @override
  String get accNewMobileNumber => 'ಹೊಸ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ';

  @override
  String get accNewEmail => 'ಹೊಸ ಇಮೇಲ್';

  @override
  String accCodeNoteNumber(int n) {
    return 'ಅದಕ್ಕೆ $n ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸುತ್ತೇವೆ. ನೀವು ಕೋಡ್ ನಮೂದಿಸುವವರೆಗೆ ಈಗಿನ ಸಂಖ್ಯೆಯೇ ಇರುತ್ತದೆ.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'ಅದಕ್ಕೆ $n ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸುತ್ತೇವೆ. ನೀವು ಕೋಡ್ ನಮೂದಿಸುವವರೆಗೆ ಈಗಿನ ಇಮೇಲ್ ಇರುತ್ತದೆ.';
  }

  @override
  String get accSendCode => 'ಕೋಡ್ ಕಳುಹಿಸಿ';

  @override
  String get accSending => 'ಕಳುಹಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get accCheckNewNumber => 'ನಿಮ್ಮ ಹೊಸ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸಿ';

  @override
  String get accCheckNewEmail => 'ನಿಮ್ಮ ಹೊಸ ಇಮೇಲ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String accCodeSentTo(int n, String target) {
    return '$target ಗೆ $n ಅಂಕಿಯ ಕೋಡ್ ಕಳುಹಿಸಿದ್ದೇವೆ.';
  }

  @override
  String get accCode => 'ಕೋಡ್';

  @override
  String get accVerifyAndSave => 'ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಸೇವ್ ಮಾಡಿ';

  @override
  String get accChecking => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get accUseDifferentNumber => 'ಬೇರೆ ಸಂಖ್ಯೆ ಬಳಸಿ';

  @override
  String get accUseDifferentEmail => 'ಬೇರೆ ಇಮೇಲ್ ಬಳಸಿ';

  @override
  String accResendIn(int seconds) {
    return '$secondsಸೆ ನಂತರ ಮತ್ತೆ ಕಳುಹಿಸಿ';
  }

  @override
  String get accSendNewCode => 'ಹೊಸ ಕೋಡ್ ಕಳುಹಿಸಿ';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'ಖಚಿತಪಡಿಸಲು $word ಎಂದು ಟೈಪ್ ಮಾಡಿ.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'ಖಚಿತಪಡಿಸಲು $word ಎಂದು ಟೈಪ್ ಮಾಡಿ';
  }

  @override
  String get accDeleteForGoodQ => 'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಬೇಕೇ?';

  @override
  String get accDeleteForGood => 'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ದಿನಗಳ', one: '$days ದಿನದ', zero: '$days ದಿನಗಳ');
    return 'ನೀವು ಎಲ್ಲಾ ಸಾಧನಗಳಿಂದ ಲಾಗ್ ಔಟ್ ಆಗುತ್ತೀರಿ. ರದ್ದುಗೊಳಿಸಲು $_temp0 ಒಳಗೆ ಲಾಗ್ ಇನ್ ಮಾಡಿ. ಅದರ ನಂತರ ಇದನ್ನು ಹಿಂಪಡೆಯಲಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String get accDeleteMyAccount => 'ನನ್ನ ಖಾತೆ ಅಳಿಸಿ';

  @override
  String get accDeleteScheduled => 'ನಿಮ್ಮ ಖಾತೆ ಅಳಿಸುವಿಕೆಗೆ ನಿಗದಿಯಾಗಿದೆ';

  @override
  String accDeleteScheduledBody(String when) {
    return 'ನೀವು ಎಲ್ಲೆಡೆ ಲಾಗ್ ಔಟ್ ಆಗಿದ್ದೀರಿ ಮತ್ತು ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಹಾಗೂ ಪೋಸ್ಟ್‌ಗಳು ಮರೆಯಾಗಿವೆ. ಮನಸ್ಸು ಬದಲಾಯಿತೇ? $when ಮೊದಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ, ಅಳಿಸುವಿಕೆ ರದ್ದಾಗುತ್ತದೆ.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'ರದ್ದುಗೊಳಿಸುವ ಅವಧಿ ಮುಗಿಯುವ';

  @override
  String get accGoToHomePage => 'ಮುಖಪುಟಕ್ಕೆ ಹೋಗಿ';

  @override
  String get accDeleteReadWhat => 'ಏನು ಅಳಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಏನು ಉಳಿಯುತ್ತದೆ ಎಂದು ಓದಿ';

  @override
  String get accDeleteBullet1 =>
      'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್, ಜಾಹೀರಾತುಗಳು ಮತ್ತು ಸ್ಥಳೀಯ ಕೆಲಸದ ಪೋಸ್ಟ್‌ಗಳು ತಕ್ಷಣ ಮರೆಯಾಗುತ್ತವೆ, ಮತ್ತು ನೀವು ಎಲ್ಲಾ ಸಾಧನಗಳಿಂದ ಲಾಗ್ ಔಟ್ ಆಗುತ್ತೀರಿ.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ದಿನಗಳ', one: '$days ದಿನದ', zero: '$days ದಿನಗಳ');
    return 'ರದ್ದುಗೊಳಿಸಲು $_temp0 ಒಳಗೆ ಲಾಗ್ ಇನ್ ಮಾಡಿ. ಅದರ ನಂತರ ಇದನ್ನು ಹಿಂಪಡೆಯಲಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String get accDeleteBullet3 => 'ಪಾವತಿಸಿದ ಪ್ಲಾನ್‌ಗಳಿಗೆ ಹಣ ಮರುಪಾವತಿ ಇಲ್ಲ.';

  @override
  String get accYourPassword => 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get accPasswordAgainEmpty => 'ಹೊಸ ಪಾಸ್‌ವರ್ಡ್ ಅನ್ನು ಮತ್ತೆ ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get accPasswordMismatch => 'ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get accCurrentPasswordEmpty => 'ನಿಮ್ಮ ಈಗಿನ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String get accCurrentPasswordWrong => 'ಅದು ನಿಮ್ಮ ಈಗಿನ ಪಾಸ್‌ವರ್ಡ್ ಅಲ್ಲ.';

  @override
  String get accSetPassword => 'ಪಾಸ್‌ವರ್ಡ್ ಹೊಂದಿಸಿ';

  @override
  String get accChangePassword => 'ಪಾಸ್‌ವರ್ಡ್ ಬದಲಿಸಿ';

  @override
  String accPasswordLastChanged(String ago) {
    return 'ಕೊನೆಯ ಬಾರಿ $ago ಬದಲಿಸಲಾಗಿದೆ.';
  }

  @override
  String get accPasswordIntroChange => 'ಬೇರೆಲ್ಲೂ ಬಳಸದ ಪಾಸ್‌ವರ್ಡ್ ಬಳಸಿ. ಇತರ ಸಾಧನಗಳು ಲಾಗ್ ಔಟ್ ಆಗುತ್ತವೆ.';

  @override
  String get accPasswordIntroSet => 'ನಿಮ್ಮ ಇಮೇಲ್ ಅಥವಾ ಸಂಖ್ಯೆ ಮತ್ತು ಈ ಪಾಸ್‌ವರ್ಡ್‌ನಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get accCurrentPassword => 'ಈಗಿನ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get accNewPassword => 'ಹೊಸ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get accPasswordMustDiffer => 'ನಿಮ್ಮ ಹೊಸ ಪಾಸ್‌ವರ್ಡ್ ಈಗಿನದಕ್ಕಿಂತ ಬೇರೆಯಾಗಿರಬೇಕು.';

  @override
  String get accTypeItAgain => 'ಮತ್ತೆ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get accForgotCurrentPassword => 'ಈಗಿನ ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿರಾ?';

  @override
  String get accUpdatePassword => 'ಪಾಸ್‌ವರ್ಡ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';

  @override
  String get accSetPasswordButton => 'ಪಾಸ್‌ವರ್ಡ್ ಹೊಂದಿಸಿ';

  @override
  String get accStrongPasswordHas => 'ಬಲವಾದ ಪಾಸ್‌ವರ್ಡ್‌ನಲ್ಲಿ ಇರಬೇಕಾದವು';

  @override
  String accRuleMinChars(int min) {
    return 'ಕನಿಷ್ಠ $min ಅಕ್ಷರಗಳು';
  }

  @override
  String get accRuleNumber => 'ಒಂದು ಸಂಖ್ಯೆ';

  @override
  String get accRuleSymbol => '! ಅಥವಾ - ನಂತಹ ಒಂದು ಚಿಹ್ನೆ';

  @override
  String get accPasswordTip => 'ಒಂದು ಸಂಖ್ಯೆಯೊಂದಿಗೆ ಮೂರು ಯಾದೃಚ್ಛಿಕ ಪದಗಳು, ಉದಾ. mango-river-42, ಬಲವಾಗಿಯೂ ನೆನಪಿಡಲು ಸುಲಭವಾಗಿಯೂ ಇರುತ್ತವೆ.';

  @override
  String get accPasswordChanged => 'ಪಾಸ್‌ವರ್ಡ್ ಬದಲಾಗಿದೆ';

  @override
  String get accPasswordChangedBody => 'ಮುಂದಿನ ಬಾರಿ ಲಾಗ್ ಇನ್ ಮಾಡುವಾಗ ಹೊಸ ಪಾಸ್‌ವರ್ಡ್ ಬಳಸಿ.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಇತರ ಸಾಧನಗಳಿಂದ',
      one: '$count ಇತರ ಸಾಧನದಿಂದ',
      zero: '$count ಇತರ ಸಾಧನಗಳಿಂದ',
    );
    return 'ನಿಮ್ಮನ್ನು $_temp0 ಲಾಗ್ ಔಟ್ ಮಾಡಿದ್ದೇವೆ.';
  }

  @override
  String get accSeeWhereLoggedIn => 'ನೀವು ಎಲ್ಲಿ ಲಾಗ್ ಇನ್ ಆಗಿದ್ದೀರಿ ಎಂದು ನೋಡಿ';

  @override
  String accRuleDone(String label) {
    return '$label: ಆಗಿದೆ';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: ಇನ್ನೂ ಇಲ್ಲ';
  }

  @override
  String get accPrivacyHelpShowPhone => 'ಆಫ್: ಖರೀದಿದಾರರು ಚಾಟ್ ಮೂಲಕ ಮಾತ್ರ ಸಂಪರ್ಕಿಸುತ್ತಾರೆ';

  @override
  String get accPrivacyHelpShowOnline => 'ಇತರರಿಗೆ ಚಾಟ್‌ನಲ್ಲಿ \"ಆನ್‌ಲೈನ್\" ಕಾಣುತ್ತದೆ';

  @override
  String get accPrivacyHelpPersonalisedAds => 'ಸಂಬಂಧಿತ ಜಾಹೀರಾತು ತೋರಿಸಲು ನನ್ನ ಚಟುವಟಿಕೆ ಬಳಸಿ';

  @override
  String get accPrivacyHelpSearchable => 'ನಿಮ್ಮ ರೆಸ್ಯೂಮ್ ಉದ್ಯೋಗದಾತರ ಹುಡುಕಾಟದಲ್ಲಿ ಕಾಣುತ್ತದೆ';

  @override
  String get accPrivacyHelpWhatsapp => 'ಕೋಡ್‌ಗಳು ಮತ್ತು ಅಪ್‌ಡೇಟ್‌ಗಳು WhatsApp ನಲ್ಲಿ, ಇದನ್ನು ಆನ್ ಮಾಡಿದ ನಂತರವೇ';

  @override
  String accSavedAnnounce(String what) {
    return '$what. ಸೇವ್ ಆಗಿದೆ.';
  }

  @override
  String get accNotifIntro => 'ಯಾವುದರ ಬಗ್ಗೆ, ಎಲ್ಲಿ ತಿಳಿಯಬೇಕು ಎಂದು ಆರಿಸಿ. ಬದಲಾವಣೆಗಳು ತಕ್ಷಣ ಸೇವ್ ಆಗುತ್ತವೆ.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$channel ಮೂಲಕ $topic';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$channel ಮೂಲಕ $topic ಆನ್';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$channel ಮೂಲಕ $topic ಆಫ್';
  }

  @override
  String get accSafetyMessagesAlways => 'ಲಾಗ್ ಇನ್ ಕೋಡ್‌ಗಳಂತಹ ನಿಮ್ಮ ಖಾತೆಯ ಸುರಕ್ಷತೆಯ ಸಂದೇಶಗಳನ್ನು ಯಾವಾಗಲೂ ಕಳುಹಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get accPrivacyIntro => 'ಇತರರು ಏನು ನೋಡಬೇಕು ಎಂದು ನಿರ್ಧರಿಸಿ. ಬದಲಾವಣೆಗಳು ತಕ್ಷಣ ಸೇವ್ ಆಗುತ್ತವೆ.';

  @override
  String accOptionOn(String option) {
    return '$option ಆನ್';
  }

  @override
  String accOptionOff(String option) {
    return '$option ಆಫ್';
  }

  @override
  String get accLabelHeadline => 'ಒಂದು ಹೆಡ್‌ಲೈನ್';

  @override
  String get accLabelBio => 'ನಿಮ್ಮ ಬಗ್ಗೆ ಕೆಲವು ಸಾಲುಗಳು';

  @override
  String get accPhotosOpenFailed => 'ನಿಮ್ಮ ಫೋಟೋಗಳನ್ನು ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String accPhotoType(String types) {
    return '$types ಫೋಟೋ ಬಳಸಿ.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'ಫೋಟೋ ಗರಿಷ್ಠ $mb MB ಇರಬಹುದು.';
  }

  @override
  String get accFileEmpty => 'ಫೈಲ್ ಖಾಲಿಯಾಗಿದೆ.';

  @override
  String get accPhotoSaved => 'ಫೋಟೋ ಸೇವ್ ಆಗಿದೆ';

  @override
  String get accAddPhoto => 'ಫೋಟೋ ಸೇರಿಸಿ';

  @override
  String get accChangePhoto => 'ಫೋಟೋ ಬದಲಾಯಿಸಿ';

  @override
  String get accNoMobile => 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಇಲ್ಲ';

  @override
  String get accMobileVerified => 'ಮೊಬೈಲ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get accMobileNotVerified => 'ಮೊಬೈಲ್ ಪರಿಶೀಲಿಸಿಲ್ಲ';

  @override
  String get accEmailVerified => 'ಇಮೇಲ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get accEmailNotVerified => 'ಇಮೇಲ್ ಪರಿಶೀಲಿಸಿಲ್ಲ';

  @override
  String get accProfileUpdated => 'ಪ್ರೊಫೈಲ್ ಅಪ್‌ಡೇಟ್ ಆಗಿದೆ';

  @override
  String get accPersonalDetails => 'ವೈಯಕ್ತಿಕ ವಿವರಗಳು';

  @override
  String get accFullName => 'ಪೂರ್ಣ ಹೆಸರು';

  @override
  String get accCity => 'ನಗರ';

  @override
  String get accTypeYourCity => 'ನಿಮ್ಮ ನಗರವನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get accHeadline => 'ಹೆಡ್‌ಲೈನ್';

  @override
  String get accHeadlineHint => 'ಉದಾ. ಡ್ರೈವರ್, 5 ವರ್ಷ · ಬಳಸಿದ ಫೋನ್ ಮಾರುತ್ತೇನೆ';

  @override
  String get accHeadlineHelp => 'ನೀವು ಏನು ಮಾಡುತ್ತೀರಿ, ಒಂದೇ ಸಾಲಿನಲ್ಲಿ. ನೀವು ಚಾಟ್ ಮಾಡುವವರಿಗೆ ಕಾಣುತ್ತದೆ.';

  @override
  String get accAbout => 'ನಿಮ್ಮ ಬಗ್ಗೆ';

  @override
  String get accAboutHint => 'ನಿಮ್ಮ ಬಗ್ಗೆ ಕೆಲವು ಸಾಲುಗಳು';

  @override
  String get accUnsavedChanges => 'ಸೇವ್ ಆಗದ ಬದಲಾವಣೆಗಳು';

  @override
  String get accAllChangesSaved => 'ಎಲ್ಲಾ ಬದಲಾವಣೆಗಳು ಸೇವ್ ಆಗಿವೆ';

  @override
  String get accSaveChanges => 'ಬದಲಾವಣೆಗಳನ್ನು ಸೇವ್ ಮಾಡಿ';

  @override
  String get accSaving => 'ಸೇವ್ ಆಗುತ್ತಿದೆ';

  @override
  String get accAddMobileHint => 'ಖರೀದಿದಾರರು, ಉದ್ಯೋಗದಾತರು ಮತ್ತು ಕೆಲಸಗಾರರು ಕರೆ ಮಾಡಲು ಒಂದನ್ನು ಸೇರಿಸಿ';

  @override
  String get accAddEmailHint => 'ಅದರಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಲು ಮತ್ತು ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಪಡೆಯಲು ಒಂದನ್ನು ಸೇರಿಸಿ';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system ನಲ್ಲಿ $browser';
  }

  @override
  String get accLogOut => 'ಲಾಗ್ ಔಟ್';

  @override
  String get accLoggedOutHere => 'ಈ ಸಾಧನದಲ್ಲಿ ಲಾಗ್ ಔಟ್ ಆಗಿದೆ';

  @override
  String get accLogOutThisDeviceQ => 'ಈ ಸಾಧನದಲ್ಲಿ ಲಾಗ್ ಔಟ್ ಮಾಡಬೇಕೇ?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device ಲಾಗ್ ಔಟ್ ಮಾಡಬೇಕೇ?';
  }

  @override
  String get accLogOutOneBody => 'ಅದನ್ನು ಬಳಸುವವರು ಮತ್ತೆ ಲಾಗ್ ಇನ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ.';

  @override
  String get accDeviceLoggedOut => 'ಆ ಸಾಧನ ಲಾಗ್ ಔಟ್ ಆಗಿದೆ.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಇತರ ಸಾಧನಗಳಿಂದ',
      one: '$count ಇತರ ಸಾಧನದಿಂದ',
      zero: '$count ಇತರ ಸಾಧನಗಳಿಂದ',
    );
    return '$_temp0 ಲಾಗ್ ಔಟ್ ಮಾಡಬೇಕೇ?';
  }

  @override
  String get accLogOutOthersBody => 'ಅವುಗಳನ್ನು ಬಳಸುವವರು ಮತ್ತೆ ಲಾಗ್ ಇನ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ. ನೀವು ಇಲ್ಲಿ ಲಾಗ್ ಇನ್ ಆಗಿಯೇ ಇರುತ್ತೀರಿ.';

  @override
  String get accLoggedOutOthersDone => 'ಇತರ ಎಲ್ಲಾ ಸಾಧನಗಳಿಂದ ಲಾಗ್ ಔಟ್ ಆಗಿದೆ.';

  @override
  String get accLogOutEverywhereQ => 'ಎಲ್ಲೆಡೆ ಲಾಗ್ ಔಟ್ ಮಾಡಬೇಕೇ?';

  @override
  String get accLogOutEverywhereBody => 'ಇದೂ ಸೇರಿ ಪ್ರತಿ ಸಾಧನದಲ್ಲೂ ಮತ್ತೆ ಲಾಗ್ ಇನ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ.';

  @override
  String get accLoggedOutEverywhere => 'ಎಲ್ಲೆಡೆ ಲಾಗ್ ಔಟ್ ಆಗಿದೆ';

  @override
  String get accSessionsIntro => 'ಯಾವುದಾದರೂ ಸಾಧನ ಗುರುತು ಸಿಗುತ್ತಿಲ್ಲವೇ? ಅದನ್ನು ಲಾಗ್ ಔಟ್ ಮಾಡಿ ಮತ್ತು ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ಬದಲಿಸಿ.';

  @override
  String get accLogOutAllOthers => 'ಇತರ ಎಲ್ಲಾ ಸಾಧನಗಳಿಂದ ಲಾಗ್ ಔಟ್ ಮಾಡಿ';

  @override
  String get accLogOutEverywhere => 'ಎಲ್ಲೆಡೆ ಲಾಗ್ ಔಟ್ ಮಾಡಿ';

  @override
  String get accActiveNow => 'ಈಗ ಸಕ್ರಿಯ';

  @override
  String accLastUsed(String ago) {
    return 'ಕೊನೆಯ ಬಳಕೆ $ago';
  }

  @override
  String get accThisDevice => 'ಈ ಸಾಧನ';

  @override
  String accLogOutDevice(String device) {
    return '$device ಲಾಗ್ ಔಟ್ ಮಾಡಿ';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins ಕಾಯಿನ್‌ಗಳು';
  }

  @override
  String get accEarningPaused => 'ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿ ಗಳಿಕೆ ತಡೆಹಿಡಿಯಲಾಗಿದೆ.';

  @override
  String get accCheckinDuplicate => 'ಇಂದು ಈಗಾಗಲೇ ಚೆಕ್ ಇನ್ ಮಾಡಿದ್ದೀರಿ.';

  @override
  String get accCheckinNothing => 'ಸದ್ಯಕ್ಕೆ ಚೆಕ್ ಇನ್‌ಗೆ ಏನೂ ಸಿಗುವುದಿಲ್ಲ.';

  @override
  String get accEarnCheckin => 'ಪ್ರತಿದಿನ ಚೆಕ್ ಇನ್ ಮಾಡಿ. ಬೋನಸ್‌ಗಾಗಿ ಸ್ಟ್ರೀಕ್ ಉಳಿಸಿಕೊಳ್ಳಿ.';

  @override
  String get accEarnGamePlay => 'ಲಾಗ್ ಇನ್ ಆಗಿರುವಾಗ ಯಾವುದೇ ಆಟ ಮುಗಿಸಿ.';

  @override
  String get accEarnGameWin => 'ಆಟದಲ್ಲಿ ಹೊಸ ಹಂತ ತಲುಪಿ, ಅಥವಾ ದಿನದ ಆಟ ಆಡಿ.';

  @override
  String get accEarnGameBadge => 'ಆಟದ ಬ್ಯಾಡ್ಜ್ ಗಳಿಸಿ. ಪ್ರತಿ ಬ್ಯಾಡ್ಜ್‌ಗೆ ಒಮ್ಮೆ ಮಾತ್ರ ಸಿಗುತ್ತದೆ.';

  @override
  String get accEarnInvite => 'ನಿಮ್ಮ ಸ್ನೇಹಿತರು ನಿಮ್ಮ ಲಿಂಕ್‌ನಿಂದ ಸೇರಿ ತಮ್ಮ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸಿದಾಗ ಸಿಗುತ್ತದೆ.';

  @override
  String get accPlay => 'ಆಡಿ';

  @override
  String get accSeeGames => 'ಆಟಗಳನ್ನು ನೋಡಿ';

  @override
  String get accInvite => 'ಆಹ್ವಾನಿಸಿ';

  @override
  String get accTabEarn => 'ಗಳಿಸಿ';

  @override
  String get accTabHistory => 'ಇತಿಹಾಸ';

  @override
  String get accTabInvite => 'ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಿ';

  @override
  String get accRulesNote => 'ಕಾಯಿನ್‌ಗಳು ಹಣವಲ್ಲ. ಅವನ್ನು ನಗದು ಮಾಡಲು ಅಥವಾ ಬೇರೆಯವರಿಗೆ ಕಳುಹಿಸಲು ಆಗುವುದಿಲ್ಲ. ಗಳಿಸುವ ಪ್ರತಿ ವಿಧಾನಕ್ಕೂ ದಿನದ ಮಿತಿ ಇದೆ.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'ಕಾಯಿನ್‌ಗಳು ಹಣವಲ್ಲ. ಅವನ್ನು ನಗದು ಮಾಡಲು ಅಥವಾ ಬೇರೆಯವರಿಗೆ ಕಳುಹಿಸಲು ಆಗುವುದಿಲ್ಲ, ಮತ್ತು ಗಳಿಸಿದ $days ದಿನಗಳ ನಂತರ ಹಳೆಯವು ಮೊದಲು ಮುಕ್ತಾಯವಾಗುತ್ತವೆ. ಗಳಿಸುವ ಪ್ರತಿ ವಿಧಾನಕ್ಕೂ ದಿನದ ಮಿತಿ ಇದೆ.';
  }

  @override
  String get accPausedBody => 'ನಿಮ್ಮ ಕಾಯಿನ್‌ಗಳು ನಿಮ್ಮಲ್ಲೇ ಇರುತ್ತವೆ. ಇದು ತಪ್ಪು ಎನಿಸಿದರೆ ಸಪೋರ್ಟ್ ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get accWaysToEarn => 'ಗಳಿಸುವ ವಿಧಾನಗಳು';

  @override
  String get accNoWaysToEarn => 'ಸದ್ಯಕ್ಕೆ ಗಳಿಸುವ ವಿಧಾನಗಳಿಲ್ಲ';

  @override
  String get accNoWaysToEarnBody => 'ಶೀಘ್ರದಲ್ಲೇ ಮತ್ತೆ ನೋಡಿ: ಕಾಯಿನ್ ಗಳಿಸುವ ಹೊಸ ವಿಧಾನಗಳು ಬರುತ್ತಿವೆ.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'ನಿಮ್ಮ ಕಾಯಿನ್‌ಗಳು: $amount';
  }

  @override
  String get accYourCoins => 'ನಿಮ್ಮ ಕಾಯಿನ್‌ಗಳು';

  @override
  String accEarnedTotal(String amount) {
    return 'ಒಟ್ಟು $amount ಗಳಿಸಲಾಗಿದೆ';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'ಸತತ $days ದಿನಗಳು', one: 'ಸತತ $days ದಿನ', zero: 'ಸತತ $days ದಿನಗಳು');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'ಸ್ಟ್ರೀಕ್ ಶುರು ಮಾಡಿ';

  @override
  String accStreakLabel(int days, int length) {
    return 'ಸ್ಟ್ರೀಕ್: $length ರಲ್ಲಿ $days ದಿನಗಳು';
  }

  @override
  String get accCheckinOff => 'ದೈನಂದಿನ ಚೆಕ್ ಇನ್ ಸದ್ಯಕ್ಕೆ ಆಫ್ ಆಗಿದೆ.';

  @override
  String get accCheckedInToday => 'ಇಂದು ಚೆಕ್ ಇನ್ ಆಗಿದೆ';

  @override
  String accCheckinButton(int coins) {
    return 'ಚೆಕ್ ಇನ್ · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'ಸ್ಟ್ರೀಕ್‌ನ $dayನೇ ದಿನಕ್ಕೆ $coins ಕಾಯಿನ್‌ಗಳು ಸಿಗುತ್ತವೆ.';
  }

  @override
  String get accPerBadge => 'ಪ್ರತಿ ಬ್ಯಾಡ್ಜ್‌ಗೆ';

  @override
  String accUsedToday(int used, int cap) {
    return 'ಇಂದು $cap ರಲ್ಲಿ $used';
  }

  @override
  String get accDoneToday => 'ಇಂದು ಆಗಿದೆ';

  @override
  String get accNoCoinsYet => 'ಇನ್ನೂ ಕಾಯಿನ್‌ಗಳಿಲ್ಲ';

  @override
  String get accNoCoinsYetBody => 'ನಿಮ್ಮ ಮೊದಲ ಕಾಯಿನ್‌ಗಳನ್ನು ಗಳಿಸಲು ಇಂದು ಚೆಕ್ ಇನ್ ಮಾಡಿ, ಆಟ ಆಡಿ ಅಥವಾ ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಿ.';

  @override
  String get accCoins => 'ಕಾಯಿನ್‌ಗಳು';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site ತಂಡದಿಂದ';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'ನಿಮ್ಮ ಲಿಂಕ್‌ನಿಂದ ಸೇರಿ $days ದಿನಗಳೊಳಗೆ ತಮ್ಮ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸುವ ಪ್ರತಿ ಸ್ನೇಹಿತರಿಗೆ $coins ಕಾಯಿನ್‌ಗಳು.';
  }

  @override
  String get accInvitePaused => 'ಆಹ್ವಾನದ ಬಹುಮಾನಗಳು ಸದ್ಯಕ್ಕೆ ತಡೆಹಿಡಿಯಲಾಗಿದೆ. ಸ್ನೇಹಿತರು ಈಗಲೂ ನಿಮ್ಮ ಲಿಂಕ್‌ನಿಂದ ಸೇರಬಹುದು.';

  @override
  String get accYourInvites => 'ನಿಮ್ಮ ಆಹ್ವಾನಗಳು';

  @override
  String get accNoInvites => 'ಇನ್ನೂ ಯಾರೂ ಇಲ್ಲ. ನಿಮ್ಮ ಲಿಂಕ್‌ನಿಂದ ಸೇರುವ ಸ್ನೇಹಿತರು ಇಲ್ಲಿ ಕಾಣುತ್ತಾರೆ.';

  @override
  String accInviteJoined(String ago) {
    return '$ago ಸೇರಿದ್ದಾರೆ';
  }

  @override
  String get accInviteWaiting => 'ಅವರು ತಮ್ಮ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸಲು ಕಾಯಲಾಗುತ್ತಿದೆ';

  @override
  String accInviteShareText(String site, String link) {
    return 'ನಾನು $site ನಲ್ಲಿ ನನ್ನ ಹತ್ತಿರದ ಉದ್ಯೋಗಗಳು, ಮನೆಗಳು ಮತ್ತು ಒಳ್ಳೆಯ ಡೀಲ್‌ಗಳನ್ನು ಹುಡುಕುತ್ತೇನೆ. ಇದು ಉಚಿತ. ನನ್ನ ಲಿಂಕ್‌ನಿಂದ ಸೇರಿ: $link';
  }

  @override
  String get accLinkCopied => 'ಲಿಂಕ್ ಕಾಪಿ ಆಗಿದೆ';

  @override
  String get accCouldNotOpen => 'ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಬದಲಿಗೆ ಲಿಂಕ್ ಕಾಪಿ ಮಾಡಿ.';

  @override
  String accInviteCode(String code) {
    return 'ಕೋಡ್ $code';
  }

  @override
  String get accCopied => 'ಕಾಪಿ ಆಗಿದೆ';

  @override
  String get accCopy => 'ನಕಲಿಸಿ';

  @override
  String accJoinMeOn(String site) {
    return '$site ನಲ್ಲಿ ನನ್ನೊಂದಿಗೆ ಸೇರಿ';
  }

  @override
  String get jobsApplyTitle => 'ಅರ್ಜಿ ಸಲ್ಲಿಸಿ';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return '$role ಖಾತೆಗಳು ಮಾತ್ರ ಅರ್ಜಿ ಹಾಕಬಹುದು';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'ನೀವು $role ಆಗಿ ಸೈನ್ ಇನ್ ಆಗಿದ್ದೀರಿ.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types ಫೈಲ್ ಬಳಸಿ.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'ಫೈಲ್ ಗರಿಷ್ಠ $mb MB ಇರಬಹುದು.';
  }

  @override
  String get jobsResumeEmpty => 'ಫೈಲ್ ಖಾಲಿಯಾಗಿದೆ.';

  @override
  String get jobsApplicationSent => 'ಅರ್ಜಿ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String get jobsAnswerThis => 'ಈ ಪ್ರಶ್ನೆಗೆ ಉತ್ತರಿಸಿ.';

  @override
  String get jobsResume => 'ರೆಸ್ಯೂಮ್';

  @override
  String jobsUploadingFile(String name) {
    return '$name ಅಪ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ';
  }

  @override
  String get jobsUploadResume => 'ರೆಸ್ಯೂಮ್ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ (ಐಚ್ಛಿಕ)';

  @override
  String get jobsCoverNoteName => 'ಕವರ್ ನೋಟ್';

  @override
  String get jobsCoverNoteLabel => 'ಕವರ್ ನೋಟ್ (ಐಚ್ಛಿಕ)';

  @override
  String get jobsCoverNoteHint => 'ನೀವು ಏಕೆ ಸೂಕ್ತರು?';

  @override
  String get jobsSendApplication => 'ಅರ್ಜಿ ಕಳುಹಿಸಿ';

  @override
  String get jobsSending => 'ಕಳುಹಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get jobsYourAnswerName => 'ನಿಮ್ಮ ಉತ್ತರ';

  @override
  String get jobsYes => 'ಹೌದು';

  @override
  String get jobsNo => 'ಇಲ್ಲ';

  @override
  String get jobsVerifiedCompany => 'ಪರಿಶೀಲಿತ ಕಂಪನಿ';

  @override
  String get jobsClosed => 'ಮುಚ್ಚಲಾಗಿದೆ';

  @override
  String jobsAppliedCount(int count) {
    return '$count ಜನ ಅರ್ಜಿ ಹಾಕಿದ್ದಾರೆ';
  }

  @override
  String get jobsLocation => 'ಸ್ಥಳ';

  @override
  String get jobsJobType => 'ಉದ್ಯೋಗದ ಪ್ರಕಾರ';

  @override
  String get jobsWorkMode => 'ಕೆಲಸದ ವಿಧಾನ';

  @override
  String get jobsExperience => 'ಅನುಭವ';

  @override
  String get jobsEducation => 'ಶಿಕ್ಷಣ';

  @override
  String get jobsOpenings => 'ಖಾಲಿ ಹುದ್ದೆಗಳು';

  @override
  String get jobsHiring => 'ನೇಮಕಾತಿ ಪ್ರಕಾರ';

  @override
  String get jobsNoLongerTaking => 'ಈಗ ಅರ್ಜಿಗಳನ್ನು ಸ್ವೀಕರಿಸುತ್ತಿಲ್ಲ';

  @override
  String get jobsSkills => 'ಕೌಶಲ್ಯಗಳು';

  @override
  String get jobsAboutJob => 'ಉದ್ಯೋಗದ ಬಗ್ಗೆ';

  @override
  String get jobsRequirements => 'ಅವಶ್ಯಕತೆಗಳು';

  @override
  String get jobsResponsibilities => 'ಜವಾಬ್ದಾರಿಗಳು';

  @override
  String get jobsPerks => 'ನಿಮಗೆ ಏನು ಸಿಗುತ್ತದೆ';

  @override
  String get jobsDocuments => 'ತರಬೇಕಾದ ದಾಖಲೆಗಳು';

  @override
  String get jobsDocumentsNote => 'ಸಂದರ್ಶನದಲ್ಲಿ ಅಥವಾ ಸೇರುವಾಗ ತೋರಿಸಿ. ಅದಕ್ಕೂ ಮೊದಲು ಪ್ರತಿ ಕಳುಹಿಸಬೇಡಿ, ಹಣ ಕೊಡಬೇಡಿ.';

  @override
  String get jobsInterviewSteps => 'ಸಂದರ್ಶನ ಹೇಗೆ ನಡೆಯುತ್ತದೆ';

  @override
  String get jobsBenefits => 'ಪ್ರಯೋಜನಗಳು';

  @override
  String get jobsSimilarJobs => 'ಇದೇ ರೀತಿಯ ಉದ್ಯೋಗಗಳು';

  @override
  String get jobsSaved => 'ಉದ್ಯೋಗ ಸೇವ್ ಆಗಿದೆ';

  @override
  String get jobsRemovedFromSaved => 'ಸೇವ್ ಮಾಡಿದ್ದರಿಂದ ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get jobsRemoveFromSaved => 'ಸೇವ್ ಮಾಡಿದ್ದರಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String get jobsSaveJob => 'ಉದ್ಯೋಗ ಸೇವ್ ಮಾಡಿ';

  @override
  String get jobsApplyNow => 'ಈಗ ಅರ್ಜಿ ಹಾಕಿ';

  @override
  String get jobsApplicationsClosed => 'ಅರ್ಜಿಗಳು ಮುಚ್ಚಿವೆ';

  @override
  String get jobsFindNext => 'ನಿಮ್ಮ ಮುಂದಿನ ಉದ್ಯೋಗ ಹುಡುಕಿ';

  @override
  String get jobsSearchHint => 'ಉದ್ಯೋಗದ ಹೆಸರು, ಕೌಶಲ್ಯ ಅಥವಾ ಕಂಪನಿ';

  @override
  String get jobsClearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಉದ್ಯೋಗಗಳು', one: '$count ಉದ್ಯೋಗ', zero: '$count ಉದ್ಯೋಗಗಳು');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'ಯಾವುದೇ ಉದ್ಯೋಗ ಹೊಂದಿಕೆಯಾಗಿಲ್ಲ';

  @override
  String get jobsNoMatchBody => 'ಕಡಿಮೆ ಫಿಲ್ಟರ್‌ಗಳು ಅಥವಾ ಬೇರೆ ಹುಡುಕಾಟ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get jobsAppsForSeekers => 'ಅರ್ಜಿಗಳು ಉದ್ಯೋಗಾಕಾಂಕ್ಷಿಗಳಿಗೆ';

  @override
  String get jobsAppsForSeekersBody => 'ನೀವು ವ್ಯಾಪಾರ ಖಾತೆಯಿಂದ ಸೈನ್ ಇನ್ ಆಗಿದ್ದೀರಿ. ನಿಮ್ಮ ಅರ್ಜಿಗಳನ್ನು ನೋಡಲು ಉದ್ಯೋಗಾಕಾಂಕ್ಷಿ ಖಾತೆಯಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get jobsTrackEvery => 'ನೀವು ಅರ್ಜಿ ಹಾಕಿದ ಪ್ರತಿ ಉದ್ಯೋಗವನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';

  @override
  String get jobsAll => 'ಎಲ್ಲಾ';

  @override
  String get jobsNothingInList => 'ಈ ಪಟ್ಟಿಯಲ್ಲಿ ಏನೂ ಇಲ್ಲ';

  @override
  String get jobsTryAnotherStage => 'ಬೇರೆ ಹಂತ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get jobsNoApplications => 'ಇನ್ನೂ ಅರ್ಜಿಗಳಿಲ್ಲ';

  @override
  String get jobsNoApplicationsBody => 'ಉದ್ಯೋಗಕ್ಕೆ ಅರ್ಜಿ ಹಾಕಿ ಮತ್ತು ಪ್ರತಿ ಹಂತವನ್ನು ಇಲ್ಲಿ ನೋಡಿ: ನೋಡಲಾಗಿದೆ, ಶಾರ್ಟ್‌ಲಿಸ್ಟ್, ಸಂದರ್ಶನ, ನೇಮಕ.';

  @override
  String get jobsFindJobs => 'ಉದ್ಯೋಗ ಹುಡುಕಿ';

  @override
  String get jobsMyApplications => 'ನನ್ನ ಅರ್ಜಿಗಳು';

  @override
  String get jobsWithdrawQ => 'ನಿಮ್ಮ ಅರ್ಜಿ ಹಿಂಪಡೆಯಬೇಕೇ?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title ಗೆ ನಿಮ್ಮನ್ನು ಪರಿಗಣಿಸಲಾಗುವುದಿಲ್ಲ. ಇದನ್ನು ರದ್ದುಗೊಳಿಸಲಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String get jobsKeepIt => 'ಇರಲಿ';

  @override
  String get jobsWithdraw => 'ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get jobsWithdrawn => 'ಅರ್ಜಿ ಹಿಂಪಡೆಯಲಾಗಿದೆ';

  @override
  String get jobsRejectedNote => 'ಈ ಬಾರಿ ಆಯ್ಕೆಯಾಗಿಲ್ಲ. ಉದ್ಯೋಗದಾತರು ಬೇರೆ ಅಭ್ಯರ್ಥಿಗಳನ್ನು ಆರಿಸಿದ್ದಾರೆ.';

  @override
  String get jobsWithdrewNote => 'ನೀವು ಈ ಅರ್ಜಿಯನ್ನು ಹಿಂಪಡೆದಿದ್ದೀರಿ.';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago ಅರ್ಜಿ ಹಾಕಲಾಗಿದೆ';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago ಅಪ್‌ಡೇಟ್ ಆಗಿದೆ';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'ಹಂತ: $stage';
  }

  @override
  String get companyCity => 'ನಗರ';

  @override
  String get companyTypeCity => 'ನಗರವನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String companyClearFilter(String label) {
    return '$label ತೆರವುಗೊಳಿಸಿ';
  }

  @override
  String get companyIntro => 'ಪ್ರೊಫೈಲ್‌ಗಳು ಮತ್ತು ತೆರೆದ ಉದ್ಯೋಗಗಳು. ನೇರವಾಗಿ, ಉಚಿತವಾಗಿ ಅರ್ಜಿ ಹಾಕಿ.';

  @override
  String get companyNameHint => 'ಕಂಪನಿಯ ಹೆಸರು';

  @override
  String get companyIndustry => 'ಕೈಗಾರಿಕೆ';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಕಂಪನಿಗಳು ಸಿಕ್ಕಿವೆ',
      one: '$count ಕಂಪನಿ ಸಿಕ್ಕಿದೆ',
      zero: '$count ಕಂಪನಿಗಳು ಸಿಕ್ಕಿವೆ',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'ಈಗ ನೇಮಕ ಮಾಡುತ್ತಿರುವ ಕಂಪನಿಗಳು';

  @override
  String get companiesNoMatch => 'ಯಾವುದೇ ಕಂಪನಿ ಹೊಂದಿಕೆಯಾಗಿಲ್ಲ';

  @override
  String get companiesNoneYet => 'ಇನ್ನೂ ಯಾವುದೇ ಕಂಪನಿ ಇಲ್ಲ';

  @override
  String get companiesNoMatchBody => 'ಚಿಕ್ಕ ಹೆಸರು ಅಥವಾ ಕಡಿಮೆ ಫಿಲ್ಟರ್‌ಗಳನ್ನು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get companiesNoneYetBody => 'ಕಂಪನಿಗಳು ಸೇರಿದಂತೆ ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get companiesClearAll => 'ಎಲ್ಲಾ ಫಿಲ್ಟರ್‌ಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ತೆರೆದ ಉದ್ಯೋಗಗಳು',
      one: '$count ತೆರೆದ ಉದ್ಯೋಗ',
      zero: '$count ತೆರೆದ ಉದ್ಯೋಗಗಳು',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'ಕಂಪನಿ';

  @override
  String companyCouldNotOpen(String url) {
    return '$url ತೆರೆಯಲಾಗಲಿಲ್ಲ';
  }

  @override
  String get companySize => 'ಕಂಪನಿಯ ಗಾತ್ರ';

  @override
  String get companyFounded => 'ಸ್ಥಾಪನೆ';

  @override
  String get companyHeadquarters => 'ಪ್ರಧಾನ ಕಚೇರಿ';

  @override
  String get companyType => 'ಪ್ರಕಾರ';

  @override
  String get companyWebsite => 'ವೆಬ್‌ಸೈಟ್';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಉದ್ಯೋಗಗಳು ಪೋಸ್ಟ್ ಆಗಿವೆ',
      one: '$count ಉದ್ಯೋಗ ಪೋಸ್ಟ್ ಆಗಿದೆ',
      zero: '$count ಉದ್ಯೋಗಗಳು ಪೋಸ್ಟ್ ಆಗಿವೆ',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name ಬಗ್ಗೆ';
  }

  @override
  String companyNoDescription(String name) {
    return '$name ಇನ್ನೂ ವಿವರಣೆ ಸೇರಿಸಿಲ್ಲ.';
  }

  @override
  String get companyMission => 'ಧ್ಯೇಯ';

  @override
  String get companyBenefits => 'ಪ್ರಯೋಜನಗಳು';

  @override
  String companyJobsAt(String name) {
    return '$name ನಲ್ಲಿ ಉದ್ಯೋಗಗಳು';
  }

  @override
  String get companyNoOpenJobs => 'ಸದ್ಯಕ್ಕೆ ತೆರೆದ ಉದ್ಯೋಗಗಳಿಲ್ಲ';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name ನ ಹೊಸ ಉದ್ಯೋಗಗಳು ಇಲ್ಲಿ ಮತ್ತು ಉದ್ಯೋಗಗಳ ಪುಟದಲ್ಲಿ ಕಾಣುತ್ತವೆ.';
  }

  @override
  String get companyBrowseAllJobs => 'ಎಲ್ಲಾ ಉದ್ಯೋಗಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String blogMinRead(int n) {
    return '$n ನಿಮಿಷದ ಓದು';
  }

  @override
  String get blogAll => 'ಎಲ್ಲಾ';

  @override
  String get blogIntro => 'ಉದ್ಯೋಗ ಹುಡುಕಾಟ, ಹಣ ಮತ್ತು ದಿನನಿತ್ಯದ ಕೆಲಸಕ್ಕೆ ಸಲಹೆಗಳು.';

  @override
  String get blogSearchHint => 'ಬ್ಲಾಗ್ ಹುಡುಕಿ';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಪೋಸ್ಟ್‌ಗಳು', one: '$count ಪೋಸ್ಟ್', zero: '$count ಪೋಸ್ಟ್‌ಗಳು');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'ಬ್ಲಾಗ್';

  @override
  String get blogEmptyTitle => 'ಇಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ಪೋಸ್ಟ್ ಇಲ್ಲ';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" ಗೆ ಏನೂ ಸಿಗಲಿಲ್ಲ. ಚಿಕ್ಕ ಪದ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ವರ್ಗವನ್ನು ನೋಡಿ.';
  }

  @override
  String get blogEmptyBody => 'ವರ್ಗವನ್ನು ನೋಡಿ, ಅಥವಾ ಎಲ್ಲಾ ಪೋಸ್ಟ್‌ಗಳನ್ನು ನೋಡಿ.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಓದುಗಳು', one: '$count ಓದು', zero: '$count ಓದುಗಳು');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'ಪದೇ ಪದೇ ಕೇಳಲಾಗುವ ಪ್ರಶ್ನೆಗಳು';

  @override
  String get blogWrittenBy => 'ಬರೆದವರು';

  @override
  String get blogReadNext => 'ಮುಂದೆ ಓದಿ';

  @override
  String get gamesIntro => 'ಉಚಿತ ಬುದ್ಧಿ, ಪದ, ನೆನಪು ಮತ್ತು ರಸಪ್ರಶ್ನೆ ಆಟಗಳು. ನೀವು ಮೇಲೇರಿದಂತೆ ಹಂತಗಳು ಕಠಿಣವಾಗುತ್ತವೆ.';

  @override
  String get gamesAll => 'ಎಲ್ಲಾ ಆಟಗಳು';

  @override
  String get gamesTitle => 'ಗೇಮ್ಸ್';

  @override
  String get gamesEmptyTitle => 'ಇಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ಆಟ ಇಲ್ಲ';

  @override
  String get gamesEmptyBody => 'ಬೇರೆ ವರ್ಗ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get gamesCoins => 'ಕಾಯಿನ್‌ಗಳು';

  @override
  String get gamesDayStreak => 'ದಿನಗಳ ಸ್ಟ್ರೀಕ್';

  @override
  String get gamesPlayToday => 'ಉಳಿಸಿಕೊಳ್ಳಲು ಇಂದು ಆಡಿ';

  @override
  String get gamesBestStreak => 'ಅತ್ಯುತ್ತಮ ಸ್ಟ್ರೀಕ್';

  @override
  String get gamesPlays => 'ಆಡಿದ ಸಲ';

  @override
  String get gamesGuestPitch => 'ಸ್ಟ್ರೀಕ್ ಉಳಿಸಲು, ಕಾಯಿನ್ ಗಳಿಸಲು ಮತ್ತು ಲೀಡರ್‌ಬೋರ್ಡ್‌ಗಳಿಗೆ ಸೇರಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String gamesDaily(String date) {
    return 'ದಿನದ ಸವಾಲು · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count ಬಾರಿ ಆಡಲಾಗಿದೆ';
  }

  @override
  String gamesBest(String score) {
    return 'ಅತ್ಯುತ್ತಮ $score';
  }

  @override
  String get gamesGame => 'ಆಟ';

  @override
  String get gamesSeeAll => 'ಎಲ್ಲಾ ಆಟಗಳನ್ನು ನೋಡಿ';

  @override
  String gamesYourBest(String score) {
    return 'ನಿಮ್ಮ ಅತ್ಯುತ್ತಮ $score';
  }

  @override
  String get gamesNotAvailable => 'ಈ ಆಟ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get gamesTryAnother => 'ಸದ್ಯಕ್ಕೆ ಬೇರೆ ಆಟ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get gamesPlay => 'ಆಡಿ';

  @override
  String get gamesOpensInTab => 'ಆ್ಯಪ್‌ನೊಳಗಿನ ಬ್ರೌಸರ್ ಟ್ಯಾಬ್‌ನಲ್ಲಿ ತೆರೆಯುತ್ತದೆ.';

  @override
  String get toolsCouldNotOpenPage => 'ಈ ಪುಟ ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get toolsTool => 'ಟೂಲ್';

  @override
  String get toolsSeeAll => 'ಎಲ್ಲಾ ಟೂಲ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get toolsNotAvailable => 'ಈ ಟೂಲ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get toolsNotAvailableBody => 'ಇದು ಅಪ್‌ಡೇಟ್ ಆಗುತ್ತಿದೆ. ಸದ್ಯಕ್ಕೆ ಬೇರೆ ಟೂಲ್ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get toolsOpen => 'ಟೂಲ್ ತೆರೆಯಿರಿ';

  @override
  String get toolsAllChip => 'ಎಲ್ಲಾ';

  @override
  String get toolsIntro => 'ಕ್ಯಾಲ್ಕುಲೇಟರ್, ಕನ್ವರ್ಟರ್, ಪಠ್ಯ, ಚಿತ್ರ ಮತ್ತು ಡೆವಲಪರ್ ಟೂಲ್‌ಗಳು. ಸೈನ್ ಅಪ್ ಬೇಕಿಲ್ಲ.';

  @override
  String get toolsSearchHint => 'ಟೂಲ್ ಹುಡುಕಿ, ಉದಾ. EMI ಅಥವಾ GST';

  @override
  String get toolsMostUsed => 'ಹೆಚ್ಚು ಬಳಸಿದವು';

  @override
  String toolsResultsFor(String term) {
    return '“$term” ಗೆ ಫಲಿತಾಂಶಗಳು';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” ಗೆ ಫಲಿತಾಂಶಗಳು · $count';
  }

  @override
  String get toolsAll => 'ಎಲ್ಲಾ ಟೂಲ್‌ಗಳು';

  @override
  String toolsAllCount(int count) {
    return 'ಎಲ್ಲಾ ಟೂಲ್‌ಗಳು · $count';
  }

  @override
  String get toolsTitle => 'ಉಚಿತ ಟೂಲ್‌ಗಳು';

  @override
  String get toolsEmptyTitle => 'ಇಲ್ಲಿ ಯಾವುದೇ ಟೂಲ್ ಇಲ್ಲ';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" ಗೆ ಇನ್ನೂ ಯಾವುದೇ ಟೂಲ್ ಇಲ್ಲ. ಬೇರೆ ಪದ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ವರ್ಗವನ್ನು ನೋಡಿ.';
  }

  @override
  String get toolsEmptyBody => 'ಬದಲಿಗೆ ವರ್ಗವನ್ನು ನೋಡಿ.';

  @override
  String toolsUseCount(String count) {
    return '$count ಬಳಕೆಗಳು';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url ತೆರೆಯಲಾಗಲಿಲ್ಲ';
  }

  @override
  String get infoOfficialSource => 'ಅಧಿಕೃತ ಮೂಲ';

  @override
  String infoGovNotice(String site) {
    return '$site ಒಂದು ಖಾಸಗಿ ವೇದಿಕೆ ಮತ್ತು ಯಾವುದೇ ಸರ್ಕಾರಿ ಸಂಸ್ಥೆಯನ್ನು ಪ್ರತಿನಿಧಿಸುವುದಿಲ್ಲ. ಈ ಮಾಹಿತಿ ಸಾಮಾನ್ಯ ಮಾರ್ಗದರ್ಶನಕ್ಕಾಗಿ ಮಾತ್ರ; ಇತ್ತೀಚಿನ ನಿಯಮಗಳಿಗಾಗಿ ಅಧಿಕೃತ ಮೂಲವನ್ನು ಪರಿಶೀಲಿಸಿ.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'ಅಧಿಕೃತ ಮೂಲ: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'ಹಕ್ಕು ನಿರಾಕರಣೆ ಮತ್ತು ಎಲ್ಲಾ ಅಧಿಕೃತ ಮೂಲಗಳು';

  @override
  String get homeSearch => 'ಹುಡುಕಿ';

  @override
  String get homeNotifications => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String homeNotificationsUnread(int count) {
    return 'ಅಧಿಸೂಚನೆಗಳು, $count ಓದದವು';
  }

  @override
  String get homeGuestTitle => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಉದ್ಯೋಗಗಳು, ಮನೆಗಳು ಮತ್ತು ಡೀಲ್‌ಗಳು';

  @override
  String homeGoodMorning(String name) {
    return 'ಶುಭೋದಯ, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'ಶುಭ ಮಧ್ಯಾಹ್ನ, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'ಶುಭ ಸಂಜೆ, $name';
  }

  @override
  String get homeWhatsNew => 'ಇಂದಿನ ಹೊಸದು ಇಲ್ಲಿದೆ.';

  @override
  String homeWhatsNewIn(String city) {
    return 'ಇಂದು $city ನಲ್ಲಿ ನಿಮಗಾಗಿ ಹೊಸದು ಇಲ್ಲಿದೆ.';
  }

  @override
  String get homeLatestJobs => 'ಇತ್ತೀಚಿನ ಉದ್ಯೋಗಗಳು';

  @override
  String homeJobsIn(String city) {
    return '$city ನಲ್ಲಿ ಉದ್ಯೋಗಗಳು';
  }

  @override
  String get homeAllJobs => 'ಎಲ್ಲಾ ಉದ್ಯೋಗಗಳು';

  @override
  String get homeFreshAds => 'ಹೊಸ ಜಾಹೀರಾತುಗಳು';

  @override
  String get homeFreshAdsNear => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಹೊಸ ಜಾಹೀರಾತುಗಳು';

  @override
  String get homeSeeAll => 'ಎಲ್ಲಾ ನೋಡಿ';

  @override
  String get homePickCity => 'ನಗರ ಆರಿಸಿ';

  @override
  String get homeOneAccount => 'ಒಂದೇ ಉಚಿತ ಖಾತೆ';

  @override
  String get homeOneAccountBody => 'ಉದ್ಯೋಗಗಳಿಗೆ ಅರ್ಜಿ ಹಾಕಿ, ಜಾಹೀರಾತು ಸೇವ್ ಮಾಡಿ ಮತ್ತು ಮಾರಾಟಗಾರರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ.';

  @override
  String get homeNothingYet => 'ಇಲ್ಲಿ ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get homeHeroLine1 => 'ಕೆಲಸವೂ.';

  @override
  String get homeHeroLine2 => 'ಸಾಮಾನೂ.';

  @override
  String get homeHeroLine3 => 'ಎಲ್ಲವೂ ಹತ್ತಿರದಲ್ಲೇ.';

  @override
  String get homeHeroSub => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಉದ್ಯೋಗಗಳು, ದಿನಗೂಲಿ ಕೆಲಸ ಮತ್ತು ಉತ್ತಮ ಡೀಲ್‌ಗಳು.';

  @override
  String get homeSearchHint => 'ಮನೆ, ಉದ್ಯೋಗ, ಕಾರು, ಫೋನ್ ಹುಡುಕಿ…';

  @override
  String get homeExplore => 'ವರ್ಗದ ಪ್ರಕಾರ ಅನ್ವೇಷಿಸಿ';

  @override
  String get homeLocalWork => 'ಇಂದಿನ ಕೆಲಸ: ದಿನಗೂಲಿ ಕೆಲಸ';

  @override
  String get homeAllLocalWork => 'ಎಲ್ಲಾ ಸ್ಥಳೀಯ ಕೆಲಸಗಳು';

  @override
  String get homeTrustTitle => 'ಭಾರತದ ವಿಶ್ವಾಸಾರ್ಹ ಸ್ಥಳೀಯ ಮಾರುಕಟ್ಟೆ';

  @override
  String get homeTrust1Title => 'ಪರಿಶೀಲಿತ ಜನರು';

  @override
  String get homeTrust1 => 'ಪರಿಶೀಲಿಸಿದ ಫೋನ್ ಸಂಖ್ಯೆಗಳು ಮತ್ತು ಕಂಪನಿಗಳನ್ನು ಪ್ರತಿ ಪೋಸ್ಟ್‌ನಲ್ಲಿ ಗುರುತಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get homeTrust2Title => 'ನಿಮ್ಮ ಸಂಖ್ಯೆ ಹಂಚಿಕೊಳ್ಳದೆ ಚಾಟ್ ಮಾಡಿ';

  @override
  String get homeTrust2 => 'ಮೊದಲು QuikJob ನೊಳಗೇ ಮಾತನಾಡಿ; ನೀವು ಬಯಸಿದಾಗ ಮಾತ್ರ ಸಂಖ್ಯೆ ಹಂಚಿಕೊಳ್ಳಿ.';

  @override
  String get homeTrust3Title => 'ಪೋಸ್ಟ್ ಮಾಡುವುದು ಯಾವಾಗಲೂ ಉಚಿತ';

  @override
  String get homeTrust3 => 'ಉದ್ಯೋಗಗಳು, ದಿನಗೂಲಿ ಕೆಲಸ ಮತ್ತು ಜಾಹೀರಾತುಗಳು, ಒಂದು ನಿಮಿಷದಲ್ಲಿ ಉಚಿತವಾಗಿ ಪೋಸ್ಟ್.';

  @override
  String get tfTitle => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ';

  @override
  String get tfAppBody => 'ನಿಮ್ಮ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್ ತೆರೆಯಿರಿ ಮತ್ತು ಈ ಖಾತೆಗೆ ಅದು ತೋರಿಸುವ 6 ಅಂಕಿಯ ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String get tfBackupBody => 'ಇದನ್ನು ಆನ್ ಮಾಡುವಾಗ ನೀವು ಉಳಿಸಿಕೊಂಡ ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳಲ್ಲಿ ಒಂದನ್ನು ನಮೂದಿಸಿ. ಪ್ರತಿ ಕೋಡ್ ಒಮ್ಮೆ ಮಾತ್ರ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get tfAppLabel => 'ಆ್ಯಪ್‌ನ ಕೋಡ್';

  @override
  String get tfBackupLabel => 'ಬ್ಯಾಕಪ್ ಕೋಡ್';

  @override
  String get tfUseBackup => 'ಫೋನ್ ಕಳೆದುಹೋಯಿತೇ? ಬ್ಯಾಕಪ್ ಕೋಡ್ ಬಳಸಿ';

  @override
  String get tfUseApp => 'ಬದಲಿಗೆ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್ ಬಳಸಿ';

  @override
  String get tfExpiredTitle => 'ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get tfExpiredBody => 'ಈ ಸೈನ್ ಇನ್‌ಗೆ ತುಂಬಾ ಸಮಯ ಹಿಡಿಯಿತು ಅಥವಾ ತುಂಬಾ ತಪ್ಪು ಕೋಡ್‌ಗಳು ಬಂದವು. ಹೊಸ ಅವಕಾಶಕ್ಕಾಗಿ ನಿಮ್ಮ ವಿವರಗಳನ್ನು ಮತ್ತೆ ನಮೂದಿಸಿ.';

  @override
  String get tfBackToLogin => 'ಲಾಗ್ ಇನ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get valSecondFactor => 'ನಿಮ್ಮ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್‌ನ 6 ಅಂಕಿಯ ಕೋಡ್ ಅಥವಾ ಬ್ಯಾಕಪ್ ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String get valTotp => 'ಆ್ಯಪ್‌ನ 6 ಅಂಕಿಯ ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String get tfPitch => 'ಪ್ರತಿ ಲಾಗ್ ಇನ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ ಒಂದು ಕೋಡ್, ಹೀಗಾಗಿ ಪಾಸ್‌ವರ್ಡ್ ಒಂದೇ ಒಳಗೆ ಬರಲು ಸಾಕಾಗುವುದಿಲ್ಲ.';

  @override
  String get tfOnTitle => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಆನ್ ಆಗಿದೆ';

  @override
  String get tfOffTitle => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಆಫ್ ಆಗಿದೆ';

  @override
  String get tfOffBody =>
      'ಉಚಿತ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್‌ನೊಂದಿಗೆ ಇದನ್ನು ಆನ್ ಮಾಡಿ. ಯಾರಿಗಾದರೂ ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ತಿಳಿದರೂ, ನಿಮ್ಮ ಫೋನ್ ಇಲ್ಲದೆ ಅವರು ಲಾಗ್ ಇನ್ ಆಗಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get tfUnavailable => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಸದ್ಯಕ್ಕೆ ಲಭ್ಯವಿಲ್ಲ. ದಯವಿಟ್ಟು ನಂತರ ಮತ್ತೆ ನೋಡಿ.';

  @override
  String get tfTurnOn => 'ಆನ್ ಮಾಡಿ';

  @override
  String get tfTurnOff => 'ಆಫ್ ಮಾಡಿ';

  @override
  String get tfTurnedOff => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಆಫ್ ಆಗಿದೆ.';

  @override
  String get tfAppRow => 'ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್';

  @override
  String tfOnSince(String when) {
    return '$when ಆನ್ ಮಾಡಲಾಗಿದೆ. ಪ್ರತಿ ಲಾಗ್ ಇನ್ ಅದರ ಕೋಡ್ ಕೇಳುತ್ತದೆ.';
  }

  @override
  String get tfBackupRow => 'ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳು';

  @override
  String tfCodesLeft(int n) {
    return '$n ಬಳಸದ ಕೋಡ್‌ಗಳು ಉಳಿದಿವೆ.';
  }

  @override
  String get tfNoneLeft => 'ಯಾವುದೂ ಉಳಿದಿಲ್ಲ. ಈಗಲೇ ಹೊಸದನ್ನು ಪಡೆಯಿರಿ.';

  @override
  String get tfNewCodes => 'ಹೊಸ ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳು';

  @override
  String get tfOffWarning => 'ನಿಮ್ಮ ಖಾತೆ ಪಾಸ್‌ವರ್ಡ್ ಅಥವಾ ಲಾಗ್ ಇನ್ ಕೋಡ್‌ನಿಂದ ಮಾತ್ರ ರಕ್ಷಿಸಲ್ಪಡುತ್ತದೆ.';

  @override
  String get tfSetupTitle => 'ನಿಮ್ಮ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್ ಸೆಟ್ ಅಪ್ ಮಾಡಿ';

  @override
  String get tfStep1 => 'ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್ ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator ಅಥವಾ Authy, Play Store ಮತ್ತು App Store ನಲ್ಲಿ ಉಚಿತ.';

  @override
  String tfStep2(String site) {
    return 'ಆ್ಯಪ್‌ಗೆ $site ಸೇರಿಸಿ';
  }

  @override
  String get tfStep2Body => 'ಆ್ಯಪ್ ತೆರೆಯಲು ಬಟನ್ ಒತ್ತಿ. ಅದು ತೆರೆಯದಿದ್ದರೆ, ಕೀ ಕಾಪಿ ಮಾಡಿ ಆ್ಯಪ್‌ನಲ್ಲಿ ಕೈಯಾರೆ ಸೇರಿಸಿ.';

  @override
  String get tfOpenApp => 'ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get tfNoApp => 'ಯಾವುದೇ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್ ಸಿಗಲಿಲ್ಲ. Play Store ನಿಂದ ಒಂದನ್ನು ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get tfKeyLabel => 'ಕೀ';

  @override
  String get tfCopyKey => 'ಕೀ ಕಾಪಿ ಮಾಡಿ';

  @override
  String get tfKeyCopied => 'ಕೀ ಕಾಪಿ ಆಗಿದೆ';

  @override
  String get tfStep3 => 'ಆ್ಯಪ್ ತೋರಿಸುವ 6 ಅಂಕಿಯ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get tfSaveTitle => 'ನಿಮ್ಮ ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳನ್ನು ಉಳಿಸಿಕೊಳ್ಳಿ';

  @override
  String get tfSaveBody =>
      'ನಿಮ್ಮ ಫೋನ್ ಕಳೆದುಹೋದರೆ, ಈ ಪ್ರತಿ ಕೋಡ್‌ನಿಂದ ಒಮ್ಮೆ ಲಾಗ್ ಇನ್ ಮಾಡಬಹುದು. ಪಾಸ್‌ವರ್ಡ್ ಮ್ಯಾನೇಜರ್ ಅಥವಾ ಮುದ್ರಿತ ಪ್ರತಿಯಂತೆ ಸುರಕ್ಷಿತ ಸ್ಥಳದಲ್ಲಿ ಇಡಿ. ನಾವು ಇವನ್ನು ಮತ್ತೆ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String get tfCopyAll => 'ಎಲ್ಲವನ್ನೂ ನಕಲಿಸಿ';

  @override
  String get tfCodesCopied => 'ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳು ಕಾಪಿ ಆಗಿವೆ';

  @override
  String get tfSaved => 'ನಾನು ಉಳಿಸಿಕೊಂಡಿದ್ದೇನೆ';

  @override
  String get tfConfirmOffTitle => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಆಫ್ ಮಾಡಿ';

  @override
  String get tfConfirmOffBody => 'ಇದು ನೀವೇ ಎಂದು ಖಚಿತಪಡಿಸಲು, ನಿಮ್ಮ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್‌ನ ಕೋಡ್ ಅಥವಾ ಬ್ಯಾಕಪ್ ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String get tfConfirmNewTitle => 'ಹೊಸ ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳನ್ನು ಪಡೆಯಿರಿ';

  @override
  String get tfConfirmNewBody =>
      'ನಿಮ್ಮ ಹಳೆಯ ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳು ಕೆಲಸ ಮಾಡುವುದಿಲ್ಲ. ನಿಮ್ಮ ಆಥೆಂಟಿಕೇಟರ್ ಆ್ಯಪ್‌ನ ಕೋಡ್ ಅಥವಾ ನಿಮ್ಮ ಬ್ಯಾಕಪ್ ಕೋಡ್‌ಗಳಲ್ಲಿ ಒಂದನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get tfConfirmLabel => 'ಆ್ಯಪ್ ಕೋಡ್ ಅಥವಾ ಬ್ಯಾಕಪ್ ಕೋಡ್';

  @override
  String pnTitle(int percent) {
    return 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ $percent% ಪೂರ್ಣವಾಗಿದೆ';
  }

  @override
  String pnNext(String step) {
    return 'ಮುಂದೆ: $step';
  }

  @override
  String get pnNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get pnFinish => 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get pnPhone => 'ನಿಮ್ಮ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸಿ';

  @override
  String get pnPhoneHint => 'ಖರೀದಿದಾರರು ಮತ್ತು ಉದ್ಯೋಗದಾತರು ಪರಿಶೀಲಿತ ಸಂಖ್ಯೆಯನ್ನು ನಂಬುತ್ತಾರೆ.';

  @override
  String get pnPhoto => 'ಪ್ರೊಫೈಲ್ ಫೋಟೋ ಸೇರಿಸಿ';

  @override
  String get pnPhotoHint => 'ಮುಖ ಕಂಡರೆ ಚಾಟ್‌ಗಳು ಹೆಚ್ಚು ಸುರಕ್ಷಿತ ಎನಿಸುತ್ತವೆ.';

  @override
  String get pnCity => 'ನಿಮ್ಮ ನಗರ ಆರಿಸಿ';

  @override
  String get pnCityHint => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಉದ್ಯೋಗಗಳು ಮತ್ತು ಜಾಹೀರಾತುಗಳನ್ನು ಮೊದಲು ತೋರಿಸುತ್ತೇವೆ.';

  @override
  String get pnHeadline => 'ಹೆಡ್‌ಲೈನ್ ಸೇರಿಸಿ';

  @override
  String get pnHeadlineHint => 'ಒಂದು ಸಾಲು, ಉದಾ. \"ಡ್ರೈವರ್, 5 ವರ್ಷ\".';

  @override
  String get pnAbout => 'ನಿಮ್ಮ ಬಗ್ಗೆ ಕೆಲವು ಸಾಲು ಬರೆಯಿರಿ';

  @override
  String get pnAboutHint => 'ನಿಮ್ಮ ಕೆಲಸ, ಕೌಶಲ್ಯಗಳು ಅಥವಾ ನೀವು ಏನು ಮಾರುತ್ತೀರಿ.';

  @override
  String get pnEmail => 'ನಿಮ್ಮ ಇಮೇಲ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String get pnEmailHint => 'ಅಪ್‌ಡೇಟ್‌ಗಳಿಗಾಗಿ ಮತ್ತು ನಿಮ್ಮ ಖಾತೆಗೆ ಮರಳಿ ಬರಲು.';

  @override
  String get pnPassword => 'ಪಾಸ್‌ವರ್ಡ್ ಹೊಂದಿಸಿ';

  @override
  String get pnPasswordHint => 'ಕೋಡ್‌ಗಾಗಿ ಕಾಯದೆ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get accTabShop => 'ಖರ್ಚು ಮಾಡಿ';

  @override
  String get shopTitle => 'ನಿಮ್ಮ ಕಾಯಿನ್‌ಗಳನ್ನು ಖರ್ಚು ಮಾಡಿ';

  @override
  String get shopIntro => 'ಕಾಯಿನ್‌ಗಳು ಕೆಲವು ದಿನಗಳ ಕಾಲ ಆ್ಯಪ್‌ನಲ್ಲಿ ಹೆಚ್ಚುವರಿ ಸೌಲಭ್ಯಗಳನ್ನು ತೆರೆಯುತ್ತವೆ. ಅವುಗಳಿಗೆ ಹಣದ ಮೌಲ್ಯವಿಲ್ಲ.';

  @override
  String shopBalance(String coins) {
    return 'ನಿಮ್ಮ ಬಳಿ $coins ಕಾಯಿನ್‌ಗಳಿವೆ';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ದಿನಗಳು', one: '$days ದಿನ', zero: '$days ದಿನಗಳು');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price ಕಾಯಿನ್‌ಗಳು';
  }

  @override
  String shopUse(String price) {
    return '$price ಕಾಯಿನ್‌ಗಳನ್ನು ಬಳಸಿ';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: 'ಇನ್ನೂ $coins ಕಾಯಿನ್‌ಗಳು ಬೇಕು',
      one: 'ಇನ್ನೂ $coins ಕಾಯಿನ್ ಬೇಕು',
      zero: 'ಇನ್ನೂ $coins ಕಾಯಿನ್‌ಗಳು ಬೇಕು',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'ಸದ್ಯಕ್ಕೆ ಶಾಪ್‌ನಲ್ಲಿ ಏನೂ ಇಲ್ಲ';

  @override
  String get shopEmptyBody => 'ಶೀಘ್ರದಲ್ಲೇ ಮತ್ತೆ ನೋಡಿ.';

  @override
  String get shopOnNow => 'ಈಗ ಆನ್ ಆಗಿದೆ';

  @override
  String shopAdFreeUntil(String date) {
    return '$date ವರೆಗೆ ಜಾಹೀರಾತು ಇಲ್ಲ';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'ಬೂಸ್ಟ್ ಆಗಿದೆ: $title, $date ವರೆಗೆ';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price ಕಾಯಿನ್‌ಗಳನ್ನು ಖರ್ಚು ಮಾಡಬೇಕೇ?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$days ಕಾಲ $name.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'ಜಾಹೀರಾತು: $title';
  }

  @override
  String get shopConfirmNote => 'ಖರ್ಚು ಮಾಡಿದ ಕಾಯಿನ್‌ಗಳು ಮರಳಿ ಬರುವುದಿಲ್ಲ.';

  @override
  String get shopSpend => 'ಕಾಯಿನ್ ಖರ್ಚು ಮಾಡಿ';

  @override
  String shopDoneBoost(String date) {
    return 'ನಿಮ್ಮ ಜಾಹೀರಾತು $date ವರೆಗೆ ಬೂಸ್ಟ್ ಆಗಿದೆ.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date ವರೆಗೆ ಜಾಹೀರಾತು ಇಲ್ಲ.';
  }

  @override
  String get shopPickAd => 'ಬೂಸ್ಟ್ ಮಾಡಲು ಜಾಹೀರಾತು ಆರಿಸಿ';

  @override
  String get shopNoLiveAds => 'ಲೈವ್ ಜಾಹೀರಾತುಗಳಿಲ್ಲ';

  @override
  String get shopNoLiveAdsBody => 'ಲೈವ್ ಜಾಹೀರಾತನ್ನು ಮಾತ್ರ ಬೂಸ್ಟ್ ಮಾಡಬಹುದು. ಮೊದಲು ಒಂದನ್ನು ಪೋಸ್ಟ್ ಮಾಡಿ.';

  @override
  String shopBoosting(String title) {
    return 'ಬೂಸ್ಟ್ ಮಾಡಲಾಗುತ್ತಿದೆ: $title';
  }

  @override
  String get shopPickAnother => 'ಬೇರೊಂದನ್ನು ಆರಿಸಿ';

  @override
  String get adsBoost => 'ಬೂಸ್ಟ್';

  @override
  String adsBoostedUntil(String date) {
    return '$date ವರೆಗೆ ಬೂಸ್ಟ್ ಆಗಿದೆ';
  }

  @override
  String get adsFeatured => 'ವೈಶಿಷ್ಟ್ಯ';

  @override
  String accSpentAgo(String ago) {
    return 'ಶಾಪ್‌ನಲ್ಲಿ ಖರ್ಚು · $ago';
  }

  @override
  String get alertsJobTitle => 'ಉದ್ಯೋಗ ಅಲರ್ಟ್‌ಗಳು';

  @override
  String get alertsAdTitle => 'ಸೇವ್ ಮಾಡಿದ ಹುಡುಕಾಟಗಳು';

  @override
  String get alertsCreate => 'ಅಲರ್ಟ್ ರಚಿಸಿ';

  @override
  String get alertsSaveSearch => 'ಹುಡುಕಾಟ ಸೇವ್ ಮಾಡಿ';

  @override
  String get alertsCreateJobTitle => 'ಉದ್ಯೋಗ ಅಲರ್ಟ್ ರಚಿಸಿ';

  @override
  String get alertsSaveSearchTitle => 'ಈ ಹುಡುಕಾಟ ಸೇವ್ ಮಾಡಿ';

  @override
  String get alertsJobHint => 'ಈ ಫಿಲ್ಟರ್‌ಗಳಿಗೆ ಹೊಸ ಉದ್ಯೋಗಗಳು ಹೊಂದಿಕೆಯಾದಾಗ ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get alertsAdHint => 'ಈ ಹುಡುಕಾಟಕ್ಕೆ ಹೊಸ ಜಾಹೀರಾತುಗಳು ಹೊಂದಿಕೆಯಾದಾಗ ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get alertsNameLabel => 'ಹೆಸರು';

  @override
  String get alertsNameField => 'ಒಂದು ಹೆಸರು';

  @override
  String get alertsHowOftenLabel => 'ಎಷ್ಟು ಬಾರಿ';

  @override
  String get alertsJobCreated => 'ಉದ್ಯೋಗ ಅಲರ್ಟ್ ರಚಿಸಲಾಗಿದೆ';

  @override
  String get alertsSearchSaved => 'ಹುಡುಕಾಟ ಸೇವ್ ಆಗಿದೆ';

  @override
  String get alertsAllJobs => 'ಎಲ್ಲಾ ಉದ್ಯೋಗಗಳು';

  @override
  String get alertsAllAds => 'ಎಲ್ಲಾ ಜಾಹೀರಾತುಗಳು';

  @override
  String get alertsForSeekers => 'ಉದ್ಯೋಗ ಅಲರ್ಟ್‌ಗಳು ಉದ್ಯೋಗಾಕಾಂಕ್ಷಿಗಳಿಗೆ';

  @override
  String get alertsForSeekersBody => 'ನೀವು ವ್ಯಾಪಾರ ಖಾತೆಯಿಂದ ಸೈನ್ ಇನ್ ಆಗಿದ್ದೀರಿ. ಉದ್ಯೋಗ ಅಲರ್ಟ್ ಪಡೆಯಲು ಉದ್ಯೋಗಾಕಾಂಕ್ಷಿ ಖಾತೆಯಿಂದ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get alertsJobEmpty => 'ಇನ್ನೂ ಉದ್ಯೋಗ ಅಲರ್ಟ್‌ಗಳಿಲ್ಲ';

  @override
  String get alertsJobEmptyBody => 'ಉದ್ಯೋಗಗಳನ್ನು ಹುಡುಕಿ, ನಂತರ “ಅಲರ್ಟ್ ರಚಿಸಿ” ಒತ್ತಿ. ಹೊಸ ಉದ್ಯೋಗಗಳು ಹೊಂದಿಕೆಯಾದಾಗ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get alertsAdEmpty => 'ಸೇವ್ ಮಾಡಿದ ಹುಡುಕಾಟಗಳಿಲ್ಲ';

  @override
  String get alertsAdEmptyBody => 'ಜಾಹೀರಾತುಗಳನ್ನು ಹುಡುಕಿ, ನಂತರ “ಹುಡುಕಾಟ ಸೇವ್ ಮಾಡಿ” ಒತ್ತಿ. ಹೊಸದು ಹೊಂದಿಕೆಯಾದಾಗ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get alertsSearchAds => 'ಜಾಹೀರಾತು ಹುಡುಕಿ';

  @override
  String alertsLastSent(String date) {
    return 'ಕೊನೆಯ ಅಲರ್ಟ್ $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date ರಂದು ಸೇವ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String alertsOnFor(String name) {
    return '$name ಗಾಗಿ ಅಲರ್ಟ್‌ಗಳು';
  }

  @override
  String alertsDelete(String name) {
    return '$name ಅಳಿಸಿ';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” ಅಳಿಸಬೇಕೇ?';
  }

  @override
  String get alertsDeleteBody => 'ಇದಕ್ಕೆ ನಿಮಗೆ ಅಲರ್ಟ್‌ಗಳು ಬರುವುದು ನಿಲ್ಲುತ್ತದೆ.';

  @override
  String get alertsDeleted => 'ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get alertsJobMatches => 'ಹೊಂದಿಕೆಯಾಗುವ ಉದ್ಯೋಗಗಳು';

  @override
  String get alertsAdMatches => 'ಹೊಂದಿಕೆಯಾಗುವ ಜಾಹೀರಾತುಗಳು';

  @override
  String get alertsNoMatches => 'ಸದ್ಯಕ್ಕೆ ಏನೂ ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ';

  @override
  String get alertsNoMatchesBody => 'ಹೊಸದು ಬಂದಾಗ ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get jobsNeverPay => 'ಉದ್ಯೋಗ ಪಡೆಯಲು ಎಂದಿಗೂ ಹಣ ಕೊಡಬೇಡಿ. ನಿಜವಾದ ಉದ್ಯೋಗದಾತರು ಶುಲ್ಕ, ಠೇವಣಿ ಅಥವಾ ಸಮವಸ್ತ್ರದ ಹಣ ಕೇಳುವುದಿಲ್ಲ.';

  @override
  String get gamesEarnTitle => 'ಆಡಿ ಮತ್ತು ಕಾಯಿನ್ ಗಳಿಸಿ';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'ನೀವು ಮುಗಿಸುವ ಪ್ರತಿ ಆಟಕ್ಕೆ +$coins ಕಾಯಿನ್‌ಗಳು (ದಿನಕ್ಕೆ ಗರಿಷ್ಠ $cap ಆಟಗಳು)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'ಹೊಸ ಹಂತ ಅಥವಾ ದಿನದ ಸವಾಲಿಗೆ +$coins ಕಾಯಿನ್‌ಗಳು';
  }

  @override
  String get gamesEarnBadge => 'ಬ್ಯಾಡ್ಜ್ ಗೆದ್ದಾಗ ಹೆಚ್ಚುವರಿ ಕಾಯಿನ್‌ಗಳು';

  @override
  String get gamesEarnSpend => 'ಕಾಯಿನ್‌ಗಳು ಹಣವಲ್ಲ. ಜಾಹೀರಾತು ರಹಿತ ಸಮಯಕ್ಕಾಗಿ ಮತ್ತು ನಿಮ್ಮ ಜಾಹೀರಾತುಗಳನ್ನು ಬೂಸ್ಟ್ ಮಾಡಲು ಆ್ಯಪ್‌ನಲ್ಲಿ ಬಳಸಿ.';

  @override
  String get gamesEarnShop => 'ಕಾಯಿನ್‌ಗಳಿಂದ ಏನು ಸಿಗುತ್ತದೆ';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins ಕಾಯಿನ್‌ಗಳು';
  }

  @override
  String get toolsBreakTitle => 'ಸ್ವಲ್ಪ ವಿರಾಮ: ಒಂದು ಆಟ ಆಡಿ';

  @override
  String get toolsBreakTitleEarn => 'ಸ್ವಲ್ಪ ವಿರಾಮ: ಆಟ ಆಡಿ ಮತ್ತು ಕಾಯಿನ್ ಗಳಿಸಿ';

  @override
  String get toolsBreakBody => 'ಚಿಕ್ಕ ಪದ, ನೆನಪು ಮತ್ತು ಬುದ್ಧಿ ಆಟಗಳು.';

  @override
  String get bannerAdLabel => 'ಜಾಹೀರಾತು';

  @override
  String get accountVerification => 'ಪರಿಶೀಲನೆ';

  @override
  String get accountReviews => 'ವಿಮರ್ಶೆಗಳು';

  @override
  String get accountFeedback => 'ಅಭಿಪ್ರಾಯ ಕಳುಹಿಸಿ';

  @override
  String get verifyIntro => 'ನಮ್ಮ ತಂಡ ನಿಮ್ಮ ದಾಖಲೆಯನ್ನು ನೋಡಿ ನಂತರ ಪರಿಶೀಲಿಸಿದ ಗುರುತನ್ನು ಸೇರಿಸುತ್ತದೆ.';

  @override
  String get verifyNoneTitle => 'ನಿಮ್ಮ ಖಾತೆಗೆ ಇನ್ನೂ ಯಾವುದೇ ಪರಿಶೀಲನೆ ಇಲ್ಲ';

  @override
  String get verifyNoneText => 'ಮೊದಲು ಒಂದು ಜಾಹೀರಾತು ಅಥವಾ ಸ್ಥಳೀಯ ಕೆಲಸವನ್ನು ಪೋಸ್ಟ್ ಮಾಡಿ. ನಂತರ ಇಲ್ಲಿ ಗುರುತಿನ ಪರಿಶೀಲನೆ ಕೇಳಬಹುದು.';

  @override
  String get verifyCompanyFirst => 'ಮೊದಲು ನಿಮ್ಮ ಕಂಪನಿಯನ್ನು ರಚಿಸಿ. ನಂತರ ಅದರ ದಾಖಲೆಗಳನ್ನು ಇಲ್ಲಿ ಕಳುಹಿಸಬಹುದು.';

  @override
  String get verifyCreateCompany => 'ಕಂಪನಿ ರಚಿಸಿ';

  @override
  String get verifyIdentityHint => 'ನಿಮ್ಮ ಜಾಹೀರಾತುಗಳು ಮತ್ತು ಸ್ಥಳೀಯ ಕೆಲಸಗಳಲ್ಲಿ ನಿಮ್ಮ ಹೆಸರಿನ ಪಕ್ಕ ಗುರುತು ಕಾಣುತ್ತದೆ.';

  @override
  String verifyCompanyHint(String name) {
    return '$name ಗೆ ಪರಿಶೀಲಿಸಿದ ಗುರುತು ಕಾಣುತ್ತದೆ.';
  }

  @override
  String get verifySend => 'ದಾಖಲೆ ಕಳುಹಿಸಿ';

  @override
  String get verifyAgain => 'ಮತ್ತೆ ಕಳುಹಿಸಿ';

  @override
  String get verifyWithdraw => 'ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get verifyWithdrawQ => 'ಈ ವಿನಂತಿಯನ್ನು ಹಿಂಪಡೆಯಬೇಕೇ?';

  @override
  String get verifyWithdrawText => 'ನಿಮ್ಮ ದಾಖಲೆಗಳು ಈಗಲೇ ಅಳಿಸಲ್ಪಡುತ್ತವೆ. ನಂತರ ಮತ್ತೆ ಕಳುಹಿಸಬಹುದು.';

  @override
  String verifyNumberEnd(String end) {
    return 'ಸಂಖ್ಯೆಯ ಕೊನೆಗೆ $end';
  }

  @override
  String get verifyDocType => 'ಯಾವ ದಾಖಲೆ?';

  @override
  String get verifyNumber => 'ದಾಖಲೆಯಲ್ಲಿರುವ ಸಂಖ್ಯೆ';

  @override
  String get verifyFiles => 'ದಾಖಲೆಯ ಫೋಟೋ ಅಥವಾ PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, ಪ್ರತಿಯೊಂದೂ $mb MB ವರೆಗೆ';
  }

  @override
  String get verifyAdd => 'ಫೈಲ್ ಸೇರಿಸಿ';

  @override
  String get verifyUploading => 'ಅಪ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String verifyRemove(String name) {
    return '$name ತೆಗೆದುಹಾಕಿ';
  }

  @override
  String get verifyNoAadhaar => 'ನಿಮ್ಮ ಆಧಾರ್ ಕಾರ್ಡ್ ಕಳುಹಿಸಬೇಡಿ. ನಾವು ಅದನ್ನು ಸ್ವೀಕರಿಸುವುದಿಲ್ಲ.';

  @override
  String get verifyPrivate => 'ನಿಮ್ಮ ದಾಖಲೆಗಳನ್ನು ನಮ್ಮ ಪರಿಶೀಲನಾ ತಂಡ ಮಾತ್ರ, ಈ ಪರಿಶೀಲನೆಗೆ ಮಾತ್ರ ತೆರೆಯಬಹುದು, ಪ್ರತಿ ಬಾರಿ ತೆರೆದದ್ದು ದಾಖಲಾಗುತ್ತದೆ.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ನಮ್ಮ ಉತ್ತರದ $n ದಿನಗಳ ನಂತರ ಅವುಗಳನ್ನು ಅಳಿಸಿ, ಸಂಖ್ಯೆಯ ಕೊನೆಯ ಅಕ್ಷರಗಳನ್ನು ಮಾತ್ರ ಉಳಿಸುತ್ತೇವೆ.',
      one: 'ನಮ್ಮ ಉತ್ತರದ $n ದಿನದ ನಂತರ ಅವುಗಳನ್ನು ಅಳಿಸಿ, ಸಂಖ್ಯೆಯ ಕೊನೆಯ ಅಕ್ಷರಗಳನ್ನು ಮಾತ್ರ ಉಳಿಸುತ್ತೇವೆ.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'ನನ್ನ ವಿವರಗಳನ್ನು ಪರಿಶೀಲಿಸಲು $site ಈ ದಾಖಲೆಗಳನ್ನು ಬಳಸಲು ನಾನು ಒಪ್ಪುತ್ತೇನೆ.';
  }

  @override
  String get verifySubmit => 'ಪರಿಶೀಲನೆಗೆ ಕಳುಹಿಸಿ';

  @override
  String get verifySent => 'ಕಳುಹಿಸಲಾಗಿದೆ. ನಮ್ಮ ಉತ್ತರ ನಿಮ್ಮ ಅಧಿಸೂಚನೆಗಳಲ್ಲಿ ಬರುತ್ತದೆ.';

  @override
  String get verifyBadge => 'ಗುರುತು ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String reviewScore(int n) {
    return '5 ರಲ್ಲಿ $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ವಿಮರ್ಶೆಗಳು', one: '$n ವಿಮರ್ಶೆ');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'ಹೆಚ್ಚು ವಿಮರ್ಶೆಗಳು ಬಂದ ನಂತರ ಸರಾಸರಿ ಕಾಣುತ್ತದೆ.';

  @override
  String get reviewNone => 'ಇನ್ನೂ ವಿಮರ್ಶೆಗಳಿಲ್ಲ';

  @override
  String get reviewWrite => 'ವಿಮರ್ಶೆ ಬರೆಯಿರಿ';

  @override
  String get reviewEdit => 'ನಿಮ್ಮ ವಿಮರ್ಶೆಯನ್ನು ಬದಲಿಸಿ';

  @override
  String get reviewDelete => 'ವಿಮರ್ಶೆ ಅಳಿಸಿ';

  @override
  String get reviewDeleteQ => 'ಈ ವಿಮರ್ಶೆಯನ್ನು ಅಳಿಸಬೇಕೇ?';

  @override
  String get reviewDeleteText => 'ಜನರು ಓದುವ ಪುಟದಿಂದಲೂ ಇದು ಹೋಗುತ್ತದೆ.';

  @override
  String get reviewStars => 'ನಿಮ್ಮ ರೇಟಿಂಗ್';

  @override
  String get reviewHeading => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get reviewText => 'ನಿಮ್ಮ ವಿಮರ್ಶೆ';

  @override
  String get reviewHintCompany => 'ಅಲ್ಲಿ ಅರ್ಜಿ ಸಲ್ಲಿಸುವುದು ಅಥವಾ ಕೆಲಸ ಮಾಡುವುದು ಹೇಗಿತ್ತು? ಹೆಸರು, ಫೋನ್ ಸಂಖ್ಯೆ ಬರೆಯಬೇಡಿ.';

  @override
  String get reviewHintSeller => 'ವಸ್ತು ಹೇಳಿದಂತೆಯೇ ಇತ್ತೇ, ವ್ಯವಹಾರ ನ್ಯಾಯವಾಗಿತ್ತೇ? ಫೋನ್ ಸಂಖ್ಯೆ ಬರೆಯಬೇಡಿ.';

  @override
  String get reviewRelation => 'ಈ ಕಂಪನಿ ನಿಮಗೆ ಹೇಗೆ ಗೊತ್ತು?';

  @override
  String get reviewSend => 'ವಿಮರ್ಶೆ ಕಳುಹಿಸಿ';

  @override
  String get reviewSentCheck => 'ಧನ್ಯವಾದಗಳು. ತೋರಿಸುವ ಮೊದಲು ನಮ್ಮ ತಂಡ ಇದನ್ನು ಓದುತ್ತದೆ.';

  @override
  String get reviewSentLive => 'ಧನ್ಯವಾದಗಳು. ನಿಮ್ಮ ವಿಮರ್ಶೆ ಈಗ ಕಾಣುತ್ತಿದೆ.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'ಇದನ್ನು $n ದಿನಗಳವರೆಗೆ ಬದಲಿಸಬಹುದು.', one: 'ಇದನ್ನು $n ದಿನದವರೆಗೆ ಬದಲಿಸಬಹುದು.');
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'ನಿಮ್ಮ ಹೆಸರನ್ನು ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String get reviewShortName => 'ನಿಮ್ಮ ಮೊದಲ ಹೆಸರು ಮತ್ತು ಒಂದು ಅಕ್ಷರ ಮಾತ್ರ ಕಾಣುತ್ತದೆ.';

  @override
  String get reviewAnswerCompany => 'ಕಂಪನಿಯ ಉತ್ತರ';

  @override
  String get reviewAnswerSeller => 'ಮಾರಾಟಗಾರರ ಉತ್ತರ';

  @override
  String get reviewAnswer => 'ಉತ್ತರಿಸಿ';

  @override
  String get reviewYourAnswer => 'ನಿಮ್ಮ ಉತ್ತರ';

  @override
  String get reviewAnswerHint => 'ನೀವು ಒಮ್ಮೆ ಉತ್ತರಿಸಬಹುದು. ತೋರಿಸುವ ಮೊದಲು ನಮ್ಮ ತಂಡ ಓದುತ್ತದೆ.';

  @override
  String get reviewReport => 'ದೂರು ನೀಡಿ';

  @override
  String get reviewReportTitle => 'ಈ ವಿಮರ್ಶೆಯಲ್ಲಿ ಏನು ತಪ್ಪಿದೆ?';

  @override
  String get reviewNote => 'ಇನ್ನಷ್ಟು ತಿಳಿಸಿ';

  @override
  String get reviewReported => 'ಧನ್ಯವಾದಗಳು. ನಮ್ಮ ತಂಡ ಇದನ್ನು ನೋಡುತ್ತದೆ.';

  @override
  String get reviewWhoCompany => 'ಈ ಕಂಪನಿಗೆ ಅರ್ಜಿ ಸಲ್ಲಿಸಿದವರು ವಿಮರ್ಶೆ ಬರೆಯಬಹುದು.';

  @override
  String get reviewWhoSeller => 'ಮಾರಾಟಗಾರರು ದೃಢಪಡಿಸಿದ ಖರೀದಿದಾರರು ವಿಮರ್ಶೆ ಬರೆಯಬಹುದು.';

  @override
  String get reviewIntro => 'ನೀವು ಬರೆದ ವಿಮರ್ಶೆಗಳು, ಮತ್ತು ನಿಮ್ಮ ಅಥವಾ ನಿಮ್ಮ ಕಂಪನಿಯ ಬಗ್ಗೆ ವಿಮರ್ಶೆಗಳು.';

  @override
  String get reviewToWrite => 'ವ್ಯವಹಾರ ಹೇಗಿತ್ತು?';

  @override
  String reviewBought(String title) {
    return 'ನೀವು $title ಖರೀದಿಸಿದ್ದೀರಿ';
  }

  @override
  String get reviewWritten => 'ನೀವು ಬರೆದ ವಿಮರ್ಶೆಗಳು';

  @override
  String get reviewReceived => 'ನಿಮ್ಮ ಬಗ್ಗೆ ವಿಮರ್ಶೆಗಳು';

  @override
  String get reviewWrittenNone => 'ಕಂಪನಿಯ ಕೆಲಸಕ್ಕೆ ಅರ್ಜಿ ಸಲ್ಲಿಸಿದ ನಂತರ ಅದರ ಬಗ್ಗೆ, ವ್ಯವಹಾರದ ನಂತರ ಮಾರಾಟಗಾರರ ಬಗ್ಗೆ ವಿಮರ್ಶೆ ಬರೆಯಬಹುದು.';

  @override
  String get reviewReceivedNone => 'ನಿಮ್ಮ ಅಥವಾ ನಿಮ್ಮ ಕಂಪನಿಯ ಬಗ್ಗೆ ಅನುಮೋದಿತ ವಿಮರ್ಶೆಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get reviewMore => 'ಇನ್ನಷ್ಟು ವಿಮರ್ಶೆಗಳು';

  @override
  String get feedbackIntro => 'ಯಾವುದು ಚೆನ್ನಾಗಿದೆ, ಯಾವುದು ಇಲ್ಲ ಎಂದು ತಿಳಿಸಿ. ಇದನ್ನು ನಮ್ಮ ತಂಡ ಮಾತ್ರ ಓದುತ್ತದೆ.';

  @override
  String feedbackStars(String site) {
    return '$site ನಿಮಗೆ ಹೇಗನಿಸುತ್ತದೆ?';
  }

  @override
  String get feedbackText => 'ನಿಮ್ಮ ಮಾತು';

  @override
  String get feedbackThanks => 'ಧನ್ಯವಾದಗಳು. ನಮ್ಮ ತಂಡ ಪ್ರತಿ ಸಂದೇಶವನ್ನೂ ಓದುತ್ತದೆ.';

  @override
  String get soldWho => 'ಇದನ್ನು ಯಾರು ಖರೀದಿಸಿದರು? ಅವರು ನಂತರ ವಿಮರ್ಶೆ ಬರೆಯಬಹುದು.';

  @override
  String get soldSkip => 'ನಾನು ಹೇಳಲು ಬಯಸುವುದಿಲ್ಲ';

  @override
  String get valAadhaar => 'ಇದು ಆಧಾರ್ ಸಂಖ್ಯೆಯಂತೆ ಕಾಣುತ್ತದೆ. ನಾವು ಆಧಾರ್ ಸ್ವೀಕರಿಸುವುದಿಲ್ಲ. ಬೇರೆ ದಾಖಲೆ ಕೊಡಿ.';

  @override
  String get valDocNumber => 'ದಾಖಲೆಯಲ್ಲಿರುವಂತೆಯೇ ಸಂಖ್ಯೆ ಬರೆಯಿರಿ.';

  @override
  String get valDocType => 'ನೀವು ಕಳುಹಿಸುವ ದಾಖಲೆಯನ್ನು ಆರಿಸಿ.';

  @override
  String get valDocFiles => 'ದಾಖಲೆಯ ಫೋಟೋ ಅಥವಾ PDF ಸೇರಿಸಿ.';

  @override
  String get valDocConsent => 'ಮೊದಲು ಪರಿಶೀಲನೆಗೆ ಒಪ್ಪಿಗೆ ನೀಡಿ.';

  @override
  String get valStars => '1 ರಿಂದ 5 ನಕ್ಷತ್ರ ಆರಿಸಿ.';

  @override
  String get valRelation => 'ಈ ಕಂಪನಿ ನಿಮಗೆ ಹೇಗೆ ಗೊತ್ತು ಎಂದು ಆರಿಸಿ.';

  @override
  String get valReviewReason => 'ಕಾರಣ ಆರಿಸಿ.';

  @override
  String get valReviewWrong => 'ಏನು ತಪ್ಪಿದೆ ಎಂದು ತಿಳಿಸಿ.';

  @override
  String valTooShort(int n) {
    return 'ಕನಿಷ್ಠ $n ಅಕ್ಷರಗಳನ್ನು ಬರೆಯಿರಿ.';
  }

  @override
  String get accountLimits => 'ಖಾತೆ ಮಿತಿಗಳು';

  @override
  String get limitsIntro => 'ನಮ್ಮ ತಂಡವು ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿ ಏನನ್ನು ನಿಲ್ಲಿಸಿದೆ, ಏಕೆ, ಮತ್ತು ಯಾವಾಗಿನವರೆಗೆ.';

  @override
  String get limitsNone => 'ಮಿತಿಗಳಿಲ್ಲ';

  @override
  String get limitsNoneText => 'ನೀವು ಎಂದಿನಂತೆ ಪೋಸ್ಟ್, ಸಂದೇಶ ಮತ್ತು ಅರ್ಜಿ ಮಾಡಬಹುದು.';

  @override
  String get limitsPaused => 'ನಿಲ್ಲಿಸಲಾಗಿದೆ';

  @override
  String limitsUntil(String date) {
    return '$date ವರೆಗೆ';
  }

  @override
  String get limitsUntilLifted => 'ನಮ್ಮ ತಂಡ ತೆಗೆಯುವವರೆಗೆ';

  @override
  String limitsEndedOn(String date) {
    return '$date ರಂದು ಮುಗಿದಿದೆ';
  }

  @override
  String get limitsWhy => 'ಕಾರಣ';

  @override
  String get limitsTeam => 'ನಮ್ಮ ತಂಡದಿಂದ';

  @override
  String get limitsAppealTitle => 'ಮೇಲ್ಮನವಿ ಸಲ್ಲಿಸಿ';

  @override
  String get limitsAppealHint => 'ಪ್ರತಿ ಮಿತಿಗೆ ಒಮ್ಮೆ ಮೇಲ್ಮನವಿ ಸಲ್ಲಿಸಬಹುದು. ಏನಾಯಿತು ಎಂದು ನಿಮ್ಮ ಮಾತುಗಳಲ್ಲಿ ತಿಳಿಸಿ.';

  @override
  String get limitsAppealLabel => 'ನಿಮ್ಮ ಮೇಲ್ಮನವಿ';

  @override
  String get limitsSend => 'ಮೇಲ್ಮನವಿ ಕಳುಹಿಸಿ';

  @override
  String get limitsSent => 'ಮೇಲ್ಮನವಿ ಕಳುಹಿಸಲಾಗಿದೆ. ನಮ್ಮ ತಂಡ ಓದಿ ಇಲ್ಲಿಯೇ ಉತ್ತರಿಸುತ್ತದೆ.';

  @override
  String get limitsAnswer => 'ನಮ್ಮ ಉತ್ತರ';

  @override
  String get limitsBanner => 'ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿ ಕೆಲವನ್ನು ನಿಲ್ಲಿಸಲಾಗಿದೆ.';

  @override
  String get limitsBannerLink => 'ಕಾರಣ ನೋಡಿ, ಮೇಲ್ಮನವಿ ಸಲ್ಲಿಸಿ';

  @override
  String get coursesTitle => 'ಈ ಕೌಶಲ್ಯಗಳನ್ನು ಕಲಿಯಿರಿ';

  @override
  String get coursesAll => 'ಎಲ್ಲಾ ಕೋರ್ಸ್‌ಗಳು';

  @override
  String get coursesOpen => 'ಕೋರ್ಸ್ ನೋಡಿ';

  @override
  String get coursesFree => 'ಉಚಿತ';

  @override
  String get coursesPaidLink => 'ಪೇಯ್ಡ್ ಲಿಂಕ್: ನೀವು ಸೇರಿದರೆ ನಮಗೆ ಆದಾಯ ಬರಬಹುದು';

  @override
  String gateMore(String count) {
    return 'ಇನ್ನೂ $count';
  }

  @override
  String get festivalSee => 'ವಿವರಗಳನ್ನು ನೋಡಿ';

  @override
  String festivalCoins(String times) {
    return 'ಈಗ ಚೆಕ್-ಇನ್ ಮತ್ತು ಗೇಮ್‌ಗಳಿಗೆ $times ಪಟ್ಟು ಕಾಯಿನ್‌ಗಳು ಸಿಗುತ್ತವೆ.';
  }

  @override
  String moveTitle(String city) {
    return '$cityಗೆ ಹೋಗುತ್ತಿದ್ದೀರಾ?';
  }

  @override
  String get moveBody => 'ಅಲ್ಲಿ ನೆಲೆಸಲು ನೆರವಾಗುವ ಲೈವ್ ಜಾಹೀರಾತುಗಳು.';

  @override
  String get moveRooms => 'ಕೊಠಡಿಗಳು ಮತ್ತು ಮನೆಗಳು';

  @override
  String get moveBikes => 'ಬೈಕ್‌ಗಳು';

  @override
  String get moveFurniture => 'ಪೀಠೋಪಕರಣ';

  @override
  String get ljWorkAgree => 'ಒಂದು ದಿನ ನಿಗದಿ ಮಾಡಿ';

  @override
  String get ljWorkAgreeHint => 'ನೀವಿಬ್ಬರೂ ಒಪ್ಪಿದ ನಂತರವೇ ಇದನ್ನು ಮಾಡಿ. ಆ ದಿನದ ನಂತರ ಕೆಲಸ ಹೇಗಾಯಿತು ಎಂದು ನೀವಿಬ್ಬರೂ ಹೇಳಬಹುದು.';

  @override
  String get ljWorkDay => 'ಕೆಲಸದ ದಿನ';

  @override
  String get ljWorkSaveDay => 'ದಿನವನ್ನು ಉಳಿಸಿ';

  @override
  String ljWorkAgreed(String date) {
    return 'ನಿಗದಿಯಾದ ದಿನ: $date';
  }

  @override
  String get ljWorkHow => 'ಹೇಗಾಯಿತು?';

  @override
  String get ljWorkCame => 'ಕೆಲಸ ಆಯಿತು';

  @override
  String get ljWorkNoShow => 'ಇನ್ನೊಬ್ಬರು ಬರಲಿಲ್ಲ';

  @override
  String get ljWorkNotPaid => 'ನನಗೆ ಹಣ ಸಿಗಲಿಲ್ಲ';

  @override
  String get ljWorkNote => 'ಏನಾಯಿತು? (ಐಚ್ಛಿಕ)';

  @override
  String get ljWorkSend => 'ಕಳುಹಿಸಿ';

  @override
  String ljWorkYouSaid(String what) {
    return 'ನೀವು ಹೇಳಿದ್ದು: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name ಹೇಳಿದ್ದು: $what';
  }

  @override
  String get ljWorkAboutCame => 'ಕೆಲಸ ಆಯಿತು';

  @override
  String get ljWorkAboutNoShow => 'ನೀವು ಬರಲಿಲ್ಲ';

  @override
  String get ljWorkAboutNotPaid => 'ಅವರಿಗೆ ಹಣ ಸಿಗಲಿಲ್ಲ';

  @override
  String get ljWorkWrong => 'ಇದು ಸರಿಯಲ್ಲ';

  @override
  String get ljWorkWrongLabel => 'ನಿಜವಾಗಿ ಏನಾಯಿತು?';

  @override
  String ljWorkWrongHint(String date) {
    return 'ನೀವು $date ವರೆಗೆ ಒಮ್ಮೆ ಆಕ್ಷೇಪಿಸಬಹುದು. ನೀವಿಬ್ಬರೂ ಬರೆದದ್ದನ್ನು ನಮ್ಮ ತಂಡ ಓದುತ್ತದೆ.';
  }

  @override
  String get ljWorkOpen => 'ಇನ್ನೂ ಏನೂ ನಿರ್ಧಾರವಾಗಿಲ್ಲ.';

  @override
  String get ljWorkObjected => 'ನಮ್ಮ ತಂಡ ಇದನ್ನು ನೋಡುತ್ತಿದೆ.';

  @override
  String get ljWorkUpheld => 'ನಮ್ಮ ತಂಡ ಈ ದೂರನ್ನು ಒಪ್ಪಿದೆ.';

  @override
  String get ljWorkOverturned => 'ನಮ್ಮ ತಂಡ ಈ ದೂರನ್ನು ಒಪ್ಪಲಿಲ್ಲ.';

  @override
  String ljWorkReason(String text) {
    return 'ಕಾರಣ: $text';
  }

  @override
  String get adsMayBeGone => 'ಈಗ ಇಲ್ಲದಿರಬಹುದು';

  @override
  String get adsMayBeGoneNote => 'ಮಾಲೀಕರು ಕೆಲವು ಸಮಯದಿಂದ ಉತ್ತರಿಸಿಲ್ಲ. ಹೋಗುವ ಮೊದಲು ಕೇಳಿ.';

  @override
  String get adsStillAsk => 'ಇದು ಇನ್ನೂ ಲಭ್ಯವಿದೆಯೇ? ಜನರು ನಿಮಗೆ ಬರೆದರು, ಉತ್ತರ ಸಿಗಲಿಲ್ಲ.';

  @override
  String get adsStillYes => 'ಹೌದು, ಇನ್ನೂ ಲಭ್ಯವಿದೆ';

  @override
  String get ljInterestedJobs => 'ನನಗೆ ಆಸಕ್ತಿ ಇರುವ ಕೆಲಸಗಳು';

  @override
  String get ljInterestedJobsNone => 'ನೀವು ಇನ್ನೂ ಆಸಕ್ತಿ ತೋರಿಸಿಲ್ಲ';

  @override
  String get ljInterestedJobsHow => 'ಕೆಲಸದ ಮೇಲೆ “ನನಗೆ ಆಸಕ್ತಿ ಇದೆ” ಒತ್ತಿ, ಪೋಸ್ಟ್ ಮಾಡಿದವರಿಗೆ ನಿಮ್ಮ ಸಂಖ್ಯೆ ಸಿಗುತ್ತದೆ. ಆ ಕೆಲಸಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get bannerSponsored => 'ಪ್ರಾಯೋಜಿತ';

  @override
  String get plansTitle => 'ನಿಮ್ಮ ಪ್ಲಾನ್‌ಗಳು';

  @override
  String plansUntil(String day) {
    return '$day ವರೆಗೆ';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start ರಿಂದ $end ವರೆಗೆ';
  }

  @override
  String plansCompany(String name) {
    return '$name ಗಾಗಿ';
  }

  @override
  String plansAds(int count) {
    return 'ಪ್ರತಿ ವಿಭಾಗದಲ್ಲಿ ಇನ್ನೂ $count ಉಚಿತ ಜಾಹೀರಾತು';
  }

  @override
  String plansLocalJobs(int count) {
    return 'ಇನ್ನೂ $count ಉಚಿತ ಲೋಕಲ್ ಕೆಲಸ';
  }

  @override
  String plansJobsDay(int count) {
    return 'ದಿನಕ್ಕೆ ಇನ್ನೂ $count ಉದ್ಯೋಗ ಪೋಸ್ಟ್';
  }

  @override
  String get plansNoAds => 'ಜಾಹೀರಾತುಗಳು ಕಾಣುವುದಿಲ್ಲ';

  @override
  String get cpTitle => 'ವೃತ್ತಿ ಪ್ರೊಫೈಲ್';

  @override
  String get cpForSeekers => 'ವೃತ್ತಿ ಪ್ರೊಫೈಲ್ ಉದ್ಯೋಗಾಕಾಂಕ್ಷಿಗಳಿಗೆ ಮಾತ್ರ';

  @override
  String get cpForSeekersBody => 'ನೀವು ವ್ಯವಹಾರ ಖಾತೆಯಿಂದ ಲಾಗಿನ್ ಆಗಿದ್ದೀರಿ. ವೃತ್ತಿ ಪ್ರೊಫೈಲ್ ಮಾಡಲು ಉದ್ಯೋಗಾಕಾಂಕ್ಷಿ ಖಾತೆಯಿಂದ ಲಾಗಿನ್ ಆಗಿ.';

  @override
  String cpPercent(int percent) {
    return 'ನಿಮ್ಮ ವೃತ್ತಿ ಪ್ರೊಫೈಲ್ $percent% ಪೂರ್ಣಗೊಂಡಿದೆ';
  }

  @override
  String get cpCompleteBody => 'ಉದ್ಯೋಗದಾತರಿಗೆ ಬೇಕಾದ ಎಲ್ಲವೂ ಕಾಣುತ್ತದೆ.';

  @override
  String get cpIncompleteBody => 'ಉದ್ಯೋಗದಾತರು ನಿಮ್ಮನ್ನು ಉತ್ತಮವಾಗಿ ಅರಿಯಲು ಕೆಳಗಿನ ಭಾಗಗಳನ್ನು ಸೇರಿಸಿ.';

  @override
  String get cpCompleteProfile => 'ಪ್ರೊಫೈಲ್ ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get cpEditProfile => 'ಪ್ರೊಫೈಲ್ ಬದಲಿಸಿ';

  @override
  String get cpFinish => 'ನಿಮ್ಮ ವೃತ್ತಿ ಪ್ರೊಫೈಲ್ ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get cpStepResume => 'ರೆಸ್ಯೂಮ್';

  @override
  String get cpStepSkills => 'ಕೌಶಲ್ಯಗಳು';

  @override
  String get cpStepExperience => 'ಕೆಲಸದ ಅನುಭವ';

  @override
  String get cpStepEducation => 'ಶಿಕ್ಷಣ';

  @override
  String get cpStepPreference => 'ನಿಮಗೆ ಬೇಕಾದ ಕೆಲಸ';

  @override
  String get cpStepSalary => 'ನಿರೀಕ್ಷಿತ ಸಂಬಳ';

  @override
  String get cpStepNotice => 'ನೋಟಿಸ್ ಅವಧಿ';

  @override
  String get cpSaved => 'ಸೇವ್ ಆಯಿತು';

  @override
  String get cpDeleted => 'ಅಳಿಸಲಾಗಿದೆ';

  @override
  String cpDeleteQ(String name) {
    return '$name ಅಳಿಸಬೇಕೆ?';
  }

  @override
  String get cpDeleteBody => 'ಇದು ನಿಮ್ಮ ವೃತ್ತಿ ಪ್ರೊಫೈಲ್‌ನಿಂದ ತೆಗೆದುಹೋಗುತ್ತದೆ.';

  @override
  String cpListFull(int max) {
    return 'ಮಿತಿ ತಲುಪಿದೆ: ಇಲ್ಲಿ $max ವರೆಗೆ ಇಡಬಹುದು.';
  }

  @override
  String get cpResume => 'ಸೇವ್ ಮಾಡಿದ ರೆಸ್ಯೂಮ್';

  @override
  String get cpResumeNone => 'ಇನ್ನೂ ರೆಸ್ಯೂಮ್ ಸೇವ್ ಮಾಡಿಲ್ಲ. ಇಲ್ಲಿ ಒಂದನ್ನು ಸೇವ್ ಮಾಡಿ ಪ್ರತಿಯೊಂದು ಅರ್ಜಿಗೆ ಬಳಸಿ.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types ಫೈಲ್, $mb MB ವರೆಗೆ.';
  }

  @override
  String get cpUploadResume => 'ರೆಸ್ಯೂಮ್ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get cpResumeReplace => 'ರೆಸ್ಯೂಮ್ ಬದಲಿಸಿ';

  @override
  String get cpResumeSaved => 'ರೆಸ್ಯೂಮ್ ಸೇವ್ ಆಯಿತು';

  @override
  String get cpResumeDeleted => 'ರೆಸ್ಯೂಮ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get cpResumeDeleteQ => 'ಸೇವ್ ಮಾಡಿದ ರೆಸ್ಯೂಮ್ ಅಳಿಸಬೇಕೆ?';

  @override
  String get cpResumeDeleteBody => 'ನೀವು ಈಗಾಗಲೇ ಅರ್ಜಿ ಹಾಕಿದ ಉದ್ಯೋಗದಾತರು ತಮಗೆ ಬಂದ ಪ್ರತಿಯನ್ನು ಇನ್ನೂ ತೆರೆಯಬಹುದು.';

  @override
  String get cpFilesOpenFailed => 'ನಿಮ್ಮ ಫೈಲ್‌ಗಳನ್ನು ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get cpSkills => 'ಕೌಶಲ್ಯಗಳು';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max ರಲ್ಲಿ $count ಸೇರಿಸಲಾಗಿದೆ';
  }

  @override
  String get cpAddSkill => 'ಕೌಶಲ್ಯ ಸೇರಿಸಿ';

  @override
  String get cpSkillSearch => 'ಕೌಶಲ್ಯ ಟೈಪ್ ಮಾಡಿ, ಉದಾ. Excel ಅಥವಾ ಡ್ರೈವಿಂಗ್';

  @override
  String get cpSkillsFull => 'ಕೌಶಲ್ಯ ಮಿತಿ ತಲುಪಿದೆ';

  @override
  String cpRemoveSkill(String name) {
    return '$name ತೆಗೆಯಿರಿ';
  }

  @override
  String get cpExperience => 'ಕೆಲಸದ ಅನುಭವ';

  @override
  String get cpFresher => 'ನಾನು ಫ್ರೆಶರ್';

  @override
  String get cpFresherHelp => 'ಇನ್ನೂ ಕೆಲಸದ ಅನುಭವ ಇಲ್ಲ. ಇದನ್ನು ಆನ್ ಮಾಡಿದರೆ ಉದ್ಯೋಗದಾತರಿಗೆ ತಿಳಿಯುತ್ತದೆ.';

  @override
  String get cpAddExperience => 'ಕೆಲಸದ ಅನುಭವ ಸೇರಿಸಿ';

  @override
  String get cpEditExperience => 'ಕೆಲಸದ ಅನುಭವ ಬದಲಿಸಿ';

  @override
  String get cpJobTitle => 'ಹುದ್ದೆಯ ಹೆಸರು';

  @override
  String get cpJobTitleHint => 'ಉದಾ. ಸೇಲ್ಸ್ ಎಕ್ಸಿಕ್ಯೂಟಿವ್';

  @override
  String get cpValJobTitle => 'ಹುದ್ದೆಯ ಹೆಸರು';

  @override
  String get cpCompany => 'ಕಂಪನಿ';

  @override
  String get cpValCompany => 'ಕಂಪನಿಯ ಹೆಸರು';

  @override
  String get cpStarted => 'ಆರಂಭ';

  @override
  String get cpLeft => 'ಬಿಟ್ಟಿದ್ದು';

  @override
  String get cpMonth => 'ತಿಂಗಳು';

  @override
  String get cpYear => 'ವರ್ಷ';

  @override
  String get cpWorkHereNow => 'ನಾನು ಈಗ ಇಲ್ಲೇ ಕೆಲಸ ಮಾಡುತ್ತೇನೆ';

  @override
  String get cpPresent => 'ಈವರೆಗೆ';

  @override
  String get cpWhatYouDid => 'ಅಲ್ಲಿ ನೀವು ಮಾಡಿದ ಕೆಲಸ';

  @override
  String get cpWhatYouDidHint => 'ನಿಮ್ಮ ಕೆಲಸ, ಉಪಕರಣಗಳು ಮತ್ತು ಫಲಿತಾಂಶಗಳು';

  @override
  String get cpValWhatYouDid => 'ಕೆಲಸದ ವಿವರ';

  @override
  String get cpPickMonth => 'ತಿಂಗಳು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get cpStartFuture => 'ಆರಂಭ ಭವಿಷ್ಯದಲ್ಲಿ ಇರಬಾರದು.';

  @override
  String get cpEndMissing => 'ಬಿಟ್ಟ ತಿಂಗಳು ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ \"ನಾನು ಈಗ ಇಲ್ಲೇ ಕೆಲಸ ಮಾಡುತ್ತೇನೆ\" ಆನ್ ಮಾಡಿ.';

  @override
  String get cpEndBeforeStart => 'ಅಂತ್ಯ ಆರಂಭಕ್ಕಿಂತ ಮೊದಲು ಇರಬಾರದು.';

  @override
  String get cpEndFuture => 'ಅಂತ್ಯ ಭವಿಷ್ಯದಲ್ಲಿ ಇರಬಾರದು.';

  @override
  String get cpEducation => 'ಶಿಕ್ಷಣ';

  @override
  String get cpEducationNone => 'ಮೊದಲು ನಿಮ್ಮ ಅತ್ಯುನ್ನತ ಶಿಕ್ಷಣ ಸೇರಿಸಿ.';

  @override
  String get cpAddEducation => 'ಶಿಕ್ಷಣ ಸೇರಿಸಿ';

  @override
  String get cpEditEducation => 'ಶಿಕ್ಷಣ ಬದಲಿಸಿ';

  @override
  String get cpLevel => 'ಹಂತ';

  @override
  String get cpPickLevel => 'ನಿಮ್ಮ ಹಂತ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get cpCourse => 'ಕೋರ್ಸ್ ಅಥವಾ ಪದವಿ';

  @override
  String get cpCourseHint => 'ಉದಾ. B.Com ಅಥವಾ ITI ಎಲೆಕ್ಟ್ರಿಷಿಯನ್';

  @override
  String get cpValCourse => 'ಕೋರ್ಸ್ ಅಥವಾ ಪದವಿ';

  @override
  String get cpInstitution => 'ಶಾಲೆ ಅಥವಾ ಕಾಲೇಜು';

  @override
  String get cpValInstitution => 'ಶಾಲೆ ಅಥವಾ ಕಾಲೇಜಿನ ಹೆಸರು';

  @override
  String get cpEndYear => 'ಮುಗಿದ ವರ್ಷ';

  @override
  String get cpEndYearHelp => 'ಇನ್ನೂ ಓದುತ್ತಿದ್ದರೆ ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get cpYearBad => 'ವರ್ಷ ನಮೂದಿಸಿ.';

  @override
  String get cpYearTooOld => '1950ರ ನಂತರದ ವರ್ಷ ನಮೂದಿಸಿ.';

  @override
  String get cpYearTooFar => 'ಆ ವರ್ಷ ತುಂಬಾ ಮುಂದಿದೆ.';

  @override
  String get cpStudying => 'ಇನ್ನೂ ಓದುತ್ತಿದ್ದಾರೆ';

  @override
  String get cpPreferences => 'ನಿಮಗೆ ಬೇಕಾದ ಕೆಲಸಗಳು';

  @override
  String cpPreferencesIntro(int max) {
    return '$max ವರೆಗೆ ಸೇರಿಸಿ. ಯಾವುದನ್ನಾದರೂ ನಿಲ್ಲಿಸಲು ಆಫ್ ಮಾಡಿ.';
  }

  @override
  String get cpAddPreference => 'ಬೇಕಾದ ಕೆಲಸ ಸೇರಿಸಿ';

  @override
  String get cpEditPreference => 'ಬೇಕಾದ ಕೆಲಸ ಬದಲಿಸಿ';

  @override
  String get cpWantedJob => 'ಯಾವ ಕೆಲಸ ಬೇಕು';

  @override
  String get cpWantedJobHint => 'ಉದಾ. ಡೆಲಿವರಿ ಡ್ರೈವರ್';

  @override
  String get cpValWantedJob => 'ಬೇಕಾದ ಕೆಲಸ';

  @override
  String get cpAnyCity => 'ಯಾವುದೇ ನಗರ';

  @override
  String get cpPreferenceActive => 'ಈಗ ಇದನ್ನೇ ಹುಡುಕುತ್ತಿದ್ದೇನೆ';

  @override
  String get cpPayNotice => 'ಸಂಬಳ ಮತ್ತು ಸೇರ್ಪಡೆ';

  @override
  String get cpExpectedSalary => 'ತಿಂಗಳಿಗೆ ನಿರೀಕ್ಷಿತ ಸಂಬಳ';

  @override
  String get cpExpectedSalaryHelp => 'ಹೇಳಲು ಇಷ್ಟವಿಲ್ಲದಿದ್ದರೆ ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get cpSalaryTooBig => 'ಆ ಮೊತ್ತ ತುಂಬಾ ದೊಡ್ಡದು.';

  @override
  String get cpNotice => 'ನೋಟಿಸ್ ಅವಧಿ';

  @override
  String get cpVisibility => 'ನಿಮ್ಮನ್ನು ಯಾರು ಹುಡುಕಬಹುದು';

  @override
  String get cpVisibleSwitch => 'ಉದ್ಯೋಗದಾತರಿಗೆ ನನ್ನ ಪ್ರೊಫೈಲ್ ತೋರಿಸಿ';

  @override
  String get cpVisibleHelp =>
      'ಆನ್ ಇದ್ದಾಗ ಅಭ್ಯರ್ಥಿಗಳನ್ನು ಹುಡುಕುವ ಉದ್ಯೋಗದಾತರು ನಿಮ್ಮ ವೃತ್ತಿ ಪ್ರೊಫೈಲ್ ನೋಡಬಹುದು. ನಿಮ್ಮ ಫೋನ್ ಸಂಖ್ಯೆ ಮತ್ತು ಇಮೇಲ್ ಮರೆಯಾಗಿರುತ್ತವೆ. ಮೊದಲು ಆಫ್ ಇರುತ್ತದೆ.';

  @override
  String get cpUseSavedResume => 'ನಾನು ಸೇವ್ ಮಾಡಿದ ರೆಸ್ಯೂಮ್ ಬಳಸಿ';

  @override
  String get cpUploadNewResume => 'ಹೊಸದನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get dashTitle => 'ನನ್ನ ಡ್ಯಾಶ್‌ಬೋರ್ಡ್';

  @override
  String get dashLine => 'ಒಂದೇ ನೋಟದಲ್ಲಿ ನಿಮ್ಮ ಉದ್ಯೋಗ ಹುಡುಕಾಟ';

  @override
  String get dashApplications => 'ಅರ್ಜಿಗಳು';

  @override
  String get dashInProgress => 'ಪ್ರಗತಿಯಲ್ಲಿ';

  @override
  String get dashInterviews => 'ಸಂದರ್ಶನಗಳು';

  @override
  String get dashOffers => 'ಆಫರ್‌ಗಳು';

  @override
  String get dashAlerts => 'ಉದ್ಯೋಗ ಅಲರ್ಟ್‌ಗಳು';

  @override
  String get dashRecentApplications => 'ಇತ್ತೀಚಿನ ಅರ್ಜಿಗಳು';

  @override
  String get dashSeeAll => 'ಎಲ್ಲಾ ನೋಡಿ';

  @override
  String get dashNoSaved => 'ಕೆಲಸದ ಮೇಲೆ ಬುಕ್‌ಮಾರ್ಕ್ ಒತ್ತಿದರೆ ಅದು ಇಲ್ಲಿ ಇರುತ್ತದೆ.';

  @override
  String get dashVisible => 'ಉದ್ಯೋಗದಾತರು ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಹುಡುಕಬಹುದು';

  @override
  String get dashHidden => 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಉದ್ಯೋಗದಾತರಿಗೆ ಮರೆಯಾಗಿದೆ';

  @override
  String get authOr => 'ಅಥವಾ';

  @override
  String get authContinueGoogle => 'Google ಮೂಲಕ ಮುಂದುವರಿಯಿರಿ';

  @override
  String get authContinueLinkedIn => 'LinkedIn ಮೂಲಕ ಮುಂದುವರಿಯಿರಿ';

  @override
  String get authEmailLink => 'ನನಗೆ ಸೈನ್-ಇನ್ ಲಿಂಕ್ ಇಮೇಲ್ ಮಾಡಿ';

  @override
  String get authEmailLinkHint => 'ನಿಮ್ಮನ್ನು ಒಮ್ಮೆ ಸೈನ್ ಇನ್ ಮಾಡುವ ಲಿಂಕ್ ಕಳುಹಿಸುತ್ತೇವೆ. ಪಾಸ್‌ವರ್ಡ್ ಬೇಕಿಲ್ಲ.';

  @override
  String get authSendLink => 'ಲಿಂಕ್ ಕಳುಹಿಸಿ';

  @override
  String get authLinkSent => 'ನಿಮ್ಮ ಇಮೇಲ್ ನೋಡಿ';

  @override
  String authLinkSentBody(String email, int minutes) {
    return '$email ಬಳಸುವ ಖಾತೆ ಇದ್ದರೆ, ಸೈನ್-ಇನ್ ಲಿಂಕ್ ಬರುತ್ತಿದೆ. ಇದು ಒಮ್ಮೆ, $minutes ನಿಮಿಷಗಳವರೆಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';
  }

  @override
  String get authProviderFinishing => 'ನಿಮ್ಮನ್ನು ಸೈನ್ ಇನ್ ಮಾಡುತ್ತಿದ್ದೇವೆ…';

  @override
  String get authProviderFailed => 'ಸೈನ್ ಇನ್ ಪೂರ್ಣಗೊಳ್ಳಲಿಲ್ಲ';

  @override
  String get authProviderStartAgain => 'ಸೈನ್ ಇನ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get authProviderNoAccount => 'ಈ ಇಮೇಲ್‌ನೊಂದಿಗೆ ಇನ್ನೂ ಖಾತೆ ಇಲ್ಲ. ಮೊದಲು ಸೈನ್-ಅಪ್ ಪುಟದಲ್ಲಿ ಒಂದನ್ನು ರಚಿಸಿ, ನಂತರ ಲಿಂಕ್ ಮಾಡಿ.';

  @override
  String get authMagicTitle => 'ನಿಮ್ಮ ಲಿಂಕ್ ಮೂಲಕ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get authMagicText => 'ಈ ಫೋನ್‌ನಲ್ಲಿ ಸೈನ್ ಇನ್ ಮಾಡಲು ಬಟನ್ ಒತ್ತಿ. ಲಿಂಕ್ ಒಮ್ಮೆ ಮಾತ್ರ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get authMagicButton => 'ನನ್ನನ್ನು ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get sigTitle => 'ಪಾಸ್‌ಕೀಗಳು ಮತ್ತು Google';

  @override
  String get sigIntro => 'ನಿಮ್ಮನ್ನು ಸೈನ್ ಇನ್ ಮಾಡಬಲ್ಲ ಪಾಸ್‌ಕೀಗಳು ಮತ್ತು Google ಅಥವಾ LinkedIn ಖಾತೆಗಳು.';

  @override
  String get sigPasskeys => 'ಪಾಸ್‌ಕೀಗಳು';

  @override
  String get sigPasskeysNote => 'ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಪಾಸ್‌ಕೀ ಸೇರಿಸಿ. ಇಲ್ಲಿ ಅದರ ಹೆಸರು ಬದಲಿಸಬಹುದು ಅಥವಾ ತೆಗೆಯಬಹುದು.';

  @override
  String get sigNoPasskeys => 'ಇನ್ನೂ ಪಾಸ್‌ಕೀಗಳಿಲ್ಲ.';

  @override
  String get sigSynced => 'ನಿಮ್ಮ ಸಾಧನಗಳಿಗೆ ಸಿಂಕ್ ಆಗಿದೆ';

  @override
  String get sigOneDevice => 'ಒಂದು ಸಾಧನದಲ್ಲಿ';

  @override
  String get sigNeverUsed => 'ಇನ್ನೂ ಬಳಸಿಲ್ಲ';

  @override
  String get sigLinked => 'Google ಮತ್ತು LinkedIn';

  @override
  String get sigNoLinked => 'ಏನೂ ಲಿಂಕ್ ಆಗಿಲ್ಲ. ಲಿಂಕ್ ಮಾಡಲು ಸೈನ್ ಇನ್ ಮಾಡುವಾಗ Google ಅಥವಾ LinkedIn ಬಟನ್ ಬಳಸಿ.';

  @override
  String get sigRename => 'ಹೆಸರು ಬದಲಿಸಿ';

  @override
  String get sigNewName => 'ಪಾಸ್‌ಕೀ ಹೆಸರು';

  @override
  String get sigRemove => 'ತೆಗೆಯಿರಿ';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" ತೆಗೆಯಬೇಕೇ?';
  }

  @override
  String get sigRemoveBody => 'ಇನ್ನು ಇದು ನಿಮ್ಮನ್ನು ಸೈನ್ ಇನ್ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get blogLike => 'ಇಷ್ಟ';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಇಷ್ಟ', one: '$count ಇಷ್ಟ', zero: '$count ಇಷ್ಟ');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'ಪೋಸ್ಟ್ ಉಳಿಸಿ';

  @override
  String get blogUnsavePost => 'ಉಳಿಸಿದ್ದರಿಂದ ತೆಗೆಯಿರಿ';

  @override
  String get blogPostSaved => 'ಪೋಸ್ಟ್ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get blogPostUnsaved => 'ಉಳಿಸಿದ್ದರಿಂದ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get blogFollow => 'ಫಾಲೋ ಮಾಡಿ';

  @override
  String get blogFollowing => 'ಫಾಲೋ ಮಾಡುತ್ತಿದ್ದೀರಿ';

  @override
  String get blogReportPost => 'ಪೋಸ್ಟ್ ಬಗ್ಗೆ ದೂರು ನೀಡಿ';

  @override
  String get blogReportComment => 'ಕಾಮೆಂಟ್ ಬಗ್ಗೆ ದೂರು ನೀಡಿ';

  @override
  String get blogReportAnonymous => 'ಯಾರು ದೂರು ನೀಡಿದರು ಎಂದು ಲೇಖಕರಿಗೆ ತಿಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get blogReportThanks => 'ಧನ್ಯವಾದ. ನಮ್ಮ ತಂಡ ಇದನ್ನು ಪರಿಶೀಲಿಸುತ್ತದೆ.';

  @override
  String get blogComments => 'ಕಾಮೆಂಟ್‌ಗಳು';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ಕಾಮೆಂಟ್‌ಗಳು', one: '$count ಕಾಮೆಂಟ್', zero: '$count ಕಾಮೆಂಟ್‌ಗಳು');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'ಕಾಮೆಂಟ್ ಬರೆಯಿರಿ';

  @override
  String get blogReplyHint => 'ಉತ್ತರ ಬರೆಯಿರಿ';

  @override
  String get blogPostComment => 'ಕಾಮೆಂಟ್ ಕಳುಹಿಸಿ';

  @override
  String get blogReply => 'ಉತ್ತರಿಸಿ';

  @override
  String get blogCommentHeld => 'ನಿಮ್ಮ ಕಾಮೆಂಟ್ ಪರಿಶೀಲನೆಗಾಗಿ ಕಾಯುತ್ತಿದೆ. ಅಲ್ಲಿಯವರೆಗೆ ನಿಮಗೆ ಮಾತ್ರ ಕಾಣುತ್ತದೆ.';

  @override
  String get blogCommentHeldTag => 'ಪರಿಶೀಲನೆ ಬಾಕಿ';

  @override
  String get blogCommentsEmpty => 'ಇನ್ನೂ ಕಾಮೆಂಟ್‌ಗಳಿಲ್ಲ. ಮೊದಲ ಕಾಮೆಂಟ್ ನೀವೇ ಬರೆಯಿರಿ.';

  @override
  String get blogSignInToComment => 'ಇಷ್ಟಪಡಲು, ಉಳಿಸಲು ಮತ್ತು ಕಾಮೆಂಟ್ ಮಾಡಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ.';

  @override
  String blogCommentTooShort(int n) {
    return 'ಕನಿಷ್ಠ $n ಅಕ್ಷರಗಳನ್ನು ಬರೆಯಿರಿ.';
  }

  @override
  String get blogDeleteCommentQ => 'ಈ ಕಾಮೆಂಟ್ ಅಳಿಸಬೇಕೆ?';

  @override
  String get blogDeleteCommentBody => 'ಇದು ಎಲ್ಲರಿಗೂ ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ.';

  @override
  String get blogCommentDeleted => 'ಕಾಮೆಂಟ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get blogMoreComments => 'ಇನ್ನಷ್ಟು ಕಾಮೆಂಟ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get blogMyPosts => 'ನನ್ನ ಬ್ಲಾಗ್ ಪೋಸ್ಟ್‌ಗಳು';

  @override
  String get blogSavedPosts => 'ಉಳಿಸಿದ ಪೋಸ್ಟ್‌ಗಳು';

  @override
  String get blogMyPostsIntro => 'ನಿಮ್ಮ ಪೋಸ್ಟ್‌ಗಳು ಮತ್ತು ಪ್ರತಿಯೊಂದರ ಪರಿಶೀಲನೆ ಎಲ್ಲಿದೆ. ಬರೆಯುವುದು ಮತ್ತು ಬದಲಿಸುವುದು ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ.';

  @override
  String get blogWriteOnWeb => 'ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಬರೆಯಿರಿ';

  @override
  String get blogMyPostsEmpty => 'ನೀವು ಇನ್ನೂ ಯಾವುದೇ ಪೋಸ್ಟ್ ಬರೆದಿಲ್ಲ';

  @override
  String get blogMyPostsEmptyBody => 'ಉದ್ಯೋಗ ಮತ್ತು ಕೆಲಸದ ಬಗ್ಗೆ ನಿಮಗೆ ತಿಳಿದಿರುವುದನ್ನು ಹಂಚಿಕೊಳ್ಳಿ. ಪ್ರತಿ ಪೋಸ್ಟ್ ಲೈವ್ ಆಗುವ ಮೊದಲು ಪರಿಶೀಲಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get blogSavedEmpty => 'ಇನ್ನೂ ಉಳಿಸಿದ ಪೋಸ್ಟ್‌ಗಳಿಲ್ಲ';

  @override
  String get blogSavedEmptyBody => 'ನಂತರ ಓದಲು ಪೋಸ್ಟ್‌ನಲ್ಲಿ ಬುಕ್‌ಮಾರ್ಕ್ ಒತ್ತಿ.';

  @override
  String get blogEditPending => 'ನಿಮ್ಮ ಹೊಸ ಬದಲಾವಣೆ ಪರಿಶೀಲನೆಗಾಗಿ ಕಾಯುತ್ತಿದೆ. ಅಲ್ಲಿಯವರೆಗೆ ಓದುಗರಿಗೆ ಹಳೆಯ ಪಠ್ಯ ಕಾಣುತ್ತದೆ.';

  @override
  String blogEditRejected(String reason) {
    return 'ನಿಮ್ಮ ಹಿಂದಿನ ಬದಲಾವಣೆ ಅನುಮೋದನೆಯಾಗಿಲ್ಲ: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'ಅನುಮೋದನೆಯಾಗಿಲ್ಲ: $reason';
  }

  @override
  String get blogNewsletter => 'ವಾರದ ಬ್ಲಾಗ್ ಇಮೇಲ್';

  @override
  String blogNewsletterBody(String email) {
    return 'ವಾರಕ್ಕೊಮ್ಮೆ, ಅತ್ಯುತ್ತಮ ಹೊಸ ಪೋಸ್ಟ್‌ಗಳು $email ಗೆ.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'ಇದನ್ನು ಪಡೆಯಲು ಇಮೇಲ್ ವಿಳಾಸ ಸೇರಿಸಿ ಮತ್ತು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get blogNewsletterOn => 'ನಿಮಗೆ ವಾರದ ಬ್ಲಾಗ್ ಇಮೇಲ್ ಬರುತ್ತದೆ.';

  @override
  String get blogNewsletterOff => 'ವಾರದ ಬ್ಲಾಗ್ ಇಮೇಲ್ ನಿಲ್ಲಿಸಲಾಗಿದೆ.';

  @override
  String get matchForYou => 'ನಿಮಗಾಗಿ ಉದ್ಯೋಗಗಳು';

  @override
  String get matchForYouLine => 'ನಿಮ್ಮ ಕೌಶಲ್ಯ, ಬಯಸುವ ಉದ್ಯೋಗ ಮತ್ತು ಇತ್ತೀಚೆಗೆ ನೋಡಿದವುಗಳಿಂದ ಆಯ್ದವು.';

  @override
  String get matchThin => 'ನಿಮ್ಮ ಕೌಶಲ್ಯ ಮತ್ತು ಬಯಸುವ ಉದ್ಯೋಗ ತುಂಬಿ, ನಾವು ನಿಮಗಾಗಿ ಉದ್ಯೋಗ ಆಯ್ಕೆ ಮಾಡುತ್ತೇವೆ.';

  @override
  String get matchThinAction => 'ಪ್ರೊಫೈಲ್ ತುಂಬಿ';

  @override
  String get matchNone => 'ಈಗ ನಿಮ್ಮ ಪ್ರೊಫೈಲ್‌ಗೆ ಹೊಂದುವ ಉದ್ಯೋಗ ಇಲ್ಲ. ಪ್ರತಿದಿನ ಹೊಸವು ಬರುತ್ತವೆ.';

  @override
  String get matchHide => 'ಆಸಕ್ತಿ ಇಲ್ಲ';

  @override
  String get matchHidden => 'ಮರೆಮಾಡಲಾಗಿದೆ. ಇದು ಮತ್ತೆ ಕಾಣುವುದಿಲ್ಲ.';

  @override
  String matchScore(int score) {
    return '$score% ಹೊಂದಿಕೆ';
  }

  @override
  String matchWhySkills(int count) {
    return 'ಹೊಂದುವ ಕೌಶಲ್ಯಗಳು: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\"ಗೆ ಹೊಂದುತ್ತದೆ';
  }

  @override
  String matchWhyCity(String name) {
    return '$nameನಲ್ಲಿ';
  }

  @override
  String get matchWhyRemote => 'ಮನೆಯಿಂದ ಕೆಲಸ';

  @override
  String get matchWhySalary => 'ನೀವು ಕೇಳಿದ ಸಂಬಳ';

  @override
  String matchWhyType(String name) {
    return '$name, ನೀವು ಬಯಸಿದಂತೆ';
  }

  @override
  String get matchWhyExperience => 'ನಿಮ್ಮ ಅನುಭವಕ್ಕೆ ಸರಿ';

  @override
  String get matchWhyBehaviour => 'ನೀವು ನೋಡಿದ ಉದ್ಯೋಗಗಳಂತೆ';

  @override
  String get matchInvites => 'ಅರ್ಜಿ ಆಹ್ವಾನಗಳು';

  @override
  String get matchInvitesLine => 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ನೋಡಿ ನೀವು ಅರ್ಜಿ ಹಾಕಬೇಕೆಂದು ಬಯಸುವ ಕಂಪನಿಗಳು.';

  @override
  String get matchNoInvites => 'ಇನ್ನೂ ಆಹ್ವಾನಗಳಿಲ್ಲ';

  @override
  String get matchNoInvitesBody => '\"ಉದ್ಯೋಗದಾತರು ನನ್ನ ಪ್ರೊಫೈಲ್ ನೋಡಬಹುದು\" ಆನ್ ಮಾಡಿ, ಕೌಶಲ್ಯಗಳನ್ನು ಅಪ್‌ಡೇಟ್ ಇಡಿ.';

  @override
  String get matchAccept => 'ಒಪ್ಪಿ';

  @override
  String get matchDecline => 'ನಿರಾಕರಿಸಿ';

  @override
  String get matchStatusPending => 'ನಿಮ್ಮ ಉತ್ತರಕ್ಕಾಗಿ';

  @override
  String get matchStatusAccepted => 'ಒಪ್ಪಿದ್ದೀರಿ';

  @override
  String get matchStatusDeclined => 'ನಿರಾಕರಿಸಿದ್ದೀರಿ';

  @override
  String matchProfileViews(int count, int days) {
    return 'ಕಳೆದ $days ದಿನಗಳಲ್ಲಿ ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ತೆರೆದ ಕಂಪನಿಗಳು: $count';
  }

  @override
  String get matchPicked => 'ನಿಮಗಾಗಿ ಆಯ್ದವು';

  @override
  String get matchPopular => 'ನಿಮ್ಮ ಹತ್ತಿರ ಜನಪ್ರಿಯ';

  @override
  String updateForceTitle(String siteName) {
    return 'ಮುಂದುವರಿಯಲು $siteName ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';
  }

  @override
  String get updateSoftTitle => 'ಹೊಸ ಆವೃತ್ತಿ ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get updateMessage => 'ತಿದ್ದುಪಡಿಗಳು ಮತ್ತು ಹೊಸ ವೈಶಿಷ್ಟ್ಯಗಳೊಂದಿಗೆ ಹೊಸ ಆವೃತ್ತಿ ಸಿದ್ಧವಾಗಿದೆ.';

  @override
  String get updateForceNote => 'ಈ ಆವೃತ್ತಿ ಇನ್ನು ಕೆಲಸ ಮಾಡುವುದಿಲ್ಲ. ಒಂದು ನಿಮಿಷ ಬೇಕಾಗುತ್ತದೆ.';

  @override
  String get updateNow => 'ಈಗ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';

  @override
  String get updateLater => 'ನಂತರ';

  @override
  String get updateStoreFailed => 'ಆಪ್ ಸ್ಟೋರ್ ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಅಲ್ಲಿಂದ ಆಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ.';

  @override
  String get accEarnToolUse => 'ಲಾಗ್ ಇನ್ ಆಗಿರುವಾಗ ಯಾವುದೇ ಉಚಿತ ಟೂಲ್ ಬಳಸಿ. ಪ್ರತಿ ಟೂಲ್ ದಿನಕ್ಕೆ ಒಮ್ಮೆ ಕಾಯಿನ್ ನೀಡುತ್ತದೆ.';

  @override
  String get accEarnShareVisit => 'ನೀವು ಹಂಚಿಕೊಂಡ ಲಿಂಕ್ ಅನ್ನು ಯಾರಾದರೂ ತೆರೆದಾಗ ಕಾಯಿನ್ ಸಿಗುತ್ತದೆ. ನಿಮ್ಮ ಸ್ವಂತ ಭೇಟಿಗಳು ಎಣಿಕೆಯಾಗುವುದಿಲ್ಲ.';

  @override
  String get accEarnProfile => 'ಪ್ರೊಫೈಲ್‌ನ ಪ್ರತಿ ಭಾಗವನ್ನು ತುಂಬಿ. ಒಮ್ಮೆ ಕಾಯಿನ್ ಸಿಗುತ್ತದೆ.';

  @override
  String get accEarnFirstPost => 'ನಿಮ್ಮ ಮೊದಲ ಜಾಹೀರಾತು ಅಥವಾ ಉದ್ಯೋಗ ಹಾಕಿ. ಒಮ್ಮೆ ಕಾಯಿನ್ ಸಿಗುತ್ತದೆ.';

  @override
  String get accUseTools => 'ಟೂಲ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get accEditProfile => 'ಪ್ರೊಫೈಲ್ ಎಡಿಟ್ ಮಾಡಿ';

  @override
  String get accPostNow => 'ಈಗ ಪೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String accUsedWeek(int used, int cap) {
    return 'ಈ ವಾರ $cap ರಲ್ಲಿ $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'ಹೊಸ ಖಾತೆಗಳು $date ರಿಂದ ಕಾಯಿನ್ ಗಳಿಸಲು ಶುರು ಮಾಡುತ್ತವೆ. ಇದರಿಂದ ನಕಲಿ ಖಾತೆಗಳು ದೂರ ಉಳಿಯುತ್ತವೆ.';
  }

  @override
  String get accFrozenSpend => 'ಕಾಯಿನ್ ಖರ್ಚು ಮಾಡುವುದನ್ನೂ ತಡೆಹಿಡಿಯಲಾಗಿದೆ.';

  @override
  String accRefundedAgo(String ago) {
    return 'ಬಳಸದ ದಿನಗಳ ಕಾಯಿನ್ ವಾಪಸ್ · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'ತಂಡ ವಾಪಸ್ ಪಡೆದಿದೆ · $ago';
  }

  @override
  String get accRefundNote => 'ಅನ್‌ಲಾಕ್ ಮುಗಿಯುವ ಮೊದಲು ಪೋಸ್ಟ್ ತೆಗೆದರೆ, ಬಳಸದ ಕಾಯಿನ್ ವಾಪಸ್ ಬರುತ್ತದೆ.';

  @override
  String get shopPerkBoost => 'ಬೂಸ್ಟ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get shopPerkBump => 'ಮೇಲೆ ತರಲಾಗಿದೆ';

  @override
  String get shopPerkHighlight => 'ಹೈಲೈಟ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get shopPerkJob => 'ಫೀಚರ್ಡ್ ಉದ್ಯೋಗ';

  @override
  String get shopPerkLocalJob => 'ಫೀಚರ್ಡ್ ಸ್ಥಳೀಯ ಉದ್ಯೋಗ';

  @override
  String get shopPerkExtraPost => 'ಒಂದು ಹೆಚ್ಚುವರಿ ಉಚಿತ ಪೋಸ್ಟ್';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date ರವರೆಗೆ';
  }

  @override
  String get shopPickPost => 'ಯಾವ ಪೋಸ್ಟ್?';

  @override
  String get shopNoPosts => 'ಇದನ್ನು ಹಾಕಲು ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get shopNoPostsBody => 'ಮೊದಲು ಪೋಸ್ಟ್ ಮಾಡಿ, ನಂತರ ಇಲ್ಲಿಗೆ ಹಿಂತಿರುಗಿ.';

  @override
  String get shopPickSection => 'ಯಾವ ವಿಭಾಗದಲ್ಲಿ ಇನ್ನೊಂದು ಉಚಿತ ಪೋಸ್ಟ್ ಬೇಕು?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed ರಲ್ಲಿ $left ಉಚಿತ ಉಳಿದಿವೆ',
      one: '$allowed ರಲ್ಲಿ $left ಉಚಿತ ಉಳಿದಿದೆ',
      zero: 'ಎಲ್ಲಾ $allowed ಉಚಿತ ಪೋಸ್ಟ್‌ಗಳು ಬಳಕೆಯಾಗಿವೆ',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'ಉಳಿದ ಉಚಿತ ಪೋಸ್ಟ್‌ಗಳು';

  @override
  String shopDoneUntil(String date) {
    return 'ಆಯಿತು. ಇದು $date ರವರೆಗೆ ನಡೆಯುತ್ತದೆ.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'ಇದಕ್ಕಾಗಿ: $title';
  }

  @override
  String perfHead(int days) {
    return 'ಕಳೆದ $days ದಿನಗಳ ನಿಮ್ಮ ಅಂಕಿಅಂಶ';
  }

  @override
  String get perfLive => 'ಲೈವ್';

  @override
  String get perfViews => 'ವೀಕ್ಷಣೆಗಳು';

  @override
  String get perfChats => 'ಚಾಟ್‌ಗಳು';

  @override
  String get perfAnswered => 'ಉತ್ತರಿಸಿದವು';

  @override
  String get perfReplyTime => 'ಉತ್ತರದ ಸಾಮಾನ್ಯ ಸಮಯ';

  @override
  String get perfNumbers => 'ನಂಬರ್ ನೋಡಿದವು';

  @override
  String get perfOffers => 'ಆಫರ್‌ಗಳು';

  @override
  String get perfSold => 'ಇಲ್ಲಿ ಮಾರಾಟ';

  @override
  String get perfCalls => 'ಕರೆ & WhatsApp';

  @override
  String get perfInterested => 'ಆಸಕ್ತರು';

  @override
  String get perfFilled => 'ಭರ್ತಿಯಾಗಿದೆ';

  @override
  String get perfMin => 'ನಿಮಿ';

  @override
  String get perfHours => 'ಗಂ';

  @override
  String get perfTip => 'ಒಂದು ಗಂಟೆಯೊಳಗೆ ಉತ್ತರಿಸಿದರೆ ಹೆಚ್ಚು ಜನ ಮಾತನಾಡುತ್ತಾರೆ.';

  @override
  String get gamesShare => 'ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site ನಲ್ಲಿ ನನ್ನೊಂದಿಗೆ $game ಆಡಿ: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'ನಿಮ್ಮ ಪ್ರಾಪರ್ಟಿ ಬಗ್ಗೆ ತಿಳಿಸಿ';

  @override
  String get adsTitleHintProperty => 'ಪ್ರಕಾರ, ಗಾತ್ರ ಮತ್ತು ಪ್ರದೇಶ, ಉದಾ. ಬಾನೇರ್‌ನಲ್ಲಿ 2 BHK ಫ್ಲ್ಯಾಟ್';

  @override
  String get adsDescriptionHintProperty => 'ಗಾತ್ರ, ಮಹಡಿ, ದಿಕ್ಕು, ಪಾರ್ಕಿಂಗ್, ನೀರು ಮತ್ತು ಹತ್ತಿರ ಏನಿದೆ';

  @override
  String get adsStepDetailsHeadService => 'ನಿಮ್ಮ ಸೇವೆಯ ಬಗ್ಗೆ ತಿಳಿಸಿ';

  @override
  String get adsTitleHintService => 'ಸೇವೆ ಮತ್ತು ನೀವು ಕೆಲಸ ಮಾಡುವ ಪ್ರದೇಶಗಳು';

  @override
  String get adsDescriptionHintService => 'ನೀವು ಏನು ಮಾಡುತ್ತೀರಿ, ಅನುಭವ, ಸಮಯ ಮತ್ತು ಶುಲ್ಕ';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date ಅಥವಾ ನಂತರದ್ದಾಗಿರಬೇಕು.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date ಅಥವಾ ಅದಕ್ಕಿಂತ ಮೊದಲಿನದ್ದಾಗಿರಬೇಕು.';
  }

  @override
  String get adsShare => 'ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site ನಲ್ಲಿ $title: $link';
  }

  @override
  String get adsCopyLink => 'ಲಿಂಕ್ ನಕಲಿಸಿ';

  @override
  String get adsFilters => 'ಫಿಲ್ಟರ್‌ಗಳು';

  @override
  String adsFiltersOn(int count) {
    return 'ಫಿಲ್ಟರ್‌ಗಳು ($count)';
  }

  @override
  String get adsFilterCategory => 'ವರ್ಗ';

  @override
  String adsFilterAllIn(String vertical) {
    return 'ಎಲ್ಲಾ $vertical';
  }

  @override
  String get adsFilterPrice => 'ಬೆಲೆ';

  @override
  String get adsFilterMin => 'ಕನಿಷ್ಠ';

  @override
  String get adsFilterMax => 'ಗರಿಷ್ಠ';

  @override
  String get adsFilterPostedBy => 'ಯಾರು ಹಾಕಿದರು';

  @override
  String get adsFilterPosted => 'ಯಾವಾಗ ಹಾಕಿದ್ದು';

  @override
  String get adsFilterAnyTime => 'ಯಾವಾಗ ಬೇಕಾದರೂ';

  @override
  String get adsFilterClear => 'ಎಲ್ಲಾ ತೆಗೆಯಿರಿ';

  @override
  String get adsFilterShow => 'ಫಲಿತಾಂಶ ನೋಡಿ';

  @override
  String get adsFilterRangeBad => 'ಕನಿಷ್ಠವು ಗರಿಷ್ಠಕ್ಕಿಂತ ಹೆಚ್ಚಿರಬಾರದು.';

  @override
  String get adsFilterPickSection => 'ವಿವರಗಳಿಂದ ಫಿಲ್ಟರ್ ಮಾಡಲು ಮೇಲೆ ಒಂದು ವಿಭಾಗ ಆರಿಸಿ.';

  @override
  String adsMoreNear(String city) {
    return '$city ಹತ್ತಿರ ಇನ್ನಷ್ಟು ಜಾಹೀರಾತುಗಳು';
  }

  @override
  String get adsMoreNearBody => 'ಮೊದಲು ಹತ್ತಿರದ ನಗರಗಳು, ನಂತರ ಭಾರತದಾದ್ಯಂತ.';

  @override
  String get adsTakePhoto => 'ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String adsSearchField(String field) {
    return '$field ಹುಡುಕಿ';
  }

  @override
  String get adsPickerNoMatch => 'ಏನೂ ಸಿಗಲಿಲ್ಲ. ಬೇರೆ ಕಾಗುಣಿತ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get adsSellFaster => 'ಬೇಗ ಮಾರಾಟ ಮಾಡಿ';

  @override
  String get adsSellFasterBody => 'ಕಾಯಿನ್‌ಗಳಿಂದ ಈ ಜಾಹೀರಾತನ್ನು ಫೀಚರ್ ಮಾಡಿ: ಕೆಲವು ದಿನ ಇದು ಉಳಿದವುಗಳ ಮೇಲೆ ಕಾಣುತ್ತದೆ.';

  @override
  String get adsBoostWithCoins => 'ಕಾಯಿನ್‌ಗಳಿಂದ ಬೂಸ್ಟ್ ಮಾಡಿ';

  @override
  String get adsYourAd => 'ನಿಮ್ಮ ಜಾಹೀರಾತು';

  @override
  String get adsPostJobsSub => 'ಉದ್ಯೋಗದಾತರಿಗೆ: ಸಿಬ್ಬಂದಿ ನೇಮಿಸಿ';

  @override
  String get adsPostLocalSub => 'ದಿನಗೂಲಿ, ಅರೆಕಾಲಿಕ ಅಥವಾ ಮನೆ ಕೆಲಸ';

  @override
  String get adsNeedEmployer => 'ಉದ್ಯೋಗ ಪೋಸ್ಟ್ ಮಾಡಲು ಉದ್ಯೋಗದಾತ ಖಾತೆ ಬೇಕು';

  @override
  String get adsNeedEmployerBody =>
      'ನಿಮ್ಮ ಖಾತೆ ಉದ್ಯೋಗದಾತ ಖಾತೆಯಲ್ಲ. ಉದ್ಯೋಗ ಪೋಸ್ಟ್ ಮಾಡಲು ಮತ್ತು ಅರ್ಜಿದಾರರನ್ನು ನೋಡಲು ಉದ್ಯೋಗದಾತ ಖಾತೆಯೊಂದಿಗೆ ಸೈನ್ ಅಪ್ ಮಾಡಿ. ಡ್ರೈವರ್ ಅಥವಾ ಹೆಲ್ಪರ್‌ನಂತಹ ಸ್ಥಳೀಯ ಕೆಲಸಕ್ಕೆ ಲೋಕಲ್ ಉದ್ಯೋಗ ಪೋಸ್ಟ್ ಮಾಡಿ.';

  @override
  String get adsEmployerOnWeb => 'ವೃತ್ತಿ ಉದ್ಯೋಗಗಳನ್ನು ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಪೋಸ್ಟ್ ಮಾಡಲಾಗುತ್ತದೆ, ಅಲ್ಲೇ ಅರ್ಜಿದಾರರೂ ಕಾಣುತ್ತಾರೆ.';

  @override
  String get adsOpenWebsite => 'ವೆಬ್‌ಸೈಟ್ ತೆರೆಯಿರಿ';
}
