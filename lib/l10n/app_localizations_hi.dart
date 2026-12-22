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
  String get accountLanguageSystem => 'फ़ोन की भाषा';

  @override
  String accountUnreadTooltip(int count) {
    return 'अकाउंट, $count अनपढ़ी सूचनाएं';
  }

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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count विज्ञापन', one: '1 विज्ञापन');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चालू विज्ञापन', one: '1 चालू विज्ञापन');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count विज्ञापन', one: '1 विज्ञापन');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार देखा', one: '1 बार देखा');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चैट', one: '1 चैट');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार सेव', one: '1 बार सेव');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'आज खत्म हो रहा है';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन में खत्म होगा', one: '1 दिन में खत्म होगा');
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन और लाइव रहेगा', one: '1 दिन और लाइव रहेगा');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'कम से कम $count फ़ोटो जोड़ें।', one: 'कम से कम 1 फ़ोटो जोड़ें।');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count फ़ोटो', one: '1 फ़ोटो');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'ज़्यादातर विज्ञापन तुरंत लाइव हो जाते हैं; कुछ को पहले हमारी टीम जांचती है।';

  @override
  String get adsReviewNote => 'हमारी टीम हर विज्ञापन पहले जांचती है, आमतौर पर 30 मिनट के अंदर।';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count कैटेगरी', one: '1 कैटेगरी');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count सेव किए गए विज्ञापन', one: '1 सेव किया गया विज्ञापन');
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count सेव की गई नौकरियां', one: '1 सेव की गई नौकरी');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count लोकल नौकरियां', one: '1 लोकल नौकरी');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार देखी गई', one: '1 बार देखी गई');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चालू पोस्ट', one: '1 चालू पोस्ट');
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
      one: '1 पोस्ट · आस-पास के कामगार और स्टाफ़ जिन्हें आप रख रहे हैं',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'आस-पास का रोज़ाना काम और स्टाफ़ जिसे आप रख रहे हैं';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पोस्ट जांच में', one: '1 पोस्ट जांच में');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count कॉल और WhatsApp', one: '1 कॉल या WhatsApp');
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count को दिलचस्पी है';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार सेव', one: '1 बार सेव');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'आज एक्सपायर होगी';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन में एक्सपायर होगी', one: '1 दिन में एक्सपायर होगी');
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन और लाइव रहेगी', one: '1 दिन और लाइव रहेगी');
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
      one: 'दिलचस्पी दिखाने वाले 1 व्यक्ति और उनका नंबर देखें',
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'अब तक $count लोग · $contacts', one: 'अब तक 1 व्यक्ति · $contacts');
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
  String get onbContinue => 'जारी रखें';

  @override
  String get onbGoHome => 'मेरे होम पर जाएं';

  @override
  String get onbWelcomeTitle => 'नौकरी, घर और डील — सब आपके आस-पास';

  @override
  String get onbWelcomeBody => 'अपने शहर में खरीदने, बेचने, किराये पर लेने-देने और नौकरी पाने के लिए एक मुफ़्त अकाउंट।';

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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count नौकरियां', one: '1 नौकरी');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count कंपनियां मिलीं', one: '1 कंपनी मिली');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count खुली नौकरियां', one: '1 खुली नौकरी');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count नौकरियां पोस्ट कीं', one: '1 नौकरी पोस्ट की');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पोस्ट', one: '1 पोस्ट');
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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count बार पढ़ा गया', one: '1 बार पढ़ा गया');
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
  String infoWriteToEmail(String email) {
    return '$email पर लिखें';
  }

  @override
  String get infoHelpTitle => 'मदद और सहायता';

  @override
  String get infoStillNeedHelp => 'अब भी मदद चाहिए?';

  @override
  String get infoWriteToUs => 'हमें लिखें';

  @override
  String get infoNeverPay => 'नौकरी पाने के लिए कभी पैसे न दें';

  @override
  String get infoNeverPayBody => 'असली कंपनियां कोई फ़ीस या डिपॉज़िट नहीं मांगतीं।';

  @override
  String get infoReadSafety => 'हमारी सुरक्षा टिप्स पढ़ें';

  @override
  String get infoTipsJobTitle => 'नौकरी ढूंढ रहे हैं';

  @override
  String get infoTipsJob1 => 'नौकरी के लिए कभी कोई फ़ीस, डिपॉज़िट या यूनिफ़ॉर्म का पैसा न दें। असली कंपनियां पैसे नहीं मांगतीं।';

  @override
  String get infoTipsJob2 => 'आवेदन करने से पहले कंपनी का पेज और उसका सत्यापित बैज ज़रूर देखें।';

  @override
  String get infoTipsJob3 => 'इंटरव्यू के लिए दिन के समय काम की जगह पर ही जाएं, और किसी को बताकर जाएं कि आप कहां जा रहे हैं।';

  @override
  String get infoTipsJob4 => 'लिखित ऑफ़र मिलने से पहले बैंक की जानकारी, OTP या अपने ID की कॉपी किसी को न दें।';

  @override
  String get infoTipsBuyTitle => 'खरीदना, बेचना और किराए पर लेना';

  @override
  String get infoTipsBuy1 => 'किसी सार्वजनिक जगह पर मिलें, और प्रॉपर्टी देखने जाएं तो किसी को साथ ले जाएं।';

  @override
  String get infoTipsBuy2 => 'पैसे देने से पहले सामान, प्रॉपर्टी और उसके कागज़ अच्छी तरह जांच लें।';

  @override
  String get infoTipsBuy3 => 'जिससे कभी मिले नहीं, उसे ऑनलाइन टोकन अमाउंट कभी न भेजें।';

  @override
  String get infoTipsBuy4 => 'जो खरीदार “ज़्यादा पैसे” भेजकर बाकी रकम वापस मांगे, वह धोखा कर रहा है।';

  @override
  String get infoTipsAccountTitle => 'आपका अकाउंट';

  @override
  String infoTipsAccount1(String site) {
    return 'अपना पासवर्ड या OTP कभी किसी को न बताएं, चाहे वह खुद को $site का कर्मचारी ही क्यों न बताए।';
  }

  @override
  String infoTipsAccount2(String site) {
    return 'जब तक सामने वाले पर भरोसा न हो, बातचीत $site पर ही रखें।';
  }

  @override
  String get infoTipsAccount3 => 'दूसरों के साथ इस्तेमाल होने वाले फ़ोन और कंप्यूटर पर लॉग आउट ज़रूर करें।';

  @override
  String get infoSafetyTitle => 'सुरक्षा टिप्स';

  @override
  String infoSafetyIntro(String site) {
    return '$site पर ज़्यादातर लोग ईमानदार हैं। ये आदतें आपको उन कुछ लोगों से बचाती हैं जो ईमानदार नहीं हैं।';
  }

  @override
  String get infoSomethingWrong => 'कुछ गड़बड़ लग रहा है?';

  @override
  String get infoStopTellUs => 'रुकें, पैसे न दें, और हमें बताएं।';

  @override
  String infoStopTellUsEmail(String email) {
    return 'रुकें, पैसे न दें, और हमें बताएं। नौकरी या विज्ञापन के लिंक के साथ $email पर लिखें।';
  }

  @override
  String get infoDisclaimerTitle => 'अस्वीकरण और स्रोत';

  @override
  String infoLastUpdated(String date) {
    return 'आखिरी अपडेट: $date';
  }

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
}
