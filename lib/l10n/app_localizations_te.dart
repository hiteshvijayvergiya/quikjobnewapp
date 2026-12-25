// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get commonBack => 'వెనుకకు';

  @override
  String get commonCancel => 'రద్దు';

  @override
  String get commonTryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get commonLoading => 'లోడ్ అవుతోంది';

  @override
  String get commonLogIn => 'లాగిన్ చేయండి';

  @override
  String get commonCreateAccount => 'ఖాతా సృష్టించండి';

  @override
  String get commonSave => 'సేవ్';

  @override
  String get commonDelete => 'తొలగించు';

  @override
  String get commonClose => 'మూసివేయి';

  @override
  String get commonGoHome => 'హోమ్‌కు వెళ్లండి';

  @override
  String get commonShowAll => 'అన్నీ చూపించు';

  @override
  String get commonVerified => 'ధృవీకరించబడింది';

  @override
  String get commonVerify => 'ధృవీకరించండి';

  @override
  String get commonSomethingWrong => 'మా వైపు ఏదో పొరపాటు జరిగింది';

  @override
  String get commonNotFound => 'కనబడలేదు';

  @override
  String get commonOffline => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get commonCouldNotLoad => 'దీన్ని లోడ్ చేయలేకపోయాం';

  @override
  String get commonLoadMoreFailed => 'మరిన్ని లోడ్ చేయలేకపోయాం. మళ్లీ ప్రయత్నించండి';

  @override
  String get commonPageNotFound => 'పేజీ కనబడలేదు';

  @override
  String get commonPageNotFoundBody => 'ఈ లింక్ పాతది కావచ్చు లేదా తప్పుగా టైప్ చేసి ఉండవచ్చు.';

  @override
  String get commonMaintenance => 'కొన్ని నిమిషాల్లో మళ్లీ వస్తాం.';

  @override
  String get apiUploadFailed => 'అప్‌లోడ్ విఫలమైంది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get apiFileLoadFailed => 'ఫైల్‌ను లోడ్ చేయలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String get apiTimeout => 'సర్వర్ చాలా సమయం తీసుకుంది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get apiNoConnection => 'సర్వర్‌ను చేరుకోలేకపోయాం. మీ కనెక్షన్ చెక్ చేయండి.';

  @override
  String get fmtJustNow => 'ఇప్పుడే';

  @override
  String fmtMinAgo(int n) {
    return '$n ని. క్రితం';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n గం. క్రితం';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n రో. క్రితం';
  }

  @override
  String get fmtMonths => 'జన,ఫిబ్ర,మార్చి,ఏప్రి,మే,జూన్,జులై,ఆగ,సెప్టెం,అక్టో,నవం,డిసెం';

  @override
  String get fmtFresher => 'ఫ్రెషర్';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ ఏళ్లు';
  }

  @override
  String fmtYears(int n) {
    return '$n ఏళ్లు';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max ఏళ్లు';
  }

  @override
  String valEnter(String label) {
    return '$label నమోదు చేయండి.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$labelలో కనీసం $min అక్షరాలు ఉండాలి.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$labelలో గరిష్ఠంగా $max అక్షరాలు ఉండవచ్చు.';
  }

  @override
  String get valYourName => 'మీ పేరు';

  @override
  String get valEmailEmpty => 'మీ ఇమెయిల్ నమోదు చేయండి.';

  @override
  String get valEmailLong => 'ఈ ఇమెయిల్ చాలా పొడవుగా ఉంది.';

  @override
  String get valEmailBad => 'సరైన ఇమెయిల్ నమోదు చేయండి, ఉదా. name@example.com.';

  @override
  String get valPhoneEmpty => 'మీ మొబైల్ నంబర్ నమోదు చేయండి.';

  @override
  String valPhoneBad(String example) {
    return 'సరైన మొబైల్ నంబర్ నమోదు చేయండి, ఉదా. $example.';
  }

  @override
  String get valPasswordEmpty => 'పాస్‌వర్డ్ నమోదు చేయండి.';

  @override
  String valPasswordMin(int n) {
    return 'కనీసం $n అక్షరాలు వాడండి.';
  }

  @override
  String valPasswordMax(int n) {
    return 'గరిష్ఠంగా $n అక్షరాలు వాడండి.';
  }

  @override
  String get valPasswordRepeat => 'ఒకే అక్షరం మళ్లీ మళ్లీ కాకుండా, వేర్వేరు అక్షరాలు కలిపి వాడండి.';

  @override
  String get valLoginPasswordEmpty => 'మీ పాస్‌వర్డ్ నమోదు చేయండి.';

  @override
  String get valLoginWrong => 'ఇమెయిల్, మొబైల్ నంబర్ లేదా పాస్‌వర్డ్ తప్పు.';

  @override
  String get valIdentifierEmpty => 'మీ ఇమెయిల్ లేదా మొబైల్ నంబర్ నమోదు చేయండి.';

  @override
  String get valIdentifierLong => 'మీ ఇమెయిల్ లేదా మొబైల్ నంబర్ గరిష్ఠంగా 254 అక్షరాలు ఉండవచ్చు.';

  @override
  String get valOtpEmpty => 'కోడ్ నమోదు చేయండి.';

  @override
  String valOtpBad(int n) {
    return '$n అంకెల కోడ్ నమోదు చేయండి.';
  }

  @override
  String attrAsText(String label) {
    return '$labelను టెక్స్ట్‌గా నమోదు చేయండి.';
  }

  @override
  String attrAsNumber(String label) {
    return '$labelను సంఖ్యగా నమోదు చేయండి.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$labelను సంవత్సరంగా నమోదు చేయండి, ఉదా. $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$labelను నుండి, వరకు అని నమోదు చేయండి.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$labelను సంఖ్యలుగా నమోదు చేయండి.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$labelలో \"నుండి\" విలువ \"వరకు\" కంటే ఎక్కువ ఉండకూడదు.';
  }

  @override
  String attrPickOne(String label) {
    return '$label కోసం ఒక ఆప్షన్ ఎంచుకోండి.';
  }

  @override
  String attrPickListed(String label) {
    return '$label కోసం జాబితాలోని ఆప్షన్లు మాత్రమే ఎంచుకోండి.';
  }

  @override
  String attrYesNo(String label) {
    return '$label కోసం అవును లేదా కాదు ఎంచుకోండి.';
  }

  @override
  String attrAsDate(String label) {
    return '$labelను తేదీగా నమోదు చేయండి.';
  }

  @override
  String attrPick(String label) {
    return '$label ఎంచుకోండి.';
  }

  @override
  String get navHome => 'హోమ్';

  @override
  String get navJobs => 'ఉద్యోగాలు';

  @override
  String get navPost => 'పోస్ట్';

  @override
  String get navChats => 'చాట్‌లు';

  @override
  String get navAccount => 'ఖాతా';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count చదవనివి';
  }

  @override
  String get accountNotSignedIn => 'మీరు సైన్ ఇన్ చేయలేదు';

  @override
  String get accountSignInPitch => 'అప్లై చేయడానికి, యాడ్‌లు సేవ్ చేయడానికి, చాట్ చేయడానికి సైన్ ఇన్ చేయండి.';

  @override
  String get accountMyApplications => 'నా అప్లికేషన్లు';

  @override
  String get accountSavedJobs => 'సేవ్ చేసిన జాబ్‌లు';

  @override
  String get accountSavedAds => 'సేవ్ చేసిన యాడ్‌లు';

  @override
  String get accountMyAds => 'నా యాడ్‌లు';

  @override
  String get accountMyLocalJobs => 'నా లోకల్ జాబ్‌లు';

  @override
  String get accountHelp => 'సహాయం మరియు సపోర్ట్';

  @override
  String get accountSafety => 'భద్రతా సూచనలు';

  @override
  String get accountDisclaimer => 'డిస్‌క్లెయిమర్ మరియు మూలాలు';

  @override
  String get accountPrivacyPolicy => 'ప్రైవసీ పాలసీ';

  @override
  String get accountTerms => 'నిబంధనలు మరియు షరతులు';

  @override
  String get accountProfile => 'ప్రొఫైల్';

  @override
  String get accountRewards => 'కాయిన్‌లు మరియు రివార్డులు';

  @override
  String get accountContact => 'ఫోన్ మరియు ఇమెయిల్';

  @override
  String get accountPassword => 'పాస్‌వర్డ్';

  @override
  String get accountSessions => 'మీరు ఎక్కడ లాగిన్ అయ్యారు';

  @override
  String get accountNotifications => 'నోటిఫికేషన్లు';

  @override
  String get accountPrivacy => 'ప్రైవసీ';

  @override
  String get accountDelete => 'ఖాతాను తొలగించండి';

  @override
  String get accountSignOut => 'సైన్ అవుట్';

  @override
  String get accountSignOutQ => 'సైన్ అవుట్ చేయాలా?';

  @override
  String get accountSignOutBody => 'మీరు ఎప్పుడైనా మళ్లీ సైన్ ఇన్ చేయవచ్చు.';

  @override
  String get accountSignedOut => 'సైన్ అవుట్ అయ్యారు';

  @override
  String get accountAppearance => 'థీమ్';

  @override
  String get accountThemeAuto => 'ఆటో';

  @override
  String get accountThemeLight => 'లైట్';

  @override
  String get accountThemeDark => 'డార్క్';

  @override
  String get accountLanguage => 'భాష';

  @override
  String get accountLanguageSystem => 'ఆటో';

  @override
  String accountUnreadTooltip(int count) {
    return 'ఖాతా, $count చదవని నోటిఫికేషన్లు';
  }

  @override
  String get pushTitle => 'ఈ పరికరంలో నోటిఫికేషన్లు';

  @override
  String get pushOffBody => 'కొత్త మెసేజ్‌లు, దరఖాస్తులు, అలర్ట్‌లు ఇక్కడే తెలుసుకోండి, యాప్ మూసి ఉన్నా సరే.';

  @override
  String get pushOnBody => 'ఆన్‌లో ఉంది. కింద యాప్‌లో టిక్ చేసిన ప్రతి విషయం ఈ పరికరంలో కనిపిస్తుంది.';

  @override
  String get pushTurnOn => 'ఆన్ చేయండి';

  @override
  String get pushTurnOff => 'ఆఫ్ చేయండి';

  @override
  String get pushBlocked => 'ఈ ఫోన్‌లో QuikJob నోటిఫికేషన్లు ఆఫ్‌లో ఉన్నాయి. ఫోన్ సెట్టింగ్‌లలో అనుమతించండి.';

  @override
  String get pushOpenSettings => 'ఫోన్ సెట్టింగ్‌లు తెరవండి';

  @override
  String get pushFailed => 'దీన్ని మార్చలేకపోయాం. ఇంటర్నెట్ చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get notifTitle => 'నోటిఫికేషన్లు';

  @override
  String get notifLoginTitle => 'మీ నోటిఫికేషన్లు చూడటానికి లాగిన్ చేయండి';

  @override
  String get notifEmptyBody => 'మీ యాడ్‌లు, లోకల్ జాబ్‌లు, అప్లికేషన్లు, ఆఫర్లు, కాయిన్‌ల అప్‌డేట్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get notifNothingUnread => 'చదవనివి ఏవీ లేవు';

  @override
  String get notifReadEverything => 'మీరు అన్నీ చదివేశారు.';

  @override
  String get notifEmptyTitle => 'ఇంకా నోటిఫికేషన్‌లు లేవు';

  @override
  String get notifMarkAllRead => 'అన్నీ చదివినట్లు గుర్తించండి';

  @override
  String get notifSettings => 'నోటిఫికేషన్ సెట్టింగ్‌లు';

  @override
  String notifUnreadCount(int count) {
    return '$count చదవనివి';
  }

  @override
  String get notifAll => 'అన్నీ';

  @override
  String get notifUnread => 'చదవనివి';

  @override
  String get notifToday => 'నేడు';

  @override
  String get notifEarlier => 'ఇంతకు ముందు';

  @override
  String attrAtLeast(String label, String value) {
    return '$label కనీసం $value ఉండాలి.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label గరిష్ఠంగా $value ఉండవచ్చు.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName అప్‌డేట్ అవుతోంది';
  }

  @override
  String get adsBuySellRent => 'కొనండి, అమ్మండి, అద్దెకు ఇవ్వండి';

  @override
  String get adsSearchHint => 'కార్లు, ఫోన్లు, ఫ్లాట్లు వెతకండి…';

  @override
  String get adsClearSearch => 'సెర్చ్ క్లియర్ చేయండి';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count యాడ్‌లు', one: '$count యాడ్', zero: '$count యాడ్‌లు');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'సరిపోయే యాడ్‌లు లేవు';

  @override
  String get adsNoMatchBody => 'వేరే సెర్చ్ ప్రయత్నించండి లేదా ఫిల్టర్లు తగ్గించండి.';

  @override
  String get adsSold => 'అమ్ముడైంది';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago పోస్ట్ చేశారు · $views వ్యూస్';
  }

  @override
  String get adsKeyDetails => 'ముఖ్య వివరాలు';

  @override
  String get adsDescription => 'వివరణ';

  @override
  String get adsSeller => 'అమ్మకందారు';

  @override
  String get adsSafetyTip =>
      'జాగ్రత్తగా ఉండండి: బహిరంగ ప్రదేశంలో కలవండి, డబ్బు ఇచ్చే ముందు వస్తువును చెక్ చేయండి. మీరు కలవని వ్యక్తికి ఆన్‌లైన్‌లో ఎప్పుడూ టోకెన్ డబ్బు చెల్లించవద్దు.';

  @override
  String get adsSimilar => 'ఇలాంటి యాడ్‌లు';

  @override
  String adsPhotoOf(int n, int total) {
    return 'ఫోటో $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date నుండి సభ్యులు';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లైవ్ యాడ్‌లు',
      one: '$count లైవ్ యాడ్',
      zero: '$count లైవ్ యాడ్‌లు',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'ఫోన్ ధృవీకరించబడింది';

  @override
  String get adsSavedMsg => 'సేవ్ చేయబడింది';

  @override
  String get adsNoNumber => 'ఈ అమ్మకందారు నంబర్ షేర్ చేయలేదు. బదులుగా వారితో చాట్ చేయండి.';

  @override
  String adsCallNumber(String phone) {
    return '$phoneకు కాల్ చేయండి';
  }

  @override
  String get adsRemoveFromSaved => 'సేవ్ చేసినవాటి నుండి తీసివేయండి';

  @override
  String get adsCall => 'కాల్';

  @override
  String get adsChat => 'చాట్';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count యాడ్‌లు', one: '$count యాడ్', zero: '$count యాడ్‌లు');
    return '$_temp0 · మేనేజ్ చేయండి, రెన్యూ చేయండి, అమ్ముడైనట్లు గుర్తించండి';
  }

  @override
  String get adsMyAdsIntro => 'మీ యాడ్‌లను పోస్ట్ చేయండి, మేనేజ్ చేయండి, రెన్యూ చేయండి';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" త్వరలో గడువు ముగుస్తుంది';
  }

  @override
  String get adsRenewToKeep => 'జాబితాలో ఉంచడానికి ఉచితంగా రెన్యూ చేయండి.';

  @override
  String get adsPostAnAd => 'యాడ్ పోస్ట్ చేయండి';

  @override
  String get adsNothingHere => 'ఇక్కడ ఏమీ లేదు';

  @override
  String get adsNoneYet => 'మీరు ఇంకా యాడ్ పోస్ట్ చేయలేదు';

  @override
  String get adsSoldEmpty => 'మీరు అమ్ముడైనట్లు గుర్తించిన యాడ్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get adsStatusEmpty => 'ఈ స్టేటస్‌తో యాడ్‌లు లేవు. వేరే ట్యాబ్ ఎంచుకోండి.';

  @override
  String get adsNoneYetBody => 'యాడ్ పోస్ట్ చేయండి: ఇది ఉచితం, ఒక్క నిమిషం చాలు.';

  @override
  String get adsShowAll => 'అన్ని యాడ్‌లు చూపించు';

  @override
  String get adsActPublish => 'ప్రచురణ';

  @override
  String get adsActPublishDone => 'పంపబడింది. చిన్న చెక్ తర్వాత లైవ్ అవుతుంది.';

  @override
  String get adsActRenew => 'ఉచితంగా రెన్యూ చేయండి';

  @override
  String get adsActRenewDone => 'రెన్యూ అయింది.';

  @override
  String get adsActSold => 'అమ్ముడైనట్లు గుర్తించండి';

  @override
  String get adsActSoldDone => 'అమ్ముడైనట్లు గుర్తించబడింది.';

  @override
  String get adsActRented => 'అద్దెకు ఇచ్చినట్లు గుర్తించండి';

  @override
  String get adsActRentedDone => 'అద్దెకు ఇచ్చినట్లు గుర్తించబడింది.';

  @override
  String get adsActPause => 'ప్రస్తుతానికి దాచండి';

  @override
  String get adsActPauseDone => 'దాచబడింది. మీకు మాత్రమే కనిపిస్తుంది.';

  @override
  String get adsActResume => 'మళ్లీ చూపించు';

  @override
  String get adsActResumeDone => 'మళ్లీ కనిపిస్తోంది.';

  @override
  String get adsActDeleteDone => 'తొలగించబడింది.';

  @override
  String get adsDeleteQ => 'ఈ యాడ్‌ను తొలగించాలా?';

  @override
  String get adsDeleteBody =>
      'ఇది కొనుగోలుదారులకు వెంటనే తీసివేయబడుతుంది, తిరిగి తీసుకురాలేము. తొలగించిన యాడ్ కూడా మీ ఉచిత యాడ్‌లలో లెక్కించబడుతుంది.';

  @override
  String get adsKeepIt => 'ఉంచండి';

  @override
  String get adsDeleteAd => 'యాడ్ తొలగించండి';

  @override
  String get adsMarkSoldQ => 'అమ్ముడైనట్లు గుర్తించాలా?';

  @override
  String get adsMarkRentedQ => 'అద్దెకు ఇచ్చినట్లు గుర్తించాలా?';

  @override
  String get adsSoldWhere => 'ఇది ఎక్కడ అమ్ముడైంది? దీనివల్ల వచ్చేసారి మీకు మంచి కొనుగోలుదారులను చూపగలం.';

  @override
  String adsEditToFix(String problems) {
    return '$problems సరిచేయడానికి యాడ్‌ను ఎడిట్ చేయండి.';
  }

  @override
  String get adsNoCity => 'ఇంకా నగరం లేదు';

  @override
  String adsPostedAgo(String ago) {
    return '$ago పోస్ట్ చేశారు';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago సృష్టించారు';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count వ్యూస్', one: '$count వ్యూ', zero: '$count వ్యూస్');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count చాట్‌లు', one: '$count చాట్', zero: '$count చాట్‌లు');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count సేవ్‌లు', one: '$count సేవ్', zero: '$count సేవ్‌లు');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'ఈరోజు గడువు ముగుస్తుంది';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల్లో గడువు ముగుస్తుంది',
      one: '$count రోజులో గడువు ముగుస్తుంది',
      zero: 'ఈరోజు గడువు ముగుస్తుంది',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇంకా $count రోజులు లైవ్‌లో ఉంటుంది',
      one: 'ఇంకా $count రోజు లైవ్‌లో ఉంటుంది',
      zero: 'ఈరోజు వరకు మాత్రమే లైవ్',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'మా టీమ్ తీసివేసింది.';

  @override
  String get adsFixAndPublish => 'సరిచేసి మళ్లీ పబ్లిష్ చేయండి.';

  @override
  String get adsPendingNote => 'మా టీమ్ కొత్త యాడ్‌లను త్వరగా చెక్ చేస్తుంది. లైవ్ అయినప్పుడు మీకు తెలియజేస్తాం.';

  @override
  String get adsEdit => 'సవరించు';

  @override
  String get adsPickCategory => 'ఒక కేటగిరీ ఎంచుకోండి.';

  @override
  String get adsLabelTitle => 'యాడ్ టైటిల్';

  @override
  String get adsLabelDescription => 'వివరణ';

  @override
  String get adsPhotosUploading => 'ఫోటోలు అప్‌లోడ్ అయ్యే వరకు వేచి ఉండండి.';

  @override
  String get adsPhotosFailed => 'అప్‌లోడ్ కాని ఫోటోలను తీసివేయండి లేదా మళ్లీ జోడించండి.';

  @override
  String adsPhotosMax(int max) {
    return 'గరిష్ఠంగా $max ఫోటోలు జోడించండి.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'కనీసం $count ఫోటోలు జోడించండి.',
      one: 'కనీసం $count ఫోటో జోడించండి.',
      zero: 'ఫోటోలు జోడించండి.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'ధర నమోదు చేయండి.';

  @override
  String get adsPickCity => 'జాబితా నుండి నగరాన్ని ఎంచుకోండి.';

  @override
  String get adsStepCategory => 'వర్గం';

  @override
  String get adsStepCategoryHead => 'మీరు ఏమి పోస్ట్ చేస్తున్నారు?';

  @override
  String get adsStepDetails => 'వివరాలు';

  @override
  String get adsStepDetailsHead => 'మీరు అమ్ముతున్న దాని గురించి వివరించండి';

  @override
  String get adsStepPhotos => 'ఫోటోలు';

  @override
  String get adsAddPhotos => 'ఫోటోలు జోడించండి';

  @override
  String get adsStepPrice => 'ధర & ప్రదేశం';

  @override
  String get adsStepPriceHead => 'ధర, ప్రదేశం సెట్ చేయండి';

  @override
  String get adsStepReview => 'రివ్యూ';

  @override
  String get adsStepReviewHead => 'మీ యాడ్‌ను చెక్ చేయండి';

  @override
  String get adsPostFree => 'ఉచితంగా యాడ్ పోస్ట్ చేయండి';

  @override
  String get adsEditYourAd => 'మీ యాడ్‌ను ఎడిట్ చేయండి';

  @override
  String get adsFieldsFailed => 'ఈ కేటగిరీ ఫీల్డ్‌లను లోడ్ చేయలేకపోయాం. మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get adsFieldsLoading => 'ఈ కేటగిరీ ఫీల్డ్‌లు లోడ్ అవుతున్నాయి…';

  @override
  String get adsPhotosOpenFailed => 'మీ ఫోటోలను తెరవలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String adsPhotosUpTo(int max) {
    return 'ఒక యాడ్‌కు గరిష్ఠంగా $max ఫోటోలు జోడించవచ్చు.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types ఫోటో వాడండి.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: ఒక ఫోటో గరిష్ఠంగా $mb MB ఉండవచ్చు.';
  }

  @override
  String get adsFileEmpty => 'ఫైల్ ఖాళీగా ఉంది.';

  @override
  String get adsSetCover => 'కవర్ ఫోటోగా సెట్ చేయబడింది.';

  @override
  String adsMovedTo(int n) {
    return '$nవ స్థానానికి మార్చబడింది.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'దశ $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'దశ $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'దాదాపు ఒక నిమిషం పడుతుంది';

  @override
  String get adsLimitHit => 'మీ ఉచిత యాడ్‌ల పరిమితి పూర్తయింది';

  @override
  String get adsPleaseCheck => 'దయచేసి మీ యాడ్‌ను చెక్ చేయండి';

  @override
  String get adsGoToMyAds => 'నా యాడ్‌లకు వెళ్లండి';

  @override
  String get adsSaveChanges => 'మార్పులు సేవ్ చేయండి';

  @override
  String get adsSaveDraft => 'డ్రాఫ్ట్‌గా సేవ్ చేయండి';

  @override
  String get adsPublishAd => 'యాడ్ పబ్లిష్ చేయండి';

  @override
  String get adsContinue => 'కొనసాగించండి';

  @override
  String get adsChange => 'మార్చు';

  @override
  String get adsChangeCategory => 'కేటగిరీ మార్చండి';

  @override
  String get adsTitleLabel => 'యాడ్ టైటిల్ *';

  @override
  String get adsTitleHint => 'బ్రాండ్, మోడల్, కొనుగోలుదారులు చూసే ముఖ్య విషయం';

  @override
  String get adsCheckConnection => 'మీ కనెక్షన్ చెక్ చేసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get adsFieldsFailedTitle => 'ఈ కేటగిరీ ఫీల్డ్‌లను లోడ్ చేయలేకపోయాం';

  @override
  String get adsDetailsLoading => 'ఈ కేటగిరీ వివరాలు లోడ్ అవుతున్నాయి…';

  @override
  String get adsDescriptionLabel => 'వివరణ *';

  @override
  String get adsDescriptionHint => 'కండిషన్, ఎంత పాతది, దానితో ఏమి వస్తుంది, ఎందుకు అమ్ముతున్నారు';

  @override
  String get adsDescriptionHelp => 'ఫోన్ నంబర్లు జోడించవద్దు: కొనుగోలుదారులు చాట్ ద్వారా సురక్షితంగా మిమ్మల్ని సంప్రదిస్తారు.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'కనీసం $min అక్షరాలు. ఫోన్ నంబర్లు జోడించవద్దు: కొనుగోలుదారులు చాట్ ద్వారా సురక్షితంగా మిమ్మల్ని సంప్రదిస్తారు.';
  }

  @override
  String adsPhotosIntro(int max) {
    return 'గరిష్ఠంగా $max ఫోటోలు జోడించండి. మొదటి ఫోటో కవర్ అవుతుంది.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return 'గరిష్ఠంగా $max ఫోటోలు, కనీసం $min జోడించండి. మొదటి ఫోటో కవర్ అవుతుంది.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'ఫోటోలు జోడించండి, $maxలో $count జోడించారు';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max జోడించారు';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · ఒక్కొక్కటి గరిష్ఠంగా $mb MB. క్రమం మార్చడానికి బాణాలు వాడండి; మొదటి ఫోటో కవర్ అవుతుంది.';
  }

  @override
  String get adsPrice => 'ధర';

  @override
  String get adsAmountLabel => 'మొత్తం *';

  @override
  String get adsPriceIsFor => 'ధర దేనికి';

  @override
  String get adsYouAre => 'మీరు';

  @override
  String get adsYouAreHint => 'ఐచ్ఛికం. ఖాళీగా వదిలితే, మీ ఖాతా రకాన్ని వాడతాం.';

  @override
  String get adsCity => 'నగరం';

  @override
  String get adsCityHint => 'మీ నగరం టైప్ చేయండి';

  @override
  String get adsLocality => 'ఏరియా లేదా లొకాలిటీ';

  @override
  String get adsLocalityHint => 'ఐచ్ఛికం, ఉదా. మీ ఏరియా';

  @override
  String get adsAreaNote => 'కొనుగోలుదారులకు ఏరియా మాత్రమే కనిపిస్తుంది, మీ పూర్తి చిరునామా ఎప్పుడూ కనిపించదు.';

  @override
  String get adsYes => 'అవును';

  @override
  String get adsNo => 'కాదు';

  @override
  String get adsTitle => 'శీర్షిక';

  @override
  String get adsPlace => 'ప్రదేశం';

  @override
  String get adsNoneYetShort => 'ఇంకా ఏమీ లేవు';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ఫోటోలు', one: '$count ఫోటో', zero: '$count ఫోటోలు');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'చాలా యాడ్‌లు వెంటనే లైవ్ అవుతాయి; కొన్నింటిని ముందుగా మా టీమ్ చెక్ చేస్తుంది.';

  @override
  String get adsReviewNote => 'ప్రతి యాడ్‌ను మా టీమ్ ముందుగా చెక్ చేస్తుంది, సాధారణంగా 30 నిమిషాల్లో.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count కేటగిరీలు', one: '$count కేటగిరీ', zero: '$count కేటగిరీలు');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'ఫోటో $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'ఫోటో $n, కవర్';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, అప్‌లోడ్ అవుతోంది';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, విఫలమైంది: $error';
  }

  @override
  String get adsUploadFailed => 'అప్‌లోడ్ విఫలమైంది';

  @override
  String get adsCover => 'కవర్';

  @override
  String get adsUploading => 'అప్‌లోడ్ అవుతోంది';

  @override
  String adsRemovePhoto(int n) {
    return 'ఫోటో $n తీసివేయండి';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'ఫోటో $nను ముందుకు జరపండి';
  }

  @override
  String adsMakeCover(int n) {
    return 'ఫోటో $nను కవర్‌గా చేయండి';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'ఫోటో $nను వెనక్కి జరపండి';
  }

  @override
  String get adsDoneDraft => 'డ్రాఫ్ట్‌గా సేవ్ అయింది';

  @override
  String get adsDoneChangesLive => 'మీ మార్పులు లైవ్‌లో ఉన్నాయి';

  @override
  String get adsDoneLive => 'మీ యాడ్ లైవ్‌లో ఉంది';

  @override
  String get adsDoneChangesReview => 'మీ మార్పులు రివ్యూలో ఉన్నాయి';

  @override
  String get adsDoneReview => 'మీ యాడ్ రివ్యూలో ఉంది';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" సేవ్ అయింది. మీరు సిద్ధంగా ఉన్నప్పుడు నా యాడ్‌ల నుండి పబ్లిష్ చేయండి.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" ఇప్పుడు కొనుగోలుదారులకు కనిపిస్తోంది.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" చిన్న చెక్ తర్వాత లైవ్ అవుతుంది. మేము మీకు తెలియజేస్తాం.';
  }

  @override
  String get adsDoneSaved => 'సేవ్ చేయబడింది';

  @override
  String get adsDonePassed => 'పాస్ అయింది';

  @override
  String get adsDoneAfterPublish => 'మీరు పబ్లిష్ చేసిన తర్వాత';

  @override
  String get adsDoneWithin30 => 'సాధారణంగా 30 నిమిషాల్లో';

  @override
  String get adsDoneLiveStep => 'లైవ్';

  @override
  String get adsDoneBuyersSee => 'కొనుగోలుదారులు చూడగలరు';

  @override
  String get adsDoneThenBuyersSee => 'తర్వాత కొనుగోలుదారులు చూడగలరు';

  @override
  String get adsSeeYourAd => 'మీ యాడ్ చూడండి';

  @override
  String get adsPostAnother => 'మరో యాడ్ పోస్ట్ చేయండి';

  @override
  String get savedRemoved => 'సేవ్ చేసినవాటి నుండి తీసివేయబడింది';

  @override
  String get savedTabAds => 'యాడ్‌లు';

  @override
  String get savedTabJobs => 'ఉద్యోగాలు';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సేవ్ చేసిన యాడ్‌లు',
      one: '$count సేవ్ చేసిన యాడ్',
      zero: '$count సేవ్ చేసిన యాడ్‌లు',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సేవ్ చేసిన జాబ్‌లు',
      one: '$count సేవ్ చేసిన జాబ్',
      zero: '$count సేవ్ చేసిన జాబ్‌లు',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'సేవ్ చేయబడింది';

  @override
  String savedRemoveItem(String title) {
    return '$titleను సేవ్ చేసినవాటి నుండి తీసివేయండి';
  }

  @override
  String get savedNoAds => 'ఇంకా సేవ్ చేసిన యాడ్‌లు లేవు';

  @override
  String get savedNoAdsBody => 'ఏ యాడ్‌పైనైనా హార్ట్ నొక్కండి, అది ఇక్కడ ఉంటుంది, తర్వాత మళ్లీ చూడవచ్చు.';

  @override
  String get savedBrowseAds => 'యాడ్‌లు చూడండి';

  @override
  String get savedNoJobs => 'ఇంకా సేవ్ చేసిన ఉద్యోగాలు లేవు';

  @override
  String get savedNoJobsBody => 'జాబ్‌లను సేవ్ చేసి, పోల్చి చూసి, తర్వాత అప్లై చేయండి.';

  @override
  String get savedFindJobs => 'జాబ్‌లు వెతకండి';

  @override
  String get ljPayOnDiscussion => 'జీతం మాట్లాడి నిర్ణయిస్తారు';

  @override
  String get ljVerifiedNumber => 'ధృవీకరించిన నంబర్';

  @override
  String get ljUrgent => 'అర్జెంట్';

  @override
  String get ljEnterAmount => 'మొత్తం నమోదు చేయండి.';

  @override
  String get ljWholeAmounts => 'పూర్తి సంఖ్యలు వాడండి.';

  @override
  String ljTooSmall(int n) {
    return 'చాలా తక్కువ: సంఖ్య >=$n ఉండాలి';
  }

  @override
  String ljTooBig(int n) {
    return 'చాలా ఎక్కువ: సంఖ్య <=$n ఉండాలి';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'కనీసం $n అక్షరాలు రాయండి.';
  }

  @override
  String get ljPickKind => 'పని రకాన్ని ఎంచుకోండి.';

  @override
  String get ljLabelTitle => 'టైటిల్';

  @override
  String get ljLabelDescription => 'వివరణ';

  @override
  String get ljLabelPosterName => 'యజమాని లేదా షాప్ పేరు';

  @override
  String get ljEnterOpenings => 'ఖాళీల సంఖ్య నమోదు చేయండి.';

  @override
  String ljMaxOpenings(int n) {
    return 'గరిష్ఠంగా $n ఖాళీలు ఉండవచ్చు.';
  }

  @override
  String get ljLowestPayToo => 'తక్కువ జీతం కూడా నమోదు చేయండి, లేదా రెండూ ఖాళీగా వదలండి.';

  @override
  String get ljHighestBelowLowest => 'ఎక్కువ జీతం తక్కువ జీతం కంటే తక్కువగా ఉండకూడదు.';

  @override
  String get ljPickCity => 'జాబితా నుండి నగరాన్ని ఎంచుకోండి.';

  @override
  String get ljListIntro => 'మీ దగ్గర్లో రోజువారీ, నెలవారీ పని. ఒక్క ట్యాప్‌తో కాల్, WhatsApp చేయండి లేదా ఆసక్తి చూపండి.';

  @override
  String get ljSearchHint => 'డ్రైవర్, వంటవారు, డెలివరీ, సెక్యూరిటీ';

  @override
  String get ljClearSearch => 'సెర్చ్ క్లియర్ చేయండి';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లోకల్ జాబ్‌లు',
      one: '$count లోకల్ జాబ్',
      zero: '$count లోకల్ జాబ్‌లు',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'సరిపోయే లోకల్ జాబ్‌లు లేవు';

  @override
  String ljNothingFor(String query) {
    return '\"$query\"కు ఏమీ లేవు. చిన్న పదం లేదా తక్కువ ఫిల్టర్లతో ప్రయత్నించండి.';
  }

  @override
  String get ljTryFewerFilters => 'తక్కువ ఫిల్టర్లు లేదా వేరే నగరంతో ప్రయత్నించండి.';

  @override
  String get ljReportJob => 'ఈ జాబ్‌ను రిపోర్ట్ చేయండి';

  @override
  String get ljReportThanks => 'ధన్యవాదాలు. మా టీమ్ రిపోర్ట్ చేసిన జాబ్‌లను చెక్ చేసి, నియమాలు ఉల్లంఘించినవాటిని తీసివేస్తుంది.';

  @override
  String get ljErrNotOpen => 'ఈ జాబ్ ఇప్పుడు ఓపెన్‌లో లేదు. కింద ఇలాంటి జాబ్‌లు చూడండి.';

  @override
  String get ljErrNoNumber => 'పోస్ట్ చేసినవారు నంబర్ షేర్ చేయలేదు. \"నాకు ఆసక్తి ఉంది\" నొక్కండి, వారు మీకు కాల్ చేయగలరు.';

  @override
  String get ljErrAlreadyInterested => 'మీరు ఇప్పటికే ఆసక్తి చూపారు. పోస్ట్ చేసినవారి దగ్గర మీ నంబర్ ఉంది.';

  @override
  String get ljErrForbidden => 'మీ ఖాతా ప్రస్తుతం ఇది చేయలేదు. ఇది తప్పు అనిపిస్తే సపోర్ట్‌ను సంప్రదించండి.';

  @override
  String get ljFactPaid => 'జీతం';

  @override
  String get ljFactShift => 'షిఫ్ట్';

  @override
  String get ljFactWorkers => 'వర్కర్లు';

  @override
  String get ljFactOpenings => 'ఖాళీలు';

  @override
  String get ljFactStarts => 'ప్రారంభం';

  @override
  String ljOwnerNote(String status) {
    return 'ఇది మీ పోస్ట్ ($status). వర్కర్లకు ఇలా కనిపిస్తుంది.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'స్టాఫ్ ప్రివ్యూ: $status. ఈ పోస్ట్ పబ్లిక్ కాదు.';
  }

  @override
  String get ljFilled => 'భర్తీ అయింది. పోస్ట్ చేసినవారు ఇక దీని కోసం కాల్స్ తీసుకోవడం లేదు.';

  @override
  String ljFilledOn(String date) {
    return '$dateన భర్తీ అయింది. పోస్ట్ చేసినవారు ఇక దీని కోసం కాల్స్ తీసుకోవడం లేదు.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'ఈ పోస్ట్ $status. పోస్ట్ చేసినవారు ఇక దీని కోసం కాల్స్ తీసుకోవడం లేదు.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago పోస్ట్ చేశారు';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count వ్యూస్', one: '$count వ్యూ', zero: '$count వ్యూస్');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'వర్కర్ గురించి';

  @override
  String get ljAboutWork => 'పని గురించి';

  @override
  String get ljLocation => 'స్థానం';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · పూర్తి చిరునామా కాల్‌లో చెబుతారు';
  }

  @override
  String get ljPostedBy => 'పోస్ట్ చేసినవారు';

  @override
  String get ljMobileVerified => 'మొబైల్ ధృవీకరించబడింది';

  @override
  String get ljMobileNotVerified => 'మొబైల్ ధృవీకరించబడలేదు';

  @override
  String ljMemberSince(int year) {
    return '$year నుండి సభ్యులు';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లైవ్ పోస్ట్‌లు',
      one: '$count లైవ్ పోస్ట్',
      zero: '$count లైవ్ పోస్ట్‌లు',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date వరకు ఓపెన్';
  }

  @override
  String ljStaySafe(String site) {
    return 'జాగ్రత్తగా ఉండండి: పగటిపూట పని చేసే చోటే కలవండి. జాబ్ కోసం ఎప్పుడూ ఫీజు, డిపాజిట్ లేదా యూనిఫామ్ చార్జీ చెల్లించవద్దు. $site ఎప్పుడూ OTP అడగదు.';
  }

  @override
  String get ljSimilarNear => 'మీ దగ్గర్లో ఇలాంటి జాబ్‌లు';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'డయలర్ తెరవలేకపోయాం. నంబర్ $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp తెరవలేకపోయాం. నంబర్ $phone';
  }

  @override
  String ljInterestSent(String name) {
    return 'ఇప్పుడు $name దగ్గర మీ నంబర్ ఉంది. చాలామంది ఒక రోజులోనే కాల్ చేస్తారు.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'నంబర్ దాచబడింది: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'పోస్ట్ చేసినవారి నంబర్: $phone';
  }

  @override
  String get ljChatPoster => 'పోస్ట్ చేసినవారితో చాట్ చేయండి';

  @override
  String get ljSent => 'పంపబడింది';

  @override
  String get ljInterested => 'ఆసక్తి ఉంది';

  @override
  String get ljIAmInterested => 'నాకు ఆసక్తి ఉంది';

  @override
  String ljInterestBody(String name) {
    return '$nameకు మీ పేరు, మొబైల్ నంబర్ వెళ్తాయి, వారు మీకు కాల్ చేయగలరు.';
  }

  @override
  String get ljInterestLineLabel => 'పోస్ట్ చేసినవారికి ఒక మాట (ఐచ్ఛికం)';

  @override
  String get ljInterestLineHint => 'ఉదా. నాకు 2 ఏళ్ల అనుభవం ఉంది, దగ్గర్లోనే ఉంటాను. రేపటి నుండి మొదలుపెట్టగలను.';

  @override
  String get ljNeverPay => 'జాబ్ కోసం ఎప్పుడూ ఫీజు లేదా డిపాజిట్ చెల్లించవద్దు.';

  @override
  String get ljSend => 'పంపండి';

  @override
  String get ljSending => 'పంపుతోంది';

  @override
  String get ljPickReason => 'ఒక కారణం ఎంచుకోండి.';

  @override
  String get ljTellWhatWrong => 'ఏమి తప్పుగా ఉందో మాకు చెప్పండి.';

  @override
  String get ljReportAnonymous => 'ఎవరు రిపోర్ట్ చేశారో పోస్ట్ చేసినవారికి చెప్పము.';

  @override
  String get ljWhatWrong => 'ఏమి తప్పుగా ఉంది?';

  @override
  String get ljAnythingElse => 'ఇంకేమైనా (ఐచ్ఛికం)';

  @override
  String get ljSendReport => 'రిపోర్ట్ పంపండి';

  @override
  String ljChooseLabel(String label) {
    return '$label ఎంచుకోండి';
  }

  @override
  String get ljYes => 'అవును';

  @override
  String get ljNo => 'కాదు';

  @override
  String get ljFrom => 'నుండి';

  @override
  String get ljTo => 'వరకు';

  @override
  String get ljPickDate => 'తేదీ ఎంచుకోండి';

  @override
  String ljEgYear(int year) {
    return 'ఉదా. $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label ఎంచుకోండి';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. మార్చండి';
  }

  @override
  String get ljPick => 'ఎంచుకోండి';

  @override
  String get ljChange => 'మార్చు';

  @override
  String get ljNoPlaceMatch => 'సరిపోలేదు';

  @override
  String get ljKeepTyping => 'టైప్ చేస్తూ ఉండండి, లేదా వేరే స్పెల్లింగ్ ప్రయత్నించండి.';

  @override
  String get ljCheckForm => 'దయచేసి ఫారమ్ చెక్ చేయండి';

  @override
  String get ljStepKind => 'పని';

  @override
  String get ljStepKindHead => 'ఎలాంటి పని?';

  @override
  String get ljStepDetails => 'వివరాలు';

  @override
  String get ljStepDetailsHead => 'పని గురించి వివరించండి';

  @override
  String get ljStepPay => 'జీతం & ప్రదేశం';

  @override
  String get ljStepPayHead => 'జీతం మరియు ప్రదేశం';

  @override
  String get ljStepReview => 'చెక్';

  @override
  String get ljStepReviewHead => 'మీ పోస్ట్ చెక్ చేయండి';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'దశ $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'దశ $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'ఉచితం, దాదాపు ఒక నిమిషం పడుతుంది';

  @override
  String get ljPostTitle => 'లోకల్ జాబ్ పోస్ట్ చేయండి';

  @override
  String get ljEditTitle => 'మీ పోస్ట్ ఎడిట్ చేయండి';

  @override
  String get ljFieldsFailedLong => 'ఈ రకమైన పని ప్రశ్నలను లోడ్ చేయలేకపోయాం. మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get ljFieldsLoading => 'ఈ రకమైన పని ప్రశ్నలు లోడ్ అవుతున్నాయి…';

  @override
  String get ljFieldsFailed => 'ఈ రకమైన పని ప్రశ్నలను లోడ్ చేయలేకపోయాం';

  @override
  String get ljCheckConnection => 'మీ కనెక్షన్ చెక్ చేసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get ljLimitHit => 'మీ ఉచిత పోస్ట్‌లు అయిపోయాయి';

  @override
  String get ljCheckPost => 'దయచేసి మీ పోస్ట్ చెక్ చేయండి';

  @override
  String get ljGoMyPosts => 'నా పోస్ట్‌లకు వెళ్లండి';

  @override
  String get ljSaveChanges => 'మార్పులు సేవ్ చేయండి';

  @override
  String get ljSaveDraft => 'డ్రాఫ్ట్‌గా సేవ్ చేయండి';

  @override
  String get ljPostJob => 'జాబ్ పోస్ట్ చేయండి';

  @override
  String get ljContinue => 'కొనసాగించండి';

  @override
  String get ljPostingBecause => 'నేను పోస్ట్ చేస్తున్నది *';

  @override
  String get ljNeedWorker => 'నాకు వర్కర్ కావాలి';

  @override
  String get ljNeedWork => 'నాకు పని కావాలి';

  @override
  String get ljKindRequired => 'పని రకం *';

  @override
  String get ljJobTitleLabel => 'జాబ్ టైటిల్ *';

  @override
  String get ljTitleHintSeek => 'ఉదా. ఫుల్-టైమ్ పని కోసం చూస్తున్న అనుభవం ఉన్న డ్రైవర్';

  @override
  String get ljTitleHintHire => 'ఉదా. సొంత బైక్ ఉన్న డెలివరీ పార్ట్‌నర్';

  @override
  String get ljNameLabelSeek => 'మీ పేరు *';

  @override
  String get ljNameLabelHire => 'మీ పేరు లేదా షాప్ పేరు *';

  @override
  String get ljNameHintSeek => 'ఉదా. రమేష్ కుమార్';

  @override
  String get ljNameHintHire => 'ఉదా. శ్రీ రిటైల్ మార్ట్';

  @override
  String get ljTiming => 'సమయం';

  @override
  String get ljHowManySeek => 'ఎంతమంది వర్కర్లు (మీరు మరియు మీ టీమ్)?';

  @override
  String get ljHowManyHire => 'ఎంతమంది కావాలి?';

  @override
  String ljUpTo(int n) {
    return 'గరిష్ఠంగా $n';
  }

  @override
  String get ljStartSeek => 'ఎప్పటి నుండి అందుబాటులో ఉంటారు (ఐచ్ఛికం)';

  @override
  String get ljStartHire => 'పని ప్రారంభమయ్యే తేదీ (ఐచ్ఛికం)';

  @override
  String get ljClearDate => 'తేదీ క్లియర్ చేయండి';

  @override
  String get ljUrgentSeek => 'అర్జెంట్: వెంటనే మొదలుపెట్టగలను';

  @override
  String get ljUrgentHire => 'అర్జెంట్: ఈరోజు లేదా రేపు ఒకరు కావాలి';

  @override
  String get ljDescriptionLabel => 'వివరణ *';

  @override
  String get ljDescHintSeek => 'మీ అనుభవం, మీరు పని చేయగల ఏరియాలు, మీరు ఎప్పుడు ఖాళీగా ఉంటారు…';

  @override
  String get ljDescHintHire => 'పని ఏమిటి, సమయం, జీతం ఇచ్చే రోజు, మీరు ఇచ్చేవి (భోజనం, వసతి)…';

  @override
  String ljAtLeastChars(int n) {
    return 'కనీసం $n అక్షరాలు.';
  }

  @override
  String get ljNoPhoneInDesc => 'ఫోన్ నంబర్లు జోడించవద్దు: కాల్, WhatsApp బటన్ల ద్వారా ప్రజలు సురక్షితంగా మిమ్మల్ని సంప్రదిస్తారు.';

  @override
  String get ljPayExpect => 'మీరు ఆశించే జీతం';

  @override
  String get ljPay => 'జీతం';

  @override
  String get ljUpToOptional => 'వరకు (ఐచ్ఛికం)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"జీతం మాట్లాడి నిర్ణయిస్తారు\" కోసం రెండూ ఖాళీగా వదలండి.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"జీతం మాట్లాడి నిర్ణయిస్తారు\" కోసం రెండూ ఖాళీగా వదలండి, కానీ స్పష్టమైన జీతం ఉన్న పోస్ట్‌లకు ఎక్కువ కాల్స్ వస్తాయి.';
  }

  @override
  String get ljCity => 'నగరం';

  @override
  String get ljTypeCity => 'మీ నగరం టైప్ చేయండి';

  @override
  String get ljLocality => 'ఏరియా లేదా లొకాలిటీ';

  @override
  String get ljLocalityHint => 'ఐచ్ఛికం, ఉదా. మీ ఏరియా';

  @override
  String get ljPrivacyNote =>
      'ప్రజలకు ఏరియా మాత్రమే కనిపిస్తుంది, మీ పూర్తి చిరునామా ఎప్పుడూ కనిపించదు. సైన్ ఇన్ అయిన వ్యక్తి కాల్ నొక్కే వరకు మీ నంబర్ దాచి ఉంటుంది.';

  @override
  String get ljRowPosting => 'పోస్టింగ్';

  @override
  String get ljRowKind => 'పని రకం';

  @override
  String get ljRowTitle => 'శీర్షిక';

  @override
  String get ljRowName => 'పేరు';

  @override
  String get ljRowEmployer => 'యజమాని';

  @override
  String get ljRowPlace => 'ప్రదేశం';

  @override
  String get ljRowDescription => 'వివరణ';

  @override
  String ljFreePosts(int count, int days) {
    return 'ప్రతి $days రోజులకు $count జాబ్‌లు ఉచితంగా పోస్ట్ చేయవచ్చు.';
  }

  @override
  String get ljAutoPublish => 'చాలా పోస్ట్‌లు వెంటనే లైవ్ అవుతాయి; కొన్నింటిని ముందుగా చెక్ చేస్తాం.';

  @override
  String get ljTeamChecks => 'ప్రతి పోస్ట్‌ను మా టీమ్ ముందుగా చెక్ చేస్తుంది, సాధారణంగా 30 నిమిషాల్లో.';

  @override
  String get ljAddMobileFirst => 'ముందుగా మీ ఖాతాకు మొబైల్ నంబర్ జోడించండి';

  @override
  String get ljAddMobileBody => 'వర్కర్లు ఆ నంబర్‌కే కాల్ చేస్తారు. ఇప్పుడే ఫారమ్ నింపి డ్రాఫ్ట్ సేవ్ చేయవచ్చు, నంబర్ జోడించిన తర్వాత పంపండి.';

  @override
  String get ljAddNumber => 'మీ నంబర్ జోడించండి';

  @override
  String get ljDoneDraft => 'డ్రాఫ్ట్‌గా సేవ్ అయింది';

  @override
  String get ljDoneChangesLive => 'మీ మార్పులు లైవ్‌లో ఉన్నాయి';

  @override
  String get ljDoneLive => 'మీ జాబ్ లైవ్‌లో ఉంది';

  @override
  String get ljDoneChangesReview => 'మీ మార్పులు రివ్యూలో ఉన్నాయి';

  @override
  String get ljDoneReview => 'జాబ్ రివ్యూకు పంపబడింది';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" సేవ్ అయింది. మీరు సిద్ధంగా ఉన్నప్పుడు నా పోస్ట్‌ల నుండి పంపండి.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" లైవ్‌లో ఉంది. దగ్గర్లోని వారు ఇప్పుడు మీకు కాల్ లేదా WhatsApp చేయవచ్చు.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" చిన్న చెక్ తర్వాత లైవ్ అవుతుంది, సాధారణంగా 30 నిమిషాల్లో.';
  }

  @override
  String get ljJustNow => 'ఇప్పుడే';

  @override
  String get ljQuickCheck => 'మా టీమ్ చేసే చిన్న చెక్';

  @override
  String get ljPassed => 'పాస్ అయింది';

  @override
  String get ljAfterSend => 'మీరు పంపిన తర్వాత';

  @override
  String get ljAbout30 => 'దాదాపు 30 నిమిషాలు';

  @override
  String get ljLiveCanCall => 'లైవ్: ప్రజలు మీకు కాల్ చేయవచ్చు';

  @override
  String get ljNow => 'ఇప్పుడు';

  @override
  String get ljWeWillTell => 'మేము మీకు తెలియజేస్తాం';

  @override
  String get ljMyPosts => 'నా పోస్ట్‌లు';

  @override
  String get ljSeeInReview => 'రివ్యూలో ఉన్న పోస్ట్‌లు చూడండి';

  @override
  String get ljSeeYourPost => 'మీ పోస్ట్ చూడండి';

  @override
  String get ljPreviewPost => 'మీ పోస్ట్ ప్రివ్యూ చూడండి';

  @override
  String get ljPostAnother => 'మరో జాబ్ పోస్ట్ చేయండి';

  @override
  String get ljEmptyActive => 'ప్రస్తుతం లైవ్ పోస్ట్‌లు లేవు.';

  @override
  String get ljEmptyPending => 'రివ్యూ కోసం ఏమీ వేచి లేవు. మా టీమ్ చెక్ చేస్తున్నప్పుడు కొత్త పోస్ట్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get ljEmptyDraft => 'డ్రాఫ్ట్‌లు లేవు.';

  @override
  String get ljEmptyClosed => 'మీరు భర్తీ అయినట్లు గుర్తించిన పోస్ట్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get ljEmptyExpired => 'గడువు ముగిసిన పోస్ట్‌లు లేవు.';

  @override
  String get ljEmptyRejected => 'ఏదీ తిరస్కరించబడలేదు.';

  @override
  String get ljEmptyRemoved => 'ఏదీ తీసివేయబడలేదు.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పోస్ట్‌లు · మీరు దగ్గర్లో తీసుకుంటున్న వర్కర్లు, స్టాఫ్',
      one: '$count పోస్ట్ · మీరు దగ్గర్లో తీసుకుంటున్న వర్కర్లు, స్టాఫ్',
      zero: '$count పోస్ట్‌లు · మీరు దగ్గర్లో తీసుకుంటున్న వర్కర్లు, స్టాఫ్',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'మీరు దగ్గర్లో తీసుకుంటున్న రోజువారీ పని, స్టాఫ్';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పోస్ట్‌లు రివ్యూలో ఉన్నాయి',
      one: '$count పోస్ట్ రివ్యూలో ఉంది',
      zero: 'రివ్యూలో పోస్ట్‌లు లేవు',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'సాధారణంగా 30 నిమిషాల్లో లైవ్ అవుతుంది. వర్కర్ల భద్రత కోసం జీతం, వివరాలను చెక్ చేస్తాం.';

  @override
  String get ljMyLocalPosts => 'నా లోకల్ పోస్ట్‌లు';

  @override
  String get ljNothingHere => 'ఇక్కడ ఏమీ లేదు';

  @override
  String get ljNotPostedYet => 'మీరు ఇంకా జాబ్ పోస్ట్ చేయలేదు';

  @override
  String get ljPickAnotherTab => 'వేరే ట్యాబ్ ఎంచుకోండి.';

  @override
  String get ljPostFreePitch => 'లోకల్ జాబ్‌ను ఉచితంగా పోస్ట్ చేయండి. దగ్గర్లోని వారు మీకు నేరుగా కాల్ లేదా WhatsApp చేస్తారు.';

  @override
  String get ljShowAllPosts => 'అన్ని పోస్ట్‌లు చూపించు';

  @override
  String get ljActSubmit => 'రివ్యూకు పంపండి';

  @override
  String get ljActSubmitDone => 'పంపబడింది. చిన్న చెక్ తర్వాత లైవ్ అవుతుంది.';

  @override
  String get ljActRenew => 'ఉచితంగా రెన్యూ చేయండి';

  @override
  String get ljActRenewDone => 'రెన్యూ అయింది.';

  @override
  String get ljActClose => 'భర్తీ అయినట్లు గుర్తించండి';

  @override
  String get ljActCloseDone => 'మూసివేయబడింది. భర్తీ అయిందని వర్కర్లకు కనిపిస్తుంది.';

  @override
  String get ljActDeleteDone => 'తొలగించబడింది.';

  @override
  String get ljCloseQ => 'ఈ జాబ్ భర్తీ అయినట్లు గుర్తించాలా?';

  @override
  String get ljCloseBody =>
      'ఇది సెర్చ్‌లో కనిపించదు, భర్తీ అయిందని వర్కర్లకు కనిపిస్తుంది. మీ నంబర్ ఇక చూపించబడదు. మళ్లీ ఎవరైనా కావాలంటే తర్వాత రెన్యూ చేయవచ్చు.';

  @override
  String get ljNotYet => 'ఇంకా కాదు';

  @override
  String get ljDeleteQ => 'ఈ పోస్ట్‌ను తొలగించాలా?';

  @override
  String get ljDeleteBody => 'ఇది వర్కర్లకు వెంటనే తీసివేయబడుతుంది, తిరిగి తీసుకురాలేము. తొలగించిన పోస్ట్ కూడా మీ ఉచిత పోస్ట్‌లలో లెక్కించబడుతుంది.';

  @override
  String get ljKeepIt => 'ఉంచండి';

  @override
  String get ljDeletePost => 'పోస్ట్ తొలగించండి';

  @override
  String get ljEditToFix => 'సరిచేయడానికి పోస్ట్‌ను ఎడిట్ చేయండి.';

  @override
  String get ljNoCityYet => 'ఇంకా నగరం లేదు';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago పోస్ట్ చేశారు';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count కాల్స్, WhatsApp‌లు',
      one: '$count కాల్ లేదా WhatsApp',
      zero: '$count కాల్స్, WhatsApp‌లు',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count మందికి ఆసక్తి ఉంది';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count సేవ్‌లు', one: '$count సేవ్', zero: '$count సేవ్‌లు');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'ఈరోజు గడువు ముగుస్తుంది';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల్లో గడువు ముగుస్తుంది',
      one: '$count రోజులో గడువు ముగుస్తుంది',
      zero: 'ఈరోజు గడువు ముగుస్తుంది',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇంకా $count రోజులు లైవ్‌లో ఉంటుంది',
      one: 'ఇంకా $count రోజు లైవ్‌లో ఉంటుంది',
      zero: 'ఈరోజు వరకు మాత్రమే లైవ్',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'మా టీమ్ తీసివేసింది.';

  @override
  String get ljFixAndSend => 'సరిచేసి మళ్లీ పంపండి.';

  @override
  String get ljTeamChecksPay => 'మా టీమ్ జీతం, వివరాలను చెక్ చేస్తుంది, సాధారణంగా 30 నిమిషాల్లో.';

  @override
  String get ljEdit => 'సవరించు';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఆసక్తి చూపిన $count మందిని, వారి నంబర్లను చూడండి',
      one: 'ఆసక్తి చూపిన $count వ్యక్తిని, వారి నంబర్‌ను చూడండి',
      zero: 'ఆసక్తి చూపిన $count మందిని, వారి నంబర్లను చూడండి',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link తెరవలేకపోయాం';
  }

  @override
  String get ljInterestedPeople => 'ఆసక్తి ఉన్నవారు';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇప్పటివరకు $count మంది · $contacts',
      one: 'ఇప్పటివరకు $count వ్యక్తి · $contacts',
      zero: 'ఇప్పటివరకు $count మంది · $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => '\"నాకు ఆసక్తి ఉంది\" నొక్కి వారు తమ నంబర్ షేర్ చేశారు. ఈ పని గురించి మాత్రమే వారికి కాల్ చేయండి.';

  @override
  String get ljNoNumber => 'నంబర్ లేదు';

  @override
  String get ljCall => 'కాల్';

  @override
  String get ljNobodyYet => 'ఇంకా ఎవరూ లేరు';

  @override
  String get ljNobodyActive =>
      'ఎవరైనా \"నాకు ఆసక్తి ఉంది\" నొక్కినప్పుడు, వారి పేరు, నంబర్ ఇక్కడ కనిపిస్తాయి. ఎక్కువ మందిని చేరుకోవడానికి మీ పోస్ట్‌ను WhatsAppలో షేర్ చేయండి.';

  @override
  String get ljNobodyNotLive => 'పోస్ట్ లైవ్ అయిన తర్వాత ప్రజలు ఆసక్తి చూపవచ్చు.';

  @override
  String get chatToday => 'నేడు';

  @override
  String get chatYesterday => 'నిన్న';

  @override
  String get chatUpdate => 'అప్‌డేట్';

  @override
  String get chatNoMessages => 'ఇంకా మెసేజ్‌లు లేవు';

  @override
  String get chatMessageDeleted => 'ఈ మెసేజ్ తొలగించబడింది';

  @override
  String get chatOffer => 'ఆఫర్';

  @override
  String get chatPhoto => 'ఫోటో';

  @override
  String get chatFile => 'ఫైల్';

  @override
  String chatPreviewMine(String text) {
    return 'మీరు: $text';
  }

  @override
  String get chatMute8h => '8 గంటలు మ్యూట్ చేయండి';

  @override
  String get chatMuteWeek => 'ఒక వారం మ్యూట్ చేయండి';

  @override
  String get chatMuteForever => 'నేను మళ్లీ ఆన్ చేసే వరకు మ్యూట్ చేయండి';

  @override
  String get chatFilesOpenFailed => 'మీ ఫైళ్లను తెరవలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String chatFileTypes(String types) {
    return 'మీరు $types ఫైళ్లను పంపవచ్చు.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'ఫైళ్లు గరిష్ఠంగా $mb MB ఉండవచ్చు.';
  }

  @override
  String get chatFileEmpty => 'ఫైల్ ఖాళీగా ఉంది.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount అంగీకరించాలా?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$nameకు వెంటనే తెలియజేస్తాం. సురక్షితమైన చోట కలవండి, డబ్బు ఇచ్చే లేదా వస్తువు అప్పగించే ముందు అన్నీ చెక్ చేయండి.';
  }

  @override
  String get chatAcceptOffer => 'ఆఫర్ అంగీకరించండి';

  @override
  String get chatDeclineQ => 'ఈ ఆఫర్‌ను తిరస్కరించాలా?';

  @override
  String chatDeclineBody(String name) {
    return 'ఆఫర్లు మిగిలి ఉన్నంతవరకు $name కొత్త ఆఫర్ పంపవచ్చు.';
  }

  @override
  String get chatDecline => 'తిరస్కరించండి';

  @override
  String get chatWithdrawQ => 'మీ ఆఫర్‌ను వెనక్కి తీసుకోవాలా?';

  @override
  String get chatWithdrawBody => 'ఆఫర్లు మిగిలి ఉన్నంతవరకు తర్వాత కొత్త ఆఫర్ ఇవ్వవచ్చు.';

  @override
  String get chatWithdraw => 'వెనక్కి తీసుకోండి';

  @override
  String get chatUnmute => 'అన్‌మ్యూట్ చేయండి';

  @override
  String get chatArchive => 'చాట్ ఆర్కైవ్ చేయండి';

  @override
  String get chatUnarchive => 'ఇన్‌బాక్స్‌కు తిరిగి పంపండి';

  @override
  String chatReportWho(String name) {
    return '$nameను రిపోర్ట్ చేయండి';
  }

  @override
  String chatUnblockWho(String name) {
    return '$nameను అన్‌బ్లాక్ చేయండి';
  }

  @override
  String chatBlockWho(String name) {
    return '$nameను బ్లాక్ చేయండి';
  }

  @override
  String get chatReportThanks => 'ధన్యవాదాలు. మా టీమ్ రిపోర్ట్ చేసిన చాట్‌లను చదివి, నియమాలు ఉల్లంఘించినవారిని బ్లాక్ చేస్తుంది.';

  @override
  String chatBlockQ(String name) {
    return '$nameను బ్లాక్ చేయాలా?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name ఏ చాట్‌లోనూ మీకు మెసేజ్ చేయలేరు, ఆఫర్లు ఇవ్వలేరు. వారికి ఈ విషయం చెప్పము. తర్వాత ఇక్కడే అన్‌బ్లాక్ చేయవచ్చు.';
  }

  @override
  String get chatBlock => 'బ్లాక్ చేయండి';

  @override
  String get chatLoadingChat => 'చాట్ లోడ్ అవుతోంది';

  @override
  String get chatUnavailable => 'ఈ చాట్ అందుబాటులో లేదు';

  @override
  String get chatUnavailableBody => 'ఇది తీసివేయబడి ఉండవచ్చు, లేదా ఇది మీది కాదు.';

  @override
  String get chatPhoneVerified => 'ఫోన్ ధృవీకరించబడింది';

  @override
  String chatMemberSince(int year) {
    return '$year నుండి సభ్యులు';
  }

  @override
  String get chatMuted => 'మ్యూట్ చేయబడింది';

  @override
  String get chatArchived => 'ఆర్కైవ్ చేయబడింది';

  @override
  String get chatOptions => 'చాట్ ఆప్షన్లు';

  @override
  String get chatDismiss => 'మూసివేయండి';

  @override
  String get chatBackToChats => 'చాట్‌లకు తిరిగి వెళ్లండి';

  @override
  String get chatShowOlder => 'పాత మెసేజ్‌లు చూపించు';

  @override
  String get chatSafetyTip =>
      'జాగ్రత్తగా ఉండండి: బహిరంగ ప్రదేశంలో కలవండి, ముందుగా వస్తువును చెక్ చేయండి, ఎప్పుడూ OTP షేర్ చేయవద్దు లేదా ముందుగా టోకెన్ డబ్బు చెల్లించవద్దు.';

  @override
  String chatSayHi(String name) {
    return '$nameకు హాయ్ చెప్పండి. ధర, కండిషన్ లేదా కలవడానికి సరైన సమయం గురించి అడగండి.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'ఈ $type $status. మీరు ఇంకా చాట్ చేయవచ్చు; ఆఫర్లు మూసివేయబడ్డాయి.';
  }

  @override
  String get chatQuickReplies => 'త్వరిత జవాబులు';

  @override
  String get chatCaptionHint => 'కింద క్యాప్షన్ జోడించండి, లేదా నేరుగా పంపండి.';

  @override
  String get chatRemoveAttachment => 'అటాచ్‌మెంట్ తీసివేయండి';

  @override
  String get chatAttach => 'ఫోటో లేదా ఫైల్ అటాచ్ చేయండి';

  @override
  String get chatAddCaption => 'క్యాప్షన్ జోడించండి';

  @override
  String get chatTypeMessage => 'మెసేజ్ టైప్ చేయండి';

  @override
  String get chatSend => 'పంపండి';

  @override
  String chatYouBlocked(String name) {
    return 'మీరు $nameను బ్లాక్ చేశారు. మళ్లీ మెసేజ్‌లు, ఆఫర్లు పంపడానికి అన్‌బ్లాక్ చేయండి.';
  }

  @override
  String chatLocked(String name) {
    return 'ప్రస్తుతం మీరు ఈ చాట్‌లో మెసేజ్‌లు పంపలేరు. $name మిమ్మల్ని బ్లాక్ చేసి ఉండవచ్చు లేదా వారి ఖాతా మూసివేసి ఉండవచ్చు, లేదా మీ మెసేజింగ్ ఆపివేయబడి ఉండవచ్చు. ఇది తప్పు అనిపిస్తే సపోర్ట్‌ను సంప్రదించండి.';
  }

  @override
  String get chatUnblock => 'అన్‌బ్లాక్ చేయండి';

  @override
  String get chatMakeOfferShort => 'ఆఫర్ ఇవ్వండి';

  @override
  String get chatPriceAgreed => 'ధర కుదిరింది';

  @override
  String get chatLoginTitle => 'మీ చాట్‌లు చూడటానికి లాగిన్ చేయండి';

  @override
  String get chatLoginBody => 'మీ నంబర్ షేర్ చేయకుండానే అమ్మకందారులు, కొనుగోలుదారులు, పోస్ట్ చేసినవారితో చాట్ చేయండి.';

  @override
  String get chatLoginOrSignUp => 'లాగిన్ లేదా సైన్ అప్ చేయండి';

  @override
  String get chatLoadingChats => 'చాట్‌లు లోడ్ అవుతున్నాయి';

  @override
  String get chatNoMatches => 'సరిపోలేవి లేవు';

  @override
  String get chatNoChats => 'ఇక్కడ చాట్‌లు లేవు';

  @override
  String get chatNoMatchesBody => 'మీ సెర్చ్‌కు సరిపోయే చాట్‌లు లేవు. పేరు లేదా యాడ్ టైటిల్‌తో ప్రయత్నించండి.';

  @override
  String get chatNoChatsBody => 'మొదలుపెట్టడానికి ఏ యాడ్ లేదా లోకల్ జాబ్‌పైనైనా \"చాట్\" నొక్కండి. మీ నంబర్ ప్రైవేట్‌గా ఉంటుంది.';

  @override
  String chatNothingUnder(String filter) {
    return 'ప్రస్తుతం $filterలో ఏమీ లేదు.';
  }

  @override
  String get chatBrowseAds => 'యాడ్‌లు చూడండి';

  @override
  String get chatSearchHint => 'పేరు లేదా యాడ్‌తో వెతకండి';

  @override
  String get chatFilterShow => 'చూపించు';

  @override
  String get chatFilterAbout => 'విషయం';

  @override
  String get chatEverything => 'అన్నీ';

  @override
  String chatUnreadCount(String count) {
    return '$count చదవనివి';
  }

  @override
  String get chatBlocked => 'బ్లాక్ చేయబడింది';

  @override
  String get chatOfferWaiting => 'ఒక ఆఫర్ వేచి ఉంది';

  @override
  String get chatSignInEnded => 'మీ సైన్ ఇన్ ముగిసింది. చాట్ కొనసాగించడానికి మళ్లీ లాగిన్ చేయండి.';

  @override
  String get chatNoLongerAvailable => 'ఇది ఇక అందుబాటులో లేదు. తాజా సమాచారం కోసం కిందికి లాగండి.';

  @override
  String chatRiskWarning(String flags) {
    return 'జాగ్రత్త: ఈ మెసేజ్‌లో $flags ఉంది. చాట్ ఇక్కడే కొనసాగించండి, ఎప్పుడూ ముందుగా డబ్బు చెల్లించవద్దు, OTP షేర్ చేయవద్దు.';
  }

  @override
  String get chatAnd => ' మరియు ';

  @override
  String get chatNotSent => 'పంపబడలేదు · మళ్లీ ప్రయత్నించడానికి నొక్కండి';

  @override
  String get chatEdited => 'ఎడిట్ చేయబడింది · ';

  @override
  String get chatSending => 'పంపుతోంది';

  @override
  String get chatRead => 'చదివారు';

  @override
  String get chatSent => 'పంపబడింది';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'మీ ఆఫర్: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name నుండి ఆఫర్: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'మీ నుండి కౌంటర్ ఆఫర్';

  @override
  String chatCounterFrom(String name) {
    return '$name నుండి కౌంటర్ ఆఫర్';
  }

  @override
  String get chatOfferFromYou => 'మీ నుండి ఆఫర్';

  @override
  String chatOfferFrom(String name) {
    return '$name నుండి ఆఫర్';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time వరకు ఓపెన్';
  }

  @override
  String chatPhotoSem(String name) {
    return 'ఫోటో $name';
  }

  @override
  String get chatSavePhoto => 'ఫోటో సేవ్ చేయండి';

  @override
  String get chatPhotoFailed => 'ఫోటోను లోడ్ చేయలేకపోయాం';

  @override
  String chatSavedFile(String name) {
    return '$name సేవ్ అయింది';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name డౌన్‌లోడ్ చేయండి, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min నుండి $max మధ్య.';
  }

  @override
  String get chatEnterAmount => 'మొత్తం నమోదు చేయండి.';

  @override
  String get chatCounterTitle => 'కౌంటర్ ఆఫర్ పంపండి';

  @override
  String get chatMakeOfferTitle => 'ఆఫర్ ఇవ్వండి';

  @override
  String chatTheyOffered(String amount) {
    return 'వారు $amount ఆఫర్ చేశారు. మీరు ఎంతకు ఒప్పుకుంటారు?';
  }

  @override
  String get chatOfferIntro => 'అమ్మకందారు దీన్ని అంగీకరించవచ్చు, తిరస్కరించవచ్చు లేదా కౌంటర్ ఇవ్వవచ్చు.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'మీ ఆఫర్ ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఈ చాట్‌లో $count ఆఫర్లు మిగిలి ఉన్నాయి.',
      one: 'ఈ చాట్‌లో ఇదే మీ చివరి ఆఫర్.',
      zero: 'ఈ చాట్‌లో ఇక ఆఫర్లు మిగిలి లేవు.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'కౌంటర్ ఆఫర్ పంపండి';

  @override
  String get chatSendOffer => 'ఆఫర్ పంపండి';

  @override
  String get chatPickReason => 'ఒక కారణం ఎంచుకోండి.';

  @override
  String get chatTellWrong => 'ఏమి తప్పుగా ఉందో మాకు చెప్పండి.';

  @override
  String get chatReportTitle => 'ఈ చాట్‌ను రిపోర్ట్ చేయండి';

  @override
  String chatReportIntro(String name) {
    return 'ఎవరు రిపోర్ట్ చేశారో $nameకు చెప్పము. మా టీమ్ రిపోర్ట్ చేసిన చాట్‌లను చదువుతుంది.';
  }

  @override
  String get chatWhatWrong => 'ఏమి తప్పుగా ఉంది?';

  @override
  String get chatAnythingElse => 'ఇంకేమైనా (ఐచ్ఛికం)';

  @override
  String get chatSendReport => 'రిపోర్ట్ పంపండి';

  @override
  String get authShowPassword => 'పాస్‌వర్డ్ చూపించు';

  @override
  String get authHidePassword => 'పాస్‌వర్డ్ దాచు';

  @override
  String get authCheckMessages => 'మీ మెసేజ్‌లు చెక్ చేయండి';

  @override
  String get authResetOnWay => 'ఏదైనా ఖాతా సరిపోలితే, రీసెట్ లింక్ పంపుతున్నాం.';

  @override
  String get authOpenResetLink => 'కొత్త పాస్‌వర్డ్ సెట్ చేయడానికి లింక్ తెరవండి, తర్వాత ఇక్కడ లాగిన్ చేయండి.';

  @override
  String get authBackToLogin => 'లాగిన్‌కు తిరిగి వెళ్లండి';

  @override
  String authSendAgainIn(int seconds) {
    return '$secondsసె.లో మళ్లీ పంపండి';
  }

  @override
  String get authSendAgain => 'మళ్లీ పంపండి';

  @override
  String get authForgotTitle => 'పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get authForgotBody => 'మీ ఇమెయిల్ లేదా మొబైల్ నమోదు చేయండి, మేము మీకు రీసెట్ లింక్ పంపుతాం.';

  @override
  String get authForgotBodyEmail => 'మీ ఇమెయిల్ నమోదు చేయండి, మేము మీకు రీసెట్ లింక్ పంపుతాం.';

  @override
  String get authIdentifierLabel => 'ఇమెయిల్ లేదా మొబైల్ నంబర్';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com లేదా $phone';
  }

  @override
  String get authSendResetLink => 'రీసెట్ లింక్ పంపండి';

  @override
  String get authRestored => 'మళ్లీ స్వాగతం. మీ ఖాతా మళ్లీ యాక్టివ్ అయింది. తొలగింపు రద్దు చేయబడింది.';

  @override
  String get authWelcomeBack => 'తిరిగి స్వాగతం';

  @override
  String get authLoginPitch =>
      'జాబ్‌లకు అప్లై చేయడానికి, స్టాఫ్‌ను తీసుకోవడానికి, కొనుగోలుదారులతో చాట్ చేయడానికి, ఉచిత యాడ్‌లు పోస్ట్ చేయడానికి లాగిన్ చేయండి.';

  @override
  String get authSignInToContinue => 'కొనసాగించడానికి సైన్ ఇన్ చేయండి';

  @override
  String get authForgotLink => 'పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get authLoggingIn => 'లాగిన్ అవుతోంది';

  @override
  String get authLoginWithOtp => 'బదులుగా OTPతో లాగిన్ చేయండి';

  @override
  String get authNewHere => 'కొత్తగా వచ్చారా?';

  @override
  String get authCreateFreeAccount => 'ఉచిత ఖాతా సృష్టించండి';

  @override
  String get authCodeTitle => 'కోడ్‌తో లాగిన్ చేయండి';

  @override
  String authCodeBodyEmail(int digits) {
    return 'మీ ఇమెయిల్‌కు $digits అంకెల కోడ్ పంపుతాం. పాస్‌వర్డ్ అవసరం లేదు.';
  }

  @override
  String authCodeBody(int digits) {
    return 'మీ ఇమెయిల్ లేదా మొబైల్ నంబర్‌కు $digits అంకెల కోడ్ పంపుతాం. పాస్‌వర్డ్ అవసరం లేదు.';
  }

  @override
  String get authSendCode => 'కోడ్ పంపండి';

  @override
  String get authLoginWithPassword => 'బదులుగా పాస్‌వర్డ్‌తో లాగిన్ చేయండి';

  @override
  String get authEnterCode => 'కోడ్ నమోదు చేయండి';

  @override
  String authCodeSentTo(int digits, String to) {
    return '$toకు $digits అంకెల కోడ్ పంపాం.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'మీకు $digits అంకెల కోడ్ పంపాం.';
  }

  @override
  String get authCode => 'కోడ్';

  @override
  String get authVerifyLogin => 'ధృవీకరించి లాగిన్ చేయండి';

  @override
  String get authChecking => 'చెక్ చేస్తోంది';

  @override
  String authResendIn(int seconds) {
    return '$secondsసె.లో మళ్లీ పంపండి';
  }

  @override
  String get authResendCode => 'కోడ్ మళ్లీ పంపండి';

  @override
  String get authUseDifferent => 'వేరే ఇమెయిల్ లేదా నంబర్ వాడండి';

  @override
  String get authPhoneVerified => 'మొబైల్ నంబర్ ధృవీకరించబడింది';

  @override
  String get authEmailVerified => 'ఇమెయిల్ ధృవీకరించబడింది';

  @override
  String get authVerifyContinue => 'ధృవీకరించి కొనసాగించండి';

  @override
  String get authSendNewCode => 'కొత్త కోడ్ పంపండి';

  @override
  String get authDoLater => 'తర్వాత చేస్తాను';

  @override
  String get authSignupPaused => 'సైన్ అప్‌లు ఆపివేయబడ్డాయి';

  @override
  String get authSignupPausedBody => 'ప్రస్తుతం కొత్త ఖాతాలు సృష్టించలేము. దయచేసి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get authSignupTitle => 'మీ ఉచిత ఖాతా సృష్టించండి';

  @override
  String get authSignupBody => 'మీరు ముందుగా ఏమి చేయాలనుకుంటున్నారు? మిగతావన్నీ అదే ఖాతాతో చేయవచ్చు.';

  @override
  String get authHaveAccount => 'ఇప్పటికే ఖాతా ఉందా?';

  @override
  String get authFewDetails => 'కొన్ని వివరాలు';

  @override
  String authSigningUpAs(String type) {
    return '$typeగా సైన్ అప్ చేస్తున్నారు.';
  }

  @override
  String get authYourName => 'మీ పేరు';

  @override
  String get authMobileNumber => 'మొబైల్ నంబర్';

  @override
  String get authEmail => 'ఇమెయిల్';

  @override
  String get authCreatingAccount => 'ఖాతా సృష్టిస్తోంది';

  @override
  String authStepOf(int step, int total) {
    return 'దశ $step / $total';
  }

  @override
  String get onbSkip => 'స్కిప్';

  @override
  String get onbGoHome => 'నా హోమ్‌కు వెళ్లండి';

  @override
  String get onbNext => 'తదుపరి';

  @override
  String get onbGetStarted => 'మొదలుపెట్టండి';

  @override
  String get onbJobsTitle => 'మీ దగ్గర్లో జాబ్‌లు, ఈరోజే';

  @override
  String get onbJobsBody => 'మీ నగరంలో ఫుల్-టైమ్, పార్ట్-టైమ్ జాబ్‌లు. ఒక్క ట్యాప్‌తో అప్లై చేసి యజమానితో చాట్ చేయండి.';

  @override
  String get onbLocalTitle => 'రోజువారీ పని, ఇంటికి దగ్గర్లోనే';

  @override
  String get onbLocalBody => 'వంటవారు, డ్రైవర్, ఎలక్ట్రీషియన్, హెల్పర్: నిమిషాల్లో లోకల్ పని లేదా వర్కర్‌ను కనుగొనండి.';

  @override
  String get onbSellTitle => 'దగ్గర్లోనే కొనండి, అమ్మండి';

  @override
  String get onbSellBody => 'మీకు ఇక అవసరం లేనివి అమ్మండి, మీ ఏరియాలోని వారి నుండి మంచి డీల్స్ పొందండి.';

  @override
  String get onbSafeTitle => 'సురక్షితం, సరదా కూడా';

  @override
  String get onbSafeBody => 'వెరిఫైడ్ బ్యాడ్జ్ చూడండి, యాప్‌లోనే చాట్ చేయండి, గేమ్స్ ఆడి ప్రీమియం కోసం కాయిన్‌లు సంపాదించండి.';

  @override
  String get onbWhereTitle => 'మీరు ఎక్కడ ఉన్నారు?';

  @override
  String get onbWhereBody => 'మీ దగ్గర్లోని యాడ్‌లు, జాబ్‌లు ముందుగా చూపిస్తాం. దీన్ని ఎప్పుడైనా మార్చవచ్చు.';

  @override
  String get onbSearchCity => 'మీ నగరం వెతకండి';

  @override
  String onbNoCity(String query) {
    return '\"$query\"కు సరిపోయే నగరం లేదు.';
  }

  @override
  String get accMobileSaved => 'మొబైల్ నంబర్ సేవ్ అయింది';

  @override
  String get accEmailSaved => 'ఇమెయిల్ సేవ్ అయింది';

  @override
  String get accContactIntro => 'కొనుగోలుదారులు, యజమానులు, వర్కర్లు మీ నంబర్‌లో మిమ్మల్ని సంప్రదిస్తారు. మీరు ఏదైనా ఒకదానితో లాగిన్ చేయవచ్చు.';

  @override
  String get accMobileSavedBody => 'ఇది ధృవీకరించబడి ఇప్పుడు మీ ఖాతాలో ఉంది.';

  @override
  String get accEmailSavedBody => 'ఇది ధృవీకరించబడి ఇప్పుడు మీ ఖాతాలో ఉంది. వచ్చేసారి దీనితో లాగిన్ చేయండి.';

  @override
  String get accMobileNumber => 'మొబైల్ నంబర్';

  @override
  String get accEmail => 'ఇమెయిల్';

  @override
  String get accNotAddedYet => 'ఇంకా జోడించలేదు';

  @override
  String accContactVerified(String value) {
    return '$value · ధృవీకరించబడింది';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · ధృవీకరించబడలేదు';
  }

  @override
  String get accChange => 'మార్చు';

  @override
  String get accAddNumber => 'నంబర్ జోడించండి';

  @override
  String get accAddEmail => 'ఇమెయిల్ జోడించండి';

  @override
  String get accNewMobileNumber => 'కొత్త మొబైల్ నంబర్';

  @override
  String get accNewEmail => 'కొత్త ఇమెయిల్';

  @override
  String accCodeNoteNumber(int n) {
    return 'దానికి $n అంకెల కోడ్ పంపుతాం. మీరు కోడ్ నమోదు చేసే వరకు మీ ప్రస్తుత నంబర్ అలాగే ఉంటుంది.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'దానికి $n అంకెల కోడ్ పంపుతాం. మీరు కోడ్ నమోదు చేసే వరకు మీ ప్రస్తుత ఇమెయిల్ అలాగే ఉంటుంది.';
  }

  @override
  String get accSendCode => 'కోడ్ పంపండి';

  @override
  String get accSending => 'పంపుతోంది';

  @override
  String get accCheckNewNumber => 'మీ కొత్త నంబర్ చెక్ చేయండి';

  @override
  String get accCheckNewEmail => 'మీ కొత్త ఇమెయిల్ చెక్ చేయండి';

  @override
  String accCodeSentTo(int n, String target) {
    return '$targetకు $n అంకెల కోడ్ పంపాం.';
  }

  @override
  String get accCode => 'కోడ్';

  @override
  String get accVerifyAndSave => 'ధృవీకరించి సేవ్ చేయండి';

  @override
  String get accChecking => 'చెక్ చేస్తోంది';

  @override
  String get accUseDifferentNumber => 'వేరే నంబర్ వాడండి';

  @override
  String get accUseDifferentEmail => 'వేరే ఇమెయిల్ వాడండి';

  @override
  String accResendIn(int seconds) {
    return '$secondsసె.లో మళ్లీ పంపండి';
  }

  @override
  String get accSendNewCode => 'కొత్త కోడ్ పంపండి';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'నిర్ధారించడానికి $word అని టైప్ చేయండి.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'నిర్ధారించడానికి $word అని టైప్ చేయండి';
  }

  @override
  String get accDeleteForGoodQ => 'మీ ఖాతాను శాశ్వతంగా తొలగించాలా?';

  @override
  String get accDeleteForGood => 'మీ ఖాతాను శాశ్వతంగా తొలగించండి';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days రోజుల్లో', one: '$days రోజులో', zero: '$days రోజుల్లో');
    return 'మీరు అన్ని డివైస్‌లలో లాగ్ అవుట్ అవుతారు. రద్దు చేయడానికి $_temp0 లాగిన్ చేయండి. ఆ తర్వాత దీన్ని మార్చలేము.';
  }

  @override
  String get accDeleteMyAccount => 'నా ఖాతాను తొలగించండి';

  @override
  String get accDeleteScheduled => 'మీ ఖాతా తొలగింపు షెడ్యూల్ అయింది';

  @override
  String accDeleteScheduledBody(String when) {
    return 'మీరు అన్ని చోట్లా లాగ్ అవుట్ అయ్యారు, మీ ప్రొఫైల్, పోస్ట్‌లు దాచబడ్డాయి. మనసు మార్చుకున్నారా? $when లోపు లాగిన్ చేస్తే రద్దు అవుతుంది.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'రద్దు చేసే గడువు';

  @override
  String get accGoToHomePage => 'హోమ్ పేజీకి వెళ్లండి';

  @override
  String get accDeleteReadWhat => 'ఏవి తొలగించబడతాయి, ఏవి ఉంచబడతాయో చదవండి';

  @override
  String get accDeleteBullet1 => 'మీ ప్రొఫైల్, యాడ్‌లు, లోకల్ జాబ్ పోస్ట్‌లు వెంటనే దాచబడతాయి, మీరు అన్ని డివైస్‌లలో లాగ్ అవుట్ అవుతారు.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days రోజుల్లో', one: '$days రోజులో', zero: '$days రోజుల్లో');
    return 'రద్దు చేయడానికి $_temp0 లాగిన్ చేయండి. ఆ తర్వాత దీన్ని మార్చలేము.';
  }

  @override
  String get accDeleteBullet3 => 'చెల్లించిన ప్లాన్‌లకు రీఫండ్ ఉండదు.';

  @override
  String get accYourPassword => 'మీ పాస్‌వర్డ్';

  @override
  String get accPasswordAgainEmpty => 'కొత్త పాస్‌వర్డ్ మళ్లీ టైప్ చేయండి.';

  @override
  String get accPasswordMismatch => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు.';

  @override
  String get accCurrentPasswordEmpty => 'మీ ప్రస్తుత పాస్‌వర్డ్ నమోదు చేయండి.';

  @override
  String get accCurrentPasswordWrong => 'అది మీ ప్రస్తుత పాస్‌వర్డ్ కాదు.';

  @override
  String get accSetPassword => 'పాస్‌వర్డ్ సెట్ చేయండి';

  @override
  String get accChangePassword => 'పాస్‌వర్డ్ మార్చండి';

  @override
  String accPasswordLastChanged(String ago) {
    return 'చివరిసారి $ago మార్చారు.';
  }

  @override
  String get accPasswordIntroChange => 'మరెక్కడా వాడని పాస్‌వర్డ్ వాడండి. ఇతర డివైస్‌లు లాగ్ అవుట్ అవుతాయి.';

  @override
  String get accPasswordIntroSet => 'మీ ఇమెయిల్ లేదా నంబర్, ఈ పాస్‌వర్డ్‌తో లాగిన్ చేయండి.';

  @override
  String get accCurrentPassword => 'ప్రస్తుత పాస్‌వర్డ్';

  @override
  String get accNewPassword => 'కొత్త పాస్‌వర్డ్';

  @override
  String get accPasswordMustDiffer => 'మీ కొత్త పాస్‌వర్డ్ ప్రస్తుతదానికి భిన్నంగా ఉండాలి.';

  @override
  String get accTypeItAgain => 'మళ్లీ టైప్ చేయండి';

  @override
  String get accForgotCurrentPassword => 'ప్రస్తుత పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get accUpdatePassword => 'పాస్‌వర్డ్ అప్‌డేట్ చేయండి';

  @override
  String get accSetPasswordButton => 'పాస్‌వర్డ్ సెట్ చేయండి';

  @override
  String get accStrongPasswordHas => 'బలమైన పాస్‌వర్డ్‌లో ఉండేవి';

  @override
  String accRuleMinChars(int min) {
    return 'కనీసం $min అక్షరాలు';
  }

  @override
  String get accRuleNumber => 'ఒక అంకె';

  @override
  String get accRuleSymbol => 'ఒక గుర్తు, ఉదా. ! లేదా -';

  @override
  String get accPasswordTip => 'అంకెతో కూడిన మూడు యాదృచ్ఛిక పదాలు, ఉదా. mango-river-42, బలంగా ఉంటాయి, గుర్తుంచుకోవడం సులభం.';

  @override
  String get accPasswordChanged => 'పాస్‌వర్డ్ మారింది';

  @override
  String get accPasswordChangedBody => 'వచ్చేసారి లాగిన్ చేసేటప్పుడు మీ కొత్త పాస్‌వర్డ్ వాడండి.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఇతర డివైస్‌లలో మిమ్మల్ని లాగ్ అవుట్ చేశాం.',
      one: '$count ఇతర డివైస్‌లో మిమ్మల్ని లాగ్ అవుట్ చేశాం.',
      zero: 'ఇతర డివైస్‌లు ఏవీ లాగ్ అవుట్ కాలేదు.',
    );
    return '$_temp0';
  }

  @override
  String get accSeeWhereLoggedIn => 'మీరు ఎక్కడ లాగిన్ అయ్యారో చూడండి';

  @override
  String accRuleDone(String label) {
    return '$label: పూర్తయింది';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: ఇంకా లేదు';
  }

  @override
  String get accPrivacyHelpShowPhone => 'ఆఫ్: కొనుగోలుదారులు చాట్ ద్వారా మాత్రమే సంప్రదిస్తారు';

  @override
  String get accPrivacyHelpShowOnline => 'చాట్‌లో ఇతరులకు \"ఆన్‌లైన్\" కనిపిస్తుంది';

  @override
  String get accPrivacyHelpPersonalisedAds => 'సంబంధిత యాడ్‌లు చూపడానికి నా యాక్టివిటీని వాడండి';

  @override
  String get accPrivacyHelpSearchable => 'మీ రెజ్యూమే యజమానుల సెర్చ్‌లో కనిపిస్తుంది';

  @override
  String get accPrivacyHelpWhatsapp => 'కోడ్‌లు, అప్‌డేట్‌లు WhatsAppలో, మీరు దీన్ని ఆన్ చేసిన తర్వాతే';

  @override
  String accSavedAnnounce(String what) {
    return '$what. సేవ్ అయింది.';
  }

  @override
  String get accNotifIntro => 'మీకు ఏ విషయాల గురించి, ఎక్కడ తెలియాలో ఎంచుకోండి. మార్పులు వెంటనే సేవ్ అవుతాయి.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$channel ద్వారా $topic';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$channel ద్వారా $topic ఆన్';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$channel ద్వారా $topic ఆఫ్';
  }

  @override
  String get accSafetyMessagesAlways => 'లాగిన్ కోడ్‌ల వంటి మీ ఖాతా భద్రతకు సంబంధించిన మెసేజ్‌లు ఎప్పుడూ పంపబడతాయి.';

  @override
  String get accPrivacyIntro => 'ఇతరులు ఏమి చూడాలో మీరే నిర్ణయించండి. మార్పులు వెంటనే సేవ్ అవుతాయి.';

  @override
  String accOptionOn(String option) {
    return '$option ఆన్';
  }

  @override
  String accOptionOff(String option) {
    return '$option ఆఫ్';
  }

  @override
  String get accLabelHeadline => 'హెడ్‌లైన్';

  @override
  String get accLabelBio => 'మీ గురించి కొన్ని మాటలు';

  @override
  String get accPhotosOpenFailed => 'మీ ఫోటోలను తెరవలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String accPhotoType(String types) {
    return '$types ఫోటో వాడండి.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'ఫోటో గరిష్ఠంగా $mb MB ఉండవచ్చు.';
  }

  @override
  String get accFileEmpty => 'ఫైల్ ఖాళీగా ఉంది.';

  @override
  String get accPhotoSaved => 'ఫోటో సేవ్ అయింది';

  @override
  String get accAddPhoto => 'ఫోటో జోడించండి';

  @override
  String get accChangePhoto => 'ఫోటో మార్చండి';

  @override
  String get accNoMobile => 'మొబైల్ నంబర్ లేదు';

  @override
  String get accMobileVerified => 'మొబైల్ ధృవీకరించబడింది';

  @override
  String get accMobileNotVerified => 'మొబైల్ ధృవీకరించబడలేదు';

  @override
  String get accEmailVerified => 'ఇమెయిల్ ధృవీకరించబడింది';

  @override
  String get accEmailNotVerified => 'ఇమెయిల్ ధృవీకరించబడలేదు';

  @override
  String get accProfileUpdated => 'ప్రొఫైల్ అప్‌డేట్ అయింది';

  @override
  String get accPersonalDetails => 'వ్యక్తిగత వివరాలు';

  @override
  String get accFullName => 'పూర్తి పేరు';

  @override
  String get accCity => 'నగరం';

  @override
  String get accTypeYourCity => 'మీ నగరం టైప్ చేయండి';

  @override
  String get accHeadline => 'హెడ్‌లైన్';

  @override
  String get accHeadlineHint => 'ఉదా. డ్రైవర్, 5 ఏళ్లు · వాడిన ఫోన్లు అమ్ముతాను';

  @override
  String get accHeadlineHelp => 'మీరు చేసే పని, ఒక్క లైన్‌లో. మీరు చాట్ చేసేవారికి కనిపిస్తుంది.';

  @override
  String get accAbout => 'మీ గురించి';

  @override
  String get accAboutHint => 'మీ గురించి కొన్ని మాటలు';

  @override
  String get accUnsavedChanges => 'సేవ్ చేయని మార్పులు';

  @override
  String get accAllChangesSaved => 'అన్ని మార్పులు సేవ్ అయ్యాయి';

  @override
  String get accSaveChanges => 'మార్పులు సేవ్ చేయండి';

  @override
  String get accSaving => 'సేవ్ అవుతోంది';

  @override
  String get accAddMobileHint => 'కొనుగోలుదారులు, యజమానులు, వర్కర్లు మీకు కాల్ చేయగలిగేలా నంబర్ జోడించండి';

  @override
  String get accAddEmailHint => 'దానితో లాగిన్ చేయడానికి, అప్‌డేట్‌లు పొందడానికి ఇమెయిల్ జోడించండి';

  @override
  String accDeviceOn(String browser, String system) {
    return '$systemలో $browser';
  }

  @override
  String get accLogOut => 'లాగ్ అవుట్';

  @override
  String get accLoggedOutHere => 'ఈ డివైస్‌లో లాగ్ అవుట్ అయ్యారు';

  @override
  String get accLogOutThisDeviceQ => 'ఈ డివైస్‌లో లాగ్ అవుట్ చేయాలా?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$deviceను లాగ్ అవుట్ చేయాలా?';
  }

  @override
  String get accLogOutOneBody => 'దాన్ని వాడే ఎవరైనా మళ్లీ లాగిన్ చేయాలి.';

  @override
  String get accDeviceLoggedOut => 'ఆ డివైస్ లాగ్ అవుట్ అయింది.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఇతర డివైస్‌లను లాగ్ అవుట్ చేయాలా?',
      one: '$count ఇతర డివైస్‌ను లాగ్ అవుట్ చేయాలా?',
      zero: 'ఇతర డివైస్‌లను లాగ్ అవుట్ చేయాలా?',
    );
    return '$_temp0';
  }

  @override
  String get accLogOutOthersBody => 'వాటిని వాడే ఎవరైనా మళ్లీ లాగిన్ చేయాలి. మీరు ఇక్కడ లాగిన్‌లోనే ఉంటారు.';

  @override
  String get accLoggedOutOthersDone => 'మిగతా అన్ని డివైస్‌లలో లాగ్ అవుట్ అయ్యారు.';

  @override
  String get accLogOutEverywhereQ => 'అన్ని చోట్లా లాగ్ అవుట్ చేయాలా?';

  @override
  String get accLogOutEverywhereBody => 'ఈ డివైస్‌తో సహా ప్రతి డివైస్‌లో మళ్లీ లాగిన్ చేయాలి.';

  @override
  String get accLoggedOutEverywhere => 'అన్ని చోట్లా లాగ్ అవుట్ అయ్యారు';

  @override
  String get accSessionsIntro => 'ఏదైనా డివైస్ తెలియదా? దాన్ని లాగ్ అవుట్ చేసి మీ పాస్‌వర్డ్ మార్చండి.';

  @override
  String get accLogOutAllOthers => 'మిగతా అన్ని డివైస్‌లను లాగ్ అవుట్ చేయండి';

  @override
  String get accLogOutEverywhere => 'అన్ని చోట్లా లాగ్ అవుట్ చేయండి';

  @override
  String get accActiveNow => 'ఇప్పుడు యాక్టివ్';

  @override
  String accLastUsed(String ago) {
    return 'చివరిసారి $ago వాడారు';
  }

  @override
  String get accThisDevice => 'ఈ పరికరం';

  @override
  String accLogOutDevice(String device) {
    return '$deviceను లాగ్ అవుట్ చేయండి';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins కాయిన్‌లు';
  }

  @override
  String get accEarningPaused => 'మీ ఖాతాలో సంపాదన ఆపివేయబడింది.';

  @override
  String get accCheckinDuplicate => 'ఈరోజు ఇప్పటికే చెక్ ఇన్ చేశారు.';

  @override
  String get accCheckinNothing => 'ప్రస్తుతం చెక్ ఇన్‌కు ఏమీ రావు.';

  @override
  String get accEarnCheckin => 'ప్రతిరోజూ చెక్ ఇన్ చేయండి. స్ట్రీక్ కొనసాగిస్తే బోనస్ వస్తుంది.';

  @override
  String get accEarnGamePlay => 'లాగిన్ అయి ఏదైనా గేమ్ పూర్తి చేయండి.';

  @override
  String get accEarnGameWin => 'గేమ్‌లో కొత్త లెవెల్‌కు చేరండి, లేదా డైలీ గేమ్ ఆడండి.';

  @override
  String get accEarnGameBadge => 'గేమ్ బ్యాడ్జ్ సంపాదించండి. ఒక్కో బ్యాడ్జ్‌కు ఒకసారి మాత్రమే వస్తాయి.';

  @override
  String get accEarnInvite => 'మీ స్నేహితులు మీ లింక్‌తో చేరి, వారి నంబర్ ధృవీకరించినప్పుడు వస్తాయి.';

  @override
  String get accPlay => 'ఆడండి';

  @override
  String get accSeeGames => 'గేమ్స్ చూడండి';

  @override
  String get accInvite => 'ఆహ్వానించండి';

  @override
  String get accTabEarn => 'సంపాదించండి';

  @override
  String get accTabHistory => 'చరిత్ర';

  @override
  String get accTabInvite => 'స్నేహితులను ఆహ్వానించండి';

  @override
  String get accRulesNote => 'కాయిన్‌లు డబ్బు కాదు. వాటిని క్యాష్ చేయలేరు, వేరొకరికి పంపలేరు. సంపాదించే ప్రతి మార్గానికి రోజువారీ పరిమితి ఉంటుంది.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'కాయిన్‌లు డబ్బు కాదు. వాటిని క్యాష్ చేయలేరు, వేరొకరికి పంపలేరు, సంపాదించిన $days రోజుల తర్వాత గడువు ముగుస్తాయి, పాతవి ముందుగా. సంపాదించే ప్రతి మార్గానికి రోజువారీ పరిమితి ఉంటుంది.';
  }

  @override
  String get accPausedBody => 'మీ కాయిన్‌లు మీ దగ్గరే ఉంటాయి. ఇది పొరపాటు అనిపిస్తే సపోర్ట్‌ను సంప్రదించండి.';

  @override
  String get accWaysToEarn => 'సంపాదించే మార్గాలు';

  @override
  String get accNoWaysToEarn => 'ప్రస్తుతం సంపాదించే మార్గాలు లేవు';

  @override
  String get accNoWaysToEarnBody => 'త్వరలో మళ్లీ చూడండి: కాయిన్‌లు సంపాదించే కొత్త మార్గాలు రాబోతున్నాయి.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'మీ కాయిన్‌లు: $amount';
  }

  @override
  String get accYourCoins => 'మీ కాయిన్‌లు';

  @override
  String accEarnedTotal(String amount) {
    return 'మొత్తం $amount సంపాదించారు';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'వరుసగా $days రోజులు',
      one: 'వరుసగా $days రోజు',
      zero: 'వరుసగా $days రోజులు',
    );
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'స్ట్రీక్ మొదలుపెట్టండి';

  @override
  String accStreakLabel(int days, int length) {
    return 'స్ట్రీక్: $lengthలో $days రోజులు';
  }

  @override
  String get accCheckinOff => 'డైలీ చెక్ ఇన్ ప్రస్తుతానికి ఆఫ్‌లో ఉంది.';

  @override
  String get accCheckedInToday => 'ఈరోజు చెక్ ఇన్ చేశారు';

  @override
  String accCheckinButton(int coins) {
    return 'చెక్ ఇన్ · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'స్ట్రీక్‌లో $dayవ రోజుకు $coins కాయిన్‌లు వస్తాయి.';
  }

  @override
  String get accPerBadge => 'ఒక్కో బ్యాడ్జ్‌కు';

  @override
  String accUsedToday(int used, int cap) {
    return 'ఈరోజు $capలో $used';
  }

  @override
  String get accDoneToday => 'ఈరోజు పూర్తయింది';

  @override
  String get accNoCoinsYet => 'ఇంకా కాయిన్‌లు లేవు';

  @override
  String get accNoCoinsYetBody => 'మీ మొదటి కాయిన్‌లు సంపాదించడానికి ఈరోజు చెక్ ఇన్ చేయండి, గేమ్ ఆడండి లేదా స్నేహితుడిని ఆహ్వానించండి.';

  @override
  String get accCoins => 'కాయిన్‌లు';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site టీమ్ ద్వారా';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'మీ లింక్‌తో చేరి $days రోజుల్లో మొబైల్ నంబర్ ధృవీకరించిన ప్రతి స్నేహితుడికి $coins కాయిన్‌లు.';
  }

  @override
  String get accInvitePaused => 'ఆహ్వాన రివార్డులు ప్రస్తుతం ఆపివేయబడ్డాయి. స్నేహితులు మీ లింక్‌తో ఇప్పటికీ చేరవచ్చు.';

  @override
  String get accYourInvites => 'మీ ఆహ్వానాలు';

  @override
  String get accNoInvites => 'ఇంకా ఎవరూ లేరు. మీ లింక్‌తో చేరిన స్నేహితులు ఇక్కడ కనిపిస్తారు.';

  @override
  String accInviteJoined(String ago) {
    return '$ago చేరారు';
  }

  @override
  String get accInviteWaiting => 'వారు నంబర్ ధృవీకరించే వరకు వేచి ఉంది';

  @override
  String accInviteShareText(String site, String link) {
    return 'నేను $siteలో నా దగ్గర్లో జాబ్‌లు, ఇళ్లు, మంచి డీల్స్ కనుగొంటాను. ఇది ఉచితం. నా లింక్‌తో చేరండి: $link';
  }

  @override
  String get accLinkCopied => 'లింక్ కాపీ అయింది';

  @override
  String get accCouldNotOpen => 'తెరవలేకపోయాం. బదులుగా లింక్ కాపీ చేయండి.';

  @override
  String accInviteCode(String code) {
    return 'కోడ్ $code';
  }

  @override
  String get accCopied => 'కాపీ అయింది';

  @override
  String get accCopy => 'కాపీ';

  @override
  String accJoinMeOn(String site) {
    return '$siteలో నాతో చేరండి';
  }

  @override
  String get jobsApplyTitle => 'దరఖాస్తు చేయండి';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return '$role ఖాతాలు మాత్రమే అప్లై చేయగలవు';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'మీరు $roleగా సైన్ ఇన్ అయ్యారు.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types ఫైల్ వాడండి.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'ఫైల్ గరిష్ఠంగా $mb MB ఉండవచ్చు.';
  }

  @override
  String get jobsResumeEmpty => 'ఫైల్ ఖాళీగా ఉంది.';

  @override
  String get jobsApplicationSent => 'అప్లికేషన్ పంపబడింది';

  @override
  String get jobsAnswerThis => 'ఈ ప్రశ్నకు జవాబు ఇవ్వండి.';

  @override
  String get jobsResume => 'రెజ్యూమే';

  @override
  String jobsUploadingFile(String name) {
    return '$name అప్‌లోడ్ అవుతోంది';
  }

  @override
  String get jobsUploadResume => 'రెజ్యూమే అప్‌లోడ్ చేయండి (ఐచ్ఛికం)';

  @override
  String get jobsCoverNoteName => 'కవర్ నోట్';

  @override
  String get jobsCoverNoteLabel => 'కవర్ నోట్ (ఐచ్ఛికం)';

  @override
  String get jobsCoverNoteHint => 'మీరు ఎందుకు సరిపోతారు?';

  @override
  String get jobsSendApplication => 'అప్లికేషన్ పంపండి';

  @override
  String get jobsSending => 'పంపుతోంది';

  @override
  String get jobsYourAnswerName => 'మీ జవాబు';

  @override
  String get jobsYes => 'అవును';

  @override
  String get jobsNo => 'కాదు';

  @override
  String get jobsVerifiedCompany => 'ధృవీకరించిన కంపెనీ';

  @override
  String get jobsClosed => 'మూసివేయబడింది';

  @override
  String jobsAppliedCount(int count) {
    return '$count మంది అప్లై చేశారు';
  }

  @override
  String get jobsLocation => 'స్థానం';

  @override
  String get jobsJobType => 'జాబ్ రకం';

  @override
  String get jobsWorkMode => 'పని విధానం';

  @override
  String get jobsExperience => 'అనుభవం';

  @override
  String get jobsEducation => 'విద్య';

  @override
  String get jobsOpenings => 'ఖాళీలు';

  @override
  String get jobsHiring => 'నియామకం';

  @override
  String get jobsNoLongerTaking => 'ఇక అప్లికేషన్లు తీసుకోవడం లేదు';

  @override
  String get jobsSkills => 'నైపుణ్యాలు';

  @override
  String get jobsAboutJob => 'జాబ్ గురించి';

  @override
  String get jobsRequirements => 'అవసరాలు';

  @override
  String get jobsResponsibilities => 'బాధ్యతలు';

  @override
  String get jobsPerks => 'మీకు ఏమి లభిస్తుంది';

  @override
  String get jobsDocuments => 'తీసుకురావాల్సిన పత్రాలు';

  @override
  String get jobsDocumentsNote => 'ఇంటర్వ్యూలో లేదా చేరేటప్పుడు చూపించండి. అంతకు ముందు కాపీలు పంపకండి, డబ్బు ఇవ్వకండి.';

  @override
  String get jobsInterviewSteps => 'ఇంటర్వ్యూ ఎలా జరుగుతుంది';

  @override
  String get jobsBenefits => 'ప్రయోజనాలు';

  @override
  String get jobsSimilarJobs => 'ఇలాంటి జాబ్‌లు';

  @override
  String get jobsSaved => 'జాబ్ సేవ్ అయింది';

  @override
  String get jobsRemovedFromSaved => 'సేవ్ చేసినవాటి నుండి తీసివేయబడింది';

  @override
  String get jobsRemoveFromSaved => 'సేవ్ చేసినవాటి నుండి తీసివేయండి';

  @override
  String get jobsSaveJob => 'జాబ్ సేవ్ చేయండి';

  @override
  String get jobsApplyNow => 'ఇప్పుడే అప్లై చేయండి';

  @override
  String get jobsApplicationsClosed => 'అప్లికేషన్లు మూసివేయబడ్డాయి';

  @override
  String get jobsFindNext => 'మీ తదుపరి ఉద్యోగం కనుగొనండి';

  @override
  String get jobsSearchHint => 'జాబ్ టైటిల్, స్కిల్ లేదా కంపెనీ';

  @override
  String get jobsClearSearch => 'సెర్చ్ క్లియర్ చేయండి';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count జాబ్‌లు', one: '$count జాబ్', zero: '$count జాబ్‌లు');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'సరిపోయే జాబ్‌లు లేవు';

  @override
  String get jobsNoMatchBody => 'తక్కువ ఫిల్టర్లు లేదా వేరే సెర్చ్‌తో ప్రయత్నించండి.';

  @override
  String get jobsAppsForSeekers => 'అప్లికేషన్లు జాబ్ వెతికేవారి కోసం';

  @override
  String get jobsAppsForSeekersBody => 'మీరు బిజినెస్ ఖాతాతో సైన్ ఇన్ అయ్యారు. మీ అప్లికేషన్లు చూడటానికి జాబ్ సీకర్ ఖాతాతో లాగిన్ చేయండి.';

  @override
  String get jobsTrackEvery => 'మీరు అప్లై చేసిన ప్రతి జాబ్‌ను ట్రాక్ చేయండి';

  @override
  String get jobsAll => 'అన్నీ';

  @override
  String get jobsNothingInList => 'ఈ జాబితాలో ఏమీ లేదు';

  @override
  String get jobsTryAnotherStage => 'వేరే దశ ప్రయత్నించండి.';

  @override
  String get jobsNoApplications => 'ఇంకా దరఖాస్తులు లేవు';

  @override
  String get jobsNoApplicationsBody => 'జాబ్‌కు అప్లై చేసి ప్రతి దశను ఇక్కడ చూడండి: చూశారు, షార్ట్‌లిస్ట్, ఇంటర్వ్యూ, ఎంపిక.';

  @override
  String get jobsFindJobs => 'జాబ్‌లు వెతకండి';

  @override
  String get jobsMyApplications => 'నా అప్లికేషన్లు';

  @override
  String get jobsWithdrawQ => 'మీ అప్లికేషన్ వెనక్కి తీసుకోవాలా?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title కోసం మిమ్మల్ని పరిగణించరు. దీన్ని మార్చలేము.';
  }

  @override
  String get jobsKeepIt => 'ఉంచండి';

  @override
  String get jobsWithdraw => 'వెనక్కి తీసుకోండి';

  @override
  String get jobsWithdrawn => 'అప్లికేషన్ వెనక్కి తీసుకున్నారు';

  @override
  String get jobsRejectedNote => 'ఈసారి ఎంపిక కాలేదు. యజమాని ఇతర అభ్యర్థులతో ముందుకు వెళ్లారు.';

  @override
  String get jobsWithdrewNote => 'మీరు ఈ అప్లికేషన్ వెనక్కి తీసుకున్నారు.';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago అప్లై చేశారు';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago అప్‌డేట్ అయింది';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'దశ: $stage';
  }

  @override
  String get companyCity => 'నగరం';

  @override
  String get companyTypeCity => 'నగరం టైప్ చేయండి';

  @override
  String companyClearFilter(String label) {
    return '$label క్లియర్ చేయండి';
  }

  @override
  String get companyIntro => 'ప్రొఫైల్‌లు, ఓపెన్ జాబ్‌లు. నేరుగా, ఉచితంగా అప్లై చేయండి.';

  @override
  String get companyNameHint => 'కంపెనీ పేరు';

  @override
  String get companyIndustry => 'పరిశ్రమ';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count కంపెనీలు కనుగొనబడ్డాయి',
      one: '$count కంపెనీ కనుగొనబడింది',
      zero: '$count కంపెనీలు కనుగొనబడ్డాయి',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'ఇప్పుడు నియమిస్తున్న కంపెనీలు';

  @override
  String get companiesNoMatch => 'సరిపోయే కంపెనీలు లేవు';

  @override
  String get companiesNoneYet => 'ఇంకా కంపెనీలు లేవు';

  @override
  String get companiesNoMatchBody => 'చిన్న పేరు లేదా తక్కువ ఫిల్టర్లతో ప్రయత్నించండి.';

  @override
  String get companiesNoneYetBody => 'కంపెనీలు చేరినప్పుడు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get companiesClearAll => 'అన్ని ఫిల్టర్లు క్లియర్ చేయండి';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఓపెన్ జాబ్‌లు',
      one: '$count ఓపెన్ జాబ్',
      zero: '$count ఓపెన్ జాబ్‌లు',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'కంపెనీ';

  @override
  String companyCouldNotOpen(String url) {
    return '$url తెరవలేకపోయాం';
  }

  @override
  String get companySize => 'కంపెనీ పరిమాణం';

  @override
  String get companyFounded => 'స్థాపించబడింది';

  @override
  String get companyHeadquarters => 'ప్రధాన కార్యాలయం';

  @override
  String get companyType => 'రకం';

  @override
  String get companyWebsite => 'వెబ్‌సైట్';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count జాబ్‌లు పోస్ట్ చేశారు',
      one: '$count జాబ్ పోస్ట్ చేశారు',
      zero: '$count జాబ్‌లు పోస్ట్ చేశారు',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name గురించి';
  }

  @override
  String companyNoDescription(String name) {
    return '$name ఇంకా వివరణ జోడించలేదు.';
  }

  @override
  String get companyMission => 'లక్ష్యం';

  @override
  String get companyBenefits => 'ప్రయోజనాలు';

  @override
  String companyJobsAt(String name) {
    return '$nameలో జాబ్‌లు';
  }

  @override
  String get companyNoOpenJobs => 'ప్రస్తుతం ఓపెన్ జాబ్‌లు లేవు';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name నుండి కొత్త జాబ్‌లు ఇక్కడ, జాబ్‌ల పేజీలో కనిపిస్తాయి.';
  }

  @override
  String get companyBrowseAllJobs => 'అన్ని ఉద్యోగాలను బ్రౌజ్ చేయండి';

  @override
  String blogMinRead(int n) {
    return '$n ని. చదవడానికి';
  }

  @override
  String get blogAll => 'అన్నీ';

  @override
  String get blogIntro => 'మీ జాబ్ వెతుకులాట, డబ్బు, రోజువారీ పని కోసం చిట్కాలు.';

  @override
  String get blogSearchHint => 'బ్లాగ్‌లో వెతకండి';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count పోస్ట్‌లు', one: '$count పోస్ట్', zero: '$count పోస్ట్‌లు');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'బ్లాగ్';

  @override
  String get blogEmptyTitle => 'ఇక్కడ ఇంకా పోస్ట్‌లు లేవు';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\"కు ఏమీ లేవు. చిన్న పదంతో ప్రయత్నించండి, లేదా ఒక కేటగిరీ చూడండి.';
  }

  @override
  String get blogEmptyBody => 'ఒక కేటగిరీ చూడండి, లేదా అన్ని పోస్ట్‌లు చూడండి.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సార్లు చదివారు',
      one: '$count సారి చదివారు',
      zero: '$count సార్లు చదివారు',
    );
    return '$_temp0';
  }

  @override
  String get blogFaq => 'తరచుగా అడిగే ప్రశ్నలు';

  @override
  String get blogWrittenBy => 'రాసినవారు';

  @override
  String get blogReadNext => 'తర్వాత చదవండి';

  @override
  String get gamesIntro => 'ఉచిత బ్రెయిన్, పదాలు, మెమరీ, క్విజ్ గేమ్స్. మీరు పైకి వెళ్లే కొద్దీ లెవెల్స్ కష్టమవుతాయి.';

  @override
  String get gamesAll => 'అన్ని గేమ్స్';

  @override
  String get gamesTitle => 'గేమ్స్';

  @override
  String get gamesEmptyTitle => 'ఇక్కడ ఇంకా గేమ్స్ లేవు';

  @override
  String get gamesEmptyBody => 'వేరే కేటగిరీ ప్రయత్నించండి.';

  @override
  String get gamesCoins => 'కాయిన్‌లు';

  @override
  String get gamesDayStreak => 'రోజుల స్ట్రీక్';

  @override
  String get gamesPlayToday => 'కొనసాగించడానికి ఈరోజు ఆడండి';

  @override
  String get gamesBestStreak => 'ఉత్తమ స్ట్రీక్';

  @override
  String get gamesPlays => 'ఆడిన సార్లు';

  @override
  String get gamesGuestPitch => 'స్ట్రీక్ కొనసాగించడానికి, కాయిన్‌లు సంపాదించడానికి, లీడర్‌బోర్డ్‌లలో చేరడానికి లాగిన్ చేయండి.';

  @override
  String gamesDaily(String date) {
    return 'డైలీ ఛాలెంజ్ · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count సార్లు ఆడారు';
  }

  @override
  String gamesBest(String score) {
    return 'ఉత్తమం $score';
  }

  @override
  String get gamesGame => 'గేమ్';

  @override
  String get gamesSeeAll => 'అన్ని గేమ్స్ చూడండి';

  @override
  String gamesYourBest(String score) {
    return 'మీ ఉత్తమం $score';
  }

  @override
  String get gamesNotAvailable => 'ఈ గేమ్ అందుబాటులో లేదు';

  @override
  String get gamesTryAnother => 'ప్రస్తుతానికి వేరే గేమ్ ప్రయత్నించండి.';

  @override
  String get gamesPlay => 'ఆడండి';

  @override
  String get gamesOpensInTab => 'యాప్‌లోనే బ్రౌజర్ ట్యాబ్‌లో తెరుచుకుంటుంది.';

  @override
  String get toolsCouldNotOpenPage => 'ఈ పేజీని తెరవలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String get toolsTool => 'టూల్';

  @override
  String get toolsSeeAll => 'అన్ని టూల్స్ చూడండి';

  @override
  String get toolsNotAvailable => 'ఈ టూల్ అందుబాటులో లేదు';

  @override
  String get toolsNotAvailableBody => 'ఇది అప్‌డేట్ అవుతోంది. ప్రస్తుతానికి వేరే టూల్ ప్రయత్నించండి.';

  @override
  String get toolsOpen => 'టూల్ తెరవండి';

  @override
  String get toolsAllChip => 'అన్నీ';

  @override
  String get toolsIntro => 'కాలిక్యులేటర్లు, కన్వర్టర్లు, టెక్స్ట్, ఇమేజ్, డెవలపర్ టూల్స్. సైన్ అప్ అవసరం లేదు.';

  @override
  String get toolsSearchHint => 'టూల్స్ వెతకండి, ఉదా. EMI లేదా GST';

  @override
  String get toolsMostUsed => 'ఎక్కువగా వాడేవి';

  @override
  String toolsResultsFor(String term) {
    return '“$term” కోసం ఫలితాలు';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” కోసం ఫలితాలు · $count';
  }

  @override
  String get toolsAll => 'అన్ని టూల్స్';

  @override
  String toolsAllCount(int count) {
    return 'అన్ని టూల్స్ · $count';
  }

  @override
  String get toolsTitle => 'ఉచిత టూల్స్';

  @override
  String get toolsEmptyTitle => 'ఇక్కడ టూల్స్ లేవు';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" కోసం ఇంకా టూల్ లేదు. వేరే పదం ప్రయత్నించండి, లేదా ఒక కేటగిరీ చూడండి.';
  }

  @override
  String get toolsEmptyBody => 'బదులుగా ఒక కేటగిరీ చూడండి.';

  @override
  String toolsUseCount(String count) {
    return '$count సార్లు వాడారు';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url తెరవలేకపోయాం';
  }

  @override
  String get infoOfficialSource => 'అధికారిక మూలం';

  @override
  String infoGovNotice(String site) {
    return '$site ఒక ప్రైవేట్ ప్లాట్‌ఫామ్, ఏ ప్రభుత్వ సంస్థకూ ప్రాతినిధ్యం వహించదు. ఈ సమాచారం సాధారణ మార్గదర్శనం కోసం మాత్రమే; తాజా నియమాల కోసం అధికారిక మూలాన్ని చూడండి.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'అధికారిక మూలం: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'డిస్‌క్లెయిమర్, అన్ని అధికారిక మూలాలు';

  @override
  String get homeSearch => 'వెతకండి';

  @override
  String get homeNotifications => 'నోటిఫికేషన్లు';

  @override
  String homeNotificationsUnread(int count) {
    return 'నోటిఫికేషన్లు, $count చదవనివి';
  }

  @override
  String get homeGuestTitle => 'మీ దగ్గర్లో జాబ్‌లు, ఇళ్లు, డీల్స్';

  @override
  String homeGoodMorning(String name) {
    return 'శుభోదయం, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'నమస్కారం, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'శుభ సాయంత్రం, $name';
  }

  @override
  String get homeWhatsNew => 'ఈరోజు కొత్తవి ఇవిగో.';

  @override
  String homeWhatsNewIn(String city) {
    return 'ఈరోజు $cityలో మీ కోసం కొత్తవి ఇవిగో.';
  }

  @override
  String get homeLatestJobs => 'తాజా జాబ్‌లు';

  @override
  String homeJobsIn(String city) {
    return '$cityలో జాబ్‌లు';
  }

  @override
  String get homeAllJobs => 'అన్ని జాబ్‌లు';

  @override
  String get homeFreshAds => 'తాజా యాడ్‌లు';

  @override
  String get homeFreshAdsNear => 'మీ దగ్గర్లో తాజా యాడ్‌లు';

  @override
  String get homeSeeAll => 'అన్నీ చూడండి';

  @override
  String get homePickCity => 'నగరం ఎంచుకోండి';

  @override
  String get homeOneAccount => 'ఒకే ఉచిత ఖాతా';

  @override
  String get homeOneAccountBody => 'జాబ్‌లకు అప్లై చేయండి, యాడ్‌లు సేవ్ చేయండి, అమ్మకందారులతో చాట్ చేయండి.';

  @override
  String get homeNothingYet => 'ఇక్కడ ఇంకా ఏమీ లేదు';

  @override
  String get homeHeroLine1 => 'పని కూడా.';

  @override
  String get homeHeroLine2 => 'సామాను కూడా.';

  @override
  String get homeHeroLine3 => 'అన్నీ దగ్గర్లోనే.';

  @override
  String get homeHeroSub => 'మీ దగ్గర్లో జాబ్‌లు, రోజువారీ పని, మంచి డీల్స్.';

  @override
  String get homeSearchHint => 'ఇళ్లు, జాబ్‌లు, కార్లు, ఫోన్లు వెతకండి…';

  @override
  String get homeExplore => 'కేటగిరీల వారీగా చూడండి';

  @override
  String get homeLocalWork => 'నేటి పని: రోజువారీ పని';

  @override
  String get homeAllLocalWork => 'అన్ని లోకల్ పనులు';

  @override
  String get homeTrustTitle => 'భారతదేశపు నమ్మకమైన లోకల్ మార్కెట్‌ప్లేస్';

  @override
  String get homeTrust1Title => 'ధృవీకరించిన వ్యక్తులు';

  @override
  String get homeTrust1 => 'చెక్ చేసిన ఫోన్ నంబర్లు, కంపెనీలు ప్రతి పోస్ట్‌పై గుర్తించబడతాయి.';

  @override
  String get homeTrust2Title => 'నంబర్ షేర్ చేయకుండానే చాట్ చేయండి';

  @override
  String get homeTrust2 => 'ముందుగా QuikJobలోనే మాట్లాడండి; మీకు కావాలనుకున్నప్పుడే నంబర్ షేర్ చేయండి.';

  @override
  String get homeTrust3Title => 'పోస్ట్ చేయడం ఎప్పుడూ ఉచితం';

  @override
  String get homeTrust3 => 'జాబ్‌లు, రోజువారీ పని, యాడ్‌లు, ఒక్క నిమిషంలో ఉచితంగా పోస్ట్ చేయండి.';

  @override
  String get tfTitle => 'టూ-స్టెప్ వెరిఫికేషన్';

  @override
  String get tfAppBody => 'మీ ఆథెంటికేటర్ యాప్ తెరిచి, ఈ ఖాతా కోసం చూపించే 6 అంకెల కోడ్ నమోదు చేయండి.';

  @override
  String get tfBackupBody => 'దీన్ని ఆన్ చేసినప్పుడు మీరు సేవ్ చేసిన బ్యాకప్ కోడ్‌లలో ఒకటి నమోదు చేయండి. ఒక్కో కోడ్ ఒకసారి మాత్రమే పనిచేస్తుంది.';

  @override
  String get tfAppLabel => 'యాప్ నుండి కోడ్';

  @override
  String get tfBackupLabel => 'బ్యాకప్ కోడ్';

  @override
  String get tfUseBackup => 'ఫోన్ పోయిందా? బ్యాకప్ కోడ్ వాడండి';

  @override
  String get tfUseApp => 'బదులుగా ఆథెంటికేటర్ యాప్ వాడండి';

  @override
  String get tfExpiredTitle => 'మళ్లీ సైన్ ఇన్ చేయండి';

  @override
  String get tfExpiredBody =>
      'ఈ సైన్ ఇన్‌కు చాలా సమయం పట్టింది లేదా చాలా తప్పు కోడ్‌లు వచ్చాయి. మళ్లీ ప్రయత్నించడానికి మీ వివరాలు మళ్లీ నమోదు చేయండి.';

  @override
  String get tfBackToLogin => 'లాగిన్‌కు తిరిగి వెళ్లండి';

  @override
  String get valSecondFactor => 'మీ ఆథెంటికేటర్ యాప్ నుండి 6 అంకెల కోడ్, లేదా బ్యాకప్ కోడ్ నమోదు చేయండి.';

  @override
  String get valTotp => 'యాప్ నుండి 6 అంకెల కోడ్ నమోదు చేయండి.';

  @override
  String get tfPitch => 'ప్రతి లాగిన్‌కు మీ ఫోన్ నుండి ఒక కోడ్, కాబట్టి కేవలం పాస్‌వర్డ్‌తో ఎవరూ లోపలికి రాలేరు.';

  @override
  String get tfOnTitle => 'టూ-స్టెప్ వెరిఫికేషన్ ఆన్‌లో ఉంది';

  @override
  String get tfOffTitle => 'టూ-స్టెప్ వెరిఫికేషన్ ఆఫ్‌లో ఉంది';

  @override
  String get tfOffBody => 'ఉచిత ఆథెంటికేటర్ యాప్‌తో దీన్ని ఆన్ చేయండి. ఎవరికైనా మీ పాస్‌వర్డ్ తెలిసినా, మీ ఫోన్ లేకుండా లాగిన్ చేయలేరు.';

  @override
  String get tfUnavailable => 'టూ-స్టెప్ వెరిఫికేషన్ ప్రస్తుతం అందుబాటులో లేదు. దయచేసి తర్వాత మళ్లీ చూడండి.';

  @override
  String get tfTurnOn => 'ఆన్ చేయండి';

  @override
  String get tfTurnOff => 'ఆఫ్ చేయండి';

  @override
  String get tfTurnedOff => 'టూ-స్టెప్ వెరిఫికేషన్ ఆఫ్ అయింది.';

  @override
  String get tfAppRow => 'ఆథెంటికేటర్ యాప్';

  @override
  String tfOnSince(String when) {
    return '$when ఆన్ చేశారు. ప్రతి లాగిన్‌కు దాని కోడ్ అడుగుతుంది.';
  }

  @override
  String get tfBackupRow => 'బ్యాకప్ కోడ్‌లు';

  @override
  String tfCodesLeft(int n) {
    return '$n వాడని కోడ్‌లు మిగిలి ఉన్నాయి.';
  }

  @override
  String get tfNoneLeft => 'ఏవీ మిగలలేదు. ఇప్పుడే కొత్తవి పొందండి.';

  @override
  String get tfNewCodes => 'కొత్త బ్యాకప్ కోడ్‌లు';

  @override
  String get tfOffWarning => 'మీ ఖాతా కేవలం మీ పాస్‌వర్డ్ లేదా లాగిన్ కోడ్‌తో మాత్రమే రక్షించబడుతుంది.';

  @override
  String get tfSetupTitle => 'మీ ఆథెంటికేటర్ యాప్ సెట్ చేయండి';

  @override
  String get tfStep1 => 'ఆథెంటికేటర్ యాప్ ఇన్‌స్టాల్ చేయండి';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator లేదా Authy, Play Store, App Storeలో ఉచితం.';

  @override
  String tfStep2(String site) {
    return 'యాప్‌లో $site జోడించండి';
  }

  @override
  String get tfStep2Body => 'యాప్ తెరవడానికి బటన్ నొక్కండి. తెరుచుకోకపోతే, కీని కాపీ చేసి యాప్‌లో మీరే జోడించండి.';

  @override
  String get tfOpenApp => 'ఆథెంటికేటర్ యాప్‌లో తెరవండి';

  @override
  String get tfNoApp => 'ఆథెంటికేటర్ యాప్ కనబడలేదు. Play Store నుండి ఒకటి ఇన్‌స్టాల్ చేసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get tfKeyLabel => 'కీ';

  @override
  String get tfCopyKey => 'కీ కాపీ చేయండి';

  @override
  String get tfKeyCopied => 'కీ కాపీ అయింది';

  @override
  String get tfStep3 => 'యాప్ చూపించే 6 అంకెల కోడ్ నమోదు చేయండి';

  @override
  String get tfSaveTitle => 'మీ బ్యాకప్ కోడ్‌లు సేవ్ చేయండి';

  @override
  String get tfSaveBody =>
      'మీ ఫోన్ పోతే, ఈ కోడ్‌లలో ఒక్కొక్కటి ఒకసారి లాగిన్ చేయడానికి పనిచేస్తుంది. పాస్‌వర్డ్ మేనేజర్ లేదా ప్రింట్ కాపీ వంటి సురక్షితమైన చోట ఉంచండి. వీటిని మళ్లీ చూపించము.';

  @override
  String get tfCopyAll => 'అన్నీ కాపీ చేయండి';

  @override
  String get tfCodesCopied => 'బ్యాకప్ కోడ్‌లు కాపీ అయ్యాయి';

  @override
  String get tfSaved => 'నేను సేవ్ చేశాను';

  @override
  String get tfConfirmOffTitle => 'టూ-స్టెప్ వెరిఫికేషన్ ఆఫ్ చేయండి';

  @override
  String get tfConfirmOffBody => 'ఇది మీరేనని నిర్ధారించడానికి, మీ ఆథెంటికేటర్ యాప్ నుండి కోడ్ లేదా బ్యాకప్ కోడ్ నమోదు చేయండి.';

  @override
  String get tfConfirmNewTitle => 'కొత్త బ్యాకప్ కోడ్‌లు పొందండి';

  @override
  String get tfConfirmNewBody => 'మీ పాత బ్యాకప్ కోడ్‌లు ఇక పనిచేయవు. మీ ఆథెంటికేటర్ యాప్ నుండి కోడ్ లేదా మీ బ్యాకప్ కోడ్‌లలో ఒకటి నమోదు చేయండి.';

  @override
  String get tfConfirmLabel => 'యాప్ కోడ్ లేదా బ్యాకప్ కోడ్';

  @override
  String pnTitle(int percent) {
    return 'మీ ప్రొఫైల్ $percent% పూర్తయింది';
  }

  @override
  String pnNext(String step) {
    return 'తర్వాత: $step';
  }

  @override
  String get pnNotNow => 'ఇప్పుడు కాదు';

  @override
  String get pnFinish => 'మీ ప్రొఫైల్ పూర్తి చేయండి';

  @override
  String get pnPhone => 'మీ మొబైల్ నంబర్ ధృవీకరించండి';

  @override
  String get pnPhoneHint => 'కొనుగోలుదారులు, యజమానులు ధృవీకరించిన నంబర్‌ను నమ్ముతారు.';

  @override
  String get pnPhoto => 'ప్రొఫైల్ ఫోటో జోడించండి';

  @override
  String get pnPhotoHint => 'ముఖం కనిపిస్తే చాట్‌లు మరింత సురక్షితంగా అనిపిస్తాయి.';

  @override
  String get pnCity => 'మీ నగరం ఎంచుకోండి';

  @override
  String get pnCityHint => 'మీ దగ్గర్లోని జాబ్‌లు, యాడ్‌లు ముందుగా చూపిస్తాం.';

  @override
  String get pnHeadline => 'హెడ్‌లైన్ జోడించండి';

  @override
  String get pnHeadlineHint => 'ఒక్క లైన్, ఉదా. \"డ్రైవర్, 5 ఏళ్లు\".';

  @override
  String get pnAbout => 'మీ గురించి కొన్ని మాటలు రాయండి';

  @override
  String get pnAboutHint => 'మీ పని, నైపుణ్యాలు లేదా మీరు అమ్మేవి.';

  @override
  String get pnEmail => 'మీ ఇమెయిల్ ధృవీకరించండి';

  @override
  String get pnEmailHint => 'అప్‌డేట్‌ల కోసం, మీ ఖాతాలోకి తిరిగి రావడానికి.';

  @override
  String get pnPassword => 'పాస్‌వర్డ్ సెట్ చేయండి';

  @override
  String get pnPasswordHint => 'కోడ్ కోసం ఎదురుచూడకుండా లాగిన్ చేయండి.';

  @override
  String get accTabShop => 'ఖర్చు చేయండి';

  @override
  String get shopTitle => 'మీ కాయిన్‌లు ఖర్చు చేయండి';

  @override
  String get shopIntro => 'కాయిన్‌లతో యాప్‌లో కొన్ని రోజుల పాటు అదనపు సౌకర్యాలు పొందవచ్చు. వాటికి డబ్బు విలువ లేదు.';

  @override
  String shopBalance(String coins) {
    return 'మీ దగ్గర $coins కాయిన్‌లు ఉన్నాయి';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days రోజులు', one: '$days రోజు', zero: '$days రోజులు');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price కాయిన్‌లు';
  }

  @override
  String shopUse(String price) {
    return '$price కాయిన్‌లు వాడండి';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: 'ఇంకా $coins కాయిన్‌లు కావాలి',
      one: 'ఇంకా $coins కాయిన్ కావాలి',
      zero: 'ఇంకా $coins కాయిన్‌లు కావాలి',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'ప్రస్తుతం షాప్‌లో ఏమీ లేదు';

  @override
  String get shopEmptyBody => 'త్వరలో మళ్లీ చూడండి.';

  @override
  String get shopOnNow => 'ఇప్పుడు ఆన్‌లో ఉంది';

  @override
  String shopAdFreeUntil(String date) {
    return '$date వరకు యాడ్‌లు ఉండవు';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'బూస్ట్ అయింది: $title, $date వరకు';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price కాయిన్‌లు ఖర్చు చేయాలా?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$days పాటు $name.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'యాడ్: $title';
  }

  @override
  String get shopConfirmNote => 'ఖర్చు చేసిన కాయిన్‌లు తిరిగి రావు.';

  @override
  String get shopSpend => 'కాయిన్‌లు ఖర్చు చేయండి';

  @override
  String shopDoneBoost(String date) {
    return 'మీ యాడ్ $date వరకు బూస్ట్ అయింది.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date వరకు యాడ్‌లు ఉండవు.';
  }

  @override
  String get shopPickAd => 'బూస్ట్ చేయాల్సిన యాడ్ ఎంచుకోండి';

  @override
  String get shopNoLiveAds => 'లైవ్ యాడ్‌లు లేవు';

  @override
  String get shopNoLiveAdsBody => 'లైవ్ యాడ్‌ను మాత్రమే బూస్ట్ చేయగలరు. ముందుగా ఒకటి పోస్ట్ చేయండి.';

  @override
  String shopBoosting(String title) {
    return 'బూస్ట్ చేస్తున్నది: $title';
  }

  @override
  String get shopPickAnother => 'వేరేది ఎంచుకోండి';

  @override
  String get adsBoost => 'బూస్ట్';

  @override
  String adsBoostedUntil(String date) {
    return '$date వరకు బూస్ట్ అయింది';
  }

  @override
  String get adsFeatured => 'ఫీచర్డ్';

  @override
  String accSpentAgo(String ago) {
    return 'షాప్‌లో ఖర్చు చేశారు · $ago';
  }

  @override
  String get alertsJobTitle => 'జాబ్ అలర్ట్‌లు';

  @override
  String get alertsAdTitle => 'సేవ్ చేసిన సెర్చ్‌లు';

  @override
  String get alertsCreate => 'అలర్ట్ సృష్టించండి';

  @override
  String get alertsSaveSearch => 'సెర్చ్ సేవ్ చేయండి';

  @override
  String get alertsCreateJobTitle => 'జాబ్ అలర్ట్ సృష్టించండి';

  @override
  String get alertsSaveSearchTitle => 'ఈ సెర్చ్‌ను సేవ్ చేయండి';

  @override
  String get alertsJobHint => 'ఈ ఫిల్టర్లకు సరిపోయే కొత్త జాబ్‌లు వచ్చినప్పుడు మీకు తెలియజేస్తాం.';

  @override
  String get alertsAdHint => 'ఈ సెర్చ్‌కు సరిపోయే కొత్త యాడ్‌లు వచ్చినప్పుడు మీకు తెలియజేస్తాం.';

  @override
  String get alertsNameLabel => 'పేరు';

  @override
  String get alertsNameField => 'ఒక పేరు';

  @override
  String get alertsHowOftenLabel => 'ఎంత తరచుగా';

  @override
  String get alertsJobCreated => 'జాబ్ అలర్ట్ సృష్టించబడింది';

  @override
  String get alertsSearchSaved => 'సెర్చ్ సేవ్ అయింది';

  @override
  String get alertsAllJobs => 'అన్ని జాబ్‌లు';

  @override
  String get alertsAllAds => 'అన్ని యాడ్‌లు';

  @override
  String get alertsForSeekers => 'జాబ్ అలర్ట్‌లు జాబ్ వెతికేవారి కోసం';

  @override
  String get alertsForSeekersBody => 'మీరు బిజినెస్ ఖాతాతో సైన్ ఇన్ అయ్యారు. జాబ్ అలర్ట్‌లు పొందడానికి జాబ్ సీకర్ ఖాతాతో లాగిన్ చేయండి.';

  @override
  String get alertsJobEmpty => 'ఇంకా జాబ్ అలర్ట్‌లు లేవు';

  @override
  String get alertsJobEmptyBody => 'జాబ్‌ల కోసం వెతికి, “అలర్ట్ సృష్టించండి” నొక్కండి. కొత్త జాబ్‌లు సరిపోయినప్పుడు మీకు తెలియజేస్తాం.';

  @override
  String get alertsAdEmpty => 'సేవ్ చేసిన సెర్చ్‌లు లేవు';

  @override
  String get alertsAdEmptyBody => 'యాడ్‌ల కోసం వెతికి, “సెర్చ్ సేవ్ చేయండి” నొక్కండి. కొత్తది ఏదైనా సరిపోయినప్పుడు మీకు తెలియజేస్తాం.';

  @override
  String get alertsSearchAds => 'యాడ్‌లు వెతకండి';

  @override
  String alertsLastSent(String date) {
    return 'చివరి అలర్ట్ $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date సేవ్ చేశారు';
  }

  @override
  String alertsOnFor(String name) {
    return '$name కోసం అలర్ట్‌లు';
  }

  @override
  String alertsDelete(String name) {
    return '$name తొలగించండి';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” తొలగించాలా?';
  }

  @override
  String get alertsDeleteBody => 'దీని కోసం మీకు ఇక అలర్ట్‌లు రావు.';

  @override
  String get alertsDeleted => 'తొలగించబడింది';

  @override
  String get alertsJobMatches => 'సరిపోయే జాబ్‌లు';

  @override
  String get alertsAdMatches => 'సరిపోయే యాడ్‌లు';

  @override
  String get alertsNoMatches => 'ప్రస్తుతం ఏదీ సరిపోలడం లేదు';

  @override
  String get alertsNoMatchesBody => 'కొత్తది ఏదైనా వచ్చినప్పుడు మీకు తెలియజేస్తాం.';

  @override
  String get jobsNeverPay => 'జాబ్ కోసం ఎప్పుడూ డబ్బు చెల్లించవద్దు. నిజమైన యజమానులు ఫీజు, డిపాజిట్ లేదా యూనిఫామ్ చార్జీలు అడగరు.';

  @override
  String get gamesEarnTitle => 'ఆడండి, కాయిన్‌లు సంపాదించండి';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'మీరు పూర్తి చేసే ప్రతి గేమ్‌కు +$coins కాయిన్‌లు (రోజుకు గరిష్ఠంగా $cap గేమ్స్)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'కొత్త లెవెల్ లేదా డైలీ ఛాలెంజ్‌కు +$coins కాయిన్‌లు';
  }

  @override
  String get gamesEarnBadge => 'బ్యాడ్జ్ గెలిచినప్పుడు అదనపు కాయిన్‌లు';

  @override
  String get gamesEarnSpend => 'కాయిన్‌లు డబ్బు కాదు. యాడ్‌లు లేని సమయం కోసం, మీ యాడ్‌లను బూస్ట్ చేయడానికి యాప్‌లో వాడండి.';

  @override
  String get gamesEarnShop => 'కాయిన్‌లతో ఏమి పొందవచ్చు';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins కాయిన్‌లు';
  }

  @override
  String get toolsBreakTitle => 'కొంచెం బ్రేక్ తీసుకోండి: ఒక గేమ్ ఆడండి';

  @override
  String get toolsBreakTitleEarn => 'కొంచెం బ్రేక్ తీసుకోండి: గేమ్ ఆడి కాయిన్‌లు సంపాదించండి';

  @override
  String get toolsBreakBody => 'త్వరగా ఆడే పదాలు, మెమరీ, బ్రెయిన్ గేమ్స్.';

  @override
  String get bannerAdLabel => 'ప్రకటన';

  @override
  String get accountVerification => 'ధృవీకరణ';

  @override
  String get accountReviews => 'రివ్యూలు';

  @override
  String get accountFeedback => 'అభిప్రాయం పంపండి';

  @override
  String get verifyIntro => 'మా బృందం మీ పత్రాన్ని పరిశీలించి, ధృవీకరించిన గుర్తును జోడిస్తుంది.';

  @override
  String get verifyNoneTitle => 'మీ ఖాతాకు ఇంకా ధృవీకరణ ఏదీ లేదు';

  @override
  String get verifyNoneText => 'ముందుగా ఒక ప్రకటన లేదా లోకల్ జాబ్ పోస్ట్ చేయండి. తర్వాత ఇక్కడ గుర్తింపు ధృవీకరణ అడగవచ్చు.';

  @override
  String get verifyCompanyFirst => 'ముందుగా మీ కంపెనీని సృష్టించండి. తర్వాత దాని పత్రాలు ఇక్కడ పంపవచ్చు.';

  @override
  String get verifyCreateCompany => 'కంపెనీని సృష్టించండి';

  @override
  String get verifyIdentityHint => 'మీ ప్రకటనలు, లోకల్ జాబ్‌లలో మీ పేరు పక్కన గుర్తు కనిపిస్తుంది.';

  @override
  String verifyCompanyHint(String name) {
    return '$name కోసం ధృవీకరించిన గుర్తు కనిపిస్తుంది.';
  }

  @override
  String get verifySend => 'పత్రాలు పంపండి';

  @override
  String get verifyAgain => 'మళ్లీ పంపండి';

  @override
  String get verifyWithdraw => 'వెనక్కి తీసుకోండి';

  @override
  String get verifyWithdrawQ => 'ఈ అభ్యర్థనను వెనక్కి తీసుకోవాలా?';

  @override
  String get verifyWithdrawText => 'మీ పత్రాలు ఇప్పుడే తొలగించబడతాయి. తర్వాత మళ్లీ పంపవచ్చు.';

  @override
  String verifyNumberEnd(String end) {
    return 'నంబర్ చివర $end';
  }

  @override
  String get verifyDocType => 'ఏ పత్రం?';

  @override
  String get verifyNumber => 'పత్రంపై ఉన్న నంబర్';

  @override
  String get verifyFiles => 'పత్రం ఫోటో లేదా PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, ఒక్కొక్కటి $mb MB వరకు';
  }

  @override
  String get verifyAdd => 'ఫైల్ జోడించండి';

  @override
  String get verifyUploading => 'అప్‌లోడ్ అవుతోంది';

  @override
  String verifyRemove(String name) {
    return '$name తీసివేయండి';
  }

  @override
  String get verifyNoAadhaar => 'మీ ఆధార్ కార్డు పంపవద్దు. మేము దాన్ని స్వీకరించము.';

  @override
  String get verifyPrivate => 'మీ పత్రాలను మా పరిశీలన బృందం మాత్రమే, ఈ పరిశీలన కోసం మాత్రమే తెరవగలదు, ప్రతిసారీ తెరవడం నమోదవుతుంది.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'మా సమాధానం తర్వాత $n రోజులకు వాటిని తొలగించి, నంబర్ చివరి అక్షరాలు మాత్రమే ఉంచుతాము.',
      one: 'మా సమాధానం తర్వాత $n రోజుకు వాటిని తొలగించి, నంబర్ చివరి అక్షరాలు మాత్రమే ఉంచుతాము.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'నా వివరాలు పరిశీలించడానికి $site ఈ పత్రాలను ఉపయోగించడానికి నేను అంగీకరిస్తున్నాను.';
  }

  @override
  String get verifySubmit => 'పరిశీలనకు పంపండి';

  @override
  String get verifySent => 'పంపబడింది. మా సమాధానం మీ నోటిఫికేషన్‌లలో వస్తుంది.';

  @override
  String get verifyBadge => 'గుర్తింపు ధృవీకరించబడింది';

  @override
  String reviewScore(int n) {
    return '5లో $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n రివ్యూలు', one: '$n రివ్యూ');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'మరిన్ని రివ్యూలు వచ్చాక సగటు కనిపిస్తుంది.';

  @override
  String get reviewNone => 'ఇంకా రివ్యూలు లేవు';

  @override
  String get reviewWrite => 'రివ్యూ రాయండి';

  @override
  String get reviewEdit => 'మీ రివ్యూను మార్చండి';

  @override
  String get reviewDelete => 'రివ్యూను తొలగించండి';

  @override
  String get reviewDeleteQ => 'ఈ రివ్యూను తొలగించాలా?';

  @override
  String get reviewDeleteText => 'ప్రజలు చదివే పేజీ నుండి కూడా ఇది తొలగిపోతుంది.';

  @override
  String get reviewStars => 'మీ రేటింగ్';

  @override
  String get reviewHeading => 'శీర్షిక';

  @override
  String get reviewText => 'మీ రివ్యూ';

  @override
  String get reviewHintCompany => 'అక్కడ దరఖాస్తు చేయడం లేదా పని చేయడం ఎలా ఉంది? పేర్లు, ఫోన్ నంబర్లు రాయకండి.';

  @override
  String get reviewHintSeller => 'వస్తువు చెప్పినట్లే ఉందా, ఒప్పందం న్యాయంగా ఉందా? ఫోన్ నంబర్లు రాయకండి.';

  @override
  String get reviewRelation => 'ఈ కంపెనీ మీకు ఎలా తెలుసు?';

  @override
  String get reviewSend => 'రివ్యూ పంపండి';

  @override
  String get reviewSentCheck => 'ధన్యవాదాలు. చూపించే ముందు మా బృందం దీన్ని చదువుతుంది.';

  @override
  String get reviewSentLive => 'ధన్యవాదాలు. మీ రివ్యూ ఇప్పుడు కనిపిస్తోంది.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'మీరు దీన్ని $n రోజుల వరకు మార్చవచ్చు.',
      one: 'మీరు దీన్ని $n రోజు వరకు మార్చవచ్చు.',
    );
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'మీ పేరు చూపించము.';

  @override
  String get reviewShortName => 'మీ మొదటి పేరు, ఒక అక్షరం మాత్రమే కనిపిస్తాయి.';

  @override
  String get reviewAnswerCompany => 'కంపెనీ సమాధానం';

  @override
  String get reviewAnswerSeller => 'విక్రేత సమాధానం';

  @override
  String get reviewAnswer => 'సమాధానం ఇవ్వండి';

  @override
  String get reviewYourAnswer => 'మీ సమాధానం';

  @override
  String get reviewAnswerHint => 'మీరు ఒకసారి సమాధానం ఇవ్వవచ్చు. చూపించే ముందు మా బృందం చదువుతుంది.';

  @override
  String get reviewReport => 'ఫిర్యాదు చేయండి';

  @override
  String get reviewReportTitle => 'ఈ రివ్యూలో సమస్య ఏమిటి?';

  @override
  String get reviewNote => 'మరింత చెప్పండి';

  @override
  String get reviewReported => 'ధన్యవాదాలు. మా బృందం దీన్ని చూస్తుంది.';

  @override
  String get reviewWhoCompany => 'ఈ కంపెనీకి దరఖాస్తు చేసినవారు రివ్యూ రాయవచ్చు.';

  @override
  String get reviewWhoSeller => 'విక్రేత నిర్ధారించిన కొనుగోలుదారులు రివ్యూ రాయవచ్చు.';

  @override
  String get reviewIntro => 'మీరు రాసిన రివ్యూలు, మీ గురించి లేదా మీ కంపెనీ గురించిన రివ్యూలు.';

  @override
  String get reviewToWrite => 'ఒప్పందం ఎలా జరిగింది?';

  @override
  String reviewBought(String title) {
    return 'మీరు $title కొన్నారు';
  }

  @override
  String get reviewWritten => 'మీరు రాసిన రివ్యూలు';

  @override
  String get reviewReceived => 'మీ గురించిన రివ్యూలు';

  @override
  String get reviewWrittenNone => 'కంపెనీ ఉద్యోగానికి దరఖాస్తు చేశాక ఆ కంపెనీకి, ఒప్పందం తర్వాత విక్రేతకు రివ్యూ రాయవచ్చు.';

  @override
  String get reviewReceivedNone => 'మీ గురించి లేదా మీ కంపెనీ గురించి ఆమోదించిన రివ్యూలు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get reviewMore => 'మరిన్ని రివ్యూలు';

  @override
  String get feedbackIntro => 'ఏది బాగుంది, ఏది బాగాలేదో చెప్పండి. దీన్ని మా బృందం మాత్రమే చదువుతుంది.';

  @override
  String feedbackStars(String site) {
    return '$site మీకు ఎలా అనిపిస్తుంది?';
  }

  @override
  String get feedbackText => 'మీ మాటలు';

  @override
  String get feedbackThanks => 'ధన్యవాదాలు. మా బృందం ప్రతి సందేశాన్ని చదువుతుంది.';

  @override
  String get soldWho => 'దీన్ని ఎవరు కొన్నారు? వారు ఆ తర్వాత రివ్యూ రాయవచ్చు.';

  @override
  String get soldSkip => 'నేను చెప్పదలచుకోలేదు';

  @override
  String get valAadhaar => 'ఇది ఆధార్ నంబర్‌లా ఉంది. మేము ఆధార్ స్వీకరించము. మరో పత్రం ఇవ్వండి.';

  @override
  String get valDocNumber => 'పత్రంపై ఉన్నట్లే నంబర్ రాయండి.';

  @override
  String get valDocType => 'మీరు పంపే పత్రాన్ని ఎంచుకోండి.';

  @override
  String get valDocFiles => 'పత్రం ఫోటో లేదా PDF జోడించండి.';

  @override
  String get valDocConsent => 'ముందుగా పరిశీలనకు అంగీకరించండి.';

  @override
  String get valStars => '1 నుండి 5 నక్షత్రాలు ఎంచుకోండి.';

  @override
  String get valRelation => 'ఈ కంపెనీ మీకు ఎలా తెలుసో ఎంచుకోండి.';

  @override
  String get valReviewReason => 'కారణం ఎంచుకోండి.';

  @override
  String get valReviewWrong => 'సమస్య ఏమిటో చెప్పండి.';

  @override
  String valTooShort(int n) {
    return 'కనీసం $n అక్షరాలు రాయండి.';
  }

  @override
  String get accountLimits => 'ఖాతాపై పరిమితులు';

  @override
  String get limitsIntro => 'మా టీమ్ మీ ఖాతాలో ఏమి ఆపిందో, ఎందుకో, ఎప్పటివరకో.';

  @override
  String get limitsNone => 'పరిమితులు లేవు';

  @override
  String get limitsNoneText => 'మీరు ఎప్పటిలాగే పోస్ట్, మెసేజ్, దరఖాస్తు చేయవచ్చు.';

  @override
  String get limitsPaused => 'ఆపబడింది';

  @override
  String limitsUntil(String date) {
    return '$date వరకు';
  }

  @override
  String get limitsUntilLifted => 'మా టీమ్ తీసేసే వరకు';

  @override
  String limitsEndedOn(String date) {
    return '$dateన ముగిసింది';
  }

  @override
  String get limitsWhy => 'కారణం';

  @override
  String get limitsTeam => 'మా టీమ్ నుండి';

  @override
  String get limitsAppealTitle => 'అప్పీల్ చేయండి';

  @override
  String get limitsAppealHint => 'ప్రతి పరిమితిపై ఒక్కసారి అప్పీల్ చేయవచ్చు. ఏమి జరిగిందో మీ మాటల్లో చెప్పండి.';

  @override
  String get limitsAppealLabel => 'మీ అప్పీల్';

  @override
  String get limitsSend => 'అప్పీల్ పంపండి';

  @override
  String get limitsSent => 'అప్పీల్ పంపబడింది. మా టీమ్ చదివి ఇక్కడే జవాబు ఇస్తుంది.';

  @override
  String get limitsAnswer => 'మా జవాబు';

  @override
  String get limitsBanner => 'మీ ఖాతాలో కొన్ని ఆపబడ్డాయి.';

  @override
  String get limitsBannerLink => 'కారణం చూసి అప్పీల్ చేయండి';

  @override
  String get coursesTitle => 'ఈ నైపుణ్యాలు నేర్చుకోండి';

  @override
  String get coursesAll => 'అన్ని కోర్సులు';

  @override
  String get coursesOpen => 'కోర్సు చూడండి';

  @override
  String get coursesFree => 'ఉచితం';

  @override
  String get coursesPaidLink => 'పెయిడ్ లింక్: మీరు చేరితే మాకు ఆదాయం రావచ్చు';

  @override
  String gateMore(String count) {
    return 'మరో $count';
  }

  @override
  String get festivalSee => 'వివరాలు చూడండి';

  @override
  String festivalCoins(String times) {
    return 'ఇప్పుడు చెక్-ఇన్‌లకు, గేమ్‌లకు $times రెట్లు కాయిన్‌లు వస్తాయి.';
  }

  @override
  String moveTitle(String city) {
    return '$cityకు వెళ్తున్నారా?';
  }

  @override
  String get moveBody => 'అక్కడ స్థిరపడటానికి ఉపయోగపడే లైవ్ యాడ్‌లు.';

  @override
  String get moveRooms => 'గదులు, ఇళ్లు';

  @override
  String get moveBikes => 'బైక్‌లు';

  @override
  String get moveFurniture => 'ఫర్నిచర్';

  @override
  String get ljWorkAgree => 'ఒక రోజు నిర్ణయించండి';

  @override
  String get ljWorkAgreeHint => 'మీరిద్దరూ ఒప్పుకున్న తర్వాతే ఇది చేయండి. ఆ రోజు తర్వాత పని ఎలా జరిగిందో మీరిద్దరూ చెప్పవచ్చు.';

  @override
  String get ljWorkDay => 'పని రోజు';

  @override
  String get ljWorkSaveDay => 'రోజును సేవ్ చేయండి';

  @override
  String ljWorkAgreed(String date) {
    return 'నిర్ణయించిన రోజు: $date';
  }

  @override
  String get ljWorkHow => 'ఎలా జరిగింది?';

  @override
  String get ljWorkCame => 'పని జరిగింది';

  @override
  String get ljWorkNoShow => 'అవతలి వ్యక్తి రాలేదు';

  @override
  String get ljWorkNotPaid => 'నాకు డబ్బు ఇవ్వలేదు';

  @override
  String get ljWorkNote => 'ఏం జరిగింది? (ఐచ్ఛికం)';

  @override
  String get ljWorkSend => 'పంపండి';

  @override
  String ljWorkYouSaid(String what) {
    return 'మీరు చెప్పింది: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name చెప్పింది: $what';
  }

  @override
  String get ljWorkAboutCame => 'పని జరిగింది';

  @override
  String get ljWorkAboutNoShow => 'మీరు రాలేదు';

  @override
  String get ljWorkAboutNotPaid => 'వారికి డబ్బు అందలేదు';

  @override
  String get ljWorkWrong => 'ఇది సరికాదు';

  @override
  String get ljWorkWrongLabel => 'నిజంగా ఏం జరిగింది?';

  @override
  String ljWorkWrongHint(String date) {
    return 'మీరు $date వరకు ఒకసారి అభ్యంతరం చెప్పవచ్చు. మీరిద్దరూ రాసింది మా టీమ్ చదువుతుంది.';
  }

  @override
  String get ljWorkOpen => 'ఇంకా ఏమీ నిర్ణయించలేదు.';

  @override
  String get ljWorkObjected => 'మా టీమ్ దీన్ని చూస్తోంది.';

  @override
  String get ljWorkUpheld => 'మా టీమ్ ఈ ఫిర్యాదును అంగీకరించింది.';

  @override
  String get ljWorkOverturned => 'మా టీమ్ ఈ ఫిర్యాదును అంగీకరించలేదు.';

  @override
  String ljWorkReason(String text) {
    return 'కారణం: $text';
  }

  @override
  String get adsMayBeGone => 'ఇక లేకపోవచ్చు';

  @override
  String get adsMayBeGoneNote => 'యజమాని కొంతకాలంగా జవాబు ఇవ్వలేదు. వెళ్లే ముందు అడగండి.';

  @override
  String get adsStillAsk => 'ఇది ఇంకా అందుబాటులో ఉందా? కొందరు మీకు రాశారు, జవాబు రాలేదు.';

  @override
  String get adsStillYes => 'అవును, ఇంకా ఉంది';

  @override
  String get ljInterestedJobs => 'నాకు ఆసక్తి ఉన్న జాబ్‌లు';

  @override
  String get ljInterestedJobsNone => 'మీరు ఇంకా ఆసక్తి చూపలేదు';

  @override
  String get ljInterestedJobsHow => 'ఏదైనా జాబ్‌పై “నాకు ఆసక్తి ఉంది” నొక్కండి, పోస్ట్ చేసినవారికి మీ నంబర్ వెళ్తుంది. ఆ జాబ్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get bannerSponsored => 'ప్రాయోజితం';

  @override
  String get plansTitle => 'మీ ప్లాన్‌లు';

  @override
  String plansUntil(String day) {
    return '$day వరకు';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start నుండి $end వరకు';
  }

  @override
  String plansCompany(String name) {
    return '$name కోసం';
  }

  @override
  String plansAds(int count) {
    return 'ప్రతి విభాగంలో మరో $count ఉచిత ప్రకటనలు';
  }

  @override
  String plansLocalJobs(int count) {
    return 'మరో $count ఉచిత లోకల్ జాబ్‌లు';
  }

  @override
  String plansJobsDay(int count) {
    return 'రోజుకు మరో $count జాబ్ పోస్ట్‌లు';
  }

  @override
  String get plansNoAds => 'ప్రకటనలు కనిపించవు';

  @override
  String get cpTitle => 'కెరీర్ ప్రొఫైల్';

  @override
  String get cpForSeekers => 'కెరీర్ ప్రొఫైల్ ఉద్యోగార్థుల కోసం';

  @override
  String get cpForSeekersBody => 'మీరు బిజినెస్ ఖాతాతో లాగిన్ అయ్యారు. కెరీర్ ప్రొఫైల్ తయారు చేయడానికి ఉద్యోగార్థి ఖాతాతో లాగిన్ అవ్వండి.';

  @override
  String cpPercent(int percent) {
    return 'మీ కెరీర్ ప్రొఫైల్ $percent% పూర్తయింది';
  }

  @override
  String get cpCompleteBody => 'యజమానులకు కావాల్సినవన్నీ కనిపిస్తాయి.';

  @override
  String get cpIncompleteBody => 'యజమానులు మిమ్మల్ని బాగా అర్థం చేసుకునేలా కింది భాగాలు జోడించండి.';

  @override
  String get cpCompleteProfile => 'ప్రొఫైల్ పూర్తి చేయండి';

  @override
  String get cpEditProfile => 'ప్రొఫైల్ మార్చండి';

  @override
  String get cpFinish => 'మీ కెరీర్ ప్రొఫైల్ పూర్తి చేయండి';

  @override
  String get cpStepResume => 'రెజ్యూమ్';

  @override
  String get cpStepSkills => 'నైపుణ్యాలు';

  @override
  String get cpStepExperience => 'పని అనుభవం';

  @override
  String get cpStepEducation => 'విద్య';

  @override
  String get cpStepPreference => 'మీకు కావాల్సిన ఉద్యోగం';

  @override
  String get cpStepSalary => 'ఆశించే జీతం';

  @override
  String get cpStepNotice => 'నోటీసు వ్యవధి';

  @override
  String get cpSaved => 'సేవ్ అయింది';

  @override
  String get cpDeleted => 'తొలగించబడింది';

  @override
  String cpDeleteQ(String name) {
    return '$name తొలగించాలా?';
  }

  @override
  String get cpDeleteBody => 'ఇది మీ కెరీర్ ప్రొఫైల్ నుండి తొలగిపోతుంది.';

  @override
  String cpListFull(int max) {
    return 'పరిమితి చేరింది: ఇక్కడ $max వరకు ఉంచవచ్చు.';
  }

  @override
  String get cpResume => 'సేవ్ చేసిన రెజ్యూమ్';

  @override
  String get cpResumeNone => 'ఇంకా రెజ్యూమ్ సేవ్ చేయలేదు. ఇక్కడ ఒకటి సేవ్ చేసి ప్రతి దరఖాస్తుకు వాడండి.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types ఫైల్, $mb MB వరకు.';
  }

  @override
  String get cpUploadResume => 'రెజ్యూమ్ అప్‌లోడ్ చేయండి';

  @override
  String get cpResumeReplace => 'రెజ్యూమ్ మార్చండి';

  @override
  String get cpResumeSaved => 'రెజ్యూమ్ సేవ్ అయింది';

  @override
  String get cpResumeDeleted => 'రెజ్యూమ్ తొలగించబడింది';

  @override
  String get cpResumeDeleteQ => 'సేవ్ చేసిన రెజ్యూమ్ తొలగించాలా?';

  @override
  String get cpResumeDeleteBody => 'మీరు ఇప్పటికే దరఖాస్తు చేసిన యజమానులు వారికి వచ్చిన కాపీని ఇంకా తెరవగలరు.';

  @override
  String get cpFilesOpenFailed => 'మీ ఫైళ్లు తెరవలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String get cpSkills => 'నైపుణ్యాలు';

  @override
  String cpSkillsCount(int count, int max) {
    return '$maxలో $count జోడించారు';
  }

  @override
  String get cpAddSkill => 'నైపుణ్యం జోడించండి';

  @override
  String get cpSkillSearch => 'నైపుణ్యం టైప్ చేయండి, ఉదా. Excel లేదా డ్రైవింగ్';

  @override
  String get cpSkillsFull => 'నైపుణ్యాల పరిమితి చేరింది';

  @override
  String cpRemoveSkill(String name) {
    return '$name తొలగించండి';
  }

  @override
  String get cpExperience => 'పని అనుభవం';

  @override
  String get cpFresher => 'నేను ఫ్రెషర్‌ని';

  @override
  String get cpFresherHelp => 'ఇంకా పని అనుభవం లేదు. దీన్ని ఆన్ చేస్తే యజమానులకు తెలుస్తుంది.';

  @override
  String get cpAddExperience => 'పని అనుభవం జోడించండి';

  @override
  String get cpEditExperience => 'పని అనుభవం మార్చండి';

  @override
  String get cpJobTitle => 'ఉద్యోగ హోదా';

  @override
  String get cpJobTitleHint => 'ఉదా. సేల్స్ ఎగ్జిక్యూటివ్';

  @override
  String get cpValJobTitle => 'ఉద్యోగ హోదా';

  @override
  String get cpCompany => 'కంపెనీ';

  @override
  String get cpValCompany => 'కంపెనీ పేరు';

  @override
  String get cpStarted => 'ప్రారంభం';

  @override
  String get cpLeft => 'వదిలింది';

  @override
  String get cpMonth => 'నెల';

  @override
  String get cpYear => 'సంవత్సరం';

  @override
  String get cpWorkHereNow => 'నేను ఇప్పుడు ఇక్కడే పనిచేస్తున్నాను';

  @override
  String get cpPresent => 'ఇప్పటివరకు';

  @override
  String get cpWhatYouDid => 'అక్కడ మీరు చేసిన పని';

  @override
  String get cpWhatYouDidHint => 'మీ పని, పరికరాలు, ఫలితాలు';

  @override
  String get cpValWhatYouDid => 'పని వివరాలు';

  @override
  String get cpPickMonth => 'నెల ఎంచుకోండి.';

  @override
  String get cpStartFuture => 'ప్రారంభం భవిష్యత్తులో ఉండకూడదు.';

  @override
  String get cpEndMissing => 'వదిలిన నెల ఎంచుకోండి, లేదా \"నేను ఇప్పుడు ఇక్కడే పనిచేస్తున్నాను\" ఆన్ చేయండి.';

  @override
  String get cpEndBeforeStart => 'ముగింపు ప్రారంభానికి ముందు ఉండకూడదు.';

  @override
  String get cpEndFuture => 'ముగింపు భవిష్యత్తులో ఉండకూడదు.';

  @override
  String get cpEducation => 'విద్య';

  @override
  String get cpEducationNone => 'ముందుగా మీ అత్యున్నత విద్యను జోడించండి.';

  @override
  String get cpAddEducation => 'విద్య జోడించండి';

  @override
  String get cpEditEducation => 'విద్య మార్చండి';

  @override
  String get cpLevel => 'స్థాయి';

  @override
  String get cpPickLevel => 'మీ స్థాయిని ఎంచుకోండి.';

  @override
  String get cpCourse => 'కోర్సు లేదా డిగ్రీ';

  @override
  String get cpCourseHint => 'ఉదా. B.Com లేదా ITI ఎలక్ట్రీషియన్';

  @override
  String get cpValCourse => 'కోర్సు లేదా డిగ్రీ';

  @override
  String get cpInstitution => 'స్కూల్ లేదా కాలేజీ';

  @override
  String get cpValInstitution => 'స్కూల్ లేదా కాలేజీ పేరు';

  @override
  String get cpEndYear => 'పూర్తయిన సంవత్సరం';

  @override
  String get cpEndYearHelp => 'ఇంకా చదువుతుంటే ఖాళీగా వదలండి.';

  @override
  String get cpYearBad => 'సంవత్సరం నమోదు చేయండి.';

  @override
  String get cpYearTooOld => '1950 తర్వాతి సంవత్సరం నమోదు చేయండి.';

  @override
  String get cpYearTooFar => 'ఆ సంవత్సరం చాలా ముందుంది.';

  @override
  String get cpStudying => 'ఇంకా చదువుతున్నారు';

  @override
  String get cpPreferences => 'మీకు కావాల్సిన ఉద్యోగాలు';

  @override
  String cpPreferencesIntro(int max) {
    return '$max వరకు జోడించండి. ఏదైనా ఆపాలంటే ఆఫ్ చేయండి.';
  }

  @override
  String get cpAddPreference => 'కావాల్సిన ఉద్యోగం జోడించండి';

  @override
  String get cpEditPreference => 'కావాల్సిన ఉద్యోగం మార్చండి';

  @override
  String get cpWantedJob => 'ఏ ఉద్యోగం కావాలి';

  @override
  String get cpWantedJobHint => 'ఉదా. డెలివరీ డ్రైవర్';

  @override
  String get cpValWantedJob => 'కావాల్సిన ఉద్యోగం';

  @override
  String get cpAnyCity => 'ఏ నగరమైనా';

  @override
  String get cpPreferenceActive => 'ఇప్పుడు ఇదే వెతుకుతున్నాను';

  @override
  String get cpPayNotice => 'జీతం మరియు చేరిక';

  @override
  String get cpExpectedSalary => 'నెలకు ఆశించే జీతం';

  @override
  String get cpExpectedSalaryHelp => 'చెప్పకూడదనుకుంటే ఖాళీగా వదలండి.';

  @override
  String get cpSalaryTooBig => 'ఆ మొత్తం చాలా ఎక్కువ.';

  @override
  String get cpNotice => 'నోటీసు వ్యవధి';

  @override
  String get cpVisibility => 'మిమ్మల్ని ఎవరు కనుగొనగలరు';

  @override
  String get cpVisibleSwitch => 'యజమానులకు నా ప్రొఫైల్ చూపించండి';

  @override
  String get cpVisibleHelp =>
      'ఆన్‌లో ఉంటే అభ్యర్థులను వెతికే యజమానులు మీ కెరీర్ ప్రొఫైల్ చూడగలరు. మీ ఫోన్ నంబర్, ఈమెయిల్ దాగి ఉంటాయి. మొదట్లో ఆఫ్‌లో ఉంటుంది.';

  @override
  String get cpUseSavedResume => 'నా సేవ్ చేసిన రెజ్యూమ్ వాడండి';

  @override
  String get cpUploadNewResume => 'కొత్తది అప్‌లోడ్ చేయండి';

  @override
  String get dashTitle => 'నా డ్యాష్‌బోర్డ్';

  @override
  String get dashLine => 'ఒక్క చూపులో మీ ఉద్యోగ వెతుకులాట';

  @override
  String get dashApplications => 'దరఖాస్తులు';

  @override
  String get dashInProgress => 'కొనసాగుతున్నవి';

  @override
  String get dashInterviews => 'ఇంటర్వ్యూలు';

  @override
  String get dashOffers => 'ఆఫర్లు';

  @override
  String get dashAlerts => 'ఉద్యోగ అలర్ట్‌లు';

  @override
  String get dashRecentApplications => 'ఇటీవలి దరఖాస్తులు';

  @override
  String get dashSeeAll => 'అన్నీ చూడండి';

  @override
  String get dashNoSaved => 'ఉద్యోగంపై బుక్‌మార్క్ నొక్కితే అది ఇక్కడ ఉంటుంది.';

  @override
  String get dashVisible => 'యజమానులు మీ ప్రొఫైల్ కనుగొనగలరు';

  @override
  String get dashHidden => 'మీ ప్రొఫైల్ యజమానులకు కనిపించదు';

  @override
  String get authOr => 'లేదా';

  @override
  String get authContinueGoogle => 'Google తో కొనసాగండి';

  @override
  String get authContinueLinkedIn => 'LinkedIn తో కొనసాగండి';

  @override
  String get authEmailLink => 'నాకు సైన్-ఇన్ లింక్ ఈమెయిల్ చేయండి';

  @override
  String get authEmailLinkHint => 'మిమ్మల్ని ఒకసారి సైన్ ఇన్ చేసే లింక్ పంపుతాం. పాస్‌వర్డ్ అవసరం లేదు.';

  @override
  String get authSendLink => 'లింక్ పంపండి';

  @override
  String get authLinkSent => 'మీ ఈమెయిల్ చూడండి';

  @override
  String authLinkSentBody(String email, int minutes) {
    return '$email వాడే ఖాతా ఉంటే, సైన్-ఇన్ లింక్ వస్తోంది. ఇది ఒకసారి, $minutes నిమిషాల పాటు పనిచేస్తుంది.';
  }

  @override
  String get authProviderFinishing => 'మిమ్మల్ని సైన్ ఇన్ చేస్తున్నాం…';

  @override
  String get authProviderFailed => 'సైన్ ఇన్ పూర్తి కాలేదు';

  @override
  String get authProviderStartAgain => 'సైన్ ఇన్‌కు తిరిగి వెళ్ళండి';

  @override
  String get authProviderNoAccount => 'ఈ ఈమెయిల్‌తో ఇంకా ఖాతా లేదు. ముందు సైన్-అప్ పేజీలో ఒకటి సృష్టించి, తర్వాత లింక్ చేయండి.';

  @override
  String get authMagicTitle => 'మీ లింక్‌తో సైన్ ఇన్ చేయండి';

  @override
  String get authMagicText => 'ఈ ఫోన్‌లో సైన్ ఇన్ చేయడానికి బటన్ నొక్కండి. లింక్ ఒకసారి మాత్రమే పనిచేస్తుంది.';

  @override
  String get authMagicButton => 'నన్ను సైన్ ఇన్ చేయండి';

  @override
  String get sigTitle => 'పాస్‌కీలు మరియు Google';

  @override
  String get sigIntro => 'మిమ్మల్ని సైన్ ఇన్ చేయగల పాస్‌కీలు మరియు Google లేదా LinkedIn ఖాతాలు.';

  @override
  String get sigPasskeys => 'పాస్‌కీలు';

  @override
  String get sigPasskeysNote => 'వెబ్‌సైట్‌లో పాస్‌కీ జోడించండి. ఇక్కడ దాని పేరు మార్చవచ్చు లేదా తీసివేయవచ్చు.';

  @override
  String get sigNoPasskeys => 'ఇంకా పాస్‌కీలు లేవు.';

  @override
  String get sigSynced => 'మీ పరికరాలకు సింక్ అయింది';

  @override
  String get sigOneDevice => 'ఒక పరికరంలో';

  @override
  String get sigNeverUsed => 'ఇంకా వాడలేదు';

  @override
  String get sigLinked => 'Google మరియు LinkedIn';

  @override
  String get sigNoLinked => 'ఏదీ లింక్ కాలేదు. లింక్ చేయడానికి సైన్ ఇన్ చేసేటప్పుడు Google లేదా LinkedIn బటన్ వాడండి.';

  @override
  String get sigRename => 'పేరు మార్చండి';

  @override
  String get sigNewName => 'పాస్‌కీ పేరు';

  @override
  String get sigRemove => 'తీసివేయండి';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" తీసివేయాలా?';
  }

  @override
  String get sigRemoveBody => 'ఇకపై ఇది మిమ్మల్ని సైన్ ఇన్ చేయదు.';

  @override
  String get blogLike => 'ఇష్టం';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ఇష్టాలు', one: '$count ఇష్టం', zero: '$count ఇష్టాలు');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'పోస్ట్ సేవ్ చేయండి';

  @override
  String get blogUnsavePost => 'సేవ్ నుండి తీసివేయండి';

  @override
  String get blogPostSaved => 'పోస్ట్ సేవ్ అయింది';

  @override
  String get blogPostUnsaved => 'సేవ్ నుండి తీసివేశాం';

  @override
  String get blogFollow => 'ఫాలో చేయండి';

  @override
  String get blogFollowing => 'ఫాలో చేస్తున్నారు';

  @override
  String get blogReportPost => 'పోస్ట్‌పై ఫిర్యాదు చేయండి';

  @override
  String get blogReportComment => 'వ్యాఖ్యపై ఫిర్యాదు చేయండి';

  @override
  String get blogReportAnonymous => 'ఎవరు ఫిర్యాదు చేశారో రచయితకు చెప్పము.';

  @override
  String get blogReportThanks => 'ధన్యవాదాలు. మా బృందం దీన్ని పరిశీలిస్తుంది.';

  @override
  String get blogComments => 'వ్యాఖ్యలు';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count వ్యాఖ్యలు', one: '$count వ్యాఖ్య', zero: '$count వ్యాఖ్యలు');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'వ్యాఖ్య రాయండి';

  @override
  String get blogReplyHint => 'జవాబు రాయండి';

  @override
  String get blogPostComment => 'వ్యాఖ్య పంపండి';

  @override
  String get blogReply => 'జవాబు';

  @override
  String get blogCommentHeld => 'మీ వ్యాఖ్య పరిశీలన కోసం వేచి ఉంది. అప్పటివరకు మీకు మాత్రమే కనిపిస్తుంది.';

  @override
  String get blogCommentHeldTag => 'పరిశీలన పెండింగ్';

  @override
  String get blogCommentsEmpty => 'ఇంకా వ్యాఖ్యలు లేవు. మొదటి వ్యాఖ్య మీరే రాయండి.';

  @override
  String get blogSignInToComment => 'ఇష్టపడటానికి, సేవ్ చేయడానికి, వ్యాఖ్యానించడానికి లాగిన్ అవ్వండి.';

  @override
  String blogCommentTooShort(int n) {
    return 'కనీసం $n అక్షరాలు రాయండి.';
  }

  @override
  String get blogDeleteCommentQ => 'ఈ వ్యాఖ్యను తొలగించాలా?';

  @override
  String get blogDeleteCommentBody => 'ఇది అందరికీ తొలగిపోతుంది.';

  @override
  String get blogCommentDeleted => 'వ్యాఖ్య తొలగించబడింది';

  @override
  String get blogMoreComments => 'మరిన్ని వ్యాఖ్యలు చూడండి';

  @override
  String get blogMyPosts => 'నా బ్లాగ్ పోస్ట్‌లు';

  @override
  String get blogSavedPosts => 'సేవ్ చేసిన పోస్ట్‌లు';

  @override
  String get blogMyPostsIntro => 'మీ పోస్ట్‌లు, ప్రతిదాని పరిశీలన ఎక్కడ ఉందో. రాయడం, మార్చడం వెబ్‌సైట్‌లో జరుగుతుంది.';

  @override
  String get blogWriteOnWeb => 'వెబ్‌సైట్‌లో రాయండి';

  @override
  String get blogMyPostsEmpty => 'మీరు ఇంకా ఏ పోస్ట్ రాయలేదు';

  @override
  String get blogMyPostsEmptyBody => 'ఉద్యోగాలు, పని గురించి మీకు తెలిసినది పంచుకోండి. ప్రతి పోస్ట్ లైవ్ అయ్యే ముందు పరిశీలించబడుతుంది.';

  @override
  String get blogSavedEmpty => 'ఇంకా సేవ్ చేసిన పోస్ట్‌లు లేవు';

  @override
  String get blogSavedEmptyBody => 'తర్వాత చదవడానికి పోస్ట్‌పై బుక్‌మార్క్ నొక్కండి.';

  @override
  String get blogEditPending => 'మీ కొత్త మార్పు పరిశీలన కోసం వేచి ఉంది. అప్పటివరకు పాఠకులకు పాత పాఠం కనిపిస్తుంది.';

  @override
  String blogEditRejected(String reason) {
    return 'మీ చివరి మార్పు ఆమోదం పొందలేదు: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'ఆమోదం పొందలేదు: $reason';
  }

  @override
  String get blogNewsletter => 'వారపు బ్లాగ్ ఈమెయిల్';

  @override
  String blogNewsletterBody(String email) {
    return 'వారానికి ఒకసారి, ఉత్తమ కొత్త పోస్ట్‌లు $email కి.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'దీన్ని పొందడానికి ఈమెయిల్ చిరునామా జోడించి ధృవీకరించండి.';

  @override
  String get blogNewsletterOn => 'మీకు వారపు బ్లాగ్ ఈమెయిల్ వస్తుంది.';

  @override
  String get blogNewsletterOff => 'వారపు బ్లాగ్ ఈమెయిల్ ఆపివేయబడింది.';

  @override
  String get matchForYou => 'మీ కోసం ఉద్యోగాలు';

  @override
  String get matchForYouLine => 'మీ నైపుణ్యాలు, మీరు కోరే ఉద్యోగం, ఇటీవల చూసినవాటి నుంచి ఎంచుకున్నవి.';

  @override
  String get matchThin => 'మీ నైపుణ్యాలు, కోరే ఉద్యోగం నింపండి, మేము మీ కోసం ఉద్యోగాలు ఎంచుకుంటాం.';

  @override
  String get matchThinAction => 'ప్రొఫైల్ నింపండి';

  @override
  String get matchNone => 'ఇప్పుడు మీ ప్రొఫైల్‌కు సరిపోయే ఉద్యోగం లేదు. ప్రతి రోజు కొత్తవి వస్తాయి.';

  @override
  String get matchHide => 'ఆసక్తి లేదు';

  @override
  String get matchHidden => 'దాచాం. ఇది మళ్లీ కనిపించదు.';

  @override
  String matchScore(int score) {
    return '$score% సరిపోలిక';
  }

  @override
  String matchWhySkills(int count) {
    return 'సరిపోయే నైపుణ్యాలు: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\"కు సరిపోతుంది';
  }

  @override
  String matchWhyCity(String name) {
    return '$nameలో';
  }

  @override
  String get matchWhyRemote => 'ఇంటి నుంచి పని';

  @override
  String get matchWhySalary => 'మీరు అడిగిన జీతం';

  @override
  String matchWhyType(String name) {
    return '$name, మీరు కోరినట్లే';
  }

  @override
  String get matchWhyExperience => 'మీ అనుభవానికి సరిపోతుంది';

  @override
  String get matchWhyBehaviour => 'మీరు చూసిన ఉద్యోగాల లాంటిది';

  @override
  String get matchInvites => 'దరఖాస్తు ఆహ్వానాలు';

  @override
  String get matchInvitesLine => 'మీ ప్రొఫైల్ చూసి మీరు దరఖాస్తు చేయాలని కోరుతున్న కంపెనీలు.';

  @override
  String get matchNoInvites => 'ఇంకా ఆహ్వానాలు లేవు';

  @override
  String get matchNoInvitesBody => '\"యజమానులు నా ప్రొఫైల్ చూడవచ్చు\" ఆన్ చేసి నైపుణ్యాలు అప్‌డేట్‌గా ఉంచండి.';

  @override
  String get matchAccept => 'అంగీకరించండి';

  @override
  String get matchDecline => 'తిరస్కరించండి';

  @override
  String get matchStatusPending => 'మీ జవాబు కోసం';

  @override
  String get matchStatusAccepted => 'అంగీకరించారు';

  @override
  String get matchStatusDeclined => 'తిరస్కరించారు';

  @override
  String matchProfileViews(int count, int days) {
    return 'గత $days రోజుల్లో మీ ప్రొఫైల్ తెరిచిన కంపెనీలు: $count';
  }

  @override
  String get matchPicked => 'మీ కోసం ఎంచుకున్నవి';

  @override
  String get matchPopular => 'మీ దగ్గర పాపులర్';

  @override
  String updateForceTitle(String siteName) {
    return 'కొనసాగడానికి $siteName అప్‌డేట్ చేయండి';
  }

  @override
  String get updateSoftTitle => 'కొత్త వెర్షన్ సిద్ధంగా ఉంది';

  @override
  String get updateMessage => 'సవరణలు మరియు కొత్త ఫీచర్లతో కొత్త వెర్షన్ సిద్ధంగా ఉంది.';

  @override
  String get updateForceNote => 'ఈ వెర్షన్ ఇక పనిచేయదు. ఒక నిమిషం పడుతుంది.';

  @override
  String get updateNow => 'ఇప్పుడే అప్‌డేట్ చేయండి';

  @override
  String get updateLater => 'తర్వాత';

  @override
  String get updateStoreFailed => 'యాప్ స్టోర్ తెరవలేకపోయాం. అక్కడి నుండి యాప్ అప్‌డేట్ చేయండి.';

  @override
  String get accEarnToolUse => 'లాగిన్ అయి ఉన్నప్పుడు ఏ ఉచిత టూల్ అయినా వాడండి. ప్రతి టూల్ రోజుకు ఒకసారి కాయిన్లు ఇస్తుంది.';

  @override
  String get accEarnShareVisit => 'మీరు షేర్ చేసిన లింక్‌ను ఎవరైనా తెరిస్తే కాయిన్లు వస్తాయి. మీ సొంత సందర్శనలు లెక్కలోకి రావు.';

  @override
  String get accEarnProfile => 'ప్రొఫైల్‌లోని ప్రతి భాగాన్ని నింపండి. ఒకసారి కాయిన్లు వస్తాయి.';

  @override
  String get accEarnFirstPost => 'మీ మొదటి ప్రకటన లేదా ఉద్యోగం పెట్టండి. ఒకసారి కాయిన్లు వస్తాయి.';

  @override
  String get accUseTools => 'టూల్స్ చూడండి';

  @override
  String get accEditProfile => 'ప్రొఫైల్ సవరించండి';

  @override
  String get accPostNow => 'ఇప్పుడే పోస్ట్ చేయండి';

  @override
  String accUsedWeek(int used, int cap) {
    return 'ఈ వారం $cap లో $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'కొత్త ఖాతాలు $date నుండి కాయిన్లు సంపాదించడం మొదలుపెడతాయి. దీని వల్ల నకిలీ ఖాతాలు దూరంగా ఉంటాయి.';
  }

  @override
  String get accFrozenSpend => 'కాయిన్లు ఖర్చు చేయడం కూడా ఆపివేయబడింది.';

  @override
  String accRefundedAgo(String ago) {
    return 'వాడని రోజుల కాయిన్లు తిరిగి · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'టీమ్ తిరిగి తీసుకుంది · $ago';
  }

  @override
  String get accRefundNote => 'అన్‌లాక్ ముగిసే ముందు పోస్ట్ తీసివేయబడితే, వాడని కాయిన్లు తిరిగి వస్తాయి.';

  @override
  String get shopPerkBoost => 'బూస్ట్ చేయబడింది';

  @override
  String get shopPerkBump => 'పైకి తెచ్చారు';

  @override
  String get shopPerkHighlight => 'హైలైట్ చేయబడింది';

  @override
  String get shopPerkJob => 'ఫీచర్డ్ ఉద్యోగం';

  @override
  String get shopPerkLocalJob => 'ఫీచర్డ్ లోకల్ ఉద్యోగం';

  @override
  String get shopPerkExtraPost => 'ఒక అదనపు ఉచిత పోస్ట్';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date వరకు';
  }

  @override
  String get shopPickPost => 'ఏ పోస్ట్?';

  @override
  String get shopNoPosts => 'దీన్ని పెట్టడానికి ఇంకా ఏమీ లేదు';

  @override
  String get shopNoPostsBody => 'ముందు పోస్ట్ చేయండి, తర్వాత ఇక్కడికి తిరిగి రండి.';

  @override
  String get shopPickSection => 'ఏ విభాగంలో మరో ఉచిత పోస్ట్ కావాలి?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed లో $left ఉచితం మిగిలాయి',
      one: '$allowed లో $left ఉచితం మిగిలింది',
      zero: 'మొత్తం $allowed ఉచిత పోస్ట్‌లు వాడేశారు',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'మిగిలిన ఉచిత పోస్ట్‌లు';

  @override
  String shopDoneUntil(String date) {
    return 'అయిపోయింది. ఇది $date వరకు నడుస్తుంది.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'దీని కోసం: $title';
  }

  @override
  String perfHead(int days) {
    return 'గత $days రోజుల్లో మీ లెక్కలు';
  }

  @override
  String get perfLive => 'లైవ్';

  @override
  String get perfViews => 'వ్యూస్';

  @override
  String get perfChats => 'చాట్‌లు';

  @override
  String get perfAnswered => 'జవాబిచ్చినవి';

  @override
  String get perfReplyTime => 'జవాబు సాధారణ సమయం';

  @override
  String get perfNumbers => 'నంబర్ చూసినవి';

  @override
  String get perfOffers => 'ఆఫర్లు';

  @override
  String get perfSold => 'ఇక్కడ అమ్ముడైంది';

  @override
  String get perfCalls => 'కాల్ & WhatsApp';

  @override
  String get perfInterested => 'ఆసక్తి చూపినవారు';

  @override
  String get perfFilled => 'భర్తీ అయ్యింది';

  @override
  String get perfMin => 'నిమి';

  @override
  String get perfHours => 'గం';

  @override
  String get perfTip => 'గంటలోపు జవాబిస్తే ఎక్కువ మంది మాట్లాడతారు.';

  @override
  String get gamesShare => 'షేర్ చేయండి';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$siteలో నాతో $game ఆడండి: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'మీ ప్రాపర్టీ గురించి చెప్పండి';

  @override
  String get adsTitleHintProperty => 'రకం, సైజు, ప్రాంతం, ఉదా. బానేర్‌లో 2 BHK ఫ్లాట్';

  @override
  String get adsDescriptionHintProperty => 'సైజు, అంతస్తు, దిశ, పార్కింగ్, నీరు, దగ్గరలో ఏమున్నాయి';

  @override
  String get adsStepDetailsHeadService => 'మీ సేవ గురించి చెప్పండి';

  @override
  String get adsTitleHintService => 'సేవ, మీరు పని చేసే ప్రాంతాలు';

  @override
  String get adsDescriptionHintService => 'మీరు ఏం చేస్తారు, అనుభవం, సమయం, ఛార్జీలు';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date లేదా ఆ తర్వాతది అయి ఉండాలి.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date లేదా అంతకు ముందుది అయి ఉండాలి.';
  }

  @override
  String get adsShare => 'షేర్ చేయండి';

  @override
  String adsShareText(String title, String site, String link) {
    return '$siteలో $title: $link';
  }

  @override
  String get adsCopyLink => 'లింక్ కాపీ చేయండి';

  @override
  String get adsFilters => 'ఫిల్టర్లు';

  @override
  String adsFiltersOn(int count) {
    return 'ఫిల్టర్లు ($count)';
  }

  @override
  String get adsFilterCategory => 'వర్గం';

  @override
  String adsFilterAllIn(String vertical) {
    return 'అన్ని $vertical';
  }

  @override
  String get adsFilterPrice => 'ధర';

  @override
  String get adsFilterMin => 'కనీసం';

  @override
  String get adsFilterMax => 'గరిష్ఠం';

  @override
  String get adsFilterPostedBy => 'ఎవరు పోస్ట్ చేశారు';

  @override
  String get adsFilterPosted => 'ఎప్పుడు పోస్ట్';

  @override
  String get adsFilterAnyTime => 'ఎప్పుడైనా';

  @override
  String get adsFilterClear => 'అన్నీ తీసివేయండి';

  @override
  String get adsFilterShow => 'ఫలితాలు చూడండి';

  @override
  String get adsFilterRangeBad => 'కనీసం గరిష్ఠం కంటే ఎక్కువ ఉండకూడదు.';

  @override
  String get adsFilterPickSection => 'వివరాలతో ఫిల్టర్ చేయడానికి పైన ఒక విభాగం ఎంచుకోండి.';

  @override
  String adsMoreNear(String city) {
    return '$city దగ్గర మరిన్ని ప్రకటనలు';
  }

  @override
  String get adsMoreNearBody => 'ముందు దగ్గరి నగరాలు, తర్వాత భారతదేశం అంతటా.';

  @override
  String get adsTakePhoto => 'ఫోటో తీయండి';

  @override
  String adsSearchField(String field) {
    return '$field వెతకండి';
  }

  @override
  String get adsPickerNoMatch => 'ఏదీ సరిపోలలేదు. వేరే స్పెల్లింగ్ ప్రయత్నించండి.';

  @override
  String get adsSellFaster => 'త్వరగా అమ్మండి';

  @override
  String get adsSellFasterBody => 'కాయిన్‌లతో ఈ ప్రకటనను ఫీచర్ చేయండి: కొన్ని రోజులు ఇది మిగతావాటి కంటే పైన కనిపిస్తుంది.';

  @override
  String get adsBoostWithCoins => 'కాయిన్‌లతో బూస్ట్ చేయండి';

  @override
  String get adsYourAd => 'మీ ప్రకటన';

  @override
  String get adsPostJobsSub => 'యజమానుల కోసం: సిబ్బందిని నియమించండి';

  @override
  String get adsPostLocalSub => 'రోజువారీ, పార్ట్-టైమ్ లేదా ఇంటి పని';

  @override
  String get adsNeedEmployer => 'ఉద్యోగం పోస్ట్ చేయడానికి యజమాని అకౌంట్ కావాలి';

  @override
  String get adsNeedEmployerBody =>
      'మీ అకౌంట్ యజమాని అకౌంట్ కాదు. ఉద్యోగాలు పోస్ట్ చేసి దరఖాస్తుదారులను చూడటానికి యజమాని అకౌంట్‌తో సైన్ అప్ చేయండి. డ్రైవర్, హెల్పర్ వంటి లోకల్ పనులకు లోకల్ ఉద్యోగం పోస్ట్ చేయండి.';

  @override
  String get adsEmployerOnWeb => 'కెరీర్ ఉద్యోగాలు వెబ్‌సైట్‌లో పోస్ట్ చేస్తారు, అక్కడే దరఖాస్తుదారులు కనిపిస్తారు.';

  @override
  String get adsOpenWebsite => 'వెబ్‌సైట్ తెరవండి';
}
