// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get commonBack => 'वापस';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonTryAgain => 'फिर से कोशिश करें';

  @override
  String get commonLoading => 'लोड हो रहा है';

  @override
  String get commonLogIn => 'लॉग इन करें';

  @override
  String get commonCreateAccount => 'अकाउंट बनाएं';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonDelete => 'हटाएं';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonGoHome => 'होम पर जाएं';

  @override
  String get commonShowAll => 'सब दिखाएं';

  @override
  String get commonVerified => 'सत्यापित';

  @override
  String get commonVerify => 'सत्यापित करें';

  @override
  String get commonSomethingWrong => 'हमारी तरफ़ से कुछ गड़बड़ हो गई';

  @override
  String get commonNotFound => 'नहीं मिला';

  @override
  String get commonOffline => 'आप ऑफ़लाइन हैं';

  @override
  String get commonCouldNotLoad => 'यह लोड नहीं हो सका';

  @override
  String get commonLoadMoreFailed => 'और लोड नहीं हो सका। फिर से कोशिश करें';

  @override
  String get commonPageNotFound => 'पेज नहीं मिला';

  @override
  String get commonPageNotFoundBody => 'यह लिंक पुराना हो सकता है या गलत लिखा गया है।';

  @override
  String get commonMaintenance => 'हम कुछ ही मिनटों में वापस आएंगे।';

  @override
  String get apiUploadFailed => 'अपलोड नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get apiFileLoadFailed => 'फ़ाइल लोड नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get apiTimeout => 'सर्वर ने जवाब देने में बहुत देर लगाई। फिर से कोशिश करें।';

  @override
  String get apiNoConnection => 'सर्वर तक नहीं पहुंच सके। अपना इंटरनेट कनेक्शन जांचें।';

  @override
  String get fmtJustNow => 'अभी-अभी';

  @override
  String fmtMinAgo(int n) {
    return '$n मिनट पहले';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n घंटे पहले';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n दिन पहले';
  }

  @override
  String get fmtMonths => 'जन॰,फ़र॰,मार्च,अप्रैल,मई,जून,जुल॰,अग॰,सित॰,अक्टू॰,नव॰,दिस॰';

  @override
  String get fmtFresher => 'फ्रेशर';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ साल';
  }

  @override
  String fmtYears(int n) {
    return '$n साल';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max साल';
  }

  @override
  String valEnter(String label) {
    return '$label डालें।';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label में कम से कम $min अक्षर होने चाहिए।';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label में ज़्यादा से ज़्यादा $max अक्षर हो सकते हैं।';
  }

  @override
  String get valYourName => 'अपना नाम';

  @override
  String get valEmailEmpty => 'अपना ईमेल डालें।';

  @override
  String get valEmailLong => 'यह ईमेल बहुत लंबा है।';

  @override
  String get valEmailBad => 'सही ईमेल डालें, जैसे name@example.com।';

  @override
  String get valPhoneEmpty => 'अपना मोबाइल नंबर डालें।';

  @override
  String valPhoneBad(String example) {
    return 'सही मोबाइल नंबर डालें, जैसे $example।';
  }

  @override
  String get valPasswordEmpty => 'पासवर्ड डालें।';

  @override
  String valPasswordMin(int n) {
    return 'कम से कम $n अक्षर रखें।';
  }

  @override
  String valPasswordMax(int n) {
    return 'ज़्यादा से ज़्यादा $n अक्षर रखें।';
  }

  @override
  String get valPasswordRepeat => 'अलग-अलग अक्षर रखें, एक ही अक्षर बार-बार नहीं।';

  @override
  String get valLoginPasswordEmpty => 'अपना पासवर्ड डालें।';

  @override
  String get valLoginWrong => 'ईमेल, मोबाइल नंबर या पासवर्ड गलत है।';

  @override
  String get valIdentifierEmpty => 'अपना ईमेल या मोबाइल नंबर डालें।';

  @override
  String get valIdentifierLong => 'ईमेल या मोबाइल नंबर ज़्यादा से ज़्यादा 254 अक्षर का हो सकता है।';

  @override
  String get valOtpEmpty => 'कोड डालें।';

  @override
  String valOtpBad(int n) {
    return '$n अंकों का कोड डालें।';
  }

  @override
  String attrAsText(String label) {
    return '$label टेक्स्ट में डालें।';
  }

  @override
  String attrAsNumber(String label) {
    return '$label संख्या में डालें।';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label साल के रूप में डालें, जैसे $year।';
  }

  @override
  String attrAsRange(String label) {
    return '$label में \"से\" और \"तक\" डालें।';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label संख्याओं में डालें।';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label में \"से\" की वैल्यू \"तक\" से ज़्यादा नहीं हो सकती।';
  }

  @override
  String attrPickOne(String label) {
    return '$label के लिए कोई एक विकल्प चुनें।';
  }

  @override
  String attrPickListed(String label) {
    return '$label के लिए सिर्फ़ दिए गए विकल्प चुनें।';
  }

  @override
  String attrYesNo(String label) {
    return '$label के लिए हां या नहीं चुनें।';
  }

  @override
  String attrAsDate(String label) {
    return '$label तारीख के रूप में डालें।';
  }

  @override
  String attrPick(String label) {
    return '$label चुनें।';
  }

  @override
  String get navHome => 'होम';

  @override
  String get navJobs => 'नौकरियां';

  @override
  String get navPost => 'पोस्ट करें';

  @override
  String get navChats => 'चैट';

  @override
  String get navAccount => 'अकाउंट';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count अनपढ़े';
  }

  @override
  String get accountNotSignedIn => 'आपने साइन इन नहीं किया है';

  @override
  String get accountSignInPitch => 'आवेदन करने, विज्ञापन सेव करने और चैट करने के लिए साइन इन करें।';

  @override
  String get accountMyApplications => 'मेरे आवेदन';

  @override
  String get accountSavedJobs => 'सेव की गई नौकरियां';

  @override
  String get accountSavedAds => 'सेव किए गए विज्ञापन';

  @override
  String get accountMyAds => 'मेरे विज्ञापन';

  @override
  String get accountMyLocalJobs => 'मेरी लोकल नौकरियां';

  @override
  String get accountHelp => 'मदद और सहायता';

  @override
  String get accountSafety => 'सुरक्षा टिप्स';

  @override
  String get accountDisclaimer => 'अस्वीकरण और स्रोत';

  @override
  String get accountPrivacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get accountTerms => 'नियम और शर्तें';

  @override
  String get accountProfile => 'प्रोफ़ाइल';

  @override
  String get accountRewards => 'कॉइन और इनाम';

  @override
  String get accountContact => 'फ़ोन और ईमेल';

  @override
  String get accountPassword => 'पासवर्ड';

  @override
  String get accountSessions => 'आप कहां-कहां लॉग इन हैं';

  @override
  String get accountNotifications => 'सूचनाएं';

  @override
  String get accountPrivacy => 'प्राइवेसी';

  @override
  String get accountDelete => 'अकाउंट हटाएं';

  @override
  String get accountSignOut => 'साइन आउट करें';

  @override
  String get accountSignOutQ => 'साइन आउट करें?';

  @override
  String get accountSignOutBody => 'आप कभी भी फिर से साइन इन कर सकते हैं।';

  @override
  String get accountSignedOut => 'साइन आउट हो गया';

  @override
  String get accountAppearance => 'दिखावट';

  @override
  String get accountThemeAuto => 'ऑटो';

  @override
  String get accountThemeLight => 'लाइट';

  @override
  String get accountThemeDark => 'डार्क';

  @override
  String get accountLanguage => 'भाषा';

  @override
  String get accountLanguageSystem => 'अपने-आप';

  @override
  String accountUnreadTooltip(int count) {
    return 'अकाउंट, $count अनपढ़ी सूचनाएं';
  }

  @override
  String get pushTitle => 'इस डिवाइस पर सूचनाएं';

  @override
  String get pushOffBody => 'नए मैसेज, आवेदन और अलर्ट की सूचना यहीं पाएं, ऐप बंद हो तब भी।';

  @override
  String get pushOnBody => 'चालू है। नीचे ऐप में टिक किए हर विषय की सूचना इस डिवाइस पर दिखेगी।';

  @override
  String get pushTurnOn => 'चालू करें';

  @override
  String get pushTurnOff => 'बंद करें';

  @override
  String get pushBlocked => 'इस फ़ोन पर QuikJob की सूचनाएं बंद हैं। फ़ोन की सेटिंग में अनुमति दें।';

  @override
  String get pushOpenSettings => 'फ़ोन सेटिंग खोलें';

  @override
  String get pushFailed => 'यह बदल नहीं पाया। इंटरनेट देखें और फिर कोशिश करें।';

  @override
  String get notifTitle => 'सूचनाएं';

  @override
  String get notifLoginTitle => 'अपनी सूचनाएं देखने के लिए लॉग इन करें';

  @override
  String get notifEmptyBody => 'आपके विज्ञापनों, लोकल नौकरियों, आवेदनों, ऑफ़र और कॉइन की अपडेट यहां दिखेंगी।';

  @override
  String get notifNothingUnread => 'कुछ भी अनपढ़ा नहीं';

  @override
  String get notifReadEverything => 'आपने सब पढ़ लिया है।';

  @override
  String get notifEmptyTitle => 'अभी कोई सूचना नहीं';

  @override
  String get notifMarkAllRead => 'सब पढ़ा हुआ करें';

  @override
  String get notifSettings => 'सूचना सेटिंग्स';

  @override
  String notifUnreadCount(int count) {
    return '$count अनपढ़ी';
  }

  @override
  String get notifAll => 'सभी';

  @override
  String get notifUnread => 'अनपढ़ी';

  @override
  String get notifToday => 'आज';

  @override
  String get notifEarlier => 'पहले की';

  @override
  String attrAtLeast(String label, String value) {
    return '$label कम से कम $value होना चाहिए।';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label ज़्यादा से ज़्यादा $value हो सकता है।';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName को अपडेट किया जा रहा है';
  }

  @override
  String get adsBuySellRent => 'खरीदें, बेचें और किराए पर दें';

  @override
  String get adsSearchHint => 'कार, फ़ोन, फ़्लैट खोजें…';

  @override
  String get adsClearSearch => 'खोज हटाएं';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count विज्ञापन', one: '$count विज्ञापन');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'कोई मिलता-जुलता विज्ञापन नहीं';

  @override
  String get adsNoMatchBody => 'कुछ और खोजें या कम फ़िल्टर लगाएं।';

  @override
  String get adsSold => 'बिक गया';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago पोस्ट हुआ · $views बार देखा गया';
  }

  @override
  String get adsKeyDetails => 'मुख्य जानकारी';

  @override
  String get adsDescription => 'विवरण';

  @override
  String get adsSeller => 'विक्रेता';

  @override
  String get adsSafetyTip =>
      'सुरक्षित रहें: किसी सार्वजनिक जगह पर मिलें और पैसे देने से पहले सामान अच्छी तरह जांच लें। जिससे आप मिले नहीं हैं, उसे कभी भी ऑनलाइन टोकन अमाउंट न भेजें।';

  @override
  String get adsSimilar => 'मिलते-जुलते विज्ञापन';

  @override
  String adsPhotoOf(int n, int total) {
    return 'फ़ोटो $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date से सदस्य';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चालू विज्ञापन', one: '$count चालू विज्ञापन');
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'फ़ोन सत्यापित';

  @override
  String get adsSavedMsg => 'सेव हो गया';

  @override
  String get adsNoNumber => 'इस विक्रेता ने नंबर नहीं दिया है। उनसे चैट करें।';

  @override
  String adsCallNumber(String phone) {
    return '$phone पर कॉल करें';
  }

  @override
  String get adsRemoveFromSaved => 'सेव से हटाएं';

  @override
  String get adsCall => 'कॉल करें';

  @override
  String get adsChat => 'चैट करें';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count विज्ञापन', one: '$count विज्ञापन');
    return '$_temp0 · संभालें, रिन्यू करें और बिका हुआ मार्क करें';
  }

  @override
  String get adsMyAdsIntro => 'अपने विज्ञापन पोस्ट करें, संभालें और रिन्यू करें';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" जल्द ही खत्म हो रहा है';
  }

  @override
  String get adsRenewToKeep => 'इसे दिखते रहने के लिए मुफ़्त में रिन्यू करें।';

  @override
  String get adsPostAnAd => 'विज्ञापन पोस्ट करें';

  @override
  String get adsNothingHere => 'यहां कुछ नहीं है';

  @override
  String get adsNoneYet => 'आपने अभी तक कोई विज्ञापन पोस्ट नहीं किया है';

  @override
  String get adsSoldEmpty => 'जिन विज्ञापनों को आप बिका हुआ मार्क करेंगे, वे यहां दिखेंगे।';

  @override
  String get adsStatusEmpty => 'इस स्थिति में कोई विज्ञापन नहीं। दूसरा टैब चुनें।';

  @override
  String get adsNoneYetBody => 'विज्ञापन पोस्ट करें: यह मुफ़्त है और बस एक मिनट लगता है।';

  @override
  String get adsShowAll => 'सभी विज्ञापन दिखाएं';

  @override
  String get adsActPublish => 'पब्लिश करें';

  @override
  String get adsActPublishDone => 'भेज दिया। जल्दी जांच के बाद यह लाइव हो जाएगा।';

  @override
  String get adsActRenew => 'मुफ़्त में रिन्यू करें';

  @override
  String get adsActRenewDone => 'रिन्यू हो गया।';

  @override
  String get adsActSold => 'बिका हुआ मार्क करें';

  @override
  String get adsActSoldDone => 'बिका हुआ मार्क कर दिया।';

  @override
  String get adsActRented => 'किराए पर दिया मार्क करें';

  @override
  String get adsActRentedDone => 'किराए पर दिया मार्क कर दिया।';

  @override
  String get adsActPause => 'अभी के लिए छिपाएं';

  @override
  String get adsActPauseDone => 'छिपा दिया। अब इसे सिर्फ़ आप देख सकते हैं।';

  @override
  String get adsActResume => 'फिर से दिखाएं';

  @override
  String get adsActResumeDone => 'फिर से दिख रहा है।';

  @override
  String get adsActDeleteDone => 'हटा दिया।';

  @override
  String get adsDeleteQ => 'यह विज्ञापन हटाएं?';

  @override
  String get adsDeleteBody =>
      'यह खरीदारों के लिए तुरंत हट जाएगा और वापस नहीं लाया जा सकेगा। हटाया गया विज्ञापन भी आपके मुफ़्त विज्ञापनों में गिना जाता है।';

  @override
  String get adsKeepIt => 'रहने दें';

  @override
  String get adsDeleteAd => 'विज्ञापन हटाएं';

  @override
  String get adsMarkSoldQ => 'बिका हुआ मार्क करें?';

  @override
  String get adsMarkRentedQ => 'किराए पर दिया मार्क करें?';

  @override
  String get adsSoldWhere => 'यह कहां बिका? इससे हम अगली बार आपको बेहतर खरीदार दिखा पाएंगे।';

  @override
  String adsEditToFix(String problems) {
    return '$problems इसे ठीक करने के लिए विज्ञापन एडिट करें।';
  }

  @override
  String get adsNoCity => 'अभी शहर नहीं चुना';

  @override
  String adsPostedAgo(String ago) {
    return '$ago पोस्ट हुआ';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago बनाया गया';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार देखा', one: '$count बार देखा');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चैट', one: '$count चैट');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार सेव', one: '$count बार सेव');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'आज खत्म हो रहा है';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन में खत्म होगा', one: '$count दिन में खत्म होगा');
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन और लाइव रहेगा', one: '$count दिन और लाइव रहेगा');
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'हमारी टीम ने हटाया।';

  @override
  String get adsFixAndPublish => 'इसे ठीक करके फिर से पब्लिश करें।';

  @override
  String get adsPendingNote => 'हमारी टीम नए विज्ञापन जल्दी जांचती है। लाइव होते ही हम आपको बता देंगे।';

  @override
  String get adsEdit => 'एडिट करें';

  @override
  String get adsPickCategory => 'कैटेगरी चुनें।';

  @override
  String get adsLabelTitle => 'विज्ञापन का टाइटल';

  @override
  String get adsLabelDescription => 'विवरण';

  @override
  String get adsPhotosUploading => 'फ़ोटो अपलोड होने तक रुकें।';

  @override
  String get adsPhotosFailed => 'जो फ़ोटो अपलोड नहीं हुईं, उन्हें हटाएं या फिर से जोड़ें।';

  @override
  String adsPhotosMax(int max) {
    return 'ज़्यादा से ज़्यादा $max फ़ोटो जोड़ें।';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'कम से कम $count फ़ोटो जोड़ें।', one: 'कम से कम $count फ़ोटो जोड़ें।');
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'कीमत डालें।';

  @override
  String get adsPickCity => 'लिस्ट में से शहर चुनें।';

  @override
  String get adsStepCategory => 'कैटेगरी';

  @override
  String get adsStepCategoryHead => 'आप क्या पोस्ट कर रहे हैं?';

  @override
  String get adsStepDetails => 'जानकारी';

  @override
  String get adsStepDetailsHead => 'बताएं कि आप क्या बेच रहे हैं';

  @override
  String get adsStepPhotos => 'फ़ोटो';

  @override
  String get adsAddPhotos => 'फ़ोटो जोड़ें';

  @override
  String get adsStepPrice => 'कीमत और जगह';

  @override
  String get adsStepPriceHead => 'कीमत और जगह तय करें';

  @override
  String get adsStepReview => 'जांचें';

  @override
  String get adsStepReviewHead => 'अपना विज्ञापन जांच लें';

  @override
  String get adsPostFree => 'मुफ़्त विज्ञापन पोस्ट करें';

  @override
  String get adsEditYourAd => 'अपना विज्ञापन एडिट करें';

  @override
  String get adsFieldsFailed => 'इस कैटेगरी की जानकारी वाले फ़ील्ड लोड नहीं हो सके। अपना कनेक्शन जांचें और फिर से कोशिश करें।';

  @override
  String get adsFieldsLoading => 'इस कैटेगरी के फ़ील्ड लोड हो रहे हैं…';

  @override
  String get adsPhotosOpenFailed => 'आपकी फ़ोटो नहीं खुल सकीं। फिर से कोशिश करें।';

  @override
  String adsPhotosUpTo(int max) {
    return 'एक विज्ञापन में ज़्यादा से ज़्यादा $max फ़ोटो लग सकती हैं।';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types फ़ोटो इस्तेमाल करें।';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: फ़ोटो ज़्यादा से ज़्यादा $mb MB की हो सकती है।';
  }

  @override
  String get adsFileEmpty => 'फ़ाइल खाली है।';

  @override
  String get adsSetCover => 'कवर फ़ोटो बना दी।';

  @override
  String adsMovedTo(int n) {
    return '$n नंबर पर खिसका दी।';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'स्टेप $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'स्टेप $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'लगभग एक मिनट लगेगा';

  @override
  String get adsLimitHit => 'आपके मुफ़्त विज्ञापनों की सीमा पूरी हो गई है';

  @override
  String get adsPleaseCheck => 'कृपया अपना विज्ञापन जांचें';

  @override
  String get adsGoToMyAds => 'मेरे विज्ञापन पर जाएं';

  @override
  String get adsSaveChanges => 'बदलाव सेव करें';

  @override
  String get adsSaveDraft => 'ड्राफ्ट के रूप में सेव करें';

  @override
  String get adsPublishAd => 'विज्ञापन पब्लिश करें';

  @override
  String get adsContinue => 'जारी रखें';

  @override
  String get adsChange => 'बदलें';

  @override
  String get adsChangeCategory => 'कैटेगरी बदलें';

  @override
  String get adsTitleLabel => 'विज्ञापन का टाइटल *';

  @override
  String get adsTitleHint => 'ब्रांड, मॉडल और वह खास बात जो खरीदार देखते हैं';

  @override
  String get adsCheckConnection => 'अपना कनेक्शन जांचें, फिर से कोशिश करें।';

  @override
  String get adsFieldsFailedTitle => 'इस कैटेगरी के फ़ील्ड लोड नहीं हो सके';

  @override
  String get adsDetailsLoading => 'इस कैटेगरी की जानकारी लोड हो रही है…';

  @override
  String get adsDescriptionLabel => 'विवरण *';

  @override
  String get adsDescriptionHint => 'हालत, कितना पुराना है, साथ में क्या मिलेगा, क्यों बेच रहे हैं';

  @override
  String get adsDescriptionHelp => 'फ़ोन नंबर न लिखें: खरीदार चैट से सुरक्षित तरीके से आपसे बात करेंगे।';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'कम से कम $min अक्षर। फ़ोन नंबर न लिखें: खरीदार चैट से सुरक्षित तरीके से आपसे बात करेंगे।';
  }

  @override
  String adsPhotosIntro(int max) {
    return '$max तक फ़ोटो जोड़ें। पहली फ़ोटो कवर बनेगी।';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return '$max तक फ़ोटो जोड़ें, कम से कम $min। पहली फ़ोटो कवर बनेगी।';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'फ़ोटो जोड़ें, $max में से $count जुड़ीं';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max जुड़ीं';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · हर फ़ोटो $mb MB तक। क्रम बदलने के लिए तीर इस्तेमाल करें; पहली फ़ोटो कवर बनेगी।';
  }

  @override
  String get adsPrice => 'कीमत';

  @override
  String get adsAmountLabel => 'रकम *';

  @override
  String get adsPriceIsFor => 'कीमत किसके लिए है';

  @override
  String get adsYouAre => 'आप हैं';

  @override
  String get adsYouAreHint => 'ज़रूरी नहीं। खाली छोड़ने पर आपके अकाउंट का प्रकार लिया जाएगा।';

  @override
  String get adsCity => 'शहर';

  @override
  String get adsCityHint => 'अपना शहर लिखें';

  @override
  String get adsLocality => 'इलाका या मोहल्ला';

  @override
  String get adsLocalityHint => 'ज़रूरी नहीं, जैसे आपका इलाका';

  @override
  String get adsAreaNote => 'खरीदार सिर्फ़ इलाका देखते हैं, आपका पूरा पता कभी नहीं।';

  @override
  String get adsYes => 'हां';

  @override
  String get adsNo => 'नहीं';

  @override
  String get adsTitle => 'टाइटल';

  @override
  String get adsPlace => 'जगह';

  @override
  String get adsNoneYetShort => 'अभी कोई नहीं';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count फ़ोटो', one: '$count फ़ोटो');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'ज़्यादातर विज्ञापन तुरंत लाइव हो जाते हैं; कुछ को पहले हमारी टीम जांचती है।';

  @override
  String get adsReviewNote => 'हमारी टीम हर विज्ञापन पहले जांचती है, आमतौर पर 30 मिनट के अंदर।';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count कैटेगरी', one: '$count कैटेगरी');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'फ़ोटो $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'फ़ोटो $n, कवर';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, अपलोड हो रही है';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, नहीं हुई: $error';
  }

  @override
  String get adsUploadFailed => 'अपलोड नहीं हुआ';

  @override
  String get adsCover => 'कवर';

  @override
  String get adsUploading => 'अपलोड हो रहा है';

  @override
  String adsRemovePhoto(int n) {
    return 'फ़ोटो $n हटाएं';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'फ़ोटो $n पहले करें';
  }

  @override
  String adsMakeCover(int n) {
    return 'फ़ोटो $n को कवर बनाएं';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'फ़ोटो $n बाद में करें';
  }

  @override
  String get adsDoneDraft => 'ड्राफ्ट के रूप में सेव हो गया';

  @override
  String get adsDoneChangesLive => 'आपके बदलाव लाइव हैं';

  @override
  String get adsDoneLive => 'आपका विज्ञापन लाइव है';

  @override
  String get adsDoneChangesReview => 'आपके बदलाव जांच में हैं';

  @override
  String get adsDoneReview => 'आपका विज्ञापन जांच में है';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" सेव हो गया। जब तैयार हों, मेरे विज्ञापन से इसे पब्लिश करें।';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" अब खरीदारों को दिख रहा है।';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" एक छोटी जांच के बाद लाइव होगा। हम आपको बता देंगे।';
  }

  @override
  String get adsDoneSaved => 'सेव हुआ';

  @override
  String get adsDonePassed => 'पास हो गया';

  @override
  String get adsDoneAfterPublish => 'पब्लिश करने के बाद';

  @override
  String get adsDoneWithin30 => 'आमतौर पर 30 मिनट में';

  @override
  String get adsDoneLiveStep => 'लाइव';

  @override
  String get adsDoneBuyersSee => 'खरीदार इसे देख सकते हैं';

  @override
  String get adsDoneThenBuyersSee => 'फिर खरीदार इसे देख पाएंगे';

  @override
  String get adsSeeYourAd => 'अपना विज्ञापन देखें';

  @override
  String get adsPostAnother => 'एक और विज्ञापन पोस्ट करें';

  @override
  String get savedRemoved => 'सेव से हटा दिया';

  @override
  String get savedTabAds => 'विज्ञापन';

  @override
  String get savedTabJobs => 'नौकरियां';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेव किए गए विज्ञापन',
      one: '$count सेव किया गया विज्ञापन',
      zero: '$count सेव किए गए विज्ञापन',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेव की गई नौकरियां',
      one: '$count सेव की गई नौकरी',
      zero: '$count सेव की गई नौकरियां',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'सेव किए गए';

  @override
  String savedRemoveItem(String title) {
    return '$title को सेव से हटाएं';
  }

  @override
  String get savedNoAds => 'अभी कोई सेव किया गया विज्ञापन नहीं';

  @override
  String get savedNoAdsBody => 'किसी भी विज्ञापन पर दिल का निशान दबाएं, वह यहां सेव रहेगा और आप बाद में देख सकेंगे।';

  @override
  String get savedBrowseAds => 'विज्ञापन देखें';

  @override
  String get savedNoJobs => 'अभी कोई सेव की गई नौकरी नहीं';

  @override
  String get savedNoJobsBody => 'नौकरियां सेव करें ताकि उनकी तुलना कर सकें और बाद में आवेदन कर सकें।';

  @override
  String get savedFindJobs => 'नौकरी खोजें';

  @override
  String get ljPayOnDiscussion => 'वेतन बातचीत से तय होगा';

  @override
  String get ljVerifiedNumber => 'सत्यापित नंबर';

  @override
  String get ljUrgent => 'तुरंत ज़रूरत';

  @override
  String get ljEnterAmount => 'रकम डालें।';

  @override
  String get ljWholeAmounts => 'पूरी रकम डालें, दशमलव नहीं।';

  @override
  String ljTooSmall(int n) {
    return 'बहुत कम: संख्या कम से कम $n होनी चाहिए';
  }

  @override
  String ljTooBig(int n) {
    return 'बहुत ज़्यादा: संख्या ज़्यादा से ज़्यादा $n हो सकती है';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'कम से कम $n अक्षर लिखें।';
  }

  @override
  String get ljPickKind => 'काम का प्रकार चुनें।';

  @override
  String get ljLabelTitle => 'टाइटल';

  @override
  String get ljLabelDescription => 'विवरण';

  @override
  String get ljLabelPosterName => 'मालिक या दुकान का नाम';

  @override
  String get ljEnterOpenings => 'कितने लोगों की ज़रूरत है, यह संख्या डालें।';

  @override
  String ljMaxOpenings(int n) {
    return 'ज़्यादा से ज़्यादा $n पद रखें।';
  }

  @override
  String get ljLowestPayToo => 'कम से कम वेतन भी डालें, या दोनों खाली छोड़ दें।';

  @override
  String get ljHighestBelowLowest => 'ज़्यादा से ज़्यादा वेतन, कम से कम वेतन से कम नहीं हो सकता।';

  @override
  String get ljPickCity => 'लिस्ट से शहर चुनें।';

  @override
  String get ljListIntro => 'आपके आस-पास रोज़ाना और महीने वाला काम। एक टैप में कॉल करें, WhatsApp करें या दिलचस्पी दिखाएं।';

  @override
  String get ljSearchHint => 'ड्राइवर, कुक, डिलीवरी, सिक्योरिटी';

  @override
  String get ljClearSearch => 'सर्च हटाएं';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोकल नौकरियां',
      one: '$count लोकल नौकरी',
      zero: '$count लोकल नौकरियां',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'कोई मिलती-जुलती लोकल नौकरी नहीं मिली';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" के लिए कुछ नहीं मिला। छोटा शब्द या कम फ़िल्टर आज़माएं।';
  }

  @override
  String get ljTryFewerFilters => 'कम फ़िल्टर या कोई दूसरा शहर आज़माएं।';

  @override
  String get ljReportJob => 'इस नौकरी की शिकायत करें';

  @override
  String get ljReportThanks => 'धन्यवाद। हमारी टीम शिकायत वाली नौकरियों की जांच करती है और नियम तोड़ने वाली पोस्ट हटा देती है।';

  @override
  String get ljErrNotOpen => 'यह नौकरी अब खुली नहीं है। नीचे मिलती-जुलती नौकरियां देखें।';

  @override
  String get ljErrNoNumber => 'पोस्ट करने वाले ने नंबर शेयर नहीं किया है। \"मुझे दिलचस्पी है\" दबाएं, वे आपको कॉल कर सकते हैं।';

  @override
  String get ljErrAlreadyInterested => 'आप पहले ही दिलचस्पी दिखा चुके हैं। पोस्ट करने वाले के पास आपका नंबर है।';

  @override
  String get ljErrForbidden => 'आपका अकाउंट अभी यह नहीं कर सकता। अगर यह गलत लगे तो सपोर्ट से संपर्क करें।';

  @override
  String get ljFactPaid => 'भुगतान';

  @override
  String get ljFactShift => 'शिफ़्ट';

  @override
  String get ljFactWorkers => 'कामगार';

  @override
  String get ljFactOpenings => 'खाली पद';

  @override
  String get ljFactStarts => 'शुरुआत';

  @override
  String ljOwnerNote(String status) {
    return 'यह आपकी पोस्ट है ($status)। कामगारों को यह ऐसी ही दिखती है।';
  }

  @override
  String ljStaffPreview(String status) {
    return 'स्टाफ़ प्रीव्यू: $status। यह पोस्ट सबको नहीं दिखती।';
  }

  @override
  String get ljFilled => 'भर गई। पोस्ट करने वाले अब इसके लिए कॉल नहीं ले रहे।';

  @override
  String ljFilledOn(String date) {
    return '$date को भर गई। पोस्ट करने वाले अब इसके लिए कॉल नहीं ले रहे।';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'यह पोस्ट $status है। पोस्ट करने वाले अब इसके लिए कॉल नहीं ले रहे।';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago पोस्ट हुई';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार देखी गई', one: '$count बार देखी गई');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'कामगार के बारे में';

  @override
  String get ljAboutWork => 'काम के बारे में';

  @override
  String get ljLocation => 'जगह';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · पूरा पता कॉल पर बताया जाएगा';
  }

  @override
  String get ljPostedBy => 'पोस्ट करने वाले';

  @override
  String get ljMobileVerified => 'मोबाइल सत्यापित';

  @override
  String get ljMobileNotVerified => 'मोबाइल सत्यापित नहीं';

  @override
  String ljMemberSince(int year) {
    return '$year से सदस्य';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चालू पोस्ट', one: '$count चालू पोस्ट');
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date तक खुली';
  }

  @override
  String ljStaySafe(String site) {
    return 'सुरक्षित रहें: दिन के उजाले में काम की जगह पर ही मिलें। नौकरी के लिए कभी कोई फ़ीस, डिपॉज़िट या यूनिफ़ॉर्म का पैसा न दें। $site कभी OTP नहीं मांगता।';
  }

  @override
  String get ljSimilarNear => 'आपके आस-पास मिलती-जुलती नौकरियां';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'डायलर नहीं खुल सका। नंबर है $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp नहीं खुल सका। नंबर है $phone';
  }

  @override
  String ljInterestSent(String name) {
    return 'अब $name के पास आपका नंबर है। ज़्यादातर लोग एक दिन में कॉल कर लेते हैं।';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'नंबर छिपा है: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'पोस्ट करने वाले का नंबर: $phone';
  }

  @override
  String get ljChatPoster => 'पोस्ट करने वाले से चैट करें';

  @override
  String get ljSent => 'भेज दिया';

  @override
  String get ljInterested => 'दिलचस्पी है';

  @override
  String get ljIAmInterested => 'मुझे दिलचस्पी है';

  @override
  String ljInterestBody(String name) {
    return '$name को आपका नाम और मोबाइल नंबर मिलेगा और वे आपको कॉल कर सकते हैं।';
  }

  @override
  String get ljInterestLineLabel => 'पोस्ट करने वाले के लिए एक लाइन (ज़रूरी नहीं)';

  @override
  String get ljInterestLineHint => 'जैसे: मुझे 2 साल का अनुभव है और मैं पास में ही रहता हूं। कल से काम शुरू कर सकता हूं।';

  @override
  String get ljNeverPay => 'नौकरी के लिए कभी कोई फ़ीस या डिपॉज़िट न दें।';

  @override
  String get ljSend => 'भेजें';

  @override
  String get ljSending => 'भेजा जा रहा है';

  @override
  String get ljPickReason => 'कोई कारण चुनें।';

  @override
  String get ljTellWhatWrong => 'बताएं कि क्या गलत है।';

  @override
  String get ljReportAnonymous => 'पोस्ट करने वाले को नहीं बताया जाता कि शिकायत किसने की।';

  @override
  String get ljWhatWrong => 'क्या गलत है?';

  @override
  String get ljAnythingElse => 'कुछ और (ज़रूरी नहीं)';

  @override
  String get ljSendReport => 'शिकायत भेजें';

  @override
  String ljChooseLabel(String label) {
    return '$label चुनें';
  }

  @override
  String get ljYes => 'हां';

  @override
  String get ljNo => 'नहीं';

  @override
  String get ljFrom => 'से';

  @override
  String get ljTo => 'तक';

  @override
  String get ljPickDate => 'तारीख चुनें';

  @override
  String ljEgYear(int year) {
    return 'जैसे $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label चुनें';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place। बदलें';
  }

  @override
  String get ljPick => 'चुनें';

  @override
  String get ljChange => 'बदलें';

  @override
  String get ljNoPlaceMatch => 'कुछ नहीं मिला';

  @override
  String get ljKeepTyping => 'टाइप करते रहें, या दूसरी स्पेलिंग आज़माएं।';

  @override
  String get ljCheckForm => 'कृपया फ़ॉर्म जांच लें';

  @override
  String get ljStepKind => 'काम';

  @override
  String get ljStepKindHead => 'किस तरह का काम?';

  @override
  String get ljStepDetails => 'जानकारी';

  @override
  String get ljStepDetailsHead => 'काम के बारे में बताएं';

  @override
  String get ljStepPay => 'वेतन और जगह';

  @override
  String get ljStepPayHead => 'वेतन और जगह';

  @override
  String get ljStepReview => 'जांचें';

  @override
  String get ljStepReviewHead => 'अपनी पोस्ट जांच लें';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'स्टेप $n/$total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'स्टेप $n/$total · $name';
  }

  @override
  String get ljFreeMinute => 'मुफ़्त, बस एक मिनट लगेगा';

  @override
  String get ljPostTitle => 'लोकल नौकरी पोस्ट करें';

  @override
  String get ljEditTitle => 'अपनी पोस्ट बदलें';

  @override
  String get ljFieldsFailedLong => 'इस काम के सवाल लोड नहीं हो सके। अपना इंटरनेट कनेक्शन जांचें और फिर से कोशिश करें।';

  @override
  String get ljFieldsLoading => 'इस काम के सवाल लोड हो रहे हैं…';

  @override
  String get ljFieldsFailed => 'इस काम के सवाल लोड नहीं हो सके';

  @override
  String get ljCheckConnection => 'अपना इंटरनेट कनेक्शन जांचें, फिर से कोशिश करें।';

  @override
  String get ljLimitHit => 'आपकी मुफ़्त पोस्ट खत्म हो गई हैं';

  @override
  String get ljCheckPost => 'कृपया अपनी पोस्ट जांच लें';

  @override
  String get ljGoMyPosts => 'मेरी पोस्ट पर जाएं';

  @override
  String get ljSaveChanges => 'बदलाव सेव करें';

  @override
  String get ljSaveDraft => 'ड्राफ़्ट में सेव करें';

  @override
  String get ljPostJob => 'नौकरी पोस्ट करें';

  @override
  String get ljContinue => 'आगे बढ़ें';

  @override
  String get ljPostingBecause => 'मैं पोस्ट कर रहा/रही हूं क्योंकि *';

  @override
  String get ljNeedWorker => 'मुझे कामगार चाहिए';

  @override
  String get ljNeedWork => 'मुझे काम चाहिए';

  @override
  String get ljKindRequired => 'काम का प्रकार *';

  @override
  String get ljJobTitleLabel => 'नौकरी का टाइटल *';

  @override
  String get ljTitleHintSeek => 'जैसे: अनुभवी ड्राइवर, फ़ुल-टाइम काम चाहिए';

  @override
  String get ljTitleHintHire => 'जैसे: अपनी बाइक वाला डिलीवरी पार्टनर';

  @override
  String get ljNameLabelSeek => 'आपका नाम *';

  @override
  String get ljNameLabelHire => 'आपका नाम या दुकान का नाम *';

  @override
  String get ljNameHintSeek => 'जैसे: रमेश कुमार';

  @override
  String get ljNameHintHire => 'जैसे: श्री रिटेल मार्ट';

  @override
  String get ljTiming => 'समय';

  @override
  String get ljHowManySeek => 'कितने कामगार (आप और आपकी टीम)?';

  @override
  String get ljHowManyHire => 'कितने लोग चाहिए?';

  @override
  String ljUpTo(int n) {
    return '$n तक';
  }

  @override
  String get ljStartSeek => 'कब से काम शुरू कर सकते हैं (ज़रूरी नहीं)';

  @override
  String get ljStartHire => 'काम कब से शुरू होगा (ज़रूरी नहीं)';

  @override
  String get ljClearDate => 'तारीख हटाएं';

  @override
  String get ljUrgentSeek => 'तुरंत: मैं अभी से काम शुरू कर सकता/सकती हूं';

  @override
  String get ljUrgentHire => 'तुरंत: मुझे आज या कल किसी की ज़रूरत है';

  @override
  String get ljDescriptionLabel => 'विवरण *';

  @override
  String get ljDescHintSeek => 'आपका अनुभव, किन इलाकों में काम कर सकते हैं, कब खाली हैं…';

  @override
  String get ljDescHintHire => 'काम क्या है, समय, वेतन कब मिलेगा, आप क्या देंगे (खाना, रहना)…';

  @override
  String ljAtLeastChars(int n) {
    return 'कम से कम $n अक्षर।';
  }

  @override
  String get ljNoPhoneInDesc => 'फ़ोन नंबर न लिखें: लोग Call और WhatsApp बटन से सुरक्षित तरीके से आप तक पहुंचते हैं।';

  @override
  String get ljPayExpect => 'आपको कितना वेतन चाहिए';

  @override
  String get ljPay => 'वेतन';

  @override
  String get ljUpToOptional => 'तक (ज़रूरी नहीं)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview। \"वेतन बातचीत से तय होगा\" के लिए दोनों खाली छोड़ दें।';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview। \"वेतन बातचीत से तय होगा\" के लिए दोनों खाली छोड़ दें, पर साफ़ वेतन वाली पोस्ट को ज़्यादा कॉल आते हैं।';
  }

  @override
  String get ljCity => 'शहर';

  @override
  String get ljTypeCity => 'अपना शहर लिखें';

  @override
  String get ljLocality => 'इलाका या मोहल्ला';

  @override
  String get ljLocalityHint => 'ज़रूरी नहीं, जैसे आपका इलाका';

  @override
  String get ljPrivacyNote =>
      'लोगों को सिर्फ़ इलाका दिखता है, आपका पूरा पता कभी नहीं। आपका नंबर तब तक छिपा रहता है जब तक कोई साइन-इन किया हुआ व्यक्ति Call नहीं दबाता।';

  @override
  String get ljRowPosting => 'पोस्ट का प्रकार';

  @override
  String get ljRowKind => 'काम का प्रकार';

  @override
  String get ljRowTitle => 'टाइटल';

  @override
  String get ljRowName => 'नाम';

  @override
  String get ljRowEmployer => 'मालिक';

  @override
  String get ljRowPlace => 'जगह';

  @override
  String get ljRowDescription => 'विवरण';

  @override
  String ljFreePosts(int count, int days) {
    return 'आप हर $days दिन में $count नौकरियां मुफ़्त पोस्ट कर सकते हैं।';
  }

  @override
  String get ljAutoPublish => 'ज़्यादातर पोस्ट तुरंत लाइव हो जाती हैं; कुछ की पहले जांच होती है।';

  @override
  String get ljTeamChecks => 'हमारी टीम हर पोस्ट पहले जांचती है, आमतौर पर 30 मिनट के अंदर।';

  @override
  String get ljAddMobileFirst => 'पहले अपने अकाउंट में मोबाइल नंबर जोड़ें';

  @override
  String get ljAddMobileBody => 'कामगार इसी पर आपको कॉल करेंगे। आप अभी फ़ॉर्म भरकर ड्राफ़्ट सेव कर सकते हैं, नंबर जुड़ने के बाद भेज दें।';

  @override
  String get ljAddNumber => 'अपना नंबर जोड़ें';

  @override
  String get ljDoneDraft => 'ड्राफ़्ट में सेव हो गया';

  @override
  String get ljDoneChangesLive => 'आपके बदलाव लाइव हैं';

  @override
  String get ljDoneLive => 'आपकी नौकरी लाइव है';

  @override
  String get ljDoneChangesReview => 'आपके बदलावों की जांच हो रही है';

  @override
  String get ljDoneReview => 'नौकरी जांच के लिए भेज दी गई';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" सेव हो गई। जब तैयार हों, \'मेरी पोस्ट\' से भेज दें।';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" लाइव है। आस-पास के लोग अब आपको कॉल या WhatsApp कर सकते हैं।';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" एक छोटी सी जांच के बाद लाइव होगी, आमतौर पर 30 मिनट के अंदर।';
  }

  @override
  String get ljJustNow => 'अभी-अभी';

  @override
  String get ljQuickCheck => 'हमारी टीम की छोटी सी जांच';

  @override
  String get ljPassed => 'पूरी हुई';

  @override
  String get ljAfterSend => 'भेजने के बाद';

  @override
  String get ljAbout30 => 'लगभग 30 मिनट';

  @override
  String get ljLiveCanCall => 'लाइव: लोग आपको कॉल कर सकते हैं';

  @override
  String get ljNow => 'अभी';

  @override
  String get ljWeWillTell => 'हम आपको बताएंगे';

  @override
  String get ljMyPosts => 'मेरी पोस्ट';

  @override
  String get ljSeeInReview => 'जांच में चल रही पोस्ट देखें';

  @override
  String get ljSeeYourPost => 'अपनी पोस्ट देखें';

  @override
  String get ljPreviewPost => 'अपनी पोस्ट का प्रीव्यू देखें';

  @override
  String get ljPostAnother => 'एक और नौकरी पोस्ट करें';

  @override
  String get ljEmptyActive => 'अभी कोई लाइव पोस्ट नहीं है।';

  @override
  String get ljEmptyPending => 'जांच के लिए कुछ बाकी नहीं। नई पोस्ट हमारी टीम की जांच के दौरान यहां दिखती हैं।';

  @override
  String get ljEmptyDraft => 'कोई ड्राफ़्ट नहीं।';

  @override
  String get ljEmptyClosed => 'जिन पोस्ट को आप \'भर गई\' मार्क करेंगे, वे यहां दिखेंगी।';

  @override
  String get ljEmptyExpired => 'कोई एक्सपायर हुई पोस्ट नहीं।';

  @override
  String get ljEmptyRejected => 'कोई पोस्ट नामंज़ूर नहीं हुई।';

  @override
  String get ljEmptyRemoved => 'कोई पोस्ट हटाई नहीं गई।';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पोस्ट · आस-पास के कामगार और स्टाफ़ जिन्हें आप रख रहे हैं',
      one: '$count पोस्ट · आस-पास के कामगार और स्टाफ़ जिन्हें आप रख रहे हैं',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'आस-पास का रोज़ाना काम और स्टाफ़ जिसे आप रख रहे हैं';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पोस्ट जांच में', one: '$count पोस्ट जांच में');
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'आमतौर पर 30 मिनट में लाइव हो जाती है। कामगारों की सुरक्षा के लिए हम वेतन और जानकारी जांचते हैं।';

  @override
  String get ljMyLocalPosts => 'मेरी लोकल पोस्ट';

  @override
  String get ljNothingHere => 'यहां कुछ नहीं है';

  @override
  String get ljNotPostedYet => 'आपने अभी तक कोई नौकरी पोस्ट नहीं की है';

  @override
  String get ljPickAnotherTab => 'कोई दूसरा टैब चुनें।';

  @override
  String get ljPostFreePitch => 'लोकल नौकरी मुफ़्त में पोस्ट करें। आस-पास के लोग सीधे आपको कॉल या WhatsApp करेंगे।';

  @override
  String get ljShowAllPosts => 'सभी पोस्ट दिखाएं';

  @override
  String get ljActSubmit => 'जांच के लिए भेजें';

  @override
  String get ljActSubmitDone => 'भेज दिया। छोटी सी जांच के बाद लाइव होगी।';

  @override
  String get ljActRenew => 'मुफ़्त में रिन्यू करें';

  @override
  String get ljActRenewDone => 'रिन्यू हो गई।';

  @override
  String get ljActClose => 'भर गई मार्क करें';

  @override
  String get ljActCloseDone => 'बंद हो गई। कामगारों को दिखेगा कि जगह भर गई है।';

  @override
  String get ljActDeleteDone => 'हटा दी गई।';

  @override
  String get ljCloseQ => 'इस नौकरी को \'भर गई\' मार्क करें?';

  @override
  String get ljCloseBody =>
      'यह सर्च में दिखना बंद हो जाएगी और कामगारों को दिखेगा कि जगह भर गई है। आपका नंबर अब नहीं दिखेगा। फिर से किसी की ज़रूरत हो तो बाद में रिन्यू कर सकते हैं।';

  @override
  String get ljNotYet => 'अभी नहीं';

  @override
  String get ljDeleteQ => 'यह पोस्ट हटाएं?';

  @override
  String get ljDeleteBody => 'यह कामगारों के लिए तुरंत हट जाएगी और वापस नहीं आ सकती। हटाई गई पोस्ट भी आपकी मुफ़्त पोस्ट में गिनी जाती है।';

  @override
  String get ljKeepIt => 'रहने दें';

  @override
  String get ljDeletePost => 'पोस्ट हटाएं';

  @override
  String get ljEditToFix => 'इसे ठीक करने के लिए पोस्ट एडिट करें।';

  @override
  String get ljNoCityYet => 'अभी कोई शहर नहीं';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago पोस्ट हुई';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कॉल और WhatsApp',
      one: '$count कॉल या WhatsApp',
      zero: '$count कॉल और WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count को दिलचस्पी है';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार सेव', one: '$count बार सेव');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'आज एक्सपायर होगी';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन में एक्सपायर होगी', one: '$count दिन में एक्सपायर होगी');
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन और लाइव रहेगी', one: '$count दिन और लाइव रहेगी');
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'हमारी टीम ने हटा दी।';

  @override
  String get ljFixAndSend => 'इसे ठीक करके फिर से भेजें।';

  @override
  String get ljTeamChecksPay => 'हमारी टीम वेतन और जानकारी जांचती है, आमतौर पर 30 मिनट के अंदर।';

  @override
  String get ljEdit => 'एडिट करें';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिलचस्पी दिखाने वाले $count लोग और उनके नंबर देखें',
      one: 'दिलचस्पी दिखाने वाले $count व्यक्ति और उनका नंबर देखें',
      zero: 'दिलचस्पी दिखाने वाले $count लोग और उनके नंबर देखें',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link नहीं खुल सका';
  }

  @override
  String get ljInterestedPeople => 'दिलचस्पी दिखाने वाले लोग';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अब तक $count लोग · $contacts',
      one: 'अब तक $count व्यक्ति · $contacts',
      zero: 'अब तक $count लोग · $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'इन्होंने \"मुझे दिलचस्पी है\" दबाकर अपना नंबर शेयर किया है। इन्हें सिर्फ़ इसी काम के बारे में कॉल करें।';

  @override
  String get ljNoNumber => 'कोई नंबर नहीं';

  @override
  String get ljCall => 'कॉल करें';

  @override
  String get ljNobodyYet => 'अभी कोई नहीं';

  @override
  String get ljNobodyActive =>
      'जब कोई \"मुझे दिलचस्पी है\" दबाएगा, उसका नाम और नंबर यहां दिखेगा। ज़्यादा लोगों तक पहुंचने के लिए अपनी पोस्ट WhatsApp पर शेयर करें।';

  @override
  String get ljNobodyNotLive => 'पोस्ट लाइव होने के बाद लोग दिलचस्पी दिखा सकते हैं।';

  @override
  String get chatToday => 'आज';

  @override
  String get chatYesterday => 'कल';

  @override
  String get chatUpdate => 'अपडेट';

  @override
  String get chatNoMessages => 'अभी कोई मैसेज नहीं';

  @override
  String get chatMessageDeleted => 'यह मैसेज हटा दिया गया';

  @override
  String get chatOffer => 'ऑफ़र';

  @override
  String get chatPhoto => 'फ़ोटो';

  @override
  String get chatFile => 'फ़ाइल';

  @override
  String chatPreviewMine(String text) {
    return 'आप: $text';
  }

  @override
  String get chatMute8h => '8 घंटे के लिए म्यूट करें';

  @override
  String get chatMuteWeek => 'एक हफ़्ते के लिए म्यूट करें';

  @override
  String get chatMuteForever => 'जब तक मैं वापस चालू न करूं, म्यूट रखें';

  @override
  String get chatFilesOpenFailed => 'आपकी फ़ाइलें नहीं खुल सकीं। फिर से कोशिश करें।';

  @override
  String chatFileTypes(String types) {
    return 'आप $types फ़ाइलें भेज सकते हैं।';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'फ़ाइल ज़्यादा से ज़्यादा $mb MB की हो सकती है।';
  }

  @override
  String get chatFileEmpty => 'यह फ़ाइल खाली है।';

  @override
  String chatAcceptQ(String amount) {
    return '$amount का ऑफ़र मंज़ूर करें?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name को तुरंत बता दिया जाएगा। किसी सुरक्षित जगह पर मिलें और पैसे देने या सामान सौंपने से पहले सब कुछ अच्छे से जांच लें।';
  }

  @override
  String get chatAcceptOffer => 'ऑफ़र मंज़ूर करें';

  @override
  String get chatDeclineQ => 'यह ऑफ़र ठुकराएं?';

  @override
  String chatDeclineBody(String name) {
    return 'जब तक ऑफ़र बचे हैं, $name नया ऑफ़र भेज सकते हैं।';
  }

  @override
  String get chatDecline => 'ठुकराएं';

  @override
  String get chatWithdrawQ => 'अपना ऑफ़र वापस लें?';

  @override
  String get chatWithdrawBody => 'जब तक ऑफ़र बचे हैं, आप बाद में नया ऑफ़र दे सकते हैं।';

  @override
  String get chatWithdraw => 'वापस लें';

  @override
  String get chatUnmute => 'अनम्यूट करें';

  @override
  String get chatArchive => 'चैट आर्काइव करें';

  @override
  String get chatUnarchive => 'वापस इनबॉक्स में ले जाएं';

  @override
  String chatReportWho(String name) {
    return '$name की शिकायत करें';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name को अनब्लॉक करें';
  }

  @override
  String chatBlockWho(String name) {
    return '$name को ब्लॉक करें';
  }

  @override
  String get chatReportThanks => 'धन्यवाद। हमारी टीम शिकायत वाली चैट पढ़ती है और नियम तोड़ने वालों को ब्लॉक करती है।';

  @override
  String chatBlockQ(String name) {
    return '$name को ब्लॉक करें?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name आपको किसी भी चैट में मैसेज या ऑफ़र नहीं भेज पाएंगे। उन्हें इसकी जानकारी नहीं दी जाएगी। आप बाद में यहीं से अनब्लॉक कर सकते हैं।';
  }

  @override
  String get chatBlock => 'ब्लॉक करें';

  @override
  String get chatLoadingChat => 'चैट लोड हो रही है';

  @override
  String get chatUnavailable => 'यह चैट उपलब्ध नहीं है';

  @override
  String get chatUnavailableBody => 'हो सकता है इसे हटा दिया गया हो, या यह आपकी चैट न हो।';

  @override
  String get chatPhoneVerified => 'फ़ोन सत्यापित';

  @override
  String chatMemberSince(int year) {
    return '$year से सदस्य';
  }

  @override
  String get chatMuted => 'म्यूट';

  @override
  String get chatArchived => 'आर्काइव';

  @override
  String get chatOptions => 'चैट के विकल्प';

  @override
  String get chatDismiss => 'हटाएं';

  @override
  String get chatBackToChats => 'चैट पर वापस';

  @override
  String get chatShowOlder => 'पुराने मैसेज दिखाएं';

  @override
  String get chatSafetyTip => 'सुरक्षित रहें: भीड़ वाली जगह पर मिलें, पहले सामान जांचें, और कभी भी OTP शेयर न करें या पहले से टोकन राशि न दें।';

  @override
  String chatSayHi(String name) {
    return '$name को हाय कहें। कीमत, हालत या मिलने के सही समय के बारे में पूछें।';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'यह $type अब $status है। आप चैट कर सकते हैं, लेकिन ऑफ़र बंद हैं।';
  }

  @override
  String get chatQuickReplies => 'झटपट जवाब';

  @override
  String get chatCaptionHint => 'नीचे कैप्शन लिखें, या सीधे भेज दें।';

  @override
  String get chatRemoveAttachment => 'अटैचमेंट हटाएं';

  @override
  String get chatAttach => 'फ़ोटो या फ़ाइल जोड़ें';

  @override
  String get chatAddCaption => 'कैप्शन लिखें';

  @override
  String get chatTypeMessage => 'मैसेज लिखें';

  @override
  String get chatSend => 'भेजें';

  @override
  String chatYouBlocked(String name) {
    return 'आपने $name को ब्लॉक किया है। फिर से मैसेज और ऑफ़र भेजने के लिए अनब्लॉक करें।';
  }

  @override
  String chatLocked(String name) {
    return 'आप अभी इस चैट में मैसेज नहीं भेज सकते। हो सकता है $name ने आपको ब्लॉक किया हो या अपना अकाउंट बंद कर दिया हो, या आपकी मैसेजिंग रोकी गई हो। अगर यह गलत लगे तो सपोर्ट से संपर्क करें।';
  }

  @override
  String get chatUnblock => 'अनब्लॉक करें';

  @override
  String get chatMakeOfferShort => 'ऑफ़र दें';

  @override
  String get chatPriceAgreed => 'कीमत तय हो गई';

  @override
  String get chatLoginTitle => 'अपनी चैट देखने के लिए लॉग इन करें';

  @override
  String get chatLoginBody => 'अपना नंबर शेयर किए बिना बेचने वालों, खरीदारों और पोस्ट करने वालों से चैट करें।';

  @override
  String get chatLoginOrSignUp => 'लॉग इन या साइन अप करें';

  @override
  String get chatLoadingChats => 'चैट लोड हो रही हैं';

  @override
  String get chatNoMatches => 'कुछ नहीं मिला';

  @override
  String get chatNoChats => 'यहां कोई चैट नहीं';

  @override
  String get chatNoMatchesBody => 'आपकी खोज से कोई चैट नहीं मिली। कोई नाम या विज्ञापन का टाइटल डालकर देखें।';

  @override
  String get chatNoChatsBody => 'शुरू करने के लिए किसी भी विज्ञापन या लोकल नौकरी पर \"चैट\" दबाएं। आपका नंबर छिपा रहेगा।';

  @override
  String chatNothingUnder(String filter) {
    return 'अभी $filter में कुछ नहीं है।';
  }

  @override
  String get chatBrowseAds => 'विज्ञापन देखें';

  @override
  String get chatSearchHint => 'नाम या विज्ञापन से खोजें';

  @override
  String get chatFilterShow => 'दिखाएं';

  @override
  String get chatFilterAbout => 'किस बारे में';

  @override
  String get chatEverything => 'सभी';

  @override
  String chatUnreadCount(String count) {
    return '$count अनपढ़े';
  }

  @override
  String get chatBlocked => 'ब्लॉक किया गया';

  @override
  String get chatOfferWaiting => 'एक ऑफ़र आपका इंतज़ार कर रहा है';

  @override
  String get chatSignInEnded => 'आपका साइन इन खत्म हो गया है। चैट जारी रखने के लिए फिर से लॉग इन करें।';

  @override
  String get chatNoLongerAvailable => 'यह अब उपलब्ध नहीं है। नई जानकारी देखने के लिए नीचे खींचें।';

  @override
  String chatRiskWarning(String flags) {
    return 'सावधान रहें: इस मैसेज में $flags है। बातचीत यहीं रखें, कभी पहले से पैसे न दें और कभी OTP शेयर न करें।';
  }

  @override
  String get chatAnd => ' और ';

  @override
  String get chatNotSent => 'नहीं भेजा गया · फिर से भेजने के लिए दबाएं';

  @override
  String get chatEdited => 'बदला गया · ';

  @override
  String get chatSending => 'भेजा जा रहा है';

  @override
  String get chatRead => 'पढ़ लिया';

  @override
  String get chatSent => 'भेजा गया';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'आपका ऑफ़र: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name का ऑफ़र: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'आपका काउंटर ऑफ़र';

  @override
  String chatCounterFrom(String name) {
    return '$name का काउंटर ऑफ़र';
  }

  @override
  String get chatOfferFromYou => 'आपका ऑफ़र';

  @override
  String chatOfferFrom(String name) {
    return '$name का ऑफ़र';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time तक खुला';
  }

  @override
  String chatPhotoSem(String name) {
    return 'फ़ोटो $name';
  }

  @override
  String get chatSavePhoto => 'फ़ोटो सेव करें';

  @override
  String get chatPhotoFailed => 'फ़ोटो लोड नहीं हो सकी';

  @override
  String chatSavedFile(String name) {
    return '$name सेव हो गई';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name डाउनलोड करें, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min से $max के बीच।';
  }

  @override
  String get chatEnterAmount => 'रकम डालें।';

  @override
  String get chatCounterTitle => 'काउंटर ऑफ़र भेजें';

  @override
  String get chatMakeOfferTitle => 'ऑफ़र दें';

  @override
  String chatTheyOffered(String amount) {
    return 'उन्होंने $amount का ऑफ़र दिया है। आप कितने में मानेंगे?';
  }

  @override
  String get chatOfferIntro => 'बेचने वाला इसे मंज़ूर कर सकता है, ठुकरा सकता है या काउंटर ऑफ़र दे सकता है।';

  @override
  String chatYourOfferLabel(String currency) {
    return 'आपका ऑफ़र ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस चैट में $count ऑफ़र बाकी हैं।',
      one: 'इस चैट में यह आपका आखिरी ऑफ़र है।',
      zero: 'इस चैट में कोई ऑफ़र बाकी नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'काउंटर ऑफ़र भेजें';

  @override
  String get chatSendOffer => 'ऑफ़र भेजें';

  @override
  String get chatPickReason => 'कोई कारण चुनें।';

  @override
  String get chatTellWrong => 'बताएं कि क्या गलत है।';

  @override
  String get chatReportTitle => 'इस चैट की शिकायत करें';

  @override
  String chatReportIntro(String name) {
    return '$name को नहीं बताया जाएगा कि शिकायत किसने की। हमारी टीम शिकायत वाली चैट पढ़ती है।';
  }

  @override
  String get chatWhatWrong => 'क्या गलत है?';

  @override
  String get chatAnythingElse => 'कुछ और बताना है? (वैकल्पिक)';

  @override
  String get chatSendReport => 'शिकायत भेजें';

  @override
  String get authShowPassword => 'पासवर्ड दिखाएं';

  @override
  String get authHidePassword => 'पासवर्ड छिपाएं';

  @override
  String get authCheckMessages => 'अपने मैसेज देखें';

  @override
  String get authResetOnWay => 'अगर कोई अकाउंट मिलता है, तो रीसेट लिंक भेजा जा रहा है।';

  @override
  String get authOpenResetLink => 'लिंक खोलकर नया पासवर्ड बनाएं, फिर यहां लॉग इन करें।';

  @override
  String get authBackToLogin => 'लॉग इन पर वापस जाएं';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds सेकंड में फिर से भेजें';
  }

  @override
  String get authSendAgain => 'फिर से भेजें';

  @override
  String get authForgotTitle => 'पासवर्ड भूल गए?';

  @override
  String get authForgotBody => 'अपना ईमेल या मोबाइल नंबर डालें, हम आपको रीसेट लिंक भेज देंगे।';

  @override
  String get authForgotBodyEmail => 'अपना ईमेल डालें, हम आपको रीसेट लिंक भेज देंगे।';

  @override
  String get authIdentifierLabel => 'ईमेल या मोबाइल नंबर';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com या $phone';
  }

  @override
  String get authSendResetLink => 'रीसेट लिंक भेजें';

  @override
  String get authRestored => 'आपका फिर से स्वागत है। आपका अकाउंट दोबारा चालू हो गया है और उसे हटाने का अनुरोध रद्द हो गया है।';

  @override
  String get authWelcomeBack => 'आपका फिर से स्वागत है';

  @override
  String get authLoginPitch => 'नौकरी के लिए आवेदन करने, स्टाफ़ रखने, खरीदारों से चैट करने और मुफ़्त विज्ञापन डालने के लिए लॉग इन करें।';

  @override
  String get authSignInToContinue => 'आगे बढ़ने के लिए साइन इन करें';

  @override
  String get authForgotLink => 'पासवर्ड भूल गए?';

  @override
  String get authLoggingIn => 'लॉग इन हो रहा है';

  @override
  String get authLoginWithOtp => 'इसके बजाय OTP से लॉग इन करें';

  @override
  String get authNewHere => 'पहली बार आए हैं?';

  @override
  String get authCreateFreeAccount => 'मुफ़्त अकाउंट बनाएं';

  @override
  String get authCodeTitle => 'कोड से लॉग इन करें';

  @override
  String authCodeBodyEmail(int digits) {
    return 'हम आपके ईमेल पर $digits अंकों का कोड भेजेंगे। पासवर्ड की ज़रूरत नहीं।';
  }

  @override
  String authCodeBody(int digits) {
    return 'हम आपके ईमेल या मोबाइल नंबर पर $digits अंकों का कोड भेजेंगे। पासवर्ड की ज़रूरत नहीं।';
  }

  @override
  String get authSendCode => 'कोड भेजें';

  @override
  String get authLoginWithPassword => 'इसके बजाय पासवर्ड से लॉग इन करें';

  @override
  String get authEnterCode => 'कोड डालें';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'हमने $to पर $digits अंकों का कोड भेजा है।';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'हमने आपको $digits अंकों का कोड भेजा है।';
  }

  @override
  String get authCode => 'कोड';

  @override
  String get authVerifyLogin => 'सत्यापित करें और लॉग इन करें';

  @override
  String get authChecking => 'जांच हो रही है';

  @override
  String authResendIn(int seconds) {
    return '$seconds सेकंड में दोबारा भेजें';
  }

  @override
  String get authResendCode => 'कोड फिर से भेजें';

  @override
  String get authUseDifferent => 'कोई दूसरा ईमेल या नंबर इस्तेमाल करें';

  @override
  String get authPhoneVerified => 'मोबाइल नंबर सत्यापित हो गया';

  @override
  String get authEmailVerified => 'ईमेल सत्यापित हो गया';

  @override
  String get authVerifyContinue => 'सत्यापित करें और आगे बढ़ें';

  @override
  String get authSendNewCode => 'नया कोड भेजें';

  @override
  String get authDoLater => 'यह बाद में करें';

  @override
  String get authSignupPaused => 'नए साइन-अप अभी बंद हैं';

  @override
  String get authSignupPausedBody => 'अभी नए अकाउंट नहीं बन सकते। कृपया थोड़ी देर बाद कोशिश करें।';

  @override
  String get authSignupTitle => 'अपना मुफ़्त अकाउंट बनाएं';

  @override
  String get authSignupBody => 'आप सबसे पहले क्या करना चाहते हैं? बाकी सब भी आप इसी अकाउंट से कर सकते हैं।';

  @override
  String get authHaveAccount => 'पहले से अकाउंट है?';

  @override
  String get authFewDetails => 'कुछ जानकारी';

  @override
  String authSigningUpAs(String type) {
    return '$type के रूप में साइन अप कर रहे हैं।';
  }

  @override
  String get authYourName => 'आपका नाम';

  @override
  String get authMobileNumber => 'मोबाइल नंबर';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authCreatingAccount => 'अकाउंट बन रहा है';

  @override
  String authStepOf(int step, int total) {
    return 'चरण $step/$total';
  }

  @override
  String get onbSkip => 'छोड़ें';

  @override
  String get onbGoHome => 'मेरे होम पर जाएं';

  @override
  String get onbNext => 'आगे';

  @override
  String get onbGetStarted => 'शुरू करें';

  @override
  String get onbJobsTitle => 'आपके पास की नौकरियां, आज ही';

  @override
  String get onbJobsBody => 'आपके शहर में फुल-टाइम और पार्ट-टाइम नौकरियां। एक टैप में अप्लाई करें और कंपनी से चैट करें।';

  @override
  String get onbLocalTitle => 'रोज़ का काम, घर के पास';

  @override
  String get onbLocalBody => 'कुक, ड्राइवर, इलेक्ट्रीशियन, हेल्पर: मिनटों में लोकल काम या कामगार पाएं।';

  @override
  String get onbSellTitle => 'आस-पास खरीदें और बेचें';

  @override
  String get onbSellBody => 'जो चीज़ काम की नहीं, उसे बेचें और अपने इलाके के लोगों से अच्छी डील पाएं।';

  @override
  String get onbSafeTitle => 'सुरक्षित भी, मज़ेदार भी';

  @override
  String get onbSafeBody => 'वेरिफ़ाइड बैज देखें, ऐप के अंदर ही चैट करें, और गेम खेलकर प्रीमियम के लिए कॉइन कमाएं।';

  @override
  String get onbWhereTitle => 'आप कहां हैं?';

  @override
  String get onbWhereBody => 'हम पहले आपके आस-पास के विज्ञापन और नौकरियां दिखाते हैं। आप इसे कभी भी बदल सकते हैं।';

  @override
  String get onbSearchCity => 'अपना शहर खोजें';

  @override
  String onbNoCity(String query) {
    return '\"$query\" से कोई शहर नहीं मिला।';
  }

  @override
  String get accMobileSaved => 'मोबाइल नंबर सेव हो गया';

  @override
  String get accEmailSaved => 'ईमेल सेव हो गया';

  @override
  String get accContactIntro => 'खरीदार, नियोक्ता और कामगार आपसे आपके नंबर पर संपर्क करते हैं। आप दोनों में से किसी से भी लॉग इन कर सकते हैं।';

  @override
  String get accMobileSavedBody => 'यह सत्यापित हो गया है और अब आपके अकाउंट में जुड़ गया है।';

  @override
  String get accEmailSavedBody => 'यह सत्यापित हो गया है और अब आपके अकाउंट में जुड़ गया है। अगली बार इससे लॉग इन करें।';

  @override
  String get accMobileNumber => 'मोबाइल नंबर';

  @override
  String get accEmail => 'ईमेल';

  @override
  String get accNotAddedYet => 'अभी जोड़ा नहीं गया';

  @override
  String accContactVerified(String value) {
    return '$value · सत्यापित';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · सत्यापित नहीं';
  }

  @override
  String get accChange => 'बदलें';

  @override
  String get accAddNumber => 'नंबर जोड़ें';

  @override
  String get accAddEmail => 'ईमेल जोड़ें';

  @override
  String get accNewMobileNumber => 'नया मोबाइल नंबर';

  @override
  String get accNewEmail => 'नया ईमेल';

  @override
  String accCodeNoteNumber(int n) {
    return 'हम इस पर $n अंकों का कोड भेजेंगे। कोड डालने तक आपका मौजूदा नंबर ही रहेगा।';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'हम इस पर $n अंकों का कोड भेजेंगे। कोड डालने तक आपका मौजूदा ईमेल ही रहेगा।';
  }

  @override
  String get accSendCode => 'कोड भेजें';

  @override
  String get accSending => 'भेजा जा रहा है';

  @override
  String get accCheckNewNumber => 'अपना नया नंबर देखें';

  @override
  String get accCheckNewEmail => 'अपना नया ईमेल देखें';

  @override
  String accCodeSentTo(int n, String target) {
    return 'हमने $target पर $n अंकों का कोड भेजा है।';
  }

  @override
  String get accCode => 'कोड';

  @override
  String get accVerifyAndSave => 'सत्यापित करें और सेव करें';

  @override
  String get accChecking => 'जांच हो रही है';

  @override
  String get accUseDifferentNumber => 'दूसरा नंबर डालें';

  @override
  String get accUseDifferentEmail => 'दूसरा ईमेल डालें';

  @override
  String accResendIn(int seconds) {
    return '$seconds सेकंड में फिर से भेजें';
  }

  @override
  String get accSendNewCode => 'नया कोड भेजें';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'पुष्टि के लिए $word लिखें।';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'पुष्टि के लिए $word लिखें';
  }

  @override
  String get accDeleteForGoodQ => 'क्या आप अपना अकाउंट हमेशा के लिए हटाना चाहते हैं?';

  @override
  String get accDeleteForGood => 'अपना अकाउंट हमेशा के लिए हटाएं';

  @override
  String accDeleteConfirmText(int days) {
    return 'आप हर डिवाइस से लॉग आउट हो जाएंगे। रद्द करने के लिए $days दिन के अंदर लॉग इन करें। उसके बाद इसे वापस नहीं लिया जा सकता।';
  }

  @override
  String get accDeleteMyAccount => 'मेरा अकाउंट हटाएं';

  @override
  String get accDeleteScheduled => 'आपका अकाउंट हटाने के लिए तय कर दिया गया है';

  @override
  String accDeleteScheduledBody(String when) {
    return 'आप हर जगह से लॉग आउट हो गए हैं और आपकी प्रोफ़ाइल और पोस्ट छिपा दी गई हैं। मन बदल गया? $when से पहले लॉग इन करें, हटाना रद्द हो जाएगा।';
  }

  @override
  String get accDeleteUndoWindowEnd => 'वापसी की समय-सीमा खत्म होने';

  @override
  String get accGoToHomePage => 'होम पेज पर जाएं';

  @override
  String get accDeleteReadWhat => 'पढ़ें कि क्या हटाया जाता है और क्या रखा जाता है';

  @override
  String get accDeleteBullet1 => 'आपकी प्रोफ़ाइल, विज्ञापन और लोकल नौकरी की पोस्ट तुरंत छिपा दी जाएंगी, और आप हर डिवाइस से लॉग आउट हो जाएंगे।';

  @override
  String accDeleteBullet2(int days) {
    return 'रद्द करने के लिए $days दिन के अंदर लॉग इन करें। उसके बाद इसे वापस नहीं लिया जा सकता।';
  }

  @override
  String get accDeleteBullet3 => 'पेड प्लान का पैसा वापस नहीं होगा।';

  @override
  String get accYourPassword => 'आपका पासवर्ड';

  @override
  String get accPasswordAgainEmpty => 'नया पासवर्ड फिर से लिखें।';

  @override
  String get accPasswordMismatch => 'दोनों पासवर्ड एक जैसे नहीं हैं।';

  @override
  String get accCurrentPasswordEmpty => 'अपना मौजूदा पासवर्ड डालें।';

  @override
  String get accCurrentPasswordWrong => 'यह आपका मौजूदा पासवर्ड नहीं है।';

  @override
  String get accSetPassword => 'पासवर्ड बनाएं';

  @override
  String get accChangePassword => 'पासवर्ड बदलें';

  @override
  String accPasswordLastChanged(String ago) {
    return 'आखिरी बार $ago बदला गया।';
  }

  @override
  String get accPasswordIntroChange => 'ऐसा पासवर्ड रखें जो आप कहीं और इस्तेमाल नहीं करते। बाकी डिवाइस से आप लॉग आउट हो जाएंगे।';

  @override
  String get accPasswordIntroSet => 'अपने ईमेल या नंबर और इस पासवर्ड से लॉग इन करें।';

  @override
  String get accCurrentPassword => 'मौजूदा पासवर्ड';

  @override
  String get accNewPassword => 'नया पासवर्ड';

  @override
  String get accPasswordMustDiffer => 'नया पासवर्ड मौजूदा पासवर्ड से अलग होना चाहिए।';

  @override
  String get accTypeItAgain => 'फिर से लिखें';

  @override
  String get accForgotCurrentPassword => 'मौजूदा पासवर्ड भूल गए?';

  @override
  String get accUpdatePassword => 'पासवर्ड अपडेट करें';

  @override
  String get accSetPasswordButton => 'पासवर्ड सेट करें';

  @override
  String get accStrongPasswordHas => 'मज़बूत पासवर्ड में होना चाहिए';

  @override
  String accRuleMinChars(int min) {
    return 'कम से कम $min अक्षर';
  }

  @override
  String get accRuleNumber => 'एक अंक';

  @override
  String get accRuleSymbol => 'एक चिह्न, जैसे ! या -';

  @override
  String get accPasswordTip => 'तीन अलग-अलग शब्द और एक अंक, जैसे mango-river-42, मज़बूत भी होते हैं और याद रखने में आसान भी।';

  @override
  String get accPasswordChanged => 'पासवर्ड बदल गया';

  @override
  String get accPasswordChangedBody => 'अगली बार लॉग इन करते समय नया पासवर्ड इस्तेमाल करें।';

  @override
  String accLoggedOutOthers(int count) {
    return 'हमने आपको $count दूसरे डिवाइस से लॉग आउट कर दिया है।';
  }

  @override
  String get accSeeWhereLoggedIn => 'देखें आप कहां-कहां लॉग इन हैं';

  @override
  String accRuleDone(String label) {
    return '$label: हो गया';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: अभी नहीं';
  }

  @override
  String get accPrivacyHelpShowPhone => 'बंद होने पर खरीदार आपसे सिर्फ़ चैट पर संपर्क कर पाएंगे';

  @override
  String get accPrivacyHelpShowOnline => 'दूसरों को चैट में \"ऑनलाइन\" दिखेगा';

  @override
  String get accPrivacyHelpPersonalisedAds => 'मेरी गतिविधि के हिसाब से काम के विज्ञापन दिखाएं';

  @override
  String get accPrivacyHelpSearchable => 'नियोक्ताओं की खोज में आपका रिज़्यूमे दिखेगा';

  @override
  String get accPrivacyHelpWhatsapp => 'कोड और अपडेट WhatsApp पर, सिर्फ़ इसे चालू करने के बाद';

  @override
  String accSavedAnnounce(String what) {
    return '$what। सेव हो गया।';
  }

  @override
  String get accNotifIntro => 'चुनें कि आपको किस बारे में और कहां सूचना मिले। बदलाव अपने-आप सेव हो जाते हैं।';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$topic, $channel से';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$topic, $channel से चालू';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$topic, $channel से बंद';
  }

  @override
  String get accSafetyMessagesAlways => 'आपके अकाउंट की सुरक्षा से जुड़े मैसेज, जैसे लॉग इन कोड, हमेशा भेजे जाते हैं।';

  @override
  String get accPrivacyIntro => 'तय करें कि दूसरों को क्या दिखे। बदलाव अपने-आप सेव हो जाते हैं।';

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
  String get accLabelBio => 'अपने बारे में कुछ लाइनें';

  @override
  String get accPhotosOpenFailed => 'आपकी फ़ोटो नहीं खुल सकीं। फिर से कोशिश करें।';

  @override
  String accPhotoType(String types) {
    return '$types फ़ोटो इस्तेमाल करें।';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'फ़ोटो ज़्यादा से ज़्यादा $mb MB की हो सकती है।';
  }

  @override
  String get accFileEmpty => 'फ़ाइल खाली है।';

  @override
  String get accPhotoSaved => 'फ़ोटो सेव हो गई';

  @override
  String get accAddPhoto => 'फ़ोटो जोड़ें';

  @override
  String get accChangePhoto => 'फ़ोटो बदलें';

  @override
  String get accNoMobile => 'मोबाइल नंबर नहीं है';

  @override
  String get accMobileVerified => 'मोबाइल सत्यापित';

  @override
  String get accMobileNotVerified => 'मोबाइल सत्यापित नहीं';

  @override
  String get accEmailVerified => 'ईमेल सत्यापित';

  @override
  String get accEmailNotVerified => 'ईमेल सत्यापित नहीं';

  @override
  String get accProfileUpdated => 'प्रोफ़ाइल अपडेट हो गई';

  @override
  String get accPersonalDetails => 'निजी जानकारी';

  @override
  String get accFullName => 'पूरा नाम';

  @override
  String get accCity => 'शहर';

  @override
  String get accTypeYourCity => 'अपना शहर लिखें';

  @override
  String get accHeadline => 'हेडलाइन';

  @override
  String get accHeadlineHint => 'जैसे ड्राइवर, 5 साल · पुराने फ़ोन बेचता हूं';

  @override
  String get accHeadlineHelp => 'आप क्या करते हैं, एक लाइन में। यह उन लोगों को दिखता है जिनसे आप चैट करते हैं।';

  @override
  String get accAbout => 'आपके बारे में';

  @override
  String get accAboutHint => 'अपने बारे में कुछ लाइनें';

  @override
  String get accUnsavedChanges => 'बदलाव सेव नहीं हुए';

  @override
  String get accAllChangesSaved => 'सभी बदलाव सेव हो गए';

  @override
  String get accSaveChanges => 'बदलाव सेव करें';

  @override
  String get accSaving => 'सेव हो रहा है';

  @override
  String get accAddMobileHint => 'नंबर जोड़ें ताकि खरीदार, नियोक्ता और कामगार आपको कॉल कर सकें';

  @override
  String get accAddEmailHint => 'ईमेल जोड़ें ताकि आप इससे लॉग इन कर सकें और अपडेट पा सकें';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system पर $browser';
  }

  @override
  String get accLogOut => 'लॉग आउट करें';

  @override
  String get accLoggedOutHere => 'इस डिवाइस से लॉग आउट हो गया';

  @override
  String get accLogOutThisDeviceQ => 'इस डिवाइस से लॉग आउट करें?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device से लॉग आउट करें?';
  }

  @override
  String get accLogOutOneBody => 'इसे इस्तेमाल करने वाले को फिर से लॉग इन करना होगा।';

  @override
  String get accDeviceLoggedOut => 'वह डिवाइस लॉग आउट हो गया।';

  @override
  String accLogOutOthersQ(int count) {
    return '$count दूसरे डिवाइस से लॉग आउट करें?';
  }

  @override
  String get accLogOutOthersBody => 'उन्हें इस्तेमाल करने वालों को फिर से लॉग इन करना होगा। आप यहां लॉग इन रहेंगे।';

  @override
  String get accLoggedOutOthersDone => 'बाकी सभी डिवाइस से लॉग आउट हो गया।';

  @override
  String get accLogOutEverywhereQ => 'हर जगह से लॉग आउट करें?';

  @override
  String get accLogOutEverywhereBody => 'हर डिवाइस पर, इस पर भी, फिर से लॉग इन करना होगा।';

  @override
  String get accLoggedOutEverywhere => 'हर जगह से लॉग आउट हो गया';

  @override
  String get accSessionsIntro => 'कोई डिवाइस पहचान में नहीं आ रहा? उसे लॉग आउट करें और अपना पासवर्ड बदलें।';

  @override
  String get accLogOutAllOthers => 'बाकी सभी डिवाइस से लॉग आउट करें';

  @override
  String get accLogOutEverywhere => 'हर जगह से लॉग आउट करें';

  @override
  String get accActiveNow => 'अभी चालू';

  @override
  String accLastUsed(String ago) {
    return 'आखिरी बार $ago इस्तेमाल हुआ';
  }

  @override
  String get accThisDevice => 'यह डिवाइस';

  @override
  String accLogOutDevice(String device) {
    return '$device से लॉग आउट करें';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins कॉइन';
  }

  @override
  String get accEarningPaused => 'आपके अकाउंट पर कॉइन कमाना फ़िलहाल रुका हुआ है।';

  @override
  String get accCheckinDuplicate => 'आज की चेक-इन हो चुकी है।';

  @override
  String get accCheckinNothing => 'अभी चेक-इन पर कोई कॉइन नहीं मिल रहे।';

  @override
  String get accEarnCheckin => 'रोज़ चेक-इन करें। लगातार करते रहें और बोनस पाएं।';

  @override
  String get accEarnGamePlay => 'लॉग इन रहते हुए कोई भी गेम पूरा करें।';

  @override
  String get accEarnGameWin => 'किसी गेम में नया लेवल पार करें, या आज का गेम खेलें।';

  @override
  String get accEarnGameBadge => 'गेम का बैज जीतें। हर बैज पर एक बार कॉइन मिलते हैं।';

  @override
  String get accEarnInvite => 'जब आपका दोस्त आपके लिंक से जुड़कर अपना नंबर सत्यापित करे, तब कॉइन मिलते हैं।';

  @override
  String get accPlay => 'खेलें';

  @override
  String get accSeeGames => 'गेम देखें';

  @override
  String get accInvite => 'बुलाएं';

  @override
  String get accTabEarn => 'कमाएं';

  @override
  String get accTabHistory => 'हिस्ट्री';

  @override
  String get accTabInvite => 'दोस्तों को बुलाएं';

  @override
  String get accRulesNote =>
      'कॉइन पैसा नहीं हैं। इन्हें कैश नहीं कराया जा सकता और न ही किसी और को भेजा जा सकता है। हर तरीके से रोज़ की तय सीमा तक ही कॉइन मिलते हैं।';

  @override
  String accRulesNoteExpiry(int days) {
    return 'कॉइन पैसा नहीं हैं। इन्हें कैश नहीं कराया जा सकता और न ही किसी और को भेजा जा सकता है। कमाने के $days दिन बाद ये खत्म हो जाते हैं, सबसे पुराने पहले। हर तरीके से रोज़ की तय सीमा तक ही कॉइन मिलते हैं।';
  }

  @override
  String get accPausedBody => 'आपके कॉइन आपके पास ही रहेंगे। अगर आपको लगता है कि यह गलती है, तो सपोर्ट से संपर्क करें।';

  @override
  String get accWaysToEarn => 'कमाने के तरीके';

  @override
  String get accNoWaysToEarn => 'अभी कमाने का कोई तरीका नहीं है';

  @override
  String get accNoWaysToEarnBody => 'जल्द फिर देखें: कॉइन कमाने के नए तरीके आने वाले हैं।';

  @override
  String accYourCoinsLabel(String amount) {
    return 'आपके कॉइन: $amount';
  }

  @override
  String get accYourCoins => 'आपके कॉइन';

  @override
  String accEarnedTotal(String amount) {
    return 'कुल $amount कमाए';
  }

  @override
  String accStreakDays(int days) {
    return 'लगातार $days दिन';
  }

  @override
  String get accStartStreak => 'स्ट्रीक शुरू करें';

  @override
  String accStreakLabel(int days, int length) {
    return 'स्ट्रीक: $length में से $days दिन';
  }

  @override
  String get accCheckinOff => 'रोज़ाना चेक-इन अभी बंद है।';

  @override
  String get accCheckedInToday => 'आज चेक-इन हो गया';

  @override
  String accCheckinButton(int coins) {
    return 'चेक-इन करें · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'स्ट्रीक के $dayवें दिन $coins कॉइन मिलते हैं।';
  }

  @override
  String get accPerBadge => 'हर बैज पर';

  @override
  String accUsedToday(int used, int cap) {
    return 'आज $cap में से $used';
  }

  @override
  String get accDoneToday => 'आज हो गया';

  @override
  String get accNoCoinsYet => 'अभी कोई कॉइन नहीं';

  @override
  String get accNoCoinsYetBody => 'अपने पहले कॉइन कमाने के लिए आज चेक-इन करें, कोई गेम खेलें या किसी दोस्त को बुलाएं।';

  @override
  String get accCoins => 'कॉइन';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site टीम द्वारा';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'हर उस दोस्त के लिए $coins कॉइन, जो आपके लिंक से जुड़कर $days दिन के अंदर अपना मोबाइल नंबर सत्यापित करे।';
  }

  @override
  String get accInvitePaused => 'दोस्तों को बुलाने का इनाम अभी रुका हुआ है। दोस्त फिर भी आपके लिंक से जुड़ सकते हैं।';

  @override
  String get accYourInvites => 'आपके बुलाए दोस्त';

  @override
  String get accNoInvites => 'अभी कोई नहीं। जो दोस्त आपके लिंक से जुड़ेंगे, वे यहां दिखेंगे।';

  @override
  String accInviteJoined(String ago) {
    return '$ago जुड़े';
  }

  @override
  String get accInviteWaiting => 'उनके नंबर सत्यापित करने का इंतज़ार है';

  @override
  String accInviteShareText(String site, String link) {
    return 'मैं $site पर अपने आस-पास नौकरियां, घर और अच्छी डील ढूंढता हूं। यह मुफ़्त है। मेरे लिंक से जुड़ें: $link';
  }

  @override
  String get accLinkCopied => 'लिंक कॉपी हो गया';

  @override
  String get accCouldNotOpen => 'यह खुल नहीं सका। इसकी जगह लिंक कॉपी कर लें।';

  @override
  String accInviteCode(String code) {
    return 'कोड $code';
  }

  @override
  String get accCopied => 'कॉपी हो गया';

  @override
  String get accCopy => 'कॉपी करें';

  @override
  String accJoinMeOn(String site) {
    return '$site पर मेरे साथ जुड़ें';
  }

  @override
  String get jobsApplyTitle => 'आवेदन करें';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'सिर्फ़ $role अकाउंट से आवेदन किया जा सकता है';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'आपने $role के रूप में साइन इन किया है।';
  }

  @override
  String jobsResumeType(String types) {
    return '$types फ़ाइल ही लगाएं।';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'फ़ाइल ज़्यादा से ज़्यादा $mb MB की हो सकती है।';
  }

  @override
  String get jobsResumeEmpty => 'फ़ाइल खाली है।';

  @override
  String get jobsApplicationSent => 'आवेदन भेज दिया गया';

  @override
  String get jobsAnswerThis => 'इस सवाल का जवाब दें।';

  @override
  String get jobsResume => 'रिज़्यूमे';

  @override
  String jobsUploadingFile(String name) {
    return '$name अपलोड हो रहा है';
  }

  @override
  String get jobsUploadResume => 'रिज़्यूमे अपलोड करें (ज़रूरी नहीं)';

  @override
  String get jobsCoverNoteName => 'कवर नोट';

  @override
  String get jobsCoverNoteLabel => 'कवर नोट (ज़रूरी नहीं)';

  @override
  String get jobsCoverNoteHint => 'आप इस नौकरी के लिए सही क्यों हैं?';

  @override
  String get jobsSendApplication => 'आवेदन भेजें';

  @override
  String get jobsSending => 'भेजा जा रहा है';

  @override
  String get jobsYourAnswerName => 'अपना जवाब';

  @override
  String get jobsYes => 'हां';

  @override
  String get jobsNo => 'नहीं';

  @override
  String get jobsVerifiedCompany => 'सत्यापित कंपनी';

  @override
  String get jobsClosed => 'बंद';

  @override
  String jobsAppliedCount(int count) {
    return '$count ने आवेदन किया';
  }

  @override
  String get jobsLocation => 'जगह';

  @override
  String get jobsJobType => 'नौकरी का प्रकार';

  @override
  String get jobsWorkMode => 'काम का तरीका';

  @override
  String get jobsExperience => 'अनुभव';

  @override
  String get jobsEducation => 'पढ़ाई';

  @override
  String get jobsOpenings => 'खाली पद';

  @override
  String get jobsHiring => 'भर्ती';

  @override
  String get jobsNoLongerTaking => 'अब आवेदन नहीं लिए जा रहे';

  @override
  String get jobsSkills => 'स्किल';

  @override
  String get jobsAboutJob => 'नौकरी के बारे में';

  @override
  String get jobsRequirements => 'ज़रूरतें';

  @override
  String get jobsResponsibilities => 'ज़िम्मेदारियां';

  @override
  String get jobsPerks => 'आपको क्या मिलेगा';

  @override
  String get jobsDocuments => 'साथ लाने वाले दस्तावेज़';

  @override
  String get jobsDocumentsNote => 'इन्हें इंटरव्यू या जॉइनिंग पर दिखाएं। उससे पहले कॉपी न भेजें और पैसे न दें।';

  @override
  String get jobsInterviewSteps => 'इंटरव्यू कैसे होगा';

  @override
  String get jobsBenefits => 'फ़ायदे';

  @override
  String get jobsSimilarJobs => 'मिलती-जुलती नौकरियां';

  @override
  String get jobsSaved => 'नौकरी सेव हो गई';

  @override
  String get jobsRemovedFromSaved => 'सेव की गई सूची से हटा दिया';

  @override
  String get jobsRemoveFromSaved => 'सेव की गई सूची से हटाएं';

  @override
  String get jobsSaveJob => 'नौकरी सेव करें';

  @override
  String get jobsApplyNow => 'अभी आवेदन करें';

  @override
  String get jobsApplicationsClosed => 'आवेदन बंद हैं';

  @override
  String get jobsFindNext => 'अपनी अगली नौकरी ढूंढें';

  @override
  String get jobsSearchHint => 'नौकरी का नाम, स्किल या कंपनी';

  @override
  String get jobsClearSearch => 'खोज साफ़ करें';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count नौकरियां', one: '$count नौकरी', zero: '$count नौकरियां');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'कोई नौकरी नहीं मिली';

  @override
  String get jobsNoMatchBody => 'कम फ़िल्टर लगाएं या कुछ और खोजें।';

  @override
  String get jobsAppsForSeekers => 'आवेदन सिर्फ़ नौकरी ढूंढने वालों के लिए हैं';

  @override
  String get jobsAppsForSeekersBody => 'आपने बिज़नेस अकाउंट से साइन इन किया है। अपने आवेदन देखने के लिए नौकरी ढूंढने वाले अकाउंट से लॉग इन करें।';

  @override
  String get jobsTrackEvery => 'जिन नौकरियों पर आवेदन किया, सबकी खबर यहां रखें';

  @override
  String get jobsAll => 'सभी';

  @override
  String get jobsNothingInList => 'इस सूची में कुछ नहीं है';

  @override
  String get jobsTryAnotherStage => 'कोई और स्टेज चुनें।';

  @override
  String get jobsNoApplications => 'अभी तक कोई आवेदन नहीं';

  @override
  String get jobsNoApplicationsBody => 'किसी नौकरी पर आवेदन करें और हर कदम यहां देखें: देखा गया, शॉर्टलिस्ट, इंटरव्यू, नौकरी मिली।';

  @override
  String get jobsFindJobs => 'नौकरियां ढूंढें';

  @override
  String get jobsMyApplications => 'मेरे आवेदन';

  @override
  String get jobsWithdrawQ => 'अपना आवेदन वापस लेना है?';

  @override
  String jobsWithdrawBody(String title) {
    return 'फिर $title के लिए आप पर विचार नहीं होगा। इसे वापस नहीं बदला जा सकता।';
  }

  @override
  String get jobsKeepIt => 'रहने दें';

  @override
  String get jobsWithdraw => 'वापस लें';

  @override
  String get jobsWithdrawn => 'आवेदन वापस ले लिया गया';

  @override
  String get jobsRejectedNote => 'इस बार चयन नहीं हुआ। कंपनी ने दूसरे उम्मीदवारों को चुना है।';

  @override
  String get jobsWithdrewNote => 'आपने यह आवेदन वापस ले लिया है।';

  @override
  String jobsAppliedAgo(String ago) {
    return 'आवेदन किया: $ago';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return 'अपडेट: $ago';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'स्टेज: $stage';
  }

  @override
  String get companyCity => 'शहर';

  @override
  String get companyTypeCity => 'शहर का नाम लिखें';

  @override
  String companyClearFilter(String label) {
    return '$label हटाएं';
  }

  @override
  String get companyIntro => 'कंपनियों की प्रोफ़ाइल और खुली नौकरियां। सीधे आवेदन करें, बिल्कुल मुफ़्त।';

  @override
  String get companyNameHint => 'कंपनी का नाम';

  @override
  String get companyIndustry => 'इंडस्ट्री';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कंपनियां मिलीं',
      one: '$count कंपनी मिली',
      zero: '$count कंपनियां मिलीं',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'अभी भर्ती कर रहीं कंपनियां';

  @override
  String get companiesNoMatch => 'कोई कंपनी नहीं मिली';

  @override
  String get companiesNoneYet => 'अभी कोई कंपनी नहीं';

  @override
  String get companiesNoMatchBody => 'छोटा नाम लिखें या कम फ़िल्टर लगाएं।';

  @override
  String get companiesNoneYetBody => 'कंपनियां जुड़ते ही यहां दिखेंगी।';

  @override
  String get companiesClearAll => 'सारे फ़िल्टर हटाएं';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खुली नौकरियां',
      one: '$count खुली नौकरी',
      zero: '$count खुली नौकरियां',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'कंपनी';

  @override
  String companyCouldNotOpen(String url) {
    return '$url नहीं खुल सका';
  }

  @override
  String get companySize => 'कंपनी का आकार';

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
      other: '$count नौकरियां पोस्ट कीं',
      one: '$count नौकरी पोस्ट की',
      zero: '$count नौकरियां पोस्ट कीं',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name के बारे में';
  }

  @override
  String companyNoDescription(String name) {
    return '$name ने अभी तक कोई जानकारी नहीं जोड़ी है।';
  }

  @override
  String get companyMission => 'मिशन';

  @override
  String get companyBenefits => 'फ़ायदे';

  @override
  String companyJobsAt(String name) {
    return '$name में नौकरियां';
  }

  @override
  String get companyNoOpenJobs => 'अभी कोई खुली नौकरी नहीं';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name की नई नौकरियां यहां और नौकरियों वाले पेज पर दिखेंगी।';
  }

  @override
  String get companyBrowseAllJobs => 'सारी नौकरियां देखें';

  @override
  String blogMinRead(int n) {
    return '$n मिनट में पढ़ें';
  }

  @override
  String get blogAll => 'सभी';

  @override
  String get blogIntro => 'नौकरी की तलाश, पैसे और रोज़ के काम से जुड़ी काम की बातें।';

  @override
  String get blogSearchHint => 'ब्लॉग में खोजें';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पोस्ट', one: '$count पोस्ट');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'ब्लॉग';

  @override
  String get blogEmptyTitle => 'यहां अभी कोई पोस्ट नहीं';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" के लिए कुछ नहीं मिला। छोटा शब्द आज़माएं या कोई कैटेगरी देखें।';
  }

  @override
  String get blogEmptyBody => 'कोई कैटेगरी देखें या सारी पोस्ट देखें।';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार पढ़ा गया', one: '$count बार पढ़ा गया');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'अक्सर पूछे जाने वाले सवाल';

  @override
  String get blogWrittenBy => 'लेखक';

  @override
  String get blogReadNext => 'आगे पढ़ें';

  @override
  String get gamesIntro => 'दिमाग, शब्द, याददाश्त और सामान्य ज्ञान के मुफ़्त गेम। जैसे-जैसे आगे बढ़ेंगे, लेवल मुश्किल होते जाएंगे।';

  @override
  String get gamesAll => 'सारे गेम';

  @override
  String get gamesTitle => 'गेम';

  @override
  String get gamesEmptyTitle => 'यहां अभी कोई गेम नहीं';

  @override
  String get gamesEmptyBody => 'कोई और कैटेगरी देखें।';

  @override
  String get gamesCoins => 'कॉइन';

  @override
  String get gamesDayStreak => 'दिन की स्ट्रीक';

  @override
  String get gamesPlayToday => 'स्ट्रीक बनाए रखने के लिए आज खेलें';

  @override
  String get gamesBestStreak => 'सबसे लंबी स्ट्रीक';

  @override
  String get gamesPlays => 'बार खेला';

  @override
  String get gamesGuestPitch => 'स्ट्रीक बनाए रखने, कॉइन कमाने और लीडरबोर्ड में आने के लिए लॉग इन करें।';

  @override
  String gamesDaily(String date) {
    return 'आज का चैलेंज · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count बार खेला गया';
  }

  @override
  String gamesBest(String score) {
    return 'बेस्ट $score';
  }

  @override
  String get gamesGame => 'गेम';

  @override
  String get gamesSeeAll => 'सारे गेम देखें';

  @override
  String gamesYourBest(String score) {
    return 'आपका बेस्ट $score';
  }

  @override
  String get gamesNotAvailable => 'यह गेम अभी उपलब्ध नहीं है';

  @override
  String get gamesTryAnother => 'अभी कोई दूसरा गेम खेलें।';

  @override
  String get gamesPlay => 'खेलें';

  @override
  String get gamesOpensInTab => 'ऐप के अंदर ही ब्राउज़र टैब में खुलेगा।';

  @override
  String get toolsCouldNotOpenPage => 'यह पेज नहीं खुल सका। फिर से कोशिश करें।';

  @override
  String get toolsTool => 'टूल';

  @override
  String get toolsSeeAll => 'सारे टूल देखें';

  @override
  String get toolsNotAvailable => 'यह टूल अभी उपलब्ध नहीं है';

  @override
  String get toolsNotAvailableBody => 'इसे अपडेट किया जा रहा है। अभी कोई दूसरा टूल इस्तेमाल करें।';

  @override
  String get toolsOpen => 'टूल खोलें';

  @override
  String get toolsAllChip => 'सभी';

  @override
  String get toolsIntro => 'कैलकुलेटर, कन्वर्टर, टेक्स्ट, इमेज और डेवलपर टूल। साइन-अप की ज़रूरत नहीं।';

  @override
  String get toolsSearchHint => 'टूल खोजें, जैसे EMI या GST';

  @override
  String get toolsMostUsed => 'सबसे ज़्यादा इस्तेमाल होने वाले';

  @override
  String toolsResultsFor(String term) {
    return '“$term” के नतीजे';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” के नतीजे · $count';
  }

  @override
  String get toolsAll => 'सारे टूल';

  @override
  String toolsAllCount(int count) {
    return 'सारे टूल · $count';
  }

  @override
  String get toolsTitle => 'मुफ़्त टूल';

  @override
  String get toolsEmptyTitle => 'यहां कोई टूल नहीं';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" के लिए अभी कोई टूल नहीं है। कोई और शब्द आज़माएं या कोई कैटेगरी देखें।';
  }

  @override
  String get toolsEmptyBody => 'इसकी जगह कोई कैटेगरी देखें।';

  @override
  String toolsUseCount(String count) {
    return '$count बार इस्तेमाल हुआ';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url नहीं खुल सका';
  }

  @override
  String get infoOfficialSource => 'आधिकारिक स्रोत';

  @override
  String infoGovNotice(String site) {
    return '$site एक निजी प्लेटफ़ॉर्म है और किसी भी सरकारी संस्था का प्रतिनिधित्व नहीं करता। यह जानकारी सिर्फ़ सामान्य मार्गदर्शन के लिए है; ताज़ा नियमों के लिए आधिकारिक स्रोत ज़रूर देखें।';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'आधिकारिक स्रोत: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'अस्वीकरण और सारे आधिकारिक स्रोत';

  @override
  String get homeSearch => 'खोजें';

  @override
  String get homeNotifications => 'सूचनाएं';

  @override
  String homeNotificationsUnread(int count) {
    return 'सूचनाएं, $count अनपढ़ी';
  }

  @override
  String get homeGuestTitle => 'आपके आस-पास नौकरियां, घर और बढ़िया डील';

  @override
  String homeGoodMorning(String name) {
    return 'सुप्रभात, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'शुभ संध्या, $name';
  }

  @override
  String get homeWhatsNew => 'देखिए आज क्या नया है।';

  @override
  String homeWhatsNewIn(String city) {
    return 'देखिए आज $city में आपके लिए क्या नया है।';
  }

  @override
  String get homeLatestJobs => 'नई नौकरियां';

  @override
  String homeJobsIn(String city) {
    return '$city में नौकरियां';
  }

  @override
  String get homeAllJobs => 'सारी नौकरियां';

  @override
  String get homeFreshAds => 'नए विज्ञापन';

  @override
  String get homeFreshAdsNear => 'आपके आस-पास के नए विज्ञापन';

  @override
  String get homeSeeAll => 'सब देखें';

  @override
  String get homePickCity => 'शहर चुनें';

  @override
  String get homeOneAccount => 'एक मुफ़्त अकाउंट';

  @override
  String get homeOneAccountBody => 'नौकरियों पर आवेदन करें, विज्ञापन सेव करें और बेचने वालों से चैट करें।';

  @override
  String get homeNothingYet => 'यहां अभी कुछ नहीं है';

  @override
  String get homeHeroLine1 => 'काम भी।';

  @override
  String get homeHeroLine2 => 'सामान भी।';

  @override
  String get homeHeroLine3 => 'सब पास में।';

  @override
  String get homeHeroSub => 'आपके पास की नौकरियां, रोज़ का काम और अच्छी डील।';

  @override
  String get homeSearchHint => 'घर, नौकरी, कार, फ़ोन खोजें…';

  @override
  String get homeExplore => 'कैटेगरी देखें';

  @override
  String get homeLocalWork => 'आज का काम: रोज़ का काम';

  @override
  String get homeAllLocalWork => 'सारा लोकल काम';

  @override
  String get homeTrustTitle => 'भारत का भरोसेमंद लोकल बाज़ार';

  @override
  String get homeTrust1Title => 'वेरिफ़ाइड लोग';

  @override
  String get homeTrust1 => 'हर पोस्ट पर जांचे गए फ़ोन नंबर और कंपनियां दिखती हैं।';

  @override
  String get homeTrust2Title => 'नंबर दिए बिना चैट';

  @override
  String get homeTrust2 => 'पहले QuikJob के अंदर बात करें; नंबर तभी दें जब आप चाहें।';

  @override
  String get homeTrust3Title => 'पोस्ट करना हमेशा मुफ़्त';

  @override
  String get homeTrust3 => 'नौकरी, रोज़ का काम और विज्ञापन, एक मिनट में बिना किसी खर्च के।';

  @override
  String get tfTitle => 'टू-स्टेप वेरिफ़िकेशन';

  @override
  String get tfAppBody => 'अपना ऑथेंटिकेटर ऐप खोलें और इस अकाउंट के लिए दिख रहा 6 अंकों का कोड डालें।';

  @override
  String get tfBackupBody => 'इसे चालू करते समय सेव किए गए बैकअप कोड में से एक डालें। हर कोड एक ही बार चलता है।';

  @override
  String get tfAppLabel => 'ऐप वाला कोड';

  @override
  String get tfBackupLabel => 'बैकअप कोड';

  @override
  String get tfUseBackup => 'फ़ोन खो गया? बैकअप कोड इस्तेमाल करें';

  @override
  String get tfUseApp => 'ऑथेंटिकेटर ऐप से कोड डालें';

  @override
  String get tfExpiredTitle => 'फिर से लॉग इन करें';

  @override
  String get tfExpiredBody => 'इस लॉग इन में बहुत देर हुई या कई बार गलत कोड डाला गया। नया मौका पाने के लिए अपनी जानकारी फिर से डालें।';

  @override
  String get tfBackToLogin => 'लॉग इन पर वापस जाएँ';

  @override
  String get valSecondFactor => 'ऑथेंटिकेटर ऐप का 6 अंकों का कोड या बैकअप कोड डालें।';

  @override
  String get valTotp => 'ऐप का 6 अंकों का कोड डालें।';

  @override
  String get tfPitch => 'हर लॉग इन पर आपके फ़ोन का एक कोड, ताकि सिर्फ़ पासवर्ड से कोई अंदर न आ सके।';

  @override
  String get tfOnTitle => 'टू-स्टेप वेरिफ़िकेशन चालू है';

  @override
  String get tfOffTitle => 'टू-स्टेप वेरिफ़िकेशन बंद है';

  @override
  String get tfOffBody =>
      'किसी मुफ़्त ऑथेंटिकेटर ऐप से इसे चालू करें। किसी को आपका पासवर्ड पता चल भी जाए, तो आपके फ़ोन के बिना वह लॉग इन नहीं कर पाएगा।';

  @override
  String get tfUnavailable => 'टू-स्टेप वेरिफ़िकेशन अभी उपलब्ध नहीं है। कुछ देर बाद फिर देखें।';

  @override
  String get tfTurnOn => 'चालू करें';

  @override
  String get tfTurnOff => 'बंद करें';

  @override
  String get tfTurnedOff => 'टू-स्टेप वेरिफ़िकेशन बंद हो गया।';

  @override
  String get tfAppRow => 'ऑथेंटिकेटर ऐप';

  @override
  String tfOnSince(String when) {
    return '$when चालू किया। हर लॉग इन पर इसका कोड माँगा जाता है।';
  }

  @override
  String get tfBackupRow => 'बैकअप कोड';

  @override
  String tfCodesLeft(int n) {
    return '$n कोड अभी बाकी हैं।';
  }

  @override
  String get tfNoneLeft => 'कोई कोड बाकी नहीं। अभी नए कोड लें।';

  @override
  String get tfNewCodes => 'नए बैकअप कोड';

  @override
  String get tfOffWarning => 'तब आपका अकाउंट सिर्फ़ पासवर्ड या लॉग इन कोड से सुरक्षित रहेगा।';

  @override
  String get tfSetupTitle => 'अपना ऑथेंटिकेटर ऐप सेट करें';

  @override
  String get tfStep1 => 'एक ऑथेंटिकेटर ऐप इंस्टॉल करें';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator या Authy, Play Store और App Store पर मुफ़्त।';

  @override
  String tfStep2(String site) {
    return 'ऐप में $site जोड़ें';
  }

  @override
  String get tfStep2Body => 'ऐप खोलने के लिए बटन दबाएँ। अगर न खुले, तो की कॉपी करके ऐप में खुद डालें।';

  @override
  String get tfOpenApp => 'ऑथेंटिकेटर ऐप में खोलें';

  @override
  String get tfNoApp => 'कोई ऑथेंटिकेटर ऐप नहीं मिला। Play Store से एक इंस्टॉल करें, फिर दोबारा कोशिश करें।';

  @override
  String get tfKeyLabel => 'की';

  @override
  String get tfCopyKey => 'की कॉपी करें';

  @override
  String get tfKeyCopied => 'की कॉपी हो गई';

  @override
  String get tfStep3 => 'ऐप में दिख रहा 6 अंकों का कोड डालें';

  @override
  String get tfSaveTitle => 'अपने बैकअप कोड सेव करें';

  @override
  String get tfSaveBody =>
      'फ़ोन खो जाए तो इनमें से हर कोड से एक बार लॉग इन कर सकते हैं। इन्हें किसी सुरक्षित जगह रखें, जैसे पासवर्ड मैनेजर या प्रिंट की हुई कॉपी। ये दोबारा नहीं दिखाए जाएँगे।';

  @override
  String get tfCopyAll => 'सब कॉपी करें';

  @override
  String get tfCodesCopied => 'बैकअप कोड कॉपी हो गए';

  @override
  String get tfSaved => 'मैंने सेव कर लिए';

  @override
  String get tfConfirmOffTitle => 'टू-स्टेप वेरिफ़िकेशन बंद करें';

  @override
  String get tfConfirmOffBody => 'यह आप ही हैं, यह पक्का करने के लिए ऑथेंटिकेटर ऐप का कोड या बैकअप कोड डालें।';

  @override
  String get tfConfirmNewTitle => 'नए बैकअप कोड लें';

  @override
  String get tfConfirmNewBody => 'आपके पुराने बैकअप कोड काम करना बंद कर देंगे। ऑथेंटिकेटर ऐप का कोड या कोई बैकअप कोड डालें।';

  @override
  String get tfConfirmLabel => 'ऐप कोड या बैकअप कोड';

  @override
  String pnTitle(int percent) {
    return 'आपकी प्रोफ़ाइल $percent% पूरी है';
  }

  @override
  String pnNext(String step) {
    return 'अगला कदम: $step';
  }

  @override
  String get pnNotNow => 'अभी नहीं';

  @override
  String get pnFinish => 'अपनी प्रोफ़ाइल पूरी करें';

  @override
  String get pnPhone => 'अपना मोबाइल नंबर वेरिफ़ाई करें';

  @override
  String get pnPhoneHint => 'खरीदार और नौकरी देने वाले वेरिफ़ाइड नंबर पर भरोसा करते हैं।';

  @override
  String get pnPhoto => 'प्रोफ़ाइल फ़ोटो लगाएँ';

  @override
  String get pnPhotoHint => 'फ़ोटो से चैट ज़्यादा भरोसेमंद लगती है।';

  @override
  String get pnCity => 'अपना शहर चुनें';

  @override
  String get pnCityHint => 'हम पहले आपके पास की नौकरियाँ और विज्ञापन दिखाते हैं।';

  @override
  String get pnHeadline => 'एक लाइन में अपना परिचय लिखें';

  @override
  String get pnHeadlineHint => 'एक लाइन, जैसे \"ड्राइवर, 5 साल\"।';

  @override
  String get pnAbout => 'अपने बारे में कुछ लाइनें लिखें';

  @override
  String get pnAboutHint => 'आपका काम, हुनर या आप क्या बेचते हैं।';

  @override
  String get pnEmail => 'अपना ईमेल वेरिफ़ाई करें';

  @override
  String get pnEmailHint => 'अपडेट के लिए और अकाउंट वापस पाने के लिए।';

  @override
  String get pnPassword => 'पासवर्ड बनाएँ';

  @override
  String get pnPasswordHint => 'कोड का इंतज़ार किए बिना लॉग इन करें।';

  @override
  String get accTabShop => 'खर्च करें';

  @override
  String get shopTitle => 'अपने कॉइन खर्च करें';

  @override
  String get shopIntro => 'कॉइन से ऐप में कुछ दिनों के लिए खास सुविधाएँ मिलती हैं। इनकी कोई पैसे वाली कीमत नहीं है।';

  @override
  String shopBalance(String coins) {
    return 'आपके पास $coins कॉइन हैं';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिन', one: '$days दिन');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price कॉइन';
  }

  @override
  String shopUse(String price) {
    return '$price कॉइन लगाएँ';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(coins, locale: localeName, other: '$coins कॉइन और चाहिए', one: '$coins कॉइन और चाहिए');
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'अभी दुकान में कुछ नहीं है';

  @override
  String get shopEmptyBody => 'थोड़ी देर बाद देखें।';

  @override
  String get shopOnNow => 'अभी चालू';

  @override
  String shopAdFreeUntil(String date) {
    return '$date तक कोई विज्ञापन नहीं दिखेगा';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'बूस्ट: $title, $date तक';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price कॉइन खर्च करें?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$name, $days के लिए।';
  }

  @override
  String shopConfirmAd(String title) {
    return 'विज्ञापन: $title';
  }

  @override
  String get shopConfirmNote => 'खर्च किए गए कॉइन वापस नहीं मिलते।';

  @override
  String get shopSpend => 'कॉइन खर्च करें';

  @override
  String shopDoneBoost(String date) {
    return 'आपका विज्ञापन $date तक बूस्ट है।';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date तक कोई विज्ञापन नहीं दिखेगा।';
  }

  @override
  String get shopPickAd => 'बूस्ट के लिए विज्ञापन चुनें';

  @override
  String get shopNoLiveAds => 'कोई चालू विज्ञापन नहीं';

  @override
  String get shopNoLiveAdsBody => 'सिर्फ़ चालू विज्ञापन ही बूस्ट हो सकता है। पहले एक पोस्ट करें।';

  @override
  String shopBoosting(String title) {
    return 'बूस्ट होगा: $title';
  }

  @override
  String get shopPickAnother => 'दूसरा चुनें';

  @override
  String get adsBoost => 'बूस्ट करें';

  @override
  String adsBoostedUntil(String date) {
    return '$date तक बूस्ट';
  }

  @override
  String get adsFeatured => 'फ़ीचर्ड';

  @override
  String accSpentAgo(String ago) {
    return 'दुकान में खर्च · $ago';
  }

  @override
  String get alertsJobTitle => 'जॉब अलर्ट';

  @override
  String get alertsAdTitle => 'सेव की गई खोजें';

  @override
  String get alertsCreate => 'अलर्ट बनाएं';

  @override
  String get alertsSaveSearch => 'खोज सेव करें';

  @override
  String get alertsCreateJobTitle => 'जॉब अलर्ट बनाएं';

  @override
  String get alertsSaveSearchTitle => 'यह खोज सेव करें';

  @override
  String get alertsJobHint => 'इन फ़िल्टर से मिलती नई नौकरियां आने पर हम आपको बताएंगे।';

  @override
  String get alertsAdHint => 'इस खोज से मिलते नए विज्ञापन आने पर हम आपको बताएंगे।';

  @override
  String get alertsNameLabel => 'नाम';

  @override
  String get alertsNameField => 'नाम';

  @override
  String get alertsHowOftenLabel => 'कितनी बार';

  @override
  String get alertsJobCreated => 'जॉब अलर्ट बन गया';

  @override
  String get alertsSearchSaved => 'खोज सेव हो गई';

  @override
  String get alertsAllJobs => 'सभी नौकरियां';

  @override
  String get alertsAllAds => 'सभी विज्ञापन';

  @override
  String get alertsForSeekers => 'जॉब अलर्ट नौकरी खोजने वालों के लिए हैं';

  @override
  String get alertsForSeekersBody => 'आप बिज़नेस अकाउंट से लॉग इन हैं। जॉब अलर्ट पाने के लिए नौकरी खोजने वाले अकाउंट से लॉग इन करें।';

  @override
  String get alertsJobEmpty => 'अभी कोई जॉब अलर्ट नहीं';

  @override
  String get alertsJobEmptyBody => 'नौकरियां खोजें, फिर “अलर्ट बनाएं” दबाएं। नई नौकरियां मिलने पर हम आपको बताएंगे।';

  @override
  String get alertsAdEmpty => 'कोई सेव की गई खोज नहीं';

  @override
  String get alertsAdEmptyBody => 'विज्ञापन खोजें, फिर “खोज सेव करें” दबाएं। कुछ नया मिलने पर हम आपको बताएंगे।';

  @override
  String get alertsSearchAds => 'विज्ञापन खोजें';

  @override
  String alertsLastSent(String date) {
    return 'आख़िरी अलर्ट $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date को सेव किया';
  }

  @override
  String alertsOnFor(String name) {
    return '$name के अलर्ट';
  }

  @override
  String alertsDelete(String name) {
    return '$name हटाएं';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” हटाएं?';
  }

  @override
  String get alertsDeleteBody => 'इसके अलर्ट आने बंद हो जाएंगे।';

  @override
  String get alertsDeleted => 'हटा दिया';

  @override
  String get alertsJobMatches => 'मिलती नौकरियां';

  @override
  String get alertsAdMatches => 'मिलते विज्ञापन';

  @override
  String get alertsNoMatches => 'अभी कुछ नहीं मिला';

  @override
  String get alertsNoMatchesBody => 'कुछ नया आने पर हम आपको बताएंगे।';

  @override
  String get jobsNeverPay => 'नौकरी पाने के लिए कभी पैसे न दें। असली नियोक्ता फ़ीस, डिपॉज़िट या यूनिफ़ॉर्म का पैसा नहीं मांगते।';

  @override
  String get gamesEarnTitle => 'खेलें और कॉइन कमाएँ';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'हर पूरे किए गेम पर +$coins कॉइन (दिन में $cap गेम तक)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'नया लेवल या डेली चैलेंज पूरा करने पर +$coins कॉइन';
  }

  @override
  String get gamesEarnBadge => 'बैज जीतने पर एक्स्ट्रा कॉइन';

  @override
  String get gamesEarnSpend => 'कॉइन पैसे नहीं हैं। इन्हें ऐप में विज्ञापन-मुक्त समय और अपने विज्ञापन बूस्ट करने में इस्तेमाल करें।';

  @override
  String get gamesEarnShop => 'कॉइन से क्या मिलता है';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins कॉइन';
  }

  @override
  String get toolsBreakTitle => 'थोड़ा ब्रेक लें: एक गेम खेलें';

  @override
  String get toolsBreakTitleEarn => 'थोड़ा ब्रेक लें: गेम खेलें और कॉइन कमाएँ';

  @override
  String get toolsBreakBody => 'छोटे वर्ड, मेमोरी और दिमागी गेम।';

  @override
  String get bannerAdLabel => 'विज्ञापन';

  @override
  String get accountVerification => 'सत्यापन';

  @override
  String get accountReviews => 'रिव्यू';

  @override
  String get accountFeedback => 'फ़ीडबैक भेजें';

  @override
  String get verifyIntro => 'हमारी टीम आपका दस्तावेज़ जांचती है और फिर सत्यापित निशान लगाती है।';

  @override
  String get verifyNoneTitle => 'आपके खाते के लिए अभी कोई जांच नहीं है';

  @override
  String get verifyNoneText => 'पहले कोई विज्ञापन या लोकल जॉब पोस्ट करें। फिर आप यहां पहचान की जांच के लिए कह सकते हैं।';

  @override
  String get verifyCompanyFirst => 'पहले अपनी कंपनी बनाएं। फिर आप उसके कागज़ यहां भेज सकते हैं।';

  @override
  String get verifyCreateCompany => 'कंपनी बनाएं';

  @override
  String get verifyIdentityHint => 'आपके विज्ञापनों और लोकल जॉब पर आपके नाम के साथ निशान दिखता है।';

  @override
  String verifyCompanyHint(String name) {
    return '$name के लिए सत्यापित निशान दिखता है।';
  }

  @override
  String get verifySend => 'दस्तावेज़ भेजें';

  @override
  String get verifyAgain => 'फिर से भेजें';

  @override
  String get verifyWithdraw => 'वापस लें';

  @override
  String get verifyWithdrawQ => 'यह अनुरोध वापस लें?';

  @override
  String get verifyWithdrawText => 'आपके दस्तावेज़ अभी हटा दिए जाएंगे। आप उन्हें बाद में फिर भेज सकते हैं।';

  @override
  String verifyNumberEnd(String end) {
    return 'नंबर के आखिर में $end है';
  }

  @override
  String get verifyDocType => 'कौन सा दस्तावेज़?';

  @override
  String get verifyNumber => 'दस्तावेज़ पर लिखा नंबर';

  @override
  String get verifyFiles => 'दस्तावेज़ की फ़ोटो या PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, हर फ़ाइल $mb MB तक';
  }

  @override
  String get verifyAdd => 'फ़ाइल जोड़ें';

  @override
  String get verifyUploading => 'अपलोड हो रहा है';

  @override
  String verifyRemove(String name) {
    return '$name हटाएं';
  }

  @override
  String get verifyNoAadhaar => 'अपना आधार कार्ड न भेजें। हम उसे स्वीकार नहीं करते।';

  @override
  String get verifyPrivate => 'आपके दस्तावेज़ सिर्फ़ हमारी जांच टीम, सिर्फ़ इसी जांच के लिए खोल सकती है, और हर बार खोलना दर्ज होता है।';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हम जवाब के $n दिन बाद उन्हें हटा देते हैं और नंबर के सिर्फ़ आखिरी अक्षर रखते हैं।',
      one: 'हम जवाब के $n दिन बाद उन्हें हटा देते हैं और नंबर के सिर्फ़ आखिरी अक्षर रखते हैं।',
      zero: 'हम जवाब के $n दिन बाद उन्हें हटा देते हैं और नंबर के सिर्फ़ आखिरी अक्षर रखते हैं।',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'मैं सहमत हूं कि $site मेरी जानकारी जांचने के लिए इन दस्तावेज़ों का इस्तेमाल करे।';
  }

  @override
  String get verifySubmit => 'जांच के लिए भेजें';

  @override
  String get verifySent => 'भेज दिया। हमारा जवाब आपको नोटिफ़िकेशन में मिलेगा।';

  @override
  String get verifyBadge => 'पहचान सत्यापित';

  @override
  String reviewScore(int n) {
    return '5 में से $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रिव्यू', one: '$n रिव्यू', zero: '$n रिव्यू');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'ज़्यादा रिव्यू आने पर औसत दिखेगा।';

  @override
  String get reviewNone => 'अभी कोई रिव्यू नहीं';

  @override
  String get reviewWrite => 'रिव्यू लिखें';

  @override
  String get reviewEdit => 'अपना रिव्यू बदलें';

  @override
  String get reviewDelete => 'रिव्यू हटाएं';

  @override
  String get reviewDeleteQ => 'यह रिव्यू हटाएं?';

  @override
  String get reviewDeleteText => 'यह उस पेज से भी हट जाएगा जहां लोग इसे पढ़ते हैं।';

  @override
  String get reviewStars => 'आपकी रेटिंग';

  @override
  String get reviewHeading => 'टाइटल';

  @override
  String get reviewText => 'आपका रिव्यू';

  @override
  String get reviewHintCompany => 'वहां आवेदन करना या काम करना कैसा रहा? नाम और फ़ोन नंबर न लिखें।';

  @override
  String get reviewHintSeller => 'क्या चीज़ वैसी ही थी जैसी बताई गई और सौदा सही रहा? फ़ोन नंबर न लिखें।';

  @override
  String get reviewRelation => 'आप इस कंपनी को कैसे जानते हैं?';

  @override
  String get reviewSend => 'रिव्यू भेजें';

  @override
  String get reviewSentCheck => 'धन्यवाद। दिखाने से पहले हमारी टीम इसे पढ़ती है।';

  @override
  String get reviewSentLive => 'धन्यवाद। आपका रिव्यू अब दिख रहा है।';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आप इसे $n दिन तक बदल सकते हैं।',
      one: 'आप इसे $n दिन तक बदल सकते हैं।',
      zero: 'आप इसे $n दिन तक बदल सकते हैं।',
    );
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'आपका नाम नहीं दिखाया जाता।';

  @override
  String get reviewShortName => 'सिर्फ़ आपका पहला नाम और एक अक्षर दिखता है।';

  @override
  String get reviewAnswerCompany => 'कंपनी का जवाब';

  @override
  String get reviewAnswerSeller => 'बेचने वाले का जवाब';

  @override
  String get reviewAnswer => 'जवाब दें';

  @override
  String get reviewYourAnswer => 'आपका जवाब';

  @override
  String get reviewAnswerHint => 'आप एक बार जवाब दे सकते हैं। दिखाने से पहले हमारी टीम इसे पढ़ती है।';

  @override
  String get reviewReport => 'शिकायत करें';

  @override
  String get reviewReportTitle => 'इस रिव्यू में क्या गलत है?';

  @override
  String get reviewNote => 'और बताएं';

  @override
  String get reviewReported => 'धन्यवाद। हमारी टीम इसे देखेगी।';

  @override
  String get reviewWhoCompany => 'इस कंपनी में आवेदन करने वाले लोग रिव्यू लिख सकते हैं।';

  @override
  String get reviewWhoSeller => 'जिन खरीदारों को बेचने वाले ने चुना, वे सौदे का रिव्यू लिख सकते हैं।';

  @override
  String get reviewIntro => 'आपके लिखे रिव्यू, और आपके या आपकी कंपनी के बारे में रिव्यू।';

  @override
  String get reviewToWrite => 'सौदा कैसा रहा?';

  @override
  String reviewBought(String title) {
    return 'आपने $title खरीदा';
  }

  @override
  String get reviewWritten => 'आपके लिखे रिव्यू';

  @override
  String get reviewReceived => 'आपके बारे में रिव्यू';

  @override
  String get reviewWrittenNone => 'आप किसी कंपनी की नौकरी में आवेदन के बाद उसका, और सौदे के बाद बेचने वाले का रिव्यू लिख सकते हैं।';

  @override
  String get reviewReceivedNone => 'आपके या आपकी कंपनी के मंज़ूर रिव्यू यहां दिखेंगे।';

  @override
  String get reviewMore => 'और रिव्यू';

  @override
  String get feedbackIntro => 'बताएं क्या अच्छा है और क्या नहीं। इसे सिर्फ़ हमारी टीम पढ़ती है।';

  @override
  String feedbackStars(String site) {
    return 'आपको $site कैसा लगता है?';
  }

  @override
  String get feedbackText => 'आपकी बात';

  @override
  String get feedbackThanks => 'धन्यवाद। हमारी टीम हर संदेश पढ़ती है।';

  @override
  String get soldWho => 'इसे किसने खरीदा? फिर वे सौदे का रिव्यू लिख सकेंगे।';

  @override
  String get soldSkip => 'मैं नहीं बताना चाहता';

  @override
  String get valAadhaar => 'यह आधार नंबर लगता है। हम आधार स्वीकार नहीं करते। कोई और दस्तावेज़ दें।';

  @override
  String get valDocNumber => 'नंबर वैसा ही लिखें जैसा दस्तावेज़ पर है।';

  @override
  String get valDocType => 'वह दस्तावेज़ चुनें जो आप भेज रहे हैं।';

  @override
  String get valDocFiles => 'दस्तावेज़ की फ़ोटो या PDF जोड़ें।';

  @override
  String get valDocConsent => 'पहले जांच के लिए सहमति दें।';

  @override
  String get valStars => '1 से 5 स्टार चुनें।';

  @override
  String get valRelation => 'चुनें कि आप इस कंपनी को कैसे जानते हैं।';

  @override
  String get valReviewReason => 'कारण चुनें।';

  @override
  String get valReviewWrong => 'बताएं क्या गलत है।';

  @override
  String valTooShort(int n) {
    return 'कम से कम $n अक्षर लिखें।';
  }

  @override
  String get accountLimits => 'अकाउंट पर रोक';

  @override
  String get limitsIntro => 'हमारी टीम ने आपके अकाउंट पर क्या रोका है, क्यों, और कब तक।';

  @override
  String get limitsNone => 'कोई रोक नहीं';

  @override
  String get limitsNoneText => 'आप पहले की तरह पोस्ट, मैसेज और आवेदन कर सकते हैं।';

  @override
  String get limitsPaused => 'रोका गया';

  @override
  String limitsUntil(String date) {
    return '$date तक';
  }

  @override
  String get limitsUntilLifted => 'जब तक हमारी टीम इसे न हटाए';

  @override
  String limitsEndedOn(String date) {
    return '$date को खत्म';
  }

  @override
  String get limitsWhy => 'कारण';

  @override
  String get limitsTeam => 'हमारी टीम की ओर से';

  @override
  String get limitsAppealTitle => 'अपील करें';

  @override
  String get limitsAppealHint => 'हर रोक पर एक बार अपील कर सकते हैं। अपने शब्दों में बताएं कि क्या हुआ था।';

  @override
  String get limitsAppealLabel => 'आपकी अपील';

  @override
  String get limitsSend => 'अपील भेजें';

  @override
  String get limitsSent => 'अपील भेज दी गई। हमारी टीम इसे पढ़कर यहीं जवाब देगी।';

  @override
  String get limitsAnswer => 'हमारा जवाब';

  @override
  String get limitsBanner => 'आपके अकाउंट पर कुछ चीज़ें रोकी गई हैं।';

  @override
  String get limitsBannerLink => 'कारण देखें और अपील करें';

  @override
  String get coursesTitle => 'ये स्किल सीखें';

  @override
  String get coursesAll => 'सारे कोर्स';

  @override
  String get coursesOpen => 'कोर्स देखें';

  @override
  String get coursesFree => 'मुफ़्त';

  @override
  String get coursesPaidLink => 'पेड लिंक: जुड़ने पर हमें कमाई हो सकती है';

  @override
  String gateMore(String count) {
    return '$count और';
  }

  @override
  String get festivalSee => 'पूरी जानकारी देखें';

  @override
  String festivalCoins(String times) {
    return 'अभी चेक-इन और गेम पर $times गुना कॉइन मिल रहे हैं।';
  }

  @override
  String moveTitle(String city) {
    return '$city जा रहे हैं?';
  }

  @override
  String get moveBody => 'वहां के चालू विज्ञापन, जो बसने में काम आएंगे।';

  @override
  String get moveRooms => 'कमरे और घर';

  @override
  String get moveBikes => 'बाइक';

  @override
  String get moveFurniture => 'फ़र्नीचर';

  @override
  String get ljWorkAgree => 'एक दिन तय करें';

  @override
  String get ljWorkAgreeHint => 'यह तभी करें जब आप दोनों राज़ी हों। उस दिन के बाद आप दोनों बता सकते हैं कि काम कैसा रहा।';

  @override
  String get ljWorkDay => 'काम का दिन';

  @override
  String get ljWorkSaveDay => 'दिन सेव करें';

  @override
  String ljWorkAgreed(String date) {
    return 'तय दिन: $date';
  }

  @override
  String get ljWorkHow => 'कैसा रहा?';

  @override
  String get ljWorkCame => 'काम हुआ';

  @override
  String get ljWorkNoShow => 'दूसरा व्यक्ति नहीं आया';

  @override
  String get ljWorkNotPaid => 'मुझे पैसे नहीं मिले';

  @override
  String get ljWorkNote => 'क्या हुआ? (वैकल्पिक)';

  @override
  String get ljWorkSend => 'भेजें';

  @override
  String ljWorkYouSaid(String what) {
    return 'आपने कहा: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name ने कहा: $what';
  }

  @override
  String get ljWorkAboutCame => 'काम हुआ';

  @override
  String get ljWorkAboutNoShow => 'आप नहीं आए';

  @override
  String get ljWorkAboutNotPaid => 'उन्हें पैसे नहीं मिले';

  @override
  String get ljWorkWrong => 'यह सही नहीं है';

  @override
  String get ljWorkWrongLabel => 'असल में क्या हुआ?';

  @override
  String ljWorkWrongHint(String date) {
    return 'आप $date तक एक बार आपत्ति कर सकते हैं। हमारी टीम आप दोनों की बात पढ़ती है।';
  }

  @override
  String get ljWorkOpen => 'अभी कुछ तय नहीं हुआ है।';

  @override
  String get ljWorkObjected => 'हमारी टीम इसे देख रही है।';

  @override
  String get ljWorkUpheld => 'हमारी टीम ने यह शिकायत सही मानी।';

  @override
  String get ljWorkOverturned => 'हमारी टीम ने यह शिकायत नहीं मानी।';

  @override
  String ljWorkReason(String text) {
    return 'वजह: $text';
  }

  @override
  String get adsMayBeGone => 'शायद अब नहीं है';

  @override
  String get adsMayBeGoneNote => 'मालिक ने कुछ समय से जवाब नहीं दिया है। जाने से पहले पूछ लें।';

  @override
  String get adsStillAsk => 'क्या यह अब भी उपलब्ध है? लोगों ने आपको लिखा और जवाब नहीं मिला।';

  @override
  String get adsStillYes => 'हां, अब भी उपलब्ध है';

  @override
  String get ljInterestedJobs => 'जिन नौकरियों में मेरी दिलचस्पी है';

  @override
  String get ljInterestedJobsNone => 'आपने अभी तक दिलचस्पी नहीं दिखाई';

  @override
  String get ljInterestedJobsHow => 'किसी नौकरी पर “मुझे दिलचस्पी है” दबाएं, पोस्ट करने वाले को आपका नंबर मिल जाएगा। वे नौकरियां यहां दिखेंगी।';

  @override
  String get bannerSponsored => 'प्रायोजित';

  @override
  String get plansTitle => 'आपके प्लान';

  @override
  String plansUntil(String day) {
    return '$day तक';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start से $end तक';
  }

  @override
  String plansCompany(String name) {
    return '$name के लिए';
  }

  @override
  String plansAds(int count) {
    return 'हर सेक्शन में $count और मुफ़्त विज्ञापन';
  }

  @override
  String plansLocalJobs(int count) {
    return '$count और मुफ़्त लोकल नौकरियां';
  }

  @override
  String plansJobsDay(int count) {
    return 'रोज़ $count और नौकरी पोस्ट';
  }

  @override
  String get plansNoAds => 'कोई विज्ञापन नहीं दिखेगा';

  @override
  String get cpTitle => 'करियर प्रोफ़ाइल';

  @override
  String get cpForSeekers => 'करियर प्रोफ़ाइल नौकरी ढूंढने वालों के लिए है';

  @override
  String get cpForSeekersBody => 'आप बिज़नेस अकाउंट से लॉग इन हैं। करियर प्रोफ़ाइल बनाने के लिए नौकरी ढूंढने वाले अकाउंट से लॉग इन करें।';

  @override
  String cpPercent(int percent) {
    return 'आपकी करियर प्रोफ़ाइल $percent% पूरी है';
  }

  @override
  String get cpCompleteBody => 'नियोक्ताओं को ज़रूरी हर बात दिखती है।';

  @override
  String get cpIncompleteBody => 'नीचे वाले हिस्से जोड़ें, ताकि नियोक्ता आपको बेहतर समझ सकें।';

  @override
  String get cpCompleteProfile => 'प्रोफ़ाइल पूरी करें';

  @override
  String get cpEditProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get cpFinish => 'अपनी करियर प्रोफ़ाइल पूरी करें';

  @override
  String get cpStepResume => 'रिज़्यूमे';

  @override
  String get cpStepSkills => 'स्किल';

  @override
  String get cpStepExperience => 'काम का अनुभव';

  @override
  String get cpStepEducation => 'पढ़ाई';

  @override
  String get cpStepPreference => 'आप कैसी नौकरी चाहते हैं';

  @override
  String get cpStepSalary => 'उम्मीद की सैलरी';

  @override
  String get cpStepNotice => 'नोटिस पीरियड';

  @override
  String get cpSaved => 'सेव हो गया';

  @override
  String get cpDeleted => 'हटा दिया';

  @override
  String cpDeleteQ(String name) {
    return '$name हटाएं?';
  }

  @override
  String get cpDeleteBody => 'यह आपकी करियर प्रोफ़ाइल से हट जाएगा।';

  @override
  String cpListFull(int max) {
    return 'सीमा पूरी: यहां $max तक रख सकते हैं।';
  }

  @override
  String get cpResume => 'सेव किया रिज़्यूमे';

  @override
  String get cpResumeNone => 'अभी कोई रिज़्यूमे सेव नहीं है। यहां एक सेव करें और हर आवेदन में उसे इस्तेमाल करें।';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types फ़ाइल, $mb MB तक।';
  }

  @override
  String get cpUploadResume => 'रिज़्यूमे अपलोड करें';

  @override
  String get cpResumeReplace => 'रिज़्यूमे बदलें';

  @override
  String get cpResumeSaved => 'रिज़्यूमे सेव हो गया';

  @override
  String get cpResumeDeleted => 'रिज़्यूमे हटा दिया';

  @override
  String get cpResumeDeleteQ => 'सेव किया रिज़्यूमे हटाएं?';

  @override
  String get cpResumeDeleteBody => 'जिन नियोक्ताओं को आप आवेदन भेज चुके हैं, वे अपनी मिली कॉपी अब भी खोल सकते हैं।';

  @override
  String get cpFilesOpenFailed => 'आपकी फ़ाइलें नहीं खुल सकीं। फिर से कोशिश करें।';

  @override
  String get cpSkills => 'स्किल';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max में से $count जोड़े';
  }

  @override
  String get cpAddSkill => 'स्किल जोड़ें';

  @override
  String get cpSkillSearch => 'स्किल लिखें, जैसे Excel या ड्राइविंग';

  @override
  String get cpSkillsFull => 'स्किल की सीमा पूरी';

  @override
  String cpRemoveSkill(String name) {
    return '$name हटाएं';
  }

  @override
  String get cpExperience => 'काम का अनुभव';

  @override
  String get cpFresher => 'मैं फ्रेशर हूं';

  @override
  String get cpFresherHelp => 'अभी काम का अनुभव नहीं है। इसे चालू करें, नियोक्ताओं को पता चल जाएगा।';

  @override
  String get cpAddExperience => 'काम का अनुभव जोड़ें';

  @override
  String get cpEditExperience => 'काम का अनुभव बदलें';

  @override
  String get cpJobTitle => 'पद का नाम';

  @override
  String get cpJobTitleHint => 'जैसे सेल्स एग्ज़ीक्यूटिव';

  @override
  String get cpValJobTitle => 'पद का नाम';

  @override
  String get cpCompany => 'कंपनी';

  @override
  String get cpValCompany => 'कंपनी का नाम';

  @override
  String get cpStarted => 'कब शुरू किया';

  @override
  String get cpLeft => 'कब छोड़ा';

  @override
  String get cpMonth => 'महीना';

  @override
  String get cpYear => 'साल';

  @override
  String get cpWorkHereNow => 'मैं अभी यहीं काम करता/करती हूं';

  @override
  String get cpPresent => 'अभी तक';

  @override
  String get cpWhatYouDid => 'वहां आपने क्या काम किया';

  @override
  String get cpWhatYouDidHint => 'आपका काम, टूल और नतीजे';

  @override
  String get cpValWhatYouDid => 'काम की जानकारी';

  @override
  String get cpPickMonth => 'महीना चुनें।';

  @override
  String get cpStartFuture => 'शुरुआत आगे की तारीख नहीं हो सकती।';

  @override
  String get cpEndMissing => 'नौकरी छोड़ने का महीना चुनें, या \"मैं अभी यहीं काम करता/करती हूं\" चालू करें।';

  @override
  String get cpEndBeforeStart => 'अंत शुरुआत से पहले नहीं हो सकता।';

  @override
  String get cpEndFuture => 'अंत आगे की तारीख नहीं हो सकता।';

  @override
  String get cpEducation => 'पढ़ाई';

  @override
  String get cpEducationNone => 'पहले अपनी सबसे ऊंची पढ़ाई जोड़ें।';

  @override
  String get cpAddEducation => 'पढ़ाई जोड़ें';

  @override
  String get cpEditEducation => 'पढ़ाई बदलें';

  @override
  String get cpLevel => 'स्तर';

  @override
  String get cpPickLevel => 'अपना स्तर चुनें।';

  @override
  String get cpCourse => 'कोर्स या डिग्री';

  @override
  String get cpCourseHint => 'जैसे B.Com या ITI इलेक्ट्रीशियन';

  @override
  String get cpValCourse => 'कोर्स या डिग्री';

  @override
  String get cpInstitution => 'स्कूल या कॉलेज';

  @override
  String get cpValInstitution => 'स्कूल या कॉलेज का नाम';

  @override
  String get cpEndYear => 'पूरा होने का साल';

  @override
  String get cpEndYearHelp => 'अभी पढ़ रहे हैं तो खाली छोड़ें।';

  @override
  String get cpYearBad => 'साल डालें।';

  @override
  String get cpYearTooOld => '1950 के बाद का साल डालें।';

  @override
  String get cpYearTooFar => 'यह साल बहुत आगे का है।';

  @override
  String get cpStudying => 'अभी पढ़ रहे हैं';

  @override
  String get cpPreferences => 'आप कैसी नौकरी चाहते हैं';

  @override
  String cpPreferencesIntro(int max) {
    return '$max तक जोड़ें। किसी को रोकना हो तो बंद करें।';
  }

  @override
  String get cpAddPreference => 'चाही गई नौकरी जोड़ें';

  @override
  String get cpEditPreference => 'चाही गई नौकरी बदलें';

  @override
  String get cpWantedJob => 'कौन-सी नौकरी चाहिए';

  @override
  String get cpWantedJobHint => 'जैसे डिलीवरी ड्राइवर';

  @override
  String get cpValWantedJob => 'चाही गई नौकरी';

  @override
  String get cpAnyCity => 'कोई भी शहर';

  @override
  String get cpPreferenceActive => 'अभी यही ढूंढ रहे हैं';

  @override
  String get cpPayNotice => 'सैलरी और जॉइनिंग';

  @override
  String get cpExpectedSalary => 'हर महीने उम्मीद की सैलरी';

  @override
  String get cpExpectedSalaryHelp => 'नहीं बताना तो खाली छोड़ें।';

  @override
  String get cpSalaryTooBig => 'यह रकम बहुत बड़ी है।';

  @override
  String get cpNotice => 'नोटिस पीरियड';

  @override
  String get cpVisibility => 'आपको कौन ढूंढ सकता है';

  @override
  String get cpVisibleSwitch => 'नियोक्ताओं को मेरी प्रोफ़ाइल दिखाएं';

  @override
  String get cpVisibleHelp =>
      'चालू होने पर उम्मीदवार ढूंढने वाले नियोक्ता आपकी करियर प्रोफ़ाइल देख सकते हैं। आपका फ़ोन नंबर और ईमेल छिपे रहते हैं। शुरू में बंद रहता है।';

  @override
  String get cpUseSavedResume => 'मेरा सेव किया रिज़्यूमे भेजें';

  @override
  String get cpUploadNewResume => 'नया अपलोड करें';

  @override
  String get dashTitle => 'मेरा डैशबोर्ड';

  @override
  String get dashLine => 'आपकी नौकरी की तलाश एक नज़र में';

  @override
  String get dashApplications => 'आवेदन';

  @override
  String get dashInProgress => 'जारी';

  @override
  String get dashInterviews => 'इंटरव्यू';

  @override
  String get dashOffers => 'ऑफ़र';

  @override
  String get dashAlerts => 'जॉब अलर्ट';

  @override
  String get dashRecentApplications => 'हाल के आवेदन';

  @override
  String get dashSeeAll => 'सब देखें';

  @override
  String get dashNoSaved => 'किसी नौकरी पर बुकमार्क दबाएं, वह यहां दिखेगी।';

  @override
  String get dashVisible => 'नियोक्ता आपकी प्रोफ़ाइल ढूंढ सकते हैं';

  @override
  String get dashHidden => 'आपकी प्रोफ़ाइल नियोक्ताओं से छिपी है';

  @override
  String get authOr => 'या';

  @override
  String get authContinueGoogle => 'Google से जारी रखें';

  @override
  String get authContinueLinkedIn => 'LinkedIn से जारी रखें';

  @override
  String get authEmailLink => 'ईमेल पर साइन-इन लिंक भेजें';

  @override
  String get authEmailLinkHint => 'हम एक लिंक भेजेंगे जो एक बार साइन इन करता है। पासवर्ड की ज़रूरत नहीं।';

  @override
  String get authSendLink => 'लिंक भेजें';

  @override
  String get authLinkSent => 'अपना ईमेल देखें';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'अगर $email से कोई खाता है, तो साइन-इन लिंक भेज दिया गया है। यह एक बार, $minutes मिनट तक काम करेगा।';
  }

  @override
  String get authProviderFinishing => 'साइन इन हो रहा है…';

  @override
  String get authProviderFailed => 'साइन इन पूरा नहीं हुआ';

  @override
  String get authProviderStartAgain => 'साइन इन पर वापस जाएँ';

  @override
  String get authProviderNoAccount => 'इस ईमेल से अभी कोई खाता नहीं है। पहले साइन-अप पेज पर खाता बनाएँ, फिर इसे जोड़ें।';

  @override
  String get authMagicTitle => 'अपने लिंक से साइन इन करें';

  @override
  String get authMagicText => 'इस फ़ोन पर साइन इन करने के लिए बटन दबाएँ। लिंक एक बार ही काम करता है।';

  @override
  String get authMagicButton => 'मुझे साइन इन करें';

  @override
  String get sigTitle => 'पासकी और Google';

  @override
  String get sigIntro => 'पासकी और वे Google या LinkedIn खाते जिनसे आप साइन इन कर सकते हैं।';

  @override
  String get sigPasskeys => 'पासकी';

  @override
  String get sigPasskeysNote => 'पासकी वेबसाइट पर जोड़ें। यहाँ आप उसका नाम बदल या उसे हटा सकते हैं।';

  @override
  String get sigNoPasskeys => 'अभी कोई पासकी नहीं।';

  @override
  String get sigSynced => 'आपके डिवाइसों पर सिंक';

  @override
  String get sigOneDevice => 'एक डिवाइस पर';

  @override
  String get sigNeverUsed => 'अभी इस्तेमाल नहीं हुई';

  @override
  String get sigLinked => 'Google और LinkedIn';

  @override
  String get sigNoLinked => 'कोई नहीं जुड़ा। साइन इन करते समय Google या LinkedIn बटन से जोड़ें।';

  @override
  String get sigRename => 'नाम बदलें';

  @override
  String get sigNewName => 'पासकी का नाम';

  @override
  String get sigRemove => 'हटाएँ';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" हटाएँ?';
  }

  @override
  String get sigRemoveBody => 'इससे साइन इन होना बंद हो जाएगा।';

  @override
  String get blogLike => 'पसंद';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पसंद', one: '$count पसंद', zero: '$count पसंद');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'पोस्ट सेव करें';

  @override
  String get blogUnsavePost => 'सेव से हटाएँ';

  @override
  String get blogPostSaved => 'पोस्ट सेव हो गई';

  @override
  String get blogPostUnsaved => 'सेव से हटा दी गई';

  @override
  String get blogFollow => 'फ़ॉलो करें';

  @override
  String get blogFollowing => 'फ़ॉलो कर रहे हैं';

  @override
  String get blogReportPost => 'पोस्ट की शिकायत करें';

  @override
  String get blogReportComment => 'टिप्पणी की शिकायत करें';

  @override
  String get blogReportAnonymous => 'लेखक को नहीं बताया जाता कि शिकायत किसने की।';

  @override
  String get blogReportThanks => 'धन्यवाद। हमारी टीम इसे जाँचेगी।';

  @override
  String get blogComments => 'टिप्पणियाँ';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count टिप्पणियाँ', one: '$count टिप्पणी', zero: '$count टिप्पणियाँ');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'टिप्पणी लिखें';

  @override
  String get blogReplyHint => 'जवाब लिखें';

  @override
  String get blogPostComment => 'टिप्पणी भेजें';

  @override
  String get blogReply => 'जवाब दें';

  @override
  String get blogCommentHeld => 'आपकी टिप्पणी जाँच के लिए रुकी है। तब तक सिर्फ़ आप इसे देख सकते हैं।';

  @override
  String get blogCommentHeldTag => 'जाँच बाकी';

  @override
  String get blogCommentsEmpty => 'अभी कोई टिप्पणी नहीं। पहली टिप्पणी आप लिखें।';

  @override
  String get blogSignInToComment => 'पसंद, सेव और टिप्पणी के लिए लॉग इन करें।';

  @override
  String blogCommentTooShort(int n) {
    return 'कम से कम $n अक्षर लिखें।';
  }

  @override
  String get blogDeleteCommentQ => 'यह टिप्पणी हटाएँ?';

  @override
  String get blogDeleteCommentBody => 'यह सबके लिए हट जाएगी।';

  @override
  String get blogCommentDeleted => 'टिप्पणी हटा दी गई';

  @override
  String get blogMoreComments => 'और टिप्पणियाँ देखें';

  @override
  String get blogMyPosts => 'मेरी ब्लॉग पोस्ट';

  @override
  String get blogSavedPosts => 'सेव की गई पोस्ट';

  @override
  String get blogMyPostsIntro => 'आपकी पोस्ट और हर पोस्ट की जाँच कहाँ तक पहुँची। लिखना और बदलना वेबसाइट पर होता है।';

  @override
  String get blogWriteOnWeb => 'वेबसाइट पर लिखें';

  @override
  String get blogMyPostsEmpty => 'आपने अभी कोई पोस्ट नहीं लिखी';

  @override
  String get blogMyPostsEmptyBody => 'नौकरी और काम के बारे में जो जानते हैं, वह बाँटें। हर पोस्ट लाइव होने से पहले जाँची जाती है।';

  @override
  String get blogSavedEmpty => 'अभी कोई सेव की गई पोस्ट नहीं';

  @override
  String get blogSavedEmptyBody => 'बाद में पढ़ने के लिए पोस्ट पर बुकमार्क दबाएँ।';

  @override
  String get blogEditPending => 'आपका नया बदलाव जाँच के लिए रुका है। तब तक पाठकों को पुराना टेक्स्ट दिखेगा।';

  @override
  String blogEditRejected(String reason) {
    return 'आपका पिछला बदलाव मंज़ूर नहीं हुआ: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'मंज़ूर नहीं हुई: $reason';
  }

  @override
  String get blogNewsletter => 'हफ़्ते का ब्लॉग ईमेल';

  @override
  String blogNewsletterBody(String email) {
    return 'हफ़्ते में एक बार, सबसे अच्छी नई पोस्ट $email पर।';
  }

  @override
  String get blogNewsletterNeedsEmail => 'इसे पाने के लिए ईमेल पता जोड़ें और वेरिफ़ाई करें।';

  @override
  String get blogNewsletterOn => 'आपको हफ़्ते का ब्लॉग ईमेल मिलेगा।';

  @override
  String get blogNewsletterOff => 'हफ़्ते का ब्लॉग ईमेल बंद कर दिया गया।';

  @override
  String get matchForYou => 'आपके लिए नौकरियां';

  @override
  String get matchForYouLine => 'आपकी स्किल, पसंद की नौकरी और हाल में देखी नौकरियों से चुनी गईं।';

  @override
  String get matchThin => 'अपनी स्किल और पसंद की नौकरी भरें, हम आपके लिए नौकरियां चुनेंगे।';

  @override
  String get matchThinAction => 'प्रोफ़ाइल भरें';

  @override
  String get matchNone => 'अभी कोई खुली नौकरी आपकी प्रोफ़ाइल से मेल नहीं खाती। हर दिन नई नौकरियां आती हैं।';

  @override
  String get matchHide => 'दिलचस्पी नहीं';

  @override
  String get matchHidden => 'छिपा दिया। यह फिर नहीं दिखेगी।';

  @override
  String matchScore(int score) {
    return '$score% मेल';
  }

  @override
  String matchWhySkills(int count) {
    return 'मेल खाती स्किल: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" से मेल';
  }

  @override
  String matchWhyCity(String name) {
    return '$name में';
  }

  @override
  String get matchWhyRemote => 'घर से काम';

  @override
  String get matchWhySalary => 'आपकी मांगी सैलरी';

  @override
  String matchWhyType(String name) {
    return '$name, जैसा आप चाहते हैं';
  }

  @override
  String get matchWhyExperience => 'आपके अनुभव के लायक';

  @override
  String get matchWhyBehaviour => 'आपकी देखी नौकरियों जैसी';

  @override
  String get matchInvites => 'आवेदन के न्योते';

  @override
  String get matchInvitesLine => 'जिन कंपनियों ने आपकी प्रोफ़ाइल देखी और चाहती हैं कि आप आवेदन करें।';

  @override
  String get matchNoInvites => 'अभी कोई न्योता नहीं';

  @override
  String get matchNoInvitesBody => '\"कंपनियां मेरी प्रोफ़ाइल देख सकें\" चालू करें और अपनी स्किल अपडेट रखें।';

  @override
  String get matchAccept => 'मंज़ूर करें';

  @override
  String get matchDecline => 'मना करें';

  @override
  String get matchStatusPending => 'आपके जवाब का इंतज़ार';

  @override
  String get matchStatusAccepted => 'मंज़ूर';

  @override
  String get matchStatusDeclined => 'मना किया';

  @override
  String matchProfileViews(int count, int days) {
    return 'पिछले $days दिनों में आपकी प्रोफ़ाइल खोलने वाली कंपनियां: $count';
  }

  @override
  String get matchPicked => 'आपके लिए चुने गए';

  @override
  String get matchPopular => 'आपके पास लोकप्रिय';

  @override
  String updateForceTitle(String siteName) {
    return 'आगे बढ़ने के लिए $siteName अपडेट करें';
  }

  @override
  String get updateSoftTitle => 'नया वर्शन तैयार है';

  @override
  String get updateMessage => 'नया वर्शन तैयार है, सुधार और नई सुविधाओं के साथ।';

  @override
  String get updateForceNote => 'यह वर्शन अब काम नहीं करता। बस एक मिनट लगेगा।';

  @override
  String get updateNow => 'अभी अपडेट करें';

  @override
  String get updateLater => 'बाद में';

  @override
  String get updateStoreFailed => 'ऐप स्टोर नहीं खुल सका। वहीं से ऐप अपडेट करें।';

  @override
  String get accEarnToolUse => 'लॉग इन रहते हुए कोई भी फ़्री टूल इस्तेमाल करें। हर टूल पर दिन में एक बार कॉइन मिलते हैं।';

  @override
  String get accEarnShareVisit => 'जब कोई आपका शेयर किया लिंक खोले, तब कॉइन मिलते हैं। खुद खोलने पर नहीं मिलते।';

  @override
  String get accEarnProfile => 'अपनी प्रोफ़ाइल का हर हिस्सा भरें। एक बार मिलते हैं।';

  @override
  String get accEarnFirstPost => 'अपना पहला विज्ञापन या जॉब डालें। एक बार मिलते हैं।';

  @override
  String get accUseTools => 'टूल देखें';

  @override
  String get accEditProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get accPostNow => 'अभी पोस्ट करें';

  @override
  String accUsedWeek(int used, int cap) {
    return 'इस हफ़्ते $cap में से $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'नए अकाउंट $date से कॉइन कमाना शुरू करते हैं। इससे नकली अकाउंट दूर रहते हैं।';
  }

  @override
  String get accFrozenSpend => 'कॉइन खर्च करना भी अभी रुका है।';

  @override
  String accRefundedAgo(String ago) {
    return 'बचे दिनों के कॉइन वापस · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'टीम ने वापस लिए · $ago';
  }

  @override
  String get accRefundNote => 'अगर अनलॉक खत्म होने से पहले पोस्ट हट जाए, तो बचे कॉइन वापस मिलते हैं।';

  @override
  String get shopPerkBoost => 'बूस्ट किया';

  @override
  String get shopPerkBump => 'ऊपर किया';

  @override
  String get shopPerkHighlight => 'हाइलाइट किया';

  @override
  String get shopPerkJob => 'फ़ीचर्ड जॉब';

  @override
  String get shopPerkLocalJob => 'फ़ीचर्ड लोकल जॉब';

  @override
  String get shopPerkExtraPost => 'एक और फ़्री पोस्ट';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date तक';
  }

  @override
  String get shopPickPost => 'कौन सी पोस्ट?';

  @override
  String get shopNoPosts => 'अभी इसे लगाने के लिए कुछ नहीं है';

  @override
  String get shopNoPostsBody => 'पहले पोस्ट करें, फिर यहाँ लौटें।';

  @override
  String get shopPickSection => 'किस सेक्शन में एक और फ़्री पोस्ट चाहिए?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed में से $left फ़्री बाकी',
      one: '$allowed में से $left फ़्री बाकी',
      zero: 'सभी $allowed फ़्री पोस्ट हो गईं',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'फ़्री पोस्ट बाकी हैं';

  @override
  String shopDoneUntil(String date) {
    return 'हो गया। यह $date तक चलेगा।';
  }

  @override
  String shopConfirmOn(String title) {
    return 'किस पर: $title';
  }

  @override
  String perfHead(int days) {
    return 'पिछले $days दिन के आपके आँकड़े';
  }

  @override
  String get perfLive => 'लाइव';

  @override
  String get perfViews => 'व्यू';

  @override
  String get perfChats => 'चैट';

  @override
  String get perfAnswered => 'जवाब दिए';

  @override
  String get perfReplyTime => 'जवाब का आम समय';

  @override
  String get perfNumbers => 'नंबर देखे गए';

  @override
  String get perfOffers => 'ऑफ़र';

  @override
  String get perfSold => 'यहाँ बिका';

  @override
  String get perfCalls => 'कॉल और WhatsApp';

  @override
  String get perfInterested => 'रुचि दिखाई';

  @override
  String get perfFilled => 'भर गई';

  @override
  String get perfMin => 'मिनट';

  @override
  String get perfHours => 'घंटे';

  @override
  String get perfTip => 'एक घंटे में जवाब देने से ज़्यादा लोग बात करते हैं।';

  @override
  String get gamesShare => 'शेयर करें';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site पर मेरे साथ $game खेलें: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'अपनी प्रॉपर्टी के बारे में बताएं';

  @override
  String get adsTitleHintProperty => 'टाइप, साइज़ और इलाका, जैसे बानेर में 2 BHK फ्लैट';

  @override
  String get adsDescriptionHintProperty => 'साइज़, फ्लोर, दिशा, पार्किंग, पानी और आसपास क्या है';

  @override
  String get adsStepDetailsHeadService => 'अपनी सर्विस के बारे में बताएं';

  @override
  String get adsTitleHintService => 'सर्विस और आप किन इलाकों में काम करते हैं';

  @override
  String get adsDescriptionHintService => 'आप क्या करते हैं, आपका अनुभव, समय और चार्ज';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date या उसके बाद की होनी चाहिए।';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date या उससे पहले की होनी चाहिए।';
  }

  @override
  String get adsShare => 'शेयर करें';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site पर $title: $link';
  }

  @override
  String get adsCopyLink => 'लिंक कॉपी करें';

  @override
  String get adsFilters => 'फ़िल्टर';

  @override
  String adsFiltersOn(int count) {
    return 'फ़िल्टर ($count)';
  }

  @override
  String get adsFilterCategory => 'कैटेगरी';

  @override
  String adsFilterAllIn(String vertical) {
    return 'सभी $vertical';
  }

  @override
  String get adsFilterPrice => 'कीमत';

  @override
  String get adsFilterMin => 'कम से कम';

  @override
  String get adsFilterMax => 'ज़्यादा से ज़्यादा';

  @override
  String get adsFilterPostedBy => 'किसने डाला';

  @override
  String get adsFilterPosted => 'कब डाला';

  @override
  String get adsFilterAnyTime => 'कभी भी';

  @override
  String get adsFilterClear => 'सब हटाएं';

  @override
  String get adsFilterShow => 'नतीजे देखें';

  @override
  String get adsFilterRangeBad => 'सबसे कम, सबसे ज़्यादा से बड़ा नहीं हो सकता।';

  @override
  String get adsFilterPickSection => 'उसकी बातों से फ़िल्टर करने के लिए ऊपर एक सेक्शन चुनें।';

  @override
  String adsMoreNear(String city) {
    return '$city के आस-पास और विज्ञापन';
  }

  @override
  String get adsMoreNearBody => 'पहले पास के शहर, फिर पूरे भारत से।';

  @override
  String get adsTakePhoto => 'फ़ोटो खींचें';

  @override
  String adsSearchField(String field) {
    return '$field खोजें';
  }

  @override
  String get adsPickerNoMatch => 'कुछ नहीं मिला। दूसरी स्पेलिंग आज़माएं।';

  @override
  String get adsSellFaster => 'जल्दी बेचें';

  @override
  String get adsSellFasterBody => 'कॉइन से इस विज्ञापन को फ़ीचर करें: कुछ दिन यह बाकी विज्ञापनों से ऊपर दिखेगा।';

  @override
  String get adsBoostWithCoins => 'कॉइन से बूस्ट करें';

  @override
  String get adsYourAd => 'आपका विज्ञापन';

  @override
  String get adsPostJobsSub => 'नियोक्ताओं के लिए: स्टाफ़ रखें';

  @override
  String get adsPostLocalSub => 'रोज़ का, पार्ट-टाइम या घर का काम';

  @override
  String get adsNeedEmployer => 'नौकरी डालने के लिए नियोक्ता अकाउंट चाहिए';

  @override
  String get adsNeedEmployerBody =>
      'आपका अकाउंट नियोक्ता अकाउंट नहीं है। नौकरी डालने और आवेदक देखने के लिए नियोक्ता अकाउंट से साइन अप करें। ड्राइवर या हेल्पर जैसे लोकल काम के लिए लोकल नौकरी डालें।';

  @override
  String get adsEmployerOnWeb => 'करियर नौकरियां वेबसाइट पर डाली जाती हैं, वहीं आवेदक भी दिखते हैं।';

  @override
  String get adsOpenWebsite => 'वेबसाइट खोलें';
}

