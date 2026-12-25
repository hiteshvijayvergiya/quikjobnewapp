// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get commonBack => 'തിരികെ';

  @override
  String get commonCancel => 'റദ്ദാക്കുക';

  @override
  String get commonTryAgain => 'വീണ്ടും ശ്രമിക്കൂ';

  @override
  String get commonLoading => 'ലോഡ് ചെയ്യുന്നു';

  @override
  String get commonLogIn => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get commonCreateAccount => 'അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get commonSave => 'സേവ് ചെയ്യുക';

  @override
  String get commonDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get commonClose => 'അടയ്ക്കുക';

  @override
  String get commonGoHome => 'ഹോമിലേക്ക് പോകുക';

  @override
  String get commonShowAll => 'എല്ലാം കാണിക്കൂ';

  @override
  String get commonVerified => 'സ്ഥിരീകരിച്ചു';

  @override
  String get commonVerify => 'സ്ഥിരീകരിക്കുക';

  @override
  String get commonSomethingWrong => 'ഞങ്ങളുടെ ഭാഗത്ത് എന്തോ പിശക് സംഭവിച്ചു';

  @override
  String get commonNotFound => 'കണ്ടെത്തിയില്ല';

  @override
  String get commonOffline => 'നിങ്ങൾ ഓഫ്‌ലൈനാണ്';

  @override
  String get commonCouldNotLoad => 'ഇത് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get commonLoadMoreFailed => 'കൂടുതൽ ലോഡ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക';

  @override
  String get commonPageNotFound => 'പേജ് കണ്ടെത്തിയില്ല';

  @override
  String get commonPageNotFoundBody => 'ഈ ലിങ്ക് പഴയതോ തെറ്റായി ടൈപ്പ് ചെയ്തതോ ആകാം.';

  @override
  String get commonMaintenance => 'കുറച്ച് മിനിറ്റുകൾക്കുള്ളിൽ ഞങ്ങൾ തിരിച്ചെത്തും.';

  @override
  String get apiUploadFailed => 'അപ്‌ലോഡ് പരാജയപ്പെട്ടു. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get apiFileLoadFailed => 'ഫയൽ ലോഡ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get apiTimeout => 'സെർവർ മറുപടി നൽകാൻ വളരെ വൈകി. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get apiNoConnection => 'സെർവറിലേക്ക് എത്താനായില്ല. നിങ്ങളുടെ കണക്ഷൻ പരിശോധിക്കുക.';

  @override
  String get fmtJustNow => 'ഇപ്പോൾ';

  @override
  String fmtMinAgo(int n) {
    return '$n മിനിറ്റ് മുമ്പ്';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n മണിക്കൂർ മുമ്പ്';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n ദിവസം മുമ്പ്';
  }

  @override
  String get fmtMonths => 'ജനു,ഫെബ്രു,മാർ,ഏപ്രി,മേയ്,ജൂൺ,ജൂലൈ,ഓഗ,സെപ്റ്റ,ഒക്ടോ,നവം,ഡിസം';

  @override
  String get fmtFresher => 'ഫ്രഷർ';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ വർഷം';
  }

  @override
  String fmtYears(int n) {
    return '$n വർഷം';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max വർഷം';
  }

  @override
  String valEnter(String label) {
    return '$label നൽകുക.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label കുറഞ്ഞത് $min അക്ഷരങ്ങൾ വേണം.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label പരമാവധി $max അക്ഷരങ്ങൾ ആകാം.';
  }

  @override
  String get valYourName => 'നിങ്ങളുടെ പേര്';

  @override
  String get valEmailEmpty => 'നിങ്ങളുടെ ഇമെയിൽ നൽകുക.';

  @override
  String get valEmailLong => 'ഈ ഇമെയിൽ വളരെ നീളമുള്ളതാണ്.';

  @override
  String get valEmailBad => 'ശരിയായ ഇമെയിൽ നൽകുക, ഉദാ. name@example.com.';

  @override
  String get valPhoneEmpty => 'നിങ്ങളുടെ മൊബൈൽ നമ്പർ നൽകുക.';

  @override
  String valPhoneBad(String example) {
    return 'ശരിയായ മൊബൈൽ നമ്പർ നൽകുക, ഉദാ. $example.';
  }

  @override
  String get valPasswordEmpty => 'ഒരു പാസ്‌വേഡ് നൽകുക.';

  @override
  String valPasswordMin(int n) {
    return 'കുറഞ്ഞത് $n അക്ഷരങ്ങൾ ഉപയോഗിക്കുക.';
  }

  @override
  String valPasswordMax(int n) {
    return 'പരമാവധി $n അക്ഷരങ്ങൾ ഉപയോഗിക്കുക.';
  }

  @override
  String get valPasswordRepeat => 'ഒരേ അക്ഷരം ആവർത്തിക്കാതെ, പല അക്ഷരങ്ങൾ ചേർത്ത് ഉപയോഗിക്കുക.';

  @override
  String get valLoginPasswordEmpty => 'നിങ്ങളുടെ പാസ്‌വേഡ് നൽകുക.';

  @override
  String get valLoginWrong => 'ഇമെയിൽ, മൊബൈൽ നമ്പർ അല്ലെങ്കിൽ പാസ്‌വേഡ് തെറ്റാണ്.';

  @override
  String get valIdentifierEmpty => 'നിങ്ങളുടെ ഇമെയിൽ അല്ലെങ്കിൽ മൊബൈൽ നമ്പർ നൽകുക.';

  @override
  String get valIdentifierLong => 'ഇമെയിൽ അല്ലെങ്കിൽ മൊബൈൽ നമ്പർ പരമാവധി 254 അക്ഷരങ്ങൾ ആകാം.';

  @override
  String get valOtpEmpty => 'കോഡ് നൽകുക.';

  @override
  String valOtpBad(int n) {
    return '$n അക്ക കോഡ് നൽകുക.';
  }

  @override
  String attrAsText(String label) {
    return '$label ടെക്സ്റ്റായി നൽകുക.';
  }

  @override
  String attrAsNumber(String label) {
    return '$label ഒരു സംഖ്യയായി നൽകുക.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label ഒരു വർഷമായി നൽകുക, ഉദാ. $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$label \"മുതൽ\", \"വരെ\" എന്നിങ്ങനെ നൽകുക.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label സംഖ്യകളായി നൽകുക.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label എന്നതിൽ \"മുതൽ\" \"വരെ\" എന്നതിനേക്കാൾ കൂടുതലാകരുത്.';
  }

  @override
  String attrPickOne(String label) {
    return '$label എന്നതിന് ഒരു ഓപ്ഷൻ തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String attrPickListed(String label) {
    return '$label എന്നതിന് പട്ടികയിലുള്ള ഓപ്ഷനുകൾ മാത്രം തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String attrYesNo(String label) {
    return '$label എന്നതിന് അതെ അല്ലെങ്കിൽ ഇല്ല തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String attrAsDate(String label) {
    return '$label ഒരു തീയതിയായി നൽകുക.';
  }

  @override
  String attrPick(String label) {
    return '$label തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String get navHome => 'ഹോം';

  @override
  String get navJobs => 'ജോലികൾ';

  @override
  String get navPost => 'പോസ്റ്റ് ചെയ്യുക';

  @override
  String get navChats => 'ചാറ്റുകൾ';

  @override
  String get navAccount => 'അക്കൗണ്ട്';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, വായിക്കാത്തത് $count';
  }

  @override
  String get accountNotSignedIn => 'നിങ്ങൾ സൈൻ ഇൻ ചെയ്തിട്ടില്ല';

  @override
  String get accountSignInPitch => 'അപേക്ഷിക്കാനും പരസ്യങ്ങൾ സേവ് ചെയ്യാനും ചാറ്റ് ചെയ്യാനും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get accountMyApplications => 'എന്റെ അപേക്ഷകൾ';

  @override
  String get accountSavedJobs => 'സേവ് ചെയ്ത ജോലികൾ';

  @override
  String get accountSavedAds => 'സേവ് ചെയ്ത പരസ്യങ്ങൾ';

  @override
  String get accountMyAds => 'എന്റെ പരസ്യങ്ങൾ';

  @override
  String get accountMyLocalJobs => 'എന്റെ ലോക്കൽ ജോലികൾ';

  @override
  String get accountHelp => 'സഹായവും പിന്തുണയും';

  @override
  String get accountSafety => 'സുരക്ഷാ നിർദേശങ്ങൾ';

  @override
  String get accountDisclaimer => 'നിരാകരണവും ഉറവിടങ്ങളും';

  @override
  String get accountPrivacyPolicy => 'സ്വകാര്യതാ നയം';

  @override
  String get accountTerms => 'നിബന്ധനകൾ';

  @override
  String get accountProfile => 'പ്രൊഫൈൽ';

  @override
  String get accountRewards => 'കോയിനുകളും റിവാർഡുകളും';

  @override
  String get accountContact => 'ഫോണും ഇമെയിലും';

  @override
  String get accountPassword => 'പാസ്‌വേഡ്';

  @override
  String get accountSessions => 'നിങ്ങൾ ലോഗിൻ ചെയ്തിരിക്കുന്ന ഇടങ്ങൾ';

  @override
  String get accountNotifications => 'അറിയിപ്പുകൾ';

  @override
  String get accountPrivacy => 'സ്വകാര്യത';

  @override
  String get accountDelete => 'അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String get accountSignOut => 'സൈൻ ഔട്ട്';

  @override
  String get accountSignOutQ => 'സൈൻ ഔട്ട് ചെയ്യണോ?';

  @override
  String get accountSignOutBody => 'എപ്പോൾ വേണമെങ്കിലും വീണ്ടും സൈൻ ഇൻ ചെയ്യാം.';

  @override
  String get accountSignedOut => 'സൈൻ ഔട്ട് ചെയ്തു';

  @override
  String get accountAppearance => 'തീം';

  @override
  String get accountThemeAuto => 'ഓട്ടോ';

  @override
  String get accountThemeLight => 'ലൈറ്റ്';

  @override
  String get accountThemeDark => 'ഡാർക്ക്';

  @override
  String get accountLanguage => 'ഭാഷ';

  @override
  String get accountLanguageSystem => 'ഓട്ടോ';

  @override
  String accountUnreadTooltip(int count) {
    return 'അക്കൗണ്ട്, വായിക്കാത്ത $count അറിയിപ്പുകൾ';
  }

  @override
  String get pushTitle => 'ഈ ഉപകരണത്തിലെ അറിയിപ്പുകൾ';

  @override
  String get pushOffBody => 'പുതിയ മെസേജ്, അപേക്ഷ, അലേർട്ട് എന്നിവ ഇവിടെത്തന്നെ അറിയൂ, ആപ്പ് അടച്ചിരുന്നാലും.';

  @override
  String get pushOnBody => 'ഓണാണ്. താഴെ ആപ്പിൽ ടിക്ക് ചെയ്ത എല്ലാ വിഷയങ്ങളും ഈ ഉപകരണത്തിൽ കാണിക്കും.';

  @override
  String get pushTurnOn => 'ഓൺ ചെയ്യുക';

  @override
  String get pushTurnOff => 'ഓഫ് ചെയ്യുക';

  @override
  String get pushBlocked => 'ഈ ഫോണിൽ QuikJob അറിയിപ്പുകൾ ഓഫാണ്. ഫോൺ ക്രമീകരണത്തിൽ അനുവദിക്കുക.';

  @override
  String get pushOpenSettings => 'ഫോൺ ക്രമീകരണം തുറക്കുക';

  @override
  String get pushFailed => 'ഇത് മാറ്റാനായില്ല. ഇന്റർനെറ്റ് നോക്കി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get notifTitle => 'അറിയിപ്പുകൾ';

  @override
  String get notifLoginTitle => 'നിങ്ങളുടെ അറിയിപ്പുകൾ കാണാൻ ലോഗിൻ ചെയ്യുക';

  @override
  String get notifEmptyBody => 'നിങ്ങളുടെ പരസ്യങ്ങൾ, ലോക്കൽ ജോലികൾ, അപേക്ഷകൾ, ഓഫറുകൾ, കോയിനുകൾ എന്നിവയുടെ അപ്‌ഡേറ്റുകൾ ഇവിടെ കാണാം.';

  @override
  String get notifNothingUnread => 'വായിക്കാത്തതൊന്നുമില്ല';

  @override
  String get notifReadEverything => 'നിങ്ങൾ എല്ലാം വായിച്ചു.';

  @override
  String get notifEmptyTitle => 'ഇതുവരെ അറിയിപ്പുകളില്ല';

  @override
  String get notifMarkAllRead => 'എല്ലാം വായിച്ചതായി അടയാളപ്പെടുത്തൂ';

  @override
  String get notifSettings => 'അറിയിപ്പ് ക്രമീകരണങ്ങൾ';

  @override
  String notifUnreadCount(int count) {
    return 'വായിക്കാത്തത് $count';
  }

  @override
  String get notifAll => 'എല്ലാം';

  @override
  String get notifUnread => 'വായിക്കാത്തവ';

  @override
  String get notifToday => 'ഇന്ന്';

  @override
  String get notifEarlier => 'മുമ്പുള്ളവ';

  @override
  String attrAtLeast(String label, String value) {
    return '$label കുറഞ്ഞത് $value ആയിരിക്കണം.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label പരമാവധി $value ആകാം.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName അപ്‌ഡേറ്റ് ചെയ്യുകയാണ്';
  }

  @override
  String get adsBuySellRent => 'വാങ്ങുക, വിൽക്കുക, വാടകയ്ക്ക് നൽകുക';

  @override
  String get adsSearchHint => 'കാർ, ഫോൺ, ഫ്ലാറ്റ് തിരയുക…';

  @override
  String get adsClearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count പരസ്യങ്ങൾ', one: '$count പരസ്യം', zero: '$count പരസ്യങ്ങൾ');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'യോജിക്കുന്ന പരസ്യങ്ങളില്ല';

  @override
  String get adsNoMatchBody => 'മറ്റൊരു തിരയൽ നടത്തുക അല്ലെങ്കിൽ ഫിൽട്ടറുകൾ കുറയ്ക്കുക.';

  @override
  String get adsSold => 'വിറ്റുപോയി';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago പോസ്റ്റ് ചെയ്തു · $views കാഴ്ചകൾ';
  }

  @override
  String get adsKeyDetails => 'പ്രധാന വിവരങ്ങൾ';

  @override
  String get adsDescription => 'വിവരണം';

  @override
  String get adsSeller => 'വിൽപ്പനക്കാരൻ';

  @override
  String get adsSafetyTip =>
      'സുരക്ഷിതരായിരിക്കുക: പൊതുസ്ഥലത്ത് കണ്ടുമുട്ടുക, പണം നൽകുന്നതിന് മുമ്പ് സാധനം പരിശോധിക്കുക. നേരിൽ കാണാത്ത ആർക്കും ഓൺലൈനായി ടോക്കൺ തുക ഒരിക്കലും അയയ്ക്കരുത്.';

  @override
  String get adsSimilar => 'സമാന പരസ്യങ്ങൾ';

  @override
  String adsPhotoOf(int n, int total) {
    return 'ഫോട്ടോ $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date മുതൽ അംഗം';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ലൈവ് പരസ്യങ്ങൾ',
      one: '$count ലൈവ് പരസ്യം',
      zero: '$count ലൈവ് പരസ്യങ്ങൾ',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'ഫോൺ സ്ഥിരീകരിച്ചു';

  @override
  String get adsSavedMsg => 'സേവ് ചെയ്തു';

  @override
  String get adsNoNumber => 'ഈ വിൽപ്പനക്കാരൻ നമ്പർ പങ്കുവെച്ചിട്ടില്ല. പകരം ചാറ്റ് ചെയ്യുക.';

  @override
  String adsCallNumber(String phone) {
    return '$phone വിളിക്കുക';
  }

  @override
  String get adsRemoveFromSaved => 'സേവ് ചെയ്തതിൽ നിന്ന് നീക്കുക';

  @override
  String get adsCall => 'വിളിക്കുക';

  @override
  String get adsChat => 'ചാറ്റ് ചെയ്യുക';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count പരസ്യങ്ങൾ', one: '$count പരസ്യം', zero: '$count പരസ്യങ്ങൾ');
    return '$_temp0 · നിയന്ത്രിക്കുക, പുതുക്കുക, വിറ്റതായി അടയാളപ്പെടുത്തുക';
  }

  @override
  String get adsMyAdsIntro => 'നിങ്ങളുടെ പരസ്യങ്ങൾ പോസ്റ്റ് ചെയ്യുക, നിയന്ത്രിക്കുക, പുതുക്കുക';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" ഉടൻ കാലഹരണപ്പെടും';
  }

  @override
  String get adsRenewToKeep => 'ലിസ്റ്റിൽ നിലനിർത്താൻ സൗജന്യമായി പുതുക്കുക.';

  @override
  String get adsPostAnAd => 'പരസ്യം പോസ്റ്റ് ചെയ്യുക';

  @override
  String get adsNothingHere => 'ഇവിടെ ഒന്നുമില്ല';

  @override
  String get adsNoneYet => 'നിങ്ങൾ ഇതുവരെ പരസ്യം പോസ്റ്റ് ചെയ്തിട്ടില്ല';

  @override
  String get adsSoldEmpty => 'വിറ്റതായി അടയാളപ്പെടുത്തുന്ന പരസ്യങ്ങൾ ഇവിടെ കാണാം.';

  @override
  String get adsStatusEmpty => 'ഈ സ്റ്റാറ്റസിൽ പരസ്യങ്ങളില്ല. മറ്റൊരു ടാബ് തിരഞ്ഞെടുക്കുക.';

  @override
  String get adsNoneYetBody => 'ഒരു പരസ്യം പോസ്റ്റ് ചെയ്യുക: ഇത് സൗജന്യമാണ്, ഒരു മിനിറ്റ് മതി.';

  @override
  String get adsShowAll => 'എല്ലാ പരസ്യങ്ങളും കാണിക്കുക';

  @override
  String get adsActPublish => 'പ്രസിദ്ധീകരിക്കുക';

  @override
  String get adsActPublishDone => 'അയച്ചു. ചെറിയൊരു പരിശോധനയ്ക്ക് ശേഷം ഇത് ലൈവാകും.';

  @override
  String get adsActRenew => 'സൗജന്യമായി പുതുക്കുക';

  @override
  String get adsActRenewDone => 'പുതുക്കി.';

  @override
  String get adsActSold => 'വിറ്റതായി അടയാളപ്പെടുത്തുക';

  @override
  String get adsActSoldDone => 'വിറ്റതായി അടയാളപ്പെടുത്തി.';

  @override
  String get adsActRented => 'വാടകയ്ക്ക് നൽകിയതായി അടയാളപ്പെടുത്തുക';

  @override
  String get adsActRentedDone => 'വാടകയ്ക്ക് നൽകിയതായി അടയാളപ്പെടുത്തി.';

  @override
  String get adsActPause => 'തൽക്കാലം മറയ്ക്കുക';

  @override
  String get adsActPauseDone => 'മറച്ചു. നിങ്ങൾക്ക് മാത്രമേ ഇത് കാണാനാകൂ.';

  @override
  String get adsActResume => 'വീണ്ടും കാണിക്കുക';

  @override
  String get adsActResumeDone => 'വീണ്ടും ദൃശ്യമാണ്.';

  @override
  String get adsActDeleteDone => 'ഇല്ലാതാക്കി.';

  @override
  String get adsDeleteQ => 'ഈ പരസ്യം ഇല്ലാതാക്കണോ?';

  @override
  String get adsDeleteBody =>
      'ഇത് വാങ്ങുന്നവർക്ക് ഉടൻ നീക്കം ചെയ്യപ്പെടും, തിരികെ കൊണ്ടുവരാനാവില്ല. ഇല്ലാതാക്കിയ പരസ്യവും നിങ്ങളുടെ സൗജന്യ പരസ്യങ്ങളിൽ എണ്ണപ്പെടും.';

  @override
  String get adsKeepIt => 'നിലനിർത്തുക';

  @override
  String get adsDeleteAd => 'പരസ്യം ഇല്ലാതാക്കുക';

  @override
  String get adsMarkSoldQ => 'വിറ്റതായി അടയാളപ്പെടുത്തണോ?';

  @override
  String get adsMarkRentedQ => 'വാടകയ്ക്ക് നൽകിയതായി അടയാളപ്പെടുത്തണോ?';

  @override
  String get adsSoldWhere => 'ഇത് എവിടെയാണ് വിറ്റത്? അടുത്ത തവണ മികച്ച വാങ്ങുന്നവരെ കാണിക്കാൻ ഇത് ഞങ്ങളെ സഹായിക്കും.';

  @override
  String adsEditToFix(String problems) {
    return '$problems ശരിയാക്കാൻ പരസ്യം എഡിറ്റ് ചെയ്യുക.';
  }

  @override
  String get adsNoCity => 'നഗരം ഇതുവരെ ചേർത്തിട്ടില്ല';

  @override
  String adsPostedAgo(String ago) {
    return '$ago പോസ്റ്റ് ചെയ്തു';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago സൃഷ്ടിച്ചു';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count കാഴ്ചകൾ', one: '$count കാഴ്ച', zero: '$count കാഴ്ചകൾ');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ചാറ്റുകൾ', one: '$count ചാറ്റ്', zero: '$count ചാറ്റുകൾ');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count സേവുകൾ', one: '$count സേവ്', zero: '$count സേവുകൾ');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'ഇന്ന് കാലഹരണപ്പെടും';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസത്തിനുള്ളിൽ കാലഹരണപ്പെടും',
      one: '$count ദിവസത്തിനുള്ളിൽ കാലഹരണപ്പെടും',
      zero: '$count ദിവസത്തിനുള്ളിൽ കാലഹരണപ്പെടും',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം കൂടി ലൈവായിരിക്കും',
      one: '$count ദിവസം കൂടി ലൈവായിരിക്കും',
      zero: '$count ദിവസം കൂടി ലൈവായിരിക്കും',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'ഞങ്ങളുടെ ടീം നീക്കം ചെയ്തു.';

  @override
  String get adsFixAndPublish => 'ശരിയാക്കി വീണ്ടും പ്രസിദ്ധീകരിക്കുക.';

  @override
  String get adsPendingNote => 'പുതിയ പരസ്യങ്ങൾ ഞങ്ങളുടെ ടീം വേഗത്തിൽ പരിശോധിക്കും. ലൈവാകുമ്പോൾ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get adsEdit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get adsPickCategory => 'ഒരു വിഭാഗം തിരഞ്ഞെടുക്കുക.';

  @override
  String get adsLabelTitle => 'പരസ്യത്തിന്റെ തലക്കെട്ട്';

  @override
  String get adsLabelDescription => 'വിവരണം';

  @override
  String get adsPhotosUploading => 'ഫോട്ടോകൾ അപ്‌ലോഡ് ആകുന്നത് വരെ കാത്തിരിക്കുക.';

  @override
  String get adsPhotosFailed => 'അപ്‌ലോഡ് പരാജയപ്പെട്ട ഫോട്ടോകൾ നീക്കം ചെയ്യുക, അല്ലെങ്കിൽ വീണ്ടും ചേർക്കുക.';

  @override
  String adsPhotosMax(int max) {
    return 'പരമാവധി $max ഫോട്ടോകൾ ചേർക്കുക.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'കുറഞ്ഞത് $count ഫോട്ടോകൾ ചേർക്കുക.',
      one: 'കുറഞ്ഞത് $count ഫോട്ടോ ചേർക്കുക.',
      zero: 'കുറഞ്ഞത് $count ഫോട്ടോകൾ ചേർക്കുക.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'വില നൽകുക.';

  @override
  String get adsPickCity => 'പട്ടികയിൽ നിന്ന് ഒരു നഗരം തിരഞ്ഞെടുക്കുക.';

  @override
  String get adsStepCategory => 'വിഭാഗം';

  @override
  String get adsStepCategoryHead => 'നിങ്ങൾ എന്താണ് പോസ്റ്റ് ചെയ്യുന്നത്?';

  @override
  String get adsStepDetails => 'വിവരങ്ങൾ';

  @override
  String get adsStepDetailsHead => 'നിങ്ങൾ വിൽക്കുന്നതിനെക്കുറിച്ച് വിവരിക്കുക';

  @override
  String get adsStepPhotos => 'ഫോട്ടോകൾ';

  @override
  String get adsAddPhotos => 'ഫോട്ടോകൾ ചേർക്കുക';

  @override
  String get adsStepPrice => 'വിലയും സ്ഥലവും';

  @override
  String get adsStepPriceHead => 'വിലയും സ്ഥലവും നിശ്ചയിക്കുക';

  @override
  String get adsStepReview => 'റിവ്യൂ';

  @override
  String get adsStepReviewHead => 'നിങ്ങളുടെ പരസ്യം പരിശോധിക്കുക';

  @override
  String get adsPostFree => 'സൗജന്യ പരസ്യം പോസ്റ്റ് ചെയ്യുക';

  @override
  String get adsEditYourAd => 'നിങ്ങളുടെ പരസ്യം എഡിറ്റ് ചെയ്യുക';

  @override
  String get adsFieldsFailed => 'ഈ വിഭാഗത്തിന്റെ ഫീൽഡുകൾ ലോഡ് ചെയ്യാനായില്ല. കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get adsFieldsLoading => 'ഈ വിഭാഗത്തിന്റെ ഫീൽഡുകൾ ലോഡ് ചെയ്യുന്നു…';

  @override
  String get adsPhotosOpenFailed => 'നിങ്ങളുടെ ഫോട്ടോകൾ തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String adsPhotosUpTo(int max) {
    return 'ഒരു പരസ്യത്തിൽ പരമാവധി $max ഫോട്ടോകൾ ചേർക്കാം.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types ഫോട്ടോ ഉപയോഗിക്കുക.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: ഒരു ഫോട്ടോ പരമാവധി $mb MB ആകാം.';
  }

  @override
  String get adsFileEmpty => 'ഫയൽ ശൂന്യമാണ്.';

  @override
  String get adsSetCover => 'കവർ ഫോട്ടോ ആക്കി.';

  @override
  String adsMovedTo(int n) {
    return '$n-ാം സ്ഥാനത്തേക്ക് നീക്കി.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'ഘട്ടം $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'ഘട്ടം $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'ഏകദേശം ഒരു മിനിറ്റ് മതി';

  @override
  String get adsLimitHit => 'നിങ്ങളുടെ സൗജന്യ പരസ്യ പരിധി കഴിഞ്ഞു';

  @override
  String get adsPleaseCheck => 'ദയവായി നിങ്ങളുടെ പരസ്യം പരിശോധിക്കുക';

  @override
  String get adsGoToMyAds => 'എന്റെ പരസ്യങ്ങളിലേക്ക് പോകുക';

  @override
  String get adsSaveChanges => 'മാറ്റങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get adsSaveDraft => 'ഡ്രാഫ്റ്റായി സേവ് ചെയ്യുക';

  @override
  String get adsPublishAd => 'പരസ്യം പ്രസിദ്ധീകരിക്കുക';

  @override
  String get adsContinue => 'തുടരുക';

  @override
  String get adsChange => 'മാറ്റുക';

  @override
  String get adsChangeCategory => 'വിഭാഗം മാറ്റുക';

  @override
  String get adsTitleLabel => 'പരസ്യത്തിന്റെ തലക്കെട്ട് *';

  @override
  String get adsTitleHint => 'ബ്രാൻഡ്, മോഡൽ, വാങ്ങുന്നവർ നോക്കുന്ന പ്രധാന കാര്യം';

  @override
  String get adsCheckConnection => 'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get adsFieldsFailedTitle => 'ഈ വിഭാഗത്തിന്റെ ഫീൽഡുകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get adsDetailsLoading => 'ഈ വിഭാഗത്തിന്റെ വിവരങ്ങൾ ലോഡ് ചെയ്യുന്നു…';

  @override
  String get adsDescriptionLabel => 'വിവരണം *';

  @override
  String get adsDescriptionHint => 'അവസ്ഥ, പഴക്കം, കൂടെ എന്തൊക്കെ ലഭിക്കും, എന്തുകൊണ്ട് വിൽക്കുന്നു';

  @override
  String get adsDescriptionHelp => 'ഫോൺ നമ്പറുകൾ ചേർക്കരുത്: വാങ്ങുന്നവർ ചാറ്റ് വഴി സുരക്ഷിതമായി നിങ്ങളെ ബന്ധപ്പെടും.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'കുറഞ്ഞത് $min അക്ഷരങ്ങൾ. ഫോൺ നമ്പറുകൾ ചേർക്കരുത്: വാങ്ങുന്നവർ ചാറ്റ് വഴി സുരക്ഷിതമായി നിങ്ങളെ ബന്ധപ്പെടും.';
  }

  @override
  String adsPhotosIntro(int max) {
    return '$max ഫോട്ടോകൾ വരെ ചേർക്കുക. ആദ്യ ഫോട്ടോ കവർ ആയിരിക്കും.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return '$max ഫോട്ടോകൾ വരെ ചേർക്കുക, കുറഞ്ഞത് $min. ആദ്യ ഫോട്ടോ കവർ ആയിരിക്കും.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'ഫോട്ടോകൾ ചേർക്കുക, $max-ൽ $count ചേർത്തു';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max ചേർത്തു';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · ഓരോന്നും $mb MB വരെ. ക്രമം മാറ്റാൻ അമ്പടയാളങ്ങൾ ഉപയോഗിക്കുക; ആദ്യ ഫോട്ടോ കവർ ആയിരിക്കും.';
  }

  @override
  String get adsPrice => 'വില';

  @override
  String get adsAmountLabel => 'തുക *';

  @override
  String get adsPriceIsFor => 'വില എന്തിനാണ്';

  @override
  String get adsYouAre => 'നിങ്ങൾ';

  @override
  String get adsYouAreHint => 'നിർബന്ധമില്ല. ഒഴിച്ചിട്ടാൽ നിങ്ങളുടെ അക്കൗണ്ട് തരം ഉപയോഗിക്കും.';

  @override
  String get adsCity => 'നഗരം';

  @override
  String get adsCityHint => 'നിങ്ങളുടെ നഗരം ടൈപ്പ് ചെയ്യുക';

  @override
  String get adsLocality => 'പ്രദേശം അല്ലെങ്കിൽ ലൊക്കാലിറ്റി';

  @override
  String get adsLocalityHint => 'നിർബന്ധമില്ല, ഉദാ. നിങ്ങളുടെ പ്രദേശം';

  @override
  String get adsAreaNote => 'വാങ്ങുന്നവർ പ്രദേശം മാത്രം കാണും, നിങ്ങളുടെ കൃത്യമായ വിലാസം ഒരിക്കലും കാണില്ല.';

  @override
  String get adsYes => 'അതെ';

  @override
  String get adsNo => 'ഇല്ല';

  @override
  String get adsTitle => 'തലക്കെട്ട്';

  @override
  String get adsPlace => 'സ്ഥലം';

  @override
  String get adsNoneYetShort => 'ഇതുവരെ ഒന്നുമില്ല';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ഫോട്ടോകൾ', one: '$count ഫോട്ടോ', zero: '$count ഫോട്ടോകൾ');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'മിക്ക പരസ്യങ്ങളും ഉടൻ ലൈവാകും; ചിലത് ആദ്യം ഞങ്ങളുടെ ടീം പരിശോധിക്കും.';

  @override
  String get adsReviewNote => 'ഓരോ പരസ്യവും ഞങ്ങളുടെ ടീം ആദ്യം പരിശോധിക്കും, സാധാരണയായി 30 മിനിറ്റിനുള്ളിൽ.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count വിഭാഗങ്ങൾ', one: '$count വിഭാഗം', zero: '$count വിഭാഗങ്ങൾ');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'ഫോട്ടോ $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'ഫോട്ടോ $n, കവർ';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, അപ്‌ലോഡ് ചെയ്യുന്നു';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adsUploadFailed => 'അപ്‌ലോഡ് പരാജയപ്പെട്ടു';

  @override
  String get adsCover => 'കവർ';

  @override
  String get adsUploading => 'അപ്‌ലോഡ് ചെയ്യുന്നു';

  @override
  String adsRemovePhoto(int n) {
    return 'ഫോട്ടോ $n നീക്കം ചെയ്യുക';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'ഫോട്ടോ $n മുന്നോട്ട് നീക്കുക';
  }

  @override
  String adsMakeCover(int n) {
    return 'ഫോട്ടോ $n കവർ ആക്കുക';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'ഫോട്ടോ $n പിന്നോട്ട് നീക്കുക';
  }

  @override
  String get adsDoneDraft => 'ഡ്രാഫ്റ്റായി സേവ് ചെയ്തു';

  @override
  String get adsDoneChangesLive => 'നിങ്ങളുടെ മാറ്റങ്ങൾ ലൈവാണ്';

  @override
  String get adsDoneLive => 'നിങ്ങളുടെ പരസ്യം ലൈവാണ്';

  @override
  String get adsDoneChangesReview => 'നിങ്ങളുടെ മാറ്റങ്ങൾ പരിശോധനയിലാണ്';

  @override
  String get adsDoneReview => 'നിങ്ങളുടെ പരസ്യം പരിശോധനയിലാണ്';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" സേവ് ചെയ്തു. തയ്യാറാകുമ്പോൾ എന്റെ പരസ്യങ്ങളിൽ നിന്ന് പ്രസിദ്ധീകരിക്കുക.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" ഇപ്പോൾ വാങ്ങുന്നവർക്ക് കാണാം.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" ചെറിയൊരു പരിശോധനയ്ക്ക് ശേഷം ലൈവാകും. ഞങ്ങൾ അറിയിക്കും.';
  }

  @override
  String get adsDoneSaved => 'സേവ് ചെയ്തു';

  @override
  String get adsDonePassed => 'പാസായി';

  @override
  String get adsDoneAfterPublish => 'പ്രസിദ്ധീകരിച്ച ശേഷം';

  @override
  String get adsDoneWithin30 => 'സാധാരണയായി 30 മിനിറ്റിനുള്ളിൽ';

  @override
  String get adsDoneLiveStep => 'ലൈവ്';

  @override
  String get adsDoneBuyersSee => 'വാങ്ങുന്നവർക്ക് കാണാം';

  @override
  String get adsDoneThenBuyersSee => 'തുടർന്ന് വാങ്ങുന്നവർക്ക് കാണാം';

  @override
  String get adsSeeYourAd => 'നിങ്ങളുടെ പരസ്യം കാണുക';

  @override
  String get adsPostAnother => 'മറ്റൊരു പരസ്യം പോസ്റ്റ് ചെയ്യുക';

  @override
  String get savedRemoved => 'സേവ് ചെയ്തതിൽ നിന്ന് നീക്കി';

  @override
  String get savedTabAds => 'പരസ്യങ്ങൾ';

  @override
  String get savedTabJobs => 'ജോലികൾ';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സേവ് ചെയ്ത $count പരസ്യങ്ങൾ',
      one: 'സേവ് ചെയ്ത $count പരസ്യം',
      zero: 'സേവ് ചെയ്ത $count പരസ്യങ്ങൾ',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സേവ് ചെയ്ത $count ജോലികൾ',
      one: 'സേവ് ചെയ്ത $count ജോലി',
      zero: 'സേവ് ചെയ്ത $count ജോലികൾ',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'സേവ് ചെയ്തവ';

  @override
  String savedRemoveItem(String title) {
    return '$title സേവ് ചെയ്തതിൽ നിന്ന് നീക്കുക';
  }

  @override
  String get savedNoAds => 'സേവ് ചെയ്ത പരസ്യങ്ങൾ ഇതുവരെയില്ല';

  @override
  String get savedNoAdsBody => 'ഏത് പരസ്യത്തിലെയും ഹൃദയ ചിഹ്നം ടാപ്പ് ചെയ്താൽ അത് ഇവിടെ സൂക്ഷിക്കാം, പിന്നീട് തിരികെ വരാം.';

  @override
  String get savedBrowseAds => 'പരസ്യങ്ങൾ കാണുക';

  @override
  String get savedNoJobs => 'ഇതുവരെ സേവ് ചെയ്ത ജോലികളില്ല';

  @override
  String get savedNoJobsBody => 'ജോലികൾ താരതമ്യം ചെയ്യാനും പിന്നീട് അപേക്ഷിക്കാനും അവ സേവ് ചെയ്യുക.';

  @override
  String get savedFindJobs => 'ജോലികൾ കണ്ടെത്തുക';

  @override
  String get ljPayOnDiscussion => 'ശമ്പളം ചർച്ചയിലൂടെ';

  @override
  String get ljVerifiedNumber => 'സ്ഥിരീകരിച്ച നമ്പർ';

  @override
  String get ljUrgent => 'അടിയന്തരം';

  @override
  String get ljEnterAmount => 'ഒരു തുക നൽകുക.';

  @override
  String get ljWholeAmounts => 'ദശാംശമില്ലാതെ പൂർണ്ണ തുക നൽകുക.';

  @override
  String ljTooSmall(int n) {
    return 'വളരെ കുറവ്: സംഖ്യ കുറഞ്ഞത് $n ആയിരിക്കണം';
  }

  @override
  String ljTooBig(int n) {
    return 'വളരെ കൂടുതൽ: സംഖ്യ പരമാവധി $n ആകാം';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'കുറഞ്ഞത് $n അക്ഷരങ്ങൾ എഴുതുക.';
  }

  @override
  String get ljPickKind => 'ജോലിയുടെ തരം തിരഞ്ഞെടുക്കുക.';

  @override
  String get ljLabelTitle => 'തലക്കെട്ട്';

  @override
  String get ljLabelDescription => 'വിവരണം';

  @override
  String get ljLabelPosterName => 'തൊഴിലുടമയുടെ അല്ലെങ്കിൽ കടയുടെ പേര്';

  @override
  String get ljEnterOpenings => 'ഒഴിവുകളുടെ എണ്ണം നൽകുക.';

  @override
  String ljMaxOpenings(int n) {
    return 'പരമാവധി $n ഒഴിവുകൾ നൽകുക.';
  }

  @override
  String get ljLowestPayToo => 'കുറഞ്ഞ ശമ്പളവും നൽകുക, അല്ലെങ്കിൽ രണ്ടും ഒഴിച്ചിടുക.';

  @override
  String get ljHighestBelowLowest => 'കൂടിയ ശമ്പളം കുറഞ്ഞ ശമ്പളത്തേക്കാൾ കുറവാകരുത്.';

  @override
  String get ljPickCity => 'പട്ടികയിൽ നിന്ന് ഒരു നഗരം തിരഞ്ഞെടുക്കുക.';

  @override
  String get ljListIntro => 'നിങ്ങളുടെ അടുത്തുള്ള ദിവസ, മാസ ജോലികൾ. ഒറ്റ ടാപ്പിൽ വിളിക്കുക, WhatsApp ചെയ്യുക അല്ലെങ്കിൽ താൽപ്പര്യം അറിയിക്കുക.';

  @override
  String get ljSearchHint => 'ഡ്രൈവർ, പാചകക്കാരൻ, ഡെലിവറി, സെക്യൂരിറ്റി';

  @override
  String get ljClearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ലോക്കൽ ജോലികൾ',
      one: '$count ലോക്കൽ ജോലി',
      zero: '$count ലോക്കൽ ജോലികൾ',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'യോജിക്കുന്ന ലോക്കൽ ജോലികളില്ല';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" എന്നതിന് ഒന്നുമില്ല. ചെറിയ വാക്ക് ഉപയോഗിക്കുക അല്ലെങ്കിൽ ഫിൽട്ടറുകൾ കുറയ്ക്കുക.';
  }

  @override
  String get ljTryFewerFilters => 'ഫിൽട്ടറുകൾ കുറയ്ക്കുക അല്ലെങ്കിൽ മറ്റൊരു നഗരം നോക്കുക.';

  @override
  String get ljReportJob => 'ഈ ജോലി റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get ljReportThanks => 'നന്ദി. റിപ്പോർട്ട് ചെയ്ത ജോലികൾ ഞങ്ങളുടെ ടീം പരിശോധിച്ച് നിയമം ലംഘിക്കുന്നവ നീക്കം ചെയ്യും.';

  @override
  String get ljErrNotOpen => 'ഈ ജോലി ഇനി ലഭ്യമല്ല. താഴെയുള്ള സമാന ജോലികൾ കാണുക.';

  @override
  String get ljErrNoNumber => 'പോസ്റ്റ് ചെയ്തയാൾ നമ്പർ പങ്കുവെച്ചിട്ടില്ല. \"എനിക്ക് താൽപ്പര്യമുണ്ട്\" ടാപ്പ് ചെയ്താൽ അവർക്ക് നിങ്ങളെ വിളിക്കാം.';

  @override
  String get ljErrAlreadyInterested => 'നിങ്ങൾ ഇതിനകം താൽപ്പര്യം അറിയിച്ചു. പോസ്റ്റ് ചെയ്തയാളുടെ പക്കൽ നിങ്ങളുടെ നമ്പർ ഉണ്ട്.';

  @override
  String get ljErrForbidden => 'നിങ്ങളുടെ അക്കൗണ്ടിന് ഇപ്പോൾ ഇത് ചെയ്യാനാവില്ല. ഇത് തെറ്റാണെന്ന് തോന്നിയാൽ സപ്പോർട്ടിനെ ബന്ധപ്പെടുക.';

  @override
  String get ljFactPaid => 'ശമ്പളം';

  @override
  String get ljFactShift => 'ഷിഫ്റ്റ്';

  @override
  String get ljFactWorkers => 'തൊഴിലാളികൾ';

  @override
  String get ljFactOpenings => 'ഒഴിവുകൾ';

  @override
  String get ljFactStarts => 'ആരംഭം';

  @override
  String ljOwnerNote(String status) {
    return 'ഇത് നിങ്ങളുടെ പോസ്റ്റാണ് ($status). തൊഴിലാളികൾ ഇത് ഇങ്ങനെയാണ് കാണുന്നത്.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'സ്റ്റാഫ് പ്രിവ്യൂ: $status. ഈ പോസ്റ്റ് പൊതുവായി കാണില്ല.';
  }

  @override
  String get ljFilled => 'ഒഴിവ് നികത്തി. പോസ്റ്റ് ചെയ്തയാൾ ഇനി ഇതിനായി കോളുകൾ എടുക്കുന്നില്ല.';

  @override
  String ljFilledOn(String date) {
    return '$date-ന് ഒഴിവ് നികത്തി. പോസ്റ്റ് ചെയ്തയാൾ ഇനി ഇതിനായി കോളുകൾ എടുക്കുന്നില്ല.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'ഈ പോസ്റ്റ് $status ആണ്. പോസ്റ്റ് ചെയ്തയാൾ ഇനി ഇതിനായി കോളുകൾ എടുക്കുന്നില്ല.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago പോസ്റ്റ് ചെയ്തു';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count കാഴ്ചകൾ', one: '$count കാഴ്ച', zero: '$count കാഴ്ചകൾ');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'തൊഴിലാളിയെക്കുറിച്ച്';

  @override
  String get ljAboutWork => 'ജോലിയെക്കുറിച്ച്';

  @override
  String get ljLocation => 'സ്ഥലം';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · കൃത്യമായ വിലാസം കോളിൽ പറയും';
  }

  @override
  String get ljPostedBy => 'പോസ്റ്റ് ചെയ്തത്';

  @override
  String get ljMobileVerified => 'മൊബൈൽ സ്ഥിരീകരിച്ചു';

  @override
  String get ljMobileNotVerified => 'മൊബൈൽ സ്ഥിരീകരിച്ചിട്ടില്ല';

  @override
  String ljMemberSince(int year) {
    return '$year മുതൽ അംഗം';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ലൈവ് പോസ്റ്റുകൾ',
      one: '$count ലൈവ് പോസ്റ്റ്',
      zero: '$count ലൈവ് പോസ്റ്റുകൾ',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date വരെ തുറന്നിരിക്കും';
  }

  @override
  String ljStaySafe(String site) {
    return 'സുരക്ഷിതരായിരിക്കുക: പകൽ സമയത്ത് ജോലിസ്ഥലത്ത് വെച്ച് കാണുക. ജോലി ലഭിക്കാൻ ഫീസ്, ഡെപ്പോസിറ്റ്, യൂണിഫോം ചാർജ് ഒന്നും ഒരിക്കലും നൽകരുത്. $site ഒരിക്കലും OTP ചോദിക്കില്ല.';
  }

  @override
  String get ljSimilarNear => 'നിങ്ങളുടെ അടുത്തുള്ള സമാന ജോലികൾ';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'ഡയലർ തുറക്കാനായില്ല. നമ്പർ $phone ആണ്';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp തുറക്കാനായില്ല. നമ്പർ $phone ആണ്';
  }

  @override
  String ljInterestSent(String name) {
    return '$name-ന് ഇപ്പോൾ നിങ്ങളുടെ നമ്പർ ലഭിച്ചു. മിക്കവരും ഒരു ദിവസത്തിനുള്ളിൽ വിളിക്കും.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'നമ്പർ മറച്ചിരിക്കുന്നു: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'പോസ്റ്റ് ചെയ്തയാളുടെ നമ്പർ: $phone';
  }

  @override
  String get ljChatPoster => 'പോസ്റ്റ് ചെയ്തയാളുമായി ചാറ്റ് ചെയ്യുക';

  @override
  String get ljSent => 'അയച്ചു';

  @override
  String get ljInterested => 'താൽപ്പര്യമുണ്ട്';

  @override
  String get ljIAmInterested => 'എനിക്ക് താൽപ്പര്യമുണ്ട്';

  @override
  String ljInterestBody(String name) {
    return '$name-ന് നിങ്ങളുടെ പേരും മൊബൈൽ നമ്പറും ലഭിക്കും, അവർക്ക് നിങ്ങളെ വിളിക്കാം.';
  }

  @override
  String get ljInterestLineLabel => 'പോസ്റ്റ് ചെയ്തയാൾക്ക് ഒരു വരി (നിർബന്ധമില്ല)';

  @override
  String get ljInterestLineHint => 'ഉദാ. എനിക്ക് 2 വർഷത്തെ പരിചയമുണ്ട്, അടുത്താണ് താമസം. നാളെ മുതൽ തുടങ്ങാം.';

  @override
  String get ljNeverPay => 'ജോലി ലഭിക്കാൻ ഒരിക്കലും ഫീസോ ഡെപ്പോസിറ്റോ നൽകരുത്.';

  @override
  String get ljSend => 'അയയ്ക്കുക';

  @override
  String get ljSending => 'അയയ്ക്കുന്നു';

  @override
  String get ljPickReason => 'ഒരു കാരണം തിരഞ്ഞെടുക്കുക.';

  @override
  String get ljTellWhatWrong => 'എന്താണ് പ്രശ്നമെന്ന് പറയുക.';

  @override
  String get ljReportAnonymous => 'ആരാണ് റിപ്പോർട്ട് ചെയ്തതെന്ന് പോസ്റ്റ് ചെയ്തയാളെ അറിയിക്കില്ല.';

  @override
  String get ljWhatWrong => 'എന്താണ് പ്രശ്നം?';

  @override
  String get ljAnythingElse => 'മറ്റെന്തെങ്കിലും (നിർബന്ധമില്ല)';

  @override
  String get ljSendReport => 'റിപ്പോർട്ട് അയയ്ക്കുക';

  @override
  String ljChooseLabel(String label) {
    return '$label തിരഞ്ഞെടുക്കുക';
  }

  @override
  String get ljYes => 'അതെ';

  @override
  String get ljNo => 'ഇല്ല';

  @override
  String get ljFrom => 'മുതൽ';

  @override
  String get ljTo => 'വരെ';

  @override
  String get ljPickDate => 'ഒരു തീയതി തിരഞ്ഞെടുക്കുക';

  @override
  String ljEgYear(int year) {
    return 'ഉദാ. $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label തിരഞ്ഞെടുക്കുക';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. മാറ്റുക';
  }

  @override
  String get ljPick => 'തിരഞ്ഞെടുക്കുക';

  @override
  String get ljChange => 'മാറ്റുക';

  @override
  String get ljNoPlaceMatch => 'ഒന്നും കണ്ടെത്തിയില്ല';

  @override
  String get ljKeepTyping => 'ടൈപ്പ് ചെയ്യുന്നത് തുടരുക, അല്ലെങ്കിൽ മറ്റൊരു സ്പെല്ലിംഗ് നോക്കുക.';

  @override
  String get ljCheckForm => 'ദയവായി ഫോം പരിശോധിക്കുക';

  @override
  String get ljStepKind => 'ജോലി';

  @override
  String get ljStepKindHead => 'ഏത് തരം ജോലി?';

  @override
  String get ljStepDetails => 'വിവരങ്ങൾ';

  @override
  String get ljStepDetailsHead => 'ജോലിയെക്കുറിച്ച് വിവരിക്കുക';

  @override
  String get ljStepPay => 'ശമ്പളവും സ്ഥലവും';

  @override
  String get ljStepPayHead => 'ശമ്പളവും സ്ഥലവും';

  @override
  String get ljStepReview => 'പരിശോധിക്കുക';

  @override
  String get ljStepReviewHead => 'നിങ്ങളുടെ പോസ്റ്റ് പരിശോധിക്കുക';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'ഘട്ടം $n/$total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'ഘട്ടം $n/$total · $name';
  }

  @override
  String get ljFreeMinute => 'സൗജന്യം, ഏകദേശം ഒരു മിനിറ്റ് മതി';

  @override
  String get ljPostTitle => 'ലോക്കൽ ജോലി പോസ്റ്റ് ചെയ്യുക';

  @override
  String get ljEditTitle => 'നിങ്ങളുടെ പോസ്റ്റ് എഡിറ്റ് ചെയ്യുക';

  @override
  String get ljFieldsFailedLong => 'ഈ തരം ജോലിയുടെ ചോദ്യങ്ങൾ ലോഡ് ചെയ്യാനായില്ല. കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get ljFieldsLoading => 'ഈ തരം ജോലിയുടെ ചോദ്യങ്ങൾ ലോഡ് ചെയ്യുന്നു…';

  @override
  String get ljFieldsFailed => 'ഈ തരം ജോലിയുടെ ചോദ്യങ്ങൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get ljCheckConnection => 'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get ljLimitHit => 'നിങ്ങളുടെ സൗജന്യ പോസ്റ്റുകൾ ഉപയോഗിച്ചു കഴിഞ്ഞു';

  @override
  String get ljCheckPost => 'ദയവായി നിങ്ങളുടെ പോസ്റ്റ് പരിശോധിക്കുക';

  @override
  String get ljGoMyPosts => 'എന്റെ പോസ്റ്റുകളിലേക്ക് പോകുക';

  @override
  String get ljSaveChanges => 'മാറ്റങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get ljSaveDraft => 'ഡ്രാഫ്റ്റായി സേവ് ചെയ്യുക';

  @override
  String get ljPostJob => 'ജോലി പോസ്റ്റ് ചെയ്യുക';

  @override
  String get ljContinue => 'തുടരുക';

  @override
  String get ljPostingBecause => 'ഞാൻ പോസ്റ്റ് ചെയ്യുന്നത് *';

  @override
  String get ljNeedWorker => 'എനിക്ക് ഒരു തൊഴിലാളിയെ വേണം';

  @override
  String get ljNeedWork => 'എനിക്ക് ജോലി വേണം';

  @override
  String get ljKindRequired => 'ജോലിയുടെ തരം *';

  @override
  String get ljJobTitleLabel => 'ജോലിയുടെ പേര് *';

  @override
  String get ljTitleHintSeek => 'ഉദാ. ഫുൾ-ടൈം ജോലി തേടുന്ന പരിചയസമ്പന്നനായ ഡ്രൈവർ';

  @override
  String get ljTitleHintHire => 'ഉദാ. സ്വന്തം ബൈക്കുള്ള ഡെലിവറി പാർട്ണർ';

  @override
  String get ljNameLabelSeek => 'നിങ്ങളുടെ പേര് *';

  @override
  String get ljNameLabelHire => 'നിങ്ങളുടെ പേര് അല്ലെങ്കിൽ കടയുടെ പേര് *';

  @override
  String get ljNameHintSeek => 'ഉദാ. രമേശ് കുമാർ';

  @override
  String get ljNameHintHire => 'ഉദാ. ശ്രീ റീട്ടെയിൽ മാർട്ട്';

  @override
  String get ljTiming => 'സമയം';

  @override
  String get ljHowManySeek => 'എത്ര തൊഴിലാളികൾ (നിങ്ങളും നിങ്ങളുടെ ടീമും)?';

  @override
  String get ljHowManyHire => 'എത്ര പേർ വേണം?';

  @override
  String ljUpTo(int n) {
    return '$n വരെ';
  }

  @override
  String get ljStartSeek => 'തുടങ്ങാൻ കഴിയുന്ന തീയതി (നിർബന്ധമില്ല)';

  @override
  String get ljStartHire => 'ജോലി തുടങ്ങുന്ന തീയതി (നിർബന്ധമില്ല)';

  @override
  String get ljClearDate => 'തീയതി മായ്ക്കുക';

  @override
  String get ljUrgentSeek => 'അടിയന്തരം: എനിക്ക് ഉടൻ തുടങ്ങാം';

  @override
  String get ljUrgentHire => 'അടിയന്തരം: ഇന്നോ നാളെയോ ഒരാളെ വേണം';

  @override
  String get ljDescriptionLabel => 'വിവരണം *';

  @override
  String get ljDescHintSeek => 'നിങ്ങളുടെ പരിചയം, ജോലി ചെയ്യാൻ കഴിയുന്ന സ്ഥലങ്ങൾ, എപ്പോൾ ഒഴിവുണ്ട്…';

  @override
  String get ljDescHintHire => 'ജോലി എന്താണ്, സമയം, ശമ്പള ദിവസം, നിങ്ങൾ നൽകുന്നവ (ഭക്ഷണം, താമസം)…';

  @override
  String ljAtLeastChars(int n) {
    return 'കുറഞ്ഞത് $n അക്ഷരങ്ങൾ.';
  }

  @override
  String get ljNoPhoneInDesc => 'ഫോൺ നമ്പറുകൾ ചേർക്കരുത്: Call, WhatsApp ബട്ടണുകൾ വഴി ആളുകൾ സുരക്ഷിതമായി നിങ്ങളെ ബന്ധപ്പെടും.';

  @override
  String get ljPayExpect => 'നിങ്ങൾ പ്രതീക്ഷിക്കുന്ന ശമ്പളം';

  @override
  String get ljPay => 'ശമ്പളം';

  @override
  String get ljUpToOptional => 'വരെ (നിർബന്ധമില്ല)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"ശമ്പളം ചർച്ചയിലൂടെ\" എന്നതിന് രണ്ടും ഒഴിച്ചിടുക.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"ശമ്പളം ചർച്ചയിലൂടെ\" എന്നതിന് രണ്ടും ഒഴിച്ചിടുക, എന്നാൽ ശമ്പളം വ്യക്തമാക്കിയ പോസ്റ്റുകൾക്ക് കൂടുതൽ കോളുകൾ ലഭിക്കും.';
  }

  @override
  String get ljCity => 'നഗരം';

  @override
  String get ljTypeCity => 'നിങ്ങളുടെ നഗരം ടൈപ്പ് ചെയ്യുക';

  @override
  String get ljLocality => 'പ്രദേശം അല്ലെങ്കിൽ ലൊക്കാലിറ്റി';

  @override
  String get ljLocalityHint => 'നിർബന്ധമില്ല, ഉദാ. നിങ്ങളുടെ പ്രദേശം';

  @override
  String get ljPrivacyNote =>
      'ആളുകൾ പ്രദേശം മാത്രം കാണും, നിങ്ങളുടെ കൃത്യമായ വിലാസം ഒരിക്കലും കാണില്ല. സൈൻ ഇൻ ചെയ്ത ഒരാൾ Call ടാപ്പ് ചെയ്യുന്നത് വരെ നിങ്ങളുടെ നമ്പർ മറഞ്ഞിരിക്കും.';

  @override
  String get ljRowPosting => 'പോസ്റ്റിന്റെ തരം';

  @override
  String get ljRowKind => 'ജോലിയുടെ തരം';

  @override
  String get ljRowTitle => 'തലക്കെട്ട്';

  @override
  String get ljRowName => 'പേര്';

  @override
  String get ljRowEmployer => 'തൊഴിലുടമ';

  @override
  String get ljRowPlace => 'സ്ഥലം';

  @override
  String get ljRowDescription => 'വിവരണം';

  @override
  String ljFreePosts(int count, int days) {
    return 'ഓരോ $days ദിവസത്തിലും $count ജോലികൾ സൗജന്യമായി പോസ്റ്റ് ചെയ്യാം.';
  }

  @override
  String get ljAutoPublish => 'മിക്ക പോസ്റ്റുകളും ഉടൻ ലൈവാകും; ചിലത് ആദ്യം പരിശോധിക്കും.';

  @override
  String get ljTeamChecks => 'ഓരോ പോസ്റ്റും ഞങ്ങളുടെ ടീം ആദ്യം പരിശോധിക്കും, സാധാരണയായി 30 മിനിറ്റിനുള്ളിൽ.';

  @override
  String get ljAddMobileFirst => 'ആദ്യം നിങ്ങളുടെ അക്കൗണ്ടിൽ മൊബൈൽ നമ്പർ ചേർക്കുക';

  @override
  String get ljAddMobileBody =>
      'തൊഴിലാളികൾ ഈ നമ്പറിൽ നിങ്ങളെ വിളിക്കും. ഇപ്പോൾ ഫോം പൂരിപ്പിച്ച് ഡ്രാഫ്റ്റ് സേവ് ചെയ്യാം, നമ്പർ ചേർത്ത ശേഷം അയയ്ക്കുക.';

  @override
  String get ljAddNumber => 'നിങ്ങളുടെ നമ്പർ ചേർക്കുക';

  @override
  String get ljDoneDraft => 'ഡ്രാഫ്റ്റായി സേവ് ചെയ്തു';

  @override
  String get ljDoneChangesLive => 'നിങ്ങളുടെ മാറ്റങ്ങൾ ലൈവാണ്';

  @override
  String get ljDoneLive => 'നിങ്ങളുടെ ജോലി ലൈവാണ്';

  @override
  String get ljDoneChangesReview => 'നിങ്ങളുടെ മാറ്റങ്ങൾ പരിശോധനയിലാണ്';

  @override
  String get ljDoneReview => 'ജോലി പരിശോധനയ്ക്ക് അയച്ചു';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" സേവ് ചെയ്തു. തയ്യാറാകുമ്പോൾ എന്റെ പോസ്റ്റുകളിൽ നിന്ന് അയയ്ക്കുക.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" ലൈവാണ്. അടുത്തുള്ള ആളുകൾക്ക് ഇപ്പോൾ നിങ്ങളെ വിളിക്കാനോ WhatsApp ചെയ്യാനോ കഴിയും.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" ചെറിയൊരു പരിശോധനയ്ക്ക് ശേഷം ലൈവാകും, സാധാരണയായി 30 മിനിറ്റിനുള്ളിൽ.';
  }

  @override
  String get ljJustNow => 'ഇപ്പോൾ';

  @override
  String get ljQuickCheck => 'ഞങ്ങളുടെ ടീമിന്റെ ചെറിയ പരിശോധന';

  @override
  String get ljPassed => 'പൂർത്തിയായി';

  @override
  String get ljAfterSend => 'അയച്ച ശേഷം';

  @override
  String get ljAbout30 => 'ഏകദേശം 30 മിനിറ്റ്';

  @override
  String get ljLiveCanCall => 'ലൈവ്: ആളുകൾക്ക് നിങ്ങളെ വിളിക്കാം';

  @override
  String get ljNow => 'ഇപ്പോൾ';

  @override
  String get ljWeWillTell => 'ഞങ്ങൾ അറിയിക്കും';

  @override
  String get ljMyPosts => 'എന്റെ പോസ്റ്റുകൾ';

  @override
  String get ljSeeInReview => 'പരിശോധനയിലുള്ള പോസ്റ്റുകൾ കാണുക';

  @override
  String get ljSeeYourPost => 'നിങ്ങളുടെ പോസ്റ്റ് കാണുക';

  @override
  String get ljPreviewPost => 'നിങ്ങളുടെ പോസ്റ്റിന്റെ പ്രിവ്യൂ കാണുക';

  @override
  String get ljPostAnother => 'മറ്റൊരു ജോലി പോസ്റ്റ് ചെയ്യുക';

  @override
  String get ljEmptyActive => 'ഇപ്പോൾ ലൈവ് പോസ്റ്റുകളില്ല.';

  @override
  String get ljEmptyPending => 'പരിശോധനയ്ക്ക് കാത്തിരിക്കുന്നതൊന്നുമില്ല. ഞങ്ങളുടെ ടീം പരിശോധിക്കുമ്പോൾ പുതിയ പോസ്റ്റുകൾ ഇവിടെ കാണാം.';

  @override
  String get ljEmptyDraft => 'ഡ്രാഫ്റ്റുകളില്ല.';

  @override
  String get ljEmptyClosed => 'ഒഴിവ് നികത്തിയതായി അടയാളപ്പെടുത്തുന്ന പോസ്റ്റുകൾ ഇവിടെ കാണാം.';

  @override
  String get ljEmptyExpired => 'കാലഹരണപ്പെട്ട പോസ്റ്റുകളില്ല.';

  @override
  String get ljEmptyRejected => 'ഒന്നും നിരസിച്ചിട്ടില്ല.';

  @override
  String get ljEmptyRemoved => 'ഒന്നും നീക്കം ചെയ്തിട്ടില്ല.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പോസ്റ്റുകൾ · അടുത്ത് നിങ്ങൾ നിയമിക്കുന്ന തൊഴിലാളികളും സ്റ്റാഫും',
      one: '$count പോസ്റ്റ് · അടുത്ത് നിങ്ങൾ നിയമിക്കുന്ന തൊഴിലാളികളും സ്റ്റാഫും',
      zero: '$count പോസ്റ്റുകൾ · അടുത്ത് നിങ്ങൾ നിയമിക്കുന്ന തൊഴിലാളികളും സ്റ്റാഫും',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'അടുത്ത് നിങ്ങൾ നിയമിക്കുന്ന ദിവസ ജോലിക്കാരും സ്റ്റാഫും';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പോസ്റ്റുകൾ പരിശോധനയിൽ',
      one: '$count പോസ്റ്റ് പരിശോധനയിൽ',
      zero: '$count പോസ്റ്റുകൾ പരിശോധനയിൽ',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'സാധാരണയായി 30 മിനിറ്റിനുള്ളിൽ ലൈവാകും. തൊഴിലാളികളുടെ സുരക്ഷയ്ക്കായി ശമ്പളവും വിവരങ്ങളും ഞങ്ങൾ പരിശോധിക്കുന്നു.';

  @override
  String get ljMyLocalPosts => 'എന്റെ ലോക്കൽ പോസ്റ്റുകൾ';

  @override
  String get ljNothingHere => 'ഇവിടെ ഒന്നുമില്ല';

  @override
  String get ljNotPostedYet => 'നിങ്ങൾ ഇതുവരെ ജോലി പോസ്റ്റ് ചെയ്തിട്ടില്ല';

  @override
  String get ljPickAnotherTab => 'മറ്റൊരു ടാബ് തിരഞ്ഞെടുക്കുക.';

  @override
  String get ljPostFreePitch => 'ലോക്കൽ ജോലി സൗജന്യമായി പോസ്റ്റ് ചെയ്യുക. അടുത്തുള്ള ആളുകൾ നേരിട്ട് വിളിക്കുകയോ WhatsApp ചെയ്യുകയോ ചെയ്യും.';

  @override
  String get ljShowAllPosts => 'എല്ലാ പോസ്റ്റുകളും കാണിക്കുക';

  @override
  String get ljActSubmit => 'പരിശോധനയ്ക്ക് അയയ്ക്കുക';

  @override
  String get ljActSubmitDone => 'അയച്ചു. ചെറിയൊരു പരിശോധനയ്ക്ക് ശേഷം ലൈവാകും.';

  @override
  String get ljActRenew => 'സൗജന്യമായി പുതുക്കുക';

  @override
  String get ljActRenewDone => 'പുതുക്കി.';

  @override
  String get ljActClose => 'ഒഴിവ് നികത്തിയതായി അടയാളപ്പെടുത്തുക';

  @override
  String get ljActCloseDone => 'അടച്ചു. ഒഴിവ് നികത്തിയതായി തൊഴിലാളികൾ കാണും.';

  @override
  String get ljActDeleteDone => 'ഇല്ലാതാക്കി.';

  @override
  String get ljCloseQ => 'ഈ ജോലിയുടെ ഒഴിവ് നികത്തിയതായി അടയാളപ്പെടുത്തണോ?';

  @override
  String get ljCloseBody =>
      'ഇത് തിരയലിൽ കാണിക്കുന്നത് നിർത്തും, ഒഴിവ് നികത്തിയതായി തൊഴിലാളികൾ കാണും. നിങ്ങളുടെ നമ്പർ ഇനി കാണിക്കില്ല. വീണ്ടും ആളെ വേണമെങ്കിൽ പിന്നീട് പുതുക്കാം.';

  @override
  String get ljNotYet => 'ഇപ്പോഴില്ല';

  @override
  String get ljDeleteQ => 'ഈ പോസ്റ്റ് ഇല്ലാതാക്കണോ?';

  @override
  String get ljDeleteBody =>
      'ഇത് തൊഴിലാളികൾക്ക് ഉടൻ നീക്കം ചെയ്യപ്പെടും, തിരികെ കൊണ്ടുവരാനാവില്ല. ഇല്ലാതാക്കിയ പോസ്റ്റും നിങ്ങളുടെ സൗജന്യ പോസ്റ്റുകളിൽ എണ്ണപ്പെടും.';

  @override
  String get ljKeepIt => 'നിലനിർത്തുക';

  @override
  String get ljDeletePost => 'പോസ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String get ljEditToFix => 'ശരിയാക്കാൻ പോസ്റ്റ് എഡിറ്റ് ചെയ്യുക.';

  @override
  String get ljNoCityYet => 'നഗരം ഇതുവരെ ചേർത്തിട്ടില്ല';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago പോസ്റ്റ് ചെയ്തു';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count കോളുകളും WhatsApp-ഉം',
      one: '$count കോൾ അല്ലെങ്കിൽ WhatsApp',
      zero: '$count കോളുകളും WhatsApp-ഉം',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count പേർക്ക് താൽപ്പര്യം';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count സേവുകൾ', one: '$count സേവ്', zero: '$count സേവുകൾ');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'ഇന്ന് കാലഹരണപ്പെടും';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസത്തിനുള്ളിൽ കാലഹരണപ്പെടും',
      one: '$count ദിവസത്തിനുള്ളിൽ കാലഹരണപ്പെടും',
      zero: '$count ദിവസത്തിനുള്ളിൽ കാലഹരണപ്പെടും',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം കൂടി ലൈവായിരിക്കും',
      one: '$count ദിവസം കൂടി ലൈവായിരിക്കും',
      zero: '$count ദിവസം കൂടി ലൈവായിരിക്കും',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'ഞങ്ങളുടെ ടീം നീക്കം ചെയ്തു.';

  @override
  String get ljFixAndSend => 'ശരിയാക്കി വീണ്ടും അയയ്ക്കുക.';

  @override
  String get ljTeamChecksPay => 'ശമ്പളവും വിവരങ്ങളും ഞങ്ങളുടെ ടീം പരിശോധിക്കും, സാധാരണയായി 30 മിനിറ്റിനുള്ളിൽ.';

  @override
  String get ljEdit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'താൽപ്പര്യമുള്ള $count പേരെയും അവരുടെ നമ്പറുകളും കാണുക',
      one: 'താൽപ്പര്യമുള്ള $count ആളെയും അവരുടെ നമ്പറും കാണുക',
      zero: 'താൽപ്പര്യമുള്ള $count പേരെയും അവരുടെ നമ്പറുകളും കാണുക',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link തുറക്കാനായില്ല';
  }

  @override
  String get ljInterestedPeople => 'താൽപ്പര്യമുള്ളവർ';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേർ · ഇതുവരെ $contacts',
      one: '$count ആൾ · ഇതുവരെ $contacts',
      zero: '$count പേർ · ഇതുവരെ $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => '\"എനിക്ക് താൽപ്പര്യമുണ്ട്\" ടാപ്പ് ചെയ്ത് അവർ നമ്പർ പങ്കുവെച്ചതാണ്. ഈ ജോലിയെക്കുറിച്ച് മാത്രം അവരെ വിളിക്കുക.';

  @override
  String get ljNoNumber => 'നമ്പറില്ല';

  @override
  String get ljCall => 'വിളിക്കുക';

  @override
  String get ljNobodyYet => 'ഇതുവരെ ആരുമില്ല';

  @override
  String get ljNobodyActive =>
      'ആരെങ്കിലും \"എനിക്ക് താൽപ്പര്യമുണ്ട്\" ടാപ്പ് ചെയ്യുമ്പോൾ അവരുടെ പേരും നമ്പറും ഇവിടെ കാണാം. കൂടുതൽ ആളുകളിലേക്ക് എത്താൻ നിങ്ങളുടെ പോസ്റ്റ് WhatsApp-ൽ പങ്കുവെക്കുക.';

  @override
  String get ljNobodyNotLive => 'പോസ്റ്റ് ലൈവായ ശേഷം ആളുകൾക്ക് താൽപ്പര്യം അറിയിക്കാം.';

  @override
  String get chatToday => 'ഇന്ന്';

  @override
  String get chatYesterday => 'ഇന്നലെ';

  @override
  String get chatUpdate => 'അപ്‌ഡേറ്റ്';

  @override
  String get chatNoMessages => 'ഇതുവരെ സന്ദേശങ്ങളില്ല';

  @override
  String get chatMessageDeleted => 'ഈ സന്ദേശം ഇല്ലാതാക്കി';

  @override
  String get chatOffer => 'ഓഫർ';

  @override
  String get chatPhoto => 'ഫോട്ടോ';

  @override
  String get chatFile => 'ഫയൽ';

  @override
  String chatPreviewMine(String text) {
    return 'നിങ്ങൾ: $text';
  }

  @override
  String get chatMute8h => '8 മണിക്കൂർ മ്യൂട്ട് ചെയ്യുക';

  @override
  String get chatMuteWeek => 'ഒരാഴ്ച മ്യൂട്ട് ചെയ്യുക';

  @override
  String get chatMuteForever => 'ഞാൻ വീണ്ടും ഓണാക്കുന്നത് വരെ മ്യൂട്ട് ചെയ്യുക';

  @override
  String get chatFilesOpenFailed => 'നിങ്ങളുടെ ഫയലുകൾ തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String chatFileTypes(String types) {
    return '$types ഫയലുകൾ അയയ്ക്കാം.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'ഫയലുകൾ പരമാവധി $mb MB ആകാം.';
  }

  @override
  String get chatFileEmpty => 'ഫയൽ ശൂന്യമാണ്.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount സ്വീകരിക്കണോ?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name-നെ ഉടൻ അറിയിക്കും. സുരക്ഷിതമായ സ്ഥലത്ത് കണ്ടുമുട്ടുക, പണം നൽകുന്നതിനോ സാധനം കൈമാറുന്നതിനോ മുമ്പ് എല്ലാം പരിശോധിക്കുക.';
  }

  @override
  String get chatAcceptOffer => 'ഓഫർ സ്വീകരിക്കുക';

  @override
  String get chatDeclineQ => 'ഈ ഓഫർ നിരസിക്കണോ?';

  @override
  String chatDeclineBody(String name) {
    return 'ഓഫറുകൾ ബാക്കിയുള്ളിടത്തോളം $name-ന് പുതിയ ഓഫർ അയയ്ക്കാം.';
  }

  @override
  String get chatDecline => 'നിരസിക്കുക';

  @override
  String get chatWithdrawQ => 'നിങ്ങളുടെ ഓഫർ പിൻവലിക്കണോ?';

  @override
  String get chatWithdrawBody => 'ഓഫറുകൾ ബാക്കിയുള്ളിടത്തോളം പിന്നീട് പുതിയ ഓഫർ നൽകാം.';

  @override
  String get chatWithdraw => 'പിൻവലിക്കുക';

  @override
  String get chatUnmute => 'അൺമ്യൂട്ട് ചെയ്യുക';

  @override
  String get chatArchive => 'ചാറ്റ് ആർക്കൈവ് ചെയ്യുക';

  @override
  String get chatUnarchive => 'ഇൻബോക്സിലേക്ക് തിരികെ നീക്കുക';

  @override
  String chatReportWho(String name) {
    return '$name-നെ റിപ്പോർട്ട് ചെയ്യുക';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name-നെ അൺബ്ലോക്ക് ചെയ്യുക';
  }

  @override
  String chatBlockWho(String name) {
    return '$name-നെ ബ്ലോക്ക് ചെയ്യുക';
  }

  @override
  String get chatReportThanks => 'നന്ദി. റിപ്പോർട്ട് ചെയ്ത ചാറ്റുകൾ ഞങ്ങളുടെ ടീം വായിച്ച് നിയമം ലംഘിക്കുന്നവരെ ബ്ലോക്ക് ചെയ്യും.';

  @override
  String chatBlockQ(String name) {
    return '$name-നെ ബ്ലോക്ക് ചെയ്യണോ?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name-ന് ഒരു ചാറ്റിലും നിങ്ങൾക്ക് സന്ദേശമോ ഓഫറോ അയയ്ക്കാനാവില്ല. അവരെ ഇത് അറിയിക്കില്ല. പിന്നീട് ഇവിടെ നിന്ന് അൺബ്ലോക്ക് ചെയ്യാം.';
  }

  @override
  String get chatBlock => 'ബ്ലോക്ക് ചെയ്യുക';

  @override
  String get chatLoadingChat => 'ചാറ്റ് ലോഡ് ചെയ്യുന്നു';

  @override
  String get chatUnavailable => 'ഈ ചാറ്റ് ലഭ്യമല്ല';

  @override
  String get chatUnavailableBody => 'ഇത് നീക്കം ചെയ്തിരിക്കാം, അല്ലെങ്കിൽ ഇത് നിങ്ങളുടേതല്ല.';

  @override
  String get chatPhoneVerified => 'ഫോൺ സ്ഥിരീകരിച്ചു';

  @override
  String chatMemberSince(int year) {
    return '$year മുതൽ അംഗം';
  }

  @override
  String get chatMuted => 'മ്യൂട്ട് ചെയ്തു';

  @override
  String get chatArchived => 'ആർക്കൈവ് ചെയ്തു';

  @override
  String get chatOptions => 'ചാറ്റ് ഓപ്ഷനുകൾ';

  @override
  String get chatDismiss => 'ഒഴിവാക്കുക';

  @override
  String get chatBackToChats => 'ചാറ്റുകളിലേക്ക് മടങ്ങുക';

  @override
  String get chatShowOlder => 'പഴയ സന്ദേശങ്ങൾ കാണിക്കുക';

  @override
  String get chatSafetyTip =>
      'സുരക്ഷിതരായിരിക്കുക: പൊതുസ്ഥലത്ത് കണ്ടുമുട്ടുക, ആദ്യം സാധനം പരിശോധിക്കുക, ഒരിക്കലും OTP പങ്കുവെക്കുകയോ മുൻകൂറായി ടോക്കൺ തുക നൽകുകയോ ചെയ്യരുത്.';

  @override
  String chatSayHi(String name) {
    return '$name-ന് ഹായ് പറയുക. വില, അവസ്ഥ, കാണാൻ പറ്റിയ സമയം എന്നിവയെക്കുറിച്ച് ചോദിക്കുക.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'ഈ $type $status ആണ്. ചാറ്റ് തുടരാം; ഓഫറുകൾ അവസാനിച്ചു.';
  }

  @override
  String get chatQuickReplies => 'പെട്ടെന്നുള്ള മറുപടികൾ';

  @override
  String get chatCaptionHint => 'താഴെ ഒരു ക്യാപ്ഷൻ ചേർക്കുക, അല്ലെങ്കിൽ നേരിട്ട് അയയ്ക്കുക.';

  @override
  String get chatRemoveAttachment => 'അറ്റാച്ച്മെന്റ് നീക്കം ചെയ്യുക';

  @override
  String get chatAttach => 'ഫോട്ടോ അല്ലെങ്കിൽ ഫയൽ ചേർക്കുക';

  @override
  String get chatAddCaption => 'ക്യാപ്ഷൻ ചേർക്കുക';

  @override
  String get chatTypeMessage => 'സന്ദേശം ടൈപ്പ് ചെയ്യുക';

  @override
  String get chatSend => 'അയയ്ക്കുക';

  @override
  String chatYouBlocked(String name) {
    return 'നിങ്ങൾ $name-നെ ബ്ലോക്ക് ചെയ്തു. വീണ്ടും സന്ദേശങ്ങളും ഓഫറുകളും അയയ്ക്കാൻ അൺബ്ലോക്ക് ചെയ്യുക.';
  }

  @override
  String chatLocked(String name) {
    return 'ഇപ്പോൾ ഈ ചാറ്റിൽ സന്ദേശം അയയ്ക്കാനാവില്ല. $name നിങ്ങളെ ബ്ലോക്ക് ചെയ്തിരിക്കാം, അല്ലെങ്കിൽ അക്കൗണ്ട് അവസാനിപ്പിച്ചിരിക്കാം, അല്ലെങ്കിൽ നിങ്ങളുടെ സന്ദേശമയയ്ക്കൽ താൽക്കാലികമായി നിർത്തിയിരിക്കാം. ഇത് തെറ്റാണെന്ന് തോന്നിയാൽ സപ്പോർട്ടിനെ ബന്ധപ്പെടുക.';
  }

  @override
  String get chatUnblock => 'അൺബ്ലോക്ക് ചെയ്യുക';

  @override
  String get chatMakeOfferShort => 'ഓഫർ നൽകുക';

  @override
  String get chatPriceAgreed => 'വില ഉറപ്പിച്ചു';

  @override
  String get chatLoginTitle => 'നിങ്ങളുടെ ചാറ്റുകൾ കാണാൻ ലോഗിൻ ചെയ്യുക';

  @override
  String get chatLoginBody => 'നമ്പർ പങ്കുവെക്കാതെ വിൽക്കുന്നവർ, വാങ്ങുന്നവർ, പോസ്റ്റ് ചെയ്യുന്നവർ എന്നിവരുമായി ചാറ്റ് ചെയ്യുക.';

  @override
  String get chatLoginOrSignUp => 'ലോഗിൻ അല്ലെങ്കിൽ സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String get chatLoadingChats => 'ചാറ്റുകൾ ലോഡ് ചെയ്യുന്നു';

  @override
  String get chatNoMatches => 'ഒന്നും കണ്ടെത്തിയില്ല';

  @override
  String get chatNoChats => 'ഇവിടെ ചാറ്റുകളില്ല';

  @override
  String get chatNoMatchesBody => 'നിങ്ങളുടെ തിരയലുമായി യോജിക്കുന്ന ചാറ്റുകളില്ല. ഒരു പേരോ പരസ്യത്തിന്റെ തലക്കെട്ടോ നോക്കുക.';

  @override
  String get chatNoChatsBody => 'തുടങ്ങാൻ ഏതെങ്കിലും പരസ്യത്തിലോ ലോക്കൽ ജോലിയിലോ \"ചാറ്റ്\" ടാപ്പ് ചെയ്യുക. നിങ്ങളുടെ നമ്പർ സ്വകാര്യമായിരിക്കും.';

  @override
  String chatNothingUnder(String filter) {
    return '$filter എന്നതിൽ ഇപ്പോൾ ഒന്നുമില്ല.';
  }

  @override
  String get chatBrowseAds => 'പരസ്യങ്ങൾ കാണുക';

  @override
  String get chatSearchHint => 'പേര് അല്ലെങ്കിൽ പരസ്യം വഴി തിരയുക';

  @override
  String get chatFilterShow => 'കാണിക്കുക';

  @override
  String get chatFilterAbout => 'വിഷയം';

  @override
  String get chatEverything => 'എല്ലാം';

  @override
  String chatUnreadCount(String count) {
    return 'വായിക്കാത്തത് $count';
  }

  @override
  String get chatBlocked => 'ബ്ലോക്ക് ചെയ്തു';

  @override
  String get chatOfferWaiting => 'ഒരു ഓഫർ കാത്തിരിക്കുന്നു';

  @override
  String get chatSignInEnded => 'നിങ്ങളുടെ സൈൻ ഇൻ അവസാനിച്ചു. ചാറ്റ് തുടരാൻ വീണ്ടും ലോഗിൻ ചെയ്യുക.';

  @override
  String get chatNoLongerAvailable => 'ഇത് ഇനി ലഭ്യമല്ല. പുതിയത് കാണാൻ താഴേക്ക് വലിക്കുക.';

  @override
  String chatRiskWarning(String flags) {
    return 'ശ്രദ്ധിക്കുക: ഈ സന്ദേശത്തിൽ $flags ഉണ്ട്. ചാറ്റ് ഇവിടെത്തന്നെ തുടരുക, ഒരിക്കലും മുൻകൂറായി പണം നൽകരുത്, OTP പങ്കുവെക്കരുത്.';
  }

  @override
  String get chatAnd => ' ഒപ്പം ';

  @override
  String get chatNotSent => 'അയച്ചില്ല · വീണ്ടും ശ്രമിക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get chatEdited => 'എഡിറ്റ് ചെയ്തു · ';

  @override
  String get chatSending => 'അയയ്ക്കുന്നു';

  @override
  String get chatRead => 'വായിച്ചു';

  @override
  String get chatSent => 'അയച്ചു';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'നിങ്ങളുടെ ഓഫർ: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name-ന്റെ ഓഫർ: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'നിങ്ങളുടെ കൗണ്ടർ ഓഫർ';

  @override
  String chatCounterFrom(String name) {
    return '$name-ന്റെ കൗണ്ടർ ഓഫർ';
  }

  @override
  String get chatOfferFromYou => 'നിങ്ങളുടെ ഓഫർ';

  @override
  String chatOfferFrom(String name) {
    return '$name-ന്റെ ഓഫർ';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time വരെ തുറന്നിരിക്കും';
  }

  @override
  String chatPhotoSem(String name) {
    return 'ഫോട്ടോ $name';
  }

  @override
  String get chatSavePhoto => 'ഫോട്ടോ സേവ് ചെയ്യുക';

  @override
  String get chatPhotoFailed => 'ഫോട്ടോ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String chatSavedFile(String name) {
    return '$name സേവ് ചെയ്തു';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name ഡൗൺലോഡ് ചെയ്യുക, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min-നും $max-നും ഇടയിൽ.';
  }

  @override
  String get chatEnterAmount => 'ഒരു തുക നൽകുക.';

  @override
  String get chatCounterTitle => 'കൗണ്ടർ ഓഫർ അയയ്ക്കുക';

  @override
  String get chatMakeOfferTitle => 'ഓഫർ നൽകുക';

  @override
  String chatTheyOffered(String amount) {
    return 'അവർ $amount ഓഫർ ചെയ്തു. നിങ്ങൾ എത്രയ്ക്ക് സമ്മതിക്കും?';
  }

  @override
  String get chatOfferIntro => 'വിൽപ്പനക്കാരന് ഇത് സ്വീകരിക്കാം, നിരസിക്കാം അല്ലെങ്കിൽ കൗണ്ടർ ഓഫർ നൽകാം.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'നിങ്ങളുടെ ഓഫർ ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഈ ചാറ്റിൽ $count ഓഫറുകൾ ബാക്കിയുണ്ട്.',
      one: 'ഈ ചാറ്റിലെ നിങ്ങളുടെ അവസാന ഓഫറാണിത്.',
      zero: 'ഈ ചാറ്റിൽ ഇനി ഓഫറുകൾ ബാക്കിയില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'കൗണ്ടർ ഓഫർ അയയ്ക്കുക';

  @override
  String get chatSendOffer => 'ഓഫർ അയയ്ക്കുക';

  @override
  String get chatPickReason => 'ഒരു കാരണം തിരഞ്ഞെടുക്കുക.';

  @override
  String get chatTellWrong => 'എന്താണ് പ്രശ്നം എന്ന് പറയൂ.';

  @override
  String get chatReportTitle => 'ഈ ചാറ്റ് റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String chatReportIntro(String name) {
    return 'ആരാണ് റിപ്പോർട്ട് ചെയ്തതെന്ന് $name-നെ അറിയിക്കില്ല. റിപ്പോർട്ട് ചെയ്ത ചാറ്റുകൾ ഞങ്ങളുടെ ടീം വായിക്കും.';
  }

  @override
  String get chatWhatWrong => 'എന്താണ് പ്രശ്നം?';

  @override
  String get chatAnythingElse => 'മറ്റെന്തെങ്കിലും (നിർബന്ധമില്ല)';

  @override
  String get chatSendReport => 'റിപ്പോർട്ട് അയയ്ക്കുക';

  @override
  String get authShowPassword => 'പാസ്‌വേഡ് കാണിക്കുക';

  @override
  String get authHidePassword => 'പാസ്‌വേഡ് മറയ്ക്കുക';

  @override
  String get authCheckMessages => 'നിങ്ങളുടെ മെസേജുകൾ നോക്കൂ';

  @override
  String get authResetOnWay => 'അക്കൗണ്ട് ഉണ്ടെങ്കിൽ, റീസെറ്റ് ലിങ്ക് അയയ്ക്കുന്നുണ്ട്.';

  @override
  String get authOpenResetLink => 'ലിങ്ക് തുറന്ന് പുതിയ പാസ്‌വേഡ് സെറ്റ് ചെയ്യുക, എന്നിട്ട് ഇവിടെ ലോഗിൻ ചെയ്യുക.';

  @override
  String get authBackToLogin => 'ലോഗിനിലേക്ക് മടങ്ങുക';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds സെക്കൻഡിൽ വീണ്ടും അയയ്ക്കാം';
  }

  @override
  String get authSendAgain => 'വീണ്ടും അയയ്ക്കുക';

  @override
  String get authForgotTitle => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get authForgotBody => 'നിങ്ങളുടെ ഇമെയിലോ മൊബൈൽ നമ്പറോ നൽകുക, ഞങ്ങൾ റീസെറ്റ് ലിങ്ക് അയയ്ക്കാം.';

  @override
  String get authForgotBodyEmail => 'നിങ്ങളുടെ ഇമെയിൽ നൽകുക, ഞങ്ങൾ റീസെറ്റ് ലിങ്ക് അയയ്ക്കാം.';

  @override
  String get authIdentifierLabel => 'ഇമെയിൽ അല്ലെങ്കിൽ മൊബൈൽ നമ്പർ';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com അല്ലെങ്കിൽ $phone';
  }

  @override
  String get authSendResetLink => 'റീസെറ്റ് ലിങ്ക് അയയ്ക്കുക';

  @override
  String get authRestored => 'വീണ്ടും സ്വാഗതം. നിങ്ങളുടെ അക്കൗണ്ട് വീണ്ടും സജീവമാണ്. ഡിലീറ്റ് ചെയ്യൽ റദ്ദാക്കി.';

  @override
  String get authWelcomeBack => 'വീണ്ടും സ്വാഗതം';

  @override
  String get authLoginPitch =>
      'ജോലിക്ക് അപേക്ഷിക്കാനും സ്റ്റാഫിനെ നിയമിക്കാനും വാങ്ങുന്നവരുമായി ചാറ്റ് ചെയ്യാനും സൗജന്യ പരസ്യം നൽകാനും ലോഗിൻ ചെയ്യുക.';

  @override
  String get authSignInToContinue => 'തുടരാൻ സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get authForgotLink => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get authLoggingIn => 'ലോഗിൻ ചെയ്യുന്നു';

  @override
  String get authLoginWithOtp => 'പകരം OTP ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക';

  @override
  String get authNewHere => 'ആദ്യമായാണോ?';

  @override
  String get authCreateFreeAccount => 'സൗജന്യ അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get authCodeTitle => 'കോഡ് ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക';

  @override
  String authCodeBodyEmail(int digits) {
    return 'നിങ്ങളുടെ ഇമെയിലിലേക്ക് $digits അക്ക കോഡ് അയയ്ക്കും. പാസ്‌വേഡ് വേണ്ട.';
  }

  @override
  String authCodeBody(int digits) {
    return 'നിങ്ങളുടെ ഇമെയിലിലേക്കോ മൊബൈൽ നമ്പറിലേക്കോ $digits അക്ക കോഡ് അയയ്ക്കും. പാസ്‌വേഡ് വേണ്ട.';
  }

  @override
  String get authSendCode => 'കോഡ് അയയ്ക്കുക';

  @override
  String get authLoginWithPassword => 'പകരം പാസ്‌വേഡ് ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക';

  @override
  String get authEnterCode => 'കോഡ് നൽകുക';

  @override
  String authCodeSentTo(int digits, String to) {
    return '$to-ലേക്ക് $digits അക്ക കോഡ് അയച്ചിട്ടുണ്ട്.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'നിങ്ങൾക്ക് $digits അക്ക കോഡ് അയച്ചിട്ടുണ്ട്.';
  }

  @override
  String get authCode => 'കോഡ്';

  @override
  String get authVerifyLogin => 'സ്ഥിരീകരിച്ച് ലോഗിൻ ചെയ്യുക';

  @override
  String get authChecking => 'പരിശോധിക്കുന്നു';

  @override
  String authResendIn(int seconds) {
    return '$seconds സെക്കൻഡിൽ വീണ്ടും അയയ്ക്കാം';
  }

  @override
  String get authResendCode => 'കോഡ് വീണ്ടും അയയ്ക്കുക';

  @override
  String get authUseDifferent => 'മറ്റൊരു ഇമെയിലോ നമ്പറോ ഉപയോഗിക്കുക';

  @override
  String get authPhoneVerified => 'മൊബൈൽ നമ്പർ സ്ഥിരീകരിച്ചു';

  @override
  String get authEmailVerified => 'ഇമെയിൽ സ്ഥിരീകരിച്ചു';

  @override
  String get authVerifyContinue => 'സ്ഥിരീകരിച്ച് തുടരുക';

  @override
  String get authSendNewCode => 'പുതിയ കോഡ് അയയ്ക്കുക';

  @override
  String get authDoLater => 'ഇത് പിന്നീട് ചെയ്യാം';

  @override
  String get authSignupPaused => 'സൈൻ അപ്പ് തൽക്കാലം നിർത്തിവെച്ചിരിക്കുന്നു';

  @override
  String get authSignupPausedBody => 'ഇപ്പോൾ പുതിയ അക്കൗണ്ടുകൾ ഉണ്ടാക്കാനാവില്ല. ദയവായി പിന്നീട് ശ്രമിക്കൂ.';

  @override
  String get authSignupTitle => 'നിങ്ങളുടെ സൗജന്യ അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get authSignupBody => 'ആദ്യം എന്താണ് ചെയ്യേണ്ടത്? ബാക്കിയെല്ലാം ഇതേ അക്കൗണ്ടിൽ ചെയ്യാം.';

  @override
  String get authHaveAccount => 'ഇതിനകം അക്കൗണ്ട് ഉണ്ടോ?';

  @override
  String get authFewDetails => 'കുറച്ച് വിവരങ്ങൾ';

  @override
  String authSigningUpAs(String type) {
    return '$type ആയി സൈൻ അപ്പ് ചെയ്യുന്നു.';
  }

  @override
  String get authYourName => 'നിങ്ങളുടെ പേര്';

  @override
  String get authMobileNumber => 'മൊബൈൽ നമ്പർ';

  @override
  String get authEmail => 'ഇമെയിൽ';

  @override
  String get authCreatingAccount => 'അക്കൗണ്ട് ഉണ്ടാക്കുന്നു';

  @override
  String authStepOf(int step, int total) {
    return 'ഘട്ടം $step/$total';
  }

  @override
  String get onbSkip => 'ഒഴിവാക്കുക';

  @override
  String get onbGoHome => 'എന്റെ ഹോമിലേക്ക് പോകുക';

  @override
  String get onbNext => 'അടുത്തത്';

  @override
  String get onbGetStarted => 'തുടങ്ങുക';

  @override
  String get onbJobsTitle => 'നിങ്ങളുടെ അടുത്തുള്ള ജോലികൾ, ഇന്നുതന്നെ';

  @override
  String get onbJobsBody => 'നിങ്ങളുടെ നഗരത്തിലെ ഫുൾ-ടൈം, പാർട്ട്-ടൈം ജോലികൾ. ഒറ്റ ടാപ്പിൽ അപേക്ഷിക്കൂ, തൊഴിലുടമയുമായി ചാറ്റ് ചെയ്യൂ.';

  @override
  String get onbLocalTitle => 'ദിവസേനയുള്ള ജോലി, വീടിനടുത്ത്';

  @override
  String get onbLocalBody => 'പാചകക്കാരൻ, ഡ്രൈവർ, ഇലക്ട്രീഷ്യൻ, ഹെൽപ്പർ: മിനിറ്റുകൾക്കുള്ളിൽ ലോക്കൽ ജോലിയോ ജോലിക്കാരനെയോ കണ്ടെത്തൂ.';

  @override
  String get onbSellTitle => 'അടുത്ത് വാങ്ങൂ, വിൽക്കൂ';

  @override
  String get onbSellBody => 'ആവശ്യമില്ലാത്തവ വിൽക്കൂ, നിങ്ങളുടെ പ്രദേശത്തെ ആളുകളിൽ നിന്ന് നല്ല ഡീലുകൾ കണ്ടെത്തൂ.';

  @override
  String get onbSafeTitle => 'സുരക്ഷിതം, രസകരവും';

  @override
  String get onbSafeBody => 'വെരിഫൈഡ് ബാഡ്ജ് നോക്കൂ, ആപ്പിനുള്ളിൽ തന്നെ ചാറ്റ് ചെയ്യൂ, ഗെയിമുകൾ കളിച്ച് പ്രീമിയത്തിനായി കോയിൻ നേടൂ.';

  @override
  String get onbWhereTitle => 'നിങ്ങൾ എവിടെയാണ്?';

  @override
  String get onbWhereBody => 'നിങ്ങളുടെ അടുത്തുള്ള പരസ്യങ്ങളും ജോലികളും ആദ്യം കാണിക്കും. ഇത് എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';

  @override
  String get onbSearchCity => 'നിങ്ങളുടെ നഗരം തിരയുക';

  @override
  String onbNoCity(String query) {
    return '\"$query\" എന്നതിന് ഒരു നഗരവും കണ്ടെത്തിയില്ല.';
  }

  @override
  String get accMobileSaved => 'മൊബൈൽ നമ്പർ സേവ് ചെയ്തു';

  @override
  String get accEmailSaved => 'ഇമെയിൽ സേവ് ചെയ്തു';

  @override
  String get accContactIntro => 'വാങ്ങുന്നവരും തൊഴിലുടമകളും ജോലിക്കാരും നിങ്ങളുടെ നമ്പറിൽ ബന്ധപ്പെടും. ഏതെങ്കിലും ഒന്ന് ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യാം.';

  @override
  String get accMobileSavedBody => 'ഇത് സ്ഥിരീകരിച്ചു, ഇപ്പോൾ നിങ്ങളുടെ അക്കൗണ്ടിലുണ്ട്.';

  @override
  String get accEmailSavedBody => 'ഇത് സ്ഥിരീകരിച്ചു, ഇപ്പോൾ നിങ്ങളുടെ അക്കൗണ്ടിലുണ്ട്. അടുത്ത തവണ ഇതുപയോഗിച്ച് ലോഗിൻ ചെയ്യാം.';

  @override
  String get accMobileNumber => 'മൊബൈൽ നമ്പർ';

  @override
  String get accEmail => 'ഇമെയിൽ';

  @override
  String get accNotAddedYet => 'ഇതുവരെ ചേർത്തിട്ടില്ല';

  @override
  String accContactVerified(String value) {
    return '$value · സ്ഥിരീകരിച്ചു';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · സ്ഥിരീകരിച്ചിട്ടില്ല';
  }

  @override
  String get accChange => 'മാറ്റുക';

  @override
  String get accAddNumber => 'നമ്പർ ചേർക്കുക';

  @override
  String get accAddEmail => 'ഇമെയിൽ ചേർക്കുക';

  @override
  String get accNewMobileNumber => 'പുതിയ മൊബൈൽ നമ്പർ';

  @override
  String get accNewEmail => 'പുതിയ ഇമെയിൽ';

  @override
  String accCodeNoteNumber(int n) {
    return 'ഇതിലേക്ക് $n അക്ക കോഡ് അയയ്ക്കും. കോഡ് നൽകുന്നതുവരെ നിലവിലെ നമ്പർ തന്നെ തുടരും.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'ഇതിലേക്ക് $n അക്ക കോഡ് അയയ്ക്കും. കോഡ് നൽകുന്നതുവരെ നിലവിലെ ഇമെയിൽ തന്നെ തുടരും.';
  }

  @override
  String get accSendCode => 'കോഡ് അയയ്ക്കുക';

  @override
  String get accSending => 'അയയ്ക്കുന്നു';

  @override
  String get accCheckNewNumber => 'നിങ്ങളുടെ പുതിയ നമ്പർ നോക്കൂ';

  @override
  String get accCheckNewEmail => 'നിങ്ങളുടെ പുതിയ ഇമെയിൽ നോക്കൂ';

  @override
  String accCodeSentTo(int n, String target) {
    return '$target-ലേക്ക് $n അക്ക കോഡ് അയച്ചിട്ടുണ്ട്.';
  }

  @override
  String get accCode => 'കോഡ്';

  @override
  String get accVerifyAndSave => 'സ്ഥിരീകരിച്ച് സേവ് ചെയ്യുക';

  @override
  String get accChecking => 'പരിശോധിക്കുന്നു';

  @override
  String get accUseDifferentNumber => 'മറ്റൊരു നമ്പർ ഉപയോഗിക്കുക';

  @override
  String get accUseDifferentEmail => 'മറ്റൊരു ഇമെയിൽ ഉപയോഗിക്കുക';

  @override
  String accResendIn(int seconds) {
    return '$seconds സെക്കൻഡിൽ വീണ്ടും അയയ്ക്കാം';
  }

  @override
  String get accSendNewCode => 'പുതിയ കോഡ് അയയ്ക്കുക';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'സ്ഥിരീകരിക്കാൻ $word എന്ന് ടൈപ്പ് ചെയ്യുക.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'സ്ഥിരീകരിക്കാൻ $word എന്ന് ടൈപ്പ് ചെയ്യുക';
  }

  @override
  String get accDeleteForGoodQ => 'നിങ്ങളുടെ അക്കൗണ്ട് എന്നെന്നേക്കുമായി ഡിലീറ്റ് ചെയ്യണോ?';

  @override
  String get accDeleteForGood => 'നിങ്ങളുടെ അക്കൗണ്ട് എന്നെന്നേക്കുമായി ഡിലീറ്റ് ചെയ്യുക';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ദിവസത്തിനുള്ളിൽ',
      one: '$days ദിവസത്തിനുള്ളിൽ',
      zero: '$days ദിവസത്തിനുള്ളിൽ',
    );
    return 'എല്ലാ ഡിവൈസുകളിൽ നിന്നും നിങ്ങൾ ലോഗ് ഔട്ട് ആകും. റദ്ദാക്കാൻ $_temp0 ലോഗിൻ ചെയ്യുക. അതിനുശേഷം ഇത് തിരിച്ചെടുക്കാനാവില്ല.';
  }

  @override
  String get accDeleteMyAccount => 'എന്റെ അക്കൗണ്ട് ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get accDeleteScheduled => 'നിങ്ങളുടെ അക്കൗണ്ട് ഡിലീറ്റ് ചെയ്യാൻ ഷെഡ്യൂൾ ചെയ്തിരിക്കുന്നു';

  @override
  String accDeleteScheduledBody(String when) {
    return 'എല്ലായിടത്തുനിന്നും നിങ്ങൾ ലോഗ് ഔട്ട് ആയി, നിങ്ങളുടെ പ്രൊഫൈലും പോസ്റ്റുകളും മറച്ചു. മനസ്സ് മാറിയോ? $when-ന് മുമ്പ് ലോഗിൻ ചെയ്താൽ ഇത് റദ്ദാകും.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'തിരിച്ചെടുക്കാനുള്ള അവസാന ദിവസം';

  @override
  String get accGoToHomePage => 'ഹോം പേജിലേക്ക് പോകുക';

  @override
  String get accDeleteReadWhat => 'എന്താണ് ഡിലീറ്റ് ആകുന്നതെന്നും എന്താണ് സൂക്ഷിക്കുന്നതെന്നും വായിക്കുക';

  @override
  String get accDeleteBullet1 =>
      'നിങ്ങളുടെ പ്രൊഫൈൽ, പരസ്യങ്ങൾ, ലോക്കൽ ജോലി പോസ്റ്റുകൾ എന്നിവ ഉടൻ മറയ്ക്കും, എല്ലാ ഡിവൈസുകളിൽ നിന്നും നിങ്ങൾ ലോഗ് ഔട്ട് ആകും.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ദിവസത്തിനുള്ളിൽ',
      one: '$days ദിവസത്തിനുള്ളിൽ',
      zero: '$days ദിവസത്തിനുള്ളിൽ',
    );
    return 'റദ്ദാക്കാൻ $_temp0 ലോഗിൻ ചെയ്യുക. അതിനുശേഷം ഇത് തിരിച്ചെടുക്കാനാവില്ല.';
  }

  @override
  String get accDeleteBullet3 => 'പെയ്ഡ് പ്ലാനുകളുടെ പണം തിരികെ നൽകില്ല.';

  @override
  String get accYourPassword => 'നിങ്ങളുടെ പാസ്‌വേഡ്';

  @override
  String get accPasswordAgainEmpty => 'പുതിയ പാസ്‌വേഡ് വീണ്ടും ടൈപ്പ് ചെയ്യുക.';

  @override
  String get accPasswordMismatch => 'പാസ്‌വേഡുകൾ ഒന്നല്ല.';

  @override
  String get accCurrentPasswordEmpty => 'നിലവിലെ പാസ്‌വേഡ് നൽകുക.';

  @override
  String get accCurrentPasswordWrong => 'അത് നിങ്ങളുടെ നിലവിലെ പാസ്‌വേഡ് അല്ല.';

  @override
  String get accSetPassword => 'പാസ്‌വേഡ് സെറ്റ് ചെയ്യുക';

  @override
  String get accChangePassword => 'പാസ്‌വേഡ് മാറ്റുക';

  @override
  String accPasswordLastChanged(String ago) {
    return 'അവസാനം മാറ്റിയത് $ago.';
  }

  @override
  String get accPasswordIntroChange => 'മറ്റെവിടെയും ഉപയോഗിക്കാത്ത പാസ്‌വേഡ് ഉപയോഗിക്കുക. മറ്റ് ഡിവൈസുകളിൽ നിന്ന് ലോഗ് ഔട്ട് ആകും.';

  @override
  String get accPasswordIntroSet => 'നിങ്ങളുടെ ഇമെയിലോ നമ്പറോ ഈ പാസ്‌വേഡും ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക.';

  @override
  String get accCurrentPassword => 'നിലവിലെ പാസ്‌വേഡ്';

  @override
  String get accNewPassword => 'പുതിയ പാസ്‌വേഡ്';

  @override
  String get accPasswordMustDiffer => 'പുതിയ പാസ്‌വേഡ് നിലവിലുള്ളതിൽ നിന്ന് വ്യത്യസ്തമായിരിക്കണം.';

  @override
  String get accTypeItAgain => 'വീണ്ടും ടൈപ്പ് ചെയ്യുക';

  @override
  String get accForgotCurrentPassword => 'നിലവിലെ പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get accUpdatePassword => 'പാസ്‌വേഡ് അപ്‌ഡേറ്റ് ചെയ്യുക';

  @override
  String get accSetPasswordButton => 'പാസ്‌വേഡ് സെറ്റ് ചെയ്യുക';

  @override
  String get accStrongPasswordHas => 'ശക്തമായ പാസ്‌വേഡിൽ ഉണ്ടാകേണ്ടത്';

  @override
  String accRuleMinChars(int min) {
    return 'കുറഞ്ഞത് $min അക്ഷരങ്ങൾ';
  }

  @override
  String get accRuleNumber => 'ഒരു അക്കം';

  @override
  String get accRuleSymbol => 'ഒരു ചിഹ്നം, ഉദാ. ! അല്ലെങ്കിൽ -';

  @override
  String get accPasswordTip => 'ഒരു അക്കത്തോടൊപ്പം ക്രമമില്ലാത്ത മൂന്ന് വാക്കുകൾ, ഉദാ. mango-river-42, ശക്തവും ഓർക്കാൻ എളുപ്പവുമാണ്.';

  @override
  String get accPasswordChanged => 'പാസ്‌വേഡ് മാറ്റി';

  @override
  String get accPasswordChangedBody => 'അടുത്ത തവണ ലോഗിൻ ചെയ്യുമ്പോൾ പുതിയ പാസ്‌വേഡ് ഉപയോഗിക്കുക.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'മറ്റ് $count ഡിവൈസുകളിൽ നിന്ന്',
      one: 'മറ്റ് $count ഡിവൈസിൽ നിന്ന്',
      zero: 'മറ്റ് $count ഡിവൈസുകളിൽ നിന്ന്',
    );
    return '$_temp0 നിങ്ങളെ ലോഗ് ഔട്ട് ചെയ്തു.';
  }

  @override
  String get accSeeWhereLoggedIn => 'എവിടെയൊക്കെ ലോഗിൻ ചെയ്തിട്ടുണ്ടെന്ന് കാണുക';

  @override
  String accRuleDone(String label) {
    return '$label: ശരി';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: ഇതുവരെ ഇല്ല';
  }

  @override
  String get accPrivacyHelpShowPhone => 'ഓഫ്: വാങ്ങുന്നവർക്ക് ചാറ്റിലൂടെ മാത്രം ബന്ധപ്പെടാം';

  @override
  String get accPrivacyHelpShowOnline => 'മറ്റുള്ളവർക്ക് ചാറ്റിൽ \"ഓൺലൈൻ\" എന്ന് കാണാം';

  @override
  String get accPrivacyHelpPersonalisedAds => 'എന്റെ പ്രവർത്തനം അനുസരിച്ച് പ്രസക്തമായ പരസ്യങ്ങൾ കാണിക്കുക';

  @override
  String get accPrivacyHelpSearchable => 'തൊഴിലുടമകളുടെ തിരച്ചിലിൽ നിങ്ങളുടെ റെസ്യൂമെ കാണിക്കും';

  @override
  String get accPrivacyHelpWhatsapp => 'കോഡുകളും അപ്ഡേറ്റുകളും WhatsApp-ൽ, ഇത് ഓണാക്കിയ ശേഷം മാത്രം';

  @override
  String accSavedAnnounce(String what) {
    return '$what. സേവ് ചെയ്തു.';
  }

  @override
  String get accNotifIntro => 'ഏതൊക്കെ കാര്യങ്ങൾ, എവിടെ അറിയിക്കണം എന്ന് തിരഞ്ഞെടുക്കുക. മാറ്റങ്ങൾ തനിയെ സേവ് ആകും.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$topic, $channel വഴി';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$topic, $channel വഴി ഓൺ';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$topic, $channel വഴി ഓഫ്';
  }

  @override
  String get accSafetyMessagesAlways => 'ലോഗിൻ കോഡുകൾ പോലെ, നിങ്ങളുടെ അക്കൗണ്ട് സുരക്ഷയെക്കുറിച്ചുള്ള മെസേജുകൾ എപ്പോഴും അയയ്ക്കും.';

  @override
  String get accPrivacyIntro => 'മറ്റുള്ളവർ എന്ത് കാണണമെന്ന് തീരുമാനിക്കുക. മാറ്റങ്ങൾ തനിയെ സേവ് ആകും.';

  @override
  String accOptionOn(String option) {
    return '$option ഓൺ';
  }

  @override
  String accOptionOff(String option) {
    return '$option ഓഫ്';
  }

  @override
  String get accLabelHeadline => 'ഒരു ഹെഡ്‌ലൈൻ';

  @override
  String get accLabelBio => 'നിങ്ങളെക്കുറിച്ച് കുറച്ച് വരികൾ';

  @override
  String get accPhotosOpenFailed => 'നിങ്ങളുടെ ഫോട്ടോകൾ തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String accPhotoType(String types) {
    return '$types ഫോട്ടോ ഉപയോഗിക്കുക.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'ഫോട്ടോ പരമാവധി $mb MB ആകാം.';
  }

  @override
  String get accFileEmpty => 'ഫയൽ ശൂന്യമാണ്.';

  @override
  String get accPhotoSaved => 'ഫോട്ടോ സേവ് ചെയ്തു';

  @override
  String get accAddPhoto => 'ഫോട്ടോ ചേർക്കുക';

  @override
  String get accChangePhoto => 'ഫോട്ടോ മാറ്റുക';

  @override
  String get accNoMobile => 'മൊബൈൽ നമ്പർ ഇല്ല';

  @override
  String get accMobileVerified => 'മൊബൈൽ സ്ഥിരീകരിച്ചു';

  @override
  String get accMobileNotVerified => 'മൊബൈൽ സ്ഥിരീകരിച്ചിട്ടില്ല';

  @override
  String get accEmailVerified => 'ഇമെയിൽ സ്ഥിരീകരിച്ചു';

  @override
  String get accEmailNotVerified => 'ഇമെയിൽ സ്ഥിരീകരിച്ചിട്ടില്ല';

  @override
  String get accProfileUpdated => 'പ്രൊഫൈൽ അപ്‌ഡേറ്റ് ചെയ്തു';

  @override
  String get accPersonalDetails => 'വ്യക്തിഗത വിവരങ്ങൾ';

  @override
  String get accFullName => 'പൂർണ്ണ നാമം';

  @override
  String get accCity => 'നഗരം';

  @override
  String get accTypeYourCity => 'നിങ്ങളുടെ നഗരം ടൈപ്പ് ചെയ്യുക';

  @override
  String get accHeadline => 'ഹെഡ്‌ലൈൻ';

  @override
  String get accHeadlineHint => 'ഉദാ. ഡ്രൈവർ, 5 വർഷം · പഴയ ഫോണുകൾ വിൽക്കുന്നു';

  @override
  String get accHeadlineHelp => 'നിങ്ങൾ എന്ത് ചെയ്യുന്നു, ഒറ്റ വരിയിൽ. നിങ്ങൾ ചാറ്റ് ചെയ്യുന്നവർക്ക് ഇത് കാണാം.';

  @override
  String get accAbout => 'നിങ്ങളെക്കുറിച്ച്';

  @override
  String get accAboutHint => 'നിങ്ങളെക്കുറിച്ച് കുറച്ച് വരികൾ';

  @override
  String get accUnsavedChanges => 'സേവ് ചെയ്യാത്ത മാറ്റങ്ങൾ';

  @override
  String get accAllChangesSaved => 'എല്ലാ മാറ്റങ്ങളും സേവ് ചെയ്തു';

  @override
  String get accSaveChanges => 'മാറ്റങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get accSaving => 'സേവ് ചെയ്യുന്നു';

  @override
  String get accAddMobileHint => 'വാങ്ങുന്നവർക്കും തൊഴിലുടമകൾക്കും ജോലിക്കാർക്കും നിങ്ങളെ വിളിക്കാൻ നമ്പർ ചേർക്കുക';

  @override
  String get accAddEmailHint => 'ഇതുപയോഗിച്ച് ലോഗിൻ ചെയ്യാനും അപ്‌ഡേറ്റുകൾ ലഭിക്കാനും ഇമെയിൽ ചേർക്കുക';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system-ൽ $browser';
  }

  @override
  String get accLogOut => 'ലോഗ് ഔട്ട് ചെയ്യുക';

  @override
  String get accLoggedOutHere => 'ഈ ഡിവൈസിൽ നിന്ന് ലോഗ് ഔട്ട് ചെയ്തു';

  @override
  String get accLogOutThisDeviceQ => 'ഈ ഡിവൈസിൽ നിന്ന് ലോഗ് ഔട്ട് ചെയ്യണോ?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device-ൽ നിന്ന് ലോഗ് ഔട്ട് ചെയ്യണോ?';
  }

  @override
  String get accLogOutOneBody => 'അത് ഉപയോഗിക്കുന്നവർ വീണ്ടും ലോഗിൻ ചെയ്യേണ്ടിവരും.';

  @override
  String get accDeviceLoggedOut => 'ആ ഡിവൈസ് ലോഗ് ഔട്ട് ചെയ്തു.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'മറ്റ് $count ഡിവൈസുകളിൽ നിന്ന്',
      one: 'മറ്റ് $count ഡിവൈസിൽ നിന്ന്',
      zero: 'മറ്റ് $count ഡിവൈസുകളിൽ നിന്ന്',
    );
    return '$_temp0 ലോഗ് ഔട്ട് ചെയ്യണോ?';
  }

  @override
  String get accLogOutOthersBody => 'അവ ഉപയോഗിക്കുന്നവർ വീണ്ടും ലോഗിൻ ചെയ്യേണ്ടിവരും. ഇവിടെ നിങ്ങൾ ലോഗിൻ ആയിത്തന്നെ തുടരും.';

  @override
  String get accLoggedOutOthersDone => 'മറ്റെല്ലാ ഡിവൈസുകളിൽ നിന്നും ലോഗ് ഔട്ട് ചെയ്തു.';

  @override
  String get accLogOutEverywhereQ => 'എല്ലായിടത്തുനിന്നും ലോഗ് ഔട്ട് ചെയ്യണോ?';

  @override
  String get accLogOutEverywhereBody => 'ഇതുൾപ്പെടെ എല്ലാ ഡിവൈസുകളിലും വീണ്ടും ലോഗിൻ ചെയ്യേണ്ടിവരും.';

  @override
  String get accLoggedOutEverywhere => 'എല്ലായിടത്തുനിന്നും ലോഗ് ഔട്ട് ചെയ്തു';

  @override
  String get accSessionsIntro => 'ഏതെങ്കിലും ഡിവൈസ് തിരിച്ചറിയുന്നില്ലേ? അത് ലോഗ് ഔട്ട് ചെയ്ത് പാസ്‌വേഡ് മാറ്റുക.';

  @override
  String get accLogOutAllOthers => 'മറ്റെല്ലാ ഡിവൈസുകളിൽ നിന്നും ലോഗ് ഔട്ട് ചെയ്യുക';

  @override
  String get accLogOutEverywhere => 'എല്ലായിടത്തുനിന്നും ലോഗ് ഔട്ട് ചെയ്യുക';

  @override
  String get accActiveNow => 'ഇപ്പോൾ സജീവം';

  @override
  String accLastUsed(String ago) {
    return 'അവസാനം ഉപയോഗിച്ചത് $ago';
  }

  @override
  String get accThisDevice => 'ഈ ഉപകരണം';

  @override
  String accLogOutDevice(String device) {
    return '$device-ൽ നിന്ന് ലോഗ് ഔട്ട് ചെയ്യുക';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins കോയിൻ';
  }

  @override
  String get accEarningPaused => 'നിങ്ങളുടെ അക്കൗണ്ടിൽ കോയിൻ നേടുന്നത് തൽക്കാലം നിർത്തിവെച്ചിരിക്കുന്നു.';

  @override
  String get accCheckinDuplicate => 'ഇന്ന് ഇതിനകം ചെക്ക്-ഇൻ ചെയ്തു.';

  @override
  String get accCheckinNothing => 'ഇപ്പോൾ ചെക്ക്-ഇന്നിന് കോയിൻ ഒന്നും ലഭിക്കില്ല.';

  @override
  String get accEarnCheckin => 'എല്ലാ ദിവസവും ചെക്ക്-ഇൻ ചെയ്യുക. തുടർച്ചയായി ചെയ്താൽ ബോണസ് നേടാം.';

  @override
  String get accEarnGamePlay => 'ലോഗിൻ ചെയ്തിരിക്കുമ്പോൾ ഏതെങ്കിലും ഗെയിം പൂർത്തിയാക്കുക.';

  @override
  String get accEarnGameWin => 'ഒരു ഗെയിമിൽ പുതിയ ലെവലിൽ എത്തുക, അല്ലെങ്കിൽ ഇന്നത്തെ ഗെയിം കളിക്കുക.';

  @override
  String get accEarnGameBadge => 'ഗെയിം ബാഡ്ജ് നേടുക. ഓരോ ബാഡ്ജിനും ഒരിക്കൽ കോയിൻ ലഭിക്കും.';

  @override
  String get accEarnInvite => 'നിങ്ങളുടെ സുഹൃത്ത് നിങ്ങളുടെ ലിങ്ക് വഴി ചേർന്ന് നമ്പർ സ്ഥിരീകരിക്കുമ്പോൾ കോയിൻ ലഭിക്കും.';

  @override
  String get accPlay => 'കളിക്കൂ';

  @override
  String get accSeeGames => 'ഗെയിമുകൾ കാണുക';

  @override
  String get accInvite => 'ക്ഷണിക്കുക';

  @override
  String get accTabEarn => 'നേടുക';

  @override
  String get accTabHistory => 'ചരിത്രം';

  @override
  String get accTabInvite => 'സുഹൃത്തുക്കളെ ക്ഷണിക്കുക';

  @override
  String get accRulesNote =>
      'കോയിനുകൾ പണമല്ല. അവ പണമാക്കി മാറ്റാനോ മറ്റൊരാൾക്ക് അയയ്ക്കാനോ കഴിയില്ല. ഓരോ രീതിയിലും ദിവസേനയുള്ള പരിധി വരെ മാത്രമേ കോയിൻ ലഭിക്കൂ.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'കോയിനുകൾ പണമല്ല. അവ പണമാക്കി മാറ്റാനോ മറ്റൊരാൾക്ക് അയയ്ക്കാനോ കഴിയില്ല, നേടി $days ദിവസത്തിന് ശേഷം അവ കാലഹരണപ്പെടും, പഴയവ ആദ്യം. ഓരോ രീതിയിലും ദിവസേനയുള്ള പരിധി വരെ മാത്രമേ കോയിൻ ലഭിക്കൂ.';
  }

  @override
  String get accPausedBody => 'നിങ്ങളുടെ കോയിനുകൾ നിങ്ങളുടെ പക്കൽ തന്നെയുണ്ടാകും. ഇത് തെറ്റാണെന്ന് തോന്നുന്നുവെങ്കിൽ സപ്പോർട്ടുമായി ബന്ധപ്പെടുക.';

  @override
  String get accWaysToEarn => 'നേടാനുള്ള വഴികൾ';

  @override
  String get accNoWaysToEarn => 'ഇപ്പോൾ നേടാൻ വഴികളൊന്നുമില്ല';

  @override
  String get accNoWaysToEarnBody => 'ഉടൻ വീണ്ടും നോക്കൂ: കോയിൻ നേടാനുള്ള പുതിയ വഴികൾ വരുന്നുണ്ട്.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'നിങ്ങളുടെ കോയിൻ: $amount';
  }

  @override
  String get accYourCoins => 'നിങ്ങളുടെ കോയിൻ';

  @override
  String accEarnedTotal(String amount) {
    return 'ആകെ $amount നേടി';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'തുടർച്ചയായി $days ദിവസം',
      one: 'തുടർച്ചയായി $days ദിവസം',
      zero: 'തുടർച്ചയായി $days ദിവസം',
    );
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'സ്ട്രീക്ക് തുടങ്ങുക';

  @override
  String accStreakLabel(int days, int length) {
    return 'സ്ട്രീക്ക്: $length ദിവസത്തിൽ $days';
  }

  @override
  String get accCheckinOff => 'ദിവസേനയുള്ള ചെക്ക്-ഇൻ തൽക്കാലം ഓഫാണ്.';

  @override
  String get accCheckedInToday => 'ഇന്ന് ചെക്ക്-ഇൻ ചെയ്തു';

  @override
  String accCheckinButton(int coins) {
    return 'ചെക്ക്-ഇൻ ചെയ്യുക · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'സ്ട്രീക്കിന്റെ $day-ാം ദിവസം $coins കോയിൻ ലഭിക്കും.';
  }

  @override
  String get accPerBadge => 'ഓരോ ബാഡ്ജിനും';

  @override
  String accUsedToday(int used, int cap) {
    return 'ഇന്ന് $cap-ൽ $used';
  }

  @override
  String get accDoneToday => 'ഇന്ന് പൂർത്തിയായി';

  @override
  String get accNoCoinsYet => 'ഇതുവരെ കോയിൻ ഇല്ല';

  @override
  String get accNoCoinsYetBody => 'ആദ്യ കോയിനുകൾ നേടാൻ ഇന്ന് ചെക്ക്-ഇൻ ചെയ്യുക, ഒരു ഗെയിം കളിക്കുക അല്ലെങ്കിൽ ഒരു സുഹൃത്തിനെ ക്ഷണിക്കുക.';

  @override
  String get accCoins => 'കോയിൻ';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site ടീം';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'നിങ്ങളുടെ ലിങ്ക് വഴി ചേർന്ന് $days ദിവസത്തിനുള്ളിൽ മൊബൈൽ നമ്പർ സ്ഥിരീകരിക്കുന്ന ഓരോ സുഹൃത്തിനും $coins കോയിൻ.';
  }

  @override
  String get accInvitePaused => 'ക്ഷണിക്കുന്നതിനുള്ള സമ്മാനം തൽക്കാലം നിർത്തിവെച്ചിരിക്കുന്നു. സുഹൃത്തുക്കൾക്ക് ഇപ്പോഴും നിങ്ങളുടെ ലിങ്ക് വഴി ചേരാം.';

  @override
  String get accYourInvites => 'നിങ്ങളുടെ ക്ഷണങ്ങൾ';

  @override
  String get accNoInvites => 'ഇതുവരെ ആരുമില്ല. നിങ്ങളുടെ ലിങ്ക് വഴി ചേരുന്ന സുഹൃത്തുക്കൾ ഇവിടെ കാണാം.';

  @override
  String accInviteJoined(String ago) {
    return '$ago ചേർന്നു';
  }

  @override
  String get accInviteWaiting => 'അവർ നമ്പർ സ്ഥിരീകരിക്കാൻ കാത്തിരിക്കുന്നു';

  @override
  String accInviteShareText(String site, String link) {
    return 'എന്റെ അടുത്തുള്ള ജോലികളും വീടുകളും നല്ല ഡീലുകളും ഞാൻ $site-ൽ കണ്ടെത്തുന്നു. ഇത് സൗജന്യമാണ്. എന്റെ ലിങ്ക് വഴി ചേരൂ: $link';
  }

  @override
  String get accLinkCopied => 'ലിങ്ക് കോപ്പി ചെയ്തു';

  @override
  String get accCouldNotOpen => 'ഇത് തുറക്കാനായില്ല. പകരം ലിങ്ക് കോപ്പി ചെയ്യുക.';

  @override
  String accInviteCode(String code) {
    return 'കോഡ് $code';
  }

  @override
  String get accCopied => 'കോപ്പി ചെയ്തു';

  @override
  String get accCopy => 'പകർത്തൂ';

  @override
  String accJoinMeOn(String site) {
    return '$site-ൽ എന്നോടൊപ്പം ചേരൂ';
  }

  @override
  String get jobsApplyTitle => 'അപേക്ഷിക്കുക';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return '$role അക്കൗണ്ടുകൾക്ക് മാത്രമേ അപേക്ഷിക്കാനാകൂ';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'നിങ്ങൾ $role ആയി സൈൻ ഇൻ ചെയ്തിരിക്കുന്നു.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types ഫയൽ ഉപയോഗിക്കുക.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'ഫയൽ പരമാവധി $mb MB ആകാം.';
  }

  @override
  String get jobsResumeEmpty => 'ഫയൽ ശൂന്യമാണ്.';

  @override
  String get jobsApplicationSent => 'അപേക്ഷ അയച്ചു';

  @override
  String get jobsAnswerThis => 'ഈ ചോദ്യത്തിന് ഉത്തരം നൽകുക.';

  @override
  String get jobsResume => 'റെസ്യൂമെ';

  @override
  String jobsUploadingFile(String name) {
    return '$name അപ്‌ലോഡ് ചെയ്യുന്നു';
  }

  @override
  String get jobsUploadResume => 'റെസ്യൂമെ അപ്‌ലോഡ് ചെയ്യുക (നിർബന്ധമില്ല)';

  @override
  String get jobsCoverNoteName => 'ഒരു കവർ നോട്ട്';

  @override
  String get jobsCoverNoteLabel => 'കവർ നോട്ട് (നിർബന്ധമില്ല)';

  @override
  String get jobsCoverNoteHint => 'ഈ ജോലിക്ക് നിങ്ങൾ എന്തുകൊണ്ട് യോജിക്കുന്നു?';

  @override
  String get jobsSendApplication => 'അപേക്ഷ അയയ്ക്കുക';

  @override
  String get jobsSending => 'അയയ്ക്കുന്നു';

  @override
  String get jobsYourAnswerName => 'നിങ്ങളുടെ ഉത്തരം';

  @override
  String get jobsYes => 'അതെ';

  @override
  String get jobsNo => 'ഇല്ല';

  @override
  String get jobsVerifiedCompany => 'സ്ഥിരീകരിച്ച കമ്പനി';

  @override
  String get jobsClosed => 'അടച്ചു';

  @override
  String jobsAppliedCount(int count) {
    return '$count പേർ അപേക്ഷിച്ചു';
  }

  @override
  String get jobsLocation => 'സ്ഥലം';

  @override
  String get jobsJobType => 'ജോലിയുടെ തരം';

  @override
  String get jobsWorkMode => 'ജോലി രീതി';

  @override
  String get jobsExperience => 'അനുഭവം';

  @override
  String get jobsEducation => 'വിദ്യാഭ്യാസം';

  @override
  String get jobsOpenings => 'ഒഴിവുകൾ';

  @override
  String get jobsHiring => 'നിയമന രീതി';

  @override
  String get jobsNoLongerTaking => 'ഇനി അപേക്ഷകൾ സ്വീകരിക്കുന്നില്ല';

  @override
  String get jobsSkills => 'വൈദഗ്ധ്യം';

  @override
  String get jobsAboutJob => 'ജോലിയെക്കുറിച്ച്';

  @override
  String get jobsRequirements => 'ആവശ്യകതകൾ';

  @override
  String get jobsResponsibilities => 'ഉത്തരവാദിത്തങ്ങൾ';

  @override
  String get jobsPerks => 'നിങ്ങൾക്ക് എന്ത് ലഭിക്കും';

  @override
  String get jobsDocuments => 'കൊണ്ടുവരേണ്ട രേഖകൾ';

  @override
  String get jobsDocumentsNote => 'ഇന്റർവ്യൂവിലോ ജോലിയിൽ ചേരുമ്പോഴോ കാണിക്കുക. അതിനു മുമ്പ് പകർപ്പ് അയയ്ക്കരുത്, പണം നൽകരുത്.';

  @override
  String get jobsInterviewSteps => 'ഇന്റർവ്യൂ എങ്ങനെ നടക്കും';

  @override
  String get jobsBenefits => 'ആനുകൂല്യങ്ങൾ';

  @override
  String get jobsSimilarJobs => 'സമാനമായ ജോലികൾ';

  @override
  String get jobsSaved => 'ജോലി സേവ് ചെയ്തു';

  @override
  String get jobsRemovedFromSaved => 'സേവ് ചെയ്തവയിൽ നിന്ന് നീക്കി';

  @override
  String get jobsRemoveFromSaved => 'സേവ് ചെയ്തവയിൽ നിന്ന് നീക്കുക';

  @override
  String get jobsSaveJob => 'ജോലി സേവ് ചെയ്യുക';

  @override
  String get jobsApplyNow => 'ഇപ്പോൾ അപേക്ഷിക്കുക';

  @override
  String get jobsApplicationsClosed => 'അപേക്ഷകൾ അവസാനിച്ചു';

  @override
  String get jobsFindNext => 'നിങ്ങളുടെ അടുത്ത ജോലി കണ്ടെത്തൂ';

  @override
  String get jobsSearchHint => 'ജോലിയുടെ പേര്, സ്കിൽ അല്ലെങ്കിൽ കമ്പനി';

  @override
  String get jobsClearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ജോലികൾ', one: '$count ജോലി', zero: '$count ജോലികൾ');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'ജോലികളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get jobsNoMatchBody => 'കുറച്ച് ഫിൽട്ടറുകൾ മാത്രം ഉപയോഗിക്കുക അല്ലെങ്കിൽ മറ്റെന്തെങ്കിലും തിരയുക.';

  @override
  String get jobsAppsForSeekers => 'അപേക്ഷകൾ ജോലി അന്വേഷിക്കുന്നവർക്കുള്ളതാണ്';

  @override
  String get jobsAppsForSeekersBody =>
      'നിങ്ങൾ ബിസിനസ് അക്കൗണ്ടിലാണ് സൈൻ ഇൻ ചെയ്തിരിക്കുന്നത്. നിങ്ങളുടെ അപേക്ഷകൾ കാണാൻ ജോലി അന്വേഷിക്കുന്നവരുടെ അക്കൗണ്ടിൽ ലോഗിൻ ചെയ്യുക.';

  @override
  String get jobsTrackEvery => 'നിങ്ങൾ അപേക്ഷിച്ച എല്ലാ ജോലികളും ഇവിടെ ട്രാക്ക് ചെയ്യുക';

  @override
  String get jobsAll => 'എല്ലാം';

  @override
  String get jobsNothingInList => 'ഈ ലിസ്റ്റിൽ ഒന്നുമില്ല';

  @override
  String get jobsTryAnotherStage => 'മറ്റൊരു ഘട്ടം നോക്കൂ.';

  @override
  String get jobsNoApplications => 'ഇതുവരെ അപേക്ഷകളില്ല';

  @override
  String get jobsNoApplicationsBody => 'ഒരു ജോലിക്ക് അപേക്ഷിക്കൂ, ഓരോ ഘട്ടവും ഇവിടെ കാണാം: കണ്ടു, ഷോർട്ട്‌ലിസ്റ്റ് ചെയ്തു, ഇന്റർവ്യൂ, ജോലി കിട്ടി.';

  @override
  String get jobsFindJobs => 'ജോലികൾ കണ്ടെത്തുക';

  @override
  String get jobsMyApplications => 'എന്റെ അപേക്ഷകൾ';

  @override
  String get jobsWithdrawQ => 'നിങ്ങളുടെ അപേക്ഷ പിൻവലിക്കണോ?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title-നായി നിങ്ങളെ പരിഗണിക്കില്ല. ഇത് തിരിച്ചെടുക്കാനാവില്ല.';
  }

  @override
  String get jobsKeepIt => 'വേണ്ട, നിലനിർത്തുക';

  @override
  String get jobsWithdraw => 'പിൻവലിക്കുക';

  @override
  String get jobsWithdrawn => 'അപേക്ഷ പിൻവലിച്ചു';

  @override
  String get jobsRejectedNote => 'ഇത്തവണ തിരഞ്ഞെടുക്കപ്പെട്ടില്ല. തൊഴിലുടമ മറ്റ് ഉദ്യോഗാർത്ഥികളെ തിരഞ്ഞെടുത്തു.';

  @override
  String get jobsWithdrewNote => 'നിങ്ങൾ ഈ അപേക്ഷ പിൻവലിച്ചു.';

  @override
  String jobsAppliedAgo(String ago) {
    return 'അപേക്ഷിച്ചത് $ago';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return 'അപ്‌ഡേറ്റ് ചെയ്തത് $ago';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'ഘട്ടം: $stage';
  }

  @override
  String get companyCity => 'നഗരം';

  @override
  String get companyTypeCity => 'നഗരത്തിന്റെ പേര് ടൈപ്പ് ചെയ്യുക';

  @override
  String companyClearFilter(String label) {
    return '$label മായ്ക്കുക';
  }

  @override
  String get companyIntro => 'കമ്പനി പ്രൊഫൈലുകളും ഒഴിവുള്ള ജോലികളും. നേരിട്ട് അപേക്ഷിക്കൂ, സൗജന്യമായി.';

  @override
  String get companyNameHint => 'കമ്പനിയുടെ പേര്';

  @override
  String get companyIndustry => 'വ്യവസായം';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count കമ്പനികൾ കണ്ടെത്തി',
      one: '$count കമ്പനി കണ്ടെത്തി',
      zero: '$count കമ്പനികൾ കണ്ടെത്തി',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'ഇപ്പോൾ നിയമനം നടത്തുന്ന കമ്പനികൾ';

  @override
  String get companiesNoMatch => 'കമ്പനികളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get companiesNoneYet => 'ഇതുവരെ കമ്പനികളില്ല';

  @override
  String get companiesNoMatchBody => 'ചെറിയ പേര് നൽകുക അല്ലെങ്കിൽ ഫിൽട്ടറുകൾ കുറയ്ക്കുക.';

  @override
  String get companiesNoneYetBody => 'കമ്പനികൾ ചേരുന്നതിനനുസരിച്ച് ഇവിടെ കാണാം.';

  @override
  String get companiesClearAll => 'എല്ലാ ഫിൽട്ടറുകളും മായ്ക്കുക';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ഒഴിവുകൾ', one: '$count ഒഴിവ്', zero: '$count ഒഴിവുകൾ');
    return '$_temp0';
  }

  @override
  String get companyTitle => 'കമ്പനി';

  @override
  String companyCouldNotOpen(String url) {
    return '$url തുറക്കാനായില്ല';
  }

  @override
  String get companySize => 'കമ്പനിയുടെ വലിപ്പം';

  @override
  String get companyFounded => 'സ്ഥാപിതം';

  @override
  String get companyHeadquarters => 'ആസ്ഥാനം';

  @override
  String get companyType => 'തരം';

  @override
  String get companyWebsite => 'വെബ്‌സൈറ്റ്';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ജോലികൾ പോസ്റ്റ് ചെയ്തു',
      one: '$count ജോലി പോസ്റ്റ് ചെയ്തു',
      zero: '$count ജോലികൾ പോസ്റ്റ് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name-നെക്കുറിച്ച്';
  }

  @override
  String companyNoDescription(String name) {
    return '$name ഇതുവരെ വിവരണം ചേർത്തിട്ടില്ല.';
  }

  @override
  String get companyMission => 'ദൗത്യം';

  @override
  String get companyBenefits => 'ആനുകൂല്യങ്ങൾ';

  @override
  String companyJobsAt(String name) {
    return '$name-ലെ ജോലികൾ';
  }

  @override
  String get companyNoOpenJobs => 'ഇപ്പോൾ ഒഴിവുകളൊന്നുമില്ല';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name-ന്റെ പുതിയ ജോലികൾ ഇവിടെയും ജോലികളുടെ പേജിലും കാണാം.';
  }

  @override
  String get companyBrowseAllJobs => 'എല്ലാ ജോലികളും ബ്രൗസ് ചെയ്യൂ';

  @override
  String blogMinRead(int n) {
    return '$n മിനിറ്റ് വായന';
  }

  @override
  String get blogAll => 'എല്ലാം';

  @override
  String get blogIntro => 'ജോലി തിരയൽ, പണം, ദൈനംദിന ജോലി എന്നിവയ്ക്കുള്ള ടിപ്പുകൾ.';

  @override
  String get blogSearchHint => 'ബ്ലോഗിൽ തിരയുക';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count പോസ്റ്റുകൾ', one: '$count പോസ്റ്റ്', zero: '$count പോസ്റ്റുകൾ');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'ബ്ലോഗ്';

  @override
  String get blogEmptyTitle => 'ഇവിടെ ഇതുവരെ പോസ്റ്റുകളില്ല';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" എന്നതിന് ഒന്നും കണ്ടെത്തിയില്ല. ചെറിയ വാക്ക് ശ്രമിക്കൂ, അല്ലെങ്കിൽ ഒരു വിഭാഗം നോക്കൂ.';
  }

  @override
  String get blogEmptyBody => 'ഒരു വിഭാഗം നോക്കൂ, അല്ലെങ്കിൽ എല്ലാ പോസ്റ്റുകളും കാണൂ.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തവണ വായിച്ചു',
      one: '$count തവണ വായിച്ചു',
      zero: '$count തവണ വായിച്ചു',
    );
    return '$_temp0';
  }

  @override
  String get blogFaq => 'പതിവായി ചോദിക്കുന്ന ചോദ്യങ്ങൾ';

  @override
  String get blogWrittenBy => 'എഴുതിയത്';

  @override
  String get blogReadNext => 'അടുത്തത് വായിക്കുക';

  @override
  String get gamesIntro => 'സൗജന്യ ബ്രെയിൻ, വാക്ക്, ഓർമ്മ, ക്വിസ് ഗെയിമുകൾ. മുന്നോട്ട് പോകുംതോറും ലെവലുകൾ കഠിനമാകും.';

  @override
  String get gamesAll => 'എല്ലാ ഗെയിമുകളും';

  @override
  String get gamesTitle => 'ഗെയിംസ്';

  @override
  String get gamesEmptyTitle => 'ഇവിടെ ഇതുവരെ ഗെയിമുകളില്ല';

  @override
  String get gamesEmptyBody => 'മറ്റൊരു വിഭാഗം നോക്കൂ.';

  @override
  String get gamesCoins => 'കോയിൻ';

  @override
  String get gamesDayStreak => 'ദിവസ സ്ട്രീക്ക്';

  @override
  String get gamesPlayToday => 'ഇത് നിലനിർത്താൻ ഇന്ന് കളിക്കൂ';

  @override
  String get gamesBestStreak => 'മികച്ച സ്ട്രീക്ക്';

  @override
  String get gamesPlays => 'തവണ കളിച്ചു';

  @override
  String get gamesGuestPitch => 'സ്ട്രീക്ക് നിലനിർത്താനും കോയിൻ നേടാനും ലീഡർബോർഡിൽ ചേരാനും ലോഗിൻ ചെയ്യുക.';

  @override
  String gamesDaily(String date) {
    return 'ഇന്നത്തെ ചലഞ്ച് · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count തവണ കളിച്ചു';
  }

  @override
  String gamesBest(String score) {
    return 'മികച്ചത് $score';
  }

  @override
  String get gamesGame => 'ഗെയിം';

  @override
  String get gamesSeeAll => 'എല്ലാ ഗെയിമുകളും കാണുക';

  @override
  String gamesYourBest(String score) {
    return 'നിങ്ങളുടെ മികച്ചത് $score';
  }

  @override
  String get gamesNotAvailable => 'ഈ ഗെയിം ലഭ്യമല്ല';

  @override
  String get gamesTryAnother => 'തൽക്കാലം മറ്റൊരു ഗെയിം കളിക്കൂ.';

  @override
  String get gamesPlay => 'കളിക്കൂ';

  @override
  String get gamesOpensInTab => 'ആപ്പിനുള്ളിലെ ബ്രൗസർ ടാബിൽ തുറക്കും.';

  @override
  String get toolsCouldNotOpenPage => 'ഈ പേജ് തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get toolsTool => 'ടൂൾ';

  @override
  String get toolsSeeAll => 'എല്ലാ ടൂളുകളും കാണുക';

  @override
  String get toolsNotAvailable => 'ഈ ടൂൾ ലഭ്യമല്ല';

  @override
  String get toolsNotAvailableBody => 'ഇത് അപ്‌ഡേറ്റ് ചെയ്യുകയാണ്. തൽക്കാലം മറ്റൊരു ടൂൾ ഉപയോഗിക്കൂ.';

  @override
  String get toolsOpen => 'ടൂൾ തുറക്കുക';

  @override
  String get toolsAllChip => 'എല്ലാം';

  @override
  String get toolsIntro => 'കാൽക്കുലേറ്ററുകൾ, കൺവെർട്ടറുകൾ, ടെക്സ്റ്റ്, ഇമേജ്, ഡെവലപ്പർ ടൂളുകൾ. സൈൻ അപ്പ് വേണ്ട.';

  @override
  String get toolsSearchHint => 'ടൂളുകൾ തിരയുക, ഉദാ. EMI അല്ലെങ്കിൽ GST';

  @override
  String get toolsMostUsed => 'ഏറ്റവും കൂടുതൽ ഉപയോഗിക്കുന്നവ';

  @override
  String toolsResultsFor(String term) {
    return '“$term” എന്നതിന്റെ ഫലങ്ങൾ';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” എന്നതിന്റെ ഫലങ്ങൾ · $count';
  }

  @override
  String get toolsAll => 'എല്ലാ ടൂളുകളും';

  @override
  String toolsAllCount(int count) {
    return 'എല്ലാ ടൂളുകളും · $count';
  }

  @override
  String get toolsTitle => 'സൗജന്യ ടൂളുകൾ';

  @override
  String get toolsEmptyTitle => 'ഇവിടെ ടൂളുകളില്ല';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" എന്നതിന് ഇതുവരെ ടൂൾ ഇല്ല. മറ്റൊരു വാക്ക് ശ്രമിക്കൂ, അല്ലെങ്കിൽ ഒരു വിഭാഗം നോക്കൂ.';
  }

  @override
  String get toolsEmptyBody => 'പകരം ഒരു വിഭാഗം നോക്കൂ.';

  @override
  String toolsUseCount(String count) {
    return '$count തവണ ഉപയോഗിച്ചു';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url തുറക്കാനായില്ല';
  }

  @override
  String get infoOfficialSource => 'ഔദ്യോഗിക ഉറവിടം';

  @override
  String infoGovNotice(String site) {
    return '$site ഒരു സ്വകാര്യ പ്ലാറ്റ്ഫോമാണ്, ഒരു സർക്കാർ സ്ഥാപനത്തെയും പ്രതിനിധീകരിക്കുന്നില്ല. ഈ വിവരങ്ങൾ പൊതുവായ മാർഗനിർദേശത്തിന് മാത്രമാണ്; പുതിയ നിയമങ്ങൾക്കായി ഔദ്യോഗിക ഉറവിടം പരിശോധിക്കുക.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'ഔദ്യോഗിക ഉറവിടം: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'നിരാകരണവും എല്ലാ ഔദ്യോഗിക ഉറവിടങ്ങളും';

  @override
  String get homeSearch => 'തിരയുക';

  @override
  String get homeNotifications => 'അറിയിപ്പുകൾ';

  @override
  String homeNotificationsUnread(int count) {
    return 'അറിയിപ്പുകൾ, $count വായിക്കാത്തവ';
  }

  @override
  String get homeGuestTitle => 'നിങ്ങളുടെ അടുത്തുള്ള ജോലികളും വീടുകളും ഡീലുകളും';

  @override
  String homeGoodMorning(String name) {
    return 'സുപ്രഭാതം, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'നമസ്കാരം, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'ശുഭസന്ധ്യ, $name';
  }

  @override
  String get homeWhatsNew => 'ഇന്നത്തെ പുതിയവ ഇതാ.';

  @override
  String homeWhatsNewIn(String city) {
    return 'ഇന്ന് $city-ൽ നിങ്ങൾക്കായുള്ള പുതിയവ ഇതാ.';
  }

  @override
  String get homeLatestJobs => 'പുതിയ ജോലികൾ';

  @override
  String homeJobsIn(String city) {
    return '$city-ലെ ജോലികൾ';
  }

  @override
  String get homeAllJobs => 'എല്ലാ ജോലികളും';

  @override
  String get homeFreshAds => 'പുതിയ പരസ്യങ്ങൾ';

  @override
  String get homeFreshAdsNear => 'നിങ്ങളുടെ അടുത്തുള്ള പുതിയ പരസ്യങ്ങൾ';

  @override
  String get homeSeeAll => 'എല്ലാം കാണുക';

  @override
  String get homePickCity => 'നഗരം തിരഞ്ഞെടുക്കുക';

  @override
  String get homeOneAccount => 'ഒരു സൗജന്യ അക്കൗണ്ട്';

  @override
  String get homeOneAccountBody => 'ജോലികൾക്ക് അപേക്ഷിക്കൂ, പരസ്യങ്ങൾ സേവ് ചെയ്യൂ, വിൽപ്പനക്കാരുമായി ചാറ്റ് ചെയ്യൂ.';

  @override
  String get homeNothingYet => 'ഇവിടെ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get homeHeroLine1 => 'ജോലിയും.';

  @override
  String get homeHeroLine2 => 'സാധനങ്ങളും.';

  @override
  String get homeHeroLine3 => 'എല്ലാം അടുത്ത്.';

  @override
  String get homeHeroSub => 'നിങ്ങളുടെ അടുത്തുള്ള ജോലികളും ദിവസ ജോലികളും മികച്ച ഡീലുകളും.';

  @override
  String get homeSearchHint => 'വീട്, ജോലി, കാർ, ഫോൺ തിരയുക…';

  @override
  String get homeExplore => 'വിഭാഗം അനുസരിച്ച് നോക്കൂ';

  @override
  String get homeLocalWork => 'ഇന്നത്തെ ജോലി: ദിവസ ജോലികൾ';

  @override
  String get homeAllLocalWork => 'എല്ലാ ലോക്കൽ ജോലികളും';

  @override
  String get homeTrustTitle => 'ഇന്ത്യയുടെ വിശ്വസ്ത ലോക്കൽ മാർക്കറ്റ്പ്ലേസ്';

  @override
  String get homeTrust1Title => 'സ്ഥിരീകരിച്ച ആളുകൾ';

  @override
  String get homeTrust1 => 'പരിശോധിച്ച ഫോൺ നമ്പറുകളും കമ്പനികളും ഓരോ പോസ്റ്റിലും അടയാളപ്പെടുത്തിയിരിക്കുന്നു.';

  @override
  String get homeTrust2Title => 'നമ്പർ പങ്കിടാതെ ചാറ്റ് ചെയ്യൂ';

  @override
  String get homeTrust2 => 'ആദ്യം QuikJob-നുള്ളിൽ സംസാരിക്കൂ; നിങ്ങൾക്ക് വേണമെങ്കിൽ മാത്രം നമ്പർ പങ്കിടൂ.';

  @override
  String get homeTrust3Title => 'പോസ്റ്റ് ചെയ്യാൻ എപ്പോഴും സൗജന്യം';

  @override
  String get homeTrust3 => 'ജോലികളും ദിവസ ജോലികളും പരസ്യങ്ങളും, ഒരു മിനിറ്റിൽ, ചെലവില്ലാതെ പോസ്റ്റ് ചെയ്യാം.';

  @override
  String get tfTitle => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ';

  @override
  String get tfAppBody => 'നിങ്ങളുടെ ഓതന്റിക്കേറ്റർ ആപ്പ് തുറന്ന് ഈ അക്കൗണ്ടിനായി കാണിക്കുന്ന 6 അക്ക കോഡ് നൽകുക.';

  @override
  String get tfBackupBody => 'ഇത് ഓൺ ചെയ്തപ്പോൾ സേവ് ചെയ്ത ബാക്കപ്പ് കോഡുകളിൽ ഒന്ന് നൽകുക. ഓരോ കോഡും ഒരു തവണ മാത്രം പ്രവർത്തിക്കും.';

  @override
  String get tfAppLabel => 'ആപ്പിലെ കോഡ്';

  @override
  String get tfBackupLabel => 'ബാക്കപ്പ് കോഡ്';

  @override
  String get tfUseBackup => 'ഫോൺ നഷ്ടപ്പെട്ടോ? ബാക്കപ്പ് കോഡ് ഉപയോഗിക്കുക';

  @override
  String get tfUseApp => 'പകരം ഓതന്റിക്കേറ്റർ ആപ്പ് ഉപയോഗിക്കുക';

  @override
  String get tfExpiredTitle => 'വീണ്ടും സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get tfExpiredBody =>
      'ഈ സൈൻ ഇന്നിന് വളരെയധികം സമയമെടുത്തു, അല്ലെങ്കിൽ പലതവണ തെറ്റായ കോഡ് നൽകി. പുതിയ അവസരത്തിനായി നിങ്ങളുടെ വിവരങ്ങൾ വീണ്ടും നൽകുക.';

  @override
  String get tfBackToLogin => 'ലോഗിനിലേക്ക് മടങ്ങുക';

  @override
  String get valSecondFactor => 'ഓതന്റിക്കേറ്റർ ആപ്പിലെ 6 അക്ക കോഡ് അല്ലെങ്കിൽ ഒരു ബാക്കപ്പ് കോഡ് നൽകുക.';

  @override
  String get valTotp => 'ആപ്പിലെ 6 അക്ക കോഡ് നൽകുക.';

  @override
  String get tfPitch => 'ഓരോ ലോഗിനിലും നിങ്ങളുടെ ഫോണിൽ നിന്നുള്ള ഒരു കോഡ്, അതിനാൽ പാസ്‌വേഡ് മാത്രം കൊണ്ട് ആർക്കും കയറാനാവില്ല.';

  @override
  String get tfOnTitle => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഓണാണ്';

  @override
  String get tfOffTitle => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഓഫാണ്';

  @override
  String get tfOffBody =>
      'ഒരു സൗജന്യ ഓതന്റിക്കേറ്റർ ആപ്പ് ഉപയോഗിച്ച് ഇത് ഓൺ ചെയ്യുക. ആരെങ്കിലും നിങ്ങളുടെ പാസ്‌വേഡ് അറിഞ്ഞാലും, നിങ്ങളുടെ ഫോൺ ഇല്ലാതെ ലോഗിൻ ചെയ്യാനാവില്ല.';

  @override
  String get tfUnavailable => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഇപ്പോൾ ലഭ്യമല്ല. പിന്നീട് വീണ്ടും നോക്കൂ.';

  @override
  String get tfTurnOn => 'ഓൺ ചെയ്യുക';

  @override
  String get tfTurnOff => 'ഓഫ് ചെയ്യുക';

  @override
  String get tfTurnedOff => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഓഫ് ചെയ്തു.';

  @override
  String get tfAppRow => 'ഓതന്റിക്കേറ്റർ ആപ്പ്';

  @override
  String tfOnSince(String when) {
    return '$when ഓൺ ചെയ്തു. ഓരോ ലോഗിനിലും ഇതിന്റെ കോഡ് ചോദിക്കും.';
  }

  @override
  String get tfBackupRow => 'ബാക്കപ്പ് കോഡുകൾ';

  @override
  String tfCodesLeft(int n) {
    return 'ഉപയോഗിക്കാത്ത $n കോഡുകൾ ബാക്കിയുണ്ട്.';
  }

  @override
  String get tfNoneLeft => 'ഒന്നും ബാക്കിയില്ല. ഇപ്പോൾ പുതിയവ എടുക്കുക.';

  @override
  String get tfNewCodes => 'പുതിയ ബാക്കപ്പ് കോഡുകൾ';

  @override
  String get tfOffWarning => 'അപ്പോൾ നിങ്ങളുടെ അക്കൗണ്ട് പാസ്‌വേഡോ ലോഗിൻ കോഡോ കൊണ്ട് മാത്രമേ സംരക്ഷിക്കപ്പെടൂ.';

  @override
  String get tfSetupTitle => 'നിങ്ങളുടെ ഓതന്റിക്കേറ്റർ ആപ്പ് സെറ്റ് ചെയ്യുക';

  @override
  String get tfStep1 => 'ഒരു ഓതന്റിക്കേറ്റർ ആപ്പ് ഇൻസ്റ്റാൾ ചെയ്യുക';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator അല്ലെങ്കിൽ Authy, Play Store-ലും App Store-ലും സൗജന്യം.';

  @override
  String tfStep2(String site) {
    return 'ആപ്പിൽ $site ചേർക്കുക';
  }

  @override
  String get tfStep2Body => 'ആപ്പ് തുറക്കാൻ ബട്ടൺ ടാപ്പ് ചെയ്യുക. തുറന്നില്ലെങ്കിൽ, കീ കോപ്പി ചെയ്ത് ആപ്പിൽ നേരിട്ട് ചേർക്കുക.';

  @override
  String get tfOpenApp => 'ഓതന്റിക്കേറ്റർ ആപ്പിൽ തുറക്കുക';

  @override
  String get tfNoApp => 'ഓതന്റിക്കേറ്റർ ആപ്പ് ഒന്നും കണ്ടെത്തിയില്ല. Play Store-ൽ നിന്ന് ഒന്ന് ഇൻസ്റ്റാൾ ചെയ്ത് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get tfKeyLabel => 'കീ';

  @override
  String get tfCopyKey => 'കീ കോപ്പി ചെയ്യുക';

  @override
  String get tfKeyCopied => 'കീ കോപ്പി ചെയ്തു';

  @override
  String get tfStep3 => 'ആപ്പ് കാണിക്കുന്ന 6 അക്ക കോഡ് നൽകുക';

  @override
  String get tfSaveTitle => 'നിങ്ങളുടെ ബാക്കപ്പ് കോഡുകൾ സേവ് ചെയ്യുക';

  @override
  String get tfSaveBody =>
      'ഫോൺ നഷ്ടപ്പെട്ടാൽ, ഈ കോഡുകളിൽ ഓരോന്നും ഉപയോഗിച്ച് ഒരു തവണ ലോഗിൻ ചെയ്യാം. പാസ്‌വേഡ് മാനേജറിലോ പ്രിന്റ് ചെയ്ത കോപ്പിയിലോ പോലെ സുരക്ഷിതമായ എവിടെയെങ്കിലും സൂക്ഷിക്കുക. ഇവ വീണ്ടും കാണിക്കില്ല.';

  @override
  String get tfCopyAll => 'എല്ലാം പകർത്തുക';

  @override
  String get tfCodesCopied => 'ബാക്കപ്പ് കോഡുകൾ കോപ്പി ചെയ്തു';

  @override
  String get tfSaved => 'ഞാൻ സേവ് ചെയ്തു';

  @override
  String get tfConfirmOffTitle => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഓഫ് ചെയ്യുക';

  @override
  String get tfConfirmOffBody => 'ഇത് നിങ്ങൾ തന്നെയാണെന്ന് ഉറപ്പാക്കാൻ, ഓതന്റിക്കേറ്റർ ആപ്പിലെ കോഡോ ഒരു ബാക്കപ്പ് കോഡോ നൽകുക.';

  @override
  String get tfConfirmNewTitle => 'പുതിയ ബാക്കപ്പ് കോഡുകൾ എടുക്കുക';

  @override
  String get tfConfirmNewBody => 'നിങ്ങളുടെ പഴയ ബാക്കപ്പ് കോഡുകൾ പ്രവർത്തിക്കാതാകും. ഓതന്റിക്കേറ്റർ ആപ്പിലെ കോഡോ ഒരു ബാക്കപ്പ് കോഡോ നൽകുക.';

  @override
  String get tfConfirmLabel => 'ആപ്പ് കോഡ് അല്ലെങ്കിൽ ബാക്കപ്പ് കോഡ്';

  @override
  String pnTitle(int percent) {
    return 'നിങ്ങളുടെ പ്രൊഫൈൽ $percent% പൂർത്തിയായി';
  }

  @override
  String pnNext(String step) {
    return 'അടുത്തത്: $step';
  }

  @override
  String get pnNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get pnFinish => 'നിങ്ങളുടെ പ്രൊഫൈൽ പൂർത്തിയാക്കുക';

  @override
  String get pnPhone => 'നിങ്ങളുടെ മൊബൈൽ നമ്പർ സ്ഥിരീകരിക്കുക';

  @override
  String get pnPhoneHint => 'വാങ്ങുന്നവരും തൊഴിലുടമകളും സ്ഥിരീകരിച്ച നമ്പർ വിശ്വസിക്കും.';

  @override
  String get pnPhoto => 'പ്രൊഫൈൽ ഫോട്ടോ ചേർക്കുക';

  @override
  String get pnPhotoHint => 'ഒരു മുഖം കാണുമ്പോൾ ചാറ്റുകൾ കൂടുതൽ സുരക്ഷിതമായി തോന്നും.';

  @override
  String get pnCity => 'നിങ്ങളുടെ നഗരം തിരഞ്ഞെടുക്കുക';

  @override
  String get pnCityHint => 'നിങ്ങളുടെ അടുത്തുള്ള ജോലികളും പരസ്യങ്ങളും ആദ്യം കാണിക്കും.';

  @override
  String get pnHeadline => 'ഒരു ഹെഡ്‌ലൈൻ ചേർക്കുക';

  @override
  String get pnHeadlineHint => 'ഒറ്റ വരി, ഉദാ. \"ഡ്രൈവർ, 5 വർഷം\".';

  @override
  String get pnAbout => 'നിങ്ങളെക്കുറിച്ച് കുറച്ച് വരികൾ എഴുതുക';

  @override
  String get pnAboutHint => 'നിങ്ങളുടെ ജോലി, കഴിവുകൾ, അല്ലെങ്കിൽ നിങ്ങൾ വിൽക്കുന്നത്.';

  @override
  String get pnEmail => 'നിങ്ങളുടെ ഇമെയിൽ സ്ഥിരീകരിക്കുക';

  @override
  String get pnEmailHint => 'അപ്‌ഡേറ്റുകൾക്കും അക്കൗണ്ട് തിരികെ ലഭിക്കാനും.';

  @override
  String get pnPassword => 'പാസ്‌വേഡ് സെറ്റ് ചെയ്യുക';

  @override
  String get pnPasswordHint => 'കോഡിനായി കാത്തിരിക്കാതെ ലോഗിൻ ചെയ്യുക.';

  @override
  String get accTabShop => 'ചെലവഴിക്കുക';

  @override
  String get shopTitle => 'നിങ്ങളുടെ കോയിൻ ചെലവഴിക്കുക';

  @override
  String get shopIntro => 'കോയിനുകൾ കൊണ്ട് കുറച്ച് ദിവസത്തേക്ക് ആപ്പിൽ അധിക സൗകര്യങ്ങൾ ലഭിക്കും. ഇവയ്ക്ക് പണമൂല്യമില്ല.';

  @override
  String shopBalance(String coins) {
    return 'നിങ്ങളുടെ പക്കൽ $coins കോയിൻ ഉണ്ട്';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days ദിവസം', one: '$days ദിവസം', zero: '$days ദിവസം');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price കോയിൻ';
  }

  @override
  String shopUse(String price) {
    return '$price കോയിൻ ഉപയോഗിക്കുക';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: '$coins കോയിൻ കൂടി വേണം',
      one: '$coins കോയിൻ കൂടി വേണം',
      zero: '$coins കോയിൻ കൂടി വേണം',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'ഇപ്പോൾ ഷോപ്പിൽ ഒന്നുമില്ല';

  @override
  String get shopEmptyBody => 'ഉടൻ വീണ്ടും നോക്കൂ.';

  @override
  String get shopOnNow => 'ഇപ്പോൾ ഓൺ';

  @override
  String shopAdFreeUntil(String date) {
    return '$date വരെ പരസ്യങ്ങളില്ല';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'ബൂസ്റ്റ് ചെയ്തു: $title, $date വരെ';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price കോയിൻ ചെലവഴിക്കണോ?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$name, $days.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'പരസ്യം: $title';
  }

  @override
  String get shopConfirmNote => 'ചെലവഴിച്ച കോയിൻ തിരികെ ലഭിക്കില്ല.';

  @override
  String get shopSpend => 'കോയിൻ ചെലവഴിക്കുക';

  @override
  String shopDoneBoost(String date) {
    return 'നിങ്ങളുടെ പരസ്യം $date വരെ ബൂസ്റ്റ് ചെയ്തു.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date വരെ പരസ്യങ്ങളില്ല.';
  }

  @override
  String get shopPickAd => 'ബൂസ്റ്റ് ചെയ്യാനുള്ള പരസ്യം തിരഞ്ഞെടുക്കുക';

  @override
  String get shopNoLiveAds => 'ലൈവ് പരസ്യങ്ങളില്ല';

  @override
  String get shopNoLiveAdsBody => 'ലൈവ് പരസ്യം മാത്രമേ ബൂസ്റ്റ് ചെയ്യാനാകൂ. ആദ്യം ഒന്ന് പോസ്റ്റ് ചെയ്യുക.';

  @override
  String shopBoosting(String title) {
    return 'ബൂസ്റ്റ് ചെയ്യുന്നത്: $title';
  }

  @override
  String get shopPickAnother => 'മറ്റൊന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get adsBoost => 'ബൂസ്റ്റ് ചെയ്യുക';

  @override
  String adsBoostedUntil(String date) {
    return '$date വരെ ബൂസ്റ്റ് ചെയ്തു';
  }

  @override
  String get adsFeatured => 'ഫീച്ചർ ചെയ്തത്';

  @override
  String accSpentAgo(String ago) {
    return 'ഷോപ്പിൽ ചെലവഴിച്ചു · $ago';
  }

  @override
  String get alertsJobTitle => 'ജോലി അലർട്ടുകൾ';

  @override
  String get alertsAdTitle => 'സേവ് ചെയ്ത തിരയലുകൾ';

  @override
  String get alertsCreate => 'അലർട്ട് ഉണ്ടാക്കുക';

  @override
  String get alertsSaveSearch => 'തിരയൽ സേവ് ചെയ്യുക';

  @override
  String get alertsCreateJobTitle => 'ജോലി അലർട്ട് ഉണ്ടാക്കുക';

  @override
  String get alertsSaveSearchTitle => 'ഈ തിരയൽ സേവ് ചെയ്യുക';

  @override
  String get alertsJobHint => 'ഈ ഫിൽട്ടറുകൾക്ക് ചേരുന്ന പുതിയ ജോലികൾ വരുമ്പോൾ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get alertsAdHint => 'ഈ തിരയലിന് ചേരുന്ന പുതിയ പരസ്യങ്ങൾ വരുമ്പോൾ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get alertsNameLabel => 'പേര്';

  @override
  String get alertsNameField => 'ഒരു പേര്';

  @override
  String get alertsHowOftenLabel => 'എത്ര തവണ';

  @override
  String get alertsJobCreated => 'ജോലി അലർട്ട് ഉണ്ടാക്കി';

  @override
  String get alertsSearchSaved => 'തിരയൽ സേവ് ചെയ്തു';

  @override
  String get alertsAllJobs => 'എല്ലാ ജോലികളും';

  @override
  String get alertsAllAds => 'എല്ലാ പരസ്യങ്ങളും';

  @override
  String get alertsForSeekers => 'ജോലി അലർട്ടുകൾ ജോലി അന്വേഷിക്കുന്നവർക്കുള്ളതാണ്';

  @override
  String get alertsForSeekersBody =>
      'നിങ്ങൾ ബിസിനസ് അക്കൗണ്ടിലാണ് സൈൻ ഇൻ ചെയ്തിരിക്കുന്നത്. ജോലി അലർട്ടുകൾ ലഭിക്കാൻ ജോലി അന്വേഷിക്കുന്നവരുടെ അക്കൗണ്ടിൽ ലോഗിൻ ചെയ്യുക.';

  @override
  String get alertsJobEmpty => 'ഇതുവരെ ജോലി അലർട്ടുകളില്ല';

  @override
  String get alertsJobEmptyBody => 'ജോലികൾ തിരയുക, എന്നിട്ട് “അലർട്ട് ഉണ്ടാക്കുക” ടാപ്പ് ചെയ്യുക. ചേരുന്ന പുതിയ ജോലികൾ വരുമ്പോൾ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get alertsAdEmpty => 'സേവ് ചെയ്ത തിരയലുകളില്ല';

  @override
  String get alertsAdEmptyBody => 'പരസ്യങ്ങൾ തിരയുക, എന്നിട്ട് “തിരയൽ സേവ് ചെയ്യുക” ടാപ്പ് ചെയ്യുക. ചേരുന്ന പുതിയത് വരുമ്പോൾ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get alertsSearchAds => 'പരസ്യങ്ങൾ തിരയുക';

  @override
  String alertsLastSent(String date) {
    return 'അവസാന അലർട്ട് $date';
  }

  @override
  String alertsSavedOn(String date) {
    return 'സേവ് ചെയ്തത് $date';
  }

  @override
  String alertsOnFor(String name) {
    return '$name-നുള്ള അലർട്ടുകൾ';
  }

  @override
  String alertsDelete(String name) {
    return '$name ഡിലീറ്റ് ചെയ്യുക';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” ഡിലീറ്റ് ചെയ്യണോ?';
  }

  @override
  String get alertsDeleteBody => 'ഇതിനുള്ള അലർട്ടുകൾ ഇനി ലഭിക്കില്ല.';

  @override
  String get alertsDeleted => 'ഡിലീറ്റ് ചെയ്തു';

  @override
  String get alertsJobMatches => 'ചേരുന്ന ജോലികൾ';

  @override
  String get alertsAdMatches => 'ചേരുന്ന പരസ്യങ്ങൾ';

  @override
  String get alertsNoMatches => 'ഇപ്പോൾ ഒന്നും ചേരുന്നില്ല';

  @override
  String get alertsNoMatchesBody => 'പുതിയത് എന്തെങ്കിലും വരുമ്പോൾ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get jobsNeverPay => 'ജോലി കിട്ടാൻ ഒരിക്കലും പണം നൽകരുത്. യഥാർത്ഥ തൊഴിലുടമകൾ ഫീസോ ഡെപ്പോസിറ്റോ യൂണിഫോം ചാർജോ ചോദിക്കില്ല.';

  @override
  String get gamesEarnTitle => 'കളിക്കൂ, കോയിൻ നേടൂ';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'പൂർത്തിയാക്കുന്ന ഓരോ ഗെയിമിനും +$coins കോയിൻ (ദിവസം $cap ഗെയിമുകൾ വരെ)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'പുതിയ ലെവലിനോ ഇന്നത്തെ ചലഞ്ചിനോ +$coins കോയിൻ';
  }

  @override
  String get gamesEarnBadge => 'ബാഡ്ജ് നേടുമ്പോൾ അധിക കോയിൻ';

  @override
  String get gamesEarnSpend => 'കോയിനുകൾ പണമല്ല. പരസ്യമില്ലാത്ത സമയത്തിനും നിങ്ങളുടെ പരസ്യങ്ങൾ ബൂസ്റ്റ് ചെയ്യാനും ആപ്പിൽ ഇവ ഉപയോഗിക്കാം.';

  @override
  String get gamesEarnShop => 'കോയിൻ കൊണ്ട് എന്ത് ലഭിക്കും';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins കോയിൻ';
  }

  @override
  String get toolsBreakTitle => 'ഒരു ഇടവേള എടുക്കൂ: ഒരു ഗെയിം കളിക്കൂ';

  @override
  String get toolsBreakTitleEarn => 'ഒരു ഇടവേള എടുക്കൂ: ഗെയിം കളിച്ച് കോയിൻ നേടൂ';

  @override
  String get toolsBreakBody => 'ചെറിയ വാക്ക്, ഓർമ്മ, ബ്രെയിൻ ഗെയിമുകൾ.';

  @override
  String get bannerAdLabel => 'പരസ്യം';

  @override
  String get accountVerification => 'സ്ഥിരീകരണം';

  @override
  String get accountReviews => 'റിവ്യൂകൾ';

  @override
  String get accountFeedback => 'അഭിപ്രായം അയയ്ക്കുക';

  @override
  String get verifyIntro => 'ഞങ്ങളുടെ ടീം നിങ്ങളുടെ രേഖ പരിശോധിച്ച ശേഷം സ്ഥിരീകരിച്ച അടയാളം ചേർക്കും.';

  @override
  String get verifyNoneTitle => 'നിങ്ങളുടെ അക്കൗണ്ടിന് ഇതുവരെ സ്ഥിരീകരണമില്ല';

  @override
  String get verifyNoneText => 'ആദ്യം ഒരു പരസ്യമോ ലോക്കൽ ജോലിയോ പോസ്റ്റ് ചെയ്യുക. പിന്നെ ഇവിടെ തിരിച്ചറിയൽ സ്ഥിരീകരണം ആവശ്യപ്പെടാം.';

  @override
  String get verifyCompanyFirst => 'ആദ്യം നിങ്ങളുടെ കമ്പനി ഉണ്ടാക്കുക. പിന്നെ അതിന്റെ രേഖകൾ ഇവിടെ അയയ്ക്കാം.';

  @override
  String get verifyCreateCompany => 'കമ്പനി ഉണ്ടാക്കുക';

  @override
  String get verifyIdentityHint => 'നിങ്ങളുടെ പരസ്യങ്ങളിലും ലോക്കൽ ജോലികളിലും പേരിനടുത്ത് അടയാളം കാണിക്കും.';

  @override
  String verifyCompanyHint(String name) {
    return '$name എന്നതിന് സ്ഥിരീകരിച്ച അടയാളം കാണിക്കും.';
  }

  @override
  String get verifySend => 'രേഖകൾ അയയ്ക്കുക';

  @override
  String get verifyAgain => 'വീണ്ടും അയയ്ക്കുക';

  @override
  String get verifyWithdraw => 'പിൻവലിക്കുക';

  @override
  String get verifyWithdrawQ => 'ഈ അപേക്ഷ പിൻവലിക്കണോ?';

  @override
  String get verifyWithdrawText => 'നിങ്ങളുടെ രേഖകൾ ഇപ്പോൾ തന്നെ നീക്കും. പിന്നീട് വീണ്ടും അയയ്ക്കാം.';

  @override
  String verifyNumberEnd(String end) {
    return 'നമ്പറിന്റെ അവസാനം $end';
  }

  @override
  String get verifyDocType => 'ഏത് രേഖ?';

  @override
  String get verifyNumber => 'രേഖയിലെ നമ്പർ';

  @override
  String get verifyFiles => 'രേഖയുടെ ഫോട്ടോ അല്ലെങ്കിൽ PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, ഓരോന്നും $mb MB വരെ';
  }

  @override
  String get verifyAdd => 'ഫയൽ ചേർക്കുക';

  @override
  String get verifyUploading => 'അപ്‌ലോഡ് ചെയ്യുന്നു';

  @override
  String verifyRemove(String name) {
    return '$name നീക്കുക';
  }

  @override
  String get verifyNoAadhaar => 'നിങ്ങളുടെ ആധാർ കാർഡ് അയയ്ക്കരുത്. ഞങ്ങൾ അത് സ്വീകരിക്കില്ല.';

  @override
  String get verifyPrivate =>
      'നിങ്ങളുടെ രേഖകൾ ഞങ്ങളുടെ പരിശോധനാ ടീമിന് മാത്രം, ഈ പരിശോധനയ്ക്ക് മാത്രം തുറക്കാം. ഓരോ തവണ തുറക്കുന്നതും രേഖപ്പെടുത്തും.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'മറുപടി നൽകി $n ദിവസത്തിന് ശേഷം ഞങ്ങൾ അവ നീക്കും, നമ്പറിന്റെ അവസാന അക്ഷരങ്ങൾ മാത്രം സൂക്ഷിക്കും.',
      one: 'മറുപടി നൽകി $n ദിവസത്തിന് ശേഷം ഞങ്ങൾ അവ നീക്കും, നമ്പറിന്റെ അവസാന അക്ഷരങ്ങൾ മാത്രം സൂക്ഷിക്കും.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'എന്റെ വിവരങ്ങൾ പരിശോധിക്കാൻ $site ഈ രേഖകൾ ഉപയോഗിക്കുന്നതിന് ഞാൻ സമ്മതിക്കുന്നു.';
  }

  @override
  String get verifySubmit => 'പരിശോധനയ്ക്ക് അയയ്ക്കുക';

  @override
  String get verifySent => 'അയച്ചു. ഞങ്ങളുടെ മറുപടി അറിയിപ്പുകളിൽ ലഭിക്കും.';

  @override
  String get verifyBadge => 'തിരിച്ചറിയൽ സ്ഥിരീകരിച്ചു';

  @override
  String reviewScore(int n) {
    return '5-ൽ $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n റിവ്യൂകൾ', one: '$n റിവ്യൂ');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'കൂടുതൽ റിവ്യൂകൾ വന്നാൽ ശരാശരി കാണിക്കും.';

  @override
  String get reviewNone => 'ഇതുവരെ റിവ്യൂകളില്ല';

  @override
  String get reviewWrite => 'റിവ്യൂ എഴുതുക';

  @override
  String get reviewEdit => 'നിങ്ങളുടെ റിവ്യൂ മാറ്റുക';

  @override
  String get reviewDelete => 'റിവ്യൂ നീക്കുക';

  @override
  String get reviewDeleteQ => 'ഈ റിവ്യൂ നീക്കണോ?';

  @override
  String get reviewDeleteText => 'ആളുകൾ വായിക്കുന്ന പേജിൽ നിന്നും ഇത് പോകും.';

  @override
  String get reviewStars => 'നിങ്ങളുടെ റേറ്റിംഗ്';

  @override
  String get reviewHeading => 'തലക്കെട്ട്';

  @override
  String get reviewText => 'നിങ്ങളുടെ റിവ്യൂ';

  @override
  String get reviewHintCompany => 'അവിടെ അപേക്ഷിച്ചതോ ജോലി ചെയ്തതോ എങ്ങനെയായിരുന്നു? പേരുകളും ഫോൺ നമ്പറുകളും എഴുതരുത്.';

  @override
  String get reviewHintSeller => 'സാധനം പറഞ്ഞതുപോലെ ആയിരുന്നോ, ഇടപാട് ന്യായമായിരുന്നോ? ഫോൺ നമ്പറുകൾ എഴുതരുത്.';

  @override
  String get reviewRelation => 'ഈ കമ്പനിയെ നിങ്ങൾക്ക് എങ്ങനെ അറിയാം?';

  @override
  String get reviewSend => 'റിവ്യൂ അയയ്ക്കുക';

  @override
  String get reviewSentCheck => 'നന്ദി. കാണിക്കുന്നതിന് മുമ്പ് ഞങ്ങളുടെ ടീം ഇത് വായിക്കും.';

  @override
  String get reviewSentLive => 'നന്ദി. നിങ്ങളുടെ റിവ്യൂ ഇപ്പോൾ കാണാം.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'ഇത് $n ദിവസം വരെ മാറ്റാം.', one: 'ഇത് $n ദിവസം വരെ മാറ്റാം.');
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'നിങ്ങളുടെ പേര് കാണിക്കില്ല.';

  @override
  String get reviewShortName => 'നിങ്ങളുടെ ആദ്യ പേരും ഒരു അക്ഷരവും മാത്രം കാണിക്കും.';

  @override
  String get reviewAnswerCompany => 'കമ്പനിയുടെ മറുപടി';

  @override
  String get reviewAnswerSeller => 'വിൽപ്പനക്കാരന്റെ മറുപടി';

  @override
  String get reviewAnswer => 'മറുപടി നൽകുക';

  @override
  String get reviewYourAnswer => 'നിങ്ങളുടെ മറുപടി';

  @override
  String get reviewAnswerHint => 'ഒരിക്കൽ മറുപടി നൽകാം. കാണിക്കുന്നതിന് മുമ്പ് ഞങ്ങളുടെ ടീം വായിക്കും.';

  @override
  String get reviewReport => 'റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get reviewReportTitle => 'ഈ റിവ്യൂവിൽ എന്താണ് പ്രശ്നം?';

  @override
  String get reviewNote => 'കൂടുതൽ പറയുക';

  @override
  String get reviewReported => 'നന്ദി. ഞങ്ങളുടെ ടീം ഇത് നോക്കും.';

  @override
  String get reviewWhoCompany => 'ഈ കമ്പനിയിൽ അപേക്ഷിച്ചവർക്ക് റിവ്യൂ എഴുതാം.';

  @override
  String get reviewWhoSeller => 'വിൽപ്പനക്കാരൻ സ്ഥിരീകരിച്ച വാങ്ങുന്നവർക്ക് റിവ്യൂ എഴുതാം.';

  @override
  String get reviewIntro => 'നിങ്ങൾ എഴുതിയ റിവ്യൂകളും നിങ്ങളെയോ കമ്പനിയെയോ കുറിച്ചുള്ള റിവ്യൂകളും.';

  @override
  String get reviewToWrite => 'ഇടപാട് എങ്ങനെയായിരുന്നു?';

  @override
  String reviewBought(String title) {
    return 'നിങ്ങൾ $title വാങ്ങി';
  }

  @override
  String get reviewWritten => 'നിങ്ങൾ എഴുതിയ റിവ്യൂകൾ';

  @override
  String get reviewReceived => 'നിങ്ങളെക്കുറിച്ചുള്ള റിവ്യൂകൾ';

  @override
  String get reviewWrittenNone => 'ഒരു കമ്പനിയുടെ ജോലിക്ക് അപേക്ഷിച്ച ശേഷം അതിനും, ഇടപാടിന് ശേഷം വിൽപ്പനക്കാരനും റിവ്യൂ എഴുതാം.';

  @override
  String get reviewReceivedNone => 'നിങ്ങളെയോ കമ്പനിയെയോ കുറിച്ചുള്ള അംഗീകരിച്ച റിവ്യൂകൾ ഇവിടെ കാണാം.';

  @override
  String get reviewMore => 'കൂടുതൽ റിവ്യൂകൾ';

  @override
  String get feedbackIntro => 'എന്താണ് നല്ലത്, എന്താണ് അല്ലാത്തത് എന്ന് പറയുക. ഞങ്ങളുടെ ടീം മാത്രമേ ഇത് വായിക്കൂ.';

  @override
  String feedbackStars(String site) {
    return '$site നിങ്ങൾക്ക് എങ്ങനെ തോന്നുന്നു?';
  }

  @override
  String get feedbackText => 'നിങ്ങളുടെ വാക്കുകൾ';

  @override
  String get feedbackThanks => 'നന്ദി. ഞങ്ങളുടെ ടീം ഓരോ സന്ദേശവും വായിക്കും.';

  @override
  String get soldWho => 'ഇത് ആരാണ് വാങ്ങിയത്? അവർക്ക് പിന്നെ റിവ്യൂ എഴുതാം.';

  @override
  String get soldSkip => 'എനിക്ക് പറയാൻ താൽപ്പര്യമില്ല';

  @override
  String get valAadhaar => 'ഇത് ആധാർ നമ്പർ പോലെ തോന്നുന്നു. ഞങ്ങൾ ആധാർ സ്വീകരിക്കില്ല. മറ്റൊരു രേഖ നൽകുക.';

  @override
  String get valDocNumber => 'രേഖയിലുള്ളതുപോലെ നമ്പർ എഴുതുക.';

  @override
  String get valDocType => 'നിങ്ങൾ അയയ്ക്കുന്ന രേഖ തിരഞ്ഞെടുക്കുക.';

  @override
  String get valDocFiles => 'രേഖയുടെ ഫോട്ടോ അല്ലെങ്കിൽ PDF ചേർക്കുക.';

  @override
  String get valDocConsent => 'ആദ്യം പരിശോധനയ്ക്ക് സമ്മതിക്കുക.';

  @override
  String get valStars => '1 മുതൽ 5 വരെ നക്ഷത്രം തിരഞ്ഞെടുക്കുക.';

  @override
  String get valRelation => 'ഈ കമ്പനിയെ എങ്ങനെ അറിയാമെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get valReviewReason => 'കാരണം തിരഞ്ഞെടുക്കുക.';

  @override
  String get valReviewWrong => 'എന്താണ് പ്രശ്നമെന്ന് പറയുക.';

  @override
  String valTooShort(int n) {
    return 'കുറഞ്ഞത് $n അക്ഷരം എഴുതുക.';
  }

  @override
  String get accountLimits => 'അക്കൗണ്ട് പരിധികൾ';

  @override
  String get limitsIntro => 'ഞങ്ങളുടെ ടീം നിങ്ങളുടെ അക്കൗണ്ടിൽ എന്താണ് നിർത്തിവെച്ചത്, എന്തുകൊണ്ട്, എപ്പോൾ വരെ.';

  @override
  String get limitsNone => 'പരിധികളില്ല';

  @override
  String get limitsNoneText => 'പതിവുപോലെ പോസ്റ്റ് ചെയ്യാം, സന്ദേശം അയയ്ക്കാം, അപേക്ഷിക്കാം.';

  @override
  String get limitsPaused => 'നിർത്തിവെച്ചു';

  @override
  String limitsUntil(String date) {
    return '$date വരെ';
  }

  @override
  String get limitsUntilLifted => 'ഞങ്ങളുടെ ടീം നീക്കുന്നതുവരെ';

  @override
  String limitsEndedOn(String date) {
    return '$date-ന് അവസാനിച്ചു';
  }

  @override
  String get limitsWhy => 'കാരണം';

  @override
  String get limitsTeam => 'ഞങ്ങളുടെ ടീമിൽ നിന്ന്';

  @override
  String get limitsAppealTitle => 'അപ്പീൽ നൽകുക';

  @override
  String get limitsAppealHint => 'ഓരോ പരിധിക്കും ഒരു തവണ അപ്പീൽ നൽകാം. എന്താണ് സംഭവിച്ചതെന്ന് നിങ്ങളുടെ വാക്കുകളിൽ പറയുക.';

  @override
  String get limitsAppealLabel => 'നിങ്ങളുടെ അപ്പീൽ';

  @override
  String get limitsSend => 'അപ്പീൽ അയയ്ക്കുക';

  @override
  String get limitsSent => 'അപ്പീൽ അയച്ചു. ഞങ്ങളുടെ ടീം വായിച്ച് ഇവിടെത്തന്നെ മറുപടി നൽകും.';

  @override
  String get limitsAnswer => 'ഞങ്ങളുടെ മറുപടി';

  @override
  String get limitsBanner => 'നിങ്ങളുടെ അക്കൗണ്ടിൽ ചില കാര്യങ്ങൾ നിർത്തിവെച്ചിരിക്കുന്നു.';

  @override
  String get limitsBannerLink => 'കാരണം കാണുക, അപ്പീൽ നൽകുക';

  @override
  String get coursesTitle => 'ഈ കഴിവുകൾ പഠിക്കൂ';

  @override
  String get coursesAll => 'എല്ലാ കോഴ്സുകളും';

  @override
  String get coursesOpen => 'കോഴ്സ് കാണുക';

  @override
  String get coursesFree => 'സൗജന്യം';

  @override
  String get coursesPaidLink => 'പെയ്ഡ് ലിങ്ക്: നിങ്ങൾ ചേർന്നാൽ ഞങ്ങൾക്ക് വരുമാനം കിട്ടാം';

  @override
  String gateMore(String count) {
    return '$count എണ്ണം കൂടി';
  }

  @override
  String get festivalSee => 'വിശദാംശങ്ങൾ കാണുക';

  @override
  String festivalCoins(String times) {
    return 'ഇപ്പോൾ ചെക്ക്-ഇന്നിനും ഗെയിമുകൾക്കും $times മടങ്ങ് കോയിൻ കിട്ടും.';
  }

  @override
  String moveTitle(String city) {
    return '$city-ലേക്ക് പോകുകയാണോ?';
  }

  @override
  String get moveBody => 'അവിടെ താമസം തുടങ്ങാൻ സഹായിക്കുന്ന ലൈവ് പരസ്യങ്ങൾ.';

  @override
  String get moveRooms => 'മുറികളും വീടുകളും';

  @override
  String get moveBikes => 'ബൈക്കുകൾ';

  @override
  String get moveFurniture => 'ഫർണിച്ചർ';

  @override
  String get ljWorkAgree => 'ഒരു ദിവസം തീരുമാനിക്കുക';

  @override
  String get ljWorkAgreeHint =>
      'നിങ്ങൾ രണ്ടുപേരും സമ്മതിച്ച ശേഷം മാത്രം ഇത് ചെയ്യുക. ആ ദിവസത്തിന് ശേഷം ജോലി എങ്ങനെ നടന്നു എന്ന് രണ്ടുപേർക്കും പറയാം.';

  @override
  String get ljWorkDay => 'ജോലി ദിവസം';

  @override
  String get ljWorkSaveDay => 'ദിവസം സേവ് ചെയ്യുക';

  @override
  String ljWorkAgreed(String date) {
    return 'തീരുമാനിച്ച ദിവസം: $date';
  }

  @override
  String get ljWorkHow => 'എങ്ങനെ നടന്നു?';

  @override
  String get ljWorkCame => 'ജോലി നടന്നു';

  @override
  String get ljWorkNoShow => 'മറ്റേയാൾ വന്നില്ല';

  @override
  String get ljWorkNotPaid => 'എനിക്ക് പണം കിട്ടിയില്ല';

  @override
  String get ljWorkNote => 'എന്താണ് സംഭവിച്ചത്? (നിർബന്ധമില്ല)';

  @override
  String get ljWorkSend => 'അയക്കുക';

  @override
  String ljWorkYouSaid(String what) {
    return 'നിങ്ങൾ പറഞ്ഞത്: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name പറഞ്ഞത്: $what';
  }

  @override
  String get ljWorkAboutCame => 'ജോലി നടന്നു';

  @override
  String get ljWorkAboutNoShow => 'നിങ്ങൾ വന്നില്ല';

  @override
  String get ljWorkAboutNotPaid => 'അവർക്ക് പണം കിട്ടിയില്ല';

  @override
  String get ljWorkWrong => 'ഇത് ശരിയല്ല';

  @override
  String get ljWorkWrongLabel => 'ശരിക്കും എന്താണ് സംഭവിച്ചത്?';

  @override
  String ljWorkWrongHint(String date) {
    return '$date വരെ ഒരു തവണ എതിർപ്പ് അറിയിക്കാം. നിങ്ങൾ രണ്ടുപേരും എഴുതിയത് ഞങ്ങളുടെ ടീം വായിക്കും.';
  }

  @override
  String get ljWorkOpen => 'ഇതുവരെ ഒന്നും തീരുമാനിച്ചിട്ടില്ല.';

  @override
  String get ljWorkObjected => 'ഞങ്ങളുടെ ടീം ഇത് പരിശോധിക്കുന്നു.';

  @override
  String get ljWorkUpheld => 'ഞങ്ങളുടെ ടീം ഈ പരാതി അംഗീകരിച്ചു.';

  @override
  String get ljWorkOverturned => 'ഞങ്ങളുടെ ടീം ഈ പരാതി അംഗീകരിച്ചില്ല.';

  @override
  String ljWorkReason(String text) {
    return 'കാരണം: $text';
  }

  @override
  String get adsMayBeGone => 'ഇനി ഇല്ലായിരിക്കാം';

  @override
  String get adsMayBeGoneNote => 'ഉടമ കുറച്ചു നാളായി മറുപടി നൽകിയിട്ടില്ല. പോകുന്നതിന് മുമ്പ് ചോദിക്കുക.';

  @override
  String get adsStillAsk => 'ഇത് ഇപ്പോഴും ലഭ്യമാണോ? ആളുകൾ നിങ്ങൾക്ക് എഴുതി, മറുപടി കിട്ടിയില്ല.';

  @override
  String get adsStillYes => 'അതെ, ഇപ്പോഴും ലഭ്യമാണ്';

  @override
  String get ljInterestedJobs => 'എനിക്ക് താൽപ്പര്യമുള്ള ജോലികൾ';

  @override
  String get ljInterestedJobsNone => 'നിങ്ങൾ ഇതുവരെ താൽപ്പര്യം അറിയിച്ചിട്ടില്ല';

  @override
  String get ljInterestedJobsHow =>
      'ഒരു ജോലിയിൽ “എനിക്ക് താൽപ്പര്യമുണ്ട്” ടാപ്പ് ചെയ്താൽ പോസ്റ്റ് ചെയ്തയാൾക്ക് നിങ്ങളുടെ നമ്പർ ലഭിക്കും. ആ ജോലികൾ ഇവിടെ കാണാം.';

  @override
  String get bannerSponsored => 'സ്പോൺസർ ചെയ്തത്';

  @override
  String get plansTitle => 'നിങ്ങളുടെ പ്ലാനുകൾ';

  @override
  String plansUntil(String day) {
    return '$day വരെ';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start മുതൽ $end വരെ';
  }

  @override
  String plansCompany(String name) {
    return '$name എന്ന കമ്പനിക്ക്';
  }

  @override
  String plansAds(int count) {
    return 'ഓരോ വിഭാഗത്തിലും $count സൗജന്യ പരസ്യങ്ങൾ കൂടി';
  }

  @override
  String plansLocalJobs(int count) {
    return '$count സൗജന്യ ലോക്കൽ ജോലികൾ കൂടി';
  }

  @override
  String plansJobsDay(int count) {
    return 'ദിവസം $count ജോലി പോസ്റ്റുകൾ കൂടി';
  }

  @override
  String get plansNoAds => 'പരസ്യങ്ങൾ കാണിക്കില്ല';

  @override
  String get cpTitle => 'കരിയർ പ്രൊഫൈൽ';

  @override
  String get cpForSeekers => 'കരിയർ പ്രൊഫൈൽ ജോലി തേടുന്നവർക്കുള്ളതാണ്';

  @override
  String get cpForSeekersBody =>
      'നിങ്ങൾ ബിസിനസ് അക്കൗണ്ടിലാണ് ലോഗിൻ ചെയ്തിരിക്കുന്നത്. കരിയർ പ്രൊഫൈൽ ഉണ്ടാക്കാൻ ജോലി തേടുന്നയാളുടെ അക്കൗണ്ടിൽ ലോഗിൻ ചെയ്യുക.';

  @override
  String cpPercent(int percent) {
    return 'നിങ്ങളുടെ കരിയർ പ്രൊഫൈൽ $percent% പൂർത്തിയായി';
  }

  @override
  String get cpCompleteBody => 'തൊഴിലുടമകൾക്ക് ആവശ്യമുള്ളതെല്ലാം കാണാം.';

  @override
  String get cpIncompleteBody => 'തൊഴിലുടമകൾക്ക് നിങ്ങളെ നന്നായി മനസ്സിലാക്കാൻ താഴെയുള്ള ഭാഗങ്ങൾ ചേർക്കുക.';

  @override
  String get cpCompleteProfile => 'പ്രൊഫൈൽ പൂർത്തിയാക്കുക';

  @override
  String get cpEditProfile => 'പ്രൊഫൈൽ മാറ്റുക';

  @override
  String get cpFinish => 'നിങ്ങളുടെ കരിയർ പ്രൊഫൈൽ പൂർത്തിയാക്കുക';

  @override
  String get cpStepResume => 'റെസ്യൂമെ';

  @override
  String get cpStepSkills => 'കഴിവുകൾ';

  @override
  String get cpStepExperience => 'ജോലി പരിചയം';

  @override
  String get cpStepEducation => 'വിദ്യാഭ്യാസം';

  @override
  String get cpStepPreference => 'നിങ്ങൾക്ക് വേണ്ട ജോലി';

  @override
  String get cpStepSalary => 'പ്രതീക്ഷിക്കുന്ന ശമ്പളം';

  @override
  String get cpStepNotice => 'നോട്ടീസ് കാലയളവ്';

  @override
  String get cpSaved => 'സേവ് ചെയ്തു';

  @override
  String get cpDeleted => 'നീക്കം ചെയ്തു';

  @override
  String cpDeleteQ(String name) {
    return '$name നീക്കം ചെയ്യണോ?';
  }

  @override
  String get cpDeleteBody => 'ഇത് നിങ്ങളുടെ കരിയർ പ്രൊഫൈലിൽ നിന്ന് മാറും.';

  @override
  String cpListFull(int max) {
    return 'പരിധി എത്തി: ഇവിടെ $max വരെ വയ്ക്കാം.';
  }

  @override
  String get cpResume => 'സേവ് ചെയ്ത റെസ്യൂമെ';

  @override
  String get cpResumeNone => 'ഇതുവരെ റെസ്യൂമെ സേവ് ചെയ്തിട്ടില്ല. ഇവിടെ ഒന്ന് സേവ് ചെയ്ത് എല്ലാ അപേക്ഷയിലും ഉപയോഗിക്കുക.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types ഫയൽ, $mb MB വരെ.';
  }

  @override
  String get cpUploadResume => 'റെസ്യൂമെ അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get cpResumeReplace => 'റെസ്യൂമെ മാറ്റുക';

  @override
  String get cpResumeSaved => 'റെസ്യൂമെ സേവ് ചെയ്തു';

  @override
  String get cpResumeDeleted => 'റെസ്യൂമെ നീക്കം ചെയ്തു';

  @override
  String get cpResumeDeleteQ => 'സേവ് ചെയ്ത റെസ്യൂമെ നീക്കം ചെയ്യണോ?';

  @override
  String get cpResumeDeleteBody => 'നിങ്ങൾ ഇതിനകം അപേക്ഷിച്ച തൊഴിലുടമകൾക്ക് അവർക്ക് കിട്ടിയ പകർപ്പ് ഇനിയും തുറക്കാം.';

  @override
  String get cpFilesOpenFailed => 'നിങ്ങളുടെ ഫയലുകൾ തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get cpSkills => 'കഴിവുകൾ';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max ൽ $count ചേർത്തു';
  }

  @override
  String get cpAddSkill => 'കഴിവ് ചേർക്കുക';

  @override
  String get cpSkillSearch => 'കഴിവ് ടൈപ്പ് ചെയ്യുക, ഉദാ. Excel അല്ലെങ്കിൽ ഡ്രൈവിംഗ്';

  @override
  String get cpSkillsFull => 'കഴിവുകളുടെ പരിധി എത്തി';

  @override
  String cpRemoveSkill(String name) {
    return '$name നീക്കുക';
  }

  @override
  String get cpExperience => 'ജോലി പരിചയം';

  @override
  String get cpFresher => 'ഞാൻ ഫ്രഷർ ആണ്';

  @override
  String get cpFresherHelp => 'ഇതുവരെ ജോലി പരിചയമില്ല. ഇത് ഓൺ ചെയ്താൽ തൊഴിലുടമകൾ അറിയും.';

  @override
  String get cpAddExperience => 'ജോലി പരിചയം ചേർക്കുക';

  @override
  String get cpEditExperience => 'ജോലി പരിചയം മാറ്റുക';

  @override
  String get cpJobTitle => 'ജോലിയുടെ പേര്';

  @override
  String get cpJobTitleHint => 'ഉദാ. സെയിൽസ് എക്സിക്യൂട്ടീവ്';

  @override
  String get cpValJobTitle => 'ജോലിയുടെ പേര്';

  @override
  String get cpCompany => 'കമ്പനി';

  @override
  String get cpValCompany => 'കമ്പനിയുടെ പേര്';

  @override
  String get cpStarted => 'തുടങ്ങിയത്';

  @override
  String get cpLeft => 'വിട്ടത്';

  @override
  String get cpMonth => 'മാസം';

  @override
  String get cpYear => 'വർഷം';

  @override
  String get cpWorkHereNow => 'ഞാൻ ഇപ്പോൾ ഇവിടെയാണ് ജോലി ചെയ്യുന്നത്';

  @override
  String get cpPresent => 'ഇതുവരെ';

  @override
  String get cpWhatYouDid => 'അവിടെ നിങ്ങൾ ചെയ്ത ജോലി';

  @override
  String get cpWhatYouDidHint => 'നിങ്ങളുടെ ജോലി, ഉപകരണങ്ങൾ, ഫലങ്ങൾ';

  @override
  String get cpValWhatYouDid => 'ജോലിയുടെ വിവരണം';

  @override
  String get cpPickMonth => 'മാസം തിരഞ്ഞെടുക്കുക.';

  @override
  String get cpStartFuture => 'തുടക്കം ഭാവിയിലാകരുത്.';

  @override
  String get cpEndMissing => 'വിട്ട മാസം തിരഞ്ഞെടുക്കുക, അല്ലെങ്കിൽ \"ഞാൻ ഇപ്പോൾ ഇവിടെയാണ് ജോലി ചെയ്യുന്നത്\" ഓൺ ചെയ്യുക.';

  @override
  String get cpEndBeforeStart => 'അവസാനം തുടക്കത്തിന് മുമ്പാകരുത്.';

  @override
  String get cpEndFuture => 'അവസാനം ഭാവിയിലാകരുത്.';

  @override
  String get cpEducation => 'വിദ്യാഭ്യാസം';

  @override
  String get cpEducationNone => 'ആദ്യം നിങ്ങളുടെ ഏറ്റവും ഉയർന്ന വിദ്യാഭ്യാസം ചേർക്കുക.';

  @override
  String get cpAddEducation => 'വിദ്യാഭ്യാസം ചേർക്കുക';

  @override
  String get cpEditEducation => 'വിദ്യാഭ്യാസം മാറ്റുക';

  @override
  String get cpLevel => 'നിലവാരം';

  @override
  String get cpPickLevel => 'നിങ്ങളുടെ നിലവാരം തിരഞ്ഞെടുക്കുക.';

  @override
  String get cpCourse => 'കോഴ്സ് അല്ലെങ്കിൽ ബിരുദം';

  @override
  String get cpCourseHint => 'ഉദാ. B.Com അല്ലെങ്കിൽ ITI ഇലക്ട്രീഷ്യൻ';

  @override
  String get cpValCourse => 'കോഴ്സ് അല്ലെങ്കിൽ ബിരുദം';

  @override
  String get cpInstitution => 'സ്കൂൾ അല്ലെങ്കിൽ കോളേജ്';

  @override
  String get cpValInstitution => 'സ്കൂളിന്റെയോ കോളേജിന്റെയോ പേര്';

  @override
  String get cpEndYear => 'പൂർത്തിയാക്കിയ വർഷം';

  @override
  String get cpEndYearHelp => 'ഇപ്പോഴും പഠിക്കുകയാണെങ്കിൽ ഒഴിച്ചിടുക.';

  @override
  String get cpYearBad => 'വർഷം നൽകുക.';

  @override
  String get cpYearTooOld => '1950-ന് ശേഷമുള്ള വർഷം നൽകുക.';

  @override
  String get cpYearTooFar => 'ആ വർഷം വളരെ മുന്നിലാണ്.';

  @override
  String get cpStudying => 'ഇപ്പോഴും പഠിക്കുന്നു';

  @override
  String get cpPreferences => 'നിങ്ങൾക്ക് വേണ്ട ജോലികൾ';

  @override
  String cpPreferencesIntro(int max) {
    return '$max വരെ ചേർക്കാം. ഒന്ന് നിർത്താൻ ഓഫ് ചെയ്യുക.';
  }

  @override
  String get cpAddPreference => 'വേണ്ട ജോലി ചേർക്കുക';

  @override
  String get cpEditPreference => 'വേണ്ട ജോലി മാറ്റുക';

  @override
  String get cpWantedJob => 'ഏത് ജോലി വേണം';

  @override
  String get cpWantedJobHint => 'ഉദാ. ഡെലിവറി ഡ്രൈവർ';

  @override
  String get cpValWantedJob => 'വേണ്ട ജോലി';

  @override
  String get cpAnyCity => 'ഏത് നഗരവും';

  @override
  String get cpPreferenceActive => 'ഇപ്പോൾ ഇതാണ് തിരയുന്നത്';

  @override
  String get cpPayNotice => 'ശമ്പളവും ചേരലും';

  @override
  String get cpExpectedSalary => 'മാസം പ്രതീക്ഷിക്കുന്ന ശമ്പളം';

  @override
  String get cpExpectedSalaryHelp => 'പറയാൻ ആഗ്രഹമില്ലെങ്കിൽ ഒഴിച്ചിടുക.';

  @override
  String get cpSalaryTooBig => 'ആ തുക വളരെ കൂടുതലാണ്.';

  @override
  String get cpNotice => 'നോട്ടീസ് കാലയളവ്';

  @override
  String get cpVisibility => 'നിങ്ങളെ ആർക്ക് കണ്ടെത്താം';

  @override
  String get cpVisibleSwitch => 'എന്റെ പ്രൊഫൈൽ തൊഴിലുടമകൾക്ക് കാണിക്കുക';

  @override
  String get cpVisibleHelp =>
      'ഓൺ ആണെങ്കിൽ ഉദ്യോഗാർഥികളെ തിരയുന്ന തൊഴിലുടമകൾക്ക് നിങ്ങളുടെ കരിയർ പ്രൊഫൈൽ കാണാം. ഫോൺ നമ്പറും ഇമെയിലും മറഞ്ഞിരിക്കും. ആദ്യം ഓഫ് ആയിരിക്കും.';

  @override
  String get cpUseSavedResume => 'ഞാൻ സേവ് ചെയ്ത റെസ്യൂമെ ഉപയോഗിക്കുക';

  @override
  String get cpUploadNewResume => 'പുതിയത് അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get dashTitle => 'എന്റെ ഡാഷ്ബോർഡ്';

  @override
  String get dashLine => 'ഒറ്റനോട്ടത്തിൽ നിങ്ങളുടെ ജോലി തിരയൽ';

  @override
  String get dashApplications => 'അപേക്ഷകൾ';

  @override
  String get dashInProgress => 'പുരോഗതിയിൽ';

  @override
  String get dashInterviews => 'അഭിമുഖങ്ങൾ';

  @override
  String get dashOffers => 'ഓഫറുകൾ';

  @override
  String get dashAlerts => 'ജോലി അലേർട്ടുകൾ';

  @override
  String get dashRecentApplications => 'സമീപകാല അപേക്ഷകൾ';

  @override
  String get dashSeeAll => 'എല്ലാം കാണുക';

  @override
  String get dashNoSaved => 'ഒരു ജോലിയിൽ ബുക്ക്മാർക്ക് അമർത്തിയാൽ അത് ഇവിടെ കാണാം.';

  @override
  String get dashVisible => 'തൊഴിലുടമകൾക്ക് നിങ്ങളുടെ പ്രൊഫൈൽ കണ്ടെത്താം';

  @override
  String get dashHidden => 'നിങ്ങളുടെ പ്രൊഫൈൽ തൊഴിലുടമകളിൽ നിന്ന് മറച്ചിരിക്കുന്നു';

  @override
  String get authOr => 'അല്ലെങ്കിൽ';

  @override
  String get authContinueGoogle => 'Google ഉപയോഗിച്ച് തുടരുക';

  @override
  String get authContinueLinkedIn => 'LinkedIn ഉപയോഗിച്ച് തുടരുക';

  @override
  String get authEmailLink => 'എനിക്ക് സൈൻ-ഇൻ ലിങ്ക് ഇമെയിൽ ചെയ്യൂ';

  @override
  String get authEmailLinkHint => 'നിങ്ങളെ ഒരിക്കൽ സൈൻ ഇൻ ചെയ്യിക്കുന്ന ഒരു ലിങ്ക് ഞങ്ങൾ അയയ്ക്കും. പാസ്‌വേഡ് വേണ്ട.';

  @override
  String get authSendLink => 'ലിങ്ക് അയയ്ക്കുക';

  @override
  String get authLinkSent => 'നിങ്ങളുടെ ഇമെയിൽ നോക്കൂ';

  @override
  String authLinkSentBody(String email, int minutes) {
    return '$email ഉപയോഗിക്കുന്ന അക്കൗണ്ട് ഉണ്ടെങ്കിൽ, സൈൻ-ഇൻ ലിങ്ക് വരുന്നുണ്ട്. ഇത് ഒരിക്കൽ, $minutes മിനിറ്റ് പ്രവർത്തിക്കും.';
  }

  @override
  String get authProviderFinishing => 'നിങ്ങളെ സൈൻ ഇൻ ചെയ്യിക്കുന്നു…';

  @override
  String get authProviderFailed => 'സൈൻ ഇൻ പൂർത്തിയായില്ല';

  @override
  String get authProviderStartAgain => 'സൈൻ ഇന്നിലേക്ക് മടങ്ങുക';

  @override
  String get authProviderNoAccount => 'ഈ ഇമെയിലിൽ ഇതുവരെ അക്കൗണ്ട് ഇല്ല. ആദ്യം സൈൻ-അപ്പ് പേജിൽ ഒന്ന് ഉണ്ടാക്കി, പിന്നെ ലിങ്ക് ചെയ്യുക.';

  @override
  String get authMagicTitle => 'നിങ്ങളുടെ ലിങ്ക് വഴി സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get authMagicText => 'ഈ ഫോണിൽ സൈൻ ഇൻ ചെയ്യാൻ ബട്ടൺ അമർത്തുക. ലിങ്ക് ഒരിക്കൽ മാത്രം പ്രവർത്തിക്കും.';

  @override
  String get authMagicButton => 'എന്നെ സൈൻ ഇൻ ചെയ്യിക്കൂ';

  @override
  String get sigTitle => 'പാസ്‌കീകളും Google-ഉം';

  @override
  String get sigIntro => 'നിങ്ങളെ സൈൻ ഇൻ ചെയ്യിക്കാൻ കഴിയുന്ന പാസ്‌കീകളും Google അല്ലെങ്കിൽ LinkedIn അക്കൗണ്ടുകളും.';

  @override
  String get sigPasskeys => 'പാസ്‌കീകൾ';

  @override
  String get sigPasskeysNote => 'വെബ്സൈറ്റിൽ പാസ്‌കീ ചേർക്കുക. ഇവിടെ അതിന്റെ പേര് മാറ്റാം അല്ലെങ്കിൽ നീക്കാം.';

  @override
  String get sigNoPasskeys => 'ഇതുവരെ പാസ്‌കീകൾ ഇല്ല.';

  @override
  String get sigSynced => 'നിങ്ങളുടെ ഉപകരണങ്ങളിൽ സിങ്ക് ചെയ്തു';

  @override
  String get sigOneDevice => 'ഒരു ഉപകരണത്തിൽ';

  @override
  String get sigNeverUsed => 'ഇതുവരെ ഉപയോഗിച്ചിട്ടില്ല';

  @override
  String get sigLinked => 'Google-ഉം LinkedIn-ഉം';

  @override
  String get sigNoLinked => 'ഒന്നും ലിങ്ക് ചെയ്തിട്ടില്ല. ലിങ്ക് ചെയ്യാൻ സൈൻ ഇൻ ചെയ്യുമ്പോൾ Google അല്ലെങ്കിൽ LinkedIn ബട്ടൺ ഉപയോഗിക്കുക.';

  @override
  String get sigRename => 'പേര് മാറ്റുക';

  @override
  String get sigNewName => 'പാസ്‌കീയുടെ പേര്';

  @override
  String get sigRemove => 'നീക്കുക';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" നീക്കണോ?';
  }

  @override
  String get sigRemoveBody => 'ഇനി ഇത് നിങ്ങളെ സൈൻ ഇൻ ചെയ്യിക്കില്ല.';

  @override
  String get blogLike => 'ഇഷ്ടം';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ഇഷ്ടം', one: '$count ഇഷ്ടം', zero: '$count ഇഷ്ടം');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'പോസ്റ്റ് സേവ് ചെയ്യുക';

  @override
  String get blogUnsavePost => 'സേവിൽ നിന്ന് നീക്കുക';

  @override
  String get blogPostSaved => 'പോസ്റ്റ് സേവ് ചെയ്തു';

  @override
  String get blogPostUnsaved => 'സേവിൽ നിന്ന് നീക്കി';

  @override
  String get blogFollow => 'ഫോളോ ചെയ്യുക';

  @override
  String get blogFollowing => 'ഫോളോ ചെയ്യുന്നു';

  @override
  String get blogReportPost => 'പോസ്റ്റിനെക്കുറിച്ച് പരാതിപ്പെടുക';

  @override
  String get blogReportComment => 'കമന്റിനെക്കുറിച്ച് പരാതിപ്പെടുക';

  @override
  String get blogReportAnonymous => 'ആരാണ് പരാതിപ്പെട്ടതെന്ന് എഴുത്തുകാരനെ അറിയിക്കില്ല.';

  @override
  String get blogReportThanks => 'നന്ദി. ഞങ്ങളുടെ ടീം ഇത് പരിശോധിക്കും.';

  @override
  String get blogComments => 'കമന്റുകൾ';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count കമന്റുകൾ', one: '$count കമന്റ്', zero: '$count കമന്റുകൾ');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'കമന്റ് എഴുതുക';

  @override
  String get blogReplyHint => 'മറുപടി എഴുതുക';

  @override
  String get blogPostComment => 'കമന്റ് അയയ്ക്കുക';

  @override
  String get blogReply => 'മറുപടി';

  @override
  String get blogCommentHeld => 'നിങ്ങളുടെ കമന്റ് പരിശോധനയ്ക്കായി കാത്തിരിക്കുന്നു. അതുവരെ നിങ്ങൾക്ക് മാത്രമേ കാണാനാകൂ.';

  @override
  String get blogCommentHeldTag => 'പരിശോധന ബാക്കി';

  @override
  String get blogCommentsEmpty => 'ഇതുവരെ കമന്റുകളില്ല. ആദ്യ കമന്റ് നിങ്ങൾ എഴുതൂ.';

  @override
  String get blogSignInToComment => 'ഇഷ്ടപ്പെടാനും സേവ് ചെയ്യാനും കമന്റ് ചെയ്യാനും ലോഗിൻ ചെയ്യുക.';

  @override
  String blogCommentTooShort(int n) {
    return 'കുറഞ്ഞത് $n അക്ഷരങ്ങൾ എഴുതുക.';
  }

  @override
  String get blogDeleteCommentQ => 'ഈ കമന്റ് ഇല്ലാതാക്കണോ?';

  @override
  String get blogDeleteCommentBody => 'ഇത് എല്ലാവർക്കും നീക്കം ചെയ്യപ്പെടും.';

  @override
  String get blogCommentDeleted => 'കമന്റ് ഇല്ലാതാക്കി';

  @override
  String get blogMoreComments => 'കൂടുതൽ കമന്റുകൾ കാണുക';

  @override
  String get blogMyPosts => 'എന്റെ ബ്ലോഗ് പോസ്റ്റുകൾ';

  @override
  String get blogSavedPosts => 'സേവ് ചെയ്ത പോസ്റ്റുകൾ';

  @override
  String get blogMyPostsIntro => 'നിങ്ങളുടെ പോസ്റ്റുകളും ഓരോന്നിന്റെയും പരിശോധന എവിടെയെത്തി എന്നതും. എഴുതുന്നതും മാറ്റുന്നതും വെബ്സൈറ്റിലാണ്.';

  @override
  String get blogWriteOnWeb => 'വെബ്സൈറ്റിൽ എഴുതുക';

  @override
  String get blogMyPostsEmpty => 'നിങ്ങൾ ഇതുവരെ പോസ്റ്റ് ഒന്നും എഴുതിയിട്ടില്ല';

  @override
  String get blogMyPostsEmptyBody => 'ജോലിയെയും തൊഴിലിനെയും കുറിച്ച് അറിയാവുന്നത് പങ്കിടൂ. ഓരോ പോസ്റ്റും ലൈവ് ആകുന്നതിന് മുമ്പ് പരിശോധിക്കും.';

  @override
  String get blogSavedEmpty => 'ഇതുവരെ സേവ് ചെയ്ത പോസ്റ്റുകളില്ല';

  @override
  String get blogSavedEmptyBody => 'പിന്നീട് വായിക്കാൻ പോസ്റ്റിലെ ബുക്ക്മാർക്ക് അമർത്തുക.';

  @override
  String get blogEditPending => 'നിങ്ങളുടെ പുതിയ മാറ്റം പരിശോധനയ്ക്കായി കാത്തിരിക്കുന്നു. അതുവരെ വായനക്കാർക്ക് പഴയ ടെക്സ്റ്റ് കാണും.';

  @override
  String blogEditRejected(String reason) {
    return 'നിങ്ങളുടെ കഴിഞ്ഞ മാറ്റം അംഗീകരിച്ചില്ല: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'അംഗീകരിച്ചില്ല: $reason';
  }

  @override
  String get blogNewsletter => 'ആഴ്ചതോറുമുള്ള ബ്ലോഗ് ഇമെയിൽ';

  @override
  String blogNewsletterBody(String email) {
    return 'ആഴ്ചയിൽ ഒരിക്കൽ, മികച്ച പുതിയ പോസ്റ്റുകൾ $email ലേക്ക്.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'ഇത് ലഭിക്കാൻ ഒരു ഇമെയിൽ വിലാസം ചേർത്ത് സ്ഥിരീകരിക്കുക.';

  @override
  String get blogNewsletterOn => 'നിങ്ങൾക്ക് ആഴ്ചതോറുമുള്ള ബ്ലോഗ് ഇമെയിൽ ലഭിക്കും.';

  @override
  String get blogNewsletterOff => 'ആഴ്ചതോറുമുള്ള ബ്ലോഗ് ഇമെയിൽ ഓഫ് ചെയ്തു.';

  @override
  String get matchForYou => 'നിങ്ങൾക്കുള്ള ജോലികൾ';

  @override
  String get matchForYouLine => 'നിങ്ങളുടെ കഴിവുകൾ, ആഗ്രഹിക്കുന്ന ജോലി, അടുത്തിടെ കണ്ടവ എന്നിവയിൽ നിന്ന് തിരഞ്ഞെടുത്തവ.';

  @override
  String get matchThin => 'നിങ്ങളുടെ കഴിവുകളും ആഗ്രഹിക്കുന്ന ജോലിയും ചേർത്താൽ ഞങ്ങൾ ജോലികൾ തിരഞ്ഞെടുക്കും.';

  @override
  String get matchThinAction => 'പ്രൊഫൈൽ പൂരിപ്പിക്കുക';

  @override
  String get matchNone => 'ഇപ്പോൾ നിങ്ങളുടെ പ്രൊഫൈലിന് ചേരുന്ന ജോലിയില്ല. ദിവസവും പുതിയവ വരുന്നു.';

  @override
  String get matchHide => 'താൽപ്പര്യമില്ല';

  @override
  String get matchHidden => 'മറച്ചു. ഇനി കാണില്ല.';

  @override
  String matchScore(int score) {
    return '$score% പൊരുത്തം';
  }

  @override
  String matchWhySkills(int count) {
    return 'ചേരുന്ന കഴിവുകൾ: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" നോട് ചേരുന്നു';
  }

  @override
  String matchWhyCity(String name) {
    return '$nameൽ';
  }

  @override
  String get matchWhyRemote => 'വീട്ടിൽ നിന്ന് ജോലി';

  @override
  String get matchWhySalary => 'നിങ്ങൾ ചോദിച്ച ശമ്പളം';

  @override
  String matchWhyType(String name) {
    return '$name, നിങ്ങൾ ആഗ്രഹിച്ചതുപോലെ';
  }

  @override
  String get matchWhyExperience => 'നിങ്ങളുടെ പരിചയത്തിന് ചേരുന്നത്';

  @override
  String get matchWhyBehaviour => 'നിങ്ങൾ കണ്ട ജോലികൾ പോലെ';

  @override
  String get matchInvites => 'അപേക്ഷിക്കാനുള്ള ക്ഷണങ്ങൾ';

  @override
  String get matchInvitesLine => 'നിങ്ങളുടെ പ്രൊഫൈൽ കണ്ട് നിങ്ങൾ അപേക്ഷിക്കണമെന്ന് ആഗ്രഹിക്കുന്ന കമ്പനികൾ.';

  @override
  String get matchNoInvites => 'ഇതുവരെ ക്ഷണങ്ങളില്ല';

  @override
  String get matchNoInvitesBody => '\"തൊഴിലുടമകൾക്ക് എന്റെ പ്രൊഫൈൽ കാണാം\" ഓണാക്കി കഴിവുകൾ പുതുക്കി വയ്ക്കുക.';

  @override
  String get matchAccept => 'സ്വീകരിക്കുക';

  @override
  String get matchDecline => 'നിരസിക്കുക';

  @override
  String get matchStatusPending => 'നിങ്ങളുടെ മറുപടിക്കായി';

  @override
  String get matchStatusAccepted => 'സ്വീകരിച്ചു';

  @override
  String get matchStatusDeclined => 'നിരസിച്ചു';

  @override
  String matchProfileViews(int count, int days) {
    return 'കഴിഞ്ഞ $days ദിവസത്തിൽ നിങ്ങളുടെ പ്രൊഫൈൽ തുറന്ന കമ്പനികൾ: $count';
  }

  @override
  String get matchPicked => 'നിങ്ങൾക്കായി തിരഞ്ഞെടുത്തവ';

  @override
  String get matchPopular => 'നിങ്ങളുടെ അടുത്ത് ജനപ്രിയം';

  @override
  String updateForceTitle(String siteName) {
    return 'തുടരാൻ $siteName അപ്ഡേറ്റ് ചെയ്യുക';
  }

  @override
  String get updateSoftTitle => 'പുതിയ പതിപ്പ് തയ്യാർ';

  @override
  String get updateMessage => 'തിരുത്തലുകളും പുതിയ ഫീച്ചറുകളുമായി പുതിയ പതിപ്പ് തയ്യാർ.';

  @override
  String get updateForceNote => 'ഈ പതിപ്പ് ഇനി പ്രവർത്തിക്കില്ല. ഒരു മിനിറ്റ് എടുക്കും.';

  @override
  String get updateNow => 'ഇപ്പോൾ അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get updateLater => 'പിന്നീട്';

  @override
  String get updateStoreFailed => 'ആപ്പ് സ്റ്റോർ തുറക്കാനായില്ല. അവിടെനിന്ന് ആപ്പ് അപ്ഡേറ്റ് ചെയ്യുക.';

  @override
  String get accEarnToolUse => 'ലോഗിൻ ചെയ്തിരിക്കുമ്പോൾ ഏതെങ്കിലും സൗജന്യ ടൂൾ ഉപയോഗിക്കുക. ഓരോ ടൂളും ദിവസത്തിൽ ഒരിക്കൽ കോയിൻ നൽകും.';

  @override
  String get accEarnShareVisit => 'നിങ്ങൾ ഷെയർ ചെയ്ത ലിങ്ക് ആരെങ്കിലും തുറക്കുമ്പോൾ കോയിൻ കിട്ടും. നിങ്ങളുടെ സ്വന്തം സന്ദർശനങ്ങൾ കണക്കാക്കില്ല.';

  @override
  String get accEarnProfile => 'പ്രൊഫൈലിന്റെ എല്ലാ ഭാഗവും പൂരിപ്പിക്കുക. ഒരിക്കൽ കോയിൻ കിട്ടും.';

  @override
  String get accEarnFirstPost => 'നിങ്ങളുടെ ആദ്യ പരസ്യമോ ജോലിയോ ഇടുക. ഒരിക്കൽ കോയിൻ കിട്ടും.';

  @override
  String get accUseTools => 'ടൂളുകൾ കാണുക';

  @override
  String get accEditProfile => 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get accPostNow => 'ഇപ്പോൾ പോസ്റ്റ് ചെയ്യുക';

  @override
  String accUsedWeek(int used, int cap) {
    return 'ഈ ആഴ്ച $cap ൽ $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'പുതിയ അക്കൗണ്ടുകൾ $date മുതൽ കോയിൻ നേടിത്തുടങ്ങും. ഇത് വ്യാജ അക്കൗണ്ടുകളെ അകറ്റി നിർത്തുന്നു.';
  }

  @override
  String get accFrozenSpend => 'കോയിൻ ചെലവാക്കുന്നതും നിർത്തിവെച്ചിരിക്കുന്നു.';

  @override
  String accRefundedAgo(String ago) {
    return 'ഉപയോഗിക്കാത്ത ദിവസങ്ങളുടെ കോയിൻ തിരികെ · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'ടീം തിരിച്ചെടുത്തു · $ago';
  }

  @override
  String get accRefundNote => 'അൺലോക്ക് തീരുന്നതിന് മുമ്പ് പോസ്റ്റ് നീക്കിയാൽ, ഉപയോഗിക്കാത്ത കോയിൻ തിരികെ വരും.';

  @override
  String get shopPerkBoost => 'ബൂസ്റ്റ് ചെയ്തു';

  @override
  String get shopPerkBump => 'മുകളിലേക്ക് കൊണ്ടുവന്നു';

  @override
  String get shopPerkHighlight => 'ഹൈലൈറ്റ് ചെയ്തു';

  @override
  String get shopPerkJob => 'ഫീച്ചർ ചെയ്ത ജോലി';

  @override
  String get shopPerkLocalJob => 'ഫീച്ചർ ചെയ്ത പ്രാദേശിക ജോലി';

  @override
  String get shopPerkExtraPost => 'ഒരു അധിക സൗജന്യ പോസ്റ്റ്';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date വരെ';
  }

  @override
  String get shopPickPost => 'ഏത് പോസ്റ്റ്?';

  @override
  String get shopNoPosts => 'ഇത് ഇടാൻ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get shopNoPostsBody => 'ആദ്യം പോസ്റ്റ് ചെയ്യുക, പിന്നെ ഇവിടെ തിരികെ വരൂ.';

  @override
  String get shopPickSection => 'ഏത് വിഭാഗത്തിലാണ് ഒരു സൗജന്യ പോസ്റ്റ് കൂടി വേണ്ടത്?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed ൽ $left സൗജന്യം ബാക്കി',
      one: '$allowed ൽ $left സൗജന്യം ബാക്കി',
      zero: 'എല്ലാ $allowed സൗജന്യ പോസ്റ്റുകളും ഉപയോഗിച്ചു',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'ബാക്കിയുള്ള സൗജന്യ പോസ്റ്റുകൾ';

  @override
  String shopDoneUntil(String date) {
    return 'കഴിഞ്ഞു. ഇത് $date വരെ പ്രവർത്തിക്കും.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'ഇതിന്: $title';
  }

  @override
  String perfHead(int days) {
    return 'കഴിഞ്ഞ $days ദിവസത്തെ നിങ്ങളുടെ കണക്ക്';
  }

  @override
  String get perfLive => 'ലൈവ്';

  @override
  String get perfViews => 'കാഴ്ചകൾ';

  @override
  String get perfChats => 'ചാറ്റുകൾ';

  @override
  String get perfAnswered => 'മറുപടി നൽകിയവ';

  @override
  String get perfReplyTime => 'സാധാരണ മറുപടി സമയം';

  @override
  String get perfNumbers => 'നമ്പർ കണ്ടവ';

  @override
  String get perfOffers => 'ഓഫറുകൾ';

  @override
  String get perfSold => 'ഇവിടെ വിറ്റു';

  @override
  String get perfCalls => 'കോൾ & WhatsApp';

  @override
  String get perfInterested => 'താൽപ്പര്യം കാണിച്ചവർ';

  @override
  String get perfFilled => 'നിറഞ്ഞു';

  @override
  String get perfMin => 'മിനി';

  @override
  String get perfHours => 'മണി';

  @override
  String get perfTip => 'ഒരു മണിക്കൂറിനുള്ളിൽ മറുപടി നൽകിയാൽ കൂടുതൽ പേർ സംസാരിക്കും.';

  @override
  String get gamesShare => 'പങ്കിടുക';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site-ൽ എന്നോടൊപ്പം $game കളിക്കൂ: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'നിങ്ങളുടെ പ്രോപ്പർട്ടിയെക്കുറിച്ച് പറയൂ';

  @override
  String get adsTitleHintProperty => 'തരം, വലിപ്പം, സ്ഥലം, ഉദാ. ബാനറിൽ 2 BHK ഫ്ലാറ്റ്';

  @override
  String get adsDescriptionHintProperty => 'വലിപ്പം, നില, ദിശ, പാർക്കിംഗ്, വെള്ളം, അടുത്തുള്ളവ';

  @override
  String get adsStepDetailsHeadService => 'നിങ്ങളുടെ സേവനത്തെക്കുറിച്ച് പറയൂ';

  @override
  String get adsTitleHintService => 'സേവനവും നിങ്ങൾ ജോലി ചെയ്യുന്ന സ്ഥലങ്ങളും';

  @override
  String get adsDescriptionHintService => 'നിങ്ങൾ എന്ത് ചെയ്യുന്നു, പരിചയം, സമയം, നിരക്ക്';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date അല്ലെങ്കിൽ അതിനുശേഷം ആയിരിക്കണം.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date അല്ലെങ്കിൽ അതിനുമുമ്പ് ആയിരിക്കണം.';
  }

  @override
  String get adsShare => 'ഷെയർ ചെയ്യൂ';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site-ൽ $title: $link';
  }

  @override
  String get adsCopyLink => 'ലിങ്ക് പകർത്തൂ';

  @override
  String get adsFilters => 'ഫിൽട്ടറുകൾ';

  @override
  String adsFiltersOn(int count) {
    return 'ഫിൽട്ടറുകൾ ($count)';
  }

  @override
  String get adsFilterCategory => 'വിഭാഗം';

  @override
  String adsFilterAllIn(String vertical) {
    return 'എല്ലാ $vertical';
  }

  @override
  String get adsFilterPrice => 'വില';

  @override
  String get adsFilterMin => 'കുറഞ്ഞത്';

  @override
  String get adsFilterMax => 'കൂടിയത്';

  @override
  String get adsFilterPostedBy => 'ആര് ഇട്ടു';

  @override
  String get adsFilterPosted => 'എപ്പോൾ ഇട്ടു';

  @override
  String get adsFilterAnyTime => 'എപ്പോഴും';

  @override
  String get adsFilterClear => 'എല്ലാം മായ്ക്കൂ';

  @override
  String get adsFilterShow => 'ഫലങ്ങൾ കാണൂ';

  @override
  String get adsFilterRangeBad => 'കുറഞ്ഞത് കൂടിയതിനേക്കാൾ കൂടുതലാകരുത്.';

  @override
  String get adsFilterPickSection => 'വിവരങ്ങൾ കൊണ്ട് ഫിൽട്ടർ ചെയ്യാൻ മുകളിൽ ഒരു വിഭാഗം തിരഞ്ഞെടുക്കൂ.';

  @override
  String adsMoreNear(String city) {
    return '$city അടുത്ത് കൂടുതൽ പരസ്യങ്ങൾ';
  }

  @override
  String get adsMoreNearBody => 'ആദ്യം അടുത്തുള്ള നഗരങ്ങൾ, പിന്നെ ഇന്ത്യ മുഴുവൻ.';

  @override
  String get adsTakePhoto => 'ഫോട്ടോ എടുക്കൂ';

  @override
  String adsSearchField(String field) {
    return '$field തിരയുക';
  }

  @override
  String get adsPickerNoMatch => 'ഒന്നും കിട്ടിയില്ല. മറ്റൊരു സ്പെല്ലിങ് നോക്കൂ.';

  @override
  String get adsSellFaster => 'വേഗം വിൽക്കൂ';

  @override
  String get adsSellFasterBody => 'കോയിനുകൾ കൊണ്ട് ഈ പരസ്യം ഫീച്ചർ ചെയ്യൂ: കുറച്ച് ദിവസം ഇത് മറ്റുള്ളവയ്ക്ക് മുകളിൽ കാണും.';

  @override
  String get adsBoostWithCoins => 'കോയിനുകൾ കൊണ്ട് ബൂസ്റ്റ് ചെയ്യൂ';

  @override
  String get adsYourAd => 'നിങ്ങളുടെ പരസ്യം';

  @override
  String get adsPostJobsSub => 'തൊഴിലുടമകൾക്ക്: ജീവനക്കാരെ നിയമിക്കൂ';

  @override
  String get adsPostLocalSub => 'ദിവസ, പാർട്ട് ടൈം അല്ലെങ്കിൽ വീട്ടു ജോലി';

  @override
  String get adsNeedEmployer => 'ജോലി പോസ്റ്റ് ചെയ്യാൻ തൊഴിലുടമ അക്കൗണ്ട് വേണം';

  @override
  String get adsNeedEmployerBody =>
      'നിങ്ങളുടെ അക്കൗണ്ട് തൊഴിലുടമ അക്കൗണ്ട് അല്ല. ജോലികൾ പോസ്റ്റ് ചെയ്യാനും അപേക്ഷകരെ കാണാനും തൊഴിലുടമ അക്കൗണ്ടിൽ സൈൻ അപ്പ് ചെയ്യൂ. ഡ്രൈവർ, ഹെൽപ്പർ പോലുള്ള ലോക്കൽ ജോലികൾക്ക് ലോക്കൽ ജോലി പോസ്റ്റ് ചെയ്യൂ.';

  @override
  String get adsEmployerOnWeb => 'കരിയർ ജോലികൾ വെബ്സൈറ്റിലാണ് പോസ്റ്റ് ചെയ്യുന്നത്, അവിടെത്തന്നെ അപേക്ഷകരെയും കാണാം.';

  @override
  String get adsOpenWebsite => 'വെബ്സൈറ്റ് തുറക്കൂ';
}
