// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get commonBack => 'பின்செல்';

  @override
  String get commonCancel => 'ரத்து';

  @override
  String get commonTryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get commonLoading => 'ஏற்றுகிறது';

  @override
  String get commonLogIn => 'உள்நுழை';

  @override
  String get commonCreateAccount => 'கணக்கை உருவாக்கு';

  @override
  String get commonSave => 'சேமி';

  @override
  String get commonDelete => 'நீக்கு';

  @override
  String get commonClose => 'மூடு';

  @override
  String get commonGoHome => 'முகப்புக்குச் செல்';

  @override
  String get commonShowAll => 'அனைத்தையும் காட்டு';

  @override
  String get commonVerified => 'சரிபார்க்கப்பட்டது';

  @override
  String get commonVerify => 'சரிபார்';

  @override
  String get commonSomethingWrong => 'எங்கள் பக்கத்தில் ஏதோ தவறு நடந்தது';

  @override
  String get commonNotFound => 'கிடைக்கவில்லை';

  @override
  String get commonOffline => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள்';

  @override
  String get commonCouldNotLoad => 'இதை ஏற்ற முடியவில்லை';

  @override
  String get commonLoadMoreFailed => 'மேலும் ஏற்ற முடியவில்லை. மீண்டும் முயலவும்';

  @override
  String get commonPageNotFound => 'பக்கம் கிடைக்கவில்லை';

  @override
  String get commonPageNotFoundBody => 'இந்த இணைப்பு பழையதாக அல்லது தவறாக டைப் செய்யப்பட்டதாக இருக்கலாம்.';

  @override
  String get commonMaintenance => 'சில நிமிடங்களில் திரும்பி வருவோம்.';

  @override
  String get apiUploadFailed => 'பதிவேற்றம் தோல்வியடைந்தது. மீண்டும் முயலவும்.';

  @override
  String get apiFileLoadFailed => 'கோப்பை ஏற்ற முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get apiTimeout => 'சர்வர் பதிலளிக்க அதிக நேரம் எடுத்தது. மீண்டும் முயலவும்.';

  @override
  String get apiNoConnection => 'சர்வரை அடைய முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்க்கவும்.';

  @override
  String get fmtJustNow => 'சற்று முன்';

  @override
  String fmtMinAgo(int n) {
    return '$n நிமி. முன்';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n மணி முன்';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n நாள் முன்';
  }

  @override
  String get fmtMonths => 'ஜன,பிப்,மார்,ஏப்,மே,ஜூன்,ஜூலை,ஆக,செப்,அக்,நவ,டிச';

  @override
  String get fmtFresher => 'ஃப்ரெஷர்';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ ஆண்டுகள்';
  }

  @override
  String fmtYears(int n) {
    return '$n ஆண்டுகள்';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max ஆண்டுகள்';
  }

  @override
  String valEnter(String label) {
    return '$label உள்ளிடவும்.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label குறைந்தது $min எழுத்துகள் இருக்க வேண்டும்.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label அதிகபட்சம் $max எழுத்துகள் இருக்கலாம்.';
  }

  @override
  String get valYourName => 'உங்கள் பெயர்';

  @override
  String get valEmailEmpty => 'உங்கள் மின்னஞ்சலை உள்ளிடவும்.';

  @override
  String get valEmailLong => 'இந்த மின்னஞ்சல் மிக நீளமாக உள்ளது.';

  @override
  String get valEmailBad => 'சரியான மின்னஞ்சலை உள்ளிடவும், எ.கா. name@example.com.';

  @override
  String get valPhoneEmpty => 'உங்கள் மொபைல் எண்ணை உள்ளிடவும்.';

  @override
  String valPhoneBad(String example) {
    return 'சரியான மொபைல் எண்ணை உள்ளிடவும், எ.கா. $example.';
  }

  @override
  String get valPasswordEmpty => 'கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String valPasswordMin(int n) {
    return 'குறைந்தது $n எழுத்துகளைப் பயன்படுத்தவும்.';
  }

  @override
  String valPasswordMax(int n) {
    return 'அதிகபட்சம் $n எழுத்துகளைப் பயன்படுத்தவும்.';
  }

  @override
  String get valPasswordRepeat => 'ஒரே எழுத்தைத் திரும்பத் திரும்பப் போடாமல், பல எழுத்துகளைக் கலந்து பயன்படுத்தவும்.';

  @override
  String get valLoginPasswordEmpty => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get valLoginWrong => 'மின்னஞ்சல், மொபைல் எண் அல்லது கடவுச்சொல் தவறு.';

  @override
  String get valIdentifierEmpty => 'உங்கள் மின்னஞ்சல் அல்லது மொபைல் எண்ணை உள்ளிடவும்.';

  @override
  String get valIdentifierLong => 'உங்கள் மின்னஞ்சல் அல்லது மொபைல் எண் அதிகபட்சம் 254 எழுத்துகள் இருக்கலாம்.';

  @override
  String get valOtpEmpty => 'குறியீட்டை உள்ளிடவும்.';

  @override
  String valOtpBad(int n) {
    return '$n இலக்க குறியீட்டை உள்ளிடவும்.';
  }

  @override
  String attrAsText(String label) {
    return '$label உரையாக உள்ளிடவும்.';
  }

  @override
  String attrAsNumber(String label) {
    return '$label எண்ணாக உள்ளிடவும்.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label ஆண்டாக உள்ளிடவும், எ.கா. $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$label இலிருந்து, வரை என உள்ளிடவும்.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label எண்களாக உள்ளிடவும்.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label இல், \"இலிருந்து\" என்பது \"வரை\" ஐ விட அதிகமாக இருக்கக் கூடாது.';
  }

  @override
  String attrPickOne(String label) {
    return '$label க்கான விருப்பங்களில் ஒன்றைத் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String attrPickListed(String label) {
    return '$label க்கு பட்டியலில் உள்ள விருப்பங்களை மட்டும் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String attrYesNo(String label) {
    return '$label க்கு ஆம் அல்லது இல்லை என்பதைத் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String attrAsDate(String label) {
    return '$label தேதியாக உள்ளிடவும்.';
  }

  @override
  String attrPick(String label) {
    return '$label தேர்ந்தெடுக்கவும்.';
  }

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navJobs => 'வேலைகள்';

  @override
  String get navPost => 'போஸ்ட்';

  @override
  String get navChats => 'சாட்கள்';

  @override
  String get navAccount => 'கணக்கு';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count படிக்காதவை';
  }

  @override
  String get accountNotSignedIn => 'நீங்கள் உள்நுழையவில்லை';

  @override
  String get accountSignInPitch => 'விண்ணப்பிக்க, விளம்பரங்களைச் சேமிக்க மற்றும் சாட் செய்ய உள்நுழையவும்.';

  @override
  String get accountMyApplications => 'என் விண்ணப்பங்கள்';

  @override
  String get accountSavedJobs => 'சேமித்த வேலைகள்';

  @override
  String get accountSavedAds => 'சேமித்த விளம்பரங்கள்';

  @override
  String get accountMyAds => 'என் விளம்பரங்கள்';

  @override
  String get accountMyLocalJobs => 'என் உள்ளூர் வேலைகள்';

  @override
  String get accountHelp => 'உதவி மற்றும் ஆதரவு';

  @override
  String get accountSafety => 'பாதுகாப்பு குறிப்புகள்';

  @override
  String get accountDisclaimer => 'பொறுப்புத் துறப்பு மற்றும் ஆதாரங்கள்';

  @override
  String get accountPrivacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get accountTerms => 'விதிமுறைகள்';

  @override
  String get accountProfile => 'சுயவிவரம்';

  @override
  String get accountRewards => 'நாணயங்கள் மற்றும் வெகுமதிகள்';

  @override
  String get accountContact => 'போன் மற்றும் மின்னஞ்சல்';

  @override
  String get accountPassword => 'கடவுச்சொல்';

  @override
  String get accountSessions => 'நீங்கள் உள்நுழைந்துள்ள இடங்கள்';

  @override
  String get accountNotifications => 'அறிவிப்புகள்';

  @override
  String get accountPrivacy => 'தனியுரிமை';

  @override
  String get accountDelete => 'கணக்கை நீக்கு';

  @override
  String get accountSignOut => 'வெளியேறு';

  @override
  String get accountSignOutQ => 'வெளியேறவா?';

  @override
  String get accountSignOutBody => 'எப்போது வேண்டுமானாலும் மீண்டும் உள்நுழையலாம்.';

  @override
  String get accountSignedOut => 'வெளியேறிவிட்டீர்கள்';

  @override
  String get accountAppearance => 'தோற்றம்';

  @override
  String get accountThemeAuto => 'ஆட்டோ';

  @override
  String get accountThemeLight => 'லைட்';

  @override
  String get accountThemeDark => 'டார்க்';

  @override
  String get accountLanguage => 'மொழி';

  @override
  String get accountLanguageSystem => 'ஆட்டோ';

  @override
  String accountUnreadTooltip(int count) {
    return 'கணக்கு, $count படிக்காத அறிவிப்புகள்';
  }

  @override
  String get pushTitle => 'இந்தச் சாதனத்தில் அறிவிப்புகள்';

  @override
  String get pushOffBody => 'புதிய மெசேஜ், விண்ணப்பம், அலர்ட் பற்றி இங்கேயே அறியுங்கள், ஆப் மூடியிருந்தாலும்.';

  @override
  String get pushOnBody => 'இயக்கத்தில் உள்ளது. கீழே ஆப் பகுதியில் டிக் செய்த எல்லா தலைப்புகளும் இந்தச் சாதனத்தில் தோன்றும்.';

  @override
  String get pushTurnOn => 'இயக்கு';

  @override
  String get pushTurnOff => 'நிறுத்து';

  @override
  String get pushBlocked => 'இந்த போனில் QuikJob அறிவிப்புகள் நிறுத்தப்பட்டுள்ளன. போன் அமைப்புகளில் அனுமதிக்கவும்.';

  @override
  String get pushOpenSettings => 'போன் அமைப்புகளைத் திற';

  @override
  String get pushFailed => 'இதை மாற்ற முடியவில்லை. இணைய இணைப்பைப் பார்த்து மீண்டும் முயலவும்.';

  @override
  String get notifTitle => 'அறிவிப்புகள்';

  @override
  String get notifLoginTitle => 'உங்கள் அறிவிப்புகளைப் பார்க்க உள்நுழையவும்';

  @override
  String get notifEmptyBody => 'உங்கள் விளம்பரங்கள், உள்ளூர் வேலைகள், விண்ணப்பங்கள், ஆஃபர்கள் மற்றும் நாணயங்கள் பற்றிய அப்டேட்கள் இங்கே தோன்றும்.';

  @override
  String get notifNothingUnread => 'படிக்காதவை எதுவும் இல்லை';

  @override
  String get notifReadEverything => 'எல்லாவற்றையும் படித்துவிட்டீர்கள்.';

  @override
  String get notifEmptyTitle => 'இன்னும் அறிவிப்புகள் இல்லை';

  @override
  String get notifMarkAllRead => 'அனைத்தையும் படித்ததாகக் குறி';

  @override
  String get notifSettings => 'அறிவிப்பு அமைப்புகள்';

  @override
  String notifUnreadCount(int count) {
    return '$count படிக்காதவை';
  }

  @override
  String get notifAll => 'அனைத்தும்';

  @override
  String get notifUnread => 'படிக்காதவை';

  @override
  String get notifToday => 'இன்று';

  @override
  String get notifEarlier => 'முன்பு';

  @override
  String attrAtLeast(String label, String value) {
    return '$label குறைந்தது $value ஆக இருக்க வேண்டும்.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label அதிகபட்சம் $value ஆக இருக்கலாம்.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName புதுப்பிக்கப்படுகிறது';
  }

  @override
  String get adsBuySellRent => 'வாங்க, விற்க, வாடகைக்கு';

  @override
  String get adsSearchHint => 'கார், போன், வீடு தேடுங்கள்…';

  @override
  String get adsClearSearch => 'தேடலை அழி';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விளம்பரங்கள்',
      one: '$count விளம்பரம்',
      zero: '$count விளம்பரங்கள்',
    );
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'பொருந்தும் விளம்பரங்கள் இல்லை';

  @override
  String get adsNoMatchBody => 'வேறு தேடலை அல்லது குறைவான ஃபில்டர்களை முயலவும்.';

  @override
  String get adsSold => 'விற்கப்பட்டது';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago போஸ்ட் செய்யப்பட்டது · $views பார்வைகள்';
  }

  @override
  String get adsKeyDetails => 'முக்கிய விவரங்கள்';

  @override
  String get adsDescription => 'விளக்கம்';

  @override
  String get adsSeller => 'விற்பனையாளர்';

  @override
  String get adsSafetyTip =>
      'பாதுகாப்பாக இருங்கள்: பொது இடத்தில் சந்தித்து, பணம் கொடுக்கும் முன் பொருளைச் சரிபார்க்கவும். சந்திக்காத ஒருவருக்கு ஆன்லைனில் முன்பணம் ஒருபோதும் செலுத்த வேண்டாம்.';

  @override
  String get adsSimilar => 'இதுபோன்ற விளம்பரங்கள்';

  @override
  String adsPhotoOf(int n, int total) {
    return 'புகைப்படம் $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date முதல் உறுப்பினர்';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நேரலை விளம்பரங்கள்',
      one: '$count நேரலை விளம்பரம்',
      zero: '$count நேரலை விளம்பரங்கள்',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'போன் சரிபார்க்கப்பட்டது';

  @override
  String get adsSavedMsg => 'சேமிக்கப்பட்டது';

  @override
  String get adsNoNumber => 'இந்த விற்பனையாளர் எண்ணைப் பகிரவில்லை. அதற்குப் பதிலாக சாட் செய்யுங்கள்.';

  @override
  String adsCallNumber(String phone) {
    return '$phone அழை';
  }

  @override
  String get adsRemoveFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கு';

  @override
  String get adsCall => 'அழை';

  @override
  String get adsChat => 'சாட்';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விளம்பரங்கள்',
      one: '$count விளம்பரம்',
      zero: '$count விளம்பரங்கள்',
    );
    return '$_temp0 · நிர்வகிக்கவும், புதுப்பிக்கவும், விற்றதாகக் குறிக்கவும்';
  }

  @override
  String get adsMyAdsIntro => 'உங்கள் விளம்பரங்களைப் போஸ்ட் செய்யுங்கள், நிர்வகியுங்கள், புதுப்பியுங்கள்';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" விரைவில் காலாவதியாகும்';
  }

  @override
  String get adsRenewToKeep => 'பட்டியலில் தொடர இலவசமாகப் புதுப்பிக்கவும்.';

  @override
  String get adsPostAnAd => 'விளம்பரம் போஸ்ட் செய்';

  @override
  String get adsNothingHere => 'இங்கே எதுவும் இல்லை';

  @override
  String get adsNoneYet => 'நீங்கள் இன்னும் விளம்பரம் போஸ்ட் செய்யவில்லை';

  @override
  String get adsSoldEmpty => 'விற்றதாக நீங்கள் குறிக்கும் விளம்பரங்கள் இங்கே தோன்றும்.';

  @override
  String get adsStatusEmpty => 'இந்த நிலையில் விளம்பரங்கள் இல்லை. வேறு டேபைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get adsNoneYetBody => 'விளம்பரம் போஸ்ட் செய்யுங்கள்: இது இலவசம், ஒரு நிமிடம் போதும்.';

  @override
  String get adsShowAll => 'எல்லா விளம்பரங்களையும் காட்டு';

  @override
  String get adsActPublish => 'வெளியிடு';

  @override
  String get adsActPublishDone => 'அனுப்பப்பட்டது. விரைவான சரிபார்ப்புக்குப் பிறகு நேரலைக்கு வரும்.';

  @override
  String get adsActRenew => 'இலவசமாகப் புதுப்பி';

  @override
  String get adsActRenewDone => 'புதுப்பிக்கப்பட்டது.';

  @override
  String get adsActSold => 'விற்றதாகக் குறி';

  @override
  String get adsActSoldDone => 'விற்றதாகக் குறிக்கப்பட்டது.';

  @override
  String get adsActRented => 'வாடகைக்கு விட்டதாகக் குறி';

  @override
  String get adsActRentedDone => 'வாடகைக்கு விட்டதாகக் குறிக்கப்பட்டது.';

  @override
  String get adsActPause => 'இப்போதைக்கு மறை';

  @override
  String get adsActPauseDone => 'மறைக்கப்பட்டது. நீங்கள் மட்டுமே பார்க்க முடியும்.';

  @override
  String get adsActResume => 'மீண்டும் காட்டு';

  @override
  String get adsActResumeDone => 'மீண்டும் தெரிகிறது.';

  @override
  String get adsActDeleteDone => 'நீக்கப்பட்டது.';

  @override
  String get adsDeleteQ => 'இந்த விளம்பரத்தை நீக்கவா?';

  @override
  String get adsDeleteBody =>
      'இது வாங்குபவர்களிடமிருந்து உடனே நீக்கப்படும், மீண்டும் கொண்டுவர முடியாது. நீக்கப்பட்ட விளம்பரமும் உங்கள் இலவச விளம்பரங்களில் கணக்கிடப்படும்.';

  @override
  String get adsKeepIt => 'வைத்திரு';

  @override
  String get adsDeleteAd => 'விளம்பரத்தை நீக்கு';

  @override
  String get adsMarkSoldQ => 'விற்றதாகக் குறிக்கவா?';

  @override
  String get adsMarkRentedQ => 'வாடகைக்கு விட்டதாகக் குறிக்கவா?';

  @override
  String get adsSoldWhere => 'எங்கே விற்றது? அடுத்த முறை சிறந்த வாங்குபவர்களைக் காட்ட இது உதவும்.';

  @override
  String adsEditToFix(String problems) {
    return '$problems சரிசெய்ய விளம்பரத்தைத் திருத்தவும்.';
  }

  @override
  String get adsNoCity => 'இன்னும் நகரம் இல்லை';

  @override
  String adsPostedAgo(String ago) {
    return '$ago போஸ்ட் செய்யப்பட்டது';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago உருவாக்கப்பட்டது';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count பார்வைகள்', one: '$count பார்வை', zero: '$count பார்வைகள்');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count சாட்கள்', one: '$count சாட்', zero: '$count சாட்கள்');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count சேமிப்புகள்', one: '$count சேமிப்பு', zero: '$count சேமிப்புகள்');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'இன்று காலாவதியாகும்';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்களில் காலாவதியாகும்',
      one: '$count நாளில் காலாவதியாகும்',
      zero: '$count நாட்களில் காலாவதியாகும்',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count நாட்கள் நேரலையில்',
      one: 'இன்னும் $count நாள் நேரலையில்',
      zero: 'இன்னும் $count நாட்கள் நேரலையில்',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'எங்கள் குழுவால் நீக்கப்பட்டது.';

  @override
  String get adsFixAndPublish => 'சரிசெய்து மீண்டும் வெளியிடவும்.';

  @override
  String get adsPendingNote => 'புதிய விளம்பரங்களை எங்கள் குழு விரைவாகச் சரிபார்க்கும். நேரலைக்கு வந்ததும் தெரிவிப்போம்.';

  @override
  String get adsEdit => 'திருத்து';

  @override
  String get adsPickCategory => 'ஒரு வகையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get adsLabelTitle => 'விளம்பரத் தலைப்பு';

  @override
  String get adsLabelDescription => 'விவரம்';

  @override
  String get adsPhotosUploading => 'புகைப்படங்கள் பதிவேறும் வரை காத்திருக்கவும்.';

  @override
  String get adsPhotosFailed => 'பதிவேறாத புகைப்படங்களை நீக்கவும் அல்லது மீண்டும் சேர்க்கவும்.';

  @override
  String adsPhotosMax(int max) {
    return 'அதிகபட்சம் $max புகைப்படங்கள் சேர்க்கவும்.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'குறைந்தது $count புகைப்படங்கள் சேர்க்கவும்.',
      one: 'குறைந்தது $count புகைப்படம் சேர்க்கவும்.',
      zero: 'குறைந்தது $count புகைப்படங்கள் சேர்க்கவும்.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'விலையை உள்ளிடவும்.';

  @override
  String get adsPickCity => 'பட்டியலிலிருந்து ஒரு நகரத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get adsStepCategory => 'வகை';

  @override
  String get adsStepCategoryHead => 'நீங்கள் எதைப் போஸ்ட் செய்கிறீர்கள்?';

  @override
  String get adsStepDetails => 'விவரங்கள்';

  @override
  String get adsStepDetailsHead => 'நீங்கள் விற்பதை விவரியுங்கள்';

  @override
  String get adsStepPhotos => 'புகைப்படங்கள்';

  @override
  String get adsAddPhotos => 'புகைப்படங்கள் சேர்';

  @override
  String get adsStepPrice => 'விலை & இடம்';

  @override
  String get adsStepPriceHead => 'விலையையும் இடத்தையும் அமைக்கவும்';

  @override
  String get adsStepReview => 'மதிப்பாய்வு';

  @override
  String get adsStepReviewHead => 'உங்கள் விளம்பரத்தைச் சரிபார்க்கவும்';

  @override
  String get adsPostFree => 'இலவச விளம்பரம் போஸ்ட் செய்';

  @override
  String get adsEditYourAd => 'உங்கள் விளம்பரத்தைத் திருத்து';

  @override
  String get adsFieldsFailed => 'இந்த வகைக்கான புலங்களை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String get adsFieldsLoading => 'இந்த வகைக்கான புலங்களை ஏற்றுகிறது…';

  @override
  String get adsPhotosOpenFailed => 'உங்கள் புகைப்படங்களைத் திறக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String adsPhotosUpTo(int max) {
    return 'ஒரு விளம்பரத்தில் அதிகபட்சம் $max புகைப்படங்கள் சேர்க்கலாம்.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types புகைப்படத்தைப் பயன்படுத்தவும்.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: ஒரு புகைப்படம் அதிகபட்சம் $mb MB இருக்கலாம்.';
  }

  @override
  String get adsFileEmpty => 'கோப்பு காலியாக உள்ளது.';

  @override
  String get adsSetCover => 'கவர் புகைப்படமாக அமைக்கப்பட்டது.';

  @override
  String adsMovedTo(int n) {
    return '$n ஆவது இடத்துக்கு நகர்த்தப்பட்டது.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'படி $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'படி $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'சுமார் ஒரு நிமிடம் ஆகும்';

  @override
  String get adsLimitHit => 'உங்கள் இலவச விளம்பர வரம்பை அடைந்துவிட்டீர்கள்';

  @override
  String get adsPleaseCheck => 'உங்கள் விளம்பரத்தைச் சரிபார்க்கவும்';

  @override
  String get adsGoToMyAds => 'என் விளம்பரங்களுக்குச் செல்';

  @override
  String get adsSaveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get adsSaveDraft => 'வரைவாகச் சேமி';

  @override
  String get adsPublishAd => 'விளம்பரத்தை வெளியிடு';

  @override
  String get adsContinue => 'தொடரவும்';

  @override
  String get adsChange => 'மாற்று';

  @override
  String get adsChangeCategory => 'வகையை மாற்று';

  @override
  String get adsTitleLabel => 'விளம்பரத் தலைப்பு *';

  @override
  String get adsTitleHint => 'பிராண்ட், மாடல் மற்றும் வாங்குபவர்கள் தேடும் முக்கிய விஷயம்';

  @override
  String get adsCheckConnection => 'உங்கள் இணைப்பைச் சரிபார்த்து, மீண்டும் முயலவும்.';

  @override
  String get adsFieldsFailedTitle => 'இந்த வகைக்கான புலங்களை ஏற்ற முடியவில்லை';

  @override
  String get adsDetailsLoading => 'இந்த வகைக்கான விவரங்களை ஏற்றுகிறது…';

  @override
  String get adsDescriptionLabel => 'விவரம் *';

  @override
  String get adsDescriptionHint => 'நிலை, எவ்வளவு பழையது, என்னென்ன சேர்ந்து வரும், ஏன் விற்கிறீர்கள்';

  @override
  String get adsDescriptionHelp => 'போன் எண்களைச் சேர்க்க வேண்டாம்: வாங்குபவர்கள் சாட் மூலம் பாதுகாப்பாக உங்களைத் தொடர்புகொள்வார்கள்.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'குறைந்தது $min எழுத்துகள். போன் எண்களைச் சேர்க்க வேண்டாம்: வாங்குபவர்கள் சாட் மூலம் பாதுகாப்பாக உங்களைத் தொடர்புகொள்வார்கள்.';
  }

  @override
  String adsPhotosIntro(int max) {
    return 'அதிகபட்சம் $max புகைப்படங்கள் சேர்க்கலாம். முதல் புகைப்படமே கவர்.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return 'அதிகபட்சம் $max, குறைந்தது $min புகைப்படங்கள் சேர்க்கவும். முதல் புகைப்படமே கவர்.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'புகைப்படங்கள் சேர், $max இல் $count சேர்க்கப்பட்டது';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max சேர்க்கப்பட்டது';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · ஒவ்வொன்றும் அதிகபட்சம் $mb MB. வரிசையை மாற்ற அம்புகளைப் பயன்படுத்தவும்; முதல் புகைப்படமே கவர்.';
  }

  @override
  String get adsPrice => 'விலை';

  @override
  String get adsAmountLabel => 'தொகை *';

  @override
  String get adsPriceIsFor => 'விலை எதற்கு';

  @override
  String get adsYouAre => 'நீங்கள்';

  @override
  String get adsYouAreHint => 'விருப்பத்தேர்வு. காலியாக விட்டால், உங்கள் கணக்கு வகையைப் பயன்படுத்துவோம்.';

  @override
  String get adsCity => 'நகரம்';

  @override
  String get adsCityHint => 'உங்கள் நகரத்தை டைப் செய்யவும்';

  @override
  String get adsLocality => 'பகுதி';

  @override
  String get adsLocalityHint => 'விருப்பத்தேர்வு, எ.கா. உங்கள் பகுதி';

  @override
  String get adsAreaNote => 'வாங்குபவர்கள் பகுதியை மட்டுமே பார்ப்பார்கள், உங்கள் சரியான முகவரியை ஒருபோதும் அல்ல.';

  @override
  String get adsYes => 'ஆம்';

  @override
  String get adsNo => 'இல்லை';

  @override
  String get adsTitle => 'தலைப்பு';

  @override
  String get adsPlace => 'இடம்';

  @override
  String get adsNoneYetShort => 'இன்னும் இல்லை';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புகைப்படங்கள்',
      one: '$count புகைப்படம்',
      zero: '$count புகைப்படங்கள்',
    );
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'பெரும்பாலான விளம்பரங்கள் உடனே நேரலைக்கு வரும்; சிலவற்றை எங்கள் குழு முதலில் சரிபார்க்கும்.';

  @override
  String get adsReviewNote => 'ஒவ்வொரு விளம்பரத்தையும் எங்கள் குழு முதலில் சரிபார்க்கும், வழக்கமாக 30 நிமிடங்களுக்குள்.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count வகைகள்', one: '$count வகை', zero: '$count வகைகள்');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'புகைப்படம் $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'புகைப்படம் $n, கவர்';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, பதிவேறுகிறது';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, தோல்வி: $error';
  }

  @override
  String get adsUploadFailed => 'பதிவேற்றம் தோல்வியடைந்தது';

  @override
  String get adsCover => 'கவர்';

  @override
  String get adsUploading => 'பதிவேறுகிறது';

  @override
  String adsRemovePhoto(int n) {
    return 'புகைப்படம் $n ஐ நீக்கு';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'புகைப்படம் $n ஐ முன்னே நகர்த்து';
  }

  @override
  String adsMakeCover(int n) {
    return 'புகைப்படம் $n ஐ கவராக்கு';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'புகைப்படம் $n ஐ பின்னே நகர்த்து';
  }

  @override
  String get adsDoneDraft => 'வரைவாகச் சேமிக்கப்பட்டது';

  @override
  String get adsDoneChangesLive => 'உங்கள் மாற்றங்கள் நேரலையில் உள்ளன';

  @override
  String get adsDoneLive => 'உங்கள் விளம்பரம் நேரலையில் உள்ளது';

  @override
  String get adsDoneChangesReview => 'உங்கள் மாற்றங்கள் சரிபார்ப்பில் உள்ளன';

  @override
  String get adsDoneReview => 'உங்கள் விளம்பரம் சரிபார்ப்பில் உள்ளது';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" சேமிக்கப்பட்டது. தயாரானதும் என் விளம்பரங்களிலிருந்து வெளியிடுங்கள்.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" இப்போது வாங்குபவர்களுக்குத் தெரிகிறது.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" விரைவான சரிபார்ப்புக்குப் பிறகு நேரலைக்கு வரும். உங்களுக்குத் தெரிவிப்போம்.';
  }

  @override
  String get adsDoneSaved => 'சேமிக்கப்பட்டது';

  @override
  String get adsDonePassed => 'தேர்ச்சி';

  @override
  String get adsDoneAfterPublish => 'வெளியிட்ட பிறகு';

  @override
  String get adsDoneWithin30 => 'வழக்கமாக 30 நிமிடங்களுக்குள்';

  @override
  String get adsDoneLiveStep => 'நேரலை';

  @override
  String get adsDoneBuyersSee => 'வாங்குபவர்கள் பார்க்கலாம்';

  @override
  String get adsDoneThenBuyersSee => 'பிறகு வாங்குபவர்கள் பார்க்கலாம்';

  @override
  String get adsSeeYourAd => 'உங்கள் விளம்பரத்தைப் பார்';

  @override
  String get adsPostAnother => 'இன்னொரு விளம்பரம் போஸ்ட் செய்';

  @override
  String get savedRemoved => 'சேமித்தவற்றிலிருந்து நீக்கப்பட்டது';

  @override
  String get savedTabAds => 'விளம்பரங்கள்';

  @override
  String get savedTabJobs => 'வேலைகள்';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சேமித்த விளம்பரங்கள்',
      one: '$count சேமித்த விளம்பரம்',
      zero: '$count சேமித்த விளம்பரங்கள்',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சேமித்த வேலைகள்',
      one: '$count சேமித்த வேலை',
      zero: '$count சேமித்த வேலைகள்',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'சேமிக்கப்பட்டது';

  @override
  String savedRemoveItem(String title) {
    return '$title ஐ சேமித்தவற்றிலிருந்து நீக்கு';
  }

  @override
  String get savedNoAds => 'இன்னும் சேமித்த விளம்பரங்கள் இல்லை';

  @override
  String get savedNoAdsBody => 'எந்த விளம்பரத்திலும் இதயக் குறியைத் தட்டி இங்கே வைத்து, பிறகு பார்க்கலாம்.';

  @override
  String get savedBrowseAds => 'விளம்பரங்களைப் பார்';

  @override
  String get savedNoJobs => 'இன்னும் சேமித்த வேலைகள் இல்லை';

  @override
  String get savedNoJobsBody => 'வேலைகளைச் சேமித்து, ஒப்பிட்டு, பிறகு விண்ணப்பிக்கலாம்.';

  @override
  String get savedFindJobs => 'வேலைகளைத் தேடு';

  @override
  String get ljPayOnDiscussion => 'சம்பளம் பேசி முடிவு';

  @override
  String get ljVerifiedNumber => 'சரிபார்க்கப்பட்ட எண்';

  @override
  String get ljUrgent => 'அவசரம்';

  @override
  String get ljEnterAmount => 'தொகையை உள்ளிடவும்.';

  @override
  String get ljWholeAmounts => 'முழு எண் தொகைகளைப் பயன்படுத்தவும்.';

  @override
  String ljTooSmall(int n) {
    return 'மிகக் குறைவு: எண் >=$n ஆக இருக்க வேண்டும்';
  }

  @override
  String ljTooBig(int n) {
    return 'மிக அதிகம்: எண் <=$n ஆக இருக்க வேண்டும்';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'குறைந்தது $n எழுத்துகள் எழுதவும்.';
  }

  @override
  String get ljPickKind => 'வேலையின் வகையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get ljLabelTitle => 'தலைப்பு';

  @override
  String get ljLabelDescription => 'விவரம்';

  @override
  String get ljLabelPosterName => 'முதலாளி அல்லது கடையின் பெயர்';

  @override
  String get ljEnterOpenings => 'காலியிடங்களின் எண்ணிக்கையை உள்ளிடவும்.';

  @override
  String ljMaxOpenings(int n) {
    return 'அதிகபட்சம் $n காலியிடங்கள்.';
  }

  @override
  String get ljLowestPayToo => 'குறைந்தபட்ச சம்பளத்தையும் உள்ளிடவும், அல்லது இரண்டையும் காலியாக விடவும்.';

  @override
  String get ljHighestBelowLowest => 'அதிகபட்ச சம்பளம் குறைந்தபட்சத்தை விடக் குறைவாக இருக்கக் கூடாது.';

  @override
  String get ljPickCity => 'பட்டியலிலிருந்து ஒரு நகரத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get ljListIntro => 'உங்கள் அருகில் தினசரி மற்றும் மாதாந்திர வேலை. ஒரே தட்டலில் அழைக்கவும், WhatsApp செய்யவும் அல்லது ஆர்வம் காட்டவும்.';

  @override
  String get ljSearchHint => 'டிரைவர், சமையல், டெலிவரி, செக்யூரிட்டி';

  @override
  String get ljClearSearch => 'தேடலை அழி';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உள்ளூர் வேலைகள்',
      one: '$count உள்ளூர் வேலை',
      zero: '$count உள்ளூர் வேலைகள்',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'பொருந்தும் உள்ளூர் வேலைகள் இல்லை';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" க்கு எதுவும் இல்லை. சிறிய சொல்லை அல்லது குறைவான ஃபில்டர்களை முயலவும்.';
  }

  @override
  String get ljTryFewerFilters => 'குறைவான ஃபில்டர்களை அல்லது வேறு நகரத்தை முயலவும்.';

  @override
  String get ljReportJob => 'இந்த வேலையைப் புகாரளி';

  @override
  String get ljReportThanks => 'நன்றி. புகாரளிக்கப்பட்ட வேலைகளை எங்கள் குழு சரிபார்த்து, விதிகளை மீறுபவற்றை நீக்கும்.';

  @override
  String get ljErrNotOpen => 'இந்த வேலை இப்போது திறந்திருக்கவில்லை. கீழே உள்ள இதுபோன்ற வேலைகளைப் பாருங்கள்.';

  @override
  String get ljErrNoNumber => 'இவர் எண்ணைப் பகிரவில்லை. \"எனக்கு ஆர்வம் உள்ளது\" என்பதைத் தட்டினால் அவர் உங்களை அழைக்கலாம்.';

  @override
  String get ljErrAlreadyInterested => 'நீங்கள் ஏற்கனவே ஆர்வம் காட்டியுள்ளீர்கள். போஸ்ட் செய்தவரிடம் உங்கள் எண் உள்ளது.';

  @override
  String get ljErrForbidden => 'உங்கள் கணக்கால் இப்போது இதைச் செய்ய முடியாது. இது தவறு எனத் தோன்றினால் ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get ljFactPaid => 'சம்பளம்';

  @override
  String get ljFactShift => 'ஷிஃப்ட்';

  @override
  String get ljFactWorkers => 'பணியாளர்கள்';

  @override
  String get ljFactOpenings => 'காலியிடங்கள்';

  @override
  String get ljFactStarts => 'தொடக்கம்';

  @override
  String ljOwnerNote(String status) {
    return 'இது உங்கள் போஸ்ட் ($status). பணியாளர்கள் இதை இப்படித்தான் பார்ப்பார்கள்.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'ஊழியர் முன்னோட்டம்: $status. இந்த போஸ்ட் பொதுவில் இல்லை.';
  }

  @override
  String get ljFilled => 'நிரப்பப்பட்டது. இதற்காக இனி அழைப்புகள் ஏற்கப்படாது.';

  @override
  String ljFilledOn(String date) {
    return '$date அன்று நிரப்பப்பட்டது. இதற்காக இனி அழைப்புகள் ஏற்கப்படாது.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'இந்த போஸ்ட்டின் நிலை: $status. இதற்காக இனி அழைப்புகள் ஏற்கப்படாது.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago போஸ்ட் செய்யப்பட்டது';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count பார்வைகள்', one: '$count பார்வை', zero: '$count பார்வைகள்');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'பணியாளரைப் பற்றி';

  @override
  String get ljAboutWork => 'வேலையைப் பற்றி';

  @override
  String get ljLocation => 'இடம்';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · சரியான முகவரி அழைப்பில் பகிரப்படும்';
  }

  @override
  String get ljPostedBy => 'போஸ்ட் செய்தவர்';

  @override
  String get ljMobileVerified => 'மொபைல் சரிபார்க்கப்பட்டது';

  @override
  String get ljMobileNotVerified => 'மொபைல் சரிபார்க்கப்படவில்லை';

  @override
  String ljMemberSince(int year) {
    return '$year முதல் உறுப்பினர்';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நேரலை போஸ்ட்கள்',
      one: '$count நேரலை போஸ்ட்',
      zero: '$count நேரலை போஸ்ட்கள்',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date வரை திறந்திருக்கும்';
  }

  @override
  String ljStaySafe(String site) {
    return 'பாதுகாப்பாக இருங்கள்: பகல் நேரத்தில் வேலை இடத்தில் சந்தியுங்கள். வேலைக்காக கட்டணம், டெபாசிட் அல்லது யூனிஃபார்ம் கட்டணம் ஒருபோதும் செலுத்த வேண்டாம். $site ஒருபோதும் OTP கேட்காது.';
  }

  @override
  String get ljSimilarNear => 'உங்கள் அருகில் இதுபோன்ற வேலைகள்';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'டயலரைத் திறக்க முடியவில்லை. எண்: $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp ஐத் திறக்க முடியவில்லை. எண்: $phone';
  }

  @override
  String ljInterestSent(String name) {
    return 'இப்போது $name இடம் உங்கள் எண் உள்ளது. பெரும்பாலானோர் ஒரு நாளுக்குள் அழைப்பார்கள்.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'எண் மறைக்கப்பட்டுள்ளது: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'போஸ்ட் செய்தவரின் எண்: $phone';
  }

  @override
  String get ljChatPoster => 'போஸ்ட் செய்தவருடன் சாட் செய்';

  @override
  String get ljSent => 'அனுப்பப்பட்டது';

  @override
  String get ljInterested => 'ஆர்வம் உள்ளது';

  @override
  String get ljIAmInterested => 'எனக்கு ஆர்வம் உள்ளது';

  @override
  String ljInterestBody(String name) {
    return '$name உங்கள் பெயரையும் மொபைல் எண்ணையும் பெற்று உங்களை அழைக்கலாம்.';
  }

  @override
  String get ljInterestLineLabel => 'போஸ்ட் செய்தவருக்கு ஒரு வரி (விருப்பத்தேர்வு)';

  @override
  String get ljInterestLineHint => 'எ.கா. எனக்கு 2 ஆண்டு அனுபவம் உள்ளது, அருகிலேயே வசிக்கிறேன். நாளையே தொடங்கலாம்.';

  @override
  String get ljNeverPay => 'வேலைக்காக கட்டணம் அல்லது டெபாசிட் ஒருபோதும் செலுத்த வேண்டாம்.';

  @override
  String get ljSend => 'அனுப்பு';

  @override
  String get ljSending => 'அனுப்புகிறது';

  @override
  String get ljPickReason => 'ஒரு காரணத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get ljTellWhatWrong => 'என்ன தவறு என்று சொல்லுங்கள்.';

  @override
  String get ljReportAnonymous => 'யார் புகாரளித்தார் என்று போஸ்ட் செய்தவருக்குத் தெரிவிக்கப்படாது.';

  @override
  String get ljWhatWrong => 'என்ன தவறு?';

  @override
  String get ljAnythingElse => 'வேறு ஏதாவது (விருப்பத்தேர்வு)';

  @override
  String get ljSendReport => 'புகாரை அனுப்பு';

  @override
  String ljChooseLabel(String label) {
    return '$label தேர்ந்தெடு';
  }

  @override
  String get ljYes => 'ஆம்';

  @override
  String get ljNo => 'இல்லை';

  @override
  String get ljFrom => 'குறைந்தபட்சம்';

  @override
  String get ljTo => 'அதிகபட்சம்';

  @override
  String get ljPickDate => 'தேதியைத் தேர்ந்தெடு';

  @override
  String ljEgYear(int year) {
    return 'எ.கா. $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label தேர்ந்தெடு';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. மாற்று';
  }

  @override
  String get ljPick => 'தேர்ந்தெடு';

  @override
  String get ljChange => 'மாற்று';

  @override
  String get ljNoPlaceMatch => 'பொருத்தம் இல்லை';

  @override
  String get ljKeepTyping => 'தொடர்ந்து டைப் செய்யவும், அல்லது வேறு எழுத்துக்கூட்டலை முயலவும்.';

  @override
  String get ljCheckForm => 'படிவத்தைச் சரிபார்க்கவும்';

  @override
  String get ljStepKind => 'வேலை';

  @override
  String get ljStepKindHead => 'என்ன வகை வேலை?';

  @override
  String get ljStepDetails => 'விவரங்கள்';

  @override
  String get ljStepDetailsHead => 'வேலையை விவரியுங்கள்';

  @override
  String get ljStepPay => 'சம்பளம் & இடம்';

  @override
  String get ljStepPayHead => 'சம்பளமும் இடமும்';

  @override
  String get ljStepReview => 'சரிபார்';

  @override
  String get ljStepReviewHead => 'உங்கள் போஸ்ட்டைச் சரிபார்க்கவும்';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'படி $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'படி $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'இலவசம், சுமார் ஒரு நிமிடம் ஆகும்';

  @override
  String get ljPostTitle => 'உள்ளூர் வேலை போஸ்ட் செய்';

  @override
  String get ljEditTitle => 'உங்கள் போஸ்ட்டைத் திருத்து';

  @override
  String get ljFieldsFailedLong => 'இந்த வகை வேலைக்கான கேள்விகளை ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String get ljFieldsLoading => 'இந்த வகை வேலைக்கான கேள்விகளை ஏற்றுகிறது…';

  @override
  String get ljFieldsFailed => 'இந்த வகை வேலைக்கான கேள்விகளை ஏற்ற முடியவில்லை';

  @override
  String get ljCheckConnection => 'உங்கள் இணைப்பைச் சரிபார்த்து, மீண்டும் முயலவும்.';

  @override
  String get ljLimitHit => 'உங்கள் இலவச போஸ்ட்களைப் பயன்படுத்திவிட்டீர்கள்';

  @override
  String get ljCheckPost => 'உங்கள் போஸ்ட்டைச் சரிபார்க்கவும்';

  @override
  String get ljGoMyPosts => 'என் போஸ்ட்களுக்குச் செல்';

  @override
  String get ljSaveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get ljSaveDraft => 'வரைவாகச் சேமி';

  @override
  String get ljPostJob => 'வேலையை போஸ்ட் செய்';

  @override
  String get ljContinue => 'தொடரவும்';

  @override
  String get ljPostingBecause => 'நான் போஸ்ட் செய்வது ஏனெனில் *';

  @override
  String get ljNeedWorker => 'எனக்கு ஒரு பணியாளர் தேவை';

  @override
  String get ljNeedWork => 'எனக்கு வேலை தேவை';

  @override
  String get ljKindRequired => 'வேலையின் வகை *';

  @override
  String get ljJobTitleLabel => 'வேலையின் தலைப்பு *';

  @override
  String get ljTitleHintSeek => 'எ.கா. முழுநேர வேலை தேடும் அனுபவமுள்ள டிரைவர்';

  @override
  String get ljTitleHintHire => 'எ.கா. சொந்த பைக்குடன் டெலிவரி பார்ட்னர்';

  @override
  String get ljNameLabelSeek => 'உங்கள் பெயர் *';

  @override
  String get ljNameLabelHire => 'உங்கள் பெயர் அல்லது கடையின் பெயர் *';

  @override
  String get ljNameHintSeek => 'எ.கா. ரமேஷ் குமார்';

  @override
  String get ljNameHintHire => 'எ.கா. ஸ்ரீ ரீடெயில் மார்ட்';

  @override
  String get ljTiming => 'நேரம்';

  @override
  String get ljHowManySeek => 'எத்தனை பணியாளர்கள் (நீங்களும் உங்கள் குழுவும்)?';

  @override
  String get ljHowManyHire => 'எத்தனை பேர்?';

  @override
  String ljUpTo(int n) {
    return 'அதிகபட்சம் $n';
  }

  @override
  String get ljStartSeek => 'எப்போதிலிருந்து தொடங்கலாம் (விருப்பத்தேர்வு)';

  @override
  String get ljStartHire => 'வேலை தொடங்கும் நாள் (விருப்பத்தேர்வு)';

  @override
  String get ljClearDate => 'தேதியை அழி';

  @override
  String get ljUrgentSeek => 'அவசரம்: உடனே தொடங்க முடியும்';

  @override
  String get ljUrgentHire => 'அவசரம்: இன்று அல்லது நாளைக்குள் ஆள் தேவை';

  @override
  String get ljDescriptionLabel => 'விவரம் *';

  @override
  String get ljDescHintSeek => 'உங்கள் அனுபவம், நீங்கள் வேலை செய்யக்கூடிய பகுதிகள், எப்போது ஓய்வாக இருக்கிறீர்கள்…';

  @override
  String get ljDescHintHire => 'என்ன வேலை, நேரம், சம்பள நாள், நீங்கள் என்ன தருவீர்கள் (உணவு, தங்குமிடம்)…';

  @override
  String ljAtLeastChars(int n) {
    return 'குறைந்தது $n எழுத்துகள்.';
  }

  @override
  String get ljNoPhoneInDesc =>
      'போன் எண்களைச் சேர்க்க வேண்டாம்: அழை மற்றும் WhatsApp பொத்தான்கள் மூலம் மக்கள் உங்களைப் பாதுகாப்பாகத் தொடர்புகொள்வார்கள்.';

  @override
  String get ljPayExpect => 'நீங்கள் எதிர்பார்க்கும் சம்பளம்';

  @override
  String get ljPay => 'சம்பளம்';

  @override
  String get ljUpToOptional => 'அதிகபட்சம் (விருப்பத்தேர்வு)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"சம்பளம் பேசி முடிவு\" என்றால் இரண்டையும் காலியாக விடவும்.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"சம்பளம் பேசி முடிவு\" என்றால் இரண்டையும் காலியாக விடவும், ஆனால் தெளிவான சம்பளம் உள்ள போஸ்ட்களுக்கு அதிக அழைப்புகள் வரும்.';
  }

  @override
  String get ljCity => 'நகரம்';

  @override
  String get ljTypeCity => 'உங்கள் நகரத்தை டைப் செய்யவும்';

  @override
  String get ljLocality => 'பகுதி';

  @override
  String get ljLocalityHint => 'விருப்பத்தேர்வு, எ.கா. உங்கள் பகுதி';

  @override
  String get ljPrivacyNote =>
      'மக்கள் பகுதியை மட்டுமே பார்ப்பார்கள், உங்கள் சரியான முகவரியை ஒருபோதும் அல்ல. உள்நுழைந்த ஒருவர் அழை என்பதைத் தட்டும் வரை உங்கள் எண் மறைந்திருக்கும்.';

  @override
  String get ljRowPosting => 'போஸ்ட் வகை';

  @override
  String get ljRowKind => 'வேலையின் வகை';

  @override
  String get ljRowTitle => 'தலைப்பு';

  @override
  String get ljRowName => 'பெயர்';

  @override
  String get ljRowEmployer => 'முதலாளி';

  @override
  String get ljRowPlace => 'இடம்';

  @override
  String get ljRowDescription => 'விளக்கம்';

  @override
  String ljFreePosts(int count, int days) {
    return 'ஒவ்வொரு $days நாட்களிலும் $count வேலைகளை இலவசமாகப் போஸ்ட் செய்யலாம்.';
  }

  @override
  String get ljAutoPublish => 'பெரும்பாலான போஸ்ட்கள் உடனே நேரலைக்கு வரும்; சில முதலில் சரிபார்க்கப்படும்.';

  @override
  String get ljTeamChecks => 'ஒவ்வொரு போஸ்ட்டையும் எங்கள் குழு முதலில் சரிபார்க்கும், வழக்கமாக 30 நிமிடங்களுக்குள்.';

  @override
  String get ljAddMobileFirst => 'முதலில் உங்கள் கணக்கில் மொபைல் எண்ணைச் சேர்க்கவும்';

  @override
  String get ljAddMobileBody =>
      'பணியாளர்கள் அந்த எண்ணில் உங்களை அழைப்பார்கள். இப்போது படிவத்தை நிரப்பி வரைவாகச் சேமிக்கலாம், எண் சேர்த்த பிறகு அனுப்பலாம்.';

  @override
  String get ljAddNumber => 'உங்கள் எண்ணைச் சேர்';

  @override
  String get ljDoneDraft => 'வரைவாகச் சேமிக்கப்பட்டது';

  @override
  String get ljDoneChangesLive => 'உங்கள் மாற்றங்கள் நேரலையில் உள்ளன';

  @override
  String get ljDoneLive => 'உங்கள் வேலை நேரலையில் உள்ளது';

  @override
  String get ljDoneChangesReview => 'உங்கள் மாற்றங்கள் சரிபார்ப்பில் உள்ளன';

  @override
  String get ljDoneReview => 'வேலை சரிபார்ப்புக்கு அனுப்பப்பட்டது';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" சேமிக்கப்பட்டது. தயாரானதும் என் போஸ்ட்களிலிருந்து அனுப்புங்கள்.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" நேரலையில் உள்ளது. அருகிலுள்ளவர்கள் இப்போது உங்களை அழைக்கலாம் அல்லது WhatsApp செய்யலாம்.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" விரைவான சரிபார்ப்புக்குப் பிறகு நேரலைக்கு வரும், வழக்கமாக 30 நிமிடங்களுக்குள்.';
  }

  @override
  String get ljJustNow => 'சற்று முன்';

  @override
  String get ljQuickCheck => 'எங்கள் குழுவின் விரைவான சரிபார்ப்பு';

  @override
  String get ljPassed => 'தேர்ச்சி';

  @override
  String get ljAfterSend => 'அனுப்பிய பிறகு';

  @override
  String get ljAbout30 => 'சுமார் 30 நிமிடங்கள்';

  @override
  String get ljLiveCanCall => 'நேரலை: மக்கள் உங்களை அழைக்கலாம்';

  @override
  String get ljNow => 'இப்போது';

  @override
  String get ljWeWillTell => 'உங்களுக்குத் தெரிவிப்போம்';

  @override
  String get ljMyPosts => 'என் போஸ்ட்கள்';

  @override
  String get ljSeeInReview => 'சரிபார்ப்பில் உள்ள போஸ்ட்களைப் பார்';

  @override
  String get ljSeeYourPost => 'உங்கள் போஸ்ட்டைப் பார்';

  @override
  String get ljPreviewPost => 'உங்கள் போஸ்ட்டின் முன்னோட்டம்';

  @override
  String get ljPostAnother => 'இன்னொரு வேலை போஸ்ட் செய்';

  @override
  String get ljEmptyActive => 'இப்போது நேரலை போஸ்ட்கள் இல்லை.';

  @override
  String get ljEmptyPending => 'சரிபார்ப்புக்காக எதுவும் காத்திருக்கவில்லை. எங்கள் குழு சரிபார்க்கும்போது புதிய போஸ்ட்கள் இங்கே தெரியும்.';

  @override
  String get ljEmptyDraft => 'வரைவுகள் இல்லை.';

  @override
  String get ljEmptyClosed => 'நிரப்பப்பட்டதாக நீங்கள் குறிக்கும் போஸ்ட்கள் இங்கே தோன்றும்.';

  @override
  String get ljEmptyExpired => 'காலாவதியான போஸ்ட்கள் இல்லை.';

  @override
  String get ljEmptyRejected => 'எதுவும் நிராகரிக்கப்படவில்லை.';

  @override
  String get ljEmptyRemoved => 'எதுவும் நீக்கப்படவில்லை.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count போஸ்ட்கள் · அருகில் நீங்கள் வேலைக்கு எடுக்கும் பணியாளர்கள்',
      one: '$count போஸ்ட் · அருகில் நீங்கள் வேலைக்கு எடுக்கும் பணியாளர்கள்',
      zero: '$count போஸ்ட்கள் · அருகில் நீங்கள் வேலைக்கு எடுக்கும் பணியாளர்கள்',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'அருகில் நீங்கள் வேலைக்கு எடுக்கும் தினசரி வேலை மற்றும் பணியாளர்கள்';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count போஸ்ட்கள் சரிபார்ப்பில்',
      one: '$count போஸ்ட் சரிபார்ப்பில்',
      zero: '$count போஸ்ட்கள் சரிபார்ப்பில்',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody =>
      'வழக்கமாக 30 நிமிடங்களுக்குள் நேரலைக்கு வரும். பணியாளர்கள் பாதுகாப்பாக இருக்க சம்பளத்தையும் விவரங்களையும் சரிபார்க்கிறோம்.';

  @override
  String get ljMyLocalPosts => 'என் உள்ளூர் போஸ்ட்கள்';

  @override
  String get ljNothingHere => 'இங்கே எதுவும் இல்லை';

  @override
  String get ljNotPostedYet => 'நீங்கள் இன்னும் வேலை போஸ்ட் செய்யவில்லை';

  @override
  String get ljPickAnotherTab => 'வேறு டேபைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get ljPostFreePitch =>
      'உள்ளூர் வேலையை இலவசமாகப் போஸ்ட் செய்யுங்கள். அருகிலுள்ளவர்கள் உங்களை நேரடியாக அழைப்பார்கள் அல்லது WhatsApp செய்வார்கள்.';

  @override
  String get ljShowAllPosts => 'எல்லா போஸ்ட்களையும் காட்டு';

  @override
  String get ljActSubmit => 'சரிபார்ப்புக்கு அனுப்பு';

  @override
  String get ljActSubmitDone => 'அனுப்பப்பட்டது. விரைவான சரிபார்ப்புக்குப் பிறகு நேரலைக்கு வரும்.';

  @override
  String get ljActRenew => 'இலவசமாகப் புதுப்பி';

  @override
  String get ljActRenewDone => 'புதுப்பிக்கப்பட்டது.';

  @override
  String get ljActClose => 'நிரப்பப்பட்டதாகக் குறி';

  @override
  String get ljActCloseDone => 'மூடப்பட்டது. இது நிரப்பப்பட்டதாக பணியாளர்களுக்குத் தெரியும்.';

  @override
  String get ljActDeleteDone => 'நீக்கப்பட்டது.';

  @override
  String get ljCloseQ => 'இந்த வேலையை நிரப்பப்பட்டதாகக் குறிக்கவா?';

  @override
  String get ljCloseBody =>
      'இது தேடலில் தெரியாது, நிரப்பப்பட்டதாக பணியாளர்களுக்குத் தெரியும். உங்கள் எண் இனி காட்டப்படாது. மீண்டும் ஆள் தேவைப்பட்டால் பிறகு புதுப்பிக்கலாம்.';

  @override
  String get ljNotYet => 'இப்போது வேண்டாம்';

  @override
  String get ljDeleteQ => 'இந்த போஸ்ட்டை நீக்கவா?';

  @override
  String get ljDeleteBody =>
      'இது பணியாளர்களிடமிருந்து உடனே நீக்கப்படும், மீண்டும் கொண்டுவர முடியாது. நீக்கப்பட்ட போஸ்ட்டும் உங்கள் இலவச போஸ்ட்களில் கணக்கிடப்படும்.';

  @override
  String get ljKeepIt => 'வைத்திரு';

  @override
  String get ljDeletePost => 'போஸ்ட்டை நீக்கு';

  @override
  String get ljEditToFix => 'சரிசெய்ய போஸ்ட்டைத் திருத்தவும்.';

  @override
  String get ljNoCityYet => 'இன்னும் நகரம் இல்லை';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago போஸ்ட் செய்யப்பட்டது';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அழைப்புகள் மற்றும் WhatsApp',
      one: '$count அழைப்பு அல்லது WhatsApp',
      zero: '$count அழைப்புகள் மற்றும் WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count பேர் ஆர்வம்';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count சேமிப்புகள்', one: '$count சேமிப்பு', zero: '$count சேமிப்புகள்');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'இன்று காலாவதியாகும்';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்களில் காலாவதியாகும்',
      one: '$count நாளில் காலாவதியாகும்',
      zero: '$count நாட்களில் காலாவதியாகும்',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count நாட்கள் நேரலையில்',
      one: 'இன்னும் $count நாள் நேரலையில்',
      zero: 'இன்னும் $count நாட்கள் நேரலையில்',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'எங்கள் குழுவால் நீக்கப்பட்டது.';

  @override
  String get ljFixAndSend => 'சரிசெய்து மீண்டும் அனுப்பவும்.';

  @override
  String get ljTeamChecksPay => 'எங்கள் குழு சம்பளத்தையும் விவரங்களையும் சரிபார்க்கும், வழக்கமாக 30 நிமிடங்களுக்குள்.';

  @override
  String get ljEdit => 'திருத்து';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஆர்வம் காட்டிய $count பேரையும் அவர்களின் எண்களையும் பார்',
      one: 'ஆர்வம் காட்டிய $count நபரையும் அவரது எண்ணையும் பார்',
      zero: 'ஆர்வம் காட்டிய $count பேரையும் அவர்களின் எண்களையும் பார்',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link ஐத் திறக்க முடியவில்லை';
  }

  @override
  String get ljInterestedPeople => 'ஆர்வம் காட்டியவர்கள்';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பேர் · இதுவரை $contacts',
      one: '$count நபர் · இதுவரை $contacts',
      zero: '$count பேர் · இதுவரை $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote =>
      '\"எனக்கு ஆர்வம் உள்ளது\" என்பதைத் தட்டி அவர்கள் தங்கள் எண்ணைப் பகிர்ந்தனர். இந்த வேலையைப் பற்றி மட்டுமே அழைக்கவும்.';

  @override
  String get ljNoNumber => 'எண் இல்லை';

  @override
  String get ljCall => 'அழை';

  @override
  String get ljNobodyYet => 'இன்னும் யாரும் இல்லை';

  @override
  String get ljNobodyActive =>
      'யாராவது \"எனக்கு ஆர்வம் உள்ளது\" என்பதைத் தட்டினால், அவர்களின் பெயரும் எண்ணும் இங்கே தெரியும். அதிகமானோரை அடைய உங்கள் போஸ்ட்டை WhatsApp இல் பகிருங்கள்.';

  @override
  String get ljNobodyNotLive => 'போஸ்ட் நேரலைக்கு வந்த பிறகு மக்கள் ஆர்வம் காட்டலாம்.';

  @override
  String get chatToday => 'இன்று';

  @override
  String get chatYesterday => 'நேற்று';

  @override
  String get chatUpdate => 'அப்டேட்';

  @override
  String get chatNoMessages => 'இன்னும் செய்திகள் இல்லை';

  @override
  String get chatMessageDeleted => 'இந்தச் செய்தி நீக்கப்பட்டது';

  @override
  String get chatOffer => 'ஆஃபர்';

  @override
  String get chatPhoto => 'புகைப்படம்';

  @override
  String get chatFile => 'கோப்பு';

  @override
  String chatPreviewMine(String text) {
    return 'நீங்கள்: $text';
  }

  @override
  String get chatMute8h => '8 மணி நேரம் ஒலியடக்கு';

  @override
  String get chatMuteWeek => 'ஒரு வாரம் ஒலியடக்கு';

  @override
  String get chatMuteForever => 'நான் மீண்டும் இயக்கும் வரை ஒலியடக்கு';

  @override
  String get chatFilesOpenFailed => 'உங்கள் கோப்புகளைத் திறக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String chatFileTypes(String types) {
    return '$types கோப்புகளை அனுப்பலாம்.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'கோப்புகள் அதிகபட்சம் $mb MB இருக்கலாம்.';
  }

  @override
  String get chatFileEmpty => 'கோப்பு காலியாக உள்ளது.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount ஏற்கவா?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name க்கு உடனே தெரிவிக்கப்படும். பாதுகாப்பான இடத்தில் சந்தித்து, பணம் கொடுக்கும் அல்லது ஒப்படைக்கும் முன் எல்லாவற்றையும் சரிபார்க்கவும்.';
  }

  @override
  String get chatAcceptOffer => 'ஆஃபரை ஏற்கவும்';

  @override
  String get chatDeclineQ => 'இந்த ஆஃபரை நிராகரிக்கவா?';

  @override
  String chatDeclineBody(String name) {
    return 'ஆஃபர்கள் மீதம் இருக்கும் வரை $name புதிய ஆஃபர் அனுப்பலாம்.';
  }

  @override
  String get chatDecline => 'நிராகரி';

  @override
  String get chatWithdrawQ => 'உங்கள் ஆஃபரைத் திரும்பப் பெறவா?';

  @override
  String get chatWithdrawBody => 'ஆஃபர்கள் மீதம் இருக்கும் வரை பிறகு புதிய ஆஃபர் செய்யலாம்.';

  @override
  String get chatWithdraw => 'திரும்பப் பெறு';

  @override
  String get chatUnmute => 'ஒலியடக்கத்தை நீக்கு';

  @override
  String get chatArchive => 'சாட்டை ஆர்க்கைவ் செய்';

  @override
  String get chatUnarchive => 'இன்பாக்ஸுக்குத் திருப்பு';

  @override
  String chatReportWho(String name) {
    return '$name ஐப் புகாரளி';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name ஐத் தடைநீக்கு';
  }

  @override
  String chatBlockWho(String name) {
    return '$name ஐத் தடு';
  }

  @override
  String get chatReportThanks => 'நன்றி. புகாரளிக்கப்பட்ட சாட்களை எங்கள் குழு படித்து, விதிகளை மீறுபவர்களைத் தடுக்கும்.';

  @override
  String chatBlockQ(String name) {
    return '$name ஐத் தடுக்கவா?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name எந்த சாட்டிலும் உங்களுக்குச் செய்தி அனுப்பவோ ஆஃபர் செய்யவோ முடியாது. அவர்களுக்குத் தெரிவிக்கப்படாது. பிறகு இங்கே தடைநீக்கலாம்.';
  }

  @override
  String get chatBlock => 'தடு';

  @override
  String get chatLoadingChat => 'சாட் ஏற்றுகிறது';

  @override
  String get chatUnavailable => 'இந்த சாட் கிடைக்கவில்லை';

  @override
  String get chatUnavailableBody => 'இது நீக்கப்பட்டிருக்கலாம், அல்லது இது உங்களுடையது அல்ல.';

  @override
  String get chatPhoneVerified => 'போன் சரிபார்க்கப்பட்டது';

  @override
  String chatMemberSince(int year) {
    return '$year முதல் உறுப்பினர்';
  }

  @override
  String get chatMuted => 'ஒலியடக்கப்பட்டது';

  @override
  String get chatArchived => 'ஆர்க்கைவ் செய்யப்பட்டது';

  @override
  String get chatOptions => 'சாட் விருப்பங்கள்';

  @override
  String get chatDismiss => 'மூடு';

  @override
  String get chatBackToChats => 'சாட்களுக்குத் திரும்பு';

  @override
  String get chatShowOlder => 'பழைய செய்திகளைக் காட்டு';

  @override
  String get chatSafetyTip =>
      'பாதுகாப்பாக இருங்கள்: பொது இடத்தில் சந்தியுங்கள், முதலில் பொருளைச் சரிபார்க்கவும், OTP ஐ ஒருபோதும் பகிர வேண்டாம், முன்பணம் செலுத்த வேண்டாம்.';

  @override
  String chatSayHi(String name) {
    return '$name க்கு வணக்கம் சொல்லுங்கள். விலை, நிலை அல்லது சந்திக்க நல்ல நேரம் பற்றிக் கேளுங்கள்.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'இந்த $type இன் நிலை: $status. சாட் செய்யலாம்; ஆஃபர்கள் மூடப்பட்டுள்ளன.';
  }

  @override
  String get chatQuickReplies => 'விரைவு பதில்கள்';

  @override
  String get chatCaptionHint => 'கீழே தலைப்பு சேர்க்கவும், அல்லது அப்படியே அனுப்பவும்.';

  @override
  String get chatRemoveAttachment => 'இணைப்பை நீக்கு';

  @override
  String get chatAttach => 'புகைப்படம் அல்லது கோப்பை இணை';

  @override
  String get chatAddCaption => 'தலைப்பு சேர்';

  @override
  String get chatTypeMessage => 'செய்தியை டைப் செய்யவும்';

  @override
  String get chatSend => 'அனுப்பு';

  @override
  String chatYouBlocked(String name) {
    return 'நீங்கள் $name ஐத் தடுத்துள்ளீர்கள். மீண்டும் செய்திகளும் ஆஃபர்களும் அனுப்ப தடைநீக்கவும்.';
  }

  @override
  String chatLocked(String name) {
    return 'இப்போது இந்த சாட்டில் செய்தி அனுப்ப முடியாது. $name உங்களைத் தடுத்திருக்கலாம் அல்லது கணக்கை மூடியிருக்கலாம், அல்லது உங்கள் செய்தி அனுப்புதல் நிறுத்தப்பட்டிருக்கலாம். இது தவறு எனத் தோன்றினால் ஆதரவைத் தொடர்புகொள்ளவும்.';
  }

  @override
  String get chatUnblock => 'தடைநீக்கு';

  @override
  String get chatMakeOfferShort => 'ஆஃபர் செய்';

  @override
  String get chatPriceAgreed => 'விலை ஒப்புக்கொள்ளப்பட்டது';

  @override
  String get chatLoginTitle => 'உங்கள் சாட்களைப் பார்க்க உள்நுழையவும்';

  @override
  String get chatLoginBody => 'உங்கள் எண்ணைப் பகிராமல் விற்பவர்கள், வாங்குபவர்கள் மற்றும் போஸ்ட் செய்தவர்களுடன் சாட் செய்யுங்கள்.';

  @override
  String get chatLoginOrSignUp => 'உள்நுழை அல்லது பதிவு செய்';

  @override
  String get chatLoadingChats => 'சாட்கள் ஏற்றுகிறது';

  @override
  String get chatNoMatches => 'பொருத்தங்கள் இல்லை';

  @override
  String get chatNoChats => 'இங்கே சாட்கள் இல்லை';

  @override
  String get chatNoMatchesBody => 'உங்கள் தேடலுக்குப் பொருந்தும் சாட்கள் இல்லை. ஒரு பெயர் அல்லது விளம்பரத் தலைப்பை முயலவும்.';

  @override
  String get chatNoChatsBody =>
      'தொடங்க எந்த விளம்பரத்திலும் அல்லது உள்ளூர் வேலையிலும் \"சாட்\" என்பதைத் தட்டவும். உங்கள் எண் தனிப்பட்டதாகவே இருக்கும்.';

  @override
  String chatNothingUnder(String filter) {
    return 'இப்போது $filter இல் எதுவும் இல்லை.';
  }

  @override
  String get chatBrowseAds => 'விளம்பரங்களைப் பார்';

  @override
  String get chatSearchHint => 'பெயர் அல்லது விளம்பரத்தால் தேடு';

  @override
  String get chatFilterShow => 'காட்டு';

  @override
  String get chatFilterAbout => 'விஷயம்';

  @override
  String get chatEverything => 'அனைத்தும்';

  @override
  String chatUnreadCount(String count) {
    return '$count படிக்காதவை';
  }

  @override
  String get chatBlocked => 'தடுக்கப்பட்டது';

  @override
  String get chatOfferWaiting => 'ஒரு ஆஃபர் காத்திருக்கிறது';

  @override
  String get chatSignInEnded => 'உங்கள் உள்நுழைவு முடிந்தது. சாட்டைத் தொடர மீண்டும் உள்நுழையவும்.';

  @override
  String get chatNoLongerAvailable => 'இது இனி கிடைக்காது. புதியதைப் பார்க்க கீழே இழுக்கவும்.';

  @override
  String chatRiskWarning(String flags) {
    return 'கவனம்: இந்தச் செய்தியில் $flags உள்ளது. சாட்டை இங்கேயே வைத்திருங்கள், முன்பணம் செலுத்த வேண்டாம், OTP ஐ ஒருபோதும் பகிர வேண்டாம்.';
  }

  @override
  String get chatAnd => ' மற்றும் ';

  @override
  String get chatNotSent => 'அனுப்பப்படவில்லை · மீண்டும் முயல தட்டவும்';

  @override
  String get chatEdited => 'திருத்தப்பட்டது · ';

  @override
  String get chatSending => 'அனுப்புகிறது';

  @override
  String get chatRead => 'படிக்கப்பட்டது';

  @override
  String get chatSent => 'அனுப்பப்பட்டது';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'உங்கள் ஆஃபர்: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name இன் ஆஃபர்: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'உங்கள் எதிர் ஆஃபர்';

  @override
  String chatCounterFrom(String name) {
    return '$name இன் எதிர் ஆஃபர்';
  }

  @override
  String get chatOfferFromYou => 'உங்கள் ஆஃபர்';

  @override
  String chatOfferFrom(String name) {
    return '$name இன் ஆஃபர்';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time வரை திறந்திருக்கும்';
  }

  @override
  String chatPhotoSem(String name) {
    return 'புகைப்படம் $name';
  }

  @override
  String get chatSavePhoto => 'புகைப்படத்தைச் சேமி';

  @override
  String get chatPhotoFailed => 'புகைப்படத்தை ஏற்ற முடியவில்லை';

  @override
  String chatSavedFile(String name) {
    return '$name சேமிக்கப்பட்டது';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name பதிவிறக்கு, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min க்கும் $max க்கும் இடையில்.';
  }

  @override
  String get chatEnterAmount => 'தொகையை உள்ளிடவும்.';

  @override
  String get chatCounterTitle => 'எதிர் ஆஃபர் அனுப்பு';

  @override
  String get chatMakeOfferTitle => 'ஆஃபர் செய்யுங்கள்';

  @override
  String chatTheyOffered(String amount) {
    return 'அவர்கள் $amount ஆஃபர் செய்தனர். நீங்கள் எதை ஏற்பீர்கள்?';
  }

  @override
  String get chatOfferIntro => 'விற்பவர் இதை ஏற்கலாம், நிராகரிக்கலாம் அல்லது எதிர் ஆஃபர் செய்யலாம்.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'உங்கள் ஆஃபர் ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இந்த சாட்டில் $count ஆஃபர்கள் மீதம் உள்ளன.',
      one: 'இந்த சாட்டில் $count ஆஃபர் மட்டுமே மீதம்: இதுவே உங்கள் கடைசி ஆஃபர்.',
      zero: 'இந்த சாட்டில் ஆஃபர்கள் எதுவும் மீதம் இல்லை.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'எதிர் ஆஃபர் அனுப்பு';

  @override
  String get chatSendOffer => 'ஆஃபர் அனுப்பு';

  @override
  String get chatPickReason => 'ஒரு காரணத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get chatTellWrong => 'என்ன தவறு என்று சொல்லுங்கள்.';

  @override
  String get chatReportTitle => 'இந்த சாட்டைப் புகாரளி';

  @override
  String chatReportIntro(String name) {
    return 'யார் புகாரளித்தார் என்று $name க்குத் தெரிவிக்கப்படாது. புகாரளிக்கப்பட்ட சாட்களை எங்கள் குழு படிக்கும்.';
  }

  @override
  String get chatWhatWrong => 'என்ன தவறு?';

  @override
  String get chatAnythingElse => 'வேறு ஏதாவது (விருப்பத்தேர்வு)';

  @override
  String get chatSendReport => 'புகாரை அனுப்பு';

  @override
  String get authShowPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get authHidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get authCheckMessages => 'உங்கள் செய்திகளைப் பாருங்கள்';

  @override
  String get authResetOnWay => 'ஒரு கணக்கு பொருந்தினால், மீட்டமைப்பு இணைப்பு அனுப்பப்படுகிறது.';

  @override
  String get authOpenResetLink => 'புதிய கடவுச்சொல்லை அமைக்க இணைப்பைத் திறந்து, பிறகு இங்கே உள்நுழையவும்.';

  @override
  String get authBackToLogin => 'உள்நுழைவுக்குத் திரும்பு';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds வி. இல் மீண்டும் அனுப்பலாம்';
  }

  @override
  String get authSendAgain => 'மீண்டும் அனுப்பு';

  @override
  String get authForgotTitle => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா?';

  @override
  String get authForgotBody => 'உங்கள் மின்னஞ்சல் அல்லது மொபைலை உள்ளிடுங்கள், மீட்டமைப்பு இணைப்பை அனுப்புவோம்.';

  @override
  String get authForgotBodyEmail => 'உங்கள் மின்னஞ்சலை உள்ளிடுங்கள், மீட்டமைப்பு இணைப்பை அனுப்புவோம்.';

  @override
  String get authIdentifierLabel => 'மின்னஞ்சல் அல்லது மொபைல் எண்';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com அல்லது $phone';
  }

  @override
  String get authSendResetLink => 'மீட்டமைப்பு இணைப்பை அனுப்பு';

  @override
  String get authRestored => 'மீண்டும் வரவேற்கிறோம். உங்கள் கணக்கு மீண்டும் செயலில் உள்ளது. நீக்கம் ரத்து செய்யப்பட்டது.';

  @override
  String get authWelcomeBack => 'மீண்டும் வரவேற்கிறோம்';

  @override
  String get authLoginPitch =>
      'வேலைகளுக்கு விண்ணப்பிக்க, பணியாளர்களை வேலைக்கு எடுக்க, வாங்குபவர்களுடன் சாட் செய்ய மற்றும் இலவச விளம்பரங்கள் போஸ்ட் செய்ய உள்நுழையவும்.';

  @override
  String get authSignInToContinue => 'தொடர உள்நுழையவும்';

  @override
  String get authForgotLink => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get authLoggingIn => 'உள்நுழைகிறது';

  @override
  String get authLoginWithOtp => 'அதற்குப் பதிலாக OTP மூலம் உள்நுழை';

  @override
  String get authNewHere => 'புதியவரா?';

  @override
  String get authCreateFreeAccount => 'இலவசக் கணக்கை உருவாக்கு';

  @override
  String get authCodeTitle => 'குறியீடு மூலம் உள்நுழை';

  @override
  String authCodeBodyEmail(int digits) {
    return 'உங்கள் மின்னஞ்சலுக்கு $digits இலக்க குறியீட்டை அனுப்புவோம். கடவுச்சொல் தேவையில்லை.';
  }

  @override
  String authCodeBody(int digits) {
    return 'உங்கள் மின்னஞ்சல் அல்லது மொபைல் எண்ணுக்கு $digits இலக்க குறியீட்டை அனுப்புவோம். கடவுச்சொல் தேவையில்லை.';
  }

  @override
  String get authSendCode => 'குறியீட்டை அனுப்பு';

  @override
  String get authLoginWithPassword => 'அதற்குப் பதிலாக கடவுச்சொல் மூலம் உள்நுழை';

  @override
  String get authEnterCode => 'குறியீட்டை உள்ளிடவும்';

  @override
  String authCodeSentTo(int digits, String to) {
    return '$to க்கு $digits இலக்க குறியீட்டை அனுப்பினோம்.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'உங்களுக்கு $digits இலக்க குறியீட்டை அனுப்பினோம்.';
  }

  @override
  String get authCode => 'குறியீடு';

  @override
  String get authVerifyLogin => 'சரிபார்த்து உள்நுழை';

  @override
  String get authChecking => 'சரிபார்க்கிறது';

  @override
  String authResendIn(int seconds) {
    return '$seconds வி. இல் மீண்டும் அனுப்பலாம்';
  }

  @override
  String get authResendCode => 'குறியீட்டை மீண்டும் அனுப்பு';

  @override
  String get authUseDifferent => 'வேறு மின்னஞ்சல் அல்லது எண்ணைப் பயன்படுத்து';

  @override
  String get authPhoneVerified => 'மொபைல் எண் சரிபார்க்கப்பட்டது';

  @override
  String get authEmailVerified => 'மின்னஞ்சல் சரிபார்க்கப்பட்டது';

  @override
  String get authVerifyContinue => 'சரிபார்த்துத் தொடர்';

  @override
  String get authSendNewCode => 'புதிய குறியீட்டை அனுப்பு';

  @override
  String get authDoLater => 'பிறகு செய்கிறேன்';

  @override
  String get authSignupPaused => 'பதிவுகள் நிறுத்தப்பட்டுள்ளன';

  @override
  String get authSignupPausedBody => 'இப்போது புதிய கணக்குகளை உருவாக்க முடியாது. பிறகு மீண்டும் முயலவும்.';

  @override
  String get authSignupTitle => 'உங்கள் இலவசக் கணக்கை உருவாக்குங்கள்';

  @override
  String get authSignupBody => 'முதலில் என்ன செய்ய விரும்புகிறீர்கள்? மற்றவற்றை அதே கணக்கில் செய்யலாம்.';

  @override
  String get authHaveAccount => 'ஏற்கனவே கணக்கு உள்ளதா?';

  @override
  String get authFewDetails => 'சில விவரங்கள்';

  @override
  String authSigningUpAs(String type) {
    return '$type ஆகப் பதிவு செய்கிறீர்கள்.';
  }

  @override
  String get authYourName => 'உங்கள் பெயர்';

  @override
  String get authMobileNumber => 'மொபைல் எண்';

  @override
  String get authEmail => 'மின்னஞ்சல்';

  @override
  String get authCreatingAccount => 'கணக்கை உருவாக்குகிறது';

  @override
  String authStepOf(int step, int total) {
    return 'படி $step / $total';
  }

  @override
  String get onbSkip => 'தவிர்';

  @override
  String get onbGoHome => 'என் முகப்புக்குச் செல்';

  @override
  String get onbNext => 'அடுத்து';

  @override
  String get onbGetStarted => 'தொடங்குங்கள்';

  @override
  String get onbJobsTitle => 'உங்கள் அருகில் வேலைகள், இன்றே';

  @override
  String get onbJobsBody => 'உங்கள் நகரத்தில் முழுநேர மற்றும் பகுதிநேர வேலைகள். ஒரே தட்டலில் விண்ணப்பித்து, முதலாளியுடன் சாட் செய்யுங்கள்.';

  @override
  String get onbLocalTitle => 'வீட்டுக்கு அருகில் தினசரி வேலை';

  @override
  String get onbLocalBody => 'சமையல்காரர், டிரைவர், எலக்ட்ரீஷியன், உதவியாளர்: சில நிமிடங்களில் உள்ளூர் வேலையோ பணியாளரோ கண்டறியுங்கள்.';

  @override
  String get onbSellTitle => 'அருகிலேயே வாங்குங்கள், விற்குங்கள்';

  @override
  String get onbSellBody => 'இனி தேவையில்லாததை விற்று, உங்கள் பகுதி மக்களிடமிருந்து நல்ல டீல்களைப் பெறுங்கள்.';

  @override
  String get onbSafeTitle => 'பாதுகாப்பானது, ஜாலியானதும் கூட';

  @override
  String get onbSafeBody =>
      'சரிபார்க்கப்பட்ட பேட்ஜைப் பாருங்கள், ஆப்பிற்குள்ளேயே சாட் செய்யுங்கள், கேம்ஸ் விளையாடி பிரீமியத்துக்கான நாணயங்களைப் பெறுங்கள்.';

  @override
  String get onbWhereTitle => 'நீங்கள் எங்கே இருக்கிறீர்கள்?';

  @override
  String get onbWhereBody => 'உங்கள் அருகிலுள்ள விளம்பரங்களையும் வேலைகளையும் முதலில் காட்டுவோம். இதை எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get onbSearchCity => 'உங்கள் நகரத்தைத் தேடுங்கள்';

  @override
  String onbNoCity(String query) {
    return '\"$query\" க்குப் பொருந்தும் நகரம் இல்லை.';
  }

  @override
  String get accMobileSaved => 'மொபைல் எண் சேமிக்கப்பட்டது';

  @override
  String get accEmailSaved => 'மின்னஞ்சல் சேமிக்கப்பட்டது';

  @override
  String get accContactIntro =>
      'வாங்குபவர்கள், முதலாளிகள் மற்றும் பணியாளர்கள் உங்கள் எண்ணில் உங்களைத் தொடர்புகொள்வார்கள். இரண்டில் எதைக் கொண்டும் உள்நுழையலாம்.';

  @override
  String get accMobileSavedBody => 'இது சரிபார்க்கப்பட்டு இப்போது உங்கள் கணக்கில் உள்ளது.';

  @override
  String get accEmailSavedBody => 'இது சரிபார்க்கப்பட்டு இப்போது உங்கள் கணக்கில் உள்ளது. அடுத்த முறை இதைக் கொண்டு உள்நுழையலாம்.';

  @override
  String get accMobileNumber => 'மொபைல் எண்';

  @override
  String get accEmail => 'மின்னஞ்சல்';

  @override
  String get accNotAddedYet => 'இன்னும் சேர்க்கப்படவில்லை';

  @override
  String accContactVerified(String value) {
    return '$value · சரிபார்க்கப்பட்டது';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · சரிபார்க்கப்படவில்லை';
  }

  @override
  String get accChange => 'மாற்று';

  @override
  String get accAddNumber => 'எண்ணைச் சேர்';

  @override
  String get accAddEmail => 'மின்னஞ்சலைச் சேர்';

  @override
  String get accNewMobileNumber => 'புதிய மொபைல் எண்';

  @override
  String get accNewEmail => 'புதிய மின்னஞ்சல்';

  @override
  String accCodeNoteNumber(int n) {
    return 'அதற்கு $n இலக்க குறியீட்டை அனுப்புவோம். குறியீட்டை உள்ளிடும் வரை உங்கள் தற்போதைய எண்ணே இருக்கும்.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'அதற்கு $n இலக்க குறியீட்டை அனுப்புவோம். குறியீட்டை உள்ளிடும் வரை உங்கள் தற்போதைய மின்னஞ்சலே இருக்கும்.';
  }

  @override
  String get accSendCode => 'குறியீட்டை அனுப்பு';

  @override
  String get accSending => 'அனுப்புகிறது';

  @override
  String get accCheckNewNumber => 'உங்கள் புதிய எண்ணைப் பாருங்கள்';

  @override
  String get accCheckNewEmail => 'உங்கள் புதிய மின்னஞ்சலைப் பாருங்கள்';

  @override
  String accCodeSentTo(int n, String target) {
    return '$target க்கு $n இலக்க குறியீட்டை அனுப்பினோம்.';
  }

  @override
  String get accCode => 'குறியீடு';

  @override
  String get accVerifyAndSave => 'சரிபார்த்துச் சேமி';

  @override
  String get accChecking => 'சரிபார்க்கிறது';

  @override
  String get accUseDifferentNumber => 'வேறு எண்ணைப் பயன்படுத்து';

  @override
  String get accUseDifferentEmail => 'வேறு மின்னஞ்சலைப் பயன்படுத்து';

  @override
  String accResendIn(int seconds) {
    return '$seconds வி. இல் மீண்டும் அனுப்பலாம்';
  }

  @override
  String get accSendNewCode => 'புதிய குறியீட்டை அனுப்பு';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'உறுதிப்படுத்த $word என டைப் செய்யவும்.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'உறுதிப்படுத்த $word என டைப் செய்யவும்';
  }

  @override
  String get accDeleteForGoodQ => 'உங்கள் கணக்கை நிரந்தரமாக நீக்கவா?';

  @override
  String get accDeleteForGood => 'உங்கள் கணக்கை நிரந்தரமாக நீக்கு';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களுக்குள்',
      one: '$days நாளுக்குள்',
      zero: '$days நாட்களுக்குள்',
    );
    return 'எல்லா சாதனங்களிலிருந்தும் நீங்கள் வெளியேற்றப்படுவீர்கள். ரத்து செய்ய $_temp0 உள்நுழையவும். அதன் பிறகு இதைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get accDeleteMyAccount => 'என் கணக்கை நீக்கு';

  @override
  String get accDeleteScheduled => 'உங்கள் கணக்கு நீக்கத்துக்குத் திட்டமிடப்பட்டுள்ளது';

  @override
  String accDeleteScheduledBody(String when) {
    return 'எல்லா இடங்களிலிருந்தும் நீங்கள் வெளியேற்றப்பட்டீர்கள், உங்கள் சுயவிவரமும் போஸ்ட்களும் மறைக்கப்பட்டுள்ளன. மனம் மாறிவிட்டதா? $when க்கு முன் உள்நுழைந்தால் ரத்தாகிவிடும்.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'திரும்பப்பெறும் காலத்தின் முடிவு';

  @override
  String get accGoToHomePage => 'முகப்புப் பக்கத்துக்குச் செல்';

  @override
  String get accDeleteReadWhat => 'எது நீக்கப்படும், எது வைக்கப்படும் என்று படியுங்கள்';

  @override
  String get accDeleteBullet1 =>
      'உங்கள் சுயவிவரம், விளம்பரங்கள் மற்றும் உள்ளூர் வேலை போஸ்ட்கள் உடனே மறைக்கப்படும், எல்லா சாதனங்களிலிருந்தும் நீங்கள் வெளியேற்றப்படுவீர்கள்.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களுக்குள்',
      one: '$days நாளுக்குள்',
      zero: '$days நாட்களுக்குள்',
    );
    return 'ரத்து செய்ய $_temp0 உள்நுழையவும். அதன் பிறகு இதைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get accDeleteBullet3 => 'கட்டணத் திட்டங்களுக்குப் பணம் திருப்பித் தரப்படாது.';

  @override
  String get accYourPassword => 'உங்கள் கடவுச்சொல்';

  @override
  String get accPasswordAgainEmpty => 'புதிய கடவுச்சொல்லை மீண்டும் டைப் செய்யவும்.';

  @override
  String get accPasswordMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get accCurrentPasswordEmpty => 'உங்கள் தற்போதைய கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get accCurrentPasswordWrong => 'அது உங்கள் தற்போதைய கடவுச்சொல் அல்ல.';

  @override
  String get accSetPassword => 'கடவுச்சொல்லை அமை';

  @override
  String get accChangePassword => 'கடவுச்சொல்லை மாற்று';

  @override
  String accPasswordLastChanged(String ago) {
    return 'கடைசியாக $ago மாற்றப்பட்டது.';
  }

  @override
  String get accPasswordIntroChange => 'வேறு எங்கும் பயன்படுத்தாத கடவுச்சொல்லைப் பயன்படுத்தவும். மற்ற சாதனங்களிலிருந்து வெளியேற்றப்படும்.';

  @override
  String get accPasswordIntroSet => 'உங்கள் மின்னஞ்சல் அல்லது எண் மற்றும் இந்தக் கடவுச்சொல் மூலம் உள்நுழையவும்.';

  @override
  String get accCurrentPassword => 'தற்போதைய கடவுச்சொல்';

  @override
  String get accNewPassword => 'புதிய கடவுச்சொல்';

  @override
  String get accPasswordMustDiffer => 'உங்கள் புதிய கடவுச்சொல் தற்போதையதிலிருந்து வேறுபட்டதாக இருக்க வேண்டும்.';

  @override
  String get accTypeItAgain => 'மீண்டும் டைப் செய்யவும்';

  @override
  String get accForgotCurrentPassword => 'தற்போதைய கடவுச்சொல்லை மறந்துவிட்டீர்களா?';

  @override
  String get accUpdatePassword => 'கடவுச்சொல்லைப் புதுப்பி';

  @override
  String get accSetPasswordButton => 'கடவுச்சொல்லை அமை';

  @override
  String get accStrongPasswordHas => 'வலுவான கடவுச்சொல்லில் இருக்க வேண்டியவை';

  @override
  String accRuleMinChars(int min) {
    return 'குறைந்தது $min எழுத்துகள்';
  }

  @override
  String get accRuleNumber => 'ஒரு எண்';

  @override
  String get accRuleSymbol => '! அல்லது - போன்ற ஒரு குறியீடு';

  @override
  String get accPasswordTip => 'mango-river-42 போல ஒரு எண்ணுடன் மூன்று சீரற்ற சொற்கள் வலுவானவை, நினைவில் வைக்கவும் எளிது.';

  @override
  String get accPasswordChanged => 'கடவுச்சொல் மாற்றப்பட்டது';

  @override
  String get accPasswordChangedBody => 'அடுத்த முறை உள்நுழையும்போது புதிய கடவுச்சொல்லைப் பயன்படுத்தவும்.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மற்ற சாதனங்களிலிருந்து',
      one: '$count மற்ற சாதனத்திலிருந்து',
      zero: '$count மற்ற சாதனங்களிலிருந்து',
    );
    return '$_temp0 உங்களை வெளியேற்றினோம்.';
  }

  @override
  String get accSeeWhereLoggedIn => 'நீங்கள் எங்கே உள்நுழைந்துள்ளீர்கள் என்று பாருங்கள்';

  @override
  String accRuleDone(String label) {
    return '$label: முடிந்தது';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: இன்னும் இல்லை';
  }

  @override
  String get accPrivacyHelpShowPhone => 'ஆஃப்: வாங்குபவர்கள் சாட் மூலம் மட்டுமே உங்களைத் தொடர்புகொள்வார்கள்';

  @override
  String get accPrivacyHelpShowOnline => 'மற்றவர்கள் சாட்டில் \"ஆன்லைன்\" எனப் பார்ப்பார்கள்';

  @override
  String get accPrivacyHelpPersonalisedAds => 'பொருத்தமான விளம்பரங்களைக் காட்ட என் செயல்பாட்டைப் பயன்படுத்து';

  @override
  String get accPrivacyHelpSearchable => 'உங்கள் ரெஸ்யூம் முதலாளிகளின் தேடலில் தோன்றும்';

  @override
  String get accPrivacyHelpWhatsapp => 'குறியீடுகள், புதுப்பிப்புகள் WhatsApp-இல், இதை இயக்கிய பிறகே';

  @override
  String accSavedAnnounce(String what) {
    return '$what. சேமிக்கப்பட்டது.';
  }

  @override
  String get accNotifIntro => 'எதைப் பற்றி, எங்கே அறிவிப்பு வேண்டும் என்று தேர்ந்தெடுங்கள். மாற்றங்கள் உடனுக்குடன் சேமிக்கப்படும்.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$channel மூலம் $topic';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$channel மூலம் $topic ஆன்';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$channel மூலம் $topic ஆஃப்';
  }

  @override
  String get accSafetyMessagesAlways => 'உள்நுழைவு குறியீடுகள் போன்ற உங்கள் கணக்கின் பாதுகாப்பு பற்றிய செய்திகள் எப்போதும் அனுப்பப்படும்.';

  @override
  String get accPrivacyIntro => 'மற்றவர்கள் எதைப் பார்க்கலாம் என்று முடிவு செய்யுங்கள். மாற்றங்கள் உடனுக்குடன் சேமிக்கப்படும்.';

  @override
  String accOptionOn(String option) {
    return '$option ஆன்';
  }

  @override
  String accOptionOff(String option) {
    return '$option ஆஃப்';
  }

  @override
  String get accLabelHeadline => 'ஒரு தலைப்பு வரி';

  @override
  String get accLabelBio => 'உங்களைப் பற்றி சில வரிகள்';

  @override
  String get accPhotosOpenFailed => 'உங்கள் புகைப்படங்களைத் திறக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String accPhotoType(String types) {
    return '$types புகைப்படத்தைப் பயன்படுத்தவும்.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'புகைப்படம் அதிகபட்சம் $mb MB இருக்கலாம்.';
  }

  @override
  String get accFileEmpty => 'கோப்பு காலியாக உள்ளது.';

  @override
  String get accPhotoSaved => 'புகைப்படம் சேமிக்கப்பட்டது';

  @override
  String get accAddPhoto => 'புகைப்படம் சேர்';

  @override
  String get accChangePhoto => 'புகைப்படத்தை மாற்று';

  @override
  String get accNoMobile => 'மொபைல் எண் இல்லை';

  @override
  String get accMobileVerified => 'மொபைல் சரிபார்க்கப்பட்டது';

  @override
  String get accMobileNotVerified => 'மொபைல் சரிபார்க்கப்படவில்லை';

  @override
  String get accEmailVerified => 'மின்னஞ்சல் சரிபார்க்கப்பட்டது';

  @override
  String get accEmailNotVerified => 'மின்னஞ்சல் சரிபார்க்கப்படவில்லை';

  @override
  String get accProfileUpdated => 'சுயவிவரம் புதுப்பிக்கப்பட்டது';

  @override
  String get accPersonalDetails => 'தனிப்பட்ட விவரங்கள்';

  @override
  String get accFullName => 'முழுப் பெயர்';

  @override
  String get accCity => 'நகரம்';

  @override
  String get accTypeYourCity => 'உங்கள் நகரத்தை டைப் செய்யவும்';

  @override
  String get accHeadline => 'தலைப்பு வரி';

  @override
  String get accHeadlineHint => 'எ.கா. டிரைவர், 5 ஆண்டுகள் · பழைய போன்கள் விற்பவர்';

  @override
  String get accHeadlineHelp => 'நீங்கள் என்ன செய்கிறீர்கள், ஒரே வரியில். நீங்கள் சாட் செய்பவர்களுக்குக் காட்டப்படும்.';

  @override
  String get accAbout => 'உங்களைப் பற்றி';

  @override
  String get accAboutHint => 'உங்களைப் பற்றி சில வரிகள்';

  @override
  String get accUnsavedChanges => 'சேமிக்காத மாற்றங்கள்';

  @override
  String get accAllChangesSaved => 'எல்லா மாற்றங்களும் சேமிக்கப்பட்டன';

  @override
  String get accSaveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get accSaving => 'சேமிக்கிறது';

  @override
  String get accAddMobileHint => 'வாங்குபவர்கள், முதலாளிகள் மற்றும் பணியாளர்கள் உங்களை அழைக்க ஒரு எண்ணைச் சேர்க்கவும்';

  @override
  String get accAddEmailHint => 'அதைக் கொண்டு உள்நுழையவும் அப்டேட்களைப் பெறவும் ஒன்றைச் சேர்க்கவும்';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system இல் $browser';
  }

  @override
  String get accLogOut => 'வெளியேறு';

  @override
  String get accLoggedOutHere => 'இந்தச் சாதனத்தில் வெளியேறிவிட்டீர்கள்';

  @override
  String get accLogOutThisDeviceQ => 'இந்தச் சாதனத்தில் வெளியேறவா?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device இலிருந்து வெளியேறவா?';
  }

  @override
  String get accLogOutOneBody => 'அதைப் பயன்படுத்துபவர் மீண்டும் உள்நுழைய வேண்டும்.';

  @override
  String get accDeviceLoggedOut => 'அந்தச் சாதனம் வெளியேற்றப்பட்டது.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மற்ற சாதனங்களிலிருந்து',
      one: '$count மற்ற சாதனத்திலிருந்து',
      zero: '$count மற்ற சாதனங்களிலிருந்து',
    );
    return '$_temp0 வெளியேறவா?';
  }

  @override
  String get accLogOutOthersBody => 'அவற்றைப் பயன்படுத்துபவர்கள் மீண்டும் உள்நுழைய வேண்டும். நீங்கள் இங்கே உள்நுழைந்தே இருப்பீர்கள்.';

  @override
  String get accLoggedOutOthersDone => 'மற்ற எல்லா சாதனங்களிலிருந்தும் வெளியேற்றப்பட்டது.';

  @override
  String get accLogOutEverywhereQ => 'எல்லா இடங்களிலிருந்தும் வெளியேறவா?';

  @override
  String get accLogOutEverywhereBody => 'இது உட்பட எல்லா சாதனங்களிலும் மீண்டும் உள்நுழைய வேண்டும்.';

  @override
  String get accLoggedOutEverywhere => 'எல்லா இடங்களிலிருந்தும் வெளியேற்றப்பட்டது';

  @override
  String get accSessionsIntro => 'ஒரு சாதனம் தெரியவில்லையா? அதை வெளியேற்றி உங்கள் கடவுச்சொல்லை மாற்றுங்கள்.';

  @override
  String get accLogOutAllOthers => 'மற்ற எல்லா சாதனங்களிலிருந்தும் வெளியேறு';

  @override
  String get accLogOutEverywhere => 'எல்லா இடங்களிலிருந்தும் வெளியேறு';

  @override
  String get accActiveNow => 'இப்போது செயலில்';

  @override
  String accLastUsed(String ago) {
    return 'கடைசியாக $ago பயன்படுத்தப்பட்டது';
  }

  @override
  String get accThisDevice => 'இந்த சாதனம்';

  @override
  String accLogOutDevice(String device) {
    return '$device இலிருந்து வெளியேறு';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins நாணயங்கள்';
  }

  @override
  String get accEarningPaused => 'உங்கள் கணக்கில் சம்பாதிப்பது நிறுத்தப்பட்டுள்ளது.';

  @override
  String get accCheckinDuplicate => 'இன்று ஏற்கனவே செக்-இன் செய்துவிட்டீர்கள்.';

  @override
  String get accCheckinNothing => 'இப்போது செக்-இன் செய்தால் எதுவும் கிடைக்காது.';

  @override
  String get accEarnCheckin => 'தினமும் செக்-இன் செய்யுங்கள். தொடர்ந்து செய்தால் போனஸ் கிடைக்கும்.';

  @override
  String get accEarnGamePlay => 'உள்நுழைந்திருக்கும்போது எந்த கேமையும் முடியுங்கள்.';

  @override
  String get accEarnGameWin => 'ஒரு கேமில் புதிய லெவலை அடையுங்கள், அல்லது தினசரி கேமை விளையாடுங்கள்.';

  @override
  String get accEarnGameBadge => 'ஒரு கேம் பேட்ஜ் பெறுங்கள். ஒவ்வொரு பேட்ஜுக்கும் ஒருமுறை கிடைக்கும்.';

  @override
  String get accEarnInvite => 'உங்கள் நண்பர் உங்கள் இணைப்பு மூலம் சேர்ந்து தனது எண்ணைச் சரிபார்த்ததும் கிடைக்கும்.';

  @override
  String get accPlay => 'விளையாடு';

  @override
  String get accSeeGames => 'கேம்களைப் பார்';

  @override
  String get accInvite => 'அழைப்பு அனுப்பு';

  @override
  String get accTabEarn => 'சம்பாதி';

  @override
  String get accTabHistory => 'வரலாறு';

  @override
  String get accTabInvite => 'நண்பர்களை அழை';

  @override
  String get accRulesNote =>
      'நாணயங்கள் பணம் அல்ல. அவற்றைப் பணமாக மாற்றவோ வேறொருவருக்கு அனுப்பவோ முடியாது. ஒவ்வொரு வழியிலும் அதன் தினசரி வரம்பு வரை மட்டுமே கிடைக்கும்.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'நாணயங்கள் பணம் அல்ல. அவற்றைப் பணமாக மாற்றவோ வேறொருவருக்கு அனுப்பவோ முடியாது, பெற்ற $days நாட்களுக்குப் பிறகு காலாவதியாகும், பழையவை முதலில். ஒவ்வொரு வழியிலும் அதன் தினசரி வரம்பு வரை மட்டுமே கிடைக்கும்.';
  }

  @override
  String get accPausedBody => 'உங்கள் நாணயங்கள் உங்களிடமே இருக்கும். இது தவறு என்று நினைத்தால், ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get accWaysToEarn => 'சம்பாதிக்கும் வழிகள்';

  @override
  String get accNoWaysToEarn => 'இப்போது சம்பாதிக்க வழிகள் இல்லை';

  @override
  String get accNoWaysToEarnBody => 'விரைவில் மீண்டும் பாருங்கள்: நாணயங்கள் சம்பாதிக்கப் புதிய வழிகள் வருகின்றன.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'உங்கள் நாணயங்கள்: $amount';
  }

  @override
  String get accYourCoins => 'உங்கள் நாணயங்கள்';

  @override
  String accEarnedTotal(String amount) {
    return 'மொத்தம் $amount சம்பாதித்தீர்கள்';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'தொடர்ந்து $days நாட்கள்',
      one: 'தொடர்ந்து $days நாள்',
      zero: 'தொடர்ந்து $days நாட்கள்',
    );
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'தொடர்ச்சியைத் தொடங்குங்கள்';

  @override
  String accStreakLabel(int days, int length) {
    return 'தொடர்ச்சி: $length இல் $days நாட்கள்';
  }

  @override
  String get accCheckinOff => 'தினசரி செக்-இன் இப்போதைக்கு நிறுத்தப்பட்டுள்ளது.';

  @override
  String get accCheckedInToday => 'இன்று செக்-இன் செய்தீர்கள்';

  @override
  String accCheckinButton(int coins) {
    return 'செக்-இன் · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'தொடர்ச்சியின் $day ஆவது நாளில் $coins நாணயங்கள் கிடைக்கும்.';
  }

  @override
  String get accPerBadge => 'ஒவ்வொரு பேட்ஜுக்கும்';

  @override
  String accUsedToday(int used, int cap) {
    return 'இன்று $cap இல் $used';
  }

  @override
  String get accDoneToday => 'இன்று முடிந்தது';

  @override
  String get accNoCoinsYet => 'இன்னும் நாணயங்கள் இல்லை';

  @override
  String get accNoCoinsYetBody => 'உங்கள் முதல் நாணயங்களைப் பெற இன்று செக்-இன் செய்யுங்கள், ஒரு கேம் விளையாடுங்கள் அல்லது ஒரு நண்பரை அழையுங்கள்.';

  @override
  String get accCoins => 'நாணயங்கள்';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site குழுவால்';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'உங்கள் இணைப்பு மூலம் சேர்ந்து $days நாட்களுக்குள் மொபைல் எண்ணைச் சரிபார்க்கும் ஒவ்வொரு நண்பருக்கும் $coins நாணயங்கள்.';
  }

  @override
  String get accInvitePaused => 'அழைப்பு வெகுமதிகள் இப்போது நிறுத்தப்பட்டுள்ளன. நண்பர்கள் உங்கள் இணைப்பு மூலம் இன்னும் சேரலாம்.';

  @override
  String get accYourInvites => 'உங்கள் அழைப்புகள்';

  @override
  String get accNoInvites => 'இன்னும் யாரும் இல்லை. உங்கள் இணைப்பு மூலம் சேரும் நண்பர்கள் இங்கே தெரிவார்கள்.';

  @override
  String accInviteJoined(String ago) {
    return '$ago சேர்ந்தார்';
  }

  @override
  String get accInviteWaiting => 'அவர் எண்ணைச் சரிபார்க்கக் காத்திருக்கிறது';

  @override
  String accInviteShareText(String site, String link) {
    return 'நான் $site இல் அருகிலுள்ள வேலைகள், வீடுகள் மற்றும் நல்ல டீல்களைக் கண்டுபிடிக்கிறேன். இது இலவசம். என் இணைப்பு மூலம் சேருங்கள்: $link';
  }

  @override
  String get accLinkCopied => 'இணைப்பு நகலெடுக்கப்பட்டது';

  @override
  String get accCouldNotOpen => 'இதைத் திறக்க முடியவில்லை. அதற்குப் பதிலாக இணைப்பை நகலெடுக்கவும்.';

  @override
  String accInviteCode(String code) {
    return 'குறியீடு $code';
  }

  @override
  String get accCopied => 'நகலெடுக்கப்பட்டது';

  @override
  String get accCopy => 'நகல்';

  @override
  String accJoinMeOn(String site) {
    return '$site இல் என்னுடன் சேருங்கள்';
  }

  @override
  String get jobsApplyTitle => 'விண்ணப்பி';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return '$role கணக்குகள் மட்டுமே விண்ணப்பிக்க முடியும்';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'நீங்கள் $role ஆக உள்நுழைந்துள்ளீர்கள்.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types கோப்பைப் பயன்படுத்தவும்.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'கோப்பு அதிகபட்சம் $mb MB இருக்கலாம்.';
  }

  @override
  String get jobsResumeEmpty => 'கோப்பு காலியாக உள்ளது.';

  @override
  String get jobsApplicationSent => 'விண்ணப்பம் அனுப்பப்பட்டது';

  @override
  String get jobsAnswerThis => 'இந்தக் கேள்விக்குப் பதிலளிக்கவும்.';

  @override
  String get jobsResume => 'ரெஸ்யூம்';

  @override
  String jobsUploadingFile(String name) {
    return '$name பதிவேறுகிறது';
  }

  @override
  String get jobsUploadResume => 'ரெஸ்யூமைப் பதிவேற்று (விருப்பத்தேர்வு)';

  @override
  String get jobsCoverNoteName => 'ஒரு அறிமுகக் குறிப்பு';

  @override
  String get jobsCoverNoteLabel => 'அறிமுகக் குறிப்பு (விருப்பத்தேர்வு)';

  @override
  String get jobsCoverNoteHint => 'நீங்கள் ஏன் பொருத்தமானவர்?';

  @override
  String get jobsSendApplication => 'விண்ணப்பத்தை அனுப்பு';

  @override
  String get jobsSending => 'அனுப்புகிறது';

  @override
  String get jobsYourAnswerName => 'உங்கள் பதில்';

  @override
  String get jobsYes => 'ஆம்';

  @override
  String get jobsNo => 'இல்லை';

  @override
  String get jobsVerifiedCompany => 'சரிபார்க்கப்பட்ட நிறுவனம்';

  @override
  String get jobsClosed => 'மூடப்பட்டது';

  @override
  String jobsAppliedCount(int count) {
    return '$count பேர் விண்ணப்பித்தனர்';
  }

  @override
  String get jobsLocation => 'இடம்';

  @override
  String get jobsJobType => 'வேலை வகை';

  @override
  String get jobsWorkMode => 'வேலை முறை';

  @override
  String get jobsExperience => 'அனுபவம்';

  @override
  String get jobsEducation => 'கல்வி';

  @override
  String get jobsOpenings => 'காலியிடங்கள்';

  @override
  String get jobsHiring => 'பணியமர்த்தல் வகை';

  @override
  String get jobsNoLongerTaking => 'இனி விண்ணப்பங்கள் ஏற்கப்படாது';

  @override
  String get jobsSkills => 'திறன்கள்';

  @override
  String get jobsAboutJob => 'வேலையைப் பற்றி';

  @override
  String get jobsRequirements => 'தேவைகள்';

  @override
  String get jobsResponsibilities => 'பொறுப்புகள்';

  @override
  String get jobsPerks => 'உங்களுக்கு என்ன கிடைக்கும்';

  @override
  String get jobsDocuments => 'கொண்டு வர வேண்டிய ஆவணங்கள்';

  @override
  String get jobsDocumentsNote => 'நேர்காணலில் அல்லது சேரும்போது காட்டுங்கள். அதற்கு முன் நகல்களை அனுப்பவோ பணம் கொடுக்கவோ வேண்டாம்.';

  @override
  String get jobsInterviewSteps => 'நேர்காணல் எப்படி நடக்கும்';

  @override
  String get jobsBenefits => 'சலுகைகள்';

  @override
  String get jobsSimilarJobs => 'இதுபோன்ற வேலைகள்';

  @override
  String get jobsSaved => 'வேலை சேமிக்கப்பட்டது';

  @override
  String get jobsRemovedFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கப்பட்டது';

  @override
  String get jobsRemoveFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கு';

  @override
  String get jobsSaveJob => 'வேலையைச் சேமி';

  @override
  String get jobsApplyNow => 'இப்போதே விண்ணப்பி';

  @override
  String get jobsApplicationsClosed => 'விண்ணப்பங்கள் மூடப்பட்டன';

  @override
  String get jobsFindNext => 'உங்கள் அடுத்த வேலையைக் கண்டறியுங்கள்';

  @override
  String get jobsSearchHint => 'வேலைத் தலைப்பு, திறன் அல்லது நிறுவனம்';

  @override
  String get jobsClearSearch => 'தேடலை அழி';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count வேலைகள்', one: '$count வேலை', zero: '$count வேலைகள்');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'பொருந்தும் வேலைகள் இல்லை';

  @override
  String get jobsNoMatchBody => 'குறைவான ஃபில்டர்களை அல்லது வேறு தேடலை முயலவும்.';

  @override
  String get jobsAppsForSeekers => 'விண்ணப்பங்கள் வேலை தேடுபவர்களுக்கானவை';

  @override
  String get jobsAppsForSeekersBody =>
      'நீங்கள் வணிகக் கணக்கில் உள்நுழைந்துள்ளீர்கள். உங்கள் விண்ணப்பங்களைப் பார்க்க வேலை தேடுபவர் கணக்கில் உள்நுழையவும்.';

  @override
  String get jobsTrackEvery => 'நீங்கள் விண்ணப்பித்த ஒவ்வொரு வேலையையும் கண்காணியுங்கள்';

  @override
  String get jobsAll => 'அனைத்தும்';

  @override
  String get jobsNothingInList => 'இந்தப் பட்டியலில் எதுவும் இல்லை';

  @override
  String get jobsTryAnotherStage => 'வேறு நிலையை முயலவும்.';

  @override
  String get jobsNoApplications => 'இன்னும் விண்ணப்பங்கள் இல்லை';

  @override
  String get jobsNoApplicationsBody =>
      'ஒரு வேலைக்கு விண்ணப்பித்து, ஒவ்வொரு படியையும் இங்கே பின்தொடருங்கள்: பார்க்கப்பட்டது, ஷார்ட்லிஸ்ட், நேர்காணல், தேர்வு.';

  @override
  String get jobsFindJobs => 'வேலைகளைத் தேடு';

  @override
  String get jobsMyApplications => 'என் விண்ணப்பங்கள்';

  @override
  String get jobsWithdrawQ => 'உங்கள் விண்ணப்பத்தைத் திரும்பப் பெறவா?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title க்கு நீங்கள் பரிசீலிக்கப்பட மாட்டீர்கள். இதைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get jobsKeepIt => 'வைத்திரு';

  @override
  String get jobsWithdraw => 'திரும்பப் பெறு';

  @override
  String get jobsWithdrawn => 'விண்ணப்பம் திரும்பப் பெறப்பட்டது';

  @override
  String get jobsRejectedNote => 'இந்த முறை தேர்வாகவில்லை. முதலாளி மற்ற விண்ணப்பதாரர்களைத் தேர்ந்தெடுத்தார்.';

  @override
  String get jobsWithdrewNote => 'இந்த விண்ணப்பத்தை நீங்கள் திரும்பப் பெற்றீர்கள்.';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago விண்ணப்பித்தீர்கள்';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago புதுப்பிக்கப்பட்டது';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'நிலை: $stage';
  }

  @override
  String get companyCity => 'நகரம்';

  @override
  String get companyTypeCity => 'நகரத்தை டைப் செய்யவும்';

  @override
  String companyClearFilter(String label) {
    return '$label ஐ அழி';
  }

  @override
  String get companyIntro => 'சுயவிவரங்களும் திறந்த வேலைகளும். நேரடியாக, இலவசமாக விண்ணப்பியுங்கள்.';

  @override
  String get companyNameHint => 'நிறுவனத்தின் பெயர்';

  @override
  String get companyIndustry => 'தொழில்துறை';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிறுவனங்கள் கிடைத்தன',
      one: '$count நிறுவனம் கிடைத்தது',
      zero: '$count நிறுவனங்கள் கிடைத்தன',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'இப்போது ஆள் எடுக்கும் நிறுவனங்கள்';

  @override
  String get companiesNoMatch => 'பொருந்தும் நிறுவனங்கள் இல்லை';

  @override
  String get companiesNoneYet => 'இன்னும் நிறுவனங்கள் இல்லை';

  @override
  String get companiesNoMatchBody => 'சிறிய பெயரை அல்லது குறைவான ஃபில்டர்களை முயலவும்.';

  @override
  String get companiesNoneYetBody => 'நிறுவனங்கள் சேரும்போது இங்கே தெரியும்.';

  @override
  String get companiesClearAll => 'எல்லா ஃபில்டர்களையும் அழி';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count திறந்த வேலைகள்',
      one: '$count திறந்த வேலை',
      zero: '$count திறந்த வேலைகள்',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'நிறுவனம்';

  @override
  String companyCouldNotOpen(String url) {
    return '$url ஐத் திறக்க முடியவில்லை';
  }

  @override
  String get companySize => 'நிறுவனத்தின் அளவு';

  @override
  String get companyFounded => 'நிறுவப்பட்டது';

  @override
  String get companyHeadquarters => 'தலைமையகம்';

  @override
  String get companyType => 'வகை';

  @override
  String get companyWebsite => 'இணையதளம்';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வேலைகள் போஸ்ட் செய்யப்பட்டன',
      one: '$count வேலை போஸ்ட் செய்யப்பட்டது',
      zero: '$count வேலைகள் போஸ்ட் செய்யப்பட்டன',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name பற்றி';
  }

  @override
  String companyNoDescription(String name) {
    return '$name இன்னும் விவரம் சேர்க்கவில்லை.';
  }

  @override
  String get companyMission => 'நோக்கம்';

  @override
  String get companyBenefits => 'சலுகைகள்';

  @override
  String companyJobsAt(String name) {
    return '$name இல் வேலைகள்';
  }

  @override
  String get companyNoOpenJobs => 'இப்போது திறந்த வேலைகள் இல்லை';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name இன் புதிய வேலைகள் இங்கேயும் வேலைகள் பக்கத்திலும் தெரியும்.';
  }

  @override
  String get companyBrowseAllJobs => 'அனைத்து வேலைகளையும் உலாவு';

  @override
  String blogMinRead(int n) {
    return '$n நிமிட வாசிப்பு';
  }

  @override
  String get blogAll => 'அனைத்தும்';

  @override
  String get blogIntro => 'உங்கள் வேலை தேடல், பணம் மற்றும் அன்றாட வேலைக்கான குறிப்புகள்.';

  @override
  String get blogSearchHint => 'வலைப்பதிவில் தேடு';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count பதிவுகள்', one: '$count பதிவு', zero: '$count பதிவுகள்');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'வலைப்பதிவு';

  @override
  String get blogEmptyTitle => 'இன்னும் இங்கே பதிவுகள் இல்லை';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" க்கு எதுவும் இல்லை. சிறிய சொல்லை முயலவும், அல்லது ஒரு வகையைப் பாருங்கள்.';
  }

  @override
  String get blogEmptyBody => 'ஒரு வகையைப் பாருங்கள், அல்லது எல்லா பதிவுகளையும் பாருங்கள்.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count வாசிப்புகள்', one: '$count வாசிப்பு', zero: '$count வாசிப்புகள்');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'அடிக்கடி கேட்கப்படும் கேள்விகள்';

  @override
  String get blogWrittenBy => 'எழுதியவர்';

  @override
  String get blogReadNext => 'அடுத்து படியுங்கள்';

  @override
  String get gamesIntro => 'இலவச மூளை, சொல், நினைவாற்றல் மற்றும் பொது அறிவு கேம்கள். மேலே செல்லச் செல்ல லெவல்கள் கடினமாகும்.';

  @override
  String get gamesAll => 'எல்லா கேம்களும்';

  @override
  String get gamesTitle => 'விளையாட்டுகள்';

  @override
  String get gamesEmptyTitle => 'இன்னும் இங்கே கேம்கள் இல்லை';

  @override
  String get gamesEmptyBody => 'வேறு வகையை முயலவும்.';

  @override
  String get gamesCoins => 'நாணயங்கள்';

  @override
  String get gamesDayStreak => 'நாள் தொடர்ச்சி';

  @override
  String get gamesPlayToday => 'அதைத் தக்கவைக்க இன்று விளையாடுங்கள்';

  @override
  String get gamesBestStreak => 'சிறந்த தொடர்ச்சி';

  @override
  String get gamesPlays => 'விளையாடிய முறை';

  @override
  String get gamesGuestPitch => 'தொடர்ச்சியைத் தக்கவைக்க, நாணயங்கள் சம்பாதிக்க மற்றும் லீடர்போர்டுகளில் சேர உள்நுழையவும்.';

  @override
  String gamesDaily(String date) {
    return 'தினசரி சவால் · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count முறை விளையாடப்பட்டது';
  }

  @override
  String gamesBest(String score) {
    return 'சிறந்தது $score';
  }

  @override
  String get gamesGame => 'கேம்';

  @override
  String get gamesSeeAll => 'எல்லா கேம்களையும் பார்';

  @override
  String gamesYourBest(String score) {
    return 'உங்கள் சிறந்தது $score';
  }

  @override
  String get gamesNotAvailable => 'இந்த கேம் கிடைக்கவில்லை';

  @override
  String get gamesTryAnother => 'இப்போதைக்கு வேறு கேமை முயலவும்.';

  @override
  String get gamesPlay => 'விளையாடு';

  @override
  String get gamesOpensInTab => 'ஆப்பிற்குள் ஒரு பிரவுசர் டேபில் திறக்கும்.';

  @override
  String get toolsCouldNotOpenPage => 'இந்தப் பக்கத்தைத் திறக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get toolsTool => 'கருவி';

  @override
  String get toolsSeeAll => 'எல்லா கருவிகளையும் பார்';

  @override
  String get toolsNotAvailable => 'இந்தக் கருவி கிடைக்கவில்லை';

  @override
  String get toolsNotAvailableBody => 'இது புதுப்பிக்கப்படுகிறது. இப்போதைக்கு வேறு கருவியை முயலவும்.';

  @override
  String get toolsOpen => 'கருவியைத் திற';

  @override
  String get toolsAllChip => 'அனைத்தும்';

  @override
  String get toolsIntro => 'கால்குலேட்டர்கள், கன்வர்ட்டர்கள், உரை, படம் மற்றும் டெவலப்பர் கருவிகள். பதிவு தேவையில்லை.';

  @override
  String get toolsSearchHint => 'கருவிகளைத் தேடு, எ.கா. EMI அல்லது GST';

  @override
  String get toolsMostUsed => 'அதிகம் பயன்படுத்தப்பட்டவை';

  @override
  String toolsResultsFor(String term) {
    return '“$term” க்கான முடிவுகள்';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” க்கான முடிவுகள் · $count';
  }

  @override
  String get toolsAll => 'எல்லா கருவிகளும்';

  @override
  String toolsAllCount(int count) {
    return 'எல்லா கருவிகளும் · $count';
  }

  @override
  String get toolsTitle => 'இலவசக் கருவிகள்';

  @override
  String get toolsEmptyTitle => 'இங்கே கருவிகள் இல்லை';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" க்கு இன்னும் கருவி இல்லை. வேறு சொல்லை முயலவும், அல்லது ஒரு வகையைப் பாருங்கள்.';
  }

  @override
  String get toolsEmptyBody => 'அதற்குப் பதிலாக ஒரு வகையைப் பாருங்கள்.';

  @override
  String toolsUseCount(String count) {
    return '$count பயன்பாடுகள்';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url ஐத் திறக்க முடியவில்லை';
  }

  @override
  String get infoOfficialSource => 'அதிகாரப்பூர்வ ஆதாரம்';

  @override
  String infoGovNotice(String site) {
    return '$site ஒரு தனியார் தளம், எந்த அரசு அமைப்பையும் பிரதிநிதித்துவப்படுத்தவில்லை. இந்தத் தகவல் பொது வழிகாட்டுதலுக்கு மட்டுமே; சமீபத்திய விதிகளுக்கு அதிகாரப்பூர்வ ஆதாரத்தைப் பாருங்கள்.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'அதிகாரப்பூர்வ ஆதாரம்: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'பொறுப்புத் துறப்பு மற்றும் எல்லா அதிகாரப்பூர்வ ஆதாரங்களும்';

  @override
  String get homeSearch => 'தேடு';

  @override
  String get homeNotifications => 'அறிவிப்புகள்';

  @override
  String homeNotificationsUnread(int count) {
    return 'அறிவிப்புகள், $count படிக்காதவை';
  }

  @override
  String get homeGuestTitle => 'உங்கள் அருகில் வேலைகள், வீடுகள் மற்றும் டீல்கள்';

  @override
  String homeGoodMorning(String name) {
    return 'காலை வணக்கம், $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'மதிய வணக்கம், $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'மாலை வணக்கம், $name';
  }

  @override
  String get homeWhatsNew => 'இன்றைய புதியவை இதோ.';

  @override
  String homeWhatsNewIn(String city) {
    return 'இன்று $city இல் உங்களுக்கான புதியவை இதோ.';
  }

  @override
  String get homeLatestJobs => 'சமீபத்திய வேலைகள்';

  @override
  String homeJobsIn(String city) {
    return '$city இல் வேலைகள்';
  }

  @override
  String get homeAllJobs => 'எல்லா வேலைகளும்';

  @override
  String get homeFreshAds => 'புதிய விளம்பரங்கள்';

  @override
  String get homeFreshAdsNear => 'உங்கள் அருகில் புதிய விளம்பரங்கள்';

  @override
  String get homeSeeAll => 'அனைத்தையும் பார்';

  @override
  String get homePickCity => 'நகரத்தைத் தேர்ந்தெடு';

  @override
  String get homeOneAccount => 'ஒரே இலவசக் கணக்கு';

  @override
  String get homeOneAccountBody => 'வேலைகளுக்கு விண்ணப்பியுங்கள், விளம்பரங்களைச் சேமியுங்கள், விற்பவர்களுடன் சாட் செய்யுங்கள்.';

  @override
  String get homeNothingYet => 'இன்னும் இங்கே எதுவும் இல்லை';

  @override
  String get homeHeroLine1 => 'வேலையும்.';

  @override
  String get homeHeroLine2 => 'பொருளும்.';

  @override
  String get homeHeroLine3 => 'எல்லாம் அருகிலேயே.';

  @override
  String get homeHeroSub => 'உங்கள் அருகில் வேலைகள், தினசரி வேலை மற்றும் சிறந்த டீல்கள்.';

  @override
  String get homeSearchHint => 'வீடுகள், வேலைகள், கார்கள், போன்கள் தேடுங்கள்…';

  @override
  String get homeExplore => 'வகை வாரியாகப் பாருங்கள்';

  @override
  String get homeLocalWork => 'இன்றைய வேலை: தினசரி வேலை';

  @override
  String get homeAllLocalWork => 'எல்லா உள்ளூர் வேலைகளும்';

  @override
  String get homeTrustTitle => 'இந்தியாவின் நம்பகமான உள்ளூர் சந்தை';

  @override
  String get homeTrust1Title => 'சரிபார்க்கப்பட்ட நபர்கள்';

  @override
  String get homeTrust1 => 'சரிபார்க்கப்பட்ட போன் எண்களும் நிறுவனங்களும் ஒவ்வொரு போஸ்ட்டிலும் குறிக்கப்பட்டுள்ளன.';

  @override
  String get homeTrust2Title => 'எண்ணைப் பகிராமல் சாட் செய்யுங்கள்';

  @override
  String get homeTrust2 => 'முதலில் QuikJob இலேயே பேசுங்கள்; விரும்பும்போது மட்டும் எண்ணைப் பகிருங்கள்.';

  @override
  String get homeTrust3Title => 'போஸ்ட் செய்வது எப்போதும் இலவசம்';

  @override
  String get homeTrust3 => 'வேலைகள், தினசரி வேலை மற்றும் விளம்பரங்கள், ஒரு நிமிடத்தில், கட்டணமின்றி போஸ்ட் செய்யலாம்.';

  @override
  String get tfTitle => 'இரண்டு-படி சரிபார்ப்பு';

  @override
  String get tfAppBody => 'உங்கள் authenticator ஆப்பைத் திறந்து, இந்தக் கணக்குக்கு அது காட்டும் 6 இலக்க குறியீட்டை உள்ளிடவும்.';

  @override
  String get tfBackupBody =>
      'இதை இயக்கியபோது நீங்கள் சேமித்த பேக்அப் குறியீடுகளில் ஒன்றை உள்ளிடவும். ஒவ்வொரு குறியீடும் ஒருமுறை மட்டுமே வேலை செய்யும்.';

  @override
  String get tfAppLabel => 'ஆப்பிலிருந்து குறியீடு';

  @override
  String get tfBackupLabel => 'பேக்அப் குறியீடு';

  @override
  String get tfUseBackup => 'போன் தொலைந்ததா? பேக்அப் குறியீட்டைப் பயன்படுத்துங்கள்';

  @override
  String get tfUseApp => 'அதற்குப் பதிலாக authenticator ஆப்பைப் பயன்படுத்து';

  @override
  String get tfExpiredTitle => 'மீண்டும் உள்நுழையவும்';

  @override
  String get tfExpiredBody =>
      'இந்த உள்நுழைவு அதிக நேரம் எடுத்தது அல்லது பல தவறான குறியீடுகள் இருந்தன. புதிய வாய்ப்புக்கு உங்கள் விவரங்களை மீண்டும் உள்ளிடவும்.';

  @override
  String get tfBackToLogin => 'உள்நுழைவுக்குத் திரும்பு';

  @override
  String get valSecondFactor => 'உங்கள் authenticator ஆப்பின் 6 இலக்க குறியீட்டை அல்லது ஒரு பேக்அப் குறியீட்டை உள்ளிடவும்.';

  @override
  String get valTotp => 'ஆப்பின் 6 இலக்க குறியீட்டை உள்ளிடவும்.';

  @override
  String get tfPitch => 'ஒவ்வொரு உள்நுழைவிலும் உங்கள் போனிலிருந்து ஒரு குறியீடு, அதனால் கடவுச்சொல் மட்டும் இருந்தால் உள்ளே நுழைய முடியாது.';

  @override
  String get tfOnTitle => 'இரண்டு-படி சரிபார்ப்பு இயக்கத்தில் உள்ளது';

  @override
  String get tfOffTitle => 'இரண்டு-படி சரிபார்ப்பு அணைக்கப்பட்டுள்ளது';

  @override
  String get tfOffBody =>
      'இலவச authenticator ஆப் மூலம் இதை இயக்குங்கள். யாராவது உங்கள் கடவுச்சொல்லை அறிந்தாலும், உங்கள் போன் இல்லாமல் உள்நுழைய முடியாது.';

  @override
  String get tfUnavailable => 'இரண்டு-படி சரிபார்ப்பு இப்போது கிடைக்கவில்லை. பிறகு மீண்டும் பாருங்கள்.';

  @override
  String get tfTurnOn => 'இயக்கு';

  @override
  String get tfTurnOff => 'அணை';

  @override
  String get tfTurnedOff => 'இரண்டு-படி சரிபார்ப்பு அணைக்கப்பட்டது.';

  @override
  String get tfAppRow => 'Authenticator ஆப்';

  @override
  String tfOnSince(String when) {
    return '$when இயக்கப்பட்டது. ஒவ்வொரு உள்நுழைவிலும் அதன் குறியீடு கேட்கப்படும்.';
  }

  @override
  String get tfBackupRow => 'பேக்அப் குறியீடுகள்';

  @override
  String tfCodesLeft(int n) {
    return 'பயன்படுத்தாத $n குறியீடுகள் மீதம் உள்ளன.';
  }

  @override
  String get tfNoneLeft => 'எதுவும் மீதம் இல்லை. இப்போதே புதியவற்றைப் பெறுங்கள்.';

  @override
  String get tfNewCodes => 'புதிய பேக்அப் குறியீடுகள்';

  @override
  String get tfOffWarning => 'உங்கள் கணக்கு உங்கள் கடவுச்சொல் அல்லது உள்நுழைவு குறியீட்டால் மட்டுமே பாதுகாக்கப்படும்.';

  @override
  String get tfSetupTitle => 'உங்கள் authenticator ஆப்பை அமையுங்கள்';

  @override
  String get tfStep1 => 'ஒரு authenticator ஆப்பை நிறுவுங்கள்';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator அல்லது Authy, Play Store மற்றும் App Store இல் இலவசம்.';

  @override
  String tfStep2(String site) {
    return 'ஆப்பில் $site ஐச் சேருங்கள்';
  }

  @override
  String get tfStep2Body => 'ஆப்பைத் திறக்க பொத்தானைத் தட்டவும். அது திறக்கவில்லை என்றால், கீயை நகலெடுத்து ஆப்பில் கைமுறையாகச் சேர்க்கவும்.';

  @override
  String get tfOpenApp => 'Authenticator ஆப்பில் திற';

  @override
  String get tfNoApp => 'Authenticator ஆப் எதுவும் இல்லை. Play Store இலிருந்து ஒன்றை நிறுவி, மீண்டும் முயலவும்.';

  @override
  String get tfKeyLabel => 'கீ';

  @override
  String get tfCopyKey => 'கீயை நகலெடு';

  @override
  String get tfKeyCopied => 'கீ நகலெடுக்கப்பட்டது';

  @override
  String get tfStep3 => 'ஆப் காட்டும் 6 இலக்க குறியீட்டை உள்ளிடவும்';

  @override
  String get tfSaveTitle => 'உங்கள் பேக்அப் குறியீடுகளைச் சேமியுங்கள்';

  @override
  String get tfSaveBody =>
      'உங்கள் போன் தொலைந்தால், இந்தக் குறியீடுகள் ஒவ்வொன்றும் ஒருமுறை உள்நுழைய உதவும். பாஸ்வேர்டு மேனேஜர் அல்லது அச்சிட்ட நகல் போன்ற பாதுகாப்பான இடத்தில் வையுங்கள். இவற்றை மீண்டும் காட்ட மாட்டோம்.';

  @override
  String get tfCopyAll => 'அனைத்தையும் நகலெடு';

  @override
  String get tfCodesCopied => 'பேக்அப் குறியீடுகள் நகலெடுக்கப்பட்டன';

  @override
  String get tfSaved => 'நான் சேமித்துவிட்டேன்';

  @override
  String get tfConfirmOffTitle => 'இரண்டு-படி சரிபார்ப்பை அணை';

  @override
  String get tfConfirmOffBody =>
      'இது நீங்கள்தான் என்பதை உறுதிசெய்ய, உங்கள் authenticator ஆப்பின் குறியீட்டை அல்லது ஒரு பேக்அப் குறியீட்டை உள்ளிடவும்.';

  @override
  String get tfConfirmNewTitle => 'புதிய பேக்அப் குறியீடுகளைப் பெறு';

  @override
  String get tfConfirmNewBody =>
      'உங்கள் பழைய பேக்அப் குறியீடுகள் வேலை செய்யாது. உங்கள் authenticator ஆப்பின் குறியீட்டை அல்லது உங்கள் பேக்அப் குறியீடுகளில் ஒன்றை உள்ளிடவும்.';

  @override
  String get tfConfirmLabel => 'ஆப் குறியீடு அல்லது பேக்அப் குறியீடு';

  @override
  String pnTitle(int percent) {
    return 'உங்கள் சுயவிவரம் $percent% முடிந்தது';
  }

  @override
  String pnNext(String step) {
    return 'அடுத்து: $step';
  }

  @override
  String get pnNotNow => 'இப்போது வேண்டாம்';

  @override
  String get pnFinish => 'உங்கள் சுயவிவரத்தை முடியுங்கள்';

  @override
  String get pnPhone => 'உங்கள் மொபைல் எண்ணைச் சரிபார்க்கவும்';

  @override
  String get pnPhoneHint => 'வாங்குபவர்களும் முதலாளிகளும் சரிபார்க்கப்பட்ட எண்ணை நம்புவார்கள்.';

  @override
  String get pnPhoto => 'சுயவிவரப் புகைப்படம் சேர்க்கவும்';

  @override
  String get pnPhotoHint => 'ஒரு முகம் சாட்களை அதிக பாதுகாப்பாக உணர வைக்கும்.';

  @override
  String get pnCity => 'உங்கள் நகரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get pnCityHint => 'உங்கள் அருகிலுள்ள வேலைகளையும் விளம்பரங்களையும் முதலில் காட்டுவோம்.';

  @override
  String get pnHeadline => 'ஒரு தலைப்பு வரி சேர்க்கவும்';

  @override
  String get pnHeadlineHint => '\"டிரைவர், 5 ஆண்டுகள்\" போல ஒரு வரி.';

  @override
  String get pnAbout => 'உங்களைப் பற்றி சில வரிகள் எழுதுங்கள்';

  @override
  String get pnAboutHint => 'உங்கள் வேலை, திறன்கள் அல்லது நீங்கள் விற்பவை.';

  @override
  String get pnEmail => 'உங்கள் மின்னஞ்சலைச் சரிபார்க்கவும்';

  @override
  String get pnEmailHint => 'அப்டேட்களுக்கும் உங்கள் கணக்கை மீட்கவும்.';

  @override
  String get pnPassword => 'கடவுச்சொல்லை அமையுங்கள்';

  @override
  String get pnPasswordHint => 'குறியீட்டுக்குக் காத்திருக்காமல் உள்நுழையலாம்.';

  @override
  String get accTabShop => 'செலவழி';

  @override
  String get shopTitle => 'உங்கள் நாணயங்களைச் செலவழியுங்கள்';

  @override
  String get shopIntro => 'நாணயங்கள் சில நாட்களுக்கு ஆப்பில் கூடுதல் வசதிகளைத் திறக்கும். அவற்றுக்குப் பண மதிப்பு இல்லை.';

  @override
  String shopBalance(String coins) {
    return 'உங்களிடம் $coins நாணயங்கள் உள்ளன';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days நாட்கள்', one: '$days நாள்', zero: '$days நாட்கள்');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price நாணயங்கள்';
  }

  @override
  String shopUse(String price) {
    return '$price நாணயங்களைப் பயன்படுத்து';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: 'இன்னும் $coins நாணயங்கள் தேவை',
      one: 'இன்னும் $coins நாணயம் தேவை',
      zero: 'இன்னும் $coins நாணயங்கள் தேவை',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'இப்போது கடையில் எதுவும் இல்லை';

  @override
  String get shopEmptyBody => 'விரைவில் மீண்டும் பாருங்கள்.';

  @override
  String get shopOnNow => 'இப்போது இயக்கத்தில்';

  @override
  String shopAdFreeUntil(String date) {
    return '$date வரை விளம்பரங்கள் இல்லை';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'பூஸ்ட் செய்யப்பட்டது: $title, $date வரை';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price நாணயங்களைச் செலவழிக்கவா?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$days க்கு $name.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'விளம்பரம்: $title';
  }

  @override
  String get shopConfirmNote => 'செலவழித்த நாணயங்கள் திரும்ப வராது.';

  @override
  String get shopSpend => 'நாணயங்களைச் செலவழி';

  @override
  String shopDoneBoost(String date) {
    return 'உங்கள் விளம்பரம் $date வரை பூஸ்ட் செய்யப்பட்டது.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date வரை விளம்பரங்கள் இல்லை.';
  }

  @override
  String get shopPickAd => 'பூஸ்ட் செய்ய விளம்பரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get shopNoLiveAds => 'நேரலை விளம்பரங்கள் இல்லை';

  @override
  String get shopNoLiveAdsBody => 'நேரலை விளம்பரத்தை மட்டுமே பூஸ்ட் செய்ய முடியும். முதலில் ஒன்றைப் போஸ்ட் செய்யுங்கள்.';

  @override
  String shopBoosting(String title) {
    return 'பூஸ்ட் செய்கிறது: $title';
  }

  @override
  String get shopPickAnother => 'வேறொன்றைத் தேர்ந்தெடு';

  @override
  String get adsBoost => 'பூஸ்ட்';

  @override
  String adsBoostedUntil(String date) {
    return '$date வரை பூஸ்ட் செய்யப்பட்டது';
  }

  @override
  String get adsFeatured => 'சிறப்பு';

  @override
  String accSpentAgo(String ago) {
    return 'கடையில் செலவழிக்கப்பட்டது · $ago';
  }

  @override
  String get alertsJobTitle => 'வேலை அலர்ட்கள்';

  @override
  String get alertsAdTitle => 'சேமித்த தேடல்கள்';

  @override
  String get alertsCreate => 'அலர்ட் உருவாக்கு';

  @override
  String get alertsSaveSearch => 'தேடலைச் சேமி';

  @override
  String get alertsCreateJobTitle => 'வேலை அலர்ட் உருவாக்கு';

  @override
  String get alertsSaveSearchTitle => 'இந்தத் தேடலைச் சேமி';

  @override
  String get alertsJobHint => 'இந்த ஃபில்டர்களுக்குப் பொருந்தும் புதிய வேலைகள் வந்தால் தெரிவிப்போம்.';

  @override
  String get alertsAdHint => 'இந்தத் தேடலுக்குப் பொருந்தும் புதிய விளம்பரங்கள் வந்தால் தெரிவிப்போம்.';

  @override
  String get alertsNameLabel => 'பெயர்';

  @override
  String get alertsNameField => 'ஒரு பெயர்';

  @override
  String get alertsHowOftenLabel => 'எவ்வளவு அடிக்கடி';

  @override
  String get alertsJobCreated => 'வேலை அலர்ட் உருவாக்கப்பட்டது';

  @override
  String get alertsSearchSaved => 'தேடல் சேமிக்கப்பட்டது';

  @override
  String get alertsAllJobs => 'எல்லா வேலைகளும்';

  @override
  String get alertsAllAds => 'எல்லா விளம்பரங்களும்';

  @override
  String get alertsForSeekers => 'வேலை அலர்ட்கள் வேலை தேடுபவர்களுக்கானவை';

  @override
  String get alertsForSeekersBody => 'நீங்கள் வணிகக் கணக்கில் உள்நுழைந்துள்ளீர்கள். வேலை அலர்ட்களைப் பெற வேலை தேடுபவர் கணக்கில் உள்நுழையவும்.';

  @override
  String get alertsJobEmpty => 'இன்னும் வேலை அலர்ட்கள் இல்லை';

  @override
  String get alertsJobEmptyBody => 'வேலைகளைத் தேடி, பிறகு “அலர்ட் உருவாக்கு” என்பதைத் தட்டவும். புதிய வேலைகள் பொருந்தும்போது தெரிவிப்போம்.';

  @override
  String get alertsAdEmpty => 'சேமித்த தேடல்கள் இல்லை';

  @override
  String get alertsAdEmptyBody => 'விளம்பரங்களைத் தேடி, பிறகு “தேடலைச் சேமி” என்பதைத் தட்டவும். புதியது ஏதாவது பொருந்தும்போது தெரிவிப்போம்.';

  @override
  String get alertsSearchAds => 'விளம்பரங்களைத் தேடு';

  @override
  String alertsLastSent(String date) {
    return 'கடைசி அலர்ட் $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date சேமிக்கப்பட்டது';
  }

  @override
  String alertsOnFor(String name) {
    return '$name க்கான அலர்ட்கள்';
  }

  @override
  String alertsDelete(String name) {
    return '$name ஐ நீக்கு';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” ஐ நீக்கவா?';
  }

  @override
  String get alertsDeleteBody => 'இதற்கான அலர்ட்கள் இனி வராது.';

  @override
  String get alertsDeleted => 'நீக்கப்பட்டது';

  @override
  String get alertsJobMatches => 'பொருந்தும் வேலைகள்';

  @override
  String get alertsAdMatches => 'பொருந்தும் விளம்பரங்கள்';

  @override
  String get alertsNoMatches => 'இப்போது எதுவும் பொருந்தவில்லை';

  @override
  String get alertsNoMatchesBody => 'புதியது ஏதாவது வந்தால் தெரிவிப்போம்.';

  @override
  String get jobsNeverPay =>
      'வேலைக்காக ஒருபோதும் பணம் செலுத்த வேண்டாம். உண்மையான முதலாளிகள் கட்டணம், டெபாசிட் அல்லது யூனிஃபார்ம் கட்டணம் கேட்க மாட்டார்கள்.';

  @override
  String get gamesEarnTitle => 'விளையாடி நாணயங்கள் சம்பாதியுங்கள்';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'நீங்கள் முடிக்கும் ஒவ்வொரு கேமுக்கும் +$coins நாணயங்கள் (ஒரு நாளில் $cap கேம்கள் வரை)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'புதிய லெவல் அல்லது தினசரி சவாலுக்கு +$coins நாணயங்கள்';
  }

  @override
  String get gamesEarnBadge => 'பேட்ஜ் வெல்லும்போது கூடுதல் நாணயங்கள்';

  @override
  String get gamesEarnSpend => 'நாணயங்கள் பணம் அல்ல. விளம்பரமில்லா நேரத்துக்கும் உங்கள் விளம்பரங்களை பூஸ்ட் செய்யவும் ஆப்பில் பயன்படுத்துங்கள்.';

  @override
  String get gamesEarnShop => 'நாணயங்கள் எதைத் திறக்கும்';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins நாணயங்கள்';
  }

  @override
  String get toolsBreakTitle => 'சற்று ஓய்வு: ஒரு கேம் விளையாடுங்கள்';

  @override
  String get toolsBreakTitleEarn => 'சற்று ஓய்வு: ஒரு கேம் விளையாடி நாணயங்கள் சம்பாதியுங்கள்';

  @override
  String get toolsBreakBody => 'விரைவான சொல், நினைவாற்றல் மற்றும் மூளை கேம்கள்.';

  @override
  String get bannerAdLabel => 'விளம்பரம்';

  @override
  String get accountVerification => 'சரிபார்ப்பு';

  @override
  String get accountReviews => 'மதிப்புரைகள்';

  @override
  String get accountFeedback => 'கருத்தை அனுப்பவும்';

  @override
  String get verifyIntro => 'எங்கள் குழு உங்கள் ஆவணத்தைப் பார்த்த பிறகு சரிபார்க்கப்பட்ட குறியைச் சேர்க்கும்.';

  @override
  String get verifyNoneTitle => 'உங்கள் கணக்கிற்கு இன்னும் சரிபார்ப்பு இல்லை';

  @override
  String get verifyNoneText => 'முதலில் ஒரு விளம்பரம் அல்லது உள்ளூர் வேலையைப் பதிவிடவும். பிறகு இங்கே அடையாளச் சரிபார்ப்பைக் கேட்கலாம்.';

  @override
  String get verifyCompanyFirst => 'முதலில் உங்கள் நிறுவனத்தை உருவாக்கவும். பிறகு அதன் ஆவணங்களை இங்கே அனுப்பலாம்.';

  @override
  String get verifyCreateCompany => 'நிறுவனத்தை உருவாக்கவும்';

  @override
  String get verifyIdentityHint => 'உங்கள் விளம்பரங்களிலும் உள்ளூர் வேலைகளிலும் உங்கள் பெயருக்கு அருகில் குறி தெரியும்.';

  @override
  String verifyCompanyHint(String name) {
    return '$name க்கு சரிபார்க்கப்பட்ட குறி தெரியும்.';
  }

  @override
  String get verifySend => 'ஆவணங்களை அனுப்பவும்';

  @override
  String get verifyAgain => 'மீண்டும் அனுப்பவும்';

  @override
  String get verifyWithdraw => 'திரும்பப் பெறவும்';

  @override
  String get verifyWithdrawQ => 'இந்தக் கோரிக்கையைத் திரும்பப் பெறவா?';

  @override
  String get verifyWithdrawText => 'உங்கள் ஆவணங்கள் இப்போதே நீக்கப்படும். பின்னர் மீண்டும் அனுப்பலாம்.';

  @override
  String verifyNumberEnd(String end) {
    return 'எண்ணின் இறுதி $end';
  }

  @override
  String get verifyDocType => 'எந்த ஆவணம்?';

  @override
  String get verifyNumber => 'ஆவணத்தில் உள்ள எண்';

  @override
  String get verifyFiles => 'ஆவணத்தின் படம் அல்லது PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, ஒவ்வொன்றும் $mb MB வரை';
  }

  @override
  String get verifyAdd => 'கோப்பைச் சேர்க்கவும்';

  @override
  String get verifyUploading => 'பதிவேற்றப்படுகிறது';

  @override
  String verifyRemove(String name) {
    return '$name ஐ அகற்று';
  }

  @override
  String get verifyNoAadhaar => 'உங்கள் ஆதார் அட்டையை அனுப்ப வேண்டாம். நாங்கள் அதை ஏற்பதில்லை.';

  @override
  String get verifyPrivate =>
      'உங்கள் ஆவணங்களை எங்கள் சரிபார்ப்புக் குழு மட்டுமே, இந்தச் சரிபார்ப்புக்காக மட்டுமே திறக்க முடியும். ஒவ்வொரு முறையும் பதிவாகும்.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'எங்கள் பதிலுக்கு $n நாட்களுக்குப் பிறகு அவற்றை நீக்கி, எண்ணின் கடைசி எழுத்துகளை மட்டும் வைத்திருப்போம்.',
      one: 'எங்கள் பதிலுக்கு $n நாளுக்குப் பிறகு அவற்றை நீக்கி, எண்ணின் கடைசி எழுத்துகளை மட்டும் வைத்திருப்போம்.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'என் விவரங்களைச் சரிபார்க்க $site இந்த ஆவணங்களைப் பயன்படுத்த ஒப்புக்கொள்கிறேன்.';
  }

  @override
  String get verifySubmit => 'சரிபார்க்க அனுப்பவும்';

  @override
  String get verifySent => 'அனுப்பப்பட்டது. எங்கள் பதில் உங்கள் அறிவிப்புகளில் வரும்.';

  @override
  String get verifyBadge => 'அடையாளம் சரிபார்க்கப்பட்டது';

  @override
  String reviewScore(int n) {
    return '5க்கு $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n மதிப்புரைகள்', one: '$n மதிப்புரை');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'மேலும் மதிப்புரைகள் வந்த பிறகு சராசரி தெரியும்.';

  @override
  String get reviewNone => 'இன்னும் மதிப்புரைகள் இல்லை';

  @override
  String get reviewWrite => 'மதிப்புரை எழுதவும்';

  @override
  String get reviewEdit => 'உங்கள் மதிப்புரையை மாற்றவும்';

  @override
  String get reviewDelete => 'மதிப்புரையை நீக்கவும்';

  @override
  String get reviewDeleteQ => 'இந்த மதிப்புரையை நீக்கவா?';

  @override
  String get reviewDeleteText => 'மக்கள் படிக்கும் பக்கத்திலிருந்தும் இது நீங்கும்.';

  @override
  String get reviewStars => 'உங்கள் மதிப்பீடு';

  @override
  String get reviewHeading => 'தலைப்பு';

  @override
  String get reviewText => 'உங்கள் மதிப்புரை';

  @override
  String get reviewHintCompany => 'அங்கு விண்ணப்பித்தது அல்லது வேலை செய்தது எப்படி இருந்தது? பெயர்கள், தொலைபேசி எண்களை எழுத வேண்டாம்.';

  @override
  String get reviewHintSeller => 'பொருள் சொன்னபடி இருந்ததா, பரிவர்த்தனை நியாயமாக இருந்ததா? தொலைபேசி எண்களை எழுத வேண்டாம்.';

  @override
  String get reviewRelation => 'இந்த நிறுவனத்தை உங்களுக்கு எப்படித் தெரியும்?';

  @override
  String get reviewSend => 'மதிப்புரையை அனுப்பவும்';

  @override
  String get reviewSentCheck => 'நன்றி. காட்டும் முன் எங்கள் குழு இதைப் படிக்கும்.';

  @override
  String get reviewSentLive => 'நன்றி. உங்கள் மதிப்புரை இப்போது தெரிகிறது.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'இதை $n நாட்கள் வரை மாற்றலாம்.', one: 'இதை $n நாள் வரை மாற்றலாம்.');
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'உங்கள் பெயர் காட்டப்படாது.';

  @override
  String get reviewShortName => 'உங்கள் முதல் பெயரும் ஒரு எழுத்தும் மட்டுமே தெரியும்.';

  @override
  String get reviewAnswerCompany => 'நிறுவனத்தின் பதில்';

  @override
  String get reviewAnswerSeller => 'விற்பனையாளரின் பதில்';

  @override
  String get reviewAnswer => 'பதிலளிக்கவும்';

  @override
  String get reviewYourAnswer => 'உங்கள் பதில்';

  @override
  String get reviewAnswerHint => 'ஒருமுறை பதிலளிக்கலாம். காட்டும் முன் எங்கள் குழு படிக்கும்.';

  @override
  String get reviewReport => 'புகார் செய்யவும்';

  @override
  String get reviewReportTitle => 'இந்த மதிப்புரையில் என்ன தவறு?';

  @override
  String get reviewNote => 'மேலும் சொல்லவும்';

  @override
  String get reviewReported => 'நன்றி. எங்கள் குழு இதைப் பார்க்கும்.';

  @override
  String get reviewWhoCompany => 'இந்த நிறுவனத்திற்கு விண்ணப்பித்தவர்கள் மதிப்புரை எழுதலாம்.';

  @override
  String get reviewWhoSeller => 'விற்பனையாளர் உறுதிசெய்த வாங்குபவர்கள் மதிப்புரை எழுதலாம்.';

  @override
  String get reviewIntro => 'நீங்கள் எழுதிய மதிப்புரைகள், உங்களைப் பற்றி அல்லது உங்கள் நிறுவனம் பற்றிய மதிப்புரைகள்.';

  @override
  String get reviewToWrite => 'பரிவர்த்தனை எப்படி இருந்தது?';

  @override
  String reviewBought(String title) {
    return 'நீங்கள் $title வாங்கினீர்கள்';
  }

  @override
  String get reviewWritten => 'நீங்கள் எழுதிய மதிப்புரைகள்';

  @override
  String get reviewReceived => 'உங்களைப் பற்றிய மதிப்புரைகள்';

  @override
  String get reviewWrittenNone =>
      'ஒரு நிறுவனத்தின் வேலைக்கு விண்ணப்பித்த பிறகு அதற்கும், பரிவர்த்தனைக்குப் பிறகு விற்பனையாளருக்கும் மதிப்புரை எழுதலாம்.';

  @override
  String get reviewReceivedNone => 'உங்களைப் பற்றி அல்லது உங்கள் நிறுவனம் பற்றி ஏற்கப்பட்ட மதிப்புரைகள் இங்கே தெரியும்.';

  @override
  String get reviewMore => 'மேலும் மதிப்புரைகள்';

  @override
  String get feedbackIntro => 'எது நன்றாக உள்ளது, எது இல்லை என்று சொல்லவும். எங்கள் குழு மட்டுமே படிக்கும்.';

  @override
  String feedbackStars(String site) {
    return '$site உங்களுக்கு எப்படி இருக்கிறது?';
  }

  @override
  String get feedbackText => 'உங்கள் கருத்து';

  @override
  String get feedbackThanks => 'நன்றி. எங்கள் குழு ஒவ்வொரு செய்தியையும் படிக்கும்.';

  @override
  String get soldWho => 'இதை யார் வாங்கினார்? அவர் பிறகு மதிப்புரை எழுதலாம்.';

  @override
  String get soldSkip => 'நான் சொல்ல விரும்பவில்லை';

  @override
  String get valAadhaar => 'இது ஆதார் எண் போல் தெரிகிறது. நாங்கள் ஆதாரை ஏற்பதில்லை. வேறு ஆவணம் தரவும்.';

  @override
  String get valDocNumber => 'ஆவணத்தில் உள்ளபடியே எண்ணை உள்ளிடவும்.';

  @override
  String get valDocType => 'நீங்கள் அனுப்பும் ஆவணத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get valDocFiles => 'ஆவணத்தின் படம் அல்லது PDF சேர்க்கவும்.';

  @override
  String get valDocConsent => 'முதலில் சரிபார்ப்புக்கு ஒப்புக்கொள்ளவும்.';

  @override
  String get valStars => '1 முதல் 5 நட்சத்திரங்களைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get valRelation => 'இந்த நிறுவனத்தை எப்படித் தெரியும் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get valReviewReason => 'காரணத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get valReviewWrong => 'என்ன தவறு என்று சொல்லவும்.';

  @override
  String valTooShort(int n) {
    return 'குறைந்தது $n எழுத்துகள் எழுதவும்.';
  }

  @override
  String get accountLimits => 'கணக்கு வரம்புகள்';

  @override
  String get limitsIntro => 'எங்கள் குழு உங்கள் கணக்கில் எதை நிறுத்தியுள்ளது, ஏன், எப்போது வரை.';

  @override
  String get limitsNone => 'வரம்புகள் இல்லை';

  @override
  String get limitsNoneText => 'வழக்கம் போல் பதிவிடலாம், செய்தி அனுப்பலாம், விண்ணப்பிக்கலாம்.';

  @override
  String get limitsPaused => 'நிறுத்தப்பட்டுள்ளது';

  @override
  String limitsUntil(String date) {
    return '$date வரை';
  }

  @override
  String get limitsUntilLifted => 'எங்கள் குழு நீக்கும் வரை';

  @override
  String limitsEndedOn(String date) {
    return '$date அன்று முடிந்தது';
  }

  @override
  String get limitsWhy => 'காரணம்';

  @override
  String get limitsTeam => 'எங்கள் குழுவிடமிருந்து';

  @override
  String get limitsAppealTitle => 'மேல்முறையீடு செய்யவும்';

  @override
  String get limitsAppealHint => 'ஒவ்வொரு வரம்புக்கும் ஒரு முறை மேல்முறையீடு செய்யலாம். என்ன நடந்தது என்பதை உங்கள் சொற்களில் சொல்லுங்கள்.';

  @override
  String get limitsAppealLabel => 'உங்கள் மேல்முறையீடு';

  @override
  String get limitsSend => 'மேல்முறையீட்டை அனுப்பு';

  @override
  String get limitsSent => 'மேல்முறையீடு அனுப்பப்பட்டது. எங்கள் குழு படித்து இங்கேயே பதில் தரும்.';

  @override
  String get limitsAnswer => 'எங்கள் பதில்';

  @override
  String get limitsBanner => 'உங்கள் கணக்கில் சில நிறுத்தப்பட்டுள்ளன.';

  @override
  String get limitsBannerLink => 'காரணம் பார்த்து மேல்முறையீடு செய்யவும்';

  @override
  String get coursesTitle => 'இந்தத் திறன்களைக் கற்றுக்கொள்ளுங்கள்';

  @override
  String get coursesAll => 'எல்லா படிப்புகளும்';

  @override
  String get coursesOpen => 'படிப்பைப் பார்க்க';

  @override
  String get coursesFree => 'இலவசம்';

  @override
  String get coursesPaidLink => 'கட்டண லிங்க்: நீங்கள் சேர்ந்தால் எங்களுக்கு வருமானம் வரலாம்';

  @override
  String gateMore(String count) {
    return 'மேலும் $count';
  }

  @override
  String get festivalSee => 'விவரங்களைப் பார்';

  @override
  String festivalCoins(String times) {
    return 'இப்போது செக்-இன், கேம்களுக்கு $times மடங்கு நாணயங்கள் கிடைக்கும்.';
  }

  @override
  String moveTitle(String city) {
    return '$city செல்கிறீர்களா?';
  }

  @override
  String get moveBody => 'அங்கே குடியேற உதவும் நேரலை விளம்பரங்கள்.';

  @override
  String get moveRooms => 'அறைகள், வீடுகள்';

  @override
  String get moveBikes => 'பைக்குகள்';

  @override
  String get moveFurniture => 'ஃபர்னிச்சர்';

  @override
  String get ljWorkAgree => 'ஒரு நாளை முடிவு செய்யுங்கள்';

  @override
  String get ljWorkAgreeHint =>
      'நீங்கள் இருவரும் சம்மதித்த பிறகு மட்டும் இதைச் செய்யுங்கள். அந்த நாளுக்குப் பிறகு வேலை எப்படி நடந்தது என்று இருவரும் சொல்லலாம்.';

  @override
  String get ljWorkDay => 'வேலை நாள்';

  @override
  String get ljWorkSaveDay => 'நாளைச் சேமிக்கவும்';

  @override
  String ljWorkAgreed(String date) {
    return 'முடிவு செய்த நாள்: $date';
  }

  @override
  String get ljWorkHow => 'எப்படி நடந்தது?';

  @override
  String get ljWorkCame => 'வேலை நடந்தது';

  @override
  String get ljWorkNoShow => 'மற்றவர் வரவில்லை';

  @override
  String get ljWorkNotPaid => 'எனக்குப் பணம் தரவில்லை';

  @override
  String get ljWorkNote => 'என்ன நடந்தது? (விருப்பம்)';

  @override
  String get ljWorkSend => 'அனுப்பவும்';

  @override
  String ljWorkYouSaid(String what) {
    return 'நீங்கள் சொன்னது: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name சொன்னது: $what';
  }

  @override
  String get ljWorkAboutCame => 'வேலை நடந்தது';

  @override
  String get ljWorkAboutNoShow => 'நீங்கள் வரவில்லை';

  @override
  String get ljWorkAboutNotPaid => 'அவருக்குப் பணம் கிடைக்கவில்லை';

  @override
  String get ljWorkWrong => 'இது சரியல்ல';

  @override
  String get ljWorkWrongLabel => 'உண்மையில் என்ன நடந்தது?';

  @override
  String ljWorkWrongHint(String date) {
    return '$date வரை ஒரு முறை ஆட்சேபம் தெரிவிக்கலாம். நீங்கள் இருவரும் எழுதியதை எங்கள் குழு படிக்கும்.';
  }

  @override
  String get ljWorkOpen => 'இன்னும் எதுவும் முடிவாகவில்லை.';

  @override
  String get ljWorkObjected => 'எங்கள் குழு இதைப் பார்க்கிறது.';

  @override
  String get ljWorkUpheld => 'எங்கள் குழு இந்தப் புகாரை ஏற்றது.';

  @override
  String get ljWorkOverturned => 'எங்கள் குழு இந்தப் புகாரை ஏற்கவில்லை.';

  @override
  String ljWorkReason(String text) {
    return 'காரணம்: $text';
  }

  @override
  String get adsMayBeGone => 'இப்போது இல்லாமல் இருக்கலாம்';

  @override
  String get adsMayBeGoneNote => 'உரிமையாளர் சில நாட்களாகப் பதில் தரவில்லை. செல்வதற்கு முன் கேளுங்கள்.';

  @override
  String get adsStillAsk => 'இது இன்னும் கிடைக்குமா? சிலர் உங்களுக்கு எழுதினர், பதில் கிடைக்கவில்லை.';

  @override
  String get adsStillYes => 'ஆம், இன்னும் உள்ளது';

  @override
  String get ljInterestedJobs => 'நான் ஆர்வம் காட்டிய வேலைகள்';

  @override
  String get ljInterestedJobsNone => 'நீங்கள் இன்னும் ஆர்வம் காட்டவில்லை';

  @override
  String get ljInterestedJobsHow =>
      'ஒரு வேலையில் “எனக்கு ஆர்வம் உள்ளது” என்பதைத் தட்டினால் போஸ்ட் செய்தவருக்கு உங்கள் எண் கிடைக்கும். அந்த வேலைகள் இங்கே தெரியும்.';

  @override
  String get bannerSponsored => 'ஸ்பான்சர் செய்யப்பட்டது';

  @override
  String get plansTitle => 'உங்கள் திட்டங்கள்';

  @override
  String plansUntil(String day) {
    return '$day வரை';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start முதல் $end வரை';
  }

  @override
  String plansCompany(String name) {
    return '$name நிறுவனத்துக்கு';
  }

  @override
  String plansAds(int count) {
    return 'ஒவ்வொரு பிரிவிலும் மேலும் $count இலவச விளம்பரங்கள்';
  }

  @override
  String plansLocalJobs(int count) {
    return 'மேலும் $count இலவச உள்ளூர் வேலைகள்';
  }

  @override
  String plansJobsDay(int count) {
    return 'ஒரு நாளில் மேலும் $count வேலைப் பதிவுகள்';
  }

  @override
  String get plansNoAds => 'விளம்பரங்கள் காட்டப்படாது';

  @override
  String get cpTitle => 'தொழில் சுயவிவரம்';

  @override
  String get cpForSeekers => 'தொழில் சுயவிவரம் வேலை தேடுபவர்களுக்கானது';

  @override
  String get cpForSeekersBody => 'நீங்கள் வணிகக் கணக்கில் உள்நுழைந்துள்ளீர்கள். தொழில் சுயவிவரம் உருவாக்க வேலை தேடுபவர் கணக்கில் உள்நுழையவும்.';

  @override
  String cpPercent(int percent) {
    return 'உங்கள் தொழில் சுயவிவரம் $percent% முடிந்தது';
  }

  @override
  String get cpCompleteBody => 'முதலாளிகளுக்குத் தேவையான அனைத்தும் தெரியும்.';

  @override
  String get cpIncompleteBody => 'முதலாளிகள் உங்களை நன்றாகப் புரிந்துகொள்ள கீழே உள்ள பகுதிகளைச் சேர்க்கவும்.';

  @override
  String get cpCompleteProfile => 'சுயவிவரத்தை முடிக்கவும்';

  @override
  String get cpEditProfile => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get cpFinish => 'உங்கள் தொழில் சுயவிவரத்தை முடிக்கவும்';

  @override
  String get cpStepResume => 'ரெஸ்யூம்';

  @override
  String get cpStepSkills => 'திறன்கள்';

  @override
  String get cpStepExperience => 'பணி அனுபவம்';

  @override
  String get cpStepEducation => 'கல்வி';

  @override
  String get cpStepPreference => 'நீங்கள் விரும்பும் வேலை';

  @override
  String get cpStepSalary => 'எதிர்பார்க்கும் சம்பளம்';

  @override
  String get cpStepNotice => 'அறிவிப்புக் காலம்';

  @override
  String get cpSaved => 'சேமிக்கப்பட்டது';

  @override
  String get cpDeleted => 'நீக்கப்பட்டது';

  @override
  String cpDeleteQ(String name) {
    return '$name நீக்கவா?';
  }

  @override
  String get cpDeleteBody => 'இது உங்கள் தொழில் சுயவிவரத்திலிருந்து நீக்கப்படும்.';

  @override
  String cpListFull(int max) {
    return 'வரம்பு எட்டியது: இங்கே $max வரை வைக்கலாம்.';
  }

  @override
  String get cpResume => 'சேமித்த ரெஸ்யூம்';

  @override
  String get cpResumeNone => 'இன்னும் ரெஸ்யூம் சேமிக்கவில்லை. இங்கே ஒன்றைச் சேமித்து ஒவ்வொரு விண்ணப்பத்துக்கும் பயன்படுத்துங்கள்.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types கோப்பு, $mb MB வரை.';
  }

  @override
  String get cpUploadResume => 'ரெஸ்யூமைப் பதிவேற்று';

  @override
  String get cpResumeReplace => 'ரெஸ்யூமை மாற்று';

  @override
  String get cpResumeSaved => 'ரெஸ்யூம் சேமிக்கப்பட்டது';

  @override
  String get cpResumeDeleted => 'ரெஸ்யூம் நீக்கப்பட்டது';

  @override
  String get cpResumeDeleteQ => 'சேமித்த ரெஸ்யூமை நீக்கவா?';

  @override
  String get cpResumeDeleteBody => 'ஏற்கனவே விண்ணப்பித்த முதலாளிகள் தங்களுக்குக் கிடைத்த நகலைத் தொடர்ந்து திறக்கலாம்.';

  @override
  String get cpFilesOpenFailed => 'உங்கள் கோப்புகளைத் திறக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get cpSkills => 'திறன்கள்';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max இல் $count சேர்க்கப்பட்டன';
  }

  @override
  String get cpAddSkill => 'திறனைச் சேர்';

  @override
  String get cpSkillSearch => 'திறனைத் தட்டச்சு செய்யவும், எ.கா. Excel அல்லது ஓட்டுநர்';

  @override
  String get cpSkillsFull => 'திறன் வரம்பு எட்டியது';

  @override
  String cpRemoveSkill(String name) {
    return '$name நீக்கு';
  }

  @override
  String get cpExperience => 'பணி அனுபவம்';

  @override
  String get cpFresher => 'நான் புதியவர் (ஃப்ரெஷர்)';

  @override
  String get cpFresherHelp => 'இன்னும் பணி அனுபவம் இல்லை. இதை இயக்கினால் முதலாளிகளுக்குத் தெரியும்.';

  @override
  String get cpAddExperience => 'பணி அனுபவத்தைச் சேர்';

  @override
  String get cpEditExperience => 'பணி அனுபவத்தைத் திருத்து';

  @override
  String get cpJobTitle => 'பதவிப் பெயர்';

  @override
  String get cpJobTitleHint => 'எ.கா. விற்பனை நிர்வாகி';

  @override
  String get cpValJobTitle => 'பதவிப் பெயரை';

  @override
  String get cpCompany => 'நிறுவனம்';

  @override
  String get cpValCompany => 'நிறுவனத்தின் பெயரை';

  @override
  String get cpStarted => 'தொடங்கியது';

  @override
  String get cpLeft => 'விலகியது';

  @override
  String get cpMonth => 'மாதம்';

  @override
  String get cpYear => 'ஆண்டு';

  @override
  String get cpWorkHereNow => 'நான் இப்போது இங்கே வேலை செய்கிறேன்';

  @override
  String get cpPresent => 'இன்றுவரை';

  @override
  String get cpWhatYouDid => 'அங்கே நீங்கள் செய்த வேலை';

  @override
  String get cpWhatYouDidHint => 'உங்கள் வேலை, கருவிகள், முடிவுகள்';

  @override
  String get cpValWhatYouDid => 'வேலை விவரத்தை';

  @override
  String get cpPickMonth => 'மாதத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get cpStartFuture => 'தொடக்கம் எதிர்காலத்தில் இருக்கக் கூடாது.';

  @override
  String get cpEndMissing => 'விலகிய மாதத்தைத் தேர்ந்தெடுக்கவும், அல்லது \"நான் இப்போது இங்கே வேலை செய்கிறேன்\" என்பதை இயக்கவும்.';

  @override
  String get cpEndBeforeStart => 'முடிவு தொடக்கத்துக்கு முன் இருக்கக் கூடாது.';

  @override
  String get cpEndFuture => 'முடிவு எதிர்காலத்தில் இருக்கக் கூடாது.';

  @override
  String get cpEducation => 'கல்வி';

  @override
  String get cpEducationNone => 'முதலில் உங்கள் உயர்ந்த கல்வியைச் சேர்க்கவும்.';

  @override
  String get cpAddEducation => 'கல்வியைச் சேர்';

  @override
  String get cpEditEducation => 'கல்வியைத் திருத்து';

  @override
  String get cpLevel => 'நிலை';

  @override
  String get cpPickLevel => 'உங்கள் நிலையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get cpCourse => 'படிப்பு அல்லது பட்டம்';

  @override
  String get cpCourseHint => 'எ.கா. B.Com அல்லது ITI மின்பணியாளர்';

  @override
  String get cpValCourse => 'படிப்பு அல்லது பட்டத்தை';

  @override
  String get cpInstitution => 'பள்ளி அல்லது கல்லூரி';

  @override
  String get cpValInstitution => 'பள்ளி அல்லது கல்லூரியின் பெயரை';

  @override
  String get cpEndYear => 'முடித்த ஆண்டு';

  @override
  String get cpEndYearHelp => 'இன்னும் படித்துக்கொண்டிருந்தால் காலியாக விடவும்.';

  @override
  String get cpYearBad => 'ஆண்டை உள்ளிடவும்.';

  @override
  String get cpYearTooOld => '1950-க்குப் பிறகான ஆண்டை உள்ளிடவும்.';

  @override
  String get cpYearTooFar => 'அந்த ஆண்டு மிகவும் தொலைவில் உள்ளது.';

  @override
  String get cpStudying => 'இன்னும் படிக்கிறார்';

  @override
  String get cpPreferences => 'நீங்கள் விரும்பும் வேலைகள்';

  @override
  String cpPreferencesIntro(int max) {
    return '$max வரை சேர்க்கலாம். ஒன்றை நிறுத்த அதை அணைக்கவும்.';
  }

  @override
  String get cpAddPreference => 'விரும்பும் வேலையைச் சேர்';

  @override
  String get cpEditPreference => 'விரும்பும் வேலையைத் திருத்து';

  @override
  String get cpWantedJob => 'எந்த வேலை வேண்டும்';

  @override
  String get cpWantedJobHint => 'எ.கா. டெலிவரி ஓட்டுநர்';

  @override
  String get cpValWantedJob => 'விரும்பும் வேலையை';

  @override
  String get cpAnyCity => 'எந்த நகரமும்';

  @override
  String get cpPreferenceActive => 'இப்போது இதையே தேடுகிறேன்';

  @override
  String get cpPayNotice => 'சம்பளம் மற்றும் சேர்தல்';

  @override
  String get cpExpectedSalary => 'மாதம் எதிர்பார்க்கும் சம்பளம்';

  @override
  String get cpExpectedSalaryHelp => 'சொல்ல விரும்பாவிட்டால் காலியாக விடவும்.';

  @override
  String get cpSalaryTooBig => 'அந்தத் தொகை மிகப் பெரியது.';

  @override
  String get cpNotice => 'அறிவிப்புக் காலம்';

  @override
  String get cpVisibility => 'உங்களை யார் கண்டறியலாம்';

  @override
  String get cpVisibleSwitch => 'என் சுயவிவரத்தை முதலாளிகளுக்குக் காட்டு';

  @override
  String get cpVisibleHelp =>
      'இயக்கத்தில் இருந்தால் வேட்பாளர்களைத் தேடும் முதலாளிகள் உங்கள் தொழில் சுயவிவரத்தைப் பார்க்கலாம். உங்கள் தொலைபேசி எண்ணும் மின்னஞ்சலும் மறைந்திருக்கும். இயல்பாக அணைக்கப்பட்டிருக்கும்.';

  @override
  String get cpUseSavedResume => 'நான் சேமித்த ரெஸ்யூமைப் பயன்படுத்து';

  @override
  String get cpUploadNewResume => 'புதியதைப் பதிவேற்று';

  @override
  String get dashTitle => 'என் டாஷ்போர்டு';

  @override
  String get dashLine => 'ஒரே பார்வையில் உங்கள் வேலைத் தேடல்';

  @override
  String get dashApplications => 'விண்ணப்பங்கள்';

  @override
  String get dashInProgress => 'நடப்பில்';

  @override
  String get dashInterviews => 'நேர்காணல்கள்';

  @override
  String get dashOffers => 'சலுகைகள்';

  @override
  String get dashAlerts => 'வேலை எச்சரிக்கைகள்';

  @override
  String get dashRecentApplications => 'சமீபத்திய விண்ணப்பங்கள்';

  @override
  String get dashSeeAll => 'அனைத்தையும் பார்';

  @override
  String get dashNoSaved => 'ஒரு வேலையில் புக்மார்க்கைத் தட்டினால் அது இங்கே இருக்கும்.';

  @override
  String get dashVisible => 'முதலாளிகள் உங்கள் சுயவிவரத்தைக் கண்டறியலாம்';

  @override
  String get dashHidden => 'உங்கள் சுயவிவரம் முதலாளிகளிடமிருந்து மறைந்துள்ளது';

  @override
  String get authOr => 'அல்லது';

  @override
  String get authContinueGoogle => 'Google மூலம் தொடரவும்';

  @override
  String get authContinueLinkedIn => 'LinkedIn மூலம் தொடரவும்';

  @override
  String get authEmailLink => 'எனக்கு உள்நுழைவு இணைப்பை மின்னஞ்சல் செய்யவும்';

  @override
  String get authEmailLinkHint => 'ஒருமுறை உங்களை உள்நுழைய வைக்கும் இணைப்பை அனுப்புகிறோம். கடவுச்சொல் தேவையில்லை.';

  @override
  String get authSendLink => 'இணைப்பை அனுப்பு';

  @override
  String get authLinkSent => 'உங்கள் மின்னஞ்சலைப் பாருங்கள்';

  @override
  String authLinkSentBody(String email, int minutes) {
    return '$email பயன்படுத்தும் கணக்கு இருந்தால், உள்நுழைவு இணைப்பு வருகிறது. அது ஒருமுறை, $minutes நிமிடங்களுக்கு வேலை செய்யும்.';
  }

  @override
  String get authProviderFinishing => 'உங்களை உள்நுழைய வைக்கிறோம்…';

  @override
  String get authProviderFailed => 'உள்நுழைவு முடியவில்லை';

  @override
  String get authProviderStartAgain => 'உள்நுழைவுக்குத் திரும்பு';

  @override
  String get authProviderNoAccount => 'இந்த மின்னஞ்சலுடன் இன்னும் கணக்கு இல்லை. முதலில் பதிவு பக்கத்தில் ஒன்றை உருவாக்கி, பிறகு இணைக்கவும்.';

  @override
  String get authMagicTitle => 'உங்கள் இணைப்பு மூலம் உள்நுழையவும்';

  @override
  String get authMagicText => 'இந்த போனில் உள்நுழைய பொத்தானை அழுத்தவும். இணைப்பு ஒருமுறை மட்டுமே வேலை செய்யும்.';

  @override
  String get authMagicButton => 'என்னை உள்நுழைய வை';

  @override
  String get sigTitle => 'பாஸ்கீகள் மற்றும் Google';

  @override
  String get sigIntro => 'உங்களை உள்நுழைய வைக்கக்கூடிய பாஸ்கீகள் மற்றும் Google அல்லது LinkedIn கணக்குகள்.';

  @override
  String get sigPasskeys => 'பாஸ்கீகள்';

  @override
  String get sigPasskeysNote => 'இணையதளத்தில் பாஸ்கீ சேர்க்கவும். இங்கே பெயர் மாற்றலாம் அல்லது நீக்கலாம்.';

  @override
  String get sigNoPasskeys => 'இன்னும் பாஸ்கீ இல்லை.';

  @override
  String get sigSynced => 'உங்கள் சாதனங்களில் ஒத்திசைக்கப்பட்டது';

  @override
  String get sigOneDevice => 'ஒரு சாதனத்தில்';

  @override
  String get sigNeverUsed => 'இன்னும் பயன்படுத்தப்படவில்லை';

  @override
  String get sigLinked => 'Google மற்றும் LinkedIn';

  @override
  String get sigNoLinked => 'எதுவும் இணைக்கப்படவில்லை. இணைக்க, உள்நுழையும்போது Google அல்லது LinkedIn பொத்தானைப் பயன்படுத்தவும்.';

  @override
  String get sigRename => 'பெயர் மாற்று';

  @override
  String get sigNewName => 'பாஸ்கீ பெயர்';

  @override
  String get sigRemove => 'நீக்கு';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" நீக்கவா?';
  }

  @override
  String get sigRemoveBody => 'இனி இது உங்களை உள்நுழைய வைக்காது.';

  @override
  String get blogLike => 'விருப்பம்';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விருப்பங்கள்',
      one: '$count விருப்பம்',
      zero: '$count விருப்பங்கள்',
    );
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'பதிவைச் சேமி';

  @override
  String get blogUnsavePost => 'சேமித்ததிலிருந்து நீக்கு';

  @override
  String get blogPostSaved => 'பதிவு சேமிக்கப்பட்டது';

  @override
  String get blogPostUnsaved => 'சேமித்ததிலிருந்து நீக்கப்பட்டது';

  @override
  String get blogFollow => 'பின்தொடர்';

  @override
  String get blogFollowing => 'பின்தொடர்கிறீர்கள்';

  @override
  String get blogReportPost => 'பதிவைப் புகாரளி';

  @override
  String get blogReportComment => 'கருத்தைப் புகாரளி';

  @override
  String get blogReportAnonymous => 'யார் புகாரளித்தார்கள் என்று எழுத்தாளருக்குச் சொல்லப்படாது.';

  @override
  String get blogReportThanks => 'நன்றி. எங்கள் குழு இதைச் சரிபார்க்கும்.';

  @override
  String get blogComments => 'கருத்துகள்';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count கருத்துகள்', one: '$count கருத்து', zero: '$count கருத்துகள்');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'கருத்தை எழுதுங்கள்';

  @override
  String get blogReplyHint => 'பதிலை எழுதுங்கள்';

  @override
  String get blogPostComment => 'கருத்தை அனுப்பு';

  @override
  String get blogReply => 'பதில்';

  @override
  String get blogCommentHeld => 'உங்கள் கருத்து சரிபார்ப்புக்காகக் காத்திருக்கிறது. அதுவரை உங்களுக்கு மட்டுமே தெரியும்.';

  @override
  String get blogCommentHeldTag => 'சரிபார்ப்பு நிலுவையில்';

  @override
  String get blogCommentsEmpty => 'இன்னும் கருத்துகள் இல்லை. முதல் கருத்தை நீங்கள் எழுதுங்கள்.';

  @override
  String get blogSignInToComment => 'விரும்ப, சேமிக்க, கருத்து எழுத உள்நுழையுங்கள்.';

  @override
  String blogCommentTooShort(int n) {
    return 'குறைந்தது $n எழுத்துகள் எழுதுங்கள்.';
  }

  @override
  String get blogDeleteCommentQ => 'இந்தக் கருத்தை நீக்கவா?';

  @override
  String get blogDeleteCommentBody => 'இது எல்லோருக்கும் நீக்கப்படும்.';

  @override
  String get blogCommentDeleted => 'கருத்து நீக்கப்பட்டது';

  @override
  String get blogMoreComments => 'மேலும் கருத்துகளைப் பார்';

  @override
  String get blogMyPosts => 'என் வலைப்பதிவுகள்';

  @override
  String get blogSavedPosts => 'சேமித்த பதிவுகள்';

  @override
  String get blogMyPostsIntro => 'உங்கள் பதிவுகளும், ஒவ்வொன்றின் சரிபார்ப்பு எங்கே உள்ளது என்பதும். எழுதுவதும் மாற்றுவதும் இணையதளத்தில்.';

  @override
  String get blogWriteOnWeb => 'இணையதளத்தில் எழுதுங்கள்';

  @override
  String get blogMyPostsEmpty => 'நீங்கள் இன்னும் எந்தப் பதிவும் எழுதவில்லை';

  @override
  String get blogMyPostsEmptyBody => 'வேலை பற்றி உங்களுக்குத் தெரிந்ததைப் பகிருங்கள். ஒவ்வொரு பதிவும் வெளியாகும் முன் சரிபார்க்கப்படும்.';

  @override
  String get blogSavedEmpty => 'இன்னும் சேமித்த பதிவுகள் இல்லை';

  @override
  String get blogSavedEmptyBody => 'பின்னர் படிக்க, பதிவில் உள்ள புக்மார்க்கைத் தட்டுங்கள்.';

  @override
  String get blogEditPending => 'உங்கள் புதிய மாற்றம் சரிபார்ப்புக்காகக் காத்திருக்கிறது. அதுவரை வாசகர்களுக்குப் பழைய உரை தெரியும்.';

  @override
  String blogEditRejected(String reason) {
    return 'உங்கள் கடைசி மாற்றம் ஏற்கப்படவில்லை: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'ஏற்கப்படவில்லை: $reason';
  }

  @override
  String get blogNewsletter => 'வாராந்திர வலைப்பதிவு மின்னஞ்சல்';

  @override
  String blogNewsletterBody(String email) {
    return 'வாரம் ஒருமுறை, சிறந்த புதிய பதிவுகள் $email க்கு.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'இதைப் பெற மின்னஞ்சல் முகவரியைச் சேர்த்து சரிபாருங்கள்.';

  @override
  String get blogNewsletterOn => 'உங்களுக்கு வாராந்திர வலைப்பதிவு மின்னஞ்சல் வரும்.';

  @override
  String get blogNewsletterOff => 'வாராந்திர வலைப்பதிவு மின்னஞ்சல் நிறுத்தப்பட்டது.';

  @override
  String get matchForYou => 'உங்களுக்கான வேலைகள்';

  @override
  String get matchForYouLine => 'உங்கள் திறன்கள், விரும்பும் வேலை, சமீபத்தில் பார்த்தவை கொண்டு தேர்ந்தவை.';

  @override
  String get matchThin => 'உங்கள் திறன்களையும் விரும்பும் வேலையையும் சேர்த்தால், உங்களுக்கான வேலைகளைத் தேர்வோம்.';

  @override
  String get matchThinAction => 'சுயவிவரம் நிரப்பு';

  @override
  String get matchNone => 'இப்போது உங்கள் சுயவிவரத்துக்குப் பொருந்தும் வேலை இல்லை. தினமும் புதிய வேலைகள் வரும்.';

  @override
  String get matchHide => 'ஆர்வம் இல்லை';

  @override
  String get matchHidden => 'மறைக்கப்பட்டது. இனி தெரியாது.';

  @override
  String matchScore(int score) {
    return '$score% பொருத்தம்';
  }

  @override
  String matchWhySkills(int count) {
    return 'பொருந்தும் திறன்கள்: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" உடன் பொருந்துகிறது';
  }

  @override
  String matchWhyCity(String name) {
    return '$name இல்';
  }

  @override
  String get matchWhyRemote => 'வீட்டிலிருந்து வேலை';

  @override
  String get matchWhySalary => 'நீங்கள் கேட்ட சம்பளம்';

  @override
  String matchWhyType(String name) {
    return '$name, நீங்கள் விரும்பியபடி';
  }

  @override
  String get matchWhyExperience => 'உங்கள் அனுபவத்துக்கு ஏற்றது';

  @override
  String get matchWhyBehaviour => 'நீங்கள் பார்த்த வேலைகள் போன்றது';

  @override
  String get matchInvites => 'விண்ணப்ப அழைப்புகள்';

  @override
  String get matchInvitesLine => 'உங்கள் சுயவிவரத்தைப் பார்த்து நீங்கள் விண்ணப்பிக்க விரும்பும் நிறுவனங்கள்.';

  @override
  String get matchNoInvites => 'இன்னும் அழைப்புகள் இல்லை';

  @override
  String get matchNoInvitesBody => '\"நிறுவனங்கள் என் சுயவிவரத்தைப் பார்க்கலாம்\" இயக்கி, திறன்களைப் புதுப்பித்து வையுங்கள்.';

  @override
  String get matchAccept => 'ஏற்கவும்';

  @override
  String get matchDecline => 'மறுக்கவும்';

  @override
  String get matchStatusPending => 'உங்கள் பதிலுக்காக';

  @override
  String get matchStatusAccepted => 'ஏற்கப்பட்டது';

  @override
  String get matchStatusDeclined => 'மறுக்கப்பட்டது';

  @override
  String matchProfileViews(int count, int days) {
    return 'கடந்த $days நாட்களில் உங்கள் சுயவிவரத்தைத் திறந்த நிறுவனங்கள்: $count';
  }

  @override
  String get matchPicked => 'உங்களுக்காகத் தேர்ந்தவை';

  @override
  String get matchPopular => 'உங்கள் அருகில் பிரபலமானவை';

  @override
  String updateForceTitle(String siteName) {
    return 'தொடர $siteName ஐப் புதுப்பிக்கவும்';
  }

  @override
  String get updateSoftTitle => 'புதிய பதிப்பு தயார்';

  @override
  String get updateMessage => 'திருத்தங்கள் மற்றும் புதிய அம்சங்களுடன் புதிய பதிப்பு தயார்.';

  @override
  String get updateForceNote => 'இந்தப் பதிப்பு இனி வேலை செய்யாது. ஒரு நிமிடம் ஆகும்.';

  @override
  String get updateNow => 'இப்போது புதுப்பி';

  @override
  String get updateLater => 'பிறகு';

  @override
  String get updateStoreFailed => 'ஆப் ஸ்டோரைத் திறக்க முடியவில்லை. அங்கிருந்து ஆப்பைப் புதுப்பிக்கவும்.';

  @override
  String get accEarnToolUse => 'உள்நுழைந்திருக்கும்போது எந்த இலவச கருவியையும் பயன்படுத்துங்கள். ஒவ்வொரு கருவியும் நாளுக்கு ஒருமுறை காயின் தரும்.';

  @override
  String get accEarnShareVisit => 'நீங்கள் பகிர்ந்த இணைப்பை யாராவது திறந்தால் காயின் கிடைக்கும். உங்கள் சொந்த வருகைகள் கணக்கில் வராது.';

  @override
  String get accEarnProfile => 'சுயவிவரத்தின் ஒவ்வொரு பகுதியையும் நிரப்புங்கள். ஒருமுறை காயின் கிடைக்கும்.';

  @override
  String get accEarnFirstPost => 'உங்கள் முதல் விளம்பரம் அல்லது வேலையைப் பதிவிடுங்கள். ஒருமுறை காயின் கிடைக்கும்.';

  @override
  String get accUseTools => 'கருவிகளைப் பார்';

  @override
  String get accEditProfile => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get accPostNow => 'இப்போது பதிவிடு';

  @override
  String accUsedWeek(int used, int cap) {
    return 'இந்த வாரம் $cap இல் $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'புதிய கணக்குகள் $date முதல் காயின் சம்பாதிக்கத் தொடங்கும். இது போலி கணக்குகளைத் தடுக்கிறது.';
  }

  @override
  String get accFrozenSpend => 'காயின் செலவழிப்பதும் நிறுத்தி வைக்கப்பட்டுள்ளது.';

  @override
  String accRefundedAgo(String ago) {
    return 'பயன்படுத்தாத நாட்களின் காயின் திரும்ப · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'குழு திரும்பப் பெற்றது · $ago';
  }

  @override
  String get accRefundNote => 'அன்லாக் முடிவதற்குள் பதிவு நீக்கப்பட்டால், பயன்படுத்தாத காயின் திரும்ப வரும்.';

  @override
  String get shopPerkBoost => 'பூஸ்ட் செய்யப்பட்டது';

  @override
  String get shopPerkBump => 'மேலே கொண்டுவரப்பட்டது';

  @override
  String get shopPerkHighlight => 'சிறப்பித்துக் காட்டப்பட்டது';

  @override
  String get shopPerkJob => 'சிறப்பு வேலை';

  @override
  String get shopPerkLocalJob => 'சிறப்பு உள்ளூர் வேலை';

  @override
  String get shopPerkExtraPost => 'ஒரு கூடுதல் இலவசப் பதிவு';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date வரை';
  }

  @override
  String get shopPickPost => 'எந்தப் பதிவு?';

  @override
  String get shopNoPosts => 'இதைப் பயன்படுத்த இன்னும் எதுவும் இல்லை';

  @override
  String get shopNoPostsBody => 'முதலில் பதிவிடுங்கள், பிறகு இங்கே திரும்பி வாருங்கள்.';

  @override
  String get shopPickSection => 'எந்தப் பிரிவில் இன்னொரு இலவசப் பதிவு வேண்டும்?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed இல் $left இலவசம் மீதம்',
      one: '$allowed இல் $left இலவசம் மீதம்',
      zero: 'அனைத்து $allowed இலவசப் பதிவுகளும் பயன்படுத்தப்பட்டன',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'மீதமுள்ள இலவசப் பதிவுகள்';

  @override
  String shopDoneUntil(String date) {
    return 'முடிந்தது. இது $date வரை இயங்கும்.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'இதற்கு: $title';
  }

  @override
  String perfHead(int days) {
    return 'கடந்த $days நாட்களில் உங்கள் எண்ணிக்கை';
  }

  @override
  String get perfLive => 'நேரலை';

  @override
  String get perfViews => 'பார்வைகள்';

  @override
  String get perfChats => 'அரட்டைகள்';

  @override
  String get perfAnswered => 'பதிலளித்தவை';

  @override
  String get perfReplyTime => 'வழக்கமான பதில் நேரம்';

  @override
  String get perfNumbers => 'எண் பார்த்தவை';

  @override
  String get perfOffers => 'சலுகைகள்';

  @override
  String get perfSold => 'இங்கே விற்றது';

  @override
  String get perfCalls => 'அழைப்பு & WhatsApp';

  @override
  String get perfInterested => 'ஆர்வம் காட்டியவர்கள்';

  @override
  String get perfFilled => 'நிரம்பியது';

  @override
  String get perfMin => 'நிமி';

  @override
  String get perfHours => 'மணி';

  @override
  String get perfTip => 'ஒரு மணி நேரத்தில் பதிலளித்தால் அதிகம் பேர் பேசுவார்கள்.';

  @override
  String get gamesShare => 'பகிரவும்';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site இல் என்னுடன் $game விளையாடுங்கள்: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'உங்கள் சொத்தைப் பற்றிச் சொல்லுங்கள்';

  @override
  String get adsTitleHintProperty => 'வகை, அளவு, பகுதி, எ.கா. பானேரில் 2 BHK ஃபிளாட்';

  @override
  String get adsDescriptionHintProperty => 'அளவு, தளம், திசை, பார்க்கிங், தண்ணீர், அருகில் உள்ளவை';

  @override
  String get adsStepDetailsHeadService => 'உங்கள் சேவையைப் பற்றிச் சொல்லுங்கள்';

  @override
  String get adsTitleHintService => 'சேவையும் நீங்கள் வேலை செய்யும் பகுதிகளும்';

  @override
  String get adsDescriptionHintService => 'நீங்கள் என்ன செய்கிறீர்கள், அனுபவம், நேரம், கட்டணம்';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date அல்லது அதற்குப் பிறகு இருக்க வேண்டும்.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date அல்லது அதற்கு முன் இருக்க வேண்டும்.';
  }

  @override
  String get adsShare => 'பகிருங்கள்';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site இல் $title: $link';
  }

  @override
  String get adsCopyLink => 'இணைப்பை நகலெடு';

  @override
  String get adsFilters => 'வடிகட்டிகள்';

  @override
  String adsFiltersOn(int count) {
    return 'வடிகட்டிகள் ($count)';
  }

  @override
  String get adsFilterCategory => 'வகை';

  @override
  String adsFilterAllIn(String vertical) {
    return 'அனைத்து $vertical';
  }

  @override
  String get adsFilterPrice => 'விலை';

  @override
  String get adsFilterMin => 'குறைந்தபட்சம்';

  @override
  String get adsFilterMax => 'அதிகபட்சம்';

  @override
  String get adsFilterPostedBy => 'பதிவிட்டவர்';

  @override
  String get adsFilterPosted => 'பதிவிட்ட நேரம்';

  @override
  String get adsFilterAnyTime => 'எப்போது வேண்டுமானாலும்';

  @override
  String get adsFilterClear => 'அனைத்தையும் அழி';

  @override
  String get adsFilterShow => 'முடிவுகளைக் காட்டு';

  @override
  String get adsFilterRangeBad => 'குறைந்தபட்சம் அதிகபட்சத்தை விட அதிகமாக இருக்க முடியாது.';

  @override
  String get adsFilterPickSection => 'விவரங்களால் வடிகட்ட மேலே ஒரு பிரிவைத் தேர்ந்தெடுங்கள்.';

  @override
  String adsMoreNear(String city) {
    return '$city அருகில் மேலும் விளம்பரங்கள்';
  }

  @override
  String get adsMoreNearBody => 'முதலில் அருகிலுள்ள நகரங்கள், பிறகு இந்தியா முழுவதும்.';

  @override
  String get adsTakePhoto => 'புகைப்படம் எடு';

  @override
  String adsSearchField(String field) {
    return '$field தேடு';
  }

  @override
  String get adsPickerNoMatch => 'பொருத்தம் இல்லை. வேறு எழுத்துக்கூட்டலை முயலுங்கள்.';

  @override
  String get adsSellFaster => 'விரைவாக விற்கவும்';

  @override
  String get adsSellFasterBody => 'நாணயங்களால் இந்த விளம்பரத்தை சிறப்பிக்கவும்: சில நாட்கள் இது மற்றவற்றுக்கு மேலே தெரியும்.';

  @override
  String get adsBoostWithCoins => 'நாணயங்களால் பூஸ்ட் செய்யுங்கள்';

  @override
  String get adsYourAd => 'உங்கள் விளம்பரம்';

  @override
  String get adsPostJobsSub => 'முதலாளிகளுக்கு: பணியாளர்களை நியமியுங்கள்';

  @override
  String get adsPostLocalSub => 'தினசரி, பகுதி நேர அல்லது வீட்டு வேலை';

  @override
  String get adsNeedEmployer => 'வேலை இட முதலாளி அக்கவுண்ட் தேவை';

  @override
  String get adsNeedEmployerBody =>
      'உங்கள் அக்கவுண்ட் முதலாளி அக்கவுண்ட் அல்ல. வேலைகளைப் பதிவிடவும் விண்ணப்பதாரர்களைப் பார்க்கவும் முதலாளி அக்கவுண்ட்டுடன் பதிவு செய்யுங்கள். டிரைவர், ஹெல்பர் போன்ற உள்ளூர் வேலைகளுக்கு உள்ளூர் வேலை இடுங்கள்.';

  @override
  String get adsEmployerOnWeb => 'தொழில் வேலைகள் இணையதளத்தில் பதிவிடப்படுகின்றன, அங்கேயே விண்ணப்பதாரர்களும் தெரிவார்கள்.';

  @override
  String get adsOpenWebsite => 'இணையதளத்தைத் திற';
}