/// The translations for Hindi, using the Latin script (`hi_Latn`).
class AppLocalizationsHiLatn extends AppLocalizationsHi {
  AppLocalizationsHiLatn() : super('hi_Latn');

  @override
  String get commonBack => 'Peeche';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonTryAgain => 'Phir try karein';

  @override
  String get commonLoading => 'Load ho raha hai';

  @override
  String get commonLogIn => 'Log in';

  @override
  String get commonCreateAccount => 'Account banayein';

  @override
  String get commonSave => 'Save karein';

  @override
  String get commonDelete => 'Delete karein';

  @override
  String get commonClose => 'Band karein';

  @override
  String get commonGoHome => 'Home par jaayein';

  @override
  String get commonShowAll => 'Sab dekhein';

  @override
  String get commonVerified => 'Verified';

  @override
  String get commonVerify => 'Verify karein';

  @override
  String get commonSomethingWrong => 'Hamari taraf kuch gadbad ho gayi';

  @override
  String get commonNotFound => 'Nahi mila';

  @override
  String get commonOffline => 'Aap offline hain';

  @override
  String get commonCouldNotLoad => 'Ye load nahi ho saka';

  @override
  String get commonLoadMoreFailed => 'Aur load nahi ho saka. Phir try karein';

  @override
  String get commonPageNotFound => 'Page nahi mila';

