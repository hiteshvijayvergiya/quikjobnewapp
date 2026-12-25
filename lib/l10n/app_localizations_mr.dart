// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get commonBack => 'मागे';

  @override
  String get commonCancel => 'रद्द करा';

  @override
  String get commonTryAgain => 'पुन्हा प्रयत्न करा';

  @override
  String get commonLoading => 'लोड होत आहे';

  @override
  String get commonLogIn => 'लॉग इन करा';

  @override
  String get commonCreateAccount => 'खाते तयार करा';

  @override
  String get commonSave => 'जतन करा';

  @override
  String get commonDelete => 'हटवा';

  @override
  String get commonClose => 'बंद करा';

  @override
  String get commonGoHome => 'मुख्यपृष्ठावर जा';

  @override
  String get commonShowAll => 'सर्व दाखवा';

  @override
  String get commonVerified => 'पडताळलेले';

  @override
  String get commonVerify => 'पडताळा';

  @override
  String get commonSomethingWrong => 'आमच्याकडून काहीतरी चूक झाली';

  @override
  String get commonNotFound => 'सापडले नाही';

  @override
  String get commonOffline => 'तुम्ही ऑफलाइन आहात';

  @override
  String get commonCouldNotLoad => 'हे लोड करता आले नाही';

  @override
  String get commonLoadMoreFailed => 'आणखी लोड करता आले नाही. पुन्हा प्रयत्न करा';

  @override
  String get commonPageNotFound => 'पेज सापडले नाही';

  @override
  String get commonPageNotFoundBody => 'ही लिंक जुनी असेल किंवा चुकीची टाइप झाली असेल.';

  @override
  String get commonMaintenance => 'आम्ही काही मिनिटांत परत येऊ.';

  @override
  String get apiUploadFailed => 'अपलोड अयशस्वी झाले. पुन्हा प्रयत्न करा.';

  @override
  String get apiFileLoadFailed => 'फाइल लोड करता आली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get apiTimeout => 'सर्व्हरने खूप वेळ घेतला. पुन्हा प्रयत्न करा.';

  @override
  String get apiNoConnection => 'सर्व्हरशी संपर्क झाला नाही. तुमचे कनेक्शन तपासा.';

  @override
  String get fmtJustNow => 'आत्ताच';

  @override
  String fmtMinAgo(int n) {
    return '$n मिनिटांपूर्वी';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n तासांपूर्वी';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n दिवसांपूर्वी';
  }

  @override
  String get fmtMonths => 'जाने,फेब्रु,मार्च,एप्रि,मे,जून,जुलै,ऑग,सप्टें,ऑक्टो,नोव्हें,डिसें';

  @override
  String get fmtFresher => 'फ्रेशर';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ वर्षे';
  }

  @override
  String fmtYears(int n) {
    return '$n वर्षे';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max वर्षे';
  }

  @override
  String valEnter(String label) {
    return '$label टाका.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label किमान $min अक्षरांचे हवे.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label जास्तीत जास्त $max अक्षरांचे असू शकते.';
  }

  @override
  String get valYourName => 'तुमचे नाव';

  @override
  String get valEmailEmpty => 'तुमचा ईमेल टाका.';

  @override
  String get valEmailLong => 'हा ईमेल खूप लांब आहे.';

  @override
  String get valEmailBad => 'योग्य ईमेल टाका, उदा. name@example.com.';

  @override
  String get valPhoneEmpty => 'तुमचा मोबाइल नंबर टाका.';

  @override
  String valPhoneBad(String example) {
    return 'योग्य मोबाइल नंबर टाका, उदा. $example.';
  }

  @override
  String get valPasswordEmpty => 'पासवर्ड टाका.';

  @override
  String valPasswordMin(int n) {
    return 'किमान $n अक्षरे वापरा.';
  }

  @override
  String valPasswordMax(int n) {
    return 'जास्तीत जास्त $n अक्षरे वापरा.';
  }

  @override
  String get valPasswordRepeat => 'एकच अक्षर पुन्हा पुन्हा नको, वेगवेगळी अक्षरे वापरा.';

  @override
  String get valLoginPasswordEmpty => 'तुमचा पासवर्ड टाका.';

  @override
  String get valLoginWrong => 'ईमेल, मोबाइल नंबर किंवा पासवर्ड चुकीचा आहे.';

  @override
  String get valIdentifierEmpty => 'तुमचा ईमेल किंवा मोबाइल नंबर टाका.';

  @override
  String get valIdentifierLong => 'तुमचा ईमेल किंवा मोबाइल नंबर जास्तीत जास्त 254 अक्षरांचा असू शकतो.';

  @override
  String get valOtpEmpty => 'कोड टाका.';

  @override
  String valOtpBad(int n) {
    return '$n-अंकी कोड टाका.';
  }

  @override
  String attrAsText(String label) {
    return '$label मजकूर म्हणून टाका.';
  }

  @override
  String attrAsNumber(String label) {
    return '$label संख्येत टाका.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label वर्ष म्हणून टाका, उदा. $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$label पासून आणि पर्यंत टाका.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label संख्यांमध्ये टाका.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label मध्ये \"पासून\" हे \"पर्यंत\" पेक्षा जास्त असू शकत नाही.';
  }

  @override
  String attrPickOne(String label) {
    return '$label साठी एक पर्याय निवडा.';
  }

  @override
  String attrPickListed(String label) {
    return '$label साठी फक्त यादीतील पर्याय निवडा.';
  }

  @override
  String attrYesNo(String label) {
    return '$label साठी हो किंवा नाही निवडा.';
  }

  @override
  String attrAsDate(String label) {
    return '$label तारीख म्हणून टाका.';
  }

  @override
  String attrPick(String label) {
    return '$label निवडा.';
  }

  @override
  String get navHome => 'मुख्यपृष्ठ';

  @override
  String get navJobs => 'नोकऱ्या';

  @override
  String get navPost => 'पोस्ट';

  @override
  String get navChats => 'चॅट';

  @override
  String get navAccount => 'खाते';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count न वाचलेले';
  }

  @override
  String get accountNotSignedIn => 'तुम्ही साइन इन केलेले नाही';

  @override
  String get accountSignInPitch => 'अर्ज करण्यासाठी, जाहिराती सेव्ह करण्यासाठी आणि चॅटसाठी साइन इन करा.';

  @override
  String get accountMyApplications => 'माझे अर्ज';

  @override
  String get accountSavedJobs => 'सेव्ह केलेल्या नोकऱ्या';

  @override
  String get accountSavedAds => 'सेव्ह केलेल्या जाहिराती';

  @override
  String get accountMyAds => 'माझ्या जाहिराती';

  @override
  String get accountMyLocalJobs => 'माझी स्थानिक कामे';

  @override
  String get accountHelp => 'मदत आणि सपोर्ट';

  @override
  String get accountSafety => 'सुरक्षा टिप्स';

  @override
  String get accountDisclaimer => 'अस्वीकरण आणि स्रोत';

  @override
  String get accountPrivacyPolicy => 'गोपनीयता धोरण';

  @override
  String get accountTerms => 'अटी आणि शर्ती';

  @override
  String get accountProfile => 'प्रोफाइल';

  @override
  String get accountRewards => 'कॉइन आणि बक्षिसे';

  @override
  String get accountContact => 'फोन आणि ईमेल';

  @override
  String get accountPassword => 'पासवर्ड';

  @override
  String get accountSessions => 'तुम्ही कुठे लॉग इन आहात';

  @override
  String get accountNotifications => 'सूचना';

  @override
  String get accountPrivacy => 'गोपनीयता';

  @override
  String get accountDelete => 'खाते हटवा';

  @override
  String get accountSignOut => 'साइन आउट';

  @override
  String get accountSignOutQ => 'साइन आउट करायचे?';

  @override
  String get accountSignOutBody => 'तुम्ही कधीही पुन्हा साइन इन करू शकता.';

  @override
  String get accountSignedOut => 'साइन आउट झाले';

  @override
  String get accountAppearance => 'थीम';

  @override
  String get accountThemeAuto => 'ऑटो';

  @override
  String get accountThemeLight => 'लाइट';

  @override
  String get accountThemeDark => 'डार्क';

  @override
  String get accountLanguage => 'भाषा';

  @override
  String get accountLanguageSystem => 'ऑटो';

  @override
  String accountUnreadTooltip(int count) {
    return 'खाते, $count न वाचलेल्या सूचना';
  }

  @override
  String get pushTitle => 'या डिव्हाइसवर सूचना';

  @override
  String get pushOffBody => 'नवीन मेसेज, अर्ज आणि अलर्टची सूचना इथेच मिळवा, ॲप बंद असले तरी.';

  @override
  String get pushOnBody => 'चालू आहे. खाली ॲपमध्ये टिक केलेल्या प्रत्येक विषयाची सूचना या डिव्हाइसवर दिसेल.';

  @override
  String get pushTurnOn => 'चालू करा';

  @override
  String get pushTurnOff => 'बंद करा';

  @override
  String get pushBlocked => 'या फोनवर QuikJob च्या सूचना बंद आहेत. फोनच्या सेटिंगमध्ये परवानगी द्या.';

  @override
  String get pushOpenSettings => 'फोन सेटिंग उघडा';

  @override
  String get pushFailed => 'हे बदलता आले नाही. इंटरनेट तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get notifTitle => 'सूचना';

  @override
  String get notifLoginTitle => 'तुमच्या सूचना पाहण्यासाठी लॉग इन करा';

  @override
  String get notifEmptyBody => 'तुमच्या जाहिराती, स्थानिक कामे, अर्ज, ऑफर आणि कॉइनबद्दलच्या अपडेट्स इथे दिसतील.';

  @override
  String get notifNothingUnread => 'न वाचलेले काही नाही';

  @override
  String get notifReadEverything => 'तुम्ही सर्व वाचले आहे.';

  @override
  String get notifEmptyTitle => 'अजून कोणतीही सूचना नाही';

  @override
  String get notifMarkAllRead => 'सर्व वाचले म्हणून चिन्हांकित करा';

  @override
  String get notifSettings => 'सूचना सेटिंग्ज';

  @override
  String notifUnreadCount(int count) {
    return '$count न वाचलेले';
  }

  @override
  String get notifAll => 'सर्व';

  @override
  String get notifUnread => 'न वाचलेले';

  @override
  String get notifToday => 'आज';

  @override
  String get notifEarlier => 'आधीचे';

  @override
  String attrAtLeast(String label, String value) {
    return '$label किमान $value असावे.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label जास्तीत जास्त $value असू शकते.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName अपडेट होत आहे';
  }

  @override
  String get adsBuySellRent => 'खरेदी, विक्री आणि भाड्याने';

  @override
  String get adsSearchHint => 'कार, फोन, फ्लॅट शोधा…';

  @override
  String get adsClearSearch => 'शोध साफ करा';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count जाहिराती', one: '$count जाहिरात', zero: '$count जाहिराती');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'कोणतीही जाहिरात जुळत नाही';

  @override
  String get adsNoMatchBody => 'दुसरा शोध करा किंवा फिल्टर कमी करा.';

  @override
  String get adsSold => 'विकले गेले';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago पोस्ट केले · $views व्ह्यूज';
  }

  @override
  String get adsKeyDetails => 'मुख्य तपशील';

  @override
  String get adsDescription => 'वर्णन';

  @override
  String get adsSeller => 'विक्रेता';

  @override
  String get adsSafetyTip =>
      'सुरक्षित राहा: सार्वजनिक ठिकाणी भेटा आणि पैसे देण्यापूर्वी वस्तू तपासा. ज्यांना भेटला नाहीत त्यांना कधीही ऑनलाइन टोकन रक्कम देऊ नका.';

  @override
  String get adsSimilar => 'सारख्या जाहिराती';

  @override
  String adsPhotoOf(int n, int total) {
    return 'फोटो $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date पासून सदस्य';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइव्ह जाहिराती',
      one: '$count लाइव्ह जाहिरात',
      zero: '$count लाइव्ह जाहिराती',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'फोन पडताळलेला';

  @override
  String get adsSavedMsg => 'सेव्ह केले';

  @override
  String get adsNoNumber => 'या विक्रेत्याने नंबर शेअर केलेला नाही. त्याऐवजी त्यांच्याशी चॅट करा.';

  @override
  String adsCallNumber(String phone) {
    return '$phone वर कॉल करा';
  }

  @override
  String get adsRemoveFromSaved => 'सेव्ह केलेल्यांतून काढा';

  @override
  String get adsCall => 'कॉल';

  @override
  String get adsChat => 'चॅट';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count जाहिराती', one: '$count जाहिरात', zero: '$count जाहिराती');
    return '$_temp0 · व्यवस्थापित करा, रिन्यू करा आणि विकले म्हणून चिन्हांकित करा';
  }

  @override
  String get adsMyAdsIntro => 'तुमच्या जाहिराती पोस्ट करा, व्यवस्थापित करा आणि रिन्यू करा';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" लवकरच संपत आहे';
  }

  @override
  String get adsRenewToKeep => 'यादीत ठेवण्यासाठी मोफत रिन्यू करा.';

  @override
  String get adsPostAnAd => 'जाहिरात पोस्ट करा';

  @override
  String get adsNothingHere => 'इथे काही नाही';

  @override
  String get adsNoneYet => 'तुम्ही अजून एकही जाहिरात पोस्ट केलेली नाही';

  @override
  String get adsSoldEmpty => 'तुम्ही विकले म्हणून चिन्हांकित केलेल्या जाहिराती इथे दिसतील.';

  @override
  String get adsStatusEmpty => 'या स्टेटसच्या जाहिराती नाहीत. दुसरा टॅब निवडा.';

  @override
  String get adsNoneYetBody => 'जाहिरात पोस्ट करा: ती मोफत आहे आणि एक मिनिट लागतो.';

  @override
  String get adsShowAll => 'सर्व जाहिराती दाखवा';

  @override
  String get adsActPublish => 'प्रकाशित करा';

  @override
  String get adsActPublishDone => 'पाठवले. छोट्या तपासणीनंतर ती लाइव्ह होईल.';

  @override
  String get adsActRenew => 'मोफत रिन्यू करा';

  @override
  String get adsActRenewDone => 'रिन्यू केले.';

  @override
  String get adsActSold => 'विकले म्हणून चिन्हांकित करा';

  @override
  String get adsActSoldDone => 'विकले म्हणून चिन्हांकित केले.';

  @override
  String get adsActRented => 'भाड्याने दिले म्हणून चिन्हांकित करा';

  @override
  String get adsActRentedDone => 'भाड्याने दिले म्हणून चिन्हांकित केले.';

  @override
  String get adsActPause => 'सध्या लपवा';

  @override
  String get adsActPauseDone => 'लपवले. फक्त तुम्हीच ती पाहू शकता.';

  @override
  String get adsActResume => 'पुन्हा दाखवा';

  @override
  String get adsActResumeDone => 'पुन्हा दिसत आहे.';

  @override
  String get adsActDeleteDone => 'हटवले.';

  @override
  String get adsDeleteQ => 'ही जाहिरात हटवायची?';

  @override
  String get adsDeleteBody => 'ती खरेदीदारांसाठी लगेच काढली जाईल आणि परत आणता येणार नाही. हटवलेली जाहिरातही तुमच्या मोफत जाहिरातींमध्ये मोजली जाते.';

  @override
  String get adsKeepIt => 'ठेवा';

  @override
  String get adsDeleteAd => 'जाहिरात हटवा';

  @override
  String get adsMarkSoldQ => 'विकले म्हणून चिन्हांकित करायचे?';

  @override
  String get adsMarkRentedQ => 'भाड्याने दिले म्हणून चिन्हांकित करायचे?';

  @override
  String get adsSoldWhere => 'ती कुठे गेली? यामुळे पुढच्या वेळी आम्ही तुम्हाला चांगले खरेदीदार दाखवू शकतो.';

  @override
  String adsEditToFix(String problems) {
    return '$problems दुरुस्त करण्यासाठी जाहिरात संपादित करा.';
  }

  @override
  String get adsNoCity => 'अजून शहर नाही';

  @override
  String adsPostedAgo(String ago) {
    return '$ago पोस्ट केले';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago तयार केले';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count व्ह्यूज', one: '$count व्ह्यू', zero: '$count व्ह्यूज');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चॅट', one: '$count चॅट', zero: '$count चॅट');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count सेव्ह', one: '$count सेव्ह', zero: '$count सेव्ह');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'आज संपते';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिवसांत संपते', one: '$count दिवसात संपते', zero: 'आज संपते');
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आणखी $count दिवस लाइव्ह',
      one: 'आणखी $count दिवस लाइव्ह',
      zero: 'आज शेवटचा दिवस',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'आमच्या टीमने काढली.';

  @override
  String get adsFixAndPublish => 'दुरुस्त करा आणि पुन्हा प्रकाशित करा.';

  @override
  String get adsPendingNote => 'आमची टीम नवीन जाहिराती लवकर तपासते. ती लाइव्ह झाल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get adsEdit => 'संपादित करा';

  @override
  String get adsPickCategory => 'श्रेणी निवडा.';

  @override
  String get adsLabelTitle => 'जाहिरातीचे शीर्षक';

  @override
  String get adsLabelDescription => 'वर्णन';

  @override
  String get adsPhotosUploading => 'फोटो अपलोड होईपर्यंत थांबा.';

  @override
  String get adsPhotosFailed => 'अपलोड न झालेले फोटो काढा किंवा पुन्हा जोडा.';

  @override
  String adsPhotosMax(int max) {
    return 'जास्तीत जास्त $max फोटो जोडा.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'किमान $count फोटो जोडा.',
      one: 'किमान $count फोटो जोडा.',
      zero: 'फोटो जोडा.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'किंमत टाका.';

  @override
  String get adsPickCity => 'यादीतून शहर निवडा.';

  @override
  String get adsStepCategory => 'श्रेणी';

  @override
  String get adsStepCategoryHead => 'तुम्ही काय पोस्ट करत आहात?';

  @override
  String get adsStepDetails => 'तपशील';

  @override
  String get adsStepDetailsHead => 'तुम्ही काय विकत आहात ते सांगा';

  @override
  String get adsStepPhotos => 'फोटो';

  @override
  String get adsAddPhotos => 'फोटो जोडा';

  @override
  String get adsStepPrice => 'किंमत आणि ठिकाण';

  @override
  String get adsStepPriceHead => 'किंमत आणि ठिकाण ठरवा';

  @override
  String get adsStepReview => 'पुनरावलोकन';

  @override
  String get adsStepReviewHead => 'तुमची जाहिरात तपासा';

  @override
  String get adsPostFree => 'मोफत जाहिरात पोस्ट करा';

  @override
  String get adsEditYourAd => 'तुमची जाहिरात संपादित करा';

  @override
  String get adsFieldsFailed => 'या श्रेणीचे फील्ड्स लोड करता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get adsFieldsLoading => 'या श्रेणीचे फील्ड्स लोड होत आहेत…';

  @override
  String get adsPhotosOpenFailed => 'तुमचे फोटो उघडता आले नाहीत. पुन्हा प्रयत्न करा.';

  @override
  String adsPhotosUpTo(int max) {
    return 'एका जाहिरातीत जास्तीत जास्त $max फोटो असू शकतात.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types फोटो वापरा.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: फोटो जास्तीत जास्त $mb MB असू शकतो.';
  }

  @override
  String get adsFileEmpty => 'फाइल रिकामी आहे.';

  @override
  String get adsSetCover => 'कव्हर फोटो म्हणून सेट केला.';

  @override
  String adsMovedTo(int n) {
    return '$n क्रमांकावर हलवला.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'पायरी $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'पायरी $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'सुमारे एक मिनिट लागतो';

  @override
  String get adsLimitHit => 'तुमची मोफत जाहिरातींची मर्यादा संपली आहे';

  @override
  String get adsPleaseCheck => 'कृपया तुमची जाहिरात तपासा';

  @override
  String get adsGoToMyAds => 'माझ्या जाहिरातींवर जा';

  @override
  String get adsSaveChanges => 'बदल सेव्ह करा';

  @override
  String get adsSaveDraft => 'ड्राफ्ट म्हणून सेव्ह करा';

  @override
  String get adsPublishAd => 'जाहिरात प्रकाशित करा';

  @override
  String get adsContinue => 'सुरू ठेवा';

  @override
  String get adsChange => 'बदला';

  @override
  String get adsChangeCategory => 'श्रेणी बदला';

  @override
  String get adsTitleLabel => 'जाहिरातीचे शीर्षक *';

  @override
  String get adsTitleHint => 'ब्रँड, मॉडेल आणि खरेदीदार शोधतात ती मुख्य गोष्ट';

  @override
  String get adsCheckConnection => 'तुमचे कनेक्शन तपासा, मग पुन्हा प्रयत्न करा.';

  @override
  String get adsFieldsFailedTitle => 'या श्रेणीचे फील्ड्स लोड करता आले नाहीत';

  @override
  String get adsDetailsLoading => 'या श्रेणीचे तपशील लोड होत आहेत…';

  @override
  String get adsDescriptionLabel => 'वर्णन *';

  @override
  String get adsDescriptionHint => 'स्थिती, किती जुने, सोबत काय मिळेल, का विकत आहात';

  @override
  String get adsDescriptionHelp => 'फोन नंबर लिहू नका: खरेदीदार चॅटद्वारे सुरक्षितपणे तुमच्याशी संपर्क करतात.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'किमान $min अक्षरे. फोन नंबर लिहू नका: खरेदीदार चॅटद्वारे सुरक्षितपणे तुमच्याशी संपर्क करतात.';
  }

  @override
  String adsPhotosIntro(int max) {
    return 'जास्तीत जास्त $max फोटो जोडा. पहिला फोटो कव्हर असतो.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return 'जास्तीत जास्त $max फोटो जोडा, किमान $min. पहिला फोटो कव्हर असतो.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'फोटो जोडा, $max पैकी $count जोडले';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max जोडले';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · प्रत्येकी जास्तीत जास्त $mb MB. क्रम बदलण्यासाठी बाण वापरा; पहिला फोटो कव्हर असतो.';
  }

  @override
  String get adsPrice => 'किंमत';

  @override
  String get adsAmountLabel => 'रक्कम *';

  @override
  String get adsPriceIsFor => 'किंमत कशासाठी';

  @override
  String get adsYouAre => 'तुम्ही आहात';

  @override
  String get adsYouAreHint => 'ऐच्छिक. रिकामे सोडल्यास आम्ही तुमच्या खात्याचा प्रकार वापरू.';

  @override
  String get adsCity => 'शहर';

  @override
  String get adsCityHint => 'तुमचे शहर टाइप करा';

  @override
  String get adsLocality => 'परिसर किंवा भाग';

  @override
  String get adsLocalityHint => 'ऐच्छिक, उदा. तुमचा परिसर';

  @override
  String get adsAreaNote => 'खरेदीदारांना फक्त परिसर दिसतो, तुमचा नेमका पत्ता कधीच नाही.';

  @override
  String get adsYes => 'होय';

  @override
  String get adsNo => 'नाही';

  @override
  String get adsTitle => 'शीर्षक';

  @override
  String get adsPlace => 'ठिकाण';

  @override
  String get adsNoneYetShort => 'अजून काही नाही';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count फोटो', one: '$count फोटो', zero: '$count फोटो');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'बहुतेक जाहिराती लगेच लाइव्ह होतात; काही आधी आमची टीम तपासते.';

  @override
  String get adsReviewNote => 'आमची टीम प्रत्येक जाहिरात आधी तपासते, साधारण 30 मिनिटांत.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count श्रेण्या', one: '$count श्रेणी', zero: '$count श्रेण्या');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'फोटो $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'फोटो $n, कव्हर';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, अपलोड होत आहे';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, अयशस्वी: $error';
  }

  @override
  String get adsUploadFailed => 'अपलोड अयशस्वी';

  @override
  String get adsCover => 'कव्हर';

  @override
  String get adsUploading => 'अपलोड होत आहे';

  @override
  String adsRemovePhoto(int n) {
    return 'फोटो $n काढा';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'फोटो $n पुढे हलवा';
  }

  @override
  String adsMakeCover(int n) {
    return 'फोटो $n कव्हर करा';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'फोटो $n मागे हलवा';
  }

  @override
  String get adsDoneDraft => 'ड्राफ्ट म्हणून सेव्ह केले';

  @override
  String get adsDoneChangesLive => 'तुमचे बदल लाइव्ह आहेत';

  @override
  String get adsDoneLive => 'तुमची जाहिरात लाइव्ह आहे';

  @override
  String get adsDoneChangesReview => 'तुमचे बदल तपासणीत आहेत';

  @override
  String get adsDoneReview => 'तुमची जाहिरात तपासणीत आहे';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" सेव्ह झाली. तयार झाल्यावर माझ्या जाहिरातींमधून प्रकाशित करा.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" आता खरेदीदारांना दिसत आहे.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" छोट्या तपासणीनंतर लाइव्ह होईल. आम्ही तुम्हाला कळवू.';
  }

  @override
  String get adsDoneSaved => 'सेव्ह केले';

  @override
  String get adsDonePassed => 'पास झाले';

  @override
  String get adsDoneAfterPublish => 'तुम्ही प्रकाशित केल्यानंतर';

  @override
  String get adsDoneWithin30 => 'साधारण 30 मिनिटांत';

  @override
  String get adsDoneLiveStep => 'लाइव्ह';

  @override
  String get adsDoneBuyersSee => 'खरेदीदार ती पाहू शकतात';

  @override
  String get adsDoneThenBuyersSee => 'मग खरेदीदार ती पाहू शकतात';

  @override
  String get adsSeeYourAd => 'तुमची जाहिरात पहा';

  @override
  String get adsPostAnother => 'आणखी एक जाहिरात पोस्ट करा';

  @override
  String get savedRemoved => 'सेव्ह केलेल्यांतून काढले';

  @override
  String get savedTabAds => 'जाहिराती';

  @override
  String get savedTabJobs => 'नोकऱ्या';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेव्ह केलेल्या जाहिराती',
      one: '$count सेव्ह केलेली जाहिरात',
      zero: '$count सेव्ह केलेल्या जाहिराती',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेव्ह केलेल्या नोकऱ्या',
      one: '$count सेव्ह केलेली नोकरी',
      zero: '$count सेव्ह केलेल्या नोकऱ्या',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'सेव्ह केले';

  @override
  String savedRemoveItem(String title) {
    return '$title सेव्ह केलेल्यांतून काढा';
  }

  @override
  String get savedNoAds => 'अजून सेव्ह केलेल्या जाहिराती नाहीत';

  @override
  String get savedNoAdsBody => 'कोणत्याही जाहिरातीवरील हार्टवर टॅप करा, ती इथे राहील आणि नंतर पाहता येईल.';

  @override
  String get savedBrowseAds => 'जाहिराती पहा';

  @override
  String get savedNoJobs => 'अजून कोणतीही सेव्ह नोकरी नाही';

  @override
  String get savedNoJobsBody => 'नोकऱ्यांची तुलना करण्यासाठी आणि नंतर अर्ज करण्यासाठी त्या सेव्ह करा.';

  @override
  String get savedFindJobs => 'नोकऱ्या शोधा';

  @override
  String get ljPayOnDiscussion => 'पगार चर्चेनुसार';

  @override
  String get ljVerifiedNumber => 'पडताळलेला नंबर';

  @override
  String get ljUrgent => 'तातडीचे';

  @override
  String get ljEnterAmount => 'रक्कम टाका.';

  @override
  String get ljWholeAmounts => 'पूर्ण रक्कम वापरा.';

  @override
  String ljTooSmall(int n) {
    return 'खूप कमी: संख्या >=$n असावी';
  }

  @override
  String ljTooBig(int n) {
    return 'खूप जास्त: संख्या <=$n असावी';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'किमान $n अक्षरे लिहा.';
  }

  @override
  String get ljPickKind => 'कामाचा प्रकार निवडा.';

  @override
  String get ljLabelTitle => 'शीर्षक';

  @override
  String get ljLabelDescription => 'वर्णन';

  @override
  String get ljLabelPosterName => 'मालकाचे किंवा दुकानाचे नाव';

  @override
  String get ljEnterOpenings => 'जागांची संख्या टाका.';

  @override
  String ljMaxOpenings(int n) {
    return 'जास्तीत जास्त $n जागा ठेवा.';
  }

  @override
  String get ljLowestPayToo => 'किमान पगारही टाका, किंवा दोन्ही रिकामे सोडा.';

  @override
  String get ljHighestBelowLowest => 'जास्तीत जास्त पगार किमान पगारापेक्षा कमी असू शकत नाही.';

  @override
  String get ljPickCity => 'यादीतून शहर निवडा.';

  @override
  String get ljListIntro => 'तुमच्या जवळची रोजची आणि महिन्याची कामे. एका टॅपमध्ये कॉल, WhatsApp करा किंवा आवड दाखवा.';

  @override
  String get ljSearchHint => 'ड्रायव्हर, स्वयंपाकी, डिलिव्हरी, सिक्युरिटी';

  @override
  String get ljClearSearch => 'शोध साफ करा';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्थानिक कामे',
      one: '$count स्थानिक काम',
      zero: '$count स्थानिक कामे',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'कोणतेही स्थानिक काम जुळत नाही';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" साठी काही नाही. छोटा शब्द वापरा किंवा फिल्टर कमी करा.';
  }

  @override
  String get ljTryFewerFilters => 'फिल्टर कमी करा किंवा दुसरे शहर निवडा.';

  @override
  String get ljReportJob => 'या कामाची तक्रार करा';

  @override
  String get ljReportThanks => 'धन्यवाद. आमची टीम तक्रार आलेली कामे तपासते आणि नियम मोडणारी काढून टाकते.';

  @override
  String get ljErrNotOpen => 'हे काम आता उपलब्ध नाही. खालील सारखी कामे पहा.';

  @override
  String get ljErrNoNumber => 'पोस्ट करणाऱ्याने नंबर शेअर केलेला नाही. \"मला आवड आहे\" वर टॅप करा, ते तुम्हाला कॉल करू शकतील.';

  @override
  String get ljErrAlreadyInterested => 'तुम्ही आधीच आवड दाखवली आहे. पोस्ट करणाऱ्याकडे तुमचा नंबर आहे.';

  @override
  String get ljErrForbidden => 'तुमचे खाते सध्या हे करू शकत नाही. हे चुकीचे वाटत असल्यास सपोर्टशी संपर्क करा.';

  @override
  String get ljFactPaid => 'पगार';

  @override
  String get ljFactShift => 'शिफ्ट';

  @override
  String get ljFactWorkers => 'कामगार';

  @override
  String get ljFactOpenings => 'रिक्त पदे';

  @override
  String get ljFactStarts => 'सुरुवात';

  @override
  String ljOwnerNote(String status) {
    return 'ही तुमची पोस्ट आहे ($status). कामगारांना ती अशी दिसते.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'स्टाफ प्रिव्ह्यू: $status. ही पोस्ट सार्वजनिक नाही.';
  }

  @override
  String get ljFilled => 'भरले. पोस्ट करणारे आता यासाठी कॉल घेत नाहीत.';

  @override
  String ljFilledOn(String date) {
    return '$date रोजी भरले. पोस्ट करणारे आता यासाठी कॉल घेत नाहीत.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'ही पोस्ट $status आहे. पोस्ट करणारे आता यासाठी कॉल घेत नाहीत.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago पोस्ट केले';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count व्ह्यूज', one: '$count व्ह्यू', zero: '$count व्ह्यूज');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'कामगाराबद्दल';

  @override
  String get ljAboutWork => 'कामाबद्दल';

  @override
  String get ljLocation => 'ठिकाण';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · नेमका पत्ता कॉलवर सांगितला जाईल';
  }

  @override
  String get ljPostedBy => 'पोस्ट करणारे';

  @override
  String get ljMobileVerified => 'मोबाइल पडताळलेला';

  @override
  String get ljMobileNotVerified => 'मोबाइल पडताळलेला नाही';

  @override
  String ljMemberSince(int year) {
    return '$year पासून सदस्य';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइव्ह पोस्ट',
      one: '$count लाइव्ह पोस्ट',
      zero: '$count लाइव्ह पोस्ट',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date पर्यंत खुले';
  }

  @override
  String ljStaySafe(String site) {
    return 'सुरक्षित राहा: दिवसा कामाच्या ठिकाणी भेटा. नोकरीसाठी कधीही फी, डिपॉझिट किंवा युनिफॉर्मचे पैसे देऊ नका. $site कधीही OTP मागत नाही.';
  }

  @override
  String get ljSimilarNear => 'तुमच्या जवळची सारखी कामे';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'डायलर उघडता आला नाही. नंबर आहे $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp उघडता आले नाही. नंबर आहे $phone';
  }

  @override
  String ljInterestSent(String name) {
    return '$name कडे आता तुमचा नंबर आहे. बहुतेक पोस्ट करणारे एका दिवसात कॉल करतात.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'नंबर लपवलेला आहे: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'पोस्ट करणाऱ्याचा नंबर: $phone';
  }

  @override
  String get ljChatPoster => 'पोस्ट करणाऱ्याशी चॅट करा';

  @override
  String get ljSent => 'पाठवले';

  @override
  String get ljInterested => 'आवड आहे';

  @override
  String get ljIAmInterested => 'मला आवड आहे';

  @override
  String ljInterestBody(String name) {
    return '$name ला तुमचे नाव आणि मोबाइल नंबर मिळेल आणि ते तुम्हाला कॉल करू शकतील.';
  }

  @override
  String get ljInterestLineLabel => 'पोस्ट करणाऱ्यासाठी एक ओळ (ऐच्छिक)';

  @override
  String get ljInterestLineHint => 'उदा. मला 2 वर्षांचा अनुभव आहे आणि मी जवळच राहतो. मी उद्यापासून सुरू करू शकतो.';

  @override
  String get ljNeverPay => 'नोकरीसाठी कधीही फी किंवा डिपॉझिट देऊ नका.';

  @override
  String get ljSend => 'पाठवा';

  @override
  String get ljSending => 'पाठवत आहे';

  @override
  String get ljPickReason => 'कारण निवडा.';

  @override
  String get ljTellWhatWrong => 'काय चुकीचे आहे ते सांगा.';

  @override
  String get ljReportAnonymous => 'तक्रार कोणी केली हे पोस्ट करणाऱ्याला सांगितले जात नाही.';

  @override
  String get ljWhatWrong => 'काय चुकीचे आहे?';

  @override
  String get ljAnythingElse => 'आणखी काही (ऐच्छिक)';

  @override
  String get ljSendReport => 'तक्रार पाठवा';

  @override
  String ljChooseLabel(String label) {
    return '$label निवडा';
  }

  @override
  String get ljYes => 'होय';

  @override
  String get ljNo => 'नाही';

  @override
  String get ljFrom => 'पासून';

  @override
  String get ljTo => 'पर्यंत';

  @override
  String get ljPickDate => 'तारीख निवडा';

  @override
  String ljEgYear(int year) {
    return 'उदा. $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label निवडा';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. बदला';
  }

  @override
  String get ljPick => 'निवडा';

  @override
  String get ljChange => 'बदला';

  @override
  String get ljNoPlaceMatch => 'काही जुळले नाही';

  @override
  String get ljKeepTyping => 'टाइप करत राहा, किंवा दुसरे स्पेलिंग वापरा.';

  @override
  String get ljCheckForm => 'कृपया फॉर्म तपासा';

  @override
  String get ljStepKind => 'काम';

  @override
  String get ljStepKindHead => 'कोणत्या प्रकारचे काम?';

  @override
  String get ljStepDetails => 'तपशील';

  @override
  String get ljStepDetailsHead => 'कामाचे वर्णन करा';

  @override
  String get ljStepPay => 'पगार आणि ठिकाण';

  @override
  String get ljStepPayHead => 'पगार आणि ठिकाण';

  @override
  String get ljStepReview => 'तपासा';

  @override
  String get ljStepReviewHead => 'तुमची पोस्ट तपासा';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'पायरी $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'पायरी $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'मोफत, सुमारे एक मिनिट लागतो';

  @override
  String get ljPostTitle => 'स्थानिक काम पोस्ट करा';

  @override
  String get ljEditTitle => 'तुमची पोस्ट संपादित करा';

  @override
  String get ljFieldsFailedLong => 'या प्रकारच्या कामाचे प्रश्न लोड करता आले नाहीत. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get ljFieldsLoading => 'या प्रकारच्या कामाचे प्रश्न लोड होत आहेत…';

  @override
  String get ljFieldsFailed => 'या प्रकारच्या कामाचे प्रश्न लोड करता आले नाहीत';

  @override
  String get ljCheckConnection => 'तुमचे कनेक्शन तपासा, मग पुन्हा प्रयत्न करा.';

  @override
  String get ljLimitHit => 'तुमच्या मोफत पोस्ट संपल्या आहेत';

  @override
  String get ljCheckPost => 'कृपया तुमची पोस्ट तपासा';

  @override
  String get ljGoMyPosts => 'माझ्या पोस्टवर जा';

  @override
  String get ljSaveChanges => 'बदल सेव्ह करा';

  @override
  String get ljSaveDraft => 'ड्राफ्ट म्हणून सेव्ह करा';

  @override
  String get ljPostJob => 'काम पोस्ट करा';

  @override
  String get ljContinue => 'सुरू ठेवा';

  @override
  String get ljPostingBecause => 'मी पोस्ट करत आहे कारण *';

  @override
  String get ljNeedWorker => 'मला कामगार हवा आहे';

  @override
  String get ljNeedWork => 'मला काम हवे आहे';

  @override
  String get ljKindRequired => 'कामाचा प्रकार *';

  @override
  String get ljJobTitleLabel => 'कामाचे शीर्षक *';

  @override
  String get ljTitleHintSeek => 'उदा. अनुभवी ड्रायव्हर, पूर्णवेळ कामाच्या शोधात';

  @override
  String get ljTitleHintHire => 'उदा. स्वतःची बाइक असलेला डिलिव्हरी पार्टनर';

  @override
  String get ljNameLabelSeek => 'तुमचे नाव *';

  @override
  String get ljNameLabelHire => 'तुमचे नाव किंवा दुकानाचे नाव *';

  @override
  String get ljNameHintSeek => 'उदा. रमेश पाटील';

  @override
  String get ljNameHintHire => 'उदा. श्री रिटेल मार्ट';

  @override
  String get ljTiming => 'वेळ';

  @override
  String get ljHowManySeek => 'किती कामगार (तुम्ही आणि तुमची टीम)?';

  @override
  String get ljHowManyHire => 'किती लोक?';

  @override
  String ljUpTo(int n) {
    return 'जास्तीत जास्त $n';
  }

  @override
  String get ljStartSeek => 'कधीपासून सुरू करू शकता (ऐच्छिक)';

  @override
  String get ljStartHire => 'काम कधी सुरू होईल (ऐच्छिक)';

  @override
  String get ljClearDate => 'तारीख साफ करा';

  @override
  String get ljUrgentSeek => 'तातडीचे: मी लगेच सुरू करू शकतो';

  @override
  String get ljUrgentHire => 'तातडीचे: मला आज किंवा उद्या कोणीतरी हवे आहे';

  @override
  String get ljDescriptionLabel => 'वर्णन *';

  @override
  String get ljDescHintSeek => 'तुमचा अनुभव, तुम्ही कोणत्या भागात काम करू शकता, तुम्ही कधी मोकळे आहात…';

  @override
  String get ljDescHintHire => 'काम काय आहे, वेळ, पगाराचा दिवस, तुम्ही काय देता (जेवण, राहणे)…';

  @override
  String ljAtLeastChars(int n) {
    return 'किमान $n अक्षरे.';
  }

  @override
  String get ljNoPhoneInDesc => 'फोन नंबर लिहू नका: लोक कॉल आणि WhatsApp बटणांद्वारे सुरक्षितपणे तुमच्याशी संपर्क करतात.';

  @override
  String get ljPayExpect => 'तुम्हाला अपेक्षित पगार';

  @override
  String get ljPay => 'पगार';

  @override
  String get ljUpToOptional => 'पर्यंत (ऐच्छिक)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"पगार चर्चेनुसार\" साठी दोन्ही रिकामे सोडा.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"पगार चर्चेनुसार\" साठी दोन्ही रिकामे सोडा, पण स्पष्ट पगार असलेल्या पोस्टना जास्त कॉल येतात.';
  }

  @override
  String get ljCity => 'शहर';

  @override
  String get ljTypeCity => 'तुमचे शहर टाइप करा';

  @override
  String get ljLocality => 'परिसर किंवा भाग';

  @override
  String get ljLocalityHint => 'ऐच्छिक, उदा. तुमचा परिसर';

  @override
  String get ljPrivacyNote =>
      'लोकांना फक्त परिसर दिसतो, तुमचा नेमका पत्ता कधीच नाही. साइन इन केलेली व्यक्ती कॉलवर टॅप करेपर्यंत तुमचा नंबर लपलेला राहतो.';

  @override
  String get ljRowPosting => 'पोस्टिंग';

  @override
  String get ljRowKind => 'कामाचा प्रकार';

  @override
  String get ljRowTitle => 'शीर्षक';

  @override
  String get ljRowName => 'नाव';

  @override
  String get ljRowEmployer => 'नियोक्ता';

  @override
  String get ljRowPlace => 'ठिकाण';

  @override
  String get ljRowDescription => 'वर्णन';

  @override
  String ljFreePosts(int count, int days) {
    return 'तुम्ही दर $days दिवसांत $count कामे मोफत पोस्ट करू शकता.';
  }

  @override
  String get ljAutoPublish => 'बहुतेक पोस्ट लगेच लाइव्ह होतात; काही आधी तपासल्या जातात.';

  @override
  String get ljTeamChecks => 'आमची टीम प्रत्येक पोस्ट आधी तपासते, साधारण 30 मिनिटांत.';

  @override
  String get ljAddMobileFirst => 'आधी तुमच्या खात्यात मोबाइल नंबर जोडा';

  @override
  String get ljAddMobileBody => 'कामगार तुम्हाला त्यावर कॉल करतात. तुम्ही आता फॉर्म भरून ड्राफ्ट सेव्ह करू शकता, नंबर जोडल्यावर तो पाठवा.';

  @override
  String get ljAddNumber => 'तुमचा नंबर जोडा';

  @override
  String get ljDoneDraft => 'ड्राफ्ट म्हणून सेव्ह केले';

  @override
  String get ljDoneChangesLive => 'तुमचे बदल लाइव्ह आहेत';

  @override
  String get ljDoneLive => 'तुमचे काम लाइव्ह आहे';

  @override
  String get ljDoneChangesReview => 'तुमचे बदल तपासणीत आहेत';

  @override
  String get ljDoneReview => 'काम तपासणीसाठी पाठवले';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" सेव्ह झाले. तयार झाल्यावर माझ्या पोस्टमधून पाठवा.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" लाइव्ह आहे. जवळचे लोक आता तुम्हाला कॉल किंवा WhatsApp करू शकतात.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" छोट्या तपासणीनंतर लाइव्ह होईल, साधारण 30 मिनिटांत.';
  }

  @override
  String get ljJustNow => 'आत्ताच';

  @override
  String get ljQuickCheck => 'आमच्या टीमकडून छोटी तपासणी';

  @override
  String get ljPassed => 'पास झाले';

  @override
  String get ljAfterSend => 'तुम्ही पाठवल्यानंतर';

  @override
  String get ljAbout30 => 'सुमारे 30 मिनिटे';

  @override
  String get ljLiveCanCall => 'लाइव्ह: लोक तुम्हाला कॉल करू शकतात';

  @override
  String get ljNow => 'आता';

  @override
  String get ljWeWillTell => 'आम्ही तुम्हाला कळवू';

  @override
  String get ljMyPosts => 'माझ्या पोस्ट';

  @override
  String get ljSeeInReview => 'तपासणीतील पोस्ट पहा';

  @override
  String get ljSeeYourPost => 'तुमची पोस्ट पहा';

  @override
  String get ljPreviewPost => 'तुमच्या पोस्टचा प्रिव्ह्यू पहा';

  @override
  String get ljPostAnother => 'आणखी एक काम पोस्ट करा';

  @override
  String get ljEmptyActive => 'सध्या लाइव्ह पोस्ट नाहीत.';

  @override
  String get ljEmptyPending => 'तपासणीसाठी काही थांबलेले नाही. आमची टीम तपासत असताना नवीन पोस्ट इथे दिसतात.';

  @override
  String get ljEmptyDraft => 'ड्राफ्ट नाहीत.';

  @override
  String get ljEmptyClosed => 'तुम्ही भरले म्हणून चिन्हांकित केलेल्या पोस्ट इथे दिसतील.';

  @override
  String get ljEmptyExpired => 'कालबाह्य पोस्ट नाहीत.';

  @override
  String get ljEmptyRejected => 'काहीही नाकारले गेले नाही.';

  @override
  String get ljEmptyRemoved => 'काहीही काढले गेले नाही.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पोस्ट · तुम्ही जवळपास भरती करत असलेले कामगार आणि स्टाफ',
      one: '$count पोस्ट · तुम्ही जवळपास भरती करत असलेले कामगार आणि स्टाफ',
      zero: '$count पोस्ट · तुम्ही जवळपास भरती करत असलेले कामगार आणि स्टाफ',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'तुम्ही जवळपास भरती करत असलेली रोजची कामे आणि स्टाफ';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पोस्ट तपासणीत',
      one: '$count पोस्ट तपासणीत',
      zero: 'तपासणीत एकही पोस्ट नाही',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'साधारण 30 मिनिटांत लाइव्ह होते. कामगार सुरक्षित राहावेत म्हणून आम्ही पगार आणि तपशील तपासतो.';

  @override
  String get ljMyLocalPosts => 'माझ्या स्थानिक पोस्ट';

  @override
  String get ljNothingHere => 'इथे काही नाही';

  @override
  String get ljNotPostedYet => 'तुम्ही अजून एकही काम पोस्ट केलेले नाही';

  @override
  String get ljPickAnotherTab => 'दुसरा टॅब निवडा.';

  @override
  String get ljPostFreePitch => 'स्थानिक काम मोफत पोस्ट करा. जवळचे लोक थेट तुम्हाला कॉल किंवा WhatsApp करतात.';

  @override
  String get ljShowAllPosts => 'सर्व पोस्ट दाखवा';

  @override
  String get ljActSubmit => 'तपासणीसाठी पाठवा';

  @override
  String get ljActSubmitDone => 'पाठवले. छोट्या तपासणीनंतर ते लाइव्ह होईल.';

  @override
  String get ljActRenew => 'मोफत रिन्यू करा';

  @override
  String get ljActRenewDone => 'रिन्यू केले.';

  @override
  String get ljActClose => 'भरले म्हणून चिन्हांकित करा';

  @override
  String get ljActCloseDone => 'बंद केले. कामगारांना ते भरले असल्याचे दिसते.';

  @override
  String get ljActDeleteDone => 'हटवले.';

  @override
  String get ljCloseQ => 'हे काम भरले म्हणून चिन्हांकित करायचे?';

  @override
  String get ljCloseBody =>
      'ते शोधात दिसणे बंद होईल आणि कामगारांना ते भरले असल्याचे दिसेल. तुमचा नंबर आता दाखवला जाणार नाही. पुन्हा कोणी हवे असल्यास नंतर रिन्यू करू शकता.';

  @override
  String get ljNotYet => 'अजून नाही';

  @override
  String get ljDeleteQ => 'ही पोस्ट हटवायची?';

  @override
  String get ljDeleteBody => 'ती कामगारांसाठी लगेच काढली जाईल आणि परत आणता येणार नाही. हटवलेली पोस्टही तुमच्या मोफत पोस्टमध्ये मोजली जाते.';

  @override
  String get ljKeepIt => 'ठेवा';

  @override
  String get ljDeletePost => 'पोस्ट हटवा';

  @override
  String get ljEditToFix => 'दुरुस्त करण्यासाठी पोस्ट संपादित करा.';

  @override
  String get ljNoCityYet => 'अजून शहर नाही';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago पोस्ट केले';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कॉल आणि WhatsApp',
      one: '$count कॉल किंवा WhatsApp',
      zero: '$count कॉल किंवा WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count इच्छुक';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count सेव्ह', one: '$count सेव्ह', zero: '$count सेव्ह');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'आज संपते';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिवसांत संपते', one: '$count दिवसात संपते', zero: 'आज संपते');
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आणखी $count दिवस लाइव्ह',
      one: 'आणखी $count दिवस लाइव्ह',
      zero: 'आज शेवटचा दिवस',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'आमच्या टीमने काढले.';

  @override
  String get ljFixAndSend => 'दुरुस्त करा आणि पुन्हा पाठवा.';

  @override
  String get ljTeamChecksPay => 'आमची टीम पगार आणि तपशील तपासते, साधारण 30 मिनिटांत.';

  @override
  String get ljEdit => 'संपादित करा';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इच्छुक लोक आणि त्यांचे नंबर पहा',
      one: '$count इच्छुक व्यक्ती आणि त्यांचा नंबर पहा',
      zero: 'अजून कोणी इच्छुक नाही',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link उघडता आले नाही';
  }

  @override
  String get ljInterestedPeople => 'इच्छुक लोक';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोक · आतापर्यंत $contacts',
      one: '$count व्यक्ती · आतापर्यंत $contacts',
      zero: '$count लोक · आतापर्यंत $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'त्यांनी \"मला आवड आहे\" वर टॅप करून त्यांचा नंबर शेअर केला. त्यांना फक्त या कामाबद्दलच कॉल करा.';

  @override
  String get ljNoNumber => 'नंबर नाही';

  @override
  String get ljCall => 'कॉल';

  @override
  String get ljNobodyYet => 'अजून कोणी नाही';

  @override
  String get ljNobodyActive =>
      'कोणी \"मला आवड आहे\" वर टॅप केल्यावर त्यांचे नाव आणि नंबर इथे दिसेल. जास्त लोकांपर्यंत पोहोचण्यासाठी तुमची पोस्ट WhatsApp वर शेअर करा.';

  @override
  String get ljNobodyNotLive => 'पोस्ट लाइव्ह झाल्यावर लोक आवड दाखवू शकतात.';

  @override
  String get chatToday => 'आज';

  @override
  String get chatYesterday => 'काल';

  @override
  String get chatUpdate => 'अपडेट';

  @override
  String get chatNoMessages => 'अजून संदेश नाहीत';

  @override
  String get chatMessageDeleted => 'हा संदेश हटवला गेला';

  @override
  String get chatOffer => 'ऑफर';

  @override
  String get chatPhoto => 'फोटो';

  @override
  String get chatFile => 'फाइल';

  @override
  String chatPreviewMine(String text) {
    return 'तुम्ही: $text';
  }

  @override
  String get chatMute8h => '8 तासांसाठी म्यूट करा';

  @override
  String get chatMuteWeek => 'एका आठवड्यासाठी म्यूट करा';

  @override
  String get chatMuteForever => 'मी पुन्हा सुरू करेपर्यंत म्यूट करा';

  @override
  String get chatFilesOpenFailed => 'तुमच्या फाइल्स उघडता आल्या नाहीत. पुन्हा प्रयत्न करा.';

  @override
  String chatFileTypes(String types) {
    return 'तुम्ही $types फाइल्स पाठवू शकता.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'फाइल जास्तीत जास्त $mb MB असू शकते.';
  }

  @override
  String get chatFileEmpty => 'फाइल रिकामी आहे.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount स्वीकारायचे?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name ला लगेच कळवले जाईल. सुरक्षित ठिकाणी भेटा आणि पैसे देण्यापूर्वी किंवा वस्तू देण्यापूर्वी सर्व तपासा.';
  }

  @override
  String get chatAcceptOffer => 'ऑफर स्वीकारा';

  @override
  String get chatDeclineQ => 'ही ऑफर नाकारायची?';

  @override
  String chatDeclineBody(String name) {
    return 'ऑफर शिल्लक असेपर्यंत $name नवीन ऑफर पाठवू शकतात.';
  }

  @override
  String get chatDecline => 'नाकारा';

  @override
  String get chatWithdrawQ => 'तुमची ऑफर मागे घ्यायची?';

  @override
  String get chatWithdrawBody => 'ऑफर शिल्लक असेपर्यंत तुम्ही नंतर नवीन ऑफर देऊ शकता.';

  @override
  String get chatWithdraw => 'मागे घ्या';

  @override
  String get chatUnmute => 'अनम्यूट करा';

  @override
  String get chatArchive => 'चॅट आर्काइव्ह करा';

  @override
  String get chatUnarchive => 'इनबॉक्समध्ये परत हलवा';

  @override
  String chatReportWho(String name) {
    return '$name ची तक्रार करा';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name ला अनब्लॉक करा';
  }

  @override
  String chatBlockWho(String name) {
    return '$name ला ब्लॉक करा';
  }

  @override
  String get chatReportThanks => 'धन्यवाद. आमची टीम तक्रार आलेले चॅट वाचते आणि नियम मोडणाऱ्यांना ब्लॉक करते.';

  @override
  String chatBlockQ(String name) {
    return '$name ला ब्लॉक करायचे?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name तुम्हाला कोणत्याही चॅटमध्ये संदेश किंवा ऑफर पाठवू शकणार नाहीत. त्यांना कळवले जात नाही. तुम्ही नंतर इथून अनब्लॉक करू शकता.';
  }

  @override
  String get chatBlock => 'ब्लॉक करा';

  @override
  String get chatLoadingChat => 'चॅट लोड होत आहे';

  @override
  String get chatUnavailable => 'हे चॅट उपलब्ध नाही';

  @override
  String get chatUnavailableBody => 'ते काढले गेले असेल, किंवा ते तुमचे नाही.';

  @override
  String get chatPhoneVerified => 'फोन पडताळलेला';

  @override
  String chatMemberSince(int year) {
    return '$year पासून सदस्य';
  }

  @override
  String get chatMuted => 'म्यूट केले';

  @override
  String get chatArchived => 'आर्काइव्ह केले';

  @override
  String get chatOptions => 'चॅट पर्याय';

  @override
  String get chatDismiss => 'बंद करा';

  @override
  String get chatBackToChats => 'चॅटवर परत';

  @override
  String get chatShowOlder => 'जुने संदेश दाखवा';

  @override
  String get chatSafetyTip => 'सुरक्षित राहा: सार्वजनिक ठिकाणी भेटा, आधी वस्तू तपासा, आणि कधीही OTP शेअर करू नका किंवा आगाऊ टोकन रक्कम देऊ नका.';

  @override
  String chatSayHi(String name) {
    return '$name ला नमस्कार करा. किंमत, स्थिती किंवा भेटायची चांगली वेळ विचारा.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'हे $type $status आहे. तुम्ही अजूनही चॅट करू शकता; ऑफर बंद आहेत.';
  }

  @override
  String get chatQuickReplies => 'झटपट उत्तरे';

  @override
  String get chatCaptionHint => 'खाली कॅप्शन जोडा, किंवा तसेच पाठवा.';

  @override
  String get chatRemoveAttachment => 'अटॅचमेंट काढा';

  @override
  String get chatAttach => 'फोटो किंवा फाइल जोडा';

  @override
  String get chatAddCaption => 'कॅप्शन जोडा';

  @override
  String get chatTypeMessage => 'संदेश टाइप करा';

  @override
  String get chatSend => 'पाठवा';

  @override
  String chatYouBlocked(String name) {
    return 'तुम्ही $name ला ब्लॉक केले आहे. पुन्हा संदेश आणि ऑफर पाठवण्यासाठी अनब्लॉक करा.';
  }

  @override
  String chatLocked(String name) {
    return 'तुम्ही सध्या या चॅटमध्ये संदेश पाठवू शकत नाही. $name यांनी तुम्हाला ब्लॉक केले असेल किंवा खाते बंद केले असेल, किंवा तुमचे मेसेजिंग थांबवले असेल. हे चुकीचे वाटत असल्यास सपोर्टशी संपर्क करा.';
  }

  @override
  String get chatUnblock => 'अनब्लॉक करा';

  @override
  String get chatMakeOfferShort => 'ऑफर द्या';

  @override
  String get chatPriceAgreed => 'किंमत ठरली';

  @override
  String get chatLoginTitle => 'तुमचे चॅट पाहण्यासाठी लॉग इन करा';

  @override
  String get chatLoginBody => 'तुमचा नंबर शेअर न करता विक्रेते, खरेदीदार आणि पोस्ट करणाऱ्यांशी चॅट करा.';

  @override
  String get chatLoginOrSignUp => 'लॉग इन किंवा साइन अप करा';

  @override
  String get chatLoadingChats => 'चॅट लोड होत आहेत';

  @override
  String get chatNoMatches => 'काही जुळले नाही';

  @override
  String get chatNoChats => 'इथे चॅट नाहीत';

  @override
  String get chatNoMatchesBody => 'तुमच्या शोधाशी कोणतेही चॅट जुळत नाही. नाव किंवा जाहिरातीचे शीर्षक वापरून पहा.';

  @override
  String get chatNoChatsBody => 'सुरू करण्यासाठी कोणत्याही जाहिरातीवर किंवा स्थानिक कामावर \"चॅट\" टॅप करा. तुमचा नंबर खाजगी राहतो.';

  @override
  String chatNothingUnder(String filter) {
    return 'सध्या $filter मध्ये काही नाही.';
  }

  @override
  String get chatBrowseAds => 'जाहिराती पहा';

  @override
  String get chatSearchHint => 'नाव किंवा जाहिरातीने शोधा';

  @override
  String get chatFilterShow => 'दाखवा';

  @override
  String get chatFilterAbout => 'विषय';

  @override
  String get chatEverything => 'सर्व';

  @override
  String chatUnreadCount(String count) {
    return '$count न वाचलेले';
  }

  @override
  String get chatBlocked => 'ब्लॉक केले';

  @override
  String get chatOfferWaiting => 'एक ऑफर थांबली आहे';

  @override
  String get chatSignInEnded => 'तुमचे साइन इन संपले आहे. चॅट सुरू ठेवण्यासाठी पुन्हा लॉग इन करा.';

  @override
  String get chatNoLongerAvailable => 'हे आता उपलब्ध नाही. नवीनतम पाहण्यासाठी खाली ओढा.';

  @override
  String chatRiskWarning(String flags) {
    return 'सावध राहा: या संदेशात $flags आहे. चॅट इथेच ठेवा, कधीही आगाऊ पैसे देऊ नका आणि OTP शेअर करू नका.';
  }

  @override
  String get chatAnd => ' आणि ';

  @override
  String get chatNotSent => 'पाठवले नाही · पुन्हा प्रयत्नासाठी टॅप करा';

  @override
  String get chatEdited => 'संपादित · ';

  @override
  String get chatSending => 'पाठवत आहे';

  @override
  String get chatRead => 'वाचले';

  @override
  String get chatSent => 'पाठवले';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'तुमची ऑफर: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name कडून ऑफर: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'तुमच्याकडून काउंटर ऑफर';

  @override
  String chatCounterFrom(String name) {
    return '$name कडून काउंटर ऑफर';
  }

  @override
  String get chatOfferFromYou => 'तुमच्याकडून ऑफर';

  @override
  String chatOfferFrom(String name) {
    return '$name कडून ऑफर';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time पर्यंत खुले';
  }

  @override
  String chatPhotoSem(String name) {
    return 'फोटो $name';
  }

  @override
  String get chatSavePhoto => 'फोटो सेव्ह करा';

  @override
  String get chatPhotoFailed => 'फोटो लोड करता आला नाही';

  @override
  String chatSavedFile(String name) {
    return '$name सेव्ह केले';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name डाउनलोड करा, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min ते $max दरम्यान.';
  }

  @override
  String get chatEnterAmount => 'रक्कम टाका.';

  @override
  String get chatCounterTitle => 'काउंटर ऑफर पाठवा';

  @override
  String get chatMakeOfferTitle => 'ऑफर द्या';

  @override
  String chatTheyOffered(String amount) {
    return 'त्यांनी $amount ची ऑफर दिली. तुम्ही किती स्वीकाराल?';
  }

  @override
  String get chatOfferIntro => 'विक्रेता ती स्वीकारू, नाकारू किंवा काउंटर करू शकतो.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'तुमची ऑफर ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'या चॅटमध्ये $count ऑफर शिल्लक आहेत.',
      one: 'या चॅटमधील ही तुमची शेवटची ऑफर आहे.',
      zero: 'या चॅटमध्ये एकही ऑफर शिल्लक नाही.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'काउंटर ऑफर पाठवा';

  @override
  String get chatSendOffer => 'ऑफर पाठवा';

  @override
  String get chatPickReason => 'कारण निवडा.';

  @override
  String get chatTellWrong => 'काय चुकीचे आहे ते सांगा.';

  @override
  String get chatReportTitle => 'या चॅटची तक्रार करा';

  @override
  String chatReportIntro(String name) {
    return 'तक्रार कोणी केली हे $name ला सांगितले जात नाही. आमची टीम तक्रार आलेले चॅट वाचते.';
  }

  @override
  String get chatWhatWrong => 'काय चुकीचे आहे?';

  @override
  String get chatAnythingElse => 'आणखी काही (ऐच्छिक)';

  @override
  String get chatSendReport => 'तक्रार पाठवा';

  @override
  String get authShowPassword => 'पासवर्ड दाखवा';

  @override
  String get authHidePassword => 'पासवर्ड लपवा';

  @override
  String get authCheckMessages => 'तुमचे संदेश तपासा';

  @override
  String get authResetOnWay => 'खाते जुळत असल्यास, रीसेट लिंक पाठवली जात आहे.';

  @override
  String get authOpenResetLink => 'नवीन पासवर्ड सेट करण्यासाठी लिंक उघडा, मग इथे लॉग इन करा.';

  @override
  String get authBackToLogin => 'लॉग इनवर परत';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds सेकंदांत पुन्हा पाठवा';
  }

  @override
  String get authSendAgain => 'पुन्हा पाठवा';

  @override
  String get authForgotTitle => 'पासवर्ड विसरलात?';

  @override
  String get authForgotBody => 'तुमचा ईमेल किंवा मोबाइल टाका, आम्ही तुम्हाला रीसेट लिंक पाठवू.';

  @override
  String get authForgotBodyEmail => 'तुमचा ईमेल टाका, आम्ही तुम्हाला रीसेट लिंक पाठवू.';

  @override
  String get authIdentifierLabel => 'ईमेल किंवा मोबाइल नंबर';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com किंवा $phone';
  }

  @override
  String get authSendResetLink => 'रीसेट लिंक पाठवा';

  @override
  String get authRestored => 'पुन्हा स्वागत आहे. तुमचे खाते पुन्हा सक्रिय आहे. हटवणे रद्द झाले.';

  @override
  String get authWelcomeBack => 'पुन्हा स्वागत आहे';

  @override
  String get authLoginPitch => 'नोकरीसाठी अर्ज करण्यासाठी, स्टाफ भरतीसाठी, खरेदीदारांशी चॅटसाठी आणि मोफत जाहिराती पोस्ट करण्यासाठी लॉग इन करा.';

  @override
  String get authSignInToContinue => 'पुढे जाण्यासाठी साइन इन करा';

  @override
  String get authForgotLink => 'पासवर्ड विसरलात?';

  @override
  String get authLoggingIn => 'लॉग इन होत आहे';

  @override
  String get authLoginWithOtp => 'त्याऐवजी OTP ने लॉग इन करा';

  @override
  String get authNewHere => 'इथे नवीन आहात?';

  @override
  String get authCreateFreeAccount => 'मोफत खाते तयार करा';

  @override
  String get authCodeTitle => 'कोडने लॉग इन करा';

  @override
  String authCodeBodyEmail(int digits) {
    return 'आम्ही तुमच्या ईमेलवर $digits-अंकी कोड पाठवू. पासवर्डची गरज नाही.';
  }

  @override
  String authCodeBody(int digits) {
    return 'आम्ही तुमच्या ईमेल किंवा मोबाइल नंबरवर $digits-अंकी कोड पाठवू. पासवर्डची गरज नाही.';
  }

  @override
  String get authSendCode => 'कोड पाठवा';

  @override
  String get authLoginWithPassword => 'त्याऐवजी पासवर्डने लॉग इन करा';

  @override
  String get authEnterCode => 'कोड टाका';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'आम्ही $to वर $digits-अंकी कोड पाठवला आहे.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'आम्ही तुम्हाला $digits-अंकी कोड पाठवला आहे.';
  }

  @override
  String get authCode => 'कोड';

  @override
  String get authVerifyLogin => 'पडताळा आणि लॉग इन करा';

  @override
  String get authChecking => 'तपासत आहे';

  @override
  String authResendIn(int seconds) {
    return '$seconds सेकंदांत पुन्हा पाठवा';
  }

  @override
  String get authResendCode => 'कोड पुन्हा पाठवा';

  @override
  String get authUseDifferent => 'दुसरा ईमेल किंवा नंबर वापरा';

  @override
  String get authPhoneVerified => 'मोबाइल नंबर पडताळला';

  @override
  String get authEmailVerified => 'ईमेल पडताळला';

  @override
  String get authVerifyContinue => 'पडताळा आणि पुढे जा';

  @override
  String get authSendNewCode => 'नवीन कोड पाठवा';

  @override
  String get authDoLater => 'हे नंतर करा';

  @override
  String get authSignupPaused => 'साइन अप सध्या बंद आहेत';

  @override
  String get authSignupPausedBody => 'सध्या नवीन खाती तयार करता येत नाहीत. कृपया नंतर पुन्हा प्रयत्न करा.';

  @override
  String get authSignupTitle => 'तुमचे मोफत खाते तयार करा';

  @override
  String get authSignupBody => 'तुम्हाला आधी काय करायचे आहे? बाकी सर्व तुम्ही याच खात्याने करू शकता.';

  @override
  String get authHaveAccount => 'आधीच खाते आहे?';

  @override
  String get authFewDetails => 'थोडी माहिती';

  @override
  String authSigningUpAs(String type) {
    return '$type म्हणून साइन अप करत आहात.';
  }

  @override
  String get authYourName => 'तुमचे नाव';

  @override
  String get authMobileNumber => 'मोबाइल नंबर';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authCreatingAccount => 'खाते तयार होत आहे';

  @override
  String authStepOf(int step, int total) {
    return 'पायरी $step / $total';
  }

  @override
  String get onbSkip => 'वगळा';

  @override
  String get onbGoHome => 'माझ्या मुख्यपृष्ठावर जा';

  @override
  String get onbNext => 'पुढील';

  @override
  String get onbGetStarted => 'सुरू करा';

  @override
  String get onbJobsTitle => 'तुमच्या जवळच्या नोकऱ्या, आजच';

  @override
  String get onbJobsBody => 'तुमच्या शहरातील पूर्णवेळ आणि अर्धवेळ नोकऱ्या. एका टॅपमध्ये अर्ज करा आणि मालकाशी चॅट करा.';

  @override
  String get onbLocalTitle => 'रोजचे काम, घराजवळ';

  @override
  String get onbLocalBody => 'स्वयंपाकी, ड्रायव्हर, इलेक्ट्रिशियन, मदतनीस: काही मिनिटांत स्थानिक काम किंवा कामगार शोधा.';

  @override
  String get onbSellTitle => 'जवळपास खरेदी आणि विक्री करा';

  @override
  String get onbSellBody => 'तुम्हाला नको असलेले विका आणि तुमच्या भागातील लोकांकडून चांगले सौदे मिळवा.';

  @override
  String get onbSafeTitle => 'सुरक्षित, आणि मजेदारही';

  @override
  String get onbSafeBody => 'पडताळलेला बॅज पहा, ॲपमध्येच चॅट करा, आणि प्रीमियमसाठी कॉइन मिळवण्यासाठी गेम खेळा.';

  @override
  String get onbWhereTitle => 'तुम्ही कुठे आहात?';

  @override
  String get onbWhereBody => 'आम्ही तुमच्या जवळच्या जाहिराती आणि नोकऱ्या आधी दाखवतो. तुम्ही हे कधीही बदलू शकता.';

  @override
  String get onbSearchCity => 'तुमचे शहर शोधा';

  @override
  String onbNoCity(String query) {
    return '\"$query\" शी कोणतेही शहर जुळत नाही.';
  }

  @override
  String get accMobileSaved => 'मोबाइल नंबर सेव्ह झाला';

  @override
  String get accEmailSaved => 'ईमेल सेव्ह झाला';

  @override
  String get accContactIntro => 'खरेदीदार, मालक आणि कामगार तुमच्या नंबरवर संपर्क करतात. तुम्ही दोन्हीपैकी कशानेही लॉग इन करू शकता.';

  @override
  String get accMobileSavedBody => 'तो पडताळला आहे आणि आता तुमच्या खात्यावर आहे.';

  @override
  String get accEmailSavedBody => 'तो पडताळला आहे आणि आता तुमच्या खात्यावर आहे. पुढच्या वेळी त्याने लॉग इन करा.';

  @override
  String get accMobileNumber => 'मोबाइल नंबर';

  @override
  String get accEmail => 'ईमेल';

  @override
  String get accNotAddedYet => 'अजून जोडलेला नाही';

  @override
  String accContactVerified(String value) {
    return '$value · पडताळलेला';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · पडताळलेला नाही';
  }

  @override
  String get accChange => 'बदला';

  @override
  String get accAddNumber => 'नंबर जोडा';

  @override
  String get accAddEmail => 'ईमेल जोडा';

  @override
  String get accNewMobileNumber => 'नवीन मोबाइल नंबर';

  @override
  String get accNewEmail => 'नवीन ईमेल';

  @override
  String accCodeNoteNumber(int n) {
    return 'आम्ही त्यावर $n-अंकी कोड पाठवतो. तुम्ही कोड टाकेपर्यंत तुमचा सध्याचा नंबर तसाच राहतो.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'आम्ही त्यावर $n-अंकी कोड पाठवतो. तुम्ही कोड टाकेपर्यंत तुमचा सध्याचा ईमेल तसाच राहतो.';
  }

  @override
  String get accSendCode => 'कोड पाठवा';

  @override
  String get accSending => 'पाठवत आहे';

  @override
  String get accCheckNewNumber => 'तुमचा नवीन नंबर तपासा';

  @override
  String get accCheckNewEmail => 'तुमचा नवीन ईमेल तपासा';

  @override
  String accCodeSentTo(int n, String target) {
    return 'आम्ही $target वर $n-अंकी कोड पाठवला आहे.';
  }

  @override
  String get accCode => 'कोड';

  @override
  String get accVerifyAndSave => 'पडताळा आणि सेव्ह करा';

  @override
  String get accChecking => 'तपासत आहे';

  @override
  String get accUseDifferentNumber => 'दुसरा नंबर वापरा';

  @override
  String get accUseDifferentEmail => 'दुसरा ईमेल वापरा';

  @override
  String accResendIn(int seconds) {
    return '$seconds सेकंदांत पुन्हा पाठवा';
  }

  @override
  String get accSendNewCode => 'नवीन कोड पाठवा';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'खात्री करण्यासाठी $word टाइप करा.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'खात्री करण्यासाठी $word टाइप करा';
  }

  @override
  String get accDeleteForGoodQ => 'तुमचे खाते कायमचे हटवायचे?';

  @override
  String get accDeleteForGood => 'तुमचे खाते कायमचे हटवा';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिवसांच्या आत', one: '$days दिवसाच्या आत', zero: 'आजच');
    return 'तुम्ही प्रत्येक डिव्हाइसवरून लॉग आउट व्हाल. रद्द करण्यासाठी $_temp0 लॉग इन करा. त्यानंतर हे परत करता येणार नाही.';
  }

  @override
  String get accDeleteMyAccount => 'माझे खाते हटवा';

  @override
  String get accDeleteScheduled => 'तुमचे खाते हटवण्यासाठी नियोजित आहे';

  @override
  String accDeleteScheduledBody(String when) {
    return 'तुम्ही सगळीकडून लॉग आउट झाला आहात आणि तुमचे प्रोफाइल व पोस्ट लपवल्या आहेत. विचार बदलला? $when आधी लॉग इन करा, हटवणे रद्द होईल.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'रद्द करण्याची मुदत संपण्याच्या';

  @override
  String get accGoToHomePage => 'मुख्यपृष्ठावर जा';

  @override
  String get accDeleteReadWhat => 'काय हटवले जाते आणि काय ठेवले जाते ते वाचा';

  @override
  String get accDeleteBullet1 =>
      'तुमचे प्रोफाइल, जाहिराती आणि स्थानिक कामाच्या पोस्ट लगेच लपवल्या जातात, आणि तुम्ही प्रत्येक डिव्हाइसवरून लॉग आउट होता.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिवसांच्या आत', one: '$days दिवसाच्या आत', zero: 'आजच');
    return 'रद्द करण्यासाठी $_temp0 लॉग इन करा. त्यानंतर हे परत करता येणार नाही.';
  }

  @override
  String get accDeleteBullet3 => 'पेड प्लॅनचे पैसे परत केले जात नाहीत.';

  @override
  String get accYourPassword => 'तुमचा पासवर्ड';

  @override
  String get accPasswordAgainEmpty => 'नवीन पासवर्ड पुन्हा टाइप करा.';

  @override
  String get accPasswordMismatch => 'पासवर्ड जुळत नाहीत.';

  @override
  String get accCurrentPasswordEmpty => 'तुमचा सध्याचा पासवर्ड टाका.';

  @override
  String get accCurrentPasswordWrong => 'हा तुमचा सध्याचा पासवर्ड नाही.';

  @override
  String get accSetPassword => 'पासवर्ड सेट करा';

  @override
  String get accChangePassword => 'पासवर्ड बदला';

  @override
  String accPasswordLastChanged(String ago) {
    return 'शेवटचा बदल $ago.';
  }

  @override
  String get accPasswordIntroChange => 'इतर कुठेही न वापरलेला पासवर्ड वापरा. इतर डिव्हाइस लॉग आउट होतील.';

  @override
  String get accPasswordIntroSet => 'तुमचा ईमेल किंवा नंबर आणि हा पासवर्ड वापरून लॉग इन करा.';

  @override
  String get accCurrentPassword => 'सध्याचा पासवर्ड';

  @override
  String get accNewPassword => 'नवीन पासवर्ड';

  @override
  String get accPasswordMustDiffer => 'तुमचा नवीन पासवर्ड सध्याच्या पासवर्डपेक्षा वेगळा असावा.';

  @override
  String get accTypeItAgain => 'पुन्हा टाइप करा';

  @override
  String get accForgotCurrentPassword => 'सध्याचा पासवर्ड विसरलात?';

  @override
  String get accUpdatePassword => 'पासवर्ड अपडेट करा';

  @override
  String get accSetPasswordButton => 'पासवर्ड सेट करा';

  @override
  String get accStrongPasswordHas => 'मजबूत पासवर्डमध्ये असते';

  @override
  String accRuleMinChars(int min) {
    return 'किमान $min अक्षरे';
  }

  @override
  String get accRuleNumber => 'एक अंक';

  @override
  String get accRuleSymbol => 'एक चिन्ह, जसे ! किंवा -';

  @override
  String get accPasswordTip => 'एका अंकासह तीन वेगवेगळे शब्द, जसे mango-river-42, मजबूत आणि लक्षात ठेवायला सोपे असतात.';

  @override
  String get accPasswordChanged => 'पासवर्ड बदलला';

  @override
  String get accPasswordChangedBody => 'पुढच्या वेळी लॉग इन करताना तुमचा नवीन पासवर्ड वापरा.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इतर डिव्हाइसवरून',
      one: '$count इतर डिव्हाइसवरून',
      zero: 'इतर कोणत्याही डिव्हाइसवरून नाही',
    );
    return 'आम्ही तुम्हाला $_temp0 लॉग आउट केले.';
  }

  @override
  String get accSeeWhereLoggedIn => 'तुम्ही कुठे लॉग इन आहात ते पहा';

  @override
  String accRuleDone(String label) {
    return '$label: झाले';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: अजून नाही';
  }

  @override
  String get accPrivacyHelpShowPhone => 'बंद: खरेदीदार फक्त चॅटद्वारे संपर्क करतात';

  @override
  String get accPrivacyHelpShowOnline => 'इतरांना चॅटमध्ये \"ऑनलाइन\" दिसते';

  @override
  String get accPrivacyHelpPersonalisedAds => 'संबंधित जाहिराती दाखवण्यासाठी माझी ॲक्टिव्हिटी वापरा';

  @override
  String get accPrivacyHelpSearchable => 'तुमचा रेझ्युमे मालकांच्या शोधात दिसतो';

  @override
  String get accPrivacyHelpWhatsapp => 'कोड आणि अपडेट WhatsApp वर, फक्त हे चालू केल्यानंतर';

  @override
  String accSavedAnnounce(String what) {
    return '$what. सेव्ह केले.';
  }

  @override
  String get accNotifIntro => 'तुम्हाला कशाबद्दल आणि कुठे कळवायचे ते निवडा. बदल लगेच सेव्ह होतात.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$channel द्वारे $topic';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$channel द्वारे $topic चालू';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$channel द्वारे $topic बंद';
  }

  @override
  String get accSafetyMessagesAlways => 'तुमच्या खात्याच्या सुरक्षेबद्दलचे संदेश, जसे लॉग इन कोड, नेहमी पाठवले जातात.';

  @override
  String get accPrivacyIntro => 'इतरांना काय दिसेल ते ठरवा. बदल लगेच सेव्ह होतात.';

  @override
  String accOptionOn(String option) {
    return '$option चालू';
  }

  @override
  String accOptionOff(String option) {
    return '$option बंद';
  }

  @override
  String get accLabelHeadline => 'हेडलाइन';

  @override
  String get accLabelBio => 'तुमच्याबद्दल काही ओळी';

  @override
  String get accPhotosOpenFailed => 'तुमचे फोटो उघडता आले नाहीत. पुन्हा प्रयत्न करा.';

  @override
  String accPhotoType(String types) {
    return '$types फोटो वापरा.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'फोटो जास्तीत जास्त $mb MB असू शकतो.';
  }

  @override
  String get accFileEmpty => 'फाइल रिकामी आहे.';

  @override
  String get accPhotoSaved => 'फोटो सेव्ह झाला';

  @override
  String get accAddPhoto => 'फोटो जोडा';

  @override
  String get accChangePhoto => 'फोटो बदला';

  @override
  String get accNoMobile => 'मोबाइल नंबर नाही';

  @override
  String get accMobileVerified => 'मोबाइल पडताळलेला';

  @override
  String get accMobileNotVerified => 'मोबाइल पडताळलेला नाही';

  @override
  String get accEmailVerified => 'ईमेल पडताळलेला';

  @override
  String get accEmailNotVerified => 'ईमेल पडताळलेला नाही';

  @override
  String get accProfileUpdated => 'प्रोफाइल अपडेट झाले';

  @override
  String get accPersonalDetails => 'वैयक्तिक तपशील';

  @override
  String get accFullName => 'पूर्ण नाव';

  @override
  String get accCity => 'शहर';

  @override
  String get accTypeYourCity => 'तुमचे शहर टाइप करा';

  @override
  String get accHeadline => 'हेडलाइन';

  @override
  String get accHeadlineHint => 'उदा. ड्रायव्हर, 5 वर्षे · जुने फोन विकतो';

  @override
  String get accHeadlineHelp => 'तुम्ही काय करता, एका ओळीत. तुम्ही ज्यांच्याशी चॅट करता त्यांना दिसते.';

  @override
  String get accAbout => 'तुमच्याबद्दल';

  @override
  String get accAboutHint => 'तुमच्याबद्दल काही ओळी';

  @override
  String get accUnsavedChanges => 'सेव्ह न केलेले बदल';

  @override
  String get accAllChangesSaved => 'सर्व बदल सेव्ह झाले';

  @override
  String get accSaveChanges => 'बदल सेव्ह करा';

  @override
  String get accSaving => 'सेव्ह होत आहे';

  @override
  String get accAddMobileHint => 'खरेदीदार, मालक आणि कामगार तुम्हाला कॉल करू शकतील म्हणून नंबर जोडा';

  @override
  String get accAddEmailHint => 'त्याने लॉग इन करण्यासाठी आणि अपडेट्स मिळवण्यासाठी ईमेल जोडा';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system वर $browser';
  }

  @override
  String get accLogOut => 'लॉग आउट';

  @override
  String get accLoggedOutHere => 'या डिव्हाइसवरून लॉग आउट झाले';

  @override
  String get accLogOutThisDeviceQ => 'या डिव्हाइसवरून लॉग आउट करायचे?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device वरून लॉग आउट करायचे?';
  }

  @override
  String get accLogOutOneBody => 'ते वापरणाऱ्या कोणालाही पुन्हा लॉग इन करावे लागेल.';

  @override
  String get accDeviceLoggedOut => 'ते डिव्हाइस लॉग आउट झाले.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इतर डिव्हाइसवरून लॉग आउट करायचे?',
      one: '$count इतर डिव्हाइसवरून लॉग आउट करायचे?',
      zero: 'इतर कोणतेही डिव्हाइस नाही',
    );
    return '$_temp0';
  }

  @override
  String get accLogOutOthersBody => 'ते वापरणाऱ्या कोणालाही पुन्हा लॉग इन करावे लागेल. तुम्ही इथे लॉग इन राहाल.';

  @override
  String get accLoggedOutOthersDone => 'इतर प्रत्येक डिव्हाइसवरून लॉग आउट झाले.';

  @override
  String get accLogOutEverywhereQ => 'सगळीकडून लॉग आउट करायचे?';

  @override
  String get accLogOutEverywhereBody => 'प्रत्येक डिव्हाइसवर, यावरही, पुन्हा लॉग इन करावे लागेल.';

  @override
  String get accLoggedOutEverywhere => 'सगळीकडून लॉग आउट झाले';

  @override
  String get accSessionsIntro => 'एखादे डिव्हाइस ओळखीचे नाही? ते लॉग आउट करा आणि तुमचा पासवर्ड बदला.';

  @override
  String get accLogOutAllOthers => 'इतर सर्व डिव्हाइस लॉग आउट करा';

  @override
  String get accLogOutEverywhere => 'सगळीकडून लॉग आउट करा';

  @override
  String get accActiveNow => 'आता सक्रिय';

  @override
  String accLastUsed(String ago) {
    return 'शेवटचा वापर $ago';
  }

  @override
  String get accThisDevice => 'हे डिव्हाइस';

  @override
  String accLogOutDevice(String device) {
    return '$device लॉग आउट करा';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins कॉइन';
  }

  @override
  String get accEarningPaused => 'तुमच्या खात्यावर कमाई थांबवली आहे.';

  @override
  String get accCheckinDuplicate => 'आज आधीच चेक इन केले.';

  @override
  String get accCheckinNothing => 'सध्या चेक इनसाठी काही मिळत नाही.';

  @override
  String get accEarnCheckin => 'रोज चेक इन करा. सलग दिवस राखल्यास बोनस मिळतो.';

  @override
  String get accEarnGamePlay => 'लॉग इन असताना कोणताही गेम पूर्ण करा.';

  @override
  String get accEarnGameWin => 'गेममध्ये नवीन लेव्हल गाठा, किंवा रोजचा गेम खेळा.';

  @override
  String get accEarnGameBadge => 'गेम बॅज मिळवा. प्रत्येक बॅजसाठी एकदाच कॉइन मिळतात.';

  @override
  String get accEarnInvite => 'तुमचा मित्र तुमच्या लिंकने जॉइन होऊन त्याचा नंबर पडताळल्यावर मिळतात.';

  @override
  String get accPlay => 'खेळा';

  @override
  String get accSeeGames => 'गेम पहा';

  @override
  String get accInvite => 'आमंत्रित करा';

  @override
  String get accTabEarn => 'कमवा';

  @override
  String get accTabHistory => 'इतिहास';

  @override
  String get accTabInvite => 'मित्रांना आमंत्रित करा';

  @override
  String get accRulesNote =>
      'कॉइन म्हणजे पैसे नाहीत. ते रोख करता येत नाहीत किंवा दुसऱ्याला पाठवता येत नाहीत. कमाईचा प्रत्येक मार्ग त्याच्या रोजच्या मर्यादेपर्यंतच देतो.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'कॉइन म्हणजे पैसे नाहीत. ते रोख करता येत नाहीत किंवा दुसऱ्याला पाठवता येत नाहीत, आणि मिळवल्यानंतर $days दिवसांनी संपतात, सर्वात जुने आधी. कमाईचा प्रत्येक मार्ग त्याच्या रोजच्या मर्यादेपर्यंतच देतो.';
  }

  @override
  String get accPausedBody => 'तुमचे कॉइन तुमच्याकडेच राहतात. ही चूक वाटत असल्यास सपोर्टशी संपर्क करा.';

  @override
  String get accWaysToEarn => 'कमाईचे मार्ग';

  @override
  String get accNoWaysToEarn => 'सध्या कमाईचे मार्ग नाहीत';

  @override
  String get accNoWaysToEarnBody => 'लवकरच पुन्हा पहा: कॉइन मिळवण्याचे नवीन मार्ग येत आहेत.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'तुमचे कॉइन: $amount';
  }

  @override
  String get accYourCoins => 'तुमचे कॉइन';

  @override
  String accEarnedTotal(String amount) {
    return 'एकूण $amount कमावले';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'सलग $days दिवस', one: 'सलग $days दिवस', zero: 'सलग $days दिवस');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'सलग दिवसांची सुरुवात करा';

  @override
  String accStreakLabel(int days, int length) {
    return 'सलग: $length पैकी $days दिवस';
  }

  @override
  String get accCheckinOff => 'रोजचे चेक इन सध्या बंद आहे.';

  @override
  String get accCheckedInToday => 'आज चेक इन केले';

  @override
  String accCheckinButton(int coins) {
    return 'चेक इन · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'सलग $dayव्या दिवशी $coins कॉइन मिळतात.';
  }

  @override
  String get accPerBadge => 'प्रति बॅज';

  @override
  String accUsedToday(int used, int cap) {
    return 'आज $cap पैकी $used';
  }

  @override
  String get accDoneToday => 'आज झाले';

  @override
  String get accNoCoinsYet => 'अजून कॉइन नाहीत';

  @override
  String get accNoCoinsYetBody => 'तुमचे पहिले कॉइन मिळवण्यासाठी आज चेक इन करा, गेम खेळा किंवा मित्राला आमंत्रित करा.';

  @override
  String get accCoins => 'कॉइन';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site टीमकडून';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'तुमच्या लिंकने जॉइन होऊन $days दिवसांत मोबाइल नंबर पडताळणाऱ्या प्रत्येक मित्रासाठी $coins कॉइन.';
  }

  @override
  String get accInvitePaused => 'आमंत्रणाची बक्षिसे सध्या थांबवली आहेत. मित्र तरीही तुमच्या लिंकने जॉइन होऊ शकतात.';

  @override
  String get accYourInvites => 'तुमची आमंत्रणे';

  @override
  String get accNoInvites => 'अजून कोणी नाही. तुमच्या लिंकने जॉइन होणारे मित्र इथे दिसतील.';

  @override
  String accInviteJoined(String ago) {
    return '$ago जॉइन झाले';
  }

  @override
  String get accInviteWaiting => 'त्यांनी नंबर पडताळण्याची वाट पाहत आहे';

  @override
  String accInviteShareText(String site, String link) {
    return 'मी $site वर माझ्या जवळच्या नोकऱ्या, घरे आणि चांगले सौदे शोधतो. हे मोफत आहे. माझ्या लिंकने जॉइन करा: $link';
  }

  @override
  String get accLinkCopied => 'लिंक कॉपी केली';

  @override
  String get accCouldNotOpen => 'उघडता आले नाही. त्याऐवजी लिंक कॉपी करा.';

  @override
  String accInviteCode(String code) {
    return 'कोड $code';
  }

  @override
  String get accCopied => 'कॉपी केले';

  @override
  String get accCopy => 'कॉपी';

  @override
  String accJoinMeOn(String site) {
    return '$site वर माझ्यासोबत जॉइन व्हा';
  }

  @override
  String get jobsApplyTitle => 'अर्ज करा';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'फक्त $role खाती अर्ज करू शकतात';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'तुम्ही $role म्हणून साइन इन केले आहे.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types फाइल वापरा.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'फाइल जास्तीत जास्त $mb MB असू शकते.';
  }

  @override
  String get jobsResumeEmpty => 'फाइल रिकामी आहे.';

  @override
  String get jobsApplicationSent => 'अर्ज पाठवला';

  @override
  String get jobsAnswerThis => 'या प्रश्नाचे उत्तर द्या.';

  @override
  String get jobsResume => 'रेझ्युमे';

  @override
  String jobsUploadingFile(String name) {
    return '$name अपलोड होत आहे';
  }

  @override
  String get jobsUploadResume => 'रेझ्युमे अपलोड करा (ऐच्छिक)';

  @override
  String get jobsCoverNoteName => 'कव्हर नोट';

  @override
  String get jobsCoverNoteLabel => 'कव्हर नोट (ऐच्छिक)';

  @override
  String get jobsCoverNoteHint => 'तुम्ही या कामासाठी योग्य का आहात?';

  @override
  String get jobsSendApplication => 'अर्ज पाठवा';

  @override
  String get jobsSending => 'पाठवत आहे';

  @override
  String get jobsYourAnswerName => 'तुमचे उत्तर';

  @override
  String get jobsYes => 'होय';

  @override
  String get jobsNo => 'नाही';

  @override
  String get jobsVerifiedCompany => 'पडताळलेली कंपनी';

  @override
  String get jobsClosed => 'बंद';

  @override
  String jobsAppliedCount(int count) {
    return '$count जणांनी अर्ज केला';
  }

  @override
  String get jobsLocation => 'ठिकाण';

  @override
  String get jobsJobType => 'नोकरीचा प्रकार';

  @override
  String get jobsWorkMode => 'कामाची पद्धत';

  @override
  String get jobsExperience => 'अनुभव';

  @override
  String get jobsEducation => 'शिक्षण';

  @override
  String get jobsOpenings => 'रिक्त पदे';

  @override
  String get jobsHiring => 'भरती';

  @override
  String get jobsNoLongerTaking => 'आता अर्ज घेतले जात नाहीत';

  @override
  String get jobsSkills => 'कौशल्ये';

  @override
  String get jobsAboutJob => 'नोकरीबद्दल';

  @override
  String get jobsRequirements => 'आवश्यकता';

  @override
  String get jobsResponsibilities => 'जबाबदाऱ्या';

  @override
  String get jobsPerks => 'तुम्हाला काय मिळेल';

  @override
  String get jobsDocuments => 'सोबत आणायची कागदपत्रे';

  @override
  String get jobsDocumentsNote => 'ही मुलाखतीत किंवा रुजू होताना दाखवा. त्याआधी कॉपी पाठवू नका आणि पैसे देऊ नका.';

  @override
  String get jobsInterviewSteps => 'मुलाखत कशी होईल';

  @override
  String get jobsBenefits => 'फायदे';

  @override
  String get jobsSimilarJobs => 'सारख्या नोकऱ्या';

  @override
  String get jobsSaved => 'नोकरी सेव्ह केली';

  @override
  String get jobsRemovedFromSaved => 'सेव्ह केलेल्यांतून काढली';

  @override
  String get jobsRemoveFromSaved => 'सेव्ह केलेल्यांतून काढा';

  @override
  String get jobsSaveJob => 'नोकरी सेव्ह करा';

  @override
  String get jobsApplyNow => 'आता अर्ज करा';

  @override
  String get jobsApplicationsClosed => 'अर्ज बंद';

  @override
  String get jobsFindNext => 'तुमची पुढील नोकरी शोधा';

  @override
  String get jobsSearchHint => 'नोकरीचे नाव, कौशल्य किंवा कंपनी';

  @override
  String get jobsClearSearch => 'शोध साफ करा';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count नोकऱ्या', one: '$count नोकरी', zero: '$count नोकऱ्या');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'कोणतीही नोकरी जुळत नाही';

  @override
  String get jobsNoMatchBody => 'फिल्टर कमी करा किंवा दुसरा शोध करा.';

  @override
  String get jobsAppsForSeekers => 'अर्ज नोकरी शोधणाऱ्यांसाठी आहेत';

  @override
  String get jobsAppsForSeekersBody => 'तुम्ही बिझनेस खात्याने साइन इन केले आहे. तुमचे अर्ज पाहण्यासाठी नोकरी शोधणाऱ्याच्या खात्याने लॉग इन करा.';

  @override
  String get jobsTrackEvery => 'तुम्ही अर्ज केलेल्या प्रत्येक नोकरीचा मागोवा घ्या';

  @override
  String get jobsAll => 'सर्व';

  @override
  String get jobsNothingInList => 'या यादीत काही नाही';

  @override
  String get jobsTryAnotherStage => 'दुसरा टप्पा निवडा.';

  @override
  String get jobsNoApplications => 'अजून कोणतेही अर्ज नाहीत';

  @override
  String get jobsNoApplicationsBody => 'नोकरीसाठी अर्ज करा आणि प्रत्येक टप्पा इथे पहा: पाहिला, शॉर्टलिस्ट, मुलाखत, निवड.';

  @override
  String get jobsFindJobs => 'नोकऱ्या शोधा';

  @override
  String get jobsMyApplications => 'माझे अर्ज';

  @override
  String get jobsWithdrawQ => 'तुमचा अर्ज मागे घ्यायचा?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title साठी तुमचा विचार केला जाणार नाही. हे परत करता येणार नाही.';
  }

  @override
  String get jobsKeepIt => 'ठेवा';

  @override
  String get jobsWithdraw => 'मागे घ्या';

  @override
  String get jobsWithdrawn => 'अर्ज मागे घेतला';

  @override
  String get jobsRejectedNote => 'या वेळी निवड झाली नाही. मालकाने इतर उमेदवारांसोबत पुढे जायचे ठरवले.';

  @override
  String get jobsWithdrewNote => 'तुम्ही हा अर्ज मागे घेतला.';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago अर्ज केला';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago अपडेट झाले';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'टप्पा: $stage';
  }

  @override
  String get companyCity => 'शहर';

  @override
  String get companyTypeCity => 'शहर टाइप करा';

  @override
  String companyClearFilter(String label) {
    return '$label साफ करा';
  }

  @override
  String get companyIntro => 'प्रोफाइल आणि उपलब्ध नोकऱ्या. थेट अर्ज करा, मोफत.';

  @override
  String get companyNameHint => 'कंपनीचे नाव';

  @override
  String get companyIndustry => 'उद्योग';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कंपन्या सापडल्या',
      one: '$count कंपनी सापडली',
      zero: 'एकही कंपनी सापडली नाही',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'आत्ता भरती करणाऱ्या कंपन्या';

  @override
  String get companiesNoMatch => 'कोणतीही कंपनी जुळत नाही';

  @override
  String get companiesNoneYet => 'अजून कंपन्या नाहीत';

  @override
  String get companiesNoMatchBody => 'छोटे नाव वापरा किंवा फिल्टर कमी करा.';

  @override
  String get companiesNoneYetBody => 'कंपन्या जॉइन झाल्यावर इथे दिसतील.';

  @override
  String get companiesClearAll => 'सर्व फिल्टर साफ करा';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उपलब्ध नोकऱ्या',
      one: '$count उपलब्ध नोकरी',
      zero: '$count उपलब्ध नोकऱ्या',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'कंपनी';

  @override
  String companyCouldNotOpen(String url) {
    return '$url उघडता आले नाही';
  }

  @override
  String get companySize => 'कंपनीचा आकार';

  @override
  String get companyFounded => 'स्थापना';

  @override
  String get companyHeadquarters => 'मुख्यालय';

  @override
  String get companyType => 'प्रकार';

  @override
  String get companyWebsite => 'वेबसाइट';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नोकऱ्या पोस्ट केल्या',
      one: '$count नोकरी पोस्ट केली',
      zero: '$count नोकऱ्या पोस्ट केल्या',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name बद्दल';
  }

  @override
  String companyNoDescription(String name) {
    return '$name यांनी अजून वर्णन जोडलेले नाही.';
  }

  @override
  String get companyMission => 'ध्येय';

  @override
  String get companyBenefits => 'फायदे';

  @override
  String companyJobsAt(String name) {
    return '$name मधील नोकऱ्या';
  }

  @override
  String get companyNoOpenJobs => 'सध्या उपलब्ध नोकऱ्या नाहीत';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name च्या नवीन नोकऱ्या इथे आणि नोकऱ्यांच्या पेजवर दिसतील.';
  }

  @override
  String get companyBrowseAllJobs => 'सर्व नोकऱ्या ब्राउझ करा';

  @override
  String blogMinRead(int n) {
    return '$n मिनिटांचे वाचन';
  }

  @override
  String get blogAll => 'सर्व';

  @override
  String get blogIntro => 'तुमचा नोकरीचा शोध, पैसा आणि रोजच्या कामासाठी टिप्स.';

  @override
  String get blogSearchHint => 'ब्लॉगमध्ये शोधा';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count लेख', one: '$count लेख', zero: '$count लेख');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'ब्लॉग';

  @override
  String get blogEmptyTitle => 'इथे अजून लेख नाहीत';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" साठी काही नाही. छोटा शब्द वापरा, किंवा एखादी श्रेणी पहा.';
  }

  @override
  String get blogEmptyBody => 'एखादी श्रेणी पहा, किंवा सर्व लेख पहा.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count वाचने', one: '$count वाचन', zero: '$count वाचने');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'वारंवार विचारले जाणारे प्रश्न';

  @override
  String get blogWrittenBy => 'लेखक';

  @override
  String get blogReadNext => 'पुढे वाचा';

  @override
  String get gamesIntro => 'मोफत ब्रेन, शब्द, स्मरणशक्ती आणि प्रश्नमंजुषा गेम. पुढे जाल तसे लेव्हल कठीण होतात.';

  @override
  String get gamesAll => 'सर्व गेम';

  @override
  String get gamesTitle => 'गेम्स';

  @override
  String get gamesEmptyTitle => 'इथे अजून गेम नाहीत';

  @override
  String get gamesEmptyBody => 'दुसरी श्रेणी पहा.';

  @override
  String get gamesCoins => 'कॉइन';

  @override
  String get gamesDayStreak => 'सलग दिवस';

  @override
  String get gamesPlayToday => 'ते टिकवण्यासाठी आज खेळा';

  @override
  String get gamesBestStreak => 'सर्वोत्तम सलग दिवस';

  @override
  String get gamesPlays => 'वेळा खेळले';

  @override
  String get gamesGuestPitch => 'सलग दिवस टिकवण्यासाठी, कॉइन मिळवण्यासाठी आणि लीडरबोर्डमध्ये येण्यासाठी लॉग इन करा.';

  @override
  String gamesDaily(String date) {
    return 'रोजचे आव्हान · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count वेळा खेळले';
  }

  @override
  String gamesBest(String score) {
    return 'सर्वोत्तम $score';
  }

  @override
  String get gamesGame => 'गेम';

  @override
  String get gamesSeeAll => 'सर्व गेम पहा';

  @override
  String gamesYourBest(String score) {
    return 'तुमचा सर्वोत्तम $score';
  }

  @override
  String get gamesNotAvailable => 'हा गेम उपलब्ध नाही';

  @override
  String get gamesTryAnother => 'सध्या दुसरा गेम खेळून पहा.';

  @override
  String get gamesPlay => 'खेळा';

  @override
  String get gamesOpensInTab => 'ॲपमध्येच ब्राउझर टॅबमध्ये उघडतो.';

  @override
  String get toolsCouldNotOpenPage => 'हे पेज उघडता आले नाही. पुन्हा प्रयत्न करा.';

  @override
  String get toolsTool => 'टूल';

  @override
  String get toolsSeeAll => 'सर्व टूल्स पहा';

  @override
  String get toolsNotAvailable => 'हे टूल उपलब्ध नाही';

  @override
  String get toolsNotAvailableBody => 'ते अपडेट होत आहे. सध्या दुसरे टूल वापरून पहा.';

  @override
  String get toolsOpen => 'टूल उघडा';

  @override
  String get toolsAllChip => 'सर्व';

  @override
  String get toolsIntro => 'कॅल्क्युलेटर, कन्व्हर्टर, मजकूर, इमेज आणि डेव्हलपर टूल्स. साइन अपची गरज नाही.';

  @override
  String get toolsSearchHint => 'टूल्स शोधा, उदा. EMI किंवा GST';

  @override
  String get toolsMostUsed => 'सर्वाधिक वापरलेले';

  @override
  String toolsResultsFor(String term) {
    return '“$term” साठी निकाल';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” साठी निकाल · $count';
  }

  @override
  String get toolsAll => 'सर्व टूल्स';

  @override
  String toolsAllCount(int count) {
    return 'सर्व टूल्स · $count';
  }

  @override
  String get toolsTitle => 'मोफत टूल्स';

  @override
  String get toolsEmptyTitle => 'इथे टूल्स नाहीत';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" साठी अजून टूल नाही. दुसरा शब्द वापरा, किंवा एखादी श्रेणी पहा.';
  }

  @override
  String get toolsEmptyBody => 'त्याऐवजी एखादी श्रेणी पहा.';

  @override
  String toolsUseCount(String count) {
    return '$count वेळा वापरले';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url उघडता आले नाही';
  }

  @override
  String get infoOfficialSource => 'अधिकृत स्रोत';

  @override
  String infoGovNotice(String site) {
    return '$site हे खाजगी प्लॅटफॉर्म आहे आणि कोणत्याही सरकारी संस्थेचे प्रतिनिधित्व करत नाही. ही माहिती सर्वसाधारण मार्गदर्शनासाठी आहे; नवीनतम नियमांसाठी अधिकृत स्रोत तपासा.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'अधिकृत स्रोत: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'अस्वीकरण आणि सर्व अधिकृत स्रोत';

  @override
  String get homeSearch => 'शोधा';

  @override
  String get homeNotifications => 'सूचना';

  @override
  String homeNotificationsUnread(int count) {
    return 'सूचना, $count न वाचलेल्या';
  }

  @override
  String get homeGuestTitle => 'तुमच्या जवळच्या नोकऱ्या, घरे आणि सौदे';

  @override
  String homeGoodMorning(String name) {
    return 'सुप्रभात, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'नमस्कार, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'शुभ संध्याकाळ, $name';
  }

  @override
  String get homeWhatsNew => 'आज काय नवीन आहे ते पहा.';

  @override
  String homeWhatsNewIn(String city) {
    return 'आज $city मध्ये तुमच्यासाठी काय नवीन आहे ते पहा.';
  }

  @override
  String get homeLatestJobs => 'नवीन नोकऱ्या';

  @override
  String homeJobsIn(String city) {
    return '$city मधील नोकऱ्या';
  }

  @override
  String get homeAllJobs => 'सर्व नोकऱ्या';

  @override
  String get homeFreshAds => 'नवीन जाहिराती';

  @override
  String get homeFreshAdsNear => 'तुमच्या जवळच्या नवीन जाहिराती';

  @override
  String get homeSeeAll => 'सर्व पहा';

  @override
  String get homePickCity => 'शहर निवडा';

  @override
  String get homeOneAccount => 'एक मोफत खाते';

  @override
  String get homeOneAccountBody => 'नोकरीसाठी अर्ज करा, जाहिराती सेव्ह करा आणि विक्रेत्यांशी चॅट करा.';

  @override
  String get homeNothingYet => 'इथे अजून काही नाही';

  @override
  String get homeHeroLine1 => 'कामही.';

  @override
  String get homeHeroLine2 => 'सामानही.';

  @override
  String get homeHeroLine3 => 'सगळं जवळच.';

  @override
  String get homeHeroSub => 'तुमच्या जवळच्या नोकऱ्या, रोजचे काम आणि उत्तम सौदे.';

  @override
  String get homeSearchHint => 'घरे, नोकऱ्या, कार, फोन शोधा…';

  @override
  String get homeExplore => 'श्रेणीनुसार पहा';

  @override
  String get homeLocalWork => 'आजचे काम: रोजंदारीची कामे';

  @override
  String get homeAllLocalWork => 'सर्व स्थानिक कामे';

  @override
  String get homeTrustTitle => 'भारताचा विश्वासू स्थानिक बाजार';

  @override
  String get homeTrust1Title => 'पडताळलेले लोक';

  @override
  String get homeTrust1 => 'प्रत्येक पोस्टवर तपासलेले फोन नंबर आणि कंपन्या दर्शवलेल्या असतात.';

  @override
  String get homeTrust2Title => 'नंबर शेअर न करता चॅट करा';

  @override
  String get homeTrust2 => 'आधी QuikJob मध्येच बोला; हवे तेव्हाच तुमचा नंबर शेअर करा.';

  @override
  String get homeTrust3Title => 'पोस्ट करणे नेहमी मोफत';

  @override
  String get homeTrust3 => 'नोकऱ्या, रोजचे काम आणि जाहिराती, एका मिनिटात, कोणत्याही खर्चाशिवाय पोस्ट करा.';

  @override
  String get tfTitle => 'टू-स्टेप व्हेरिफिकेशन';

  @override
  String get tfAppBody => 'तुमचे ऑथेंटिकेटर ॲप उघडा आणि या खात्यासाठी दिसणारा 6-अंकी कोड टाका.';

  @override
  String get tfBackupBody => 'हे चालू करताना तुम्ही सेव्ह केलेल्या बॅकअप कोडपैकी एक टाका. प्रत्येक कोड एकदाच चालतो.';

  @override
  String get tfAppLabel => 'ॲपमधील कोड';

  @override
  String get tfBackupLabel => 'बॅकअप कोड';

  @override
  String get tfUseBackup => 'फोन हरवला? बॅकअप कोड वापरा';

  @override
  String get tfUseApp => 'त्याऐवजी ऑथेंटिकेटर ॲप वापरा';

  @override
  String get tfExpiredTitle => 'पुन्हा साइन इन करा';

  @override
  String get tfExpiredBody => 'या साइन इनला खूप वेळ लागला किंवा खूप चुकीचे कोड टाकले गेले. नवीन संधीसाठी तुमचे तपशील पुन्हा टाका.';

  @override
  String get tfBackToLogin => 'लॉग इनवर परत';

  @override
  String get valSecondFactor => 'तुमच्या ऑथेंटिकेटर ॲपमधील 6-अंकी कोड, किंवा बॅकअप कोड टाका.';

  @override
  String get valTotp => 'ॲपमधील 6-अंकी कोड टाका.';

  @override
  String get tfPitch => 'प्रत्येक लॉग इनला तुमच्या फोनवरचा कोड, त्यामुळे फक्त पासवर्डने कोणी आत येऊ शकत नाही.';

  @override
  String get tfOnTitle => 'टू-स्टेप व्हेरिफिकेशन चालू आहे';

  @override
  String get tfOffTitle => 'टू-स्टेप व्हेरिफिकेशन बंद आहे';

  @override
  String get tfOffBody => 'मोफत ऑथेंटिकेटर ॲपने ते चालू करा. कोणाला तुमचा पासवर्ड कळला तरी, तुमच्या फोनशिवाय ते लॉग इन करू शकणार नाहीत.';

  @override
  String get tfUnavailable => 'टू-स्टेप व्हेरिफिकेशन सध्या उपलब्ध नाही. कृपया नंतर पुन्हा पहा.';

  @override
  String get tfTurnOn => 'चालू करा';

  @override
  String get tfTurnOff => 'बंद करा';

  @override
  String get tfTurnedOff => 'टू-स्टेप व्हेरिफिकेशन बंद आहे.';

  @override
  String get tfAppRow => 'ऑथेंटिकेटर ॲप';

  @override
  String tfOnSince(String when) {
    return '$when चालू केले. प्रत्येक लॉग इनला त्याचा कोड विचारला जातो.';
  }

  @override
  String get tfBackupRow => 'बॅकअप कोड';

  @override
  String tfCodesLeft(int n) {
    return '$n न वापरलेले कोड शिल्लक.';
  }

  @override
  String get tfNoneLeft => 'एकही शिल्लक नाही. आताच नवीन मिळवा.';

  @override
  String get tfNewCodes => 'नवीन बॅकअप कोड';

  @override
  String get tfOffWarning => 'तुमचे खाते फक्त तुमच्या पासवर्डने किंवा लॉग इन कोडने सुरक्षित राहील.';

  @override
  String get tfSetupTitle => 'तुमचे ऑथेंटिकेटर ॲप सेट करा';

  @override
  String get tfStep1 => 'ऑथेंटिकेटर ॲप इन्स्टॉल करा';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator किंवा Authy, Play Store आणि App Store वर मोफत.';

  @override
  String tfStep2(String site) {
    return 'ॲपमध्ये $site जोडा';
  }

  @override
  String get tfStep2Body => 'ॲप उघडण्यासाठी बटण टॅप करा. ते उघडले नाही तर की कॉपी करा आणि ॲपमध्ये स्वतः जोडा.';

  @override
  String get tfOpenApp => 'ऑथेंटिकेटर ॲपमध्ये उघडा';

  @override
  String get tfNoApp => 'ऑथेंटिकेटर ॲप सापडले नाही. Play Store वरून एक इन्स्टॉल करा, मग पुन्हा प्रयत्न करा.';

  @override
  String get tfKeyLabel => 'की';

  @override
  String get tfCopyKey => 'की कॉपी करा';

  @override
  String get tfKeyCopied => 'की कॉपी केली';

  @override
  String get tfStep3 => 'ॲपमध्ये दिसणारा 6-अंकी कोड टाका';

  @override
  String get tfSaveTitle => 'तुमचे बॅकअप कोड सेव्ह करा';

  @override
  String get tfSaveBody =>
      'तुमचा फोन हरवला तर यातील प्रत्येक कोडने तुम्ही एकदा लॉग इन करू शकता. ते सुरक्षित ठिकाणी ठेवा, जसे पासवर्ड मॅनेजर किंवा छापील प्रत. आम्ही ते पुन्हा दाखवणार नाही.';

  @override
  String get tfCopyAll => 'सर्व कॉपी करा';

  @override
  String get tfCodesCopied => 'बॅकअप कोड कॉपी केले';

  @override
  String get tfSaved => 'मी ते सेव्ह केले';

  @override
  String get tfConfirmOffTitle => 'टू-स्टेप व्हेरिफिकेशन बंद करा';

  @override
  String get tfConfirmOffBody => 'हे तुम्हीच आहात याची खात्री करण्यासाठी, ऑथेंटिकेटर ॲपमधील कोड किंवा बॅकअप कोड टाका.';

  @override
  String get tfConfirmNewTitle => 'नवीन बॅकअप कोड मिळवा';

  @override
  String get tfConfirmNewBody => 'तुमचे जुने बॅकअप कोड चालणे बंद होईल. ऑथेंटिकेटर ॲपमधील कोड किंवा तुमच्या बॅकअप कोडपैकी एक टाका.';

  @override
  String get tfConfirmLabel => 'ॲप कोड किंवा बॅकअप कोड';

  @override
  String pnTitle(int percent) {
    return 'तुमचे प्रोफाइल $percent% पूर्ण आहे';
  }

  @override
  String pnNext(String step) {
    return 'पुढे: $step';
  }

  @override
  String get pnNotNow => 'आत्ता नाही';

  @override
  String get pnFinish => 'तुमचे प्रोफाइल पूर्ण करा';

  @override
  String get pnPhone => 'तुमचा मोबाइल नंबर पडताळा';

  @override
  String get pnPhoneHint => 'खरेदीदार आणि मालक पडताळलेल्या नंबरवर विश्वास ठेवतात.';

  @override
  String get pnPhoto => 'प्रोफाइल फोटो जोडा';

  @override
  String get pnPhotoHint => 'चेहरा दिसल्याने चॅट जास्त सुरक्षित वाटतात.';

  @override
  String get pnCity => 'तुमचे शहर निवडा';

  @override
  String get pnCityHint => 'आम्ही तुमच्या जवळच्या नोकऱ्या आणि जाहिराती आधी दाखवतो.';

  @override
  String get pnHeadline => 'हेडलाइन जोडा';

  @override
  String get pnHeadlineHint => 'एक ओळ, जसे \"ड्रायव्हर, 5 वर्षे\".';

  @override
  String get pnAbout => 'तुमच्याबद्दल काही ओळी लिहा';

  @override
  String get pnAboutHint => 'तुमचे काम, कौशल्ये किंवा तुम्ही काय विकता.';

  @override
  String get pnEmail => 'तुमचा ईमेल पडताळा';

  @override
  String get pnEmailHint => 'अपडेट्ससाठी आणि तुमच्या खात्यात परत येण्यासाठी.';

  @override
  String get pnPassword => 'पासवर्ड सेट करा';

  @override
  String get pnPasswordHint => 'कोडची वाट न पाहता लॉग इन करा.';

  @override
  String get accTabShop => 'खर्च करा';

  @override
  String get shopTitle => 'तुमचे कॉइन खर्च करा';

  @override
  String get shopIntro => 'कॉइनने ॲपमधील अतिरिक्त सुविधा काही दिवसांसाठी मिळतात. त्यांना पैशाचे मूल्य नाही.';

  @override
  String shopBalance(String coins) {
    return 'तुमच्याकडे $coins कॉइन आहेत';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिवस', one: '$days दिवस', zero: '$days दिवस');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price कॉइन';
  }

  @override
  String shopUse(String price) {
    return '$price कॉइन वापरा';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(coins, locale: localeName, other: 'आणखी $coins कॉइन', one: 'आणखी $coins कॉइन', zero: 'आणखी $coins कॉइन');
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'सध्या शॉपमध्ये काही नाही';

  @override
  String get shopEmptyBody => 'लवकरच पुन्हा पहा.';

  @override
  String get shopOnNow => 'आता चालू';

  @override
  String shopAdFreeUntil(String date) {
    return '$date पर्यंत जाहिराती नाहीत';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'बूस्ट केले: $title, $date पर्यंत';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price कॉइन खर्च करायचे?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$days साठी $name.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'जाहिरात: $title';
  }

  @override
  String get shopConfirmNote => 'खर्च केलेले कॉइन परत मिळत नाहीत.';

  @override
  String get shopSpend => 'कॉइन खर्च करा';

  @override
  String shopDoneBoost(String date) {
    return 'तुमची जाहिरात $date पर्यंत बूस्ट केली आहे.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date पर्यंत जाहिराती नाहीत.';
  }

  @override
  String get shopPickAd => 'बूस्ट करायची जाहिरात निवडा';

  @override
  String get shopNoLiveAds => 'लाइव्ह जाहिराती नाहीत';

  @override
  String get shopNoLiveAdsBody => 'फक्त लाइव्ह जाहिरात बूस्ट करता येते. आधी एक पोस्ट करा.';

  @override
  String shopBoosting(String title) {
    return 'बूस्ट करत आहे: $title';
  }

  @override
  String get shopPickAnother => 'दुसरी निवडा';

  @override
  String get adsBoost => 'बूस्ट करा';

  @override
  String adsBoostedUntil(String date) {
    return '$date पर्यंत बूस्ट केली';
  }

  @override
  String get adsFeatured => 'वैशिष्ट्यीकृत';

  @override
  String accSpentAgo(String ago) {
    return 'शॉपमध्ये खर्च केले · $ago';
  }

  @override
  String get alertsJobTitle => 'जॉब अलर्ट';

  @override
  String get alertsAdTitle => 'सेव्ह केलेले शोध';

  @override
  String get alertsCreate => 'अलर्ट तयार करा';

  @override
  String get alertsSaveSearch => 'शोध सेव्ह करा';

  @override
  String get alertsCreateJobTitle => 'जॉब अलर्ट तयार करा';

  @override
  String get alertsSaveSearchTitle => 'हा शोध सेव्ह करा';

  @override
  String get alertsJobHint => 'या फिल्टरशी जुळणाऱ्या नवीन नोकऱ्या आल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get alertsAdHint => 'या शोधाशी जुळणाऱ्या नवीन जाहिराती आल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get alertsNameLabel => 'नाव';

  @override
  String get alertsNameField => 'नाव';

  @override
  String get alertsHowOftenLabel => 'किती वेळा';

  @override
  String get alertsJobCreated => 'जॉब अलर्ट तयार केला';

  @override
  String get alertsSearchSaved => 'शोध सेव्ह केला';

  @override
  String get alertsAllJobs => 'सर्व नोकऱ्या';

  @override
  String get alertsAllAds => 'सर्व जाहिराती';

  @override
  String get alertsForSeekers => 'जॉब अलर्ट नोकरी शोधणाऱ्यांसाठी आहेत';

  @override
  String get alertsForSeekersBody => 'तुम्ही बिझनेस खात्याने साइन इन केले आहे. जॉब अलर्ट मिळवण्यासाठी नोकरी शोधणाऱ्याच्या खात्याने लॉग इन करा.';

  @override
  String get alertsJobEmpty => 'अजून जॉब अलर्ट नाहीत';

  @override
  String get alertsJobEmptyBody => 'नोकऱ्या शोधा, मग “अलर्ट तयार करा” वर टॅप करा. नवीन नोकऱ्या जुळल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get alertsAdEmpty => 'सेव्ह केलेले शोध नाहीत';

  @override
  String get alertsAdEmptyBody => 'जाहिराती शोधा, मग “शोध सेव्ह करा” वर टॅप करा. काही नवीन जुळल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get alertsSearchAds => 'जाहिराती शोधा';

  @override
  String alertsLastSent(String date) {
    return 'शेवटचा अलर्ट $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date सेव्ह केले';
  }

  @override
  String alertsOnFor(String name) {
    return '$name साठी अलर्ट';
  }

  @override
  String alertsDelete(String name) {
    return '$name हटवा';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” हटवायचे?';
  }

  @override
  String get alertsDeleteBody => 'त्यासाठी तुम्हाला अलर्ट मिळणे बंद होईल.';

  @override
  String get alertsDeleted => 'हटवले';

  @override
  String get alertsJobMatches => 'जुळणाऱ्या नोकऱ्या';

  @override
  String get alertsAdMatches => 'जुळणाऱ्या जाहिराती';

  @override
  String get alertsNoMatches => 'सध्या काही जुळत नाही';

  @override
  String get alertsNoMatchesBody => 'काही नवीन आल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get jobsNeverPay => 'नोकरीसाठी कधीही पैसे देऊ नका. खरे मालक फी, डिपॉझिट किंवा युनिफॉर्मचे पैसे मागत नाहीत.';

  @override
  String get gamesEarnTitle => 'खेळा आणि कॉइन मिळवा';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'पूर्ण केलेल्या प्रत्येक गेमसाठी +$coins कॉइन (दिवसाला जास्तीत जास्त $cap गेम)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'नवीन लेव्हल किंवा रोजच्या आव्हानासाठी +$coins कॉइन';
  }

  @override
  String get gamesEarnBadge => 'बॅज जिंकल्यावर अतिरिक्त कॉइन';

  @override
  String get gamesEarnSpend => 'कॉइन म्हणजे पैसे नाहीत. ॲपमध्ये जाहिरातमुक्त वेळेसाठी आणि तुमच्या जाहिराती बूस्ट करण्यासाठी ते वापरा.';

  @override
  String get gamesEarnShop => 'कॉइनने काय मिळते';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins कॉइन';
  }

  @override
  String get toolsBreakTitle => 'थोडा ब्रेक घ्या: गेम खेळा';

  @override
  String get toolsBreakTitleEarn => 'थोडा ब्रेक घ्या: गेम खेळा आणि कॉइन मिळवा';

  @override
  String get toolsBreakBody => 'झटपट शब्द, स्मरणशक्ती आणि ब्रेन गेम.';

  @override
  String get bannerAdLabel => 'जाहिरात';

  @override
  String get accountVerification => 'पडताळणी';

  @override
  String get accountReviews => 'रिव्ह्यू';

  @override
  String get accountFeedback => 'अभिप्राय पाठवा';

  @override
  String get verifyIntro => 'आमची टीम तुमचे कागदपत्र तपासते आणि मग पडताळलेले चिन्ह लावते.';

  @override
  String get verifyNoneTitle => 'तुमच्या खात्यासाठी अजून पडताळणी नाही';

  @override
  String get verifyNoneText => 'आधी एखादी जाहिरात किंवा लोकल जॉब पोस्ट करा. मग येथे ओळख पडताळणी मागता येईल.';

  @override
  String get verifyCompanyFirst => 'आधी तुमची कंपनी तयार करा. मग तिची कागदपत्रे येथे पाठवता येतील.';

  @override
  String get verifyCreateCompany => 'कंपनी तयार करा';

  @override
  String get verifyIdentityHint => 'तुमच्या जाहिराती आणि लोकल जॉबवर तुमच्या नावाजवळ चिन्ह दिसते.';

  @override
  String verifyCompanyHint(String name) {
    return '$name साठी पडताळलेले चिन्ह दिसते.';
  }

  @override
  String get verifySend => 'कागदपत्रे पाठवा';

  @override
  String get verifyAgain => 'पुन्हा पाठवा';

  @override
  String get verifyWithdraw => 'मागे घ्या';

  @override
  String get verifyWithdrawQ => 'ही विनंती मागे घ्यायची?';

  @override
  String get verifyWithdrawText => 'तुमची कागदपत्रे आत्ता हटवली जातील. नंतर पुन्हा पाठवता येतील.';

  @override
  String verifyNumberEnd(String end) {
    return 'क्रमांकाच्या शेवटी $end';
  }

  @override
  String get verifyDocType => 'कोणते कागदपत्र?';

  @override
  String get verifyNumber => 'कागदपत्रावरील क्रमांक';

  @override
  String get verifyFiles => 'कागदपत्राचा फोटो किंवा PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, प्रत्येक $mb MB पर्यंत';
  }

  @override
  String get verifyAdd => 'फाइल जोडा';

  @override
  String get verifyUploading => 'अपलोड होत आहे';

  @override
  String verifyRemove(String name) {
    return '$name काढा';
  }

  @override
  String get verifyNoAadhaar => 'तुमचे आधार कार्ड पाठवू नका. आम्ही ते स्वीकारत नाही.';

  @override
  String get verifyPrivate => 'तुमची कागदपत्रे फक्त आमची तपासणी टीम, फक्त याच तपासणीसाठी उघडू शकते आणि प्रत्येक वेळी उघडल्याची नोंद होते.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'उत्तरानंतर $n दिवसांनी आम्ही ती हटवतो आणि क्रमांकाची फक्त शेवटची अक्षरे ठेवतो.',
      one: 'उत्तरानंतर $n दिवसाने आम्ही ती हटवतो आणि क्रमांकाची फक्त शेवटची अक्षरे ठेवतो.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'माझी माहिती तपासण्यासाठी $site ने ही कागदपत्रे वापरावीत यास मी सहमत आहे.';
  }

  @override
  String get verifySubmit => 'तपासणीसाठी पाठवा';

  @override
  String get verifySent => 'पाठवले. आमचे उत्तर तुम्हाला सूचनांमध्ये मिळेल.';

  @override
  String get verifyBadge => 'ओळख पडताळली';

  @override
  String reviewScore(int n) {
    return '5 पैकी $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रिव्ह्यू', one: '$n रिव्ह्यू');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'आणखी रिव्ह्यू आल्यावर सरासरी दिसेल.';

  @override
  String get reviewNone => 'अजून रिव्ह्यू नाहीत';

  @override
  String get reviewWrite => 'रिव्ह्यू लिहा';

  @override
  String get reviewEdit => 'तुमचा रिव्ह्यू बदला';

  @override
  String get reviewDelete => 'रिव्ह्यू हटवा';

  @override
  String get reviewDeleteQ => 'हा रिव्ह्यू हटवायचा?';

  @override
  String get reviewDeleteText => 'लोक जिथे वाचतात त्या पानावरूनही तो जाईल.';

  @override
  String get reviewStars => 'तुमचे रेटिंग';

  @override
  String get reviewHeading => 'शीर्षक';

  @override
  String get reviewText => 'तुमचा रिव्ह्यू';

  @override
  String get reviewHintCompany => 'तिथे अर्ज करणे किंवा काम करणे कसे होते? नावे आणि फोन नंबर लिहू नका.';

  @override
  String get reviewHintSeller => 'वस्तू सांगितल्याप्रमाणे होती का आणि व्यवहार योग्य होता का? फोन नंबर लिहू नका.';

  @override
  String get reviewRelation => 'ही कंपनी तुम्हाला कशी माहीत आहे?';

  @override
  String get reviewSend => 'रिव्ह्यू पाठवा';

  @override
  String get reviewSentCheck => 'धन्यवाद. दाखवण्याआधी आमची टीम तो वाचते.';

  @override
  String get reviewSentLive => 'धन्यवाद. तुमचा रिव्ह्यू आता दिसत आहे.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'तुम्ही तो $n दिवस बदलू शकता.', one: 'तुम्ही तो $n दिवस बदलू शकता.');
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'तुमचे नाव दाखवले जात नाही.';

  @override
  String get reviewShortName => 'फक्त तुमचे पहिले नाव आणि एक अक्षर दिसते.';

  @override
  String get reviewAnswerCompany => 'कंपनीचे उत्तर';

  @override
  String get reviewAnswerSeller => 'विक्रेत्याचे उत्तर';

  @override
  String get reviewAnswer => 'उत्तर द्या';

  @override
  String get reviewYourAnswer => 'तुमचे उत्तर';

  @override
  String get reviewAnswerHint => 'तुम्ही एकदा उत्तर देऊ शकता. दाखवण्याआधी आमची टीम ते वाचते.';

  @override
  String get reviewReport => 'तक्रार करा';

  @override
  String get reviewReportTitle => 'या रिव्ह्यूमध्ये काय चुकीचे आहे?';

  @override
  String get reviewNote => 'आणखी सांगा';

  @override
  String get reviewReported => 'धन्यवाद. आमची टीम ते पाहील.';

  @override
  String get reviewWhoCompany => 'या कंपनीत अर्ज केलेले लोक रिव्ह्यू लिहू शकतात.';

  @override
  String get reviewWhoSeller => 'विक्रेत्याने निश्चित केलेले खरेदीदार रिव्ह्यू लिहू शकतात.';

  @override
  String get reviewIntro => 'तुम्ही लिहिलेले रिव्ह्यू, आणि तुमच्या किंवा तुमच्या कंपनीबद्दलचे रिव्ह्यू.';

  @override
  String get reviewToWrite => 'व्यवहार कसा झाला?';

  @override
  String reviewBought(String title) {
    return 'तुम्ही $title विकत घेतले';
  }

  @override
  String get reviewWritten => 'तुम्ही लिहिलेले रिव्ह्यू';

  @override
  String get reviewReceived => 'तुमच्याबद्दलचे रिव्ह्यू';

  @override
  String get reviewWrittenNone => 'कंपनीच्या नोकरीसाठी अर्ज केल्यावर तिचा, आणि व्यवहारानंतर विक्रेत्याचा रिव्ह्यू लिहू शकता.';

  @override
  String get reviewReceivedNone => 'तुमच्याबद्दल किंवा तुमच्या कंपनीबद्दल मंजूर रिव्ह्यू येथे दिसतील.';

  @override
  String get reviewMore => 'आणखी रिव्ह्यू';

  @override
  String get feedbackIntro => 'काय चांगले आहे आणि काय नाही ते सांगा. ते फक्त आमची टीम वाचते.';

  @override
  String feedbackStars(String site) {
    return 'तुम्हाला $site कसे वाटते?';
  }

  @override
  String get feedbackText => 'तुमचे म्हणणे';

  @override
  String get feedbackThanks => 'धन्यवाद. आमची टीम प्रत्येक संदेश वाचते.';

  @override
  String get soldWho => 'हे कोणी विकत घेतले? मग ते व्यवहाराचा रिव्ह्यू लिहू शकतील.';

  @override
  String get soldSkip => 'मला सांगायचे नाही';

  @override
  String get valAadhaar => 'हा आधार क्रमांक वाटतो. आम्ही आधार स्वीकारत नाही. दुसरे कागदपत्र द्या.';

  @override
  String get valDocNumber => 'कागदपत्रावर आहे तसाच क्रमांक लिहा.';

  @override
  String get valDocType => 'तुम्ही पाठवत असलेले कागदपत्र निवडा.';

  @override
  String get valDocFiles => 'कागदपत्राचा फोटो किंवा PDF जोडा.';

  @override
  String get valDocConsent => 'आधी तपासणीस संमती द्या.';

  @override
  String get valStars => '1 ते 5 तारे निवडा.';

  @override
  String get valRelation => 'ही कंपनी तुम्हाला कशी माहीत आहे ते निवडा.';

  @override
  String get valReviewReason => 'कारण निवडा.';

  @override
  String get valReviewWrong => 'काय चुकीचे आहे ते सांगा.';

  @override
  String valTooShort(int n) {
    return 'किमान $n अक्षरे लिहा.';
  }

  @override
  String get accountLimits => 'खात्यावरील बंधने';

  @override
  String get limitsIntro => 'आमच्या टीमने तुमच्या खात्यावर काय थांबवले आहे, का, आणि कधीपर्यंत.';

  @override
  String get limitsNone => 'कोणतेही बंधन नाही';

  @override
  String get limitsNoneText => 'तुम्ही नेहमीप्रमाणे पोस्ट, मेसेज आणि अर्ज करू शकता.';

  @override
  String get limitsPaused => 'थांबवले आहे';

  @override
  String limitsUntil(String date) {
    return '$date पर्यंत';
  }

  @override
  String get limitsUntilLifted => 'आमची टीम काढेपर्यंत';

  @override
  String limitsEndedOn(String date) {
    return '$date रोजी संपले';
  }

  @override
  String get limitsWhy => 'कारण';

  @override
  String get limitsTeam => 'आमच्या टीमकडून';

  @override
  String get limitsAppealTitle => 'अपील करा';

  @override
  String get limitsAppealHint => 'प्रत्येक बंधनावर एकदा अपील करता येते. काय झाले ते तुमच्या शब्दांत सांगा.';

  @override
  String get limitsAppealLabel => 'तुमचे अपील';

  @override
  String get limitsSend => 'अपील पाठवा';

  @override
  String get limitsSent => 'अपील पाठवले. आमची टीम ते वाचून इथेच उत्तर देईल.';

  @override
  String get limitsAnswer => 'आमचे उत्तर';

  @override
  String get limitsBanner => 'तुमच्या खात्यावर काही गोष्टी थांबवल्या आहेत.';

  @override
  String get limitsBannerLink => 'कारण पाहा आणि अपील करा';

  @override
  String get coursesTitle => 'ही कौशल्ये शिका';

  @override
  String get coursesAll => 'सर्व कोर्स';

  @override
  String get coursesOpen => 'कोर्स पहा';

  @override
  String get coursesFree => 'मोफत';

  @override
  String get coursesPaidLink => 'पेड लिंक: तुम्ही सामील झाल्यास आम्हाला कमाई होऊ शकते';

  @override
  String gateMore(String count) {
    return 'आणखी $count';
  }

  @override
  String get festivalSee => 'तपशील पहा';

  @override
  String festivalCoins(String times) {
    return 'आत्ता चेक-इन आणि गेमवर $times पट कॉइन मिळत आहेत.';
  }

  @override
  String moveTitle(String city) {
    return '$city ला जात आहात?';
  }

  @override
  String get moveBody => 'तिथल्या चालू जाहिराती, स्थिरावायला उपयोगी.';

  @override
  String get moveRooms => 'खोल्या आणि घरं';

  @override
  String get moveBikes => 'बाइक';

  @override
  String get moveFurniture => 'फर्निचर';

  @override
  String get ljWorkAgree => 'एक दिवस ठरवा';

  @override
  String get ljWorkAgreeHint => 'तुम्ही दोघांनी होकार दिल्यावरच हे करा. त्या दिवसानंतर काम कसे झाले ते तुम्ही दोघे सांगू शकता.';

  @override
  String get ljWorkDay => 'कामाचा दिवस';

  @override
  String get ljWorkSaveDay => 'दिवस सेव्ह करा';

  @override
  String ljWorkAgreed(String date) {
    return 'ठरलेला दिवस: $date';
  }

  @override
  String get ljWorkHow => 'कसे झाले?';

  @override
  String get ljWorkCame => 'काम झाले';

  @override
  String get ljWorkNoShow => 'समोरची व्यक्ती आली नाही';

  @override
  String get ljWorkNotPaid => 'मला पैसे मिळाले नाहीत';

  @override
  String get ljWorkNote => 'काय झाले? (ऐच्छिक)';

  @override
  String get ljWorkSend => 'पाठवा';

  @override
  String ljWorkYouSaid(String what) {
    return 'तुम्ही सांगितले: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name यांनी सांगितले: $what';
  }

  @override
  String get ljWorkAboutCame => 'काम झाले';

  @override
  String get ljWorkAboutNoShow => 'तुम्ही आला नाहीत';

  @override
  String get ljWorkAboutNotPaid => 'त्यांना पैसे मिळाले नाहीत';

  @override
  String get ljWorkWrong => 'हे बरोबर नाही';

  @override
  String get ljWorkWrongLabel => 'खरे काय झाले?';

  @override
  String ljWorkWrongHint(String date) {
    return 'तुम्ही $date पर्यंत एकदा हरकत घेऊ शकता. तुम्ही दोघांनी लिहिलेले आमची टीम वाचते.';
  }

  @override
  String get ljWorkOpen => 'अजून काही ठरलेले नाही.';

  @override
  String get ljWorkObjected => 'आमची टीम हे पाहत आहे.';

  @override
  String get ljWorkUpheld => 'आमच्या टीमने ही तक्रार मान्य केली.';

  @override
  String get ljWorkOverturned => 'आमच्या टीमने ही तक्रार मान्य केली नाही.';

  @override
  String ljWorkReason(String text) {
    return 'कारण: $text';
  }

  @override
  String get adsMayBeGone => 'कदाचित आता नाही';

  @override
  String get adsMayBeGoneNote => 'मालकाने काही दिवस उत्तर दिलेले नाही. जाण्याआधी विचारा.';

  @override
  String get adsStillAsk => 'हे अजून उपलब्ध आहे का? लोकांनी तुम्हाला लिहिले पण उत्तर मिळाले नाही.';

  @override
  String get adsStillYes => 'हो, अजून उपलब्ध आहे';

  @override
  String get ljInterestedJobs => 'मला आवड असलेली कामे';

  @override
  String get ljInterestedJobsNone => 'तुम्ही अजून आवड दाखवलेली नाही';

  @override
  String get ljInterestedJobsHow => 'एखाद्या कामावर “मला आवड आहे” वर टॅप करा, पोस्ट करणाऱ्याला तुमचा नंबर मिळेल. ती कामे इथे दिसतील.';

  @override
  String get bannerSponsored => 'प्रायोजित';

  @override
  String get plansTitle => 'तुमचे प्लॅन';

  @override
  String plansUntil(String day) {
    return '$day पर्यंत';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start ते $end';
  }

  @override
  String plansCompany(String name) {
    return '$name साठी';
  }

  @override
  String plansAds(int count) {
    return 'प्रत्येक विभागात आणखी $count मोफत जाहिराती';
  }

  @override
  String plansLocalJobs(int count) {
    return 'आणखी $count मोफत लोकल कामे';
  }

  @override
  String plansJobsDay(int count) {
    return 'दिवसाला आणखी $count नोकरी पोस्ट';
  }

  @override
  String get plansNoAds => 'जाहिराती दिसणार नाहीत';

  @override
  String get cpTitle => 'करिअर प्रोफाइल';

  @override
  String get cpForSeekers => 'करिअर प्रोफाइल नोकरी शोधणाऱ्यांसाठी आहे';

  @override
  String get cpForSeekersBody => 'तुम्ही बिझनेस खात्याने लॉग इन आहात. करिअर प्रोफाइल बनवण्यासाठी नोकरी शोधणाऱ्याच्या खात्याने लॉग इन करा.';

  @override
  String cpPercent(int percent) {
    return 'तुमचे करिअर प्रोफाइल $percent% पूर्ण आहे';
  }

  @override
  String get cpCompleteBody => 'मालकांना हवे ते सर्व दिसते.';

  @override
  String get cpIncompleteBody => 'मालकांना तुम्ही नीट समजावे म्हणून खालचे भाग जोडा.';

  @override
  String get cpCompleteProfile => 'प्रोफाइल पूर्ण करा';

  @override
  String get cpEditProfile => 'प्रोफाइल बदला';

  @override
  String get cpFinish => 'तुमचे करिअर प्रोफाइल पूर्ण करा';

  @override
  String get cpStepResume => 'रिझ्युमे';

  @override
  String get cpStepSkills => 'कौशल्ये';

  @override
  String get cpStepExperience => 'कामाचा अनुभव';

  @override
  String get cpStepEducation => 'शिक्षण';

  @override
  String get cpStepPreference => 'तुम्हाला हवी ती नोकरी';

  @override
  String get cpStepSalary => 'अपेक्षित पगार';

  @override
  String get cpStepNotice => 'नोटीस कालावधी';

  @override
  String get cpSaved => 'सेव्ह झाले';

  @override
  String get cpDeleted => 'काढून टाकले';

  @override
  String cpDeleteQ(String name) {
    return '$name काढायचे?';
  }

  @override
  String get cpDeleteBody => 'हे तुमच्या करिअर प्रोफाइलमधून निघून जाईल.';

  @override
  String cpListFull(int max) {
    return 'मर्यादा पूर्ण: इथे $max पर्यंत ठेवता येतात.';
  }

  @override
  String get cpResume => 'सेव्ह केलेला रिझ्युमे';

  @override
  String get cpResumeNone => 'अजून रिझ्युमे सेव्ह केलेला नाही. इथे एक सेव्ह करा आणि प्रत्येक अर्जासाठी वापरा.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types फाइल, $mb MB पर्यंत.';
  }

  @override
  String get cpUploadResume => 'रिझ्युमे अपलोड करा';

  @override
  String get cpResumeReplace => 'रिझ्युमे बदला';

  @override
  String get cpResumeSaved => 'रिझ्युमे सेव्ह झाला';

  @override
  String get cpResumeDeleted => 'रिझ्युमे काढून टाकला';

  @override
  String get cpResumeDeleteQ => 'सेव्ह केलेला रिझ्युमे काढायचा?';

  @override
  String get cpResumeDeleteBody => 'ज्या मालकांना तुम्ही अर्ज पाठवला आहे, ते त्यांना मिळालेली प्रत अजूनही उघडू शकतात.';

  @override
  String get cpFilesOpenFailed => 'तुमच्या फाइल्स उघडता आल्या नाहीत. पुन्हा प्रयत्न करा.';

  @override
  String get cpSkills => 'कौशल्ये';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max पैकी $count जोडले';
  }

  @override
  String get cpAddSkill => 'कौशल्य जोडा';

  @override
  String get cpSkillSearch => 'कौशल्य लिहा, जसे Excel किंवा ड्रायव्हिंग';

  @override
  String get cpSkillsFull => 'कौशल्यांची मर्यादा पूर्ण';

  @override
  String cpRemoveSkill(String name) {
    return '$name काढा';
  }

  @override
  String get cpExperience => 'कामाचा अनुभव';

  @override
  String get cpFresher => 'मी फ्रेशर आहे';

  @override
  String get cpFresherHelp => 'अजून कामाचा अनुभव नाही. हे सुरू करा, मालकांना कळेल.';

  @override
  String get cpAddExperience => 'कामाचा अनुभव जोडा';

  @override
  String get cpEditExperience => 'कामाचा अनुभव बदला';

  @override
  String get cpJobTitle => 'पदाचे नाव';

  @override
  String get cpJobTitleHint => 'जसे सेल्स एक्झिक्युटिव्ह';

  @override
  String get cpValJobTitle => 'पदाचे नाव';

  @override
  String get cpCompany => 'कंपनी';

  @override
  String get cpValCompany => 'कंपनीचे नाव';

  @override
  String get cpStarted => 'सुरुवात';

  @override
  String get cpLeft => 'सोडले';

  @override
  String get cpMonth => 'महिना';

  @override
  String get cpYear => 'वर्ष';

  @override
  String get cpWorkHereNow => 'मी सध्या इथेच काम करतो/करते';

  @override
  String get cpPresent => 'आतापर्यंत';

  @override
  String get cpWhatYouDid => 'तिथे तुम्ही काय काम केले';

  @override
  String get cpWhatYouDidHint => 'तुमचे काम, साधने आणि निकाल';

  @override
  String get cpValWhatYouDid => 'कामाची माहिती';

  @override
  String get cpPickMonth => 'महिना निवडा.';

  @override
  String get cpStartFuture => 'सुरुवात भविष्यातील असू शकत नाही.';

  @override
  String get cpEndMissing => 'सोडल्याचा महिना निवडा, किंवा \"मी सध्या इथेच काम करतो/करते\" सुरू करा.';

  @override
  String get cpEndBeforeStart => 'शेवट सुरुवातीच्या आधी असू शकत नाही.';

  @override
  String get cpEndFuture => 'शेवट भविष्यातील असू शकत नाही.';

  @override
  String get cpEducation => 'शिक्षण';

  @override
  String get cpEducationNone => 'आधी तुमचे सर्वोच्च शिक्षण जोडा.';

  @override
  String get cpAddEducation => 'शिक्षण जोडा';

  @override
  String get cpEditEducation => 'शिक्षण बदला';

  @override
  String get cpLevel => 'स्तर';

  @override
  String get cpPickLevel => 'तुमचा स्तर निवडा.';

  @override
  String get cpCourse => 'कोर्स किंवा पदवी';

  @override
  String get cpCourseHint => 'जसे B.Com किंवा ITI इलेक्ट्रिशियन';

  @override
  String get cpValCourse => 'कोर्स किंवा पदवी';

  @override
  String get cpInstitution => 'शाळा किंवा कॉलेज';

  @override
  String get cpValInstitution => 'शाळा किंवा कॉलेजचे नाव';

  @override
  String get cpEndYear => 'पूर्ण झाल्याचे वर्ष';

  @override
  String get cpEndYearHelp => 'अजून शिकत असाल तर रिकामे ठेवा.';

  @override
  String get cpYearBad => 'वर्ष टाका.';

  @override
  String get cpYearTooOld => '1950 नंतरचे वर्ष टाका.';

  @override
  String get cpYearTooFar => 'हे वर्ष खूप पुढचे आहे.';

  @override
  String get cpStudying => 'अजून शिकत आहे';

  @override
  String get cpPreferences => 'तुम्हाला हव्या त्या नोकऱ्या';

  @override
  String cpPreferencesIntro(int max) {
    return '$max पर्यंत जोडा. एखादी थांबवायची असेल तर बंद करा.';
  }

  @override
  String get cpAddPreference => 'हवी ती नोकरी जोडा';

  @override
  String get cpEditPreference => 'हवी ती नोकरी बदला';

  @override
  String get cpWantedJob => 'कोणती नोकरी हवी';

  @override
  String get cpWantedJobHint => 'जसे डिलिव्हरी ड्रायव्हर';

  @override
  String get cpValWantedJob => 'हवी ती नोकरी';

  @override
  String get cpAnyCity => 'कोणतेही शहर';

  @override
  String get cpPreferenceActive => 'सध्या हेच शोधत आहे';

  @override
  String get cpPayNotice => 'पगार आणि रुजू होणे';

  @override
  String get cpExpectedSalary => 'दरमहा अपेक्षित पगार';

  @override
  String get cpExpectedSalaryHelp => 'सांगायचे नसेल तर रिकामे ठेवा.';

  @override
  String get cpSalaryTooBig => 'ही रक्कम खूप मोठी आहे.';

  @override
  String get cpNotice => 'नोटीस कालावधी';

  @override
  String get cpVisibility => 'तुम्हाला कोण शोधू शकते';

  @override
  String get cpVisibleSwitch => 'मालकांना माझे प्रोफाइल दाखवा';

  @override
  String get cpVisibleHelp =>
      'सुरू असताना उमेदवार शोधणारे मालक तुमचे करिअर प्रोफाइल पाहू शकतात. तुमचा फोन नंबर आणि ईमेल लपलेले राहतात. सुरुवातीला बंद असते.';

  @override
  String get cpUseSavedResume => 'माझा सेव्ह केलेला रिझ्युमे वापरा';

  @override
  String get cpUploadNewResume => 'नवीन अपलोड करा';

  @override
  String get dashTitle => 'माझा डॅशबोर्ड';

  @override
  String get dashLine => 'एका नजरेत तुमचा नोकरी शोध';

  @override
  String get dashApplications => 'अर्ज';

  @override
  String get dashInProgress => 'सुरू असलेले';

  @override
  String get dashInterviews => 'मुलाखती';

  @override
  String get dashOffers => 'ऑफर';

  @override
  String get dashAlerts => 'नोकरी अलर्ट';

  @override
  String get dashRecentApplications => 'अलीकडील अर्ज';

  @override
  String get dashSeeAll => 'सर्व पाहा';

  @override
  String get dashNoSaved => 'नोकरीवर बुकमार्क दाबा, ती इथे दिसेल.';

  @override
  String get dashVisible => 'मालक तुमचे प्रोफाइल शोधू शकतात';

  @override
  String get dashHidden => 'तुमचे प्रोफाइल मालकांपासून लपलेले आहे';

  @override
  String get authOr => 'किंवा';

  @override
  String get authContinueGoogle => 'Google ने पुढे जा';

  @override
  String get authContinueLinkedIn => 'LinkedIn ने पुढे जा';

  @override
  String get authEmailLink => 'मला साइन-इन लिंक ईमेल करा';

  @override
  String get authEmailLinkHint => 'आम्ही एक लिंक पाठवतो जी एकदा तुम्हाला साइन इन करते. पासवर्डची गरज नाही.';

  @override
  String get authSendLink => 'लिंक पाठवा';

  @override
  String get authLinkSent => 'तुमचा ईमेल पाहा';

  @override
  String authLinkSentBody(String email, int minutes) {
    return '$email वापरणारे खाते असल्यास, साइन-इन लिंक येत आहे. ती एकदाच, $minutes मिनिटांसाठी चालते.';
  }

  @override
  String get authProviderFinishing => 'तुम्हाला साइन इन करत आहोत…';

  @override
  String get authProviderFailed => 'साइन इन पूर्ण झाले नाही';

  @override
  String get authProviderStartAgain => 'साइन इनवर परत जा';

  @override
  String get authProviderNoAccount => 'हा ईमेल वापरणारे खाते अजून नाही. आधी साइन-अप पेजवर खाते तयार करा, मग ते लिंक करा.';

  @override
  String get authMagicTitle => 'तुमच्या लिंकने साइन इन करा';

  @override
  String get authMagicText => 'या फोनवर साइन इन करण्यासाठी बटण दाबा. लिंक एकदाच चालते.';

  @override
  String get authMagicButton => 'मला साइन इन करा';

  @override
  String get sigTitle => 'पासकी आणि Google';

  @override
  String get sigIntro => 'पासकी आणि Google किंवा LinkedIn खाती जी तुम्हाला साइन इन करू शकतात.';

  @override
  String get sigPasskeys => 'पासकी';

  @override
  String get sigPasskeysNote => 'वेबसाइटवर पासकी जोडा. इथे तुम्ही तिचे नाव बदलू किंवा काढू शकता.';

  @override
  String get sigNoPasskeys => 'अजून पासकी नाही.';

  @override
  String get sigSynced => 'तुमच्या डिव्हाइसवर सिंक';

  @override
  String get sigOneDevice => 'एका डिव्हाइसवर';

  @override
  String get sigNeverUsed => 'अजून वापरले नाही';

  @override
  String get sigLinked => 'Google आणि LinkedIn';

  @override
  String get sigNoLinked => 'काहीही लिंक नाही. लिंक करण्यासाठी साइन इन करताना Google किंवा LinkedIn बटण वापरा.';

  @override
  String get sigRename => 'नाव बदला';

  @override
  String get sigNewName => 'पासकीचे नाव';

  @override
  String get sigRemove => 'काढा';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" काढायचे?';
  }

  @override
  String get sigRemoveBody => 'यानंतर ती तुम्हाला साइन इन करणार नाही.';

  @override
  String get blogLike => 'पसंती';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पसंती', one: '$count पसंती', zero: '$count पसंती');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'पोस्ट सेव्ह करा';

  @override
  String get blogUnsavePost => 'सेव्हमधून काढा';

  @override
  String get blogPostSaved => 'पोस्ट सेव्ह झाली';

  @override
  String get blogPostUnsaved => 'सेव्हमधून काढली';

  @override
  String get blogFollow => 'फॉलो करा';

  @override
  String get blogFollowing => 'फॉलो करत आहात';

  @override
  String get blogReportPost => 'पोस्टची तक्रार करा';

  @override
  String get blogReportComment => 'टिप्पणीची तक्रार करा';

  @override
  String get blogReportAnonymous => 'तक्रार कोणी केली हे लेखकाला सांगितले जात नाही.';

  @override
  String get blogReportThanks => 'धन्यवाद. आमची टीम हे तपासेल.';

  @override
  String get blogComments => 'टिप्पण्या';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count टिप्पण्या', one: '$count टिप्पणी', zero: '$count टिप्पण्या');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'टिप्पणी लिहा';

  @override
  String get blogReplyHint => 'उत्तर लिहा';

  @override
  String get blogPostComment => 'टिप्पणी पाठवा';

  @override
  String get blogReply => 'उत्तर द्या';

  @override
  String get blogCommentHeld => 'तुमची टिप्पणी तपासणीसाठी थांबली आहे. तोपर्यंत ती फक्त तुम्हाला दिसेल.';

  @override
  String get blogCommentHeldTag => 'तपासणी बाकी';

  @override
  String get blogCommentsEmpty => 'अजून टिप्पणी नाही. पहिली टिप्पणी तुम्ही लिहा.';

  @override
  String get blogSignInToComment => 'पसंती, सेव्ह आणि टिप्पणीसाठी लॉग इन करा.';

  @override
  String blogCommentTooShort(int n) {
    return 'किमान $n अक्षरे लिहा.';
  }

  @override
  String get blogDeleteCommentQ => 'ही टिप्पणी काढायची?';

  @override
  String get blogDeleteCommentBody => 'ती सर्वांसाठी काढली जाईल.';

  @override
  String get blogCommentDeleted => 'टिप्पणी काढली';

  @override
  String get blogMoreComments => 'आणखी टिप्पण्या पाहा';

  @override
  String get blogMyPosts => 'माझ्या ब्लॉग पोस्ट';

  @override
  String get blogSavedPosts => 'सेव्ह केलेल्या पोस्ट';

  @override
  String get blogMyPostsIntro => 'तुमच्या पोस्ट आणि प्रत्येकीची तपासणी कुठपर्यंत आली. लिहिणे आणि बदलणे वेबसाइटवर होते.';

  @override
  String get blogWriteOnWeb => 'वेबसाइटवर लिहा';

  @override
  String get blogMyPostsEmpty => 'तुम्ही अजून एकही पोस्ट लिहिली नाही';

  @override
  String get blogMyPostsEmptyBody => 'नोकरी आणि कामाबद्दल तुम्हाला जे माहीत आहे ते शेअर करा. प्रत्येक पोस्ट लाइव्ह होण्यापूर्वी तपासली जाते.';

  @override
  String get blogSavedEmpty => 'अजून सेव्ह केलेली पोस्ट नाही';

  @override
  String get blogSavedEmptyBody => 'नंतर वाचण्यासाठी पोस्टवरील बुकमार्क दाबा.';

  @override
  String get blogEditPending => 'तुमचा नवा बदल तपासणीसाठी थांबला आहे. तोपर्यंत वाचकांना जुना मजकूर दिसेल.';

  @override
  String blogEditRejected(String reason) {
    return 'तुमचा मागचा बदल मंजूर झाला नाही: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'मंजूर झाली नाही: $reason';
  }

  @override
  String get blogNewsletter => 'साप्ताहिक ब्लॉग ईमेल';

  @override
  String blogNewsletterBody(String email) {
    return 'आठवड्यातून एकदा, सर्वोत्तम नव्या पोस्ट $email वर.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'हे मिळवण्यासाठी ईमेल पत्ता जोडा आणि पडताळा.';

  @override
  String get blogNewsletterOn => 'तुम्हाला साप्ताहिक ब्लॉग ईमेल मिळेल.';

  @override
  String get blogNewsletterOff => 'साप्ताहिक ब्लॉग ईमेल बंद केला.';

  @override
  String get matchForYou => 'तुमच्यासाठी नोकऱ्या';

  @override
  String get matchForYouLine => 'तुमची कौशल्ये, हवी असलेली नोकरी आणि अलीकडे पाहिलेल्या नोकऱ्यांवरून निवडलेल्या.';

  @override
  String get matchThin => 'तुमची कौशल्ये आणि हवी असलेली नोकरी भरा, आम्ही तुमच्यासाठी नोकऱ्या निवडू.';

  @override
  String get matchThinAction => 'प्रोफाइल भरा';

  @override
  String get matchNone => 'आत्ता कोणतीही नोकरी तुमच्या प्रोफाइलशी जुळत नाही. रोज नवीन नोकऱ्या येतात.';

  @override
  String get matchHide => 'रस नाही';

  @override
  String get matchHidden => 'लपवले. ही पुन्हा दिसणार नाही.';

  @override
  String matchScore(int score) {
    return '$score% जुळते';
  }

  @override
  String matchWhySkills(int count) {
    return 'जुळणारी कौशल्ये: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" शी जुळते';
  }

  @override
  String matchWhyCity(String name) {
    return '$name मध्ये';
  }

  @override
  String get matchWhyRemote => 'घरून काम';

  @override
  String get matchWhySalary => 'तुम्ही मागितलेला पगार';

  @override
  String matchWhyType(String name) {
    return '$name, तुम्हाला हवे तसे';
  }

  @override
  String get matchWhyExperience => 'तुमच्या अनुभवाला योग्य';

  @override
  String get matchWhyBehaviour => 'तुम्ही पाहिलेल्या नोकऱ्यांसारखी';

  @override
  String get matchInvites => 'अर्जाची आमंत्रणे';

  @override
  String get matchInvitesLine => 'ज्या कंपन्यांनी तुमचे प्रोफाइल पाहिले आणि तुम्ही अर्ज करावा असे वाटते.';

  @override
  String get matchNoInvites => 'अजून आमंत्रण नाही';

  @override
  String get matchNoInvitesBody => '\"नियोक्ते माझे प्रोफाइल पाहू शकतील\" चालू करा आणि कौशल्ये अपडेट ठेवा.';

  @override
  String get matchAccept => 'स्वीकारा';

  @override
  String get matchDecline => 'नाकारा';

  @override
  String get matchStatusPending => 'तुमच्या उत्तराची वाट';

  @override
  String get matchStatusAccepted => 'स्वीकारले';

  @override
  String get matchStatusDeclined => 'नाकारले';

  @override
  String matchProfileViews(int count, int days) {
    return 'मागील $days दिवसांत तुमचे प्रोफाइल उघडणाऱ्या कंपन्या: $count';
  }

  @override
  String get matchPicked => 'तुमच्यासाठी निवडलेले';

  @override
  String get matchPopular => 'तुमच्या जवळ लोकप्रिय';

  @override
  String updateForceTitle(String siteName) {
    return 'पुढे जाण्यासाठी $siteName अपडेट करा';
  }

  @override
  String get updateSoftTitle => 'नवीन आवृत्ती तयार आहे';

  @override
  String get updateMessage => 'दुरुस्त्या आणि नवीन फीचर्ससह नवीन आवृत्ती तयार आहे.';

  @override
  String get updateForceNote => 'ही आवृत्ती आता चालत नाही. एक मिनिट लागेल.';

  @override
  String get updateNow => 'आता अपडेट करा';

  @override
  String get updateLater => 'नंतर';

  @override
  String get updateStoreFailed => 'अ‍ॅप स्टोअर उघडता आले नाही. तिथून अ‍ॅप अपडेट करा.';

  @override
  String get accEarnToolUse => 'लॉग इन असताना कोणतेही मोफत टूल वापरा. प्रत्येक टूल दिवसातून एकदा कॉइन देते.';

  @override
  String get accEarnShareVisit => 'तुम्ही शेअर केलेली लिंक कोणी उघडल्यावर कॉइन मिळतात. तुमच्या स्वतःच्या भेटी मोजल्या जात नाहीत.';

  @override
  String get accEarnProfile => 'प्रोफाइलचा प्रत्येक भाग भरा. एकदा कॉइन मिळतात.';

  @override
  String get accEarnFirstPost => 'तुमची पहिली जाहिरात किंवा नोकरी टाका. एकदा कॉइन मिळतात.';

  @override
  String get accUseTools => 'टूल्स पाहा';

  @override
  String get accEditProfile => 'प्रोफाइल संपादित करा';

  @override
  String get accPostNow => 'आता पोस्ट करा';

  @override
  String accUsedWeek(int used, int cap) {
    return 'या आठवड्यात $cap पैकी $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'नवीन खाती $date पासून कॉइन कमवायला सुरुवात करतात. यामुळे बनावट खाती दूर राहतात.';
  }

  @override
  String get accFrozenSpend => 'कॉइन खर्च करणेही थांबवले आहे.';

  @override
  String accRefundedAgo(String ago) {
    return 'न वापरलेल्या दिवसांचे कॉइन परत · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'टीमने परत घेतले · $ago';
  }

  @override
  String get accRefundNote => 'अनलॉक संपण्यापूर्वी पोस्ट काढली गेल्यास न वापरलेले कॉइन परत येतात.';

  @override
  String get shopPerkBoost => 'बूस्ट केले';

  @override
  String get shopPerkBump => 'वर आणले';

  @override
  String get shopPerkHighlight => 'हायलाइट केले';

  @override
  String get shopPerkJob => 'फीचर्ड नोकरी';

  @override
  String get shopPerkLocalJob => 'फीचर्ड स्थानिक नोकरी';

  @override
  String get shopPerkExtraPost => 'एक जादा मोफत पोस्ट';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date पर्यंत';
  }

  @override
  String get shopPickPost => 'कोणती पोस्ट?';

  @override
  String get shopNoPosts => 'हे लावण्यासाठी अजून काहीही नाही';

  @override
  String get shopNoPostsBody => 'आधी पोस्ट करा, मग इथे परत या.';

  @override
  String get shopPickSection => 'कोणत्या विभागात आणखी एक मोफत पोस्ट हवी आहे?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed पैकी $left मोफत बाकी',
      one: '$allowed पैकी $left मोफत बाकी',
      zero: 'सर्व $allowed मोफत पोस्ट वापरल्या',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'बाकी मोफत पोस्ट';

  @override
  String shopDoneUntil(String date) {
    return 'झाले. हे $date पर्यंत चालेल.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'यासाठी: $title';
  }

  @override
  String perfHead(int days) {
    return 'मागील $days दिवसांतील तुमची आकडेवारी';
  }

  @override
  String get perfLive => 'लाइव्ह';

  @override
  String get perfViews => 'व्ह्यू';

  @override
  String get perfChats => 'चॅट';

  @override
  String get perfAnswered => 'उत्तर दिले';

  @override
  String get perfReplyTime => 'उत्तराचा नेहमीचा वेळ';

  @override
  String get perfNumbers => 'नंबर पाहिले';

  @override
  String get perfOffers => 'ऑफर';

  @override
  String get perfSold => 'इथे विकले';

  @override
  String get perfCalls => 'कॉल आणि WhatsApp';

  @override
  String get perfInterested => 'रस दाखवला';

  @override
  String get perfFilled => 'भरली';

  @override
  String get perfMin => 'मिनिटे';

  @override
  String get perfHours => 'तास';

  @override
  String get perfTip => 'तासाभरात उत्तर दिल्यास जास्त लोक बोलतात.';

  @override
  String get gamesShare => 'शेअर करा';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site वर माझ्यासोबत $game खेळा: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'तुमच्या प्रॉपर्टीबद्दल सांगा';

  @override
  String get adsTitleHintProperty => 'प्रकार, आकार आणि परिसर, उदा. बाणेरमध्ये 2 BHK फ्लॅट';

  @override
  String get adsDescriptionHintProperty => 'आकार, मजला, दिशा, पार्किंग, पाणी आणि जवळपास काय आहे';

  @override
  String get adsStepDetailsHeadService => 'तुमच्या सेवेबद्दल सांगा';

  @override
  String get adsTitleHintService => 'सेवा आणि तुम्ही कोणत्या भागात काम करता';

  @override
  String get adsDescriptionHintService => 'तुम्ही काय करता, अनुभव, वेळ आणि शुल्क';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date किंवा त्यानंतरची असावी.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date किंवा त्याआधीची असावी.';
  }

  @override
  String get adsShare => 'शेअर करा';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site वर $title: $link';
  }

  @override
  String get adsCopyLink => 'लिंक कॉपी करा';

  @override
  String get adsFilters => 'फिल्टर';

  @override
  String adsFiltersOn(int count) {
    return 'फिल्टर ($count)';
  }

  @override
  String get adsFilterCategory => 'श्रेणी';

  @override
  String adsFilterAllIn(String vertical) {
    return 'सर्व $vertical';
  }

  @override
  String get adsFilterPrice => 'किंमत';

  @override
  String get adsFilterMin => 'किमान';

  @override
  String get adsFilterMax => 'कमाल';

  @override
  String get adsFilterPostedBy => 'कोणी टाकली';

  @override
  String get adsFilterPosted => 'कधी टाकली';

  @override
  String get adsFilterAnyTime => 'कधीही';

  @override
  String get adsFilterClear => 'सर्व काढा';

  @override
  String get adsFilterShow => 'निकाल पाहा';

  @override
  String get adsFilterRangeBad => 'किमान, कमालपेक्षा जास्त असू शकत नाही.';

  @override
  String get adsFilterPickSection => 'तपशीलांनी फिल्टर करण्यासाठी वर एक विभाग निवडा.';

  @override
  String adsMoreNear(String city) {
    return '$city जवळ आणखी जाहिराती';
  }

  @override
  String get adsMoreNearBody => 'आधी जवळची शहरे, मग संपूर्ण भारत.';

  @override
  String get adsTakePhoto => 'फोटो काढा';

  @override
  String adsSearchField(String field) {
    return '$field शोधा';
  }

  @override
  String get adsPickerNoMatch => 'काहीही जुळले नाही. दुसरे स्पेलिंग वापरून पाहा.';

  @override
  String get adsSellFaster => 'लवकर विका';

  @override
  String get adsSellFasterBody => 'कॉइनने ही जाहिरात फीचर करा: काही दिवस ती इतरांपेक्षा वर दिसेल.';

  @override
  String get adsBoostWithCoins => 'कॉइनने बूस्ट करा';

  @override
  String get adsYourAd => 'तुमची जाहिरात';

  @override
  String get adsPostJobsSub => 'नियोक्त्यांसाठी: कर्मचारी नेमा';

  @override
  String get adsPostLocalSub => 'रोजचे, पार्ट-टाइम किंवा घरचे काम';

  @override
  String get adsNeedEmployer => 'नोकरी पोस्ट करण्यासाठी नियोक्ता अकाउंट हवे';

  @override
  String get adsNeedEmployerBody =>
      'तुमचे अकाउंट नियोक्ता अकाउंट नाही. नोकऱ्या पोस्ट करण्यासाठी आणि अर्जदार पाहण्यासाठी नियोक्ता अकाउंटने साइन अप करा. ड्रायव्हर किंवा हेल्परसारख्या लोकल कामासाठी लोकल नोकरी पोस्ट करा.';

  @override
  String get adsEmployerOnWeb => 'करिअर नोकऱ्या वेबसाइटवर पोस्ट होतात, तिथेच अर्जदारही दिसतात.';

  @override
  String get adsOpenWebsite => 'वेबसाइट उघडा';
}