  @override
  String get commonPageNotFoundBody => 'Ye link purana ya galat type kiya hua ho sakta hai.';

  @override
  String get commonMaintenance => 'Hum kuch minute mein wapas aayenge.';

  @override
  String get apiUploadFailed => 'Upload nahi hua. Phir try karein.';

  @override
  String get apiFileLoadFailed => 'File load nahi ho saki. Phir try karein.';

  @override
  String get apiTimeout => 'Server ne bahut der lagayi. Phir try karein.';

  @override
  String get apiNoConnection => 'Server tak nahi pahunch sake. Apna connection check karein.';

  @override
  String get fmtJustNow => 'abhi abhi';

  @override
  String fmtMinAgo(int n) {
    return '$n min pehle';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n ghante pehle';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n din pehle';
  }

  @override
  String get fmtMonths => 'Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec';

  @override
  String get fmtFresher => 'Fresher';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ saal';
  }

  @override
  String fmtYears(int n) {
    return '$n saal';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max saal';
  }

  @override
  String valEnter(String label) {
    return '$label daalein.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label mein kam se kam $min characters chahiye.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label mein zyada se zyada $max characters ho sakte hain.';
  }

  @override
  String get valYourName => 'apna naam';

  @override
  String get valEmailEmpty => 'Apna email daalein.';

  @override
  String get valEmailLong => 'Ye email bahut lamba hai.';

  @override
  String get valEmailBad => 'Sahi email daalein, jaise name@example.com.';

  @override
  String get valPhoneEmpty => 'Apna mobile number daalein.';

  @override
  String valPhoneBad(String example) {
    return 'Sahi mobile number daalein, jaise $example.';
  }

  @override
  String get valPasswordEmpty => 'Password daalein.';

  @override
  String valPasswordMin(int n) {
    return 'Kam se kam $n characters rakhein.';
  }

  @override
  String valPasswordMax(int n) {
    return 'Zyada se zyada $n characters rakhein.';
  }

  @override
  String get valPasswordRepeat => 'Alag alag characters rakhein, ek hi character baar baar nahi.';

  @override
  String get valLoginPasswordEmpty => 'Apna password daalein.';

  @override
  String get valLoginWrong => 'Email, mobile number ya password galat hai.';

  @override
  String get valIdentifierEmpty => 'Apna email ya mobile number daalein.';

  @override
  String get valIdentifierLong => 'Email ya mobile number zyada se zyada 254 characters ka ho sakta hai.';

  @override
  String get valOtpEmpty => 'Code daalein.';

  @override
  String valOtpBad(int n) {
    return '$n digit ka code daalein.';
  }

  @override
  String attrAsText(String label) {
    return '$label text mein daalein.';
  }

  @override
  String attrAsNumber(String label) {
    return '$label number mein daalein.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label saal mein daalein, jaise $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$label mein se aur tak daalein.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label numbers mein daalein.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label mein \"se\" wala number \"tak\" se zyada nahi ho sakta.';
  }

  @override
  String attrPickOne(String label) {
    return '$label ke liye ek option chunein.';
  }

  @override
  String attrPickListed(String label) {
    return '$label ke liye sirf list wale options chunein.';
  }

  @override
  String attrYesNo(String label) {
    return '$label ke liye haan ya nahi chunein.';
  }

  @override
  String attrAsDate(String label) {
    return '$label date mein daalein.';
  }

  @override
  String attrPick(String label) {
    return '$label chunein.';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navJobs => 'Jobs';

  @override
  String get navPost => 'Post';

  @override
  String get navChats => 'Chats';

  @override
  String get navAccount => 'Account';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count unread';
  }

  @override
  String get accountNotSignedIn => 'Aap sign in nahi hain';

  @override
  String get accountSignInPitch => 'Apply karne, ads save karne aur chat ke liye sign in karein.';

  @override
  String get accountMyApplications => 'Meri applications';

  @override
  String get accountSavedJobs => 'Saved jobs';

  @override
  String get accountSavedAds => 'Saved ads';

  @override
  String get accountMyAds => 'Mere ads';

  @override
  String get accountMyLocalJobs => 'Mere local jobs';

  @override
  String get accountHelp => 'Madad aur support';

  @override
  String get accountSafety => 'Safety tips';

  @override
  String get accountDisclaimer => 'Disclaimer aur sources';

  @override
  String get accountPrivacyPolicy => 'Privacy policy';

  @override
  String get accountTerms => 'Terms aur conditions';

  @override
  String get accountProfile => 'Profile';

  @override
  String get accountRewards => 'Coins aur rewards';

  @override
  String get accountContact => 'Phone aur email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountSessions => 'Aap kahan logged in hain';

  @override
  String get accountNotifications => 'Notifications';

  @override
  String get accountPrivacy => 'Privacy';

  @override
  String get accountDelete => 'Account delete karein';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountSignOutQ => 'Sign out karein?';

  @override
  String get accountSignOutBody => 'Aap kabhi bhi dobara sign in kar sakte hain.';

  @override
  String get accountSignedOut => 'Sign out ho gaye';

  @override
  String get accountAppearance => 'Theme';

  @override
  String get accountThemeAuto => 'Auto';

  @override
  String get accountThemeLight => 'Light';

  @override
  String get accountThemeDark => 'Dark';

  @override
  String get accountLanguage => 'Bhasha';

  @override
  String get accountLanguageSystem => 'Auto';

  @override
  String accountUnreadTooltip(int count) {
    return 'Account, $count unread notifications';
  }

  @override
  String get pushTitle => 'Is device par notifications';

  @override
  String get pushOffBody => 'Naye messages, applications aur alerts ki khabar yahin paayein, app band ho tab bhi.';

  @override
  String get pushOnBody => 'Chalu hai. Neeche App mein tick kiye har topic ka pop-up is device par dikhega.';

  @override
  String get pushTurnOn => 'Chalu karein';

  @override
  String get pushTurnOff => 'Band karein';

  @override
  String get pushBlocked => 'Is phone par QuikJob ke notifications band hain. Phone ki settings mein allow karein.';

  @override
  String get pushOpenSettings => 'Phone settings kholein';

  @override
  String get pushFailed => 'Yeh badal nahi paaya. Internet dekhein aur phir koshish karein.';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifLoginTitle => 'Apni notifications dekhne ke liye log in karein';

  @override
  String get notifEmptyBody => 'Aapke ads, local jobs, applications, offers aur coins ki updates yahan dikhengi.';

  @override
  String get notifNothingUnread => 'Kuch bhi unread nahi';

  @override
  String get notifReadEverything => 'Aapne sab padh liya hai.';

  @override
  String get notifEmptyTitle => 'Abhi koi notification nahi';

  @override
  String get notifMarkAllRead => 'Sab read karein';

  @override
  String get notifSettings => 'Notification settings';

  @override
  String notifUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String get notifAll => 'Sab';

  @override
  String get notifUnread => 'Unread';

  @override
  String get notifToday => 'Aaj';

  @override
  String get notifEarlier => 'Pehle ke';

  @override
  String attrAtLeast(String label, String value) {
    return '$label kam se kam $value hona chahiye.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label zyada se zyada $value ho sakta hai.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName update ho raha hai';
  }

  @override
  String get adsBuySellRent => 'Khareedein, bechein aur kiraye par dein';

  @override
  String get adsSearchHint => 'Car, phone, flat search karein…';

  @override
  String get adsClearSearch => 'Search saaf karein';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ads', one: '$count ad', zero: '$count ads');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'Koi ad match nahi hua';

  @override
  String get adsNoMatchBody => 'Kuch aur search karein ya filters kam karein.';

  @override
  String get adsSold => 'Bik gaya';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago post hua · $views views';
  }

  @override
  String get adsKeyDetails => 'Khaas details';

  @override
  String get adsDescription => 'Description';

  @override
  String get adsSeller => 'Seller';

  @override
  String get adsSafetyTip =>
      'Safe rahein: kisi public jagah par milein aur paise dene se pehle saamaan check karein. Jisse mile nahi, use kabhi online token amount na bhejein.';

  @override
  String get adsSimilar => 'Milte julte ads';

  @override
  String adsPhotoOf(int n, int total) {
    return 'Photo $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date se member';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count live ads', one: '$count live ad', zero: '$count live ads');
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'Phone verified';

  @override
  String get adsSavedMsg => 'Save ho gaya';

  @override
  String get adsNoNumber => 'Is seller ne number share nahi kiya hai. Unse chat karein.';

  @override
  String adsCallNumber(String phone) {
    return '$phone par call karein';
  }

  @override
  String get adsRemoveFromSaved => 'Saved se hatayein';

  @override
  String get adsCall => 'Call';

  @override
  String get adsChat => 'Chat';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ads', one: '$count ad', zero: '$count ads');
    return '$_temp0 · manage, renew aur sold mark karein';
  }

  @override
  String get adsMyAdsIntro => 'Apne ads post, manage aur renew karein';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" jaldi expire hoga';
  }

  @override
  String get adsRenewToKeep => 'Listed rakhne ke liye free mein renew karein.';

  @override
  String get adsPostAnAd => 'Ad post karein';

  @override
  String get adsNothingHere => 'Yahan kuch nahi hai';

  @override
  String get adsNoneYet => 'Aapne abhi tak koi ad post nahi kiya';

  @override
  String get adsSoldEmpty => 'Jo ads aap sold mark karenge, wo yahan dikhenge.';

  @override
  String get adsStatusEmpty => 'Is status ka koi ad nahi. Doosra tab chunein.';

  @override
  String get adsNoneYetBody => 'Ad post karein: ye free hai aur ek minute lagta hai.';

  @override
  String get adsShowAll => 'Sab ads dekhein';

  @override
  String get adsActPublish => 'Publish karein';

  @override
  String get adsActPublishDone => 'Bhej diya. Chhoti si jaanch ke baad live hoga.';

  @override
  String get adsActRenew => 'Free renew karein';

  @override
  String get adsActRenewDone => 'Renew ho gaya.';

  @override
  String get adsActSold => 'Sold mark karein';

  @override
  String get adsActSoldDone => 'Sold mark ho gaya.';

  @override
  String get adsActRented => 'Rented mark karein';

  @override
  String get adsActRentedDone => 'Rented mark ho gaya.';

  @override
  String get adsActPause => 'Abhi chhupayein';

  @override
  String get adsActPauseDone => 'Chhupa diya. Sirf aap dekh sakte hain.';

  @override
  String get adsActResume => 'Phir dikhayein';

  @override
  String get adsActResumeDone => 'Phir se dikh raha hai.';

  @override
  String get adsActDeleteDone => 'Delete ho gaya.';

  @override
  String get adsDeleteQ => 'Ye ad delete karein?';

  @override
  String get adsDeleteBody =>
      'Ye buyers ke liye turant hat jaayega aur wapas nahi aayega. Delete kiya hua ad bhi aapke free ads mein gina jaata hai.';

  @override
  String get adsKeepIt => 'Rehne dein';

  @override
  String get adsDeleteAd => 'Ad delete karein';

  @override
  String get adsMarkSoldQ => 'Sold mark karein?';

  @override
  String get adsMarkRentedQ => 'Rented mark karein?';

  @override
  String get adsSoldWhere => 'Ye kahan gaya? Isse hum agli baar aapko behtar buyers dikha payenge.';

  @override
  String adsEditToFix(String problems) {
    return '$problems Theek karne ke liye ad edit karein.';
  }

  @override
  String get adsNoCity => 'Abhi city nahi';

  @override
  String adsPostedAgo(String ago) {
    return '$ago post hua';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago bana';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count views', one: '$count view', zero: '$count views');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count chats', one: '$count chat', zero: '$count chats');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saves', one: '$count save', zero: '$count saves');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'Aaj expire hoga';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count din mein expire hoga', one: '$count din mein expire hoga');
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count din aur live rahega', one: '$count din aur live rahega');
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'Hamari team ne hata diya.';

  @override
  String get adsFixAndPublish => 'Theek karke phir publish karein.';

  @override
  String get adsPendingNote => 'Hamari team naye ads jaldi check karti hai. Live hone par hum aapko batayenge.';

  @override
  String get adsEdit => 'Edit';

  @override
  String get adsPickCategory => 'Category chunein.';

  @override
  String get adsLabelTitle => 'ad ka title';

  @override
  String get adsLabelDescription => 'description';

  @override
  String get adsPhotosUploading => 'Photos upload hone tak rukein.';

  @override
  String get adsPhotosFailed => 'Jo photos upload nahi hui unhe hatayein, ya phir se add karein.';

  @override
  String adsPhotosMax(int max) {
    return 'Zyada se zyada $max photos add karein.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kam se kam $count photos add karein.',
      one: 'Kam se kam $count photo add karein.',
      zero: 'Kam se kam $count photos add karein.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'Price daalein.';

  @override
  String get adsPickCity => 'List se city chunein.';

  @override
  String get adsStepCategory => 'Category';

  @override
  String get adsStepCategoryHead => 'Aap kya post kar rahe hain?';

  @override
  String get adsStepDetails => 'Details';

  @override
  String get adsStepDetailsHead => 'Jo bech rahe hain uske baare mein batayein';

  @override
  String get adsStepPhotos => 'Photos';

  @override
  String get adsAddPhotos => 'Photos add karein';

  @override
  String get adsStepPrice => 'Price aur jagah';

  @override
  String get adsStepPriceHead => 'Price aur jagah set karein';

  @override
  String get adsStepReview => 'Review';

  @override
  String get adsStepReviewHead => 'Apna ad check karein';

  @override
  String get adsPostFree => 'Free ad post karein';

  @override
  String get adsEditYourAd => 'Apna ad edit karein';

  @override
  String get adsFieldsFailed => 'Is category ke fields load nahi ho sake. Connection check karke phir try karein.';

  @override
  String get adsFieldsLoading => 'Is category ke fields load ho rahe hain…';

  @override
  String get adsPhotosOpenFailed => 'Aapki photos khul nahi saki. Phir try karein.';

  @override
  String adsPhotosUpTo(int max) {
    return 'Ek ad mein $max photos tak lag sakti hain.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types photo use karein.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: photo zyada se zyada $mb MB ki ho sakti hai.';
  }

  @override
  String get adsFileEmpty => 'File khaali hai.';

  @override
  String get adsSetCover => 'Cover photo bana di.';

  @override
  String adsMovedTo(int n) {
    return 'Position $n par le gaye.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'Step $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'Step $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'Lagbhag ek minute lagta hai';

  @override
  String get adsLimitHit => 'Aapki free ad limit poori ho gayi hai';

  @override
  String get adsPleaseCheck => 'Apna ad check karein';

  @override
  String get adsGoToMyAds => 'Mere ads par jaayein';

  @override
  String get adsSaveChanges => 'Badlav save karein';

  @override
  String get adsSaveDraft => 'Draft save karein';

  @override
  String get adsPublishAd => 'Ad publish karein';

  @override
  String get adsContinue => 'Aage badhein';

  @override
  String get adsChange => 'Badlein';

  @override
  String get adsChangeCategory => 'Category badlein';

  @override
  String get adsTitleLabel => 'Ad title *';

  @override
  String get adsTitleHint => 'Brand, model aur wo cheez jo buyers dhoondhte hain';

  @override
  String get adsCheckConnection => 'Apna connection check karein, phir try karein.';

  @override
  String get adsFieldsFailedTitle => 'Is category ke fields load nahi ho sake';

  @override
  String get adsDetailsLoading => 'Is category ki details load ho rahi hain…';

  @override
  String get adsDescriptionLabel => 'Description *';

  @override
  String get adsDescriptionHint => 'Condition, kitna purana, saath mein kya hai, kyon bech rahe hain';

  @override
  String get adsDescriptionHelp => 'Phone number na daalein: buyers chat se aap tak safe tarike se pahunchte hain.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'Kam se kam $min characters. Phone number na daalein: buyers chat se aap tak safe tarike se pahunchte hain.';
  }

  @override
  String adsPhotosIntro(int max) {
    return '$max photos tak add karein. Pehli photo cover hogi.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return '$max photos tak add karein, kam se kam $min. Pehli photo cover hogi.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'Photos add karein, $max mein se $count add hui';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max add hui';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · har photo $mb MB tak. Kram badalne ke liye arrows use karein; pehli photo cover hogi.';
  }

  @override
  String get adsPrice => 'Price';

  @override
  String get adsAmountLabel => 'Amount *';

  @override
  String get adsPriceIsFor => 'Price kiske liye hai';

  @override
  String get adsYouAre => 'Aap hain';

  @override
  String get adsYouAreHint => 'Zaroori nahi. Khaali chhodne par hum aapka account type use karenge.';

  @override
  String get adsCity => 'City';

  @override
  String get adsCityHint => 'Apni city type karein';

  @override
  String get adsLocality => 'Area ya mohalla';

  @override
  String get adsLocalityHint => 'Zaroori nahi, jaise aapka area';

  @override
  String get adsAreaNote => 'Buyers sirf area dekhte hain, aapka poora address kabhi nahi.';

  @override
  String get adsYes => 'Haan';

  @override
  String get adsNo => 'Nahi';

  @override
  String get adsTitle => 'Title';

  @override
  String get adsPlace => 'Jagah';

  @override
  String get adsNoneYetShort => 'Abhi koi nahi';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count photos', one: '$count photo', zero: '$count photos');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'Zyadatar ads turant live ho jaate hain; kuch pehle hamari team check karti hai.';

  @override
  String get adsReviewNote => 'Hamari team har ad pehle check karti hai, aam taur par 30 minute mein.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count categories', one: '$count category', zero: '$count categories');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'Photo $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'Photo $n, cover';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, upload ho rahi hai';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, fail hui: $error';
  }

  @override
  String get adsUploadFailed => 'Upload fail hua';

  @override
  String get adsCover => 'Cover';

  @override
  String get adsUploading => 'Upload ho raha hai';

  @override
  String adsRemovePhoto(int n) {
    return 'Photo $n hatayein';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'Photo $n ko pehle karein';
  }

  @override
  String adsMakeCover(int n) {
    return 'Photo $n ko cover banayein';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'Photo $n ko baad mein karein';
  }

  @override
  String get adsDoneDraft => 'Draft save ho gaya';

  @override
  String get adsDoneChangesLive => 'Aapke badlav live hain';

  @override
  String get adsDoneLive => 'Aapka ad live hai';

  @override
  String get adsDoneChangesReview => 'Aapke badlav review mein hain';

  @override
  String get adsDoneReview => 'Aapka ad review mein hai';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" save ho gaya. Taiyaar hone par Mere ads se publish karein.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" ab buyers ko dikh raha hai.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" chhoti si jaanch ke baad live hoga. Hum aapko batayenge.';
  }

  @override
  String get adsDoneSaved => 'Save hua';

  @override
  String get adsDonePassed => 'Paas hua';

  @override
  String get adsDoneAfterPublish => 'Publish karne ke baad';

  @override
  String get adsDoneWithin30 => 'Aam taur par 30 minute mein';

  @override
  String get adsDoneLiveStep => 'Live';

  @override
  String get adsDoneBuyersSee => 'Buyers ise dekh sakte hain';

  @override
  String get adsDoneThenBuyersSee => 'Phir buyers ise dekh sakenge';

  @override
  String get adsSeeYourAd => 'Apna ad dekhein';

  @override
  String get adsPostAnother => 'Ek aur ad post karein';

  @override
  String get savedRemoved => 'Saved se hata diya';

  @override
  String get savedTabAds => 'Ads';

  @override
  String get savedTabJobs => 'Jobs';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saved ads', one: '$count saved ad', zero: '$count saved ads');
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saved jobs', one: '$count saved job', zero: '$count saved jobs');
    return '$_temp0';
  }

  @override
  String get savedTitle => 'Saved';

  @override
  String savedRemoveItem(String title) {
    return '$title ko saved se hatayein';
  }

  @override
  String get savedNoAds => 'Abhi koi saved ad nahi';

  @override
  String get savedNoAdsBody => 'Kisi bhi ad par dil dabayein, wo yahan rahega aur baad mein dekh sakenge.';

  @override
  String get savedBrowseAds => 'Ads dekhein';

  @override
  String get savedNoJobs => 'Abhi koi saved job nahi';

  @override
  String get savedNoJobsBody => 'Jobs save karein taaki unhe compare karke baad mein apply kar sakein.';

  @override
  String get savedFindJobs => 'Jobs dhoondhein';

  @override
  String get ljPayOnDiscussion => 'Baat karke tay hoga';

  @override
  String get ljVerifiedNumber => 'Verified number';

  @override
  String get ljUrgent => 'Urgent';

  @override
  String get ljEnterAmount => 'Amount daalein.';

  @override
  String get ljWholeAmounts => 'Poore amount daalein, point wale nahi.';

  @override
  String ljTooSmall(int n) {
    return 'Bahut kam: number >=$n hona chahiye';
  }

  @override
  String ljTooBig(int n) {
    return 'Bahut zyada: number <=$n hona chahiye';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'Kam se kam $n characters likhein.';
  }

  @override
  String get ljPickKind => 'Kaam ka type chunein.';

  @override
  String get ljLabelTitle => 'title';

  @override
  String get ljLabelDescription => 'description';

  @override
  String get ljLabelPosterName => 'employer ya dukaan ka naam';

  @override
  String get ljEnterOpenings => 'Kitni jagah khaali hain, number daalein.';

  @override
  String ljMaxOpenings(int n) {
    return 'Zyada se zyada $n openings rakhein.';
  }

  @override
  String get ljLowestPayToo => 'Sabse kam pay bhi daalein, ya dono khaali chhodein.';

  @override
  String get ljHighestBelowLowest => 'Sabse zyada pay sabse kam pay se kam nahi ho sakti.';

  @override
  String get ljPickCity => 'List se city chunein.';

  @override
  String get ljListIntro => 'Aapke paas daily aur monthly kaam. Ek tap mein Call, WhatsApp ya interest dikhayein.';

  @override
  String get ljSearchHint => 'Driver, cook, delivery, security';

  @override
  String get ljClearSearch => 'Search saaf karein';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count local jobs', one: '$count local job', zero: '$count local jobs');
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'Koi local job match nahi hui';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" ke liye kuch nahi mila. Chhota word ya kam filters try karein.';
  }

  @override
  String get ljTryFewerFilters => 'Kam filters ya koi aur city try karein.';

  @override
  String get ljReportJob => 'Is job ki report karein';

  @override
  String get ljReportThanks => 'Dhanyavaad. Hamari team report ki gayi jobs check karti hai aur rules todne wali jobs hata deti hai.';

  @override
  String get ljErrNotOpen => 'Ye job ab open nahi hai. Neeche milti julti jobs dekhein.';

  @override
  String get ljErrNoNumber => 'Is poster ne number share nahi kiya. \"Mujhe interest hai\" dabayein, wo aapko call kar sakte hain.';

  @override
  String get ljErrAlreadyInterested => 'Aap pehle hi interest dikha chuke hain. Poster ke paas aapka number hai.';

  @override
  String get ljErrForbidden => 'Aapka account abhi ye nahi kar sakta. Galat lage to support se baat karein.';

  @override
  String get ljFactPaid => 'Pay';

  @override
  String get ljFactShift => 'Shift';

  @override
  String get ljFactWorkers => 'Workers';

  @override
  String get ljFactOpenings => 'Openings';

  @override
  String get ljFactStarts => 'Shuru';

  @override
  String ljOwnerNote(String status) {
    return 'Ye aapki post hai ($status). Workers ko ye aise dikhti hai.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'Staff preview: $status. Ye post public nahi hai.';
  }

  @override
  String get ljFilled => 'Bhar gayi. Poster ab iske liye call nahi le rahe.';

  @override
  String ljFilledOn(String date) {
    return '$date ko bhar gayi. Poster ab iske liye call nahi le rahe.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'Ye post $status hai. Poster ab iske liye call nahi le rahe.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago post hui';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count views', one: '$count view', zero: '$count views');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'Worker ke baare mein';

  @override
  String get ljAboutWork => 'Kaam ke baare mein';

  @override
  String get ljLocation => 'Location';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · poora address call par bataya jaata hai';
  }

  @override
  String get ljPostedBy => 'Post karne wale';

  @override
  String get ljMobileVerified => 'Mobile verified';

  @override
  String get ljMobileNotVerified => 'Mobile verified nahi';

  @override
  String ljMemberSince(int year) {
    return '$year se member';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count live posts', one: '$count live post', zero: '$count live posts');
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date tak open';
  }

  @override
  String ljStaySafe(String site) {
    return 'Safe rahein: kaam ki jagah par din mein milein. Job ke liye kabhi fees, deposit ya uniform charge na dein. $site kabhi OTP nahi maangta.';
  }

  @override
  String get ljSimilarNear => 'Aapke paas milti julti jobs';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'Dialer khul nahi saka. Number hai $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp khul nahi saka. Number hai $phone';
  }

  @override
  String ljInterestSent(String name) {
    return '$name ke paas ab aapka number hai. Zyadatar poster ek din mein call karte hain.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'Number chhupa hai: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'Poster ka number: $phone';
  }

  @override
  String get ljChatPoster => 'Poster se chat karein';

  @override
  String get ljSent => 'Bhej diya';

  @override
  String get ljInterested => 'Interest hai';

  @override
  String get ljIAmInterested => 'Mujhe interest hai';

  @override
  String ljInterestBody(String name) {
    return '$name ko aapka naam aur mobile number milega aur wo aapko call kar sakte hain.';
  }

  @override
  String get ljInterestLineLabel => 'Poster ke liye ek line (zaroori nahi)';

  @override
  String get ljInterestLineHint => 'Jaise: Mujhe 2 saal ka experience hai aur paas mein rehta hoon. Kal se shuru kar sakta hoon.';

  @override
  String get ljNeverPay => 'Job ke liye kabhi fees ya deposit na dein.';

  @override
  String get ljSend => 'Bhejein';

  @override
  String get ljSending => 'Bhej rahe hain';

  @override
  String get ljPickReason => 'Ek wajah chunein.';

  @override
  String get ljTellWhatWrong => 'Batayein kya galat hai.';

  @override
  String get ljReportAnonymous => 'Poster ko nahi bataya jaata ki report kisne ki.';

  @override
  String get ljWhatWrong => 'Kya galat hai?';

  @override
  String get ljAnythingElse => 'Kuch aur (zaroori nahi)';

  @override
  String get ljSendReport => 'Report bhejein';

  @override
  String ljChooseLabel(String label) {
    return '$label chunein';
  }

  @override
  String get ljYes => 'Haan';

  @override
  String get ljNo => 'Nahi';

  @override
  String get ljFrom => 'Se';

  @override
  String get ljTo => 'Tak';

  @override
  String get ljPickDate => 'Date chunein';

  @override
  String ljEgYear(int year) {
    return 'jaise $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label chunein';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. Badlein';
  }

  @override
  String get ljPick => 'Chunein';

  @override
  String get ljChange => 'Badlein';

  @override
  String get ljNoPlaceMatch => 'Kuch nahi mila';

  @override
  String get ljKeepTyping => 'Type karte rahein, ya doosri spelling try karein.';

  @override
  String get ljCheckForm => 'Form check karein';

  @override
  String get ljStepKind => 'Kaam';

  @override
  String get ljStepKindHead => 'Kis tarah ka kaam?';

  @override
  String get ljStepDetails => 'Details';

  @override
  String get ljStepDetailsHead => 'Kaam ke baare mein batayein';

  @override
  String get ljStepPay => 'Pay aur jagah';

  @override
  String get ljStepPayHead => 'Pay aur jagah';

  @override
  String get ljStepReview => 'Check';

  @override
  String get ljStepReviewHead => 'Apni post check karein';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'Step $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'Step $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'Free, lagbhag ek minute lagta hai';

  @override
  String get ljPostTitle => 'Local job post karein';

  @override
  String get ljEditTitle => 'Apni post edit karein';

  @override
  String get ljFieldsFailedLong => 'Is kaam ke sawaal load nahi ho sake. Connection check karke phir try karein.';

  @override
  String get ljFieldsLoading => 'Is kaam ke sawaal load ho rahe hain…';

  @override
  String get ljFieldsFailed => 'Is kaam ke sawaal load nahi ho sake';

  @override
  String get ljCheckConnection => 'Apna connection check karein, phir try karein.';

  @override
  String get ljLimitHit => 'Aapki free posts khatam ho gayi hain';

  @override
  String get ljCheckPost => 'Apni post check karein';

  @override
  String get ljGoMyPosts => 'Meri posts par jaayein';

  @override
  String get ljSaveChanges => 'Badlav save karein';

  @override
  String get ljSaveDraft => 'Draft save karein';

  @override
  String get ljPostJob => 'Job post karein';

  @override
  String get ljContinue => 'Aage badhein';

  @override
  String get ljPostingBecause => 'Main post kar raha hoon kyonki *';

  @override
  String get ljNeedWorker => 'Mujhe worker chahiye';

  @override
  String get ljNeedWork => 'Mujhe kaam chahiye';

  @override
  String get ljKindRequired => 'Kaam ka type *';

  @override
  String get ljJobTitleLabel => 'Job title *';

  @override
  String get ljTitleHintSeek => 'Jaise: Experienced driver full-time kaam dhoondh raha hai';

  @override
  String get ljTitleHintHire => 'Jaise: Apni bike wala delivery partner';

  @override
  String get ljNameLabelSeek => 'Aapka naam *';

  @override
  String get ljNameLabelHire => 'Aapka naam ya dukaan ka naam *';

  @override
  String get ljNameHintSeek => 'Jaise: Ramesh Kumar';

  @override
  String get ljNameHintHire => 'Jaise: Shree Retail Mart';

  @override
  String get ljTiming => 'Timing';

  @override
  String get ljHowManySeek => 'Kitne workers (aap aur aapki team)?';

  @override
  String get ljHowManyHire => 'Kitne log?';

  @override
  String ljUpTo(int n) {
    return '$n tak';
  }

  @override
  String get ljStartSeek => 'Kab se kaam shuru kar sakte hain (zaroori nahi)';

  @override
  String get ljStartHire => 'Kaam kab shuru hoga (zaroori nahi)';

  @override
  String get ljClearDate => 'Date hatayein';

  @override
  String get ljUrgentSeek => 'Urgent: Main turant shuru kar sakta hoon';

  @override
  String get ljUrgentHire => 'Urgent: Mujhe aaj ya kal tak koi chahiye';

  @override
  String get ljDescriptionLabel => 'Description *';

  @override
  String get ljDescHintSeek => 'Aapka experience, kin areas mein kaam kar sakte hain, kab free hain…';

  @override
  String get ljDescHintHire => 'Kaam kya hai, timing, pay kab milegi, aap kya denge (khana, rehna)…';

  @override
  String ljAtLeastChars(int n) {
    return 'Kam se kam $n characters.';
  }

  @override
  String get ljNoPhoneInDesc => 'Phone number na daalein: log Call aur WhatsApp buttons se aap tak safe tarike se pahunchte hain.';

  @override
  String get ljPayExpect => 'Aapko kitni pay chahiye';

  @override
  String get ljPay => 'Pay';

  @override
  String get ljUpToOptional => 'Kitne tak (zaroori nahi)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"Baat karke tay hoga\" ke liye dono khaali chhodein.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"Baat karke tay hoga\" ke liye dono khaali chhodein, par saaf pay wali posts ko zyada calls aati hain.';
  }

  @override
  String get ljCity => 'City';

  @override
  String get ljTypeCity => 'Apni city type karein';

  @override
  String get ljLocality => 'Area ya mohalla';

  @override
  String get ljLocalityHint => 'Zaroori nahi, jaise aapka area';

  @override
  String get ljPrivacyNote =>
      'Log sirf area dekhte hain, aapka poora address kabhi nahi. Aapka number tab tak chhupa rehta hai jab tak koi signed-in vyakti Call na dabaye.';

  @override
  String get ljRowPosting => 'Post type';

  @override
  String get ljRowKind => 'Kaam ka type';

  @override
  String get ljRowTitle => 'Title';

  @override
  String get ljRowName => 'Naam';

  @override
  String get ljRowEmployer => 'Employer';

  @override
  String get ljRowPlace => 'Jagah';

  @override
  String get ljRowDescription => 'Description';

  @override
  String ljFreePosts(int count, int days) {
    return 'Aap har $days din mein $count jobs free post kar sakte hain.';
  }

  @override
  String get ljAutoPublish => 'Zyadatar posts turant live ho jaati hain; kuch pehle check hoti hain.';

  @override
  String get ljTeamChecks => 'Hamari team har post pehle check karti hai, aam taur par 30 minute mein.';

  @override
  String get ljAddMobileFirst => 'Pehle apne account mein mobile number jodein';

  @override
  String get ljAddMobileBody => 'Workers aapko is par call karte hain. Abhi form bharke draft save kar sakte hain, number judne ke baad bhej dein.';

  @override
  String get ljAddNumber => 'Apna number jodein';

  @override
  String get ljDoneDraft => 'Draft save ho gaya';

  @override
  String get ljDoneChangesLive => 'Aapke badlav live hain';

  @override
  String get ljDoneLive => 'Aapki job live hai';

  @override
  String get ljDoneChangesReview => 'Aapke badlav review mein hain';

  @override
  String get ljDoneReview => 'Job review ke liye bhej di';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" save ho gayi. Taiyaar hone par Meri posts se bhejein.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" live hai. Paas ke log ab aapko call ya WhatsApp kar sakte hain.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" chhoti si jaanch ke baad live hogi, aam taur par 30 minute mein.';
  }

  @override
  String get ljJustNow => 'Abhi abhi';

  @override
  String get ljQuickCheck => 'Hamari team ki chhoti si jaanch';

  @override
  String get ljPassed => 'Paas hua';

  @override
  String get ljAfterSend => 'Bhejne ke baad';

  @override
  String get ljAbout30 => 'Lagbhag 30 minute';

  @override
  String get ljLiveCanCall => 'Live: log aapko call kar sakte hain';

  @override
  String get ljNow => 'Abhi';

  @override
  String get ljWeWillTell => 'Hum aapko batayenge';

  @override
  String get ljMyPosts => 'Meri posts';

  @override
  String get ljSeeInReview => 'Review wali posts dekhein';

  @override
  String get ljSeeYourPost => 'Apni post dekhein';

  @override
  String get ljPreviewPost => 'Apni post ka preview dekhein';

  @override
  String get ljPostAnother => 'Ek aur job post karein';

  @override
  String get ljEmptyActive => 'Abhi koi live post nahi.';

  @override
  String get ljEmptyPending => 'Review ke liye kuch baaki nahi. Nayi posts yahan dikhti hain jab tak team check karti hai.';

  @override
  String get ljEmptyDraft => 'Koi draft nahi.';

  @override
  String get ljEmptyClosed => 'Jo posts aap bhar gayi mark karenge, wo yahan dikhengi.';

  @override
  String get ljEmptyExpired => 'Koi expired post nahi.';

  @override
  String get ljEmptyRejected => 'Kuch bhi reject nahi hua.';

  @override
  String get ljEmptyRemoved => 'Kuch bhi hataya nahi gaya.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts · paas mein jinhe aap kaam par rakh rahe hain',
      one: '$count post · paas mein jinhe aap kaam par rakh rahe hain',
      zero: '$count posts · paas mein jinhe aap kaam par rakh rahe hain',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'Paas mein daily kaam aur staff jinhe aap rakh rahe hain';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts review mein',
      one: '$count post review mein',
      zero: '$count posts review mein',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'Aam taur par 30 minute mein live. Hum pay aur details check karte hain taaki workers safe rahein.';

  @override
  String get ljMyLocalPosts => 'Meri local posts';

  @override
  String get ljNothingHere => 'Yahan kuch nahi hai';

  @override
  String get ljNotPostedYet => 'Aapne abhi tak koi job post nahi ki';

  @override
  String get ljPickAnotherTab => 'Doosra tab chunein.';

  @override
  String get ljPostFreePitch => 'Local job free mein post karein. Paas ke log aapko seedhe call ya WhatsApp karte hain.';

  @override
  String get ljShowAllPosts => 'Sab posts dekhein';

  @override
  String get ljActSubmit => 'Review ke liye bhejein';

  @override
  String get ljActSubmitDone => 'Bhej diya. Chhoti si jaanch ke baad live hogi.';

  @override
  String get ljActRenew => 'Free renew karein';

  @override
  String get ljActRenewDone => 'Renew ho gaya.';

  @override
  String get ljActClose => 'Bhar gayi mark karein';

  @override
  String get ljActCloseDone => 'Band ho gayi. Workers ko dikhega ki jagah bhar gayi.';

  @override
  String get ljActDeleteDone => 'Delete ho gaya.';

  @override
  String get ljCloseQ => 'Is job ko bhar gayi mark karein?';

  @override
  String get ljCloseBody =>
      'Ye search mein dikhna band ho jaayegi aur workers ko dikhega ki jagah bhar gayi. Aapka number ab nahi dikhega. Phir se kisi ki zaroorat ho to baad mein renew kar sakte hain.';

  @override
  String get ljNotYet => 'Abhi nahi';

  @override
  String get ljDeleteQ => 'Ye post delete karein?';

  @override
  String get ljDeleteBody =>
      'Ye workers ke liye turant hat jaayegi aur wapas nahi aayegi. Delete ki hui post bhi aapki free posts mein gini jaati hai.';

  @override
  String get ljKeepIt => 'Rehne dein';

  @override
  String get ljDeletePost => 'Post delete karein';

  @override
  String get ljEditToFix => 'Theek karne ke liye post edit karein.';

  @override
  String get ljNoCityYet => 'Abhi city nahi';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago post hui';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count calls aur WhatsApps',
      one: '$count call ya WhatsApp',
      zero: '$count calls aur WhatsApps',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count ko interest hai';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saves', one: '$count save', zero: '$count saves');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'Aaj expire hogi';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count din mein expire hogi', one: '$count din mein expire hogi');
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count din aur live rahegi', one: '$count din aur live rahegi');
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'Hamari team ne hata diya.';

  @override
  String get ljFixAndSend => 'Theek karke phir bhejein.';

  @override
  String get ljTeamChecksPay => 'Hamari team pay aur details check karti hai, aam taur par 30 minute mein.';

  @override
  String get ljEdit => 'Edit';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interested log aur unke numbers dekhein',
      one: '$count interested vyakti aur unka number dekhein',
      zero: '$count interested log aur unke numbers dekhein',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link khul nahi saka';
  }

  @override
  String get ljInterestedPeople => 'Interested log';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count log · ab tak $contacts',
      one: '$count vyakti · ab tak $contacts',
      zero: '$count log · ab tak $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'Unhone \"Mujhe interest hai\" dabakar apna number share kiya. Unhe sirf is kaam ke baare mein call karein.';

  @override
  String get ljNoNumber => 'Number nahi';

  @override
  String get ljCall => 'Call';

  @override
  String get ljNobodyYet => 'Abhi koi nahi';

  @override
  String get ljNobodyActive =>
      'Jab koi \"Mujhe interest hai\" dabayega, uska naam aur number yahan dikhega. Zyada logon tak pahunchne ke liye apni post WhatsApp par share karein.';

  @override
  String get ljNobodyNotLive => 'Post live hone ke baad log interest dikha sakte hain.';

  @override
  String get chatToday => 'Aaj';

  @override
  String get chatYesterday => 'Kal';

  @override
  String get chatUpdate => 'Update';

  @override
  String get chatNoMessages => 'Abhi koi message nahi';

  @override
  String get chatMessageDeleted => 'Ye message delete kar diya gaya';

  @override
  String get chatOffer => 'Offer';

  @override
  String get chatPhoto => 'Photo';

  @override
  String get chatFile => 'File';

  @override
  String chatPreviewMine(String text) {
    return 'Aap: $text';
  }

  @override
  String get chatMute8h => '8 ghante ke liye mute karein';

  @override
  String get chatMuteWeek => 'Ek hafte ke liye mute karein';

  @override
  String get chatMuteForever => 'Jab tak main wapas on na karun, mute rakhein';

  @override
  String get chatFilesOpenFailed => 'Aapki files khul nahi saki. Phir try karein.';

  @override
  String chatFileTypes(String types) {
    return 'Aap $types files bhej sakte hain.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'File zyada se zyada $mb MB ki ho sakti hai.';
  }

  @override
  String get chatFileEmpty => 'File khaali hai.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount accept karein?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name ko turant bataya jaayega. Kisi safe jagah par milein aur paise dene ya saamaan dene se pehle sab check karein.';
  }

  @override
  String get chatAcceptOffer => 'Offer accept karein';

  @override
  String get chatDeclineQ => 'Ye offer mana karein?';

  @override
  String chatDeclineBody(String name) {
    return 'Jab tak offers baaki hain, $name naya offer bhej sakte hain.';
  }

  @override
  String get chatDecline => 'Mana karein';

  @override
  String get chatWithdrawQ => 'Apna offer wapas lein?';

  @override
  String get chatWithdrawBody => 'Jab tak offers baaki hain, aap baad mein naya offer de sakte hain.';

  @override
  String get chatWithdraw => 'Wapas lein';

  @override
  String get chatUnmute => 'Unmute karein';

  @override
  String get chatArchive => 'Chat archive karein';

  @override
  String get chatUnarchive => 'Inbox mein wapas layein';

  @override
  String chatReportWho(String name) {
    return '$name ki report karein';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name ko unblock karein';
  }

  @override
  String chatBlockWho(String name) {
    return '$name ko block karein';
  }

  @override
  String get chatReportThanks => 'Dhanyavaad. Hamari team report ki gayi chats padhti hai aur rules todne walon ko block karti hai.';

  @override
  String chatBlockQ(String name) {
    return '$name ko block karein?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name aapko kisi bhi chat mein message ya offer nahi bhej payenge. Unhe bataya nahi jaayega. Aap baad mein yahan se unblock kar sakte hain.';
  }

  @override
  String get chatBlock => 'Block karein';

  @override
  String get chatLoadingChat => 'Chat load ho rahi hai';

  @override
  String get chatUnavailable => 'Ye chat uplabdh nahi hai';

  @override
  String get chatUnavailableBody => 'Ho sakta hai ye hata di gayi ho, ya ye aapki nahi hai.';

  @override
  String get chatPhoneVerified => 'Phone verified';

  @override
  String chatMemberSince(int year) {
    return '$year se member';
  }

  @override
  String get chatMuted => 'Mute hai';

  @override
  String get chatArchived => 'Archived';

  @override
  String get chatOptions => 'Chat options';

  @override
  String get chatDismiss => 'Hatayein';

  @override
  String get chatBackToChats => 'Chats par wapas';

  @override
  String get chatShowOlder => 'Purane messages dekhein';

  @override
  String get chatSafetyTip =>
      'Safe rahein: public jagah par milein, pehle saamaan check karein, aur kabhi OTP share na karein ya pehle se token amount na dein.';

  @override
  String chatSayHi(String name) {
    return '$name ko hi bolein. Price, condition ya milne ka sahi samay poochhein.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'Ye $type $status hai. Aap chat kar sakte hain; offers band hain.';
  }

  @override
  String get chatQuickReplies => 'Jhatpat jawab';

  @override
  String get chatCaptionHint => 'Neeche caption likhein, ya seedhe bhejein.';

  @override
  String get chatRemoveAttachment => 'Attachment hatayein';

  @override
  String get chatAttach => 'Photo ya file jodein';

  @override
  String get chatAddCaption => 'Caption likhein';

  @override
  String get chatTypeMessage => 'Message likhein';

  @override
  String get chatSend => 'Bhejein';

  @override
  String chatYouBlocked(String name) {
    return 'Aapne $name ko block kiya hai. Phir se message aur offer bhejne ke liye unblock karein.';
  }

  @override
  String chatLocked(String name) {
    return 'Aap abhi is chat mein message nahi bhej sakte. Ho sakta hai $name ne aapko block kiya ho ya account band kar diya ho, ya aapki messaging ruki ho. Galat lage to support se baat karein.';
  }

  @override
  String get chatUnblock => 'Unblock karein';

  @override
  String get chatMakeOfferShort => 'Offer dein';

  @override
  String get chatPriceAgreed => 'Price tay ho gaya';

  @override
  String get chatLoginTitle => 'Apni chats dekhne ke liye log in karein';

  @override
  String get chatLoginBody => 'Apna number share kiye bina sellers, buyers aur posters se chat karein.';

  @override
  String get chatLoginOrSignUp => 'Log in ya sign up karein';

  @override
  String get chatLoadingChats => 'Chats load ho rahi hain';

  @override
  String get chatNoMatches => 'Kuch nahi mila';

  @override
  String get chatNoChats => 'Yahan koi chat nahi';

  @override
  String get chatNoMatchesBody => 'Aapke search se koi chat match nahi hui. Naam ya ad ka title try karein.';

  @override
  String get chatNoChatsBody => 'Shuru karne ke liye kisi bhi ad ya local job par \"Chat\" dabayein. Aapka number private rehta hai.';

  @override
  String chatNothingUnder(String filter) {
    return 'Abhi $filter mein kuch nahi.';
  }

  @override
  String get chatBrowseAds => 'Ads dekhein';

  @override
  String get chatSearchHint => 'Naam ya ad se search karein';

  @override
  String get chatFilterShow => 'Dikhayein';

  @override
  String get chatFilterAbout => 'Kiske baare mein';

  @override
  String get chatEverything => 'Sab kuch';

  @override
  String chatUnreadCount(String count) {
    return '$count unread';
  }

  @override
  String get chatBlocked => 'Blocked';

  @override
  String get chatOfferWaiting => 'Ek offer intezaar mein hai';

  @override
  String get chatSignInEnded => 'Aapka sign-in khatam ho gaya. Chat jaari rakhne ke liye phir log in karein.';

  @override
  String get chatNoLongerAvailable => 'Ye ab uplabdh nahi hai. Latest dekhne ke liye neeche kheenchein.';

  @override
  String chatRiskWarning(String flags) {
    return 'Dhyaan dein: is message mein $flags hai. Chat yahin rakhein, kabhi pehle paise na dein aur kabhi OTP share na karein.';
  }

  @override
  String get chatAnd => ' aur';

  @override
  String get chatNotSent => 'Nahi gaya · Phir try ke liye tap karein';

  @override
  String get chatEdited => 'Edit kiya ·';

  @override
  String get chatSending => 'Bhej rahe hain';

  @override
  String get chatRead => 'Padh liya';

  @override
  String get chatSent => 'Bhej diya';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'Aapka offer: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name ka offer: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'Aapka counter offer';

  @override
  String chatCounterFrom(String name) {
    return '$name ka counter offer';
  }

  @override
  String get chatOfferFromYou => 'Aapka offer';

  @override
  String chatOfferFrom(String name) {
    return '$name ka offer';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time tak open';
  }

  @override
  String chatPhotoSem(String name) {
    return 'Photo $name';
  }

  @override
  String get chatSavePhoto => 'Photo save karein';

  @override
  String get chatPhotoFailed => 'Photo load nahi ho saki';

  @override
  String chatSavedFile(String name) {
    return '$name save ho gayi';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name download karein, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min aur $max ke beech.';
  }

  @override
  String get chatEnterAmount => 'Amount daalein.';

  @override
  String get chatCounterTitle => 'Counter offer bhejein';

  @override
  String get chatMakeOfferTitle => 'Offer dein';

  @override
  String chatTheyOffered(String amount) {
    return 'Unhone $amount ka offer diya. Aap kitne mein maanenge?';
  }

  @override
  String get chatOfferIntro => 'Seller ise accept, mana ya counter kar sakta hai.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'Aapka offer ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Is chat mein $count offers baaki hain.',
      one: 'Is chat mein ye aapka aakhri offer hai.',
      zero: 'Is chat mein koi offer baaki nahi.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'Counter offer bhejein';

  @override
  String get chatSendOffer => 'Offer bhejein';

  @override
  String get chatPickReason => 'Ek wajah chunein.';

  @override
  String get chatTellWrong => 'Batayein kya galat hai.';

  @override
  String get chatReportTitle => 'Is chat ki report karein';

  @override
  String chatReportIntro(String name) {
    return '$name ko nahi bataya jaata ki report kisne ki. Hamari team report ki gayi chats padhti hai.';
  }

  @override
  String get chatWhatWrong => 'Kya galat hai?';

  @override
  String get chatAnythingElse => 'Kuch aur (zaroori nahi)';

  @override
  String get chatSendReport => 'Report bhejein';

  @override
  String get authShowPassword => 'Password dikhayein';

  @override
  String get authHidePassword => 'Password chhupayein';

  @override
  String get authCheckMessages => 'Apne messages check karein';

  @override
  String get authResetOnWay => 'Agar account match hua, to reset link aa raha hai.';

  @override
  String get authOpenResetLink => 'Naya password set karne ke liye link kholein, phir yahan log in karein.';

  @override
  String get authBackToLogin => 'Log in par wapas';

  @override
  String authSendAgainIn(int seconds) {
    return '${seconds}s mein phir bhejein';
  }

  @override
  String get authSendAgain => 'Phir bhejein';

  @override
  String get authForgotTitle => 'Password bhool gaye?';

  @override
  String get authForgotBody => 'Apna email ya mobile daalein, hum aapko reset link bhejenge.';

  @override
  String get authForgotBodyEmail => 'Apna email daalein, hum aapko reset link bhejenge.';

  @override
  String get authIdentifierLabel => 'Email ya mobile number';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com ya $phone';
  }

  @override
  String get authSendResetLink => 'Reset link bhejein';

  @override
  String get authRestored => 'Wapas aane par swagat hai. Aapka account phir se active hai. Delete hona cancel ho gaya.';

  @override
  String get authWelcomeBack => 'Wapas aane par swagat hai';

  @override
  String get authLoginPitch => 'Jobs par apply karne, staff rakhne, buyers se chat karne aur free ads post karne ke liye log in karein.';

  @override
  String get authSignInToContinue => 'Aage badhne ke liye sign in karein';

  @override
  String get authForgotLink => 'Password bhool gaye?';

  @override
  String get authLoggingIn => 'Log in ho raha hai';

  @override
  String get authLoginWithOtp => 'OTP se log in karein';

  @override
  String get authNewHere => 'Naye hain?';

  @override
  String get authCreateFreeAccount => 'Free account banayein';

  @override
  String get authCodeTitle => 'Code se log in karein';

  @override
  String authCodeBodyEmail(int digits) {
    return 'Hum aapke email par $digits digit ka code bhejenge. Password ki zaroorat nahi.';
  }

  @override
  String authCodeBody(int digits) {
    return 'Hum aapke email ya mobile number par $digits digit ka code bhejenge. Password ki zaroorat nahi.';
  }

  @override
  String get authSendCode => 'Code bhejein';

  @override
  String get authLoginWithPassword => 'Password se log in karein';

  @override
  String get authEnterCode => 'Code daalein';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'Humne $to par $digits digit ka code bheja hai.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'Humne aapko $digits digit ka code bheja hai.';
  }

  @override
  String get authCode => 'Code';

  @override
  String get authVerifyLogin => 'Verify karke log in karein';

  @override
  String get authChecking => 'Check ho raha hai';

  @override
  String authResendIn(int seconds) {
    return '${seconds}s mein phir bhejein';
  }

  @override
  String get authResendCode => 'Code phir bhejein';

  @override
  String get authUseDifferent => 'Doosra email ya number use karein';

  @override
  String get authPhoneVerified => 'Mobile number verified';

  @override
  String get authEmailVerified => 'Email verified';

  @override
  String get authVerifyContinue => 'Verify karke aage badhein';

  @override
  String get authSendNewCode => 'Naya code bhejein';

  @override
  String get authDoLater => 'Baad mein karein';

  @override
  String get authSignupPaused => 'Sign-up abhi ruka hai';

  @override
  String get authSignupPausedBody => 'Abhi naye account nahi ban sakte. Thodi der baad try karein.';

  @override
  String get authSignupTitle => 'Apna free account banayein';

  @override
  String get authSignupBody => 'Pehle kya karna chahte hain? Baaki sab usi account se kar sakte hain.';

  @override
  String get authHaveAccount => 'Pehle se account hai?';

  @override
  String get authFewDetails => 'Kuch details';

  @override
  String authSigningUpAs(String type) {
    return '$type ke roop mein sign up kar rahe hain.';
  }

  @override
  String get authYourName => 'Aapka naam';

  @override
  String get authMobileNumber => 'Mobile number';

  @override
  String get authEmail => 'Email';

  @override
  String get authCreatingAccount => 'Account ban raha hai';

  @override
  String authStepOf(int step, int total) {
    return 'Step $step / $total';
  }

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbGoHome => 'Mere home par jaayein';

  @override
  String get onbNext => 'Aage';

  @override
  String get onbGetStarted => 'Shuru karein';

  @override
  String get onbJobsTitle => 'Aapke paas jobs, aaj hi';

  @override
  String get onbJobsBody => 'Aapki city mein full-time aur part-time jobs. Ek tap mein apply karein aur employer se chat karein.';

  @override
  String get onbLocalTitle => 'Daily kaam, ghar ke paas';

  @override
  String get onbLocalBody => 'Cook, driver, electrician, helper: minuton mein local kaam ya worker dhoondhein.';

  @override
  String get onbSellTitle => 'Paas mein khareedein aur bechein';

  @override
  String get onbSellBody => 'Jo ab kaam ka nahi use bechein aur apne area ke logon se achhe deals paayein.';

  @override
  String get onbSafeTitle => 'Safe bhi, mazedaar bhi';

  @override
  String get onbSafeBody => 'Verified badge dekhein, app ke andar chat karein, aur games khelkar premium ke liye coins kamayein.';

  @override
  String get onbWhereTitle => 'Aap kahan hain?';

  @override
  String get onbWhereBody => 'Hum pehle aapke paas ke ads aur jobs dikhate hain. Aap ise kabhi bhi badal sakte hain.';

  @override
  String get onbSearchCity => 'Apni city search karein';

  @override
  String onbNoCity(String query) {
    return '\"$query\" se koi city match nahi hui.';
  }

  @override
  String get accMobileSaved => 'Mobile number save ho gaya';

  @override
  String get accEmailSaved => 'Email save ho gaya';

  @override
  String get accContactIntro =>
      'Buyers, employers aur workers aapke number par aap tak pahunchte hain. Aap dono mein se kisi se bhi log in kar sakte hain.';

  @override
  String get accMobileSavedBody => 'Ye verified hai aur ab aapke account mein hai.';

  @override
  String get accEmailSavedBody => 'Ye verified hai aur ab aapke account mein hai. Agli baar isse log in karein.';

  @override
  String get accMobileNumber => 'Mobile number';

  @override
  String get accEmail => 'Email';

  @override
  String get accNotAddedYet => 'Abhi joda nahi';

  @override
  String accContactVerified(String value) {
    return '$value · verified';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · verified nahi';
  }

  @override
  String get accChange => 'Badlein';

  @override
  String get accAddNumber => 'Number jodein';

  @override
  String get accAddEmail => 'Email jodein';

  @override
  String get accNewMobileNumber => 'Naya mobile number';

  @override
  String get accNewEmail => 'Naya email';

  @override
  String accCodeNoteNumber(int n) {
    return 'Hum is par $n digit ka code bhejenge. Code daalne tak aapka abhi ka number hi rahega.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'Hum is par $n digit ka code bhejenge. Code daalne tak aapka abhi ka email hi rahega.';
  }

  @override
  String get accSendCode => 'Code bhejein';

  @override
  String get accSending => 'Bhej rahe hain';

  @override
  String get accCheckNewNumber => 'Apna naya number check karein';

  @override
  String get accCheckNewEmail => 'Apna naya email check karein';

  @override
  String accCodeSentTo(int n, String target) {
    return 'Humne $target par $n digit ka code bheja hai.';
  }

  @override
  String get accCode => 'Code';

  @override
  String get accVerifyAndSave => 'Verify karke save karein';

  @override
  String get accChecking => 'Check ho raha hai';

  @override
  String get accUseDifferentNumber => 'Doosra number use karein';

  @override
  String get accUseDifferentEmail => 'Doosra email use karein';

  @override
  String accResendIn(int seconds) {
    return '${seconds}s mein phir bhejein';
  }

  @override
  String get accSendNewCode => 'Naya code bhejein';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'Pakka karne ke liye $word type karein.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'Pakka karne ke liye $word type karein';
  }

  @override
  String get accDeleteForGoodQ => 'Apna account hamesha ke liye delete karein?';

  @override
  String get accDeleteForGood => 'Apna account hamesha ke liye delete karein';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days din', one: '$days din');
    return 'Aap har device se log out ho jaayenge. Cancel karne ke liye $_temp0 ke andar log in karein. Uske baad ye wapas nahi hoga.';
  }

  @override
  String get accDeleteMyAccount => 'Mera account delete karein';

  @override
  String get accDeleteScheduled => 'Aapka account delete hone ke liye tay hai';

  @override
  String accDeleteScheduledBody(String when) {
    return 'Aap har jagah se log out ho gaye hain aur aapki profile aur posts chhupa di gayi hain. Iraada badla? $when se pehle log in karein, delete cancel ho jaayega.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'wapas lene ka samay khatam hone';

  @override
  String get accGoToHomePage => 'Home page par jaayein';

  @override
  String get accDeleteReadWhat => 'Padhein kya delete hoga aur kya rahega';

  @override
  String get accDeleteBullet1 => 'Aapki profile, ads aur local job posts turant chhupa di jaati hain, aur aap har device se log out ho jaate hain.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days din', one: '$days din');
    return 'Cancel karne ke liye $_temp0 ke andar log in karein. Uske baad ye wapas nahi hoga.';
  }

  @override
  String get accDeleteBullet3 => 'Paid plans ka paisa wapas nahi milta.';

  @override
  String get accYourPassword => 'Aapka password';

  @override
  String get accPasswordAgainEmpty => 'Naya password phir se type karein.';

  @override
  String get accPasswordMismatch => 'Password match nahi ho rahe.';

  @override
  String get accCurrentPasswordEmpty => 'Apna abhi ka password daalein.';

  @override
  String get accCurrentPasswordWrong => 'Ye aapka abhi ka password nahi hai.';

  @override
  String get accSetPassword => 'Password set karein';

  @override
  String get accChangePassword => 'Password badlein';

  @override
  String accPasswordLastChanged(String ago) {
    return 'Aakhri baar $ago badla.';
  }

  @override
  String get accPasswordIntroChange => 'Aisa password rakhein jo aap kahin aur use nahi karte. Baaki devices log out ho jaayenge.';

  @override
  String get accPasswordIntroSet => 'Apne email ya number aur is password se log in karein.';

  @override
  String get accCurrentPassword => 'Abhi ka password';

  @override
  String get accNewPassword => 'Naya password';

  @override
  String get accPasswordMustDiffer => 'Naya password abhi wale se alag hona chahiye.';

  @override
  String get accTypeItAgain => 'Phir se type karein';

  @override
  String get accForgotCurrentPassword => 'Abhi ka password bhool gaye?';

  @override
  String get accUpdatePassword => 'Password update karein';

  @override
  String get accSetPasswordButton => 'Password set karein';

  @override
  String get accStrongPasswordHas => 'Mazboot password mein hota hai';

  @override
  String accRuleMinChars(int min) {
    return 'Kam se kam $min characters';
  }

  @override
  String get accRuleNumber => 'Ek number';

  @override
  String get accRuleSymbol => 'Ek symbol, jaise ! ya -';

  @override
  String get accPasswordTip => 'Number ke saath teen random words, jaise mango-river-42, mazboot hote hain aur yaad rakhne mein aasaan.';

  @override
  String get accPasswordChanged => 'Password badal gaya';

  @override
  String get accPasswordChangedBody => 'Agli baar log in karte samay naya password use karein.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doosre devices',
      one: '$count doosre device',
      zero: '$count doosre devices',
    );
    return 'Humne aapko $_temp0 se log out kar diya.';
  }

  @override
  String get accSeeWhereLoggedIn => 'Dekhein aap kahan logged in hain';

  @override
  String accRuleDone(String label) {
    return '$label: ho gaya';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: abhi nahi';
  }

  @override
  String get accPrivacyHelpShowPhone => 'Off: buyers sirf chat se aap tak pahunchenge';

  @override
  String get accPrivacyHelpShowOnline => 'Doosron ko chat mein \"Online\" dikhega';

  @override
  String get accPrivacyHelpPersonalisedAds => 'Kaam ke ads dikhane ke liye meri activity use karein';

  @override
  String get accPrivacyHelpSearchable => 'Aapka resume employer search mein dikhega';

  @override
  String get accPrivacyHelpWhatsapp => 'Codes aur updates WhatsApp par, sirf ise on karne ke baad';

  @override
  String accSavedAnnounce(String what) {
    return '$what. Save ho gaya.';
  }

  @override
  String get accNotifIntro => 'Chunein ki kis baare mein aur kahan khabar mile. Badlav apne aap save hote hain.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$topic $channel se';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$topic $channel se on';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$topic $channel se off';
  }

  @override
  String get accSafetyMessagesAlways => 'Account ki safety wale messages, jaise login codes, hamesha bheje jaate hain.';

  @override
  String get accPrivacyIntro => 'Tay karein ki doosre kya dekhein. Badlav apne aap save hote hain.';

  @override
  String accOptionOn(String option) {
    return '$option on';
  }

  @override
  String accOptionOff(String option) {
    return '$option off';
  }

  @override
  String get accLabelHeadline => 'headline';

  @override
  String get accLabelBio => 'aapke baare mein kuch lines';

  @override
  String get accPhotosOpenFailed => 'Aapki photos khul nahi saki. Phir try karein.';

  @override
  String accPhotoType(String types) {
    return '$types photo use karein.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'Photo zyada se zyada $mb MB ki ho sakti hai.';
  }

  @override
  String get accFileEmpty => 'File khaali hai.';

  @override
  String get accPhotoSaved => 'Photo save ho gayi';

  @override
  String get accAddPhoto => 'Photo jodein';

  @override
  String get accChangePhoto => 'Photo badlein';

  @override
  String get accNoMobile => 'Mobile number nahi';

  @override
  String get accMobileVerified => 'Mobile verified';

  @override
  String get accMobileNotVerified => 'Mobile verified nahi';

  @override
  String get accEmailVerified => 'Email verified';

  @override
  String get accEmailNotVerified => 'Email verified nahi';

  @override
  String get accProfileUpdated => 'Profile update ho gayi';

  @override
  String get accPersonalDetails => 'Personal details';

  @override
  String get accFullName => 'Poora naam';

  @override
  String get accCity => 'City';

  @override
  String get accTypeYourCity => 'Apni city type karein';

  @override
  String get accHeadline => 'Headline';

  @override
  String get accHeadlineHint => 'Jaise: Driver, 5 saal · Purane phone bechta hoon';

  @override
  String get accHeadlineHelp => 'Aap kya karte hain, ek line mein. Jinse aap chat karte hain unhe dikhta hai.';

  @override
  String get accAbout => 'Mere baare mein';

  @override
  String get accAboutHint => 'Apne baare mein kuch lines';

  @override
  String get accUnsavedChanges => 'Badlav save nahi hue';

  @override
  String get accAllChangesSaved => 'Sab badlav save ho gaye';

  @override
  String get accSaveChanges => 'Badlav save karein';

  @override
  String get accSaving => 'Save ho raha hai';

  @override
  String get accAddMobileHint => 'Number jodein taaki buyers, employers aur workers aapko call kar sakein';

  @override
  String get accAddEmailHint => 'Email jodein taaki usse log in kar sakein aur updates paa sakein';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system par $browser';
  }

  @override
  String get accLogOut => 'Log out';

  @override
  String get accLoggedOutHere => 'Is device se log out ho gaye';

  @override
  String get accLogOutThisDeviceQ => 'Is device se log out karein?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device se log out karein?';
  }

  @override
  String get accLogOutOneBody => 'Ise use karne wale ko phir se log in karna hoga.';

  @override
  String get accDeviceLoggedOut => 'Wo device log out ho gaya.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doosre devices',
      one: '$count doosre device',
      zero: '$count doosre devices',
    );
    return '$_temp0 se log out karein?';
  }

  @override
  String get accLogOutOthersBody => 'Unhe use karne walon ko phir se log in karna hoga. Aap yahan logged in rahenge.';

  @override
  String get accLoggedOutOthersDone => 'Baaki sab devices se log out ho gaye.';

  @override
  String get accLogOutEverywhereQ => 'Har jagah se log out karein?';

  @override
  String get accLogOutEverywhereBody => 'Har device, ye wala bhi, phir se log in karna hoga.';

  @override
  String get accLoggedOutEverywhere => 'Har jagah se log out ho gaye';

  @override
  String get accSessionsIntro => 'Koi device pehchaan mein nahi aaya? Use log out karein aur apna password badlein.';

  @override
  String get accLogOutAllOthers => 'Baaki sab devices se log out karein';

  @override
  String get accLogOutEverywhere => 'Har jagah se log out karein';

  @override
  String get accActiveNow => 'abhi active';

  @override
  String accLastUsed(String ago) {
    return 'aakhri baar $ago use hua';
  }

  @override
  String get accThisDevice => 'Ye device';

  @override
  String accLogOutDevice(String device) {
    return '$device se log out karein';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins coins';
  }

  @override
  String get accEarningPaused => 'Aapke account par kamaai abhi ruki hui hai.';

  @override
  String get accCheckinDuplicate => 'Aaj check in ho chuka hai.';

  @override
  String get accCheckinNothing => 'Abhi check-in par kuch nahi milta.';

  @override
  String get accEarnCheckin => 'Roz check in karein. Lagataar karne par bonus milega.';

  @override
  String get accEarnGamePlay => 'Log in rehkar koi bhi game poora karein.';

  @override
  String get accEarnGameWin => 'Kisi game mein naya level paar karein, ya daily game khelein.';

  @override
  String get accEarnGameBadge => 'Game badge kamayein. Har badge par ek hi baar milta hai.';

  @override
  String get accEarnInvite => 'Jab aapka dost aapke link se jude aur apna number verify kare, tab milta hai.';

  @override
  String get accPlay => 'Khelein';

  @override
  String get accSeeGames => 'Games dekhein';

  @override
  String get accInvite => 'Invite karein';

  @override
  String get accTabEarn => 'Kamayein';

  @override
  String get accTabHistory => 'History';

  @override
  String get accTabInvite => 'Dost invite karein';

  @override
  String get accRulesNote =>
      'Coins paisa nahi hain. Inhe cash nahi kar sakte aur kisi aur ko nahi bhej sakte. Kamaane ka har tarika apni daily limit tak hi deta hai.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'Coins paisa nahi hain. Inhe cash nahi kar sakte aur kisi aur ko nahi bhej sakte, aur ye kamaane ke $days din baad expire ho jaate hain, sabse purane pehle. Kamaane ka har tarika apni daily limit tak hi deta hai.';
  }

  @override
  String get accPausedBody => 'Aapke coins aapke paas rahenge. Agar ye galti lage to support se baat karein.';

  @override
  String get accWaysToEarn => 'Kamaane ke tarike';

  @override
  String get accNoWaysToEarn => 'Abhi kamaane ka koi tarika nahi';

  @override
  String get accNoWaysToEarnBody => 'Jaldi phir dekhein: coins kamaane ke naye tarike aa rahe hain.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'Aapke coins: $amount';
  }

  @override
  String get accYourCoins => 'Aapke coins';

  @override
  String accEarnedTotal(String amount) {
    return 'Kul $amount kamaye';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'Lagataar $days din', one: 'Lagataar $days din');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'Streak shuru karein';

  @override
  String accStreakLabel(int days, int length) {
    return 'Streak: $length mein se $days din';
  }

  @override
  String get accCheckinOff => 'Daily check-in abhi band hai.';

  @override
  String get accCheckedInToday => 'Aaj check in ho gaya';

  @override
  String accCheckinButton(int coins) {
    return 'Check in · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'Streak ke din $day par $coins coins milte hain.';
  }

  @override
  String get accPerBadge => 'Har badge par';

  @override
  String accUsedToday(int used, int cap) {
    return 'Aaj $cap mein se $used';
  }

  @override
  String get accDoneToday => 'Aaj ho gaya';

  @override
  String get accNoCoinsYet => 'Abhi koi coins nahi';

  @override
  String get accNoCoinsYetBody => 'Apne pehle coins kamaane ke liye aaj check in karein, game khelein ya dost ko invite karein.';

  @override
  String get accCoins => 'Coins';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site team dwara';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'Har us dost ke liye $coins coins jo aapke link se jude aur $days din ke andar apna mobile number verify kare.';
  }

  @override
  String get accInvitePaused => 'Invite rewards abhi ruke hue hain. Dost phir bhi aapke link se jud sakte hain.';

  @override
  String get accYourInvites => 'Aapke invites';

  @override
  String get accNoInvites => 'Abhi koi nahi. Aapke link se jude dost yahan dikhenge.';

  @override
  String accInviteJoined(String ago) {
    return '$ago jude';
  }

  @override
  String get accInviteWaiting => 'unke number verify karne ka intezaar';

  @override
  String accInviteShareText(String site, String link) {
    return 'Main $site par apne paas jobs, ghar aur achhe deals dhoondhta hoon. Ye free hai. Mere link se judein: $link';
  }

  @override
  String get accLinkCopied => 'Link copy ho gaya';

  @override
  String get accCouldNotOpen => 'Ye khul nahi saka. Iski jagah link copy karein.';

  @override
  String accInviteCode(String code) {
    return 'code $code';
  }

  @override
  String get accCopied => 'Copy ho gaya';

  @override
  String get accCopy => 'Copy karein';

  @override
  String accJoinMeOn(String site) {
    return '$site par mere saath judein';
  }

  @override
  String get jobsApplyTitle => 'Apply karein';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'Sirf $role accounts apply kar sakte hain';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'Aap $role ke roop mein sign in hain.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types file use karein.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'File zyada se zyada $mb MB ki ho sakti hai.';
  }

  @override
  String get jobsResumeEmpty => 'File khaali hai.';

  @override
  String get jobsApplicationSent => 'Application bhej di';

  @override
  String get jobsAnswerThis => 'Is sawaal ka jawab dein.';

  @override
  String get jobsResume => 'Resume';

  @override
  String jobsUploadingFile(String name) {
    return '$name upload ho rahi hai';
  }

  @override
  String get jobsUploadResume => 'Resume upload karein (zaroori nahi)';

  @override
  String get jobsCoverNoteName => 'cover note';

  @override
  String get jobsCoverNoteLabel => 'Cover note (zaroori nahi)';

  @override
  String get jobsCoverNoteHint => 'Aap is job ke liye sahi kyon hain?';

  @override
  String get jobsSendApplication => 'Application bhejein';

  @override
  String get jobsSending => 'Bhej rahe hain';

  @override
  String get jobsYourAnswerName => 'aapka jawab';

  @override
  String get jobsYes => 'Haan';

  @override
  String get jobsNo => 'Nahi';

  @override
  String get jobsVerifiedCompany => 'Verified company';

  @override
  String get jobsClosed => 'Band';

  @override
  String jobsAppliedCount(int count) {
    return '$count ne apply kiya';
  }

  @override
  String get jobsLocation => 'Location';

  @override
  String get jobsJobType => 'Job type';

  @override
  String get jobsWorkMode => 'Kaam ka tarika';

  @override
  String get jobsExperience => 'Experience';

  @override
  String get jobsEducation => 'Padhai';

  @override
  String get jobsOpenings => 'Openings';

  @override
  String get jobsHiring => 'Bharti';

  @override
  String get jobsNoLongerTaking => 'Ab applications nahi le rahe';

  @override
  String get jobsSkills => 'Skills';

  @override
  String get jobsAboutJob => 'Job ke baare mein';

  @override
  String get jobsRequirements => 'Zarooratein';

  @override
  String get jobsResponsibilities => 'Zimmedariyan';

  @override
  String get jobsPerks => 'Aapko kya milega';

  @override
  String get jobsDocuments => 'Saath laane wale documents';

  @override
  String get jobsDocumentsNote => 'Inhe interview ya joining par dikhayein. Usse pehle copy na bhejein aur paise na dein.';

  @override
  String get jobsInterviewSteps => 'Interview kaise hoga';

  @override
  String get jobsBenefits => 'Fayde';

  @override
  String get jobsSimilarJobs => 'Milti julti jobs';

  @override
  String get jobsSaved => 'Job save ho gayi';

  @override
  String get jobsRemovedFromSaved => 'Saved se hata diya';

  @override
  String get jobsRemoveFromSaved => 'Saved se hatayein';

  @override
  String get jobsSaveJob => 'Job save karein';

  @override
  String get jobsApplyNow => 'Abhi apply karein';

  @override
  String get jobsApplicationsClosed => 'Applications band';

  @override
  String get jobsFindNext => 'Apni agli job dhoondhein';

  @override
  String get jobsSearchHint => 'Job title, skill ya company';

  @override
  String get jobsClearSearch => 'Search saaf karein';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count jobs', one: '$count job', zero: '$count jobs');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'Koi job match nahi hui';

  @override
  String get jobsNoMatchBody => 'Kam filters ya kuch aur search try karein.';

  @override
  String get jobsAppsForSeekers => 'Applications job dhoondhne walon ke liye hain';

  @override
  String get jobsAppsForSeekersBody => 'Aap business account se sign in hain. Apni applications dekhne ke liye job seeker account se log in karein.';

  @override
  String get jobsTrackEvery => 'Jin jobs par apply kiya, sab ko track karein';

  @override
  String get jobsAll => 'Sab';

  @override
  String get jobsNothingInList => 'Is list mein kuch nahi';

  @override
  String get jobsTryAnotherStage => 'Doosra stage try karein.';

  @override
  String get jobsNoApplications => 'Abhi koi application nahi';

  @override
  String get jobsNoApplicationsBody => 'Kisi job par apply karein aur har step yahan dekhein: dekha gaya, shortlist, interview, hired.';

  @override
  String get jobsFindJobs => 'Jobs dhoondhein';

  @override
  String get jobsMyApplications => 'Meri applications';

  @override
  String get jobsWithdrawQ => 'Apni application wapas lein?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title ke liye aap par vichaar nahi hoga. Ye wapas nahi hoga.';
  }

  @override
  String get jobsKeepIt => 'Rehne dein';

  @override
  String get jobsWithdraw => 'Wapas lein';

  @override
  String get jobsWithdrawn => 'Application wapas le li';

  @override
  String get jobsRejectedNote => 'Is baar select nahi hue. Employer ne doosre candidates ko chuna.';

  @override
  String get jobsWithdrewNote => 'Aapne ye application wapas le li.';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago apply kiya';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago update hua';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'Stage: $stage';
  }

  @override
  String get companyCity => 'City';

  @override
  String get companyTypeCity => 'City type karein';

  @override
  String companyClearFilter(String label) {
    return '$label hatayein';
  }

  @override
  String get companyIntro => 'Profiles aur open jobs. Seedhe apply karein, free.';

  @override
  String get companyNameHint => 'Company ka naam';

  @override
  String get companyIndustry => 'Industry';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count companies mili',
      one: '$count company mili',
      zero: '$count companies mili',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'Abhi bharti karne wali companies';

  @override
  String get companiesNoMatch => 'Koi company match nahi hui';

  @override
  String get companiesNoneYet => 'Abhi koi company nahi';

  @override
  String get companiesNoMatchBody => 'Chhota naam ya kam filters try karein.';

  @override
  String get companiesNoneYetBody => 'Companies judne par yahan dikhengi.';

  @override
  String get companiesClearAll => 'Sab filters hatayein';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count open jobs', one: '$count open job', zero: '$count open jobs');
    return '$_temp0';
  }

  @override
  String get companyTitle => 'Company';

  @override
  String companyCouldNotOpen(String url) {
    return '$url khul nahi saka';
  }

  @override
  String get companySize => 'Company ka size';

  @override
  String get companyFounded => 'Shuru hui';

  @override
  String get companyHeadquarters => 'Headquarters';

  @override
  String get companyType => 'Type';

  @override
  String get companyWebsite => 'Website';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs post hui',
      one: '$count job post hui',
      zero: '$count jobs post hui',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name ke baare mein';
  }

  @override
  String companyNoDescription(String name) {
    return '$name ne abhi tak description nahi daala.';
  }

  @override
  String get companyMission => 'Mission';

  @override
  String get companyBenefits => 'Fayde';

  @override
  String companyJobsAt(String name) {
    return '$name mein jobs';
  }

  @override
  String get companyNoOpenJobs => 'Abhi koi open job nahi';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name ki nayi jobs yahan aur jobs page par dikhengi.';
  }

  @override
  String get companyBrowseAllJobs => 'Sab jobs dekhein';

  @override
  String blogMinRead(int n) {
    return '$n min padhein';
  }

  @override
  String get blogAll => 'Sab';

  @override
  String get blogIntro => 'Job search, paise aur roz ke kaam ke liye tips.';

  @override
  String get blogSearchHint => 'Blog mein search karein';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count posts', one: '$count post', zero: '$count posts');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'Blog';

  @override
  String get blogEmptyTitle => 'Yahan abhi koi post nahi';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" ke liye kuch nahi. Chhota word try karein, ya koi category dekhein.';
  }

  @override
  String get blogEmptyBody => 'Koi category dekhein, ya sab posts dekhein.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count baar padha gaya', one: '$count baar padha gaya');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'Aksar poochhe jaane wale sawaal';

  @override
  String get blogWrittenBy => 'Lekhak';

  @override
  String get blogReadNext => 'Aage padhein';

  @override
  String get gamesIntro => 'Free brain, word, memory aur trivia games. Upar badhne par levels mushkil hote jaate hain.';

  @override
  String get gamesAll => 'Sab games';

  @override
  String get gamesTitle => 'Games';

  @override
  String get gamesEmptyTitle => 'Yahan abhi koi game nahi';

  @override
  String get gamesEmptyBody => 'Doosri category try karein.';

  @override
  String get gamesCoins => 'Coins';

  @override
  String get gamesDayStreak => 'Din ki streak';

  @override
  String get gamesPlayToday => 'Ise banaye rakhne ke liye aaj khelein';

  @override
  String get gamesBestStreak => 'Sabse lambi streak';

  @override
  String get gamesPlays => 'Kitni baar khela';

  @override
  String get gamesGuestPitch => 'Streak banaye rakhne, coins kamaane aur leaderboards mein aane ke liye log in karein.';

  @override
  String gamesDaily(String date) {
    return 'Daily challenge · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count baar khela';
  }

  @override
  String gamesBest(String score) {
    return 'Best $score';
  }

  @override
  String get gamesGame => 'Game';

  @override
  String get gamesSeeAll => 'Sab games dekhein';

  @override
  String gamesYourBest(String score) {
    return 'Aapka best $score';
  }

  @override
  String get gamesNotAvailable => 'Ye game uplabdh nahi hai';

  @override
  String get gamesTryAnother => 'Abhi koi aur game try karein.';

  @override
  String get gamesPlay => 'Khelein';

  @override
  String get gamesOpensInTab => 'App ke andar browser tab mein khulta hai.';

  @override
  String get toolsCouldNotOpenPage => 'Ye page khul nahi saka. Phir try karein.';

  @override
  String get toolsTool => 'Tool';

  @override
  String get toolsSeeAll => 'Sab tools dekhein';

  @override
  String get toolsNotAvailable => 'Ye tool uplabdh nahi hai';

  @override
  String get toolsNotAvailableBody => 'Ye update ho raha hai. Abhi koi aur tool try karein.';

  @override
  String get toolsOpen => 'Tool kholein';

  @override
  String get toolsAllChip => 'Sab';

  @override
  String get toolsIntro => 'Calculators, converters, text, image aur developer tools. Sign-up ki zaroorat nahi.';

  @override
  String get toolsSearchHint => 'Tools search karein, jaise EMI ya GST';

  @override
  String get toolsMostUsed => 'Sabse zyada use hone wale';

  @override
  String toolsResultsFor(String term) {
    return '“$term” ke results';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” ke results · $count';
  }

  @override
  String get toolsAll => 'Sab tools';

  @override
  String toolsAllCount(int count) {
    return 'Sab tools · $count';
  }

  @override
  String get toolsTitle => 'Free tools';

  @override
  String get toolsEmptyTitle => 'Yahan koi tool nahi';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" ke liye abhi koi tool nahi. Koi aur word try karein, ya koi category dekhein.';
  }

  @override
  String get toolsEmptyBody => 'Iski jagah koi category dekhein.';

  @override
  String toolsUseCount(String count) {
    return '$count baar use hua';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url khul nahi saka';
  }

  @override
  String get infoOfficialSource => 'Official source';

  @override
  String infoGovNotice(String site) {
    return '$site ek private platform hai aur kisi sarkari sanstha ka pratinidhi nahi hai. Ye jaankari sirf aam margdarshan ke liye hai; latest rules ke liye official source dekhein.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'Official source: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'Disclaimer aur sab official sources';

  @override
  String get homeSearch => 'Search';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String homeNotificationsUnread(int count) {
    return 'Notifications, $count unread';
  }

  @override
  String get homeGuestTitle => 'Aapke paas jobs, ghar aur deals';

  @override
  String homeGoodMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get homeWhatsNew => 'Aaj kya naya hai, dekhein.';

  @override
  String homeWhatsNewIn(String city) {
    return '$city mein aaj aapke liye kya naya hai, dekhein.';
  }

  @override
  String get homeLatestJobs => 'Latest jobs';

  @override
  String homeJobsIn(String city) {
    return '$city mein jobs';
  }

  @override
  String get homeAllJobs => 'Sab jobs';

  @override
  String get homeFreshAds => 'Naye ads';

  @override
  String get homeFreshAdsNear => 'Aapke paas naye ads';

  @override
  String get homeSeeAll => 'Sab dekhein';

  @override
  String get homePickCity => 'City chunein';

  @override
  String get homeOneAccount => 'Ek free account';

  @override
  String get homeOneAccountBody => 'Jobs par apply karein, ads save karein aur sellers se chat karein.';

  @override
  String get homeNothingYet => 'Yahan abhi kuch nahi';

  @override
  String get homeHeroLine1 => 'Kaam bhi.';

  @override
  String get homeHeroLine2 => 'Saamaan bhi.';

  @override
  String get homeHeroLine3 => 'Sab paas mein.';

  @override
  String get homeHeroSub => 'Aapke paas jobs, daily kaam aur badhiya deals.';

  @override
  String get homeSearchHint => 'Ghar, jobs, cars, phones search karein…';

  @override
  String get homeExplore => 'Category se dekhein';

  @override
  String get homeLocalWork => 'Aaj ka kaam: daily work';

  @override
  String get homeAllLocalWork => 'Sab local kaam';

  @override
  String get homeTrustTitle => 'India ka bharosemand local marketplace';

  @override
  String get homeTrust1Title => 'Verified log';

  @override
  String get homeTrust1 => 'Har post par check kiye gaye phone numbers aur companies mark hoti hain.';

  @override
  String get homeTrust2Title => 'Number share kiye bina chat';

  @override
  String get homeTrust2 => 'Pehle QuikJob ke andar baat karein; number tabhi share karein jab aap chahein.';

  @override
  String get homeTrust3Title => 'Post karna hamesha free';

  @override
  String get homeTrust3 => 'Jobs, daily kaam aur ads, ek minute mein bina kharche post karein.';

  @override
  String get tfTitle => 'Two-step verification';

  @override
  String get tfAppBody => 'Apna authenticator app kholein aur is account ke liye dikh raha 6 digit code daalein.';

  @override
  String get tfBackupBody => 'Ise on karte samay save kiye backup codes mein se ek daalein. Har code ek hi baar chalta hai.';

  @override
  String get tfAppLabel => 'App se mila code';

  @override
  String get tfBackupLabel => 'Backup code';

  @override
  String get tfUseBackup => 'Phone kho gaya? Backup code use karein';

  @override
  String get tfUseApp => 'Authenticator app use karein';

  @override
  String get tfExpiredTitle => 'Phir se sign in karein';

  @override
  String get tfExpiredBody => 'Is sign-in mein bahut der lagi ya bahut galat codes daale gaye. Naya mauka paane ke liye apni details phir daalein.';

  @override
  String get tfBackToLogin => 'Log in par wapas';

  @override
  String get valSecondFactor => 'Authenticator app ka 6 digit code, ya backup code daalein.';

  @override
  String get valTotp => 'App ka 6 digit code daalein.';

  @override
  String get tfPitch => 'Har login par aapke phone se ek code, taaki sirf password se koi andar na aa sake.';

  @override
  String get tfOnTitle => 'Two-step verification on hai';

  @override
  String get tfOffTitle => 'Two-step verification off hai';

  @override
  String get tfOffBody =>
      'Free authenticator app se ise on karein. Agar kisi ko aapka password pata chal bhi jaaye, to wo aapke phone ke bina log in nahi kar payega.';

  @override
  String get tfUnavailable => 'Two-step verification abhi uplabdh nahi hai. Thodi der baad phir check karein.';

  @override
  String get tfTurnOn => 'On karein';

  @override
  String get tfTurnOff => 'Off karein';

  @override
  String get tfTurnedOff => 'Two-step verification off hai.';

  @override
  String get tfAppRow => 'Authenticator app';

  @override
  String tfOnSince(String when) {
    return '$when on kiya. Har login par iska code maanga jaata hai.';
  }

  @override
  String get tfBackupRow => 'Backup codes';

  @override
  String tfCodesLeft(int n) {
    return '$n codes bache hain.';
  }

  @override
  String get tfNoneLeft => 'Koi nahi bacha. Abhi naye lein.';

  @override
  String get tfNewCodes => 'Naye backup codes';

  @override
  String get tfOffWarning => 'Aapka account sirf password ya login code se surakshit rahega.';

  @override
  String get tfSetupTitle => 'Apna authenticator app set up karein';

  @override
  String get tfStep1 => 'Authenticator app install karein';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator ya Authy, Play Store aur App Store par free.';

  @override
  String tfStep2(String site) {
    return 'App mein $site jodein';
  }

  @override
  String get tfStep2Body => 'App kholne ke liye button dabayein. Agar na khule, to key copy karke app mein khud jodein.';

  @override
  String get tfOpenApp => 'Authenticator app mein kholein';

  @override
  String get tfNoApp => 'Koi authenticator app nahi mila. Play Store se install karke phir try karein.';

  @override
  String get tfKeyLabel => 'Key';

  @override
  String get tfCopyKey => 'Key copy karein';

  @override
  String get tfKeyCopied => 'Key copy ho gayi';

  @override
  String get tfStep3 => 'App mein dikh raha 6 digit code daalein';

  @override
  String get tfSaveTitle => 'Apne backup codes save karein';

  @override
  String get tfSaveBody =>
      'Agar phone kho jaaye, to har code se ek baar log in kar sakte hain. Inhe kisi safe jagah rakhein, jaise password manager ya print karke. Hum inhe dobara nahi dikhayenge.';

  @override
  String get tfCopyAll => 'Sab copy karein';

  @override
  String get tfCodesCopied => 'Backup codes copy ho gaye';

  @override
  String get tfSaved => 'Maine save kar liye';

  @override
  String get tfConfirmOffTitle => 'Two-step verification off karein';

  @override
  String get tfConfirmOffBody => 'Ye aap hi hain, ye pakka karne ke liye authenticator app ka code ya backup code daalein.';

  @override
  String get tfConfirmNewTitle => 'Naye backup codes lein';

  @override
  String get tfConfirmNewBody =>
      'Aapke purane backup codes kaam karna band kar denge. Authenticator app ka code ya apne backup codes mein se ek daalein.';

  @override
  String get tfConfirmLabel => 'App code ya backup code';

  @override
  String pnTitle(int percent) {
    return 'Aapki profile $percent% poori hai';
  }

  @override
  String pnNext(String step) {
    return 'Agla step: $step';
  }

  @override
  String get pnNotNow => 'Abhi nahi';

  @override
  String get pnFinish => 'Apni profile poori karein';

  @override
  String get pnPhone => 'Apna mobile number verify karein';

  @override
  String get pnPhoneHint => 'Buyers aur employers verified number par bharosa karte hain.';

  @override
  String get pnPhoto => 'Profile photo lagayein';

  @override
  String get pnPhotoHint => 'Photo se chat zyada bharosemand lagti hai.';

  @override
  String get pnCity => 'Apna shehar chunein';

  @override
  String get pnCityHint => 'Hum pehle aapke paas ki jobs aur ads dikhate hain.';

  @override
  String get pnHeadline => 'Ek line mein apna parichay likhein';

  @override
  String get pnHeadlineHint => 'Ek line, jaise \"Driver, 5 saal\".';

  @override
  String get pnAbout => 'Apne baare mein kuch lines likhein';

  @override
  String get pnAboutHint => 'Aapka kaam, skills ya aap kya bechte hain.';

  @override
  String get pnEmail => 'Apna email verify karein';

  @override
  String get pnEmailHint => 'Updates ke liye aur account wapas paane ke liye.';

  @override
  String get pnPassword => 'Password set karein';

  @override
  String get pnPasswordHint => 'Code ka intezaar kiye bina log in karein.';

  @override
  String get accTabShop => 'Kharch karo';

  @override
  String get shopTitle => 'Apne coins kharch karo';

  @override
  String get shopIntro => 'Coins se app mein kuch dinon ke liye extras milte hain. Inki koi paise wali value nahi hai.';

  @override
  String shopBalance(String coins) {
    return 'Aapke paas $coins coins hain';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days din', one: '$days din');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price coins';
  }

  @override
  String shopUse(String price) {
    return '$price coins lagao';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: '$coins coins aur chahiye',
      one: '$coins coin aur chahiye',
      zero: '$coins coins aur chahiye',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'Abhi shop mein kuch nahi hai';

  @override
  String get shopEmptyBody => 'Thodi der baad dekhein.';

  @override
  String get shopOnNow => 'Abhi chalu';

  @override
  String shopAdFreeUntil(String date) {
    return '$date tak koi ads nahi dikhenge';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'Boosted: $title, $date tak';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price coins kharch karein?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$name, $days ke liye.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'Ad: $title';
  }

  @override
  String get shopConfirmNote => 'Kharch kiye coins wapas nahi milte.';

  @override
  String get shopSpend => 'Coins kharch karo';

  @override
  String shopDoneBoost(String date) {
    return 'Aapka ad $date tak boosted hai.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date tak koi ads nahi dikhenge.';
  }

  @override
  String get shopPickAd => 'Boost ke liye ad chunein';

  @override
  String get shopNoLiveAds => 'Koi live ad nahi';

  @override
  String get shopNoLiveAdsBody => 'Sirf live ad hi boost ho sakta hai. Pehle ek ad post karein.';

  @override
  String shopBoosting(String title) {
    return 'Boost hoga: $title';
  }

  @override
  String get shopPickAnother => 'Doosra chunein';

  @override
  String get adsBoost => 'Boost karo';

  @override
  String adsBoostedUntil(String date) {
    return '$date tak boosted';
  }

  @override
  String get adsFeatured => 'Featured';

  @override
  String accSpentAgo(String ago) {
    return 'Shop mein kharch · $ago';
  }

  @override
  String get alertsJobTitle => 'Job alerts';

  @override
  String get alertsAdTitle => 'Saved searches';

  @override
  String get alertsCreate => 'Alert banayein';

  @override
  String get alertsSaveSearch => 'Search save karein';

  @override
  String get alertsCreateJobTitle => 'Job alert banayein';

  @override
  String get alertsSaveSearchTitle => 'Yeh search save karein';

  @override
  String get alertsJobHint => 'In filters se match hone wali nayi jobs aane par hum aapko batayenge.';

  @override
  String get alertsAdHint => 'Is search se match hone wale naye ads aane par hum aapko batayenge.';

  @override
  String get alertsNameLabel => 'Naam';

  @override
  String get alertsNameField => 'naam';

  @override
  String get alertsHowOftenLabel => 'Kitni baar';

  @override
  String get alertsJobCreated => 'Job alert ban gaya';

  @override
  String get alertsSearchSaved => 'Search save ho gayi';

  @override
  String get alertsAllJobs => 'Sabhi jobs';

  @override
  String get alertsAllAds => 'Sabhi ads';

  @override
  String get alertsForSeekers => 'Job alerts job dhoondhne walon ke liye hain';

  @override
  String get alertsForSeekersBody => 'Aap business account se logged in hain. Job alerts ke liye job seeker account se log in karein.';

  @override
  String get alertsJobEmpty => 'Abhi koi job alert nahi';

  @override
  String get alertsJobEmptyBody => 'Jobs search karein, phir “Alert banayein” dabayein. Nayi jobs match hone par hum batayenge.';

  @override
  String get alertsAdEmpty => 'Koi saved search nahi';

  @override
  String get alertsAdEmptyBody => 'Ads search karein, phir “Search save karein” dabayein. Kuch naya match hone par hum batayenge.';

  @override
  String get alertsSearchAds => 'Ads search karein';

  @override
  String alertsLastSent(String date) {
    return 'Aakhri alert $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date ko save kiya';
  }

  @override
  String alertsOnFor(String name) {
    return '$name ke alerts';
  }

  @override
  String alertsDelete(String name) {
    return '$name hatayein';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” hatayein?';
  }

  @override
  String get alertsDeleteBody => 'Iske alerts aane band ho jayenge.';

  @override
  String get alertsDeleted => 'Hata diya';

  @override
  String get alertsJobMatches => 'Match hone wali jobs';

  @override
  String get alertsAdMatches => 'Match hone wale ads';

  @override
  String get alertsNoMatches => 'Abhi kuch match nahi hua';

  @override
  String get alertsNoMatchesBody => 'Kuch naya aane par hum aapko batayenge.';

  @override
  String get jobsNeverPay => 'Job ke liye kabhi paise na dein. Asli employer fees, deposit ya uniform charge nahi maangte.';

  @override
  String get gamesEarnTitle => 'Khelein aur coins kamaayein';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'Har poore kiye game par +$coins coins (din mein $cap games tak)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'Naya level ya daily challenge poora karne par +$coins coins';
  }

  @override
  String get gamesEarnBadge => 'Badge jeetne par extra coins';

  @override
  String get gamesEarnSpend => 'Coins paise nahi hain. Inhe app mein ad-free time aur apne ads boost karne mein use karein.';

  @override
  String get gamesEarnShop => 'Coins se kya milta hai';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins coins';
  }

  @override
  String get toolsBreakTitle => 'Thoda break lein: ek game khelein';

  @override
  String get toolsBreakTitleEarn => 'Thoda break lein: game khelein aur coins kamaayein';

  @override
  String get toolsBreakBody => 'Chhote word, memory aur dimaagi games.';

  @override
  String get bannerAdLabel => 'Vigyapan';

  @override
  String get accountVerification => 'Verification';

  @override
  String get accountReviews => 'Reviews';

  @override
  String get accountFeedback => 'Feedback bhejein';

  @override
  String get verifyIntro => 'Hamari team aapka document check karke Verified nishan lagati hai.';

  @override
  String get verifyNoneTitle => 'Aapke account ke liye abhi koi check nahi hai';

  @override
  String get verifyNoneText => 'Pehle koi ad ya local job post karein. Phir aap yahan identity check ke liye keh sakte hain.';

  @override
  String get verifyCompanyFirst => 'Pehle apni company banayein. Phir uske papers yahan bhej sakte hain.';

  @override
  String get verifyCreateCompany => 'Company banayein';

  @override
  String get verifyIdentityHint => 'Aapke ads aur local jobs par naam ke saath nishan dikhta hai.';

  @override
  String verifyCompanyHint(String name) {
    return '$name ke liye Verified nishan dikhta hai.';
  }

  @override
  String get verifySend => 'Documents bhejein';

  @override
  String get verifyAgain => 'Phir se bhejein';

  @override
  String get verifyWithdraw => 'Wapas lein';

  @override
  String get verifyWithdrawQ => 'Ye request wapas lein?';

  @override
  String get verifyWithdrawText => 'Aapke documents abhi delete ho jayenge. Baad mein phir bhej sakte hain.';

  @override
  String verifyNumberEnd(String end) {
    return 'Number ke aakhir mein $end hai';
  }

  @override
  String get verifyDocType => 'Kaun sa document?';

  @override
  String get verifyNumber => 'Document par likha number';

  @override
  String get verifyFiles => 'Document ki photo ya PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, har file $mb MB tak';
  }

  @override
  String get verifyAdd => 'File jodein';

  @override
  String get verifyUploading => 'Upload ho raha hai';

  @override
  String verifyRemove(String name) {
    return '$name hatayein';
  }

  @override
  String get verifyNoAadhaar => 'Apna Aadhaar card na bhejein. Hum use accept nahi karte.';

  @override
  String get verifyPrivate =>
      'Aapke documents sirf hamari checking team, sirf isi check ke liye khol sakti hai, aur har baar kholna record hota hai.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hum jawab ke $n din baad unhe delete kar dete hain aur number ke sirf aakhri akshar rakhte hain.',
      one: 'Hum jawab ke $n din baad unhe delete kar dete hain aur number ke sirf aakhri akshar rakhte hain.',
      zero: 'Hum jawab ke $n din baad unhe delete kar dete hain aur number ke sirf aakhri akshar rakhte hain.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'Main sehmat hoon ki $site meri details check karne ke liye in documents ka istemal kare.';
  }

  @override
  String get verifySubmit => 'Check ke liye bhejein';

  @override
  String get verifySent => 'Bhej diya. Hamara jawab aapko notifications mein milega.';

  @override
  String get verifyBadge => 'Identity verified';

  @override
  String reviewScore(int n) {
    return '5 mein se $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reviews', one: '$n review', zero: '$n reviews');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'Zyada reviews aane par average dikhega.';

  @override
  String get reviewNone => 'Abhi koi review nahi';

  @override
  String get reviewWrite => 'Review likhein';

  @override
  String get reviewEdit => 'Apna review badlein';

  @override
  String get reviewDelete => 'Review delete karein';

  @override
  String get reviewDeleteQ => 'Ye review delete karein?';

  @override
  String get reviewDeleteText => 'Ye us page se bhi hat jayega jahan log ise padhte hain.';

  @override
  String get reviewStars => 'Aapki rating';

  @override
  String get reviewHeading => 'Title';

  @override
  String get reviewText => 'Aapka review';

  @override
  String get reviewHintCompany => 'Wahan apply karna ya kaam karna kaisa raha? Naam aur phone number na likhein.';

  @override
  String get reviewHintSeller => 'Kya cheez waisi hi thi jaisi batayi gayi aur deal sahi rahi? Phone number na likhein.';

  @override
  String get reviewRelation => 'Aap is company ko kaise jaante hain?';

  @override
  String get reviewSend => 'Review bhejein';

  @override
  String get reviewSentCheck => 'Dhanyavaad. Dikhane se pehle hamari team ise padhti hai.';

  @override
  String get reviewSentLive => 'Dhanyavaad. Aapka review ab dikh raha hai.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Aap ise $n din tak badal sakte hain.',
      one: 'Aap ise $n din tak badal sakte hain.',
      zero: 'Aap ise $n din tak badal sakte hain.',
    );
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'Aapka naam nahi dikhaya jata.';

  @override
  String get reviewShortName => 'Sirf aapka pehla naam aur ek akshar dikhta hai.';

  @override
  String get reviewAnswerCompany => 'Company ka jawab';

  @override
  String get reviewAnswerSeller => 'Seller ka jawab';

  @override
  String get reviewAnswer => 'Jawab dein';

  @override
  String get reviewYourAnswer => 'Aapka jawab';

  @override
  String get reviewAnswerHint => 'Aap ek baar jawab de sakte hain. Dikhane se pehle hamari team ise padhti hai.';

  @override
  String get reviewReport => 'Report karein';

  @override
  String get reviewReportTitle => 'Is review mein kya galat hai?';

  @override
  String get reviewNote => 'Aur batayein';

  @override
  String get reviewReported => 'Dhanyavaad. Hamari team ise dekhegi.';

  @override
  String get reviewWhoCompany => 'Is company mein apply karne wale log review likh sakte hain.';

  @override
  String get reviewWhoSeller => 'Jin buyers ko seller ne confirm kiya, wo deal ka review likh sakte hain.';

  @override
  String get reviewIntro => 'Aapke likhe reviews, aur aapke ya aapki company ke baare mein reviews.';

  @override
  String get reviewToWrite => 'Deal kaisi rahi?';

  @override
  String reviewBought(String title) {
    return 'Aapne $title kharida';
  }

  @override
  String get reviewWritten => 'Aapke likhe reviews';

  @override
  String get reviewReceived => 'Aapke baare mein reviews';

  @override
  String get reviewWrittenNone => 'Company ki job mein apply karne ke baad uska, aur deal ke baad seller ka review likh sakte hain.';

  @override
  String get reviewReceivedNone => 'Aapke ya aapki company ke approved reviews yahan dikhenge.';

  @override
  String get reviewMore => 'Aur reviews';

  @override
  String get feedbackIntro => 'Batayein kya achha hai aur kya nahi. Ise sirf hamari team padhti hai.';

  @override
  String feedbackStars(String site) {
    return 'Aapko $site kaisa lagta hai?';
  }

  @override
  String get feedbackText => 'Aapki baat';

  @override
  String get feedbackThanks => 'Dhanyavaad. Hamari team har message padhti hai.';

  @override
  String get soldWho => 'Ise kisne kharida? Phir wo deal ka review likh sakenge.';

  @override
  String get soldSkip => 'Main nahi batana chahta';

  @override
  String get valAadhaar => 'Ye Aadhaar number lagta hai. Hum Aadhaar accept nahi karte. Koi aur document dein.';

  @override
  String get valDocNumber => 'Number waisa hi likhein jaisa document par hai.';

  @override
  String get valDocType => 'Wo document chunein jo aap bhej rahe hain.';

  @override
  String get valDocFiles => 'Document ki photo ya PDF jodein.';

  @override
  String get valDocConsent => 'Pehle check ke liye sehmati dein.';

  @override
  String get valStars => '1 se 5 star chunein.';

  @override
  String get valRelation => 'Chunein ki aap is company ko kaise jaante hain.';

  @override
  String get valReviewReason => 'Reason chunein.';

  @override
  String get valReviewWrong => 'Batayein kya galat hai.';

  @override
  String valTooShort(int n) {
    return 'Kam se kam $n akshar likhein.';
  }

  @override
  String get accountLimits => 'Account par rok';

  @override
  String get limitsIntro => 'Hamari team ne aapke account par kya roka hai, kyon, aur kab tak.';

  @override
  String get limitsNone => 'Koi rok nahi';

  @override
  String get limitsNoneText => 'Aap pehle ki tarah post, message aur apply kar sakte hain.';

  @override
  String get limitsPaused => 'Roka gaya';

  @override
  String limitsUntil(String date) {
    return '$date tak';
  }

  @override
  String get limitsUntilLifted => 'Jab tak hamari team ise na hataye';

  @override
  String limitsEndedOn(String date) {
    return '$date ko khatam';
  }

  @override
  String get limitsWhy => 'Kaaran';

  @override
  String get limitsTeam => 'Hamari team ki taraf se';

  @override
  String get limitsAppealTitle => 'Appeal karein';

  @override
  String get limitsAppealHint => 'Har rok par ek baar appeal kar sakte hain. Apne shabdon mein batayein ki kya hua tha.';

  @override
  String get limitsAppealLabel => 'Aapki appeal';

  @override
  String get limitsSend => 'Appeal bhejein';

  @override
  String get limitsSent => 'Appeal bhej di gayi. Hamari team ise padhkar yahin jawab degi.';

  @override
  String get limitsAnswer => 'Hamara jawab';

  @override
  String get limitsBanner => 'Aapke account par kuch cheezein roki gayi hain.';

  @override
  String get limitsBannerLink => 'Kaaran dekhein aur appeal karein';

  @override
  String get coursesTitle => 'Ye skills seekhein';

  @override
  String get coursesAll => 'Saare courses';

  @override
  String get coursesOpen => 'Course dekhein';

  @override
  String get coursesFree => 'Free';

  @override
  String get coursesPaidLink => 'Paid link: join karne par humein kamai ho sakti hai';

  @override
  String gateMore(String count) {
    return '$count aur';
  }

  @override
  String get festivalSee => 'Details dekhein';

  @override
  String festivalCoins(String times) {
    return 'Abhi check-in aur games par $times guna coins mil rahe hain.';
  }

  @override
  String moveTitle(String city) {
    return '$city ja rahe hain?';
  }

  @override
  String get moveBody => 'Wahan ke live ads, jo basne mein kaam aayenge.';

  @override
  String get moveRooms => 'Kamre aur ghar';

  @override
  String get moveBikes => 'Bikes';

  @override
  String get moveFurniture => 'Furniture';

  @override
  String get ljWorkAgree => 'Ek din tay karein';

  @override
  String get ljWorkAgreeHint => 'Yeh tabhi karein jab aap dono raazi hon. Us din ke baad aap dono bata sakte hain ki kaam kaisa raha.';

  @override
  String get ljWorkDay => 'Kaam ka din';

  @override
  String get ljWorkSaveDay => 'Din save karein';

  @override
  String ljWorkAgreed(String date) {
    return 'Tay din: $date';
  }

  @override
  String get ljWorkHow => 'Kaisa raha?';

  @override
  String get ljWorkCame => 'Kaam hua';

  @override
  String get ljWorkNoShow => 'Doosra vyakti nahi aaya';

  @override
  String get ljWorkNotPaid => 'Mujhe paise nahi mile';

  @override
  String get ljWorkNote => 'Kya hua? (optional)';

  @override
  String get ljWorkSend => 'Bhejein';

  @override
  String ljWorkYouSaid(String what) {
    return 'Aapne kaha: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name ne kaha: $what';
  }

  @override
  String get ljWorkAboutCame => 'kaam hua';

  @override
  String get ljWorkAboutNoShow => 'aap nahi aaye';

  @override
  String get ljWorkAboutNotPaid => 'unhe paise nahi mile';

  @override
  String get ljWorkWrong => 'Yeh sahi nahi hai';

  @override
  String get ljWorkWrongLabel => 'Asal mein kya hua?';

  @override
  String ljWorkWrongHint(String date) {
    return 'Aap $date tak ek baar objection kar sakte hain. Hamari team aap dono ki baat padhti hai.';
  }

  @override
  String get ljWorkOpen => 'Abhi kuch tay nahi hua hai.';

  @override
  String get ljWorkObjected => 'Hamari team ise dekh rahi hai.';

  @override
  String get ljWorkUpheld => 'Hamari team ne yeh report sahi maani.';

  @override
  String get ljWorkOverturned => 'Hamari team ne yeh report nahi maani.';

  @override
  String ljWorkReason(String text) {
    return 'Wajah: $text';
  }

  @override
  String get adsMayBeGone => 'Shayad ab nahi hai';

  @override
  String get adsMayBeGoneNote => 'Owner ne kuch samay se jawab nahi diya hai. Jaane se pehle pooch lein.';

  @override
  String get adsStillAsk => 'Kya yeh ab bhi available hai? Logon ne aapko likha aur jawab nahi mila.';

  @override
  String get adsStillYes => 'Haan, ab bhi available hai';

  @override
  String get ljInterestedJobs => 'Jin jobs mein mera interest hai';

  @override
  String get ljInterestedJobsNone => 'Aapne abhi tak interest nahi dikhaya';

  @override
  String get ljInterestedJobsHow => 'Kisi job par “Mujhe interest hai” dabayein, poster ko aapka number mil jaayega. Wo jobs yahan dikhengi.';

  @override
  String get bannerSponsored => 'Sponsored';

  @override
  String get plansTitle => 'Aapke plans';

  @override
  String plansUntil(String day) {
    return '$day tak';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start se $end tak';
  }

  @override
  String plansCompany(String name) {
    return '$name ke liye';
  }

  @override
  String plansAds(int count) {
    return 'Har section mein $count aur free ads';
  }

  @override
  String plansLocalJobs(int count) {
    return '$count aur free local jobs';
  }

  @override
  String plansJobsDay(int count) {
    return 'Roz $count aur job posts';
  }

  @override
  String get plansNoAds => 'Koi ad nahi dikhega';

  @override
  String get cpTitle => 'Career profile';

  @override
  String get cpForSeekers => 'Career profile job dhoondhne walon ke liye hai';

  @override
  String get cpForSeekersBody => 'Aap business account se logged in hain. Career profile banane ke liye job seeker account se log in karein.';

  @override
  String cpPercent(int percent) {
    return 'Aapki career profile $percent% poori hai';
  }

  @override
  String get cpCompleteBody => 'Employers ko zaroori har baat dikhti hai.';

  @override
  String get cpIncompleteBody => 'Neeche wale hisse jodein, taaki employers aapko behtar samajh sakein.';

  @override
  String get cpCompleteProfile => 'Profile poori karein';

  @override
  String get cpEditProfile => 'Profile badlein';

  @override
  String get cpFinish => 'Apni career profile poori karein';

  @override
  String get cpStepResume => 'Resume';

  @override
  String get cpStepSkills => 'Skills';

  @override
  String get cpStepExperience => 'Kaam ka experience';

  @override
  String get cpStepEducation => 'Padhai';

  @override
  String get cpStepPreference => 'Aapko kaisi job chahiye';

  @override
  String get cpStepSalary => 'Expected salary';

  @override
  String get cpStepNotice => 'Notice period';

  @override
  String get cpSaved => 'Save ho gaya';

  @override
  String get cpDeleted => 'Hata diya';

  @override
  String cpDeleteQ(String name) {
    return '$name hatayein?';
  }

  @override
  String get cpDeleteBody => 'Yeh aapki career profile se hat jayega.';

  @override
  String cpListFull(int max) {
    return 'Limit poori: yahan $max tak rakh sakte hain.';
  }

  @override
  String get cpResume => 'Saved resume';

  @override
  String get cpResumeNone => 'Abhi koi resume save nahi hai. Yahan ek save karein aur har application mein use karein.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types file, $mb MB tak.';
  }

  @override
  String get cpUploadResume => 'Resume upload karein';

  @override
  String get cpResumeReplace => 'Resume badlein';

  @override
  String get cpResumeSaved => 'Resume save ho gaya';

  @override
  String get cpResumeDeleted => 'Resume hata diya';

  @override
  String get cpResumeDeleteQ => 'Saved resume hatayein?';

  @override
  String get cpResumeDeleteBody => 'Jin employers ko aap application bhej chuke hain, woh apni mili copy ab bhi khol sakte hain.';

  @override
  String get cpFilesOpenFailed => 'Aapki files nahi khul payi. Phir se try karein.';

  @override
  String get cpSkills => 'Skills';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max mein se $count jode';
  }

  @override
  String get cpAddSkill => 'Skill jodein';

  @override
  String get cpSkillSearch => 'Skill likhein, jaise Excel ya driving';

  @override
  String get cpSkillsFull => 'Skills ki limit poori';

  @override
  String cpRemoveSkill(String name) {
    return '$name hatayein';
  }

  @override
  String get cpExperience => 'Kaam ka experience';

  @override
  String get cpFresher => 'Main fresher hoon';

  @override
  String get cpFresherHelp => 'Abhi kaam ka experience nahi hai. Ise on karein, employers ko pata chal jayega.';

  @override
  String get cpAddExperience => 'Kaam ka experience jodein';

  @override
  String get cpEditExperience => 'Kaam ka experience badlein';

  @override
  String get cpJobTitle => 'Job title';

  @override
  String get cpJobTitleHint => 'Jaise Sales executive';

  @override
  String get cpValJobTitle => 'job title';

  @override
  String get cpCompany => 'Company';

  @override
  String get cpValCompany => 'company ka naam';

  @override
  String get cpStarted => 'Kab shuru kiya';

  @override
  String get cpLeft => 'Kab chhoda';

  @override
  String get cpMonth => 'Mahina';

  @override
  String get cpYear => 'Saal';

  @override
  String get cpWorkHereNow => 'Main abhi yahin kaam karta/karti hoon';

  @override
  String get cpPresent => 'Ab tak';

  @override
  String get cpWhatYouDid => 'Wahan aapne kya kaam kiya';

  @override
  String get cpWhatYouDidHint => 'Aapka kaam, tools aur results';

  @override
  String get cpValWhatYouDid => 'kaam ki jaankari';

  @override
  String get cpPickMonth => 'Mahina chunein.';

  @override
  String get cpStartFuture => 'Shuruaat aage ki date nahi ho sakti.';

  @override
  String get cpEndMissing => 'Job chhodne ka mahina chunein, ya \"Main abhi yahin kaam karta/karti hoon\" on karein.';

  @override
  String get cpEndBeforeStart => 'End shuruaat se pehle nahi ho sakta.';

  @override
  String get cpEndFuture => 'End aage ki date nahi ho sakta.';

  @override
  String get cpEducation => 'Padhai';

  @override
  String get cpEducationNone => 'Pehle apni sabse oonchi padhai jodein.';

  @override
  String get cpAddEducation => 'Padhai jodein';

  @override
  String get cpEditEducation => 'Padhai badlein';

  @override
  String get cpLevel => 'Level';

  @override
  String get cpPickLevel => 'Apna level chunein.';

  @override
  String get cpCourse => 'Course ya degree';

  @override
  String get cpCourseHint => 'Jaise B.Com ya ITI Electrician';

  @override
  String get cpValCourse => 'course ya degree';

  @override
  String get cpInstitution => 'School ya college';

  @override
  String get cpValInstitution => 'school ya college ka naam';

  @override
  String get cpEndYear => 'Poora hone ka saal';

  @override
  String get cpEndYearHelp => 'Abhi padh rahe hain to khaali chhodein.';

  @override
  String get cpYearBad => 'Saal daalein.';

  @override
  String get cpYearTooOld => '1950 ke baad ka saal daalein.';

  @override
  String get cpYearTooFar => 'Yeh saal bahut aage ka hai.';

  @override
  String get cpStudying => 'Abhi padh rahe hain';

  @override
  String get cpPreferences => 'Aapko kaisi jobs chahiye';

  @override
  String cpPreferencesIntro(int max) {
    return '$max tak jodein. Kisi ko rokna ho to off karein.';
  }

  @override
  String get cpAddPreference => 'Chahi gayi job jodein';

  @override
  String get cpEditPreference => 'Chahi gayi job badlein';

  @override
  String get cpWantedJob => 'Kaun si job chahiye';

  @override
  String get cpWantedJobHint => 'Jaise Delivery driver';

  @override
  String get cpValWantedJob => 'chahi gayi job';

  @override
  String get cpAnyCity => 'Koi bhi shahar';

  @override
  String get cpPreferenceActive => 'Abhi yahi dhoondh rahe hain';

  @override
  String get cpPayNotice => 'Salary aur joining';

  @override
  String get cpExpectedSalary => 'Har mahine expected salary';

  @override
  String get cpExpectedSalaryHelp => 'Nahi batana to khaali chhodein.';

  @override
  String get cpSalaryTooBig => 'Yeh amount bahut bada hai.';

  @override
  String get cpNotice => 'Notice period';

  @override
  String get cpVisibility => 'Aapko kaun dhoondh sakta hai';

  @override
  String get cpVisibleSwitch => 'Employers ko meri profile dikhayein';

  @override
  String get cpVisibleHelp =>
      'On hone par candidates dhoondhne wale employers aapki career profile dekh sakte hain. Aapka phone number aur email chhupe rehte hain. Shuru mein off rehta hai.';

  @override
  String get cpUseSavedResume => 'Mera saved resume bhejein';

  @override
  String get cpUploadNewResume => 'Naya upload karein';

  @override
  String get dashTitle => 'Mera dashboard';

  @override
  String get dashLine => 'Aapki job search ek nazar mein';

  @override
  String get dashApplications => 'Applications';

  @override
  String get dashInProgress => 'Chal rahe';

  @override
  String get dashInterviews => 'Interviews';

  @override
  String get dashOffers => 'Offers';

  @override
  String get dashAlerts => 'Job alerts';

  @override
  String get dashRecentApplications => 'Recent applications';

  @override
  String get dashSeeAll => 'Sab dekhein';

  @override
  String get dashNoSaved => 'Kisi job par bookmark dabayein, woh yahan dikhegi.';

  @override
  String get dashVisible => 'Employers aapki profile dhoondh sakte hain';

  @override
  String get dashHidden => 'Aapki profile employers se chhupi hai';

  @override
  String get authOr => 'ya';

  @override
  String get authContinueGoogle => 'Google se continue karein';

  @override
  String get authContinueLinkedIn => 'LinkedIn se continue karein';

  @override
  String get authEmailLink => 'Email par sign-in link bhejein';

  @override
  String get authEmailLinkHint => 'Hum ek link bhejenge jo ek baar sign in karta hai. Password ki zaroorat nahi.';

  @override
  String get authSendLink => 'Link bhejein';

  @override
  String get authLinkSent => 'Apna email dekhein';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'Agar $email se koi account hai, to sign-in link bhej diya gaya hai. Ye ek baar, $minutes minute tak chalega.';
  }

  @override
  String get authProviderFinishing => 'Sign in ho raha hai…';

  @override
  String get authProviderFailed => 'Sign in poora nahi hua';

  @override
  String get authProviderStartAgain => 'Sign in par wapas jaayein';

  @override
  String get authProviderNoAccount => 'Is email se abhi koi account nahi hai. Pehle sign-up page par account banayein, phir ise jodein.';

  @override
  String get authMagicTitle => 'Apne link se sign in karein';

  @override
  String get authMagicText => 'Is phone par sign in karne ke liye button dabayein. Link ek hi baar chalta hai.';

  @override
  String get authMagicButton => 'Mujhe sign in karein';

  @override
  String get sigTitle => 'Passkey aur Google';

  @override
  String get sigIntro => 'Passkey aur woh Google ya LinkedIn accounts jinse aap sign in kar sakte hain.';

  @override
  String get sigPasskeys => 'Passkeys';

  @override
  String get sigPasskeysNote => 'Passkey website par jodein. Yahan aap uska naam badal ya use hata sakte hain.';

  @override
  String get sigNoPasskeys => 'Abhi koi passkey nahi.';

  @override
  String get sigSynced => 'Aapke devices par sync';

  @override
  String get sigOneDevice => 'Ek device par';

  @override
  String get sigNeverUsed => 'abhi use nahi hui';

  @override
  String get sigLinked => 'Google aur LinkedIn';

  @override
  String get sigNoLinked => 'Koi nahi juda. Sign in karte waqt Google ya LinkedIn button se jodein.';

  @override
  String get sigRename => 'Naam badlein';

  @override
  String get sigNewName => 'Passkey ka naam';

  @override
  String get sigRemove => 'Hatayein';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" hatayein?';
  }

  @override
  String get sigRemoveBody => 'Isse sign in hona band ho jayega.';

  @override
  String get blogLike => 'Pasand';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count pasand', one: '$count pasand', zero: '$count pasand');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'Post save karein';

  @override
  String get blogUnsavePost => 'Save se hatayein';

  @override
  String get blogPostSaved => 'Post save ho gayi';

  @override
  String get blogPostUnsaved => 'Save se hata di gayi';

  @override
  String get blogFollow => 'Follow karein';

  @override
  String get blogFollowing => 'Follow kar rahe hain';

  @override
  String get blogReportPost => 'Post ki shikayat karein';

  @override
  String get blogReportComment => 'Comment ki shikayat karein';

  @override
  String get blogReportAnonymous => 'Likhne wale ko nahi bataya jata ki shikayat kisne ki.';

  @override
  String get blogReportThanks => 'Dhanyavaad. Hamari team ise check karegi.';

  @override
  String get blogComments => 'Comments';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count comments', one: '$count comment', zero: '$count comments');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'Comment likhein';

  @override
  String get blogReplyHint => 'Jawab likhein';

  @override
  String get blogPostComment => 'Comment bhejein';

  @override
  String get blogReply => 'Jawab dein';

  @override
  String get blogCommentHeld => 'Aapka comment review ke liye ruka hai. Tab tak sirf aap ise dekh sakte hain.';

  @override
  String get blogCommentHeldTag => 'Review baaki';

  @override
  String get blogCommentsEmpty => 'Abhi koi comment nahi. Pehla comment aap likhein.';

  @override
  String get blogSignInToComment => 'Pasand, save aur comment ke liye log in karein.';

  @override
  String blogCommentTooShort(int n) {
    return 'Kam se kam $n akshar likhein.';
  }

  @override
  String get blogDeleteCommentQ => 'Yeh comment hatayein?';

  @override
  String get blogDeleteCommentBody => 'Yeh sabke liye hat jayega.';

  @override
  String get blogCommentDeleted => 'Comment hata diya gaya';

  @override
  String get blogMoreComments => 'Aur comments dekhein';

  @override
  String get blogMyPosts => 'Meri blog posts';

  @override
  String get blogSavedPosts => 'Save ki gayi posts';

  @override
  String get blogMyPostsIntro => 'Aapki posts aur har post ka review kahan tak pahuncha. Likhna aur badalna website par hota hai.';

  @override
  String get blogWriteOnWeb => 'Website par likhein';

  @override
  String get blogMyPostsEmpty => 'Aapne abhi koi post nahi likhi';

  @override
  String get blogMyPostsEmptyBody => 'Naukri aur kaam ke baare mein jo jaante hain, woh share karein. Har post live hone se pehle check hoti hai.';

  @override
  String get blogSavedEmpty => 'Abhi koi save ki gayi post nahi';

  @override
  String get blogSavedEmptyBody => 'Baad mein padhne ke liye post par bookmark dabayein.';

  @override
  String get blogEditPending => 'Aapka naya badlav review ke liye ruka hai. Tab tak padhne walon ko purana text dikhega.';

  @override
  String blogEditRejected(String reason) {
    return 'Aapka pichhla badlav manzoor nahi hua: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'Manzoor nahi hui: $reason';
  }

  @override
  String get blogNewsletter => 'Hafte ka blog email';

  @override
  String blogNewsletterBody(String email) {
    return 'Hafte mein ek baar, sabse achhi nayi posts $email par.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'Ise paane ke liye email address jodein aur verify karein.';

  @override
  String get blogNewsletterOn => 'Aapko hafte ka blog email milega.';

  @override
  String get blogNewsletterOff => 'Hafte ka blog email band kar diya gaya.';

  @override
  String get matchForYou => 'Aapke liye jobs';

  @override
  String get matchForYouLine => 'Aapki skills, pasand ki job aur haal mein dekhi jobs se chuni gayi.';

  @override
  String get matchThin => 'Apni skills aur pasand ki job bharein, hum aapke liye jobs chunenge.';

  @override
  String get matchThinAction => 'Profile bharein';

  @override
  String get matchNone => 'Abhi koi khuli job aapki profile se match nahi karti. Har din nayi jobs aati hain.';

  @override
  String get matchHide => 'Interest nahi';

  @override
  String get matchHidden => 'Chhupa diya. Yeh phir nahi dikhegi.';

  @override
  String matchScore(int score) {
    return '$score% match';
  }

  @override
  String matchWhySkills(int count) {
    return 'Match karne wali skills: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" se match';
  }

  @override
  String matchWhyCity(String name) {
    return '$name mein';
  }

  @override
  String get matchWhyRemote => 'Ghar se kaam';

  @override
  String get matchWhySalary => 'Aapki maangi salary';

  @override
  String matchWhyType(String name) {
    return '$name, jaisa aap chahte hain';
  }

  @override
  String get matchWhyExperience => 'Aapke experience ke layak';

  @override
  String get matchWhyBehaviour => 'Aapki dekhi jobs jaisi';

  @override
  String get matchInvites => 'Apply ke invitations';

  @override
  String get matchInvitesLine => 'Jin companies ne aapki profile dekhi aur chahti hain ki aap apply karein.';

  @override
  String get matchNoInvites => 'Abhi koi invitation nahi';

  @override
  String get matchNoInvitesBody => '\"Employers meri profile dekh sakein\" on karein aur skills update rakhein.';

  @override
  String get matchAccept => 'Accept karein';

  @override
  String get matchDecline => 'Mana karein';

  @override
  String get matchStatusPending => 'Aapke jawab ka intezaar';

  @override
  String get matchStatusAccepted => 'Accepted';

  @override
  String get matchStatusDeclined => 'Mana kiya';

  @override
  String matchProfileViews(int count, int days) {
    return 'Pichhle $days dinon mein aapki profile kholne wali companies: $count';
  }

  @override
  String get matchPicked => 'Aapke liye chune gaye';

  @override
  String get matchPopular => 'Aapke paas popular';

  @override
  String updateForceTitle(String siteName) {
    return 'Aage badhne ke liye $siteName update karein';
  }

  @override
  String get updateSoftTitle => 'Naya version taiyaar hai';

  @override
  String get updateMessage => 'Naya version taiyaar hai, sudhaar aur naye features ke saath.';

  @override
  String get updateForceNote => 'Yeh version ab kaam nahi karta. Bas ek minute lagega.';

  @override
  String get updateNow => 'Abhi update karein';

  @override
  String get updateLater => 'Baad mein';

  @override
  String get updateStoreFailed => 'App store nahi khul saka. Wahin se app update karein.';

  @override
  String get accEarnToolUse => 'Log in rehte hue koi bhi free tool use karein. Har tool par din mein ek baar coins milte hain.';

  @override
  String get accEarnShareVisit => 'Jab koi aapka share kiya link khole, tab coins milte hain. Khud kholne par nahi milte.';

  @override
  String get accEarnProfile => 'Apni profile ka har hissa bharein. Ek baar milte hain.';

  @override
  String get accEarnFirstPost => 'Apna pehla ad ya job daalein. Ek baar milte hain.';

  @override
  String get accUseTools => 'Tools dekhein';

  @override
  String get accEditProfile => 'Profile badlein';

  @override
  String get accPostNow => 'Abhi post karein';

  @override
  String accUsedWeek(int used, int cap) {
    return 'Is hafte $cap mein se $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'Naye account $date se coins kamana shuru karte hain. Isse nakli account door rehte hain.';
  }

  @override
  String get accFrozenSpend => 'Coins kharch karna bhi abhi ruka hai.';

  @override
  String accRefundedAgo(String ago) {
    return 'Bache dinon ke coins wapas · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'Team ne wapas liye · $ago';
  }

  @override
  String get accRefundNote => 'Agar unlock khatam hone se pehle post hat jaaye, to bache coins wapas milte hain.';

  @override
  String get shopPerkBoost => 'Boost kiya';

  @override
  String get shopPerkBump => 'Upar kiya';

  @override
  String get shopPerkHighlight => 'Highlight kiya';

  @override
  String get shopPerkJob => 'Featured job';

  @override
  String get shopPerkLocalJob => 'Featured local job';

  @override
  String get shopPerkExtraPost => 'Ek aur free post';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date tak';
  }

  @override
  String get shopPickPost => 'Kaun si post?';

  @override
  String get shopNoPosts => 'Abhi ise lagane ke liye kuch nahi hai';

  @override
  String get shopNoPostsBody => 'Pehle post karein, phir yahan lautein.';

  @override
  String get shopPickSection => 'Kis section mein ek aur free post chahiye?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed mein se $left free baaki',
      one: '$allowed mein se $left free baaki',
      zero: 'Sabhi $allowed free post ho gayi',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'Free post baaki hain';

  @override
  String shopDoneUntil(String date) {
    return 'Ho gaya. Ye $date tak chalega.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'Kis par: $title';
  }

  @override
  String perfHead(int days) {
    return 'Pichhle $days din ke aapke numbers';
  }

  @override
  String get perfLive => 'Live';

  @override
  String get perfViews => 'Views';

  @override
  String get perfChats => 'Chats';

  @override
  String get perfAnswered => 'Jawab diye';

  @override
  String get perfReplyTime => 'Jawab ka aam samay';

  @override
  String get perfNumbers => 'Number dekhe gaye';

  @override
  String get perfOffers => 'Offers';

  @override
  String get perfSold => 'Yahan bika';

  @override
  String get perfCalls => 'Call aur WhatsApp';

  @override
  String get perfInterested => 'Interested';

  @override
  String get perfFilled => 'Bhar gayi';

  @override
  String get perfMin => 'min';

  @override
  String get perfHours => 'ghante';

  @override
  String get perfTip => 'Ek ghante mein jawab dene se zyada log baat karte hain.';

  @override
  String get gamesShare => 'Share karein';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site par mere saath $game kheliye: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'Apni property ke baare mein batayein';

  @override
  String get adsTitleHintProperty => 'Type, size aur area, jaise Baner mein 2 BHK flat';

  @override
  String get adsDescriptionHintProperty => 'Size, floor, facing, parking, paani aur aas-paas kya hai';

  @override
  String get adsStepDetailsHeadService => 'Apni service ke baare mein batayein';

  @override
  String get adsTitleHintService => 'Service aur aap kin areas mein kaam karte hain';

  @override
  String get adsDescriptionHintService => 'Aap kya karte hain, aapka experience, timing aur charges';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date ya uske baad ki honi chahiye.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date ya usse pehle ki honi chahiye.';
  }

  @override
  String get adsShare => 'Share karein';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site par $title: $link';
  }

  @override
  String get adsCopyLink => 'Link copy karein';

  @override
  String get adsFilters => 'Filter';

  @override
  String adsFiltersOn(int count) {
    return 'Filter ($count)';
  }

  @override
  String get adsFilterCategory => 'Category';

  @override
  String adsFilterAllIn(String vertical) {
    return 'Sabhi $vertical';
  }

  @override
  String get adsFilterPrice => 'Keemat';

  @override
  String get adsFilterMin => 'Kam se kam';

  @override
  String get adsFilterMax => 'Zyada se zyada';

  @override
  String get adsFilterPostedBy => 'Kisne daala';

  @override
  String get adsFilterPosted => 'Kab daala';

  @override
  String get adsFilterAnyTime => 'Kabhi bhi';

  @override
  String get adsFilterClear => 'Sab hatayein';

  @override
  String get adsFilterShow => 'Nateeje dekhein';

  @override
  String get adsFilterRangeBad => 'Sabse kam, sabse zyada se bada nahi ho sakta.';

  @override
  String get adsFilterPickSection => 'Uski baaton se filter karne ke liye upar ek section chunein.';

  @override
  String adsMoreNear(String city) {
    return '$city ke aas-paas aur ads';
  }

  @override
  String get adsMoreNearBody => 'Pehle paas ke shehar, phir poore Bharat se.';

  @override
  String get adsTakePhoto => 'Photo kheenchein';

  @override
  String adsSearchField(String field) {
    return '$field khojein';
  }

  @override
  String get adsPickerNoMatch => 'Kuch nahi mila. Doosri spelling aazmayein.';

  @override
  String get adsSellFaster => 'Jaldi bechein';

  @override
  String get adsSellFasterBody => 'Coins se is ad ko feature karein: kuch din yeh baaki ads se upar dikhega.';

  @override
  String get adsBoostWithCoins => 'Coins se boost karein';

  @override
  String get adsYourAd => 'Aapka ad';

  @override
  String get adsPostJobsSub => 'Employers ke liye: staff rakhein';

  @override
  String get adsPostLocalSub => 'Roz ka, part-time ya ghar ka kaam';

  @override
  String get adsNeedEmployer => 'Job daalne ke liye employer account chahiye';

  @override
  String get adsNeedEmployerBody =>
      'Aapka account employer account nahi hai. Jobs daalne aur applicants dekhne ke liye employer account se sign up karein. Driver ya helper jaise local kaam ke liye local job daalein.';

  @override
  String get adsEmployerOnWeb => 'Career jobs website par daali jaati hain, wahin applicants bhi dikhte hain.';

  @override
  String get adsOpenWebsite => 'Website kholein';
}
