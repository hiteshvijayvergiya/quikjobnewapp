// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get commonBack => 'واپس';

  @override
  String get commonCancel => 'منسوخ کریں';

  @override
  String get commonTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get commonLoading => 'لوڈ ہو رہا ہے';

  @override
  String get commonLogIn => 'لاگ اِن کریں';

  @override
  String get commonCreateAccount => 'اکاؤنٹ بنائیں';

  @override
  String get commonSave => 'محفوظ کریں';

  @override
  String get commonDelete => 'حذف کریں';

  @override
  String get commonClose => 'بند کریں';

  @override
  String get commonGoHome => 'ہوم پر جائیں';

  @override
  String get commonShowAll => 'سب دکھائیں';

  @override
  String get commonVerified => 'تصدیق شدہ';

  @override
  String get commonVerify => 'تصدیق کریں';

  @override
  String get commonSomethingWrong => 'ہماری طرف سے کچھ گڑبڑ ہو گئی';

  @override
  String get commonNotFound => 'نہیں ملا';

  @override
  String get commonOffline => 'آپ آف لائن ہیں';

  @override
  String get commonCouldNotLoad => 'یہ لوڈ نہیں ہو سکا';

  @override
  String get commonLoadMoreFailed => 'مزید لوڈ نہیں ہو سکا۔ دوبارہ کوشش کریں';

  @override
  String get commonPageNotFound => 'صفحہ نہیں ملا';

  @override
  String get commonPageNotFoundBody => 'یہ لنک پرانا ہو سکتا ہے یا غلط لکھا گیا ہے۔';

  @override
  String get commonMaintenance => 'ہم چند منٹ میں واپس آئیں گے۔';

  @override
  String get apiUploadFailed => 'اپ لوڈ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get apiFileLoadFailed => 'فائل لوڈ نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get apiTimeout => 'سرور نے جواب دینے میں بہت دیر لگائی۔ دوبارہ کوشش کریں۔';

  @override
  String get apiNoConnection => 'سرور تک نہیں پہنچ سکے۔ اپنا انٹرنیٹ کنکشن چیک کریں۔';

  @override
  String get fmtJustNow => 'ابھی ابھی';

  @override
  String fmtMinAgo(int n) {
    return '$n منٹ پہلے';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n گھنٹے پہلے';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n دن پہلے';
  }

  @override
  String get fmtMonths => 'جنوری,فروری,مارچ,اپریل,مئی,جون,جولائی,اگست,ستمبر,اکتوبر,نومبر,دسمبر';

  @override
  String get fmtFresher => 'فریشر';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ سال';
  }

  @override
  String fmtYears(int n) {
    return '$n سال';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '⁦$min–$max⁩ سال';
  }

  @override
  String valEnter(String label) {
    return '$label درج کریں۔';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label میں کم از کم $min حروف ہونے چاہئیں۔';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label میں زیادہ سے زیادہ $max حروف ہو سکتے ہیں۔';
  }

  @override
  String get valYourName => 'اپنا نام';

  @override
  String get valEmailEmpty => 'اپنا ای میل درج کریں۔';

  @override
  String get valEmailLong => 'یہ ای میل بہت لمبا ہے۔';

  @override
  String get valEmailBad => 'درست ای میل درج کریں، جیسے name@example.com';

  @override
  String get valPhoneEmpty => 'اپنا موبائل نمبر درج کریں۔';

  @override
  String valPhoneBad(String example) {
    return 'درست موبائل نمبر درج کریں، جیسے $example';
  }

  @override
  String get valPasswordEmpty => 'پاس ورڈ درج کریں۔';

  @override
  String valPasswordMin(int n) {
    return 'کم از کم $n حروف رکھیں۔';
  }

  @override
  String valPasswordMax(int n) {
    return 'زیادہ سے زیادہ $n حروف رکھیں۔';
  }

  @override
  String get valPasswordRepeat => 'الگ الگ حروف رکھیں، ایک ہی حرف بار بار نہیں۔';

  @override
  String get valLoginPasswordEmpty => 'اپنا پاس ورڈ درج کریں۔';

  @override
  String get valLoginWrong => 'ای میل، موبائل نمبر یا پاس ورڈ غلط ہے۔';

  @override
  String get valIdentifierEmpty => 'اپنا ای میل یا موبائل نمبر درج کریں۔';

  @override
  String get valIdentifierLong => 'ای میل یا موبائل نمبر زیادہ سے زیادہ 254 حروف کا ہو سکتا ہے۔';

  @override
  String get valOtpEmpty => 'کوڈ درج کریں۔';

  @override
  String valOtpBad(int n) {
    return '$n ہندسوں کا کوڈ درج کریں۔';
  }

  @override
  String attrAsText(String label) {
    return '$label متن کی شکل میں درج کریں۔';
  }

  @override
  String attrAsNumber(String label) {
    return '$label نمبر کی شکل میں درج کریں۔';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label سال کی شکل میں درج کریں، جیسے $year۔';
  }

  @override
  String attrAsRange(String label) {
    return '$label میں \"سے\" اور \"تک\" درج کریں۔';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label نمبروں میں درج کریں۔';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label میں \"سے\" کی قیمت \"تک\" سے زیادہ نہیں ہو سکتی۔';
  }

  @override
  String attrPickOne(String label) {
    return '$label کے لیے کوئی ایک آپشن منتخب کریں۔';
  }

  @override
  String attrPickListed(String label) {
    return '$label کے لیے صرف دیے گئے آپشن منتخب کریں۔';
  }

  @override
  String attrYesNo(String label) {
    return '$label کے لیے ہاں یا نہیں منتخب کریں۔';
  }

  @override
  String attrAsDate(String label) {
    return '$label تاریخ کی شکل میں درج کریں۔';
  }

  @override
  String attrPick(String label) {
    return '$label منتخب کریں۔';
  }

  @override
  String get navHome => 'ہوم';

  @override
  String get navJobs => 'نوکریاں';

  @override
  String get navPost => 'پوسٹ کریں';

  @override
  String get navChats => 'چیٹس';

  @override
  String get navAccount => 'اکاؤنٹ';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label، $count بغیر پڑھے';
  }

  @override
  String get accountNotSignedIn => 'آپ نے سائن اِن نہیں کیا ہے';

  @override
  String get accountSignInPitch => 'درخواست دینے، اشتہار محفوظ کرنے اور چیٹ کرنے کے لیے سائن اِن کریں۔';

  @override
  String get accountMyApplications => 'میری درخواستیں';

  @override
  String get accountSavedJobs => 'محفوظ نوکریاں';

  @override
  String get accountSavedAds => 'محفوظ اشتہار';

  @override
  String get accountMyAds => 'میرے اشتہار';

  @override
  String get accountMyLocalJobs => 'میری لوکل نوکریاں';

  @override
  String get accountHelp => 'مدد اور سپورٹ';

  @override
  String get accountSafety => 'حفاظتی مشورے';

  @override
  String get accountDisclaimer => 'دستبرداری اور ذرائع';

  @override
  String get accountPrivacyPolicy => 'پرائیویسی پالیسی';

  @override
  String get accountTerms => 'شرائط و ضوابط';

  @override
  String get accountProfile => 'پروفائل';

  @override
  String get accountRewards => 'کوائنز اور انعامات';

  @override
  String get accountContact => 'فون اور ای میل';

  @override
  String get accountPassword => 'پاس ورڈ';

  @override
  String get accountSessions => 'آپ کہاں کہاں لاگ اِن ہیں';

  @override
  String get accountNotifications => 'اطلاعات';

  @override
  String get accountPrivacy => 'پرائیویسی';

  @override
  String get accountDelete => 'اکاؤنٹ حذف کریں';

  @override
  String get accountSignOut => 'سائن آؤٹ';

  @override
  String get accountSignOutQ => 'سائن آؤٹ کریں؟';

  @override
  String get accountSignOutBody => 'آپ کسی بھی وقت دوبارہ سائن اِن کر سکتے ہیں۔';

  @override
  String get accountSignedOut => 'سائن آؤٹ ہو گیا';

  @override
  String get accountAppearance => 'ظاہری شکل';

  @override
  String get accountThemeAuto => 'آٹو';

  @override
  String get accountThemeLight => 'لائٹ';

  @override
  String get accountThemeDark => 'ڈارک';

  @override
  String get accountLanguage => 'زبان';

  @override
  String get accountLanguageSystem => 'آٹو';

  @override
  String accountUnreadTooltip(int count) {
    return 'اکاؤنٹ، $count بغیر پڑھی اطلاعات';
  }

  @override
  String get pushTitle => 'اس ڈیوائس پر اطلاعات';

  @override
  String get pushOffBody => 'نئے پیغامات، درخواستوں اور الرٹس کی اطلاع یہیں پائیں، ایپ بند ہو تب بھی۔';

  @override
  String get pushOnBody => 'آن ہے۔ نیچے ایپ میں ٹک کیے گئے ہر موضوع کی اطلاع اس ڈیوائس پر دکھے گی۔';

  @override
  String get pushTurnOn => 'آن کریں';

  @override
  String get pushTurnOff => 'آف کریں';

  @override
  String get pushBlocked => 'اس فون پر QuikJob کی اطلاعات بند ہیں۔ فون کی سیٹنگز میں اجازت دیں۔';

  @override
  String get pushOpenSettings => 'فون سیٹنگز کھولیں';

  @override
  String get pushFailed => 'یہ تبدیل نہیں ہو سکا۔ انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get notifTitle => 'اطلاعات';

  @override
  String get notifLoginTitle => 'اپنی اطلاعات دیکھنے کے لیے لاگ اِن کریں';

  @override
  String get notifEmptyBody => 'آپ کے اشتہارات، لوکل نوکریوں، درخواستوں، آفرز اور کوائنز کی اپ ڈیٹس یہاں نظر آئیں گی۔';

  @override
  String get notifNothingUnread => 'کچھ بھی بغیر پڑھا نہیں';

  @override
  String get notifReadEverything => 'آپ نے سب کچھ پڑھ لیا ہے۔';

  @override
  String get notifEmptyTitle => 'ابھی کوئی اطلاع نہیں';

  @override
  String get notifMarkAllRead => 'سب پڑھا ہوا نشان زد کریں';

  @override
  String get notifSettings => 'اطلاعات کی سیٹنگز';

  @override
  String notifUnreadCount(int count) {
    return '$count بغیر پڑھی';
  }

  @override
  String get notifAll => 'سب';

  @override
  String get notifUnread => 'بغیر پڑھی';

  @override
  String get notifToday => 'آج';

  @override
  String get notifEarlier => 'پہلے کی';

  @override
  String attrAtLeast(String label, String value) {
    return '$label کم از کم $value ہونا چاہیے۔';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label زیادہ سے زیادہ $value ہو سکتا ہے۔';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName اپ ڈیٹ ہو رہا ہے';
  }

  @override
  String get adsBuySellRent => 'خریدیں، بیچیں اور کرائے پر دیں';

  @override
  String get adsSearchHint => 'کار، فون، فلیٹ تلاش کریں…';

  @override
  String get adsClearSearch => 'تلاش صاف کریں';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count اشتہارات', one: '$count اشتہار', zero: '$count اشتہارات');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'کوئی ملتا جلتا اشتہار نہیں';

  @override
  String get adsNoMatchBody => 'کچھ اور تلاش کریں یا کم فلٹر لگائیں۔';

  @override
  String get adsSold => 'بک گیا';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago پوسٹ ہوا · $views بار دیکھا گیا';
  }

  @override
  String get adsKeyDetails => 'اہم تفصیلات';

  @override
  String get adsDescription => 'تفصیل';

  @override
  String get adsSeller => 'بیچنے والا';

  @override
  String get adsSafetyTip =>
      'محفوظ رہیں: کسی عوامی جگہ پر ملیں اور پیسے دینے سے پہلے سامان اچھی طرح دیکھ لیں۔ جس سے آپ ملے نہیں، اسے کبھی آن لائن ٹوکن رقم نہ بھیجیں۔';

  @override
  String get adsSimilar => 'ملتے جلتے اشتہارات';

  @override
  String adsPhotoOf(int n, int total) {
    return 'تصویر $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date سے ممبر';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لائیو اشتہارات',
      one: '$count لائیو اشتہار',
      zero: '$count لائیو اشتہارات',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'فون کی تصدیق شدہ';

  @override
  String get adsSavedMsg => 'محفوظ ہو گیا';

  @override
  String get adsNoNumber => 'اس بیچنے والے نے نمبر نہیں دیا ہے۔ ان سے چیٹ کریں۔';

  @override
  String adsCallNumber(String phone) {
    return '$phone پر کال کریں';
  }

  @override
  String get adsRemoveFromSaved => 'محفوظ سے ہٹائیں';

  @override
  String get adsCall => 'کال کریں';

  @override
  String get adsChat => 'چیٹ کریں';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count اشتہارات', one: '$count اشتہار', zero: '$count اشتہارات');
    return '$_temp0 · سنبھالیں، رینیو کریں اور بکا ہوا مارک کریں';
  }

  @override
  String get adsMyAdsIntro => 'اپنے اشتہار پوسٹ کریں، سنبھالیں اور رینیو کریں';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" جلد ختم ہو رہا ہے';
  }

  @override
  String get adsRenewToKeep => 'اسے نظر آتا رکھنے کے لیے مفت رینیو کریں۔';

  @override
  String get adsPostAnAd => 'اشتہار پوسٹ کریں';

  @override
  String get adsNothingHere => 'یہاں کچھ نہیں ہے';

  @override
  String get adsNoneYet => 'آپ نے ابھی تک کوئی اشتہار پوسٹ نہیں کیا';

  @override
  String get adsSoldEmpty => 'جن اشتہارات کو آپ بکا ہوا مارک کریں گے، وہ یہاں نظر آئیں گے۔';

  @override
  String get adsStatusEmpty => 'اس اسٹیٹس میں کوئی اشتہار نہیں۔ دوسرا ٹیب منتخب کریں۔';

  @override
  String get adsNoneYetBody => 'اشتہار پوسٹ کریں: یہ مفت ہے اور بس ایک منٹ لگتا ہے۔';

  @override
  String get adsShowAll => 'تمام اشتہارات دکھائیں';

  @override
  String get adsActPublish => 'شائع کریں';

  @override
  String get adsActPublishDone => 'بھیج دیا۔ مختصر جانچ کے بعد یہ لائیو ہو جائے گا۔';

  @override
  String get adsActRenew => 'مفت رینیو کریں';

  @override
  String get adsActRenewDone => 'رینیو ہو گیا۔';

  @override
  String get adsActSold => 'بکا ہوا مارک کریں';

  @override
  String get adsActSoldDone => 'بکا ہوا مارک کر دیا۔';

  @override
  String get adsActRented => 'کرائے پر دیا مارک کریں';

  @override
  String get adsActRentedDone => 'کرائے پر دیا مارک کر دیا۔';

  @override
  String get adsActPause => 'ابھی کے لیے چھپائیں';

  @override
  String get adsActPauseDone => 'چھپا دیا۔ اب اسے صرف آپ دیکھ سکتے ہیں۔';

  @override
  String get adsActResume => 'دوبارہ دکھائیں';

  @override
  String get adsActResumeDone => 'دوبارہ نظر آ رہا ہے۔';

  @override
  String get adsActDeleteDone => 'حذف کر دیا۔';

  @override
  String get adsDeleteQ => 'یہ اشتہار حذف کریں؟';

  @override
  String get adsDeleteBody =>
      'یہ خریداروں کے لیے فوراً ہٹ جائے گا اور واپس نہیں لایا جا سکے گا۔ حذف کیا گیا اشتہار بھی آپ کے مفت اشتہارات میں گنا جاتا ہے۔';

  @override
  String get adsKeepIt => 'رہنے دیں';

  @override
  String get adsDeleteAd => 'اشتہار حذف کریں';

  @override
  String get adsMarkSoldQ => 'بکا ہوا مارک کریں؟';

  @override
  String get adsMarkRentedQ => 'کرائے پر دیا مارک کریں؟';

  @override
  String get adsSoldWhere => 'یہ کہاں بکا؟ اس سے ہم اگلی بار آپ کو بہتر خریدار دکھا سکیں گے۔';

  @override
  String adsEditToFix(String problems) {
    return '$problems اسے ٹھیک کرنے کے لیے اشتہار ایڈٹ کریں۔';
  }

  @override
  String get adsNoCity => 'ابھی شہر منتخب نہیں';

  @override
  String adsPostedAgo(String ago) {
    return '$ago پوسٹ ہوا';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago بنایا گیا';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار دیکھا گیا',
      one: '$count بار دیکھا گیا',
      zero: '$count بار دیکھا گیا',
    );
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count چیٹس', one: '$count چیٹ', zero: '$count چیٹس');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count بار محفوظ', one: '$count بار محفوظ', zero: '$count بار محفوظ');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'آج ختم ہو رہا ہے';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن میں ختم ہوگا',
      one: '$count دن میں ختم ہوگا',
      zero: '$count دن میں ختم ہوگا',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن اور لائیو رہے گا',
      one: '$count دن اور لائیو رہے گا',
      zero: '$count دن اور لائیو رہے گا',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'ہماری ٹیم نے ہٹا دیا۔';

  @override
  String get adsFixAndPublish => 'اسے ٹھیک کر کے دوبارہ پبلش کریں۔';

  @override
  String get adsPendingNote => 'ہماری ٹیم نئے اشتہارات جلدی جانچتی ہے۔ لائیو ہوتے ہی ہم آپ کو بتا دیں گے۔';

  @override
  String get adsEdit => 'ترمیم کریں';

  @override
  String get adsPickCategory => 'کیٹیگری منتخب کریں۔';

  @override
  String get adsLabelTitle => 'اشتہار کا عنوان';

  @override
  String get adsLabelDescription => 'تفصیل';

  @override
  String get adsPhotosUploading => 'تصویریں اپ لوڈ ہونے تک انتظار کریں۔';

  @override
  String get adsPhotosFailed => 'جو تصویریں اپ لوڈ نہیں ہوئیں، انہیں ہٹائیں یا دوبارہ شامل کریں۔';

  @override
  String adsPhotosMax(int max) {
    return 'زیادہ سے زیادہ $max تصویریں شامل کریں۔';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کم از کم $count تصویریں شامل کریں۔',
      one: 'کم از کم $count تصویر شامل کریں۔',
      zero: 'کم از کم $count تصویریں شامل کریں۔',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'قیمت درج کریں۔';

  @override
  String get adsPickCity => 'فہرست میں سے شہر منتخب کریں۔';

  @override
  String get adsStepCategory => 'زمرہ';

  @override
  String get adsStepCategoryHead => 'آپ کیا پوسٹ کر رہے ہیں؟';

  @override
  String get adsStepDetails => 'تفصیلات';

  @override
  String get adsStepDetailsHead => 'بتائیں کہ آپ کیا بیچ رہے ہیں';

  @override
  String get adsStepPhotos => 'تصویریں';

  @override
  String get adsAddPhotos => 'تصویریں شامل کریں';

  @override
  String get adsStepPrice => 'قیمت اور جگہ';

  @override
  String get adsStepPriceHead => 'قیمت اور جگہ طے کریں';

  @override
  String get adsStepReview => 'جائزہ';

  @override
  String get adsStepReviewHead => 'اپنا اشتہار چیک کریں';

  @override
  String get adsPostFree => 'مفت اشتہار پوسٹ کریں';

  @override
  String get adsEditYourAd => 'اپنا اشتہار ایڈٹ کریں';

  @override
  String get adsFieldsFailed => 'اس کیٹیگری کے فیلڈز لوڈ نہیں ہو سکے۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get adsFieldsLoading => 'اس کیٹیگری کے فیلڈز لوڈ ہو رہے ہیں…';

  @override
  String get adsPhotosOpenFailed => 'آپ کی تصویریں نہیں کھل سکیں۔ دوبارہ کوشش کریں۔';

  @override
  String adsPhotosUpTo(int max) {
    return 'ایک اشتہار میں زیادہ سے زیادہ $max تصویریں لگ سکتی ہیں۔';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types تصویر استعمال کریں۔';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: تصویر زیادہ سے زیادہ $mb MB کی ہو سکتی ہے۔';
  }

  @override
  String get adsFileEmpty => 'فائل خالی ہے۔';

  @override
  String get adsSetCover => 'کور تصویر بنا دی۔';

  @override
  String adsMovedTo(int n) {
    return '$n نمبر پر منتقل کر دی۔';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'مرحلہ $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'مرحلہ $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'تقریباً ایک منٹ لگے گا';

  @override
  String get adsLimitHit => 'آپ کے مفت اشتہارات کی حد پوری ہو گئی ہے';

  @override
  String get adsPleaseCheck => 'براہ کرم اپنا اشتہار چیک کریں';

  @override
  String get adsGoToMyAds => 'میرے اشتہار پر جائیں';

  @override
  String get adsSaveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get adsSaveDraft => 'ڈرافٹ کے طور پر محفوظ کریں';

  @override
  String get adsPublishAd => 'اشتہار پبلش کریں';

  @override
  String get adsContinue => 'جاری رکھیں';

  @override
  String get adsChange => 'تبدیل کریں';

  @override
  String get adsChangeCategory => 'کیٹیگری بدلیں';

  @override
  String get adsTitleLabel => 'اشتہار کا عنوان *';

  @override
  String get adsTitleHint => 'برانڈ، ماڈل اور وہ خاص بات جو خریدار دیکھتے ہیں';

  @override
  String get adsCheckConnection => 'اپنا کنکشن چیک کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get adsFieldsFailedTitle => 'اس کیٹیگری کے فیلڈز لوڈ نہیں ہو سکے';

  @override
  String get adsDetailsLoading => 'اس کیٹیگری کی تفصیلات لوڈ ہو رہی ہیں…';

  @override
  String get adsDescriptionLabel => 'تفصیل *';

  @override
  String get adsDescriptionHint => 'حالت، کتنا پرانا ہے، ساتھ میں کیا ملے گا، کیوں بیچ رہے ہیں';

  @override
  String get adsDescriptionHelp => 'فون نمبر نہ لکھیں: خریدار چیٹ کے ذریعے محفوظ طریقے سے آپ سے رابطہ کریں گے۔';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'کم از کم $min حروف۔ فون نمبر نہ لکھیں: خریدار چیٹ کے ذریعے محفوظ طریقے سے آپ سے رابطہ کریں گے۔';
  }

  @override
  String adsPhotosIntro(int max) {
    return '$max تک تصویریں شامل کریں۔ پہلی تصویر کور بنے گی۔';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return '$max تک تصویریں شامل کریں، کم از کم $min۔ پہلی تصویر کور بنے گی۔';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'تصویریں شامل کریں، $max میں سے $count شامل';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max شامل';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · ہر تصویر $mb MB تک۔ ترتیب بدلنے کے لیے تیر استعمال کریں؛ پہلی تصویر کور بنے گی۔';
  }

  @override
  String get adsPrice => 'قیمت';

  @override
  String get adsAmountLabel => 'رقم *';

  @override
  String get adsPriceIsFor => 'قیمت کس کے لیے ہے';

  @override
  String get adsYouAre => 'آپ ہیں';

  @override
  String get adsYouAreHint => 'اختیاری۔ خالی چھوڑنے پر آپ کے اکاؤنٹ کی قسم لی جائے گی۔';

  @override
  String get adsCity => 'شہر';

  @override
  String get adsCityHint => 'اپنا شہر لکھیں';

  @override
  String get adsLocality => 'علاقہ یا محلہ';

  @override
  String get adsLocalityHint => 'اختیاری، جیسے آپ کا علاقہ';

  @override
  String get adsAreaNote => 'خریدار صرف علاقہ دیکھتے ہیں، آپ کا پورا پتا کبھی نہیں۔';

  @override
  String get adsYes => 'ہاں';

  @override
  String get adsNo => 'نہیں';

  @override
  String get adsTitle => 'عنوان';

  @override
  String get adsPlace => 'جگہ';

  @override
  String get adsNoneYetShort => 'ابھی کوئی نہیں';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count تصویریں', one: '$count تصویر', zero: '$count تصویریں');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'زیادہ تر اشتہارات فوراً لائیو ہو جاتے ہیں؛ کچھ کو پہلے ہماری ٹیم جانچتی ہے۔';

  @override
  String get adsReviewNote => 'ہماری ٹیم ہر اشتہار پہلے جانچتی ہے، عموماً 30 منٹ کے اندر۔';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count کیٹیگریز', one: '$count کیٹیگری', zero: '$count کیٹیگریز');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'تصویر $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'تصویر $n، کور';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name، اپ لوڈ ہو رہی ہے';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name، ناکام: $error';
  }

  @override
  String get adsUploadFailed => 'اپ لوڈ ناکام';

  @override
  String get adsCover => 'کور';

  @override
  String get adsUploading => 'اپ لوڈ ہو رہا ہے';

  @override
  String adsRemovePhoto(int n) {
    return 'تصویر $n ہٹائیں';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'تصویر $n پہلے کریں';
  }

  @override
  String adsMakeCover(int n) {
    return 'تصویر $n کو کور بنائیں';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'تصویر $n بعد میں کریں';
  }

  @override
  String get adsDoneDraft => 'ڈرافٹ کے طور پر محفوظ ہو گیا';

  @override
  String get adsDoneChangesLive => 'آپ کی تبدیلیاں لائیو ہیں';

  @override
  String get adsDoneLive => 'آپ کا اشتہار لائیو ہے';

  @override
  String get adsDoneChangesReview => 'آپ کی تبدیلیاں جانچ میں ہیں';

  @override
  String get adsDoneReview => 'آپ کا اشتہار جانچ میں ہے';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" محفوظ ہو گیا۔ جب تیار ہوں، میرے اشتہار سے اسے پبلش کریں۔';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" اب خریداروں کو نظر آ رہا ہے۔';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" مختصر جانچ کے بعد لائیو ہوگا۔ ہم آپ کو بتا دیں گے۔';
  }

  @override
  String get adsDoneSaved => 'محفوظ ہو گیا';

  @override
  String get adsDonePassed => 'پاس ہو گیا';

  @override
  String get adsDoneAfterPublish => 'پبلش کرنے کے بعد';

  @override
  String get adsDoneWithin30 => 'عموماً 30 منٹ میں';

  @override
  String get adsDoneLiveStep => 'لائیو';

  @override
  String get adsDoneBuyersSee => 'خریدار اسے دیکھ سکتے ہیں';

  @override
  String get adsDoneThenBuyersSee => 'پھر خریدار اسے دیکھ سکیں گے';

  @override
  String get adsSeeYourAd => 'اپنا اشتہار دیکھیں';

  @override
  String get adsPostAnother => 'ایک اور اشتہار پوسٹ کریں';

  @override
  String get savedRemoved => 'محفوظ سے ہٹا دیا';

  @override
  String get savedTabAds => 'اشتہارات';

  @override
  String get savedTabJobs => 'نوکریاں';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محفوظ اشتہارات',
      one: '$count محفوظ اشتہار',
      zero: '$count محفوظ اشتہارات',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محفوظ نوکریاں',
      one: '$count محفوظ نوکری',
      zero: '$count محفوظ نوکریاں',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'محفوظ شدہ';

  @override
  String savedRemoveItem(String title) {
    return '$title کو محفوظ سے ہٹائیں';
  }

  @override
  String get savedNoAds => 'ابھی کوئی محفوظ اشتہار نہیں';

  @override
  String get savedNoAdsBody => 'کسی بھی اشتہار پر دل کا نشان دبائیں، وہ یہاں محفوظ رہے گا اور آپ بعد میں دیکھ سکیں گے۔';

  @override
  String get savedBrowseAds => 'اشتہارات دیکھیں';

  @override
  String get savedNoJobs => 'ابھی کوئی محفوظ نوکری نہیں';

  @override
  String get savedNoJobsBody => 'نوکریاں محفوظ کریں تاکہ ان کا موازنہ کر سکیں اور بعد میں درخواست دے سکیں۔';

  @override
  String get savedFindJobs => 'نوکریاں تلاش کریں';

  @override
  String get ljPayOnDiscussion => 'تنخواہ بات چیت سے طے ہوگی';

  @override
  String get ljVerifiedNumber => 'تصدیق شدہ نمبر';

  @override
  String get ljUrgent => 'فوری ضرورت';

  @override
  String get ljEnterAmount => 'رقم درج کریں۔';

  @override
  String get ljWholeAmounts => 'پوری رقم درج کریں، اعشاریہ نہیں۔';

  @override
  String ljTooSmall(int n) {
    return 'بہت کم: نمبر کم از کم $n ہونا چاہیے';
  }

  @override
  String ljTooBig(int n) {
    return 'بہت زیادہ: نمبر زیادہ سے زیادہ $n ہو سکتا ہے';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'کم از کم $n حروف لکھیں۔';
  }

  @override
  String get ljPickKind => 'کام کی قسم منتخب کریں۔';

  @override
  String get ljLabelTitle => 'عنوان';

  @override
  String get ljLabelDescription => 'تفصیل';

  @override
  String get ljLabelPosterName => 'مالک یا دکان کا نام';

  @override
  String get ljEnterOpenings => 'کتنے لوگوں کی ضرورت ہے، یہ تعداد درج کریں۔';

  @override
  String ljMaxOpenings(int n) {
    return 'زیادہ سے زیادہ $n جگہیں رکھیں۔';
  }

  @override
  String get ljLowestPayToo => 'کم از کم تنخواہ بھی درج کریں، یا دونوں خالی چھوڑ دیں۔';

  @override
  String get ljHighestBelowLowest => 'زیادہ سے زیادہ تنخواہ، کم از کم تنخواہ سے کم نہیں ہو سکتی۔';

  @override
  String get ljPickCity => 'فہرست سے شہر منتخب کریں۔';

  @override
  String get ljListIntro => 'آپ کے آس پاس روزانہ اور ماہانہ کام۔ ایک ٹیپ میں کال کریں، WhatsApp کریں یا دلچسپی دکھائیں۔';

  @override
  String get ljSearchHint => 'ڈرائیور، باورچی، ڈیلیوری، سیکیورٹی';

  @override
  String get ljClearSearch => 'تلاش صاف کریں';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لوکل نوکریاں',
      one: '$count لوکل نوکری',
      zero: '$count لوکل نوکریاں',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'کوئی ملتی جلتی لوکل نوکری نہیں ملی';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" کے لیے کچھ نہیں ملا۔ چھوٹا لفظ یا کم فلٹر آزمائیں۔';
  }

  @override
  String get ljTryFewerFilters => 'کم فلٹر یا کوئی دوسرا شہر آزمائیں۔';

  @override
  String get ljReportJob => 'اس نوکری کی شکایت کریں';

  @override
  String get ljReportThanks => 'شکریہ۔ ہماری ٹیم شکایت والی نوکریوں کی جانچ کرتی ہے اور اصول توڑنے والی پوسٹس ہٹا دیتی ہے۔';

  @override
  String get ljErrNotOpen => 'یہ نوکری اب کھلی نہیں ہے۔ نیچے ملتی جلتی نوکریاں دیکھیں۔';

  @override
  String get ljErrNoNumber => 'پوسٹ کرنے والے نے نمبر شیئر نہیں کیا ہے۔ \"مجھے دلچسپی ہے\" دبائیں، وہ آپ کو کال کر سکتے ہیں۔';

  @override
  String get ljErrAlreadyInterested => 'آپ پہلے ہی دلچسپی دکھا چکے ہیں۔ پوسٹ کرنے والے کے پاس آپ کا نمبر ہے۔';

  @override
  String get ljErrForbidden => 'آپ کا اکاؤنٹ ابھی یہ نہیں کر سکتا۔ اگر یہ غلط لگے تو سپورٹ سے رابطہ کریں۔';

  @override
  String get ljFactPaid => 'ادائیگی';

  @override
  String get ljFactShift => 'شفٹ';

  @override
  String get ljFactWorkers => 'کاریگر';

  @override
  String get ljFactOpenings => 'اسامیاں';

  @override
  String get ljFactStarts => 'شروعات';

  @override
  String ljOwnerNote(String status) {
    return 'یہ آپ کی پوسٹ ہے ($status)۔ کاریگروں کو یہ ایسی ہی نظر آتی ہے۔';
  }

  @override
  String ljStaffPreview(String status) {
    return 'اسٹاف پریویو: $status۔ یہ پوسٹ سب کو نظر نہیں آتی۔';
  }

  @override
  String get ljFilled => 'جگہ بھر گئی۔ پوسٹ کرنے والے اب اس کے لیے کال نہیں لے رہے۔';

  @override
  String ljFilledOn(String date) {
    return '$date کو جگہ بھر گئی۔ پوسٹ کرنے والے اب اس کے لیے کال نہیں لے رہے۔';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'یہ پوسٹ $status ہے۔ پوسٹ کرنے والے اب اس کے لیے کال نہیں لے رہے۔';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago پوسٹ ہوئی';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار دیکھی گئی',
      one: '$count بار دیکھی گئی',
      zero: '$count بار دیکھی گئی',
    );
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'کاریگر کے بارے میں';

  @override
  String get ljAboutWork => 'کام کے بارے میں';

  @override
  String get ljLocation => 'مقام';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · پورا پتا کال پر بتایا جائے گا';
  }

  @override
  String get ljPostedBy => 'پوسٹ کرنے والے';

  @override
  String get ljMobileVerified => 'موبائل کی تصدیق شدہ';

  @override
  String get ljMobileNotVerified => 'موبائل کی تصدیق نہیں ہوئی';

  @override
  String ljMemberSince(int year) {
    return '$year سے ممبر';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لائیو پوسٹس',
      one: '$count لائیو پوسٹ',
      zero: '$count لائیو پوسٹس',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date تک کھلی';
  }

  @override
  String ljStaySafe(String site) {
    return 'محفوظ رہیں: دن کی روشنی میں کام کی جگہ پر ہی ملیں۔ نوکری کے لیے کبھی کوئی فیس، ڈپازٹ یا یونیفارم کا پیسہ نہ دیں۔ $site کبھی OTP نہیں مانگتا۔';
  }

  @override
  String get ljSimilarNear => 'آپ کے آس پاس ملتی جلتی نوکریاں';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'ڈائلر نہیں کھل سکا۔ نمبر ہے $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp نہیں کھل سکا۔ نمبر ہے $phone';
  }

  @override
  String ljInterestSent(String name) {
    return 'اب $name کے پاس آپ کا نمبر ہے۔ زیادہ تر لوگ ایک دن میں کال کر لیتے ہیں۔';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'نمبر چھپا ہے: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'پوسٹ کرنے والے کا نمبر: $phone';
  }

  @override
  String get ljChatPoster => 'پوسٹ کرنے والے سے چیٹ کریں';

  @override
  String get ljSent => 'بھیج دیا';

  @override
  String get ljInterested => 'دلچسپی ہے';

  @override
  String get ljIAmInterested => 'مجھے دلچسپی ہے';

  @override
  String ljInterestBody(String name) {
    return '$name کو آپ کا نام اور موبائل نمبر ملے گا اور وہ آپ کو کال کر سکتے ہیں۔';
  }

  @override
  String get ljInterestLineLabel => 'پوسٹ کرنے والے کے لیے ایک لائن (اختیاری)';

  @override
  String get ljInterestLineHint => 'جیسے: مجھے 2 سال کا تجربہ ہے اور میں قریب ہی رہتا ہوں۔ کل سے کام شروع کر سکتا ہوں۔';

  @override
  String get ljNeverPay => 'نوکری کے لیے کبھی کوئی فیس یا ڈپازٹ نہ دیں۔';

  @override
  String get ljSend => 'بھیجیں';

  @override
  String get ljSending => 'بھیجا جا رہا ہے';

  @override
  String get ljPickReason => 'کوئی وجہ منتخب کریں۔';

  @override
  String get ljTellWhatWrong => 'بتائیں کہ کیا غلط ہے۔';

  @override
  String get ljReportAnonymous => 'پوسٹ کرنے والے کو نہیں بتایا جاتا کہ شکایت کس نے کی۔';

  @override
  String get ljWhatWrong => 'کیا غلط ہے؟';

  @override
  String get ljAnythingElse => 'کچھ اور (اختیاری)';

  @override
  String get ljSendReport => 'شکایت بھیجیں';

  @override
  String ljChooseLabel(String label) {
    return '$label منتخب کریں';
  }

  @override
  String get ljYes => 'ہاں';

  @override
  String get ljNo => 'نہیں';

  @override
  String get ljFrom => 'سے';

  @override
  String get ljTo => 'تک';

  @override
  String get ljPickDate => 'تاریخ منتخب کریں';

  @override
  String ljEgYear(int year) {
    return 'جیسے $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label منتخب کریں';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place۔ بدلیں';
  }

  @override
  String get ljPick => 'منتخب کریں';

  @override
  String get ljChange => 'تبدیل کریں';

  @override
  String get ljNoPlaceMatch => 'کچھ نہیں ملا';

  @override
  String get ljKeepTyping => 'ٹائپ کرتے رہیں، یا کوئی دوسری اسپیلنگ آزمائیں۔';

  @override
  String get ljCheckForm => 'براہ کرم فارم چیک کریں';

  @override
  String get ljStepKind => 'کام';

  @override
  String get ljStepKindHead => 'کس طرح کا کام؟';

  @override
  String get ljStepDetails => 'تفصیلات';

  @override
  String get ljStepDetailsHead => 'کام کے بارے میں بتائیں';

  @override
  String get ljStepPay => 'تنخواہ اور جگہ';

  @override
  String get ljStepPayHead => 'تنخواہ اور جگہ';

  @override
  String get ljStepReview => 'چیک کریں';

  @override
  String get ljStepReviewHead => 'اپنی پوسٹ چیک کریں';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'مرحلہ $n/$total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'مرحلہ $n/$total · $name';
  }

  @override
  String get ljFreeMinute => 'مفت، بس ایک منٹ لگے گا';

  @override
  String get ljPostTitle => 'لوکل نوکری پوسٹ کریں';

  @override
  String get ljEditTitle => 'اپنی پوسٹ ایڈٹ کریں';

  @override
  String get ljFieldsFailedLong => 'اس کام کے سوالات لوڈ نہیں ہو سکے۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get ljFieldsLoading => 'اس کام کے سوالات لوڈ ہو رہے ہیں…';

  @override
  String get ljFieldsFailed => 'اس کام کے سوالات لوڈ نہیں ہو سکے';

  @override
  String get ljCheckConnection => 'اپنا کنکشن چیک کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get ljLimitHit => 'آپ کی مفت پوسٹس ختم ہو گئی ہیں';

  @override
  String get ljCheckPost => 'براہ کرم اپنی پوسٹ چیک کریں';

  @override
  String get ljGoMyPosts => 'میری پوسٹس پر جائیں';

  @override
  String get ljSaveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get ljSaveDraft => 'ڈرافٹ کے طور پر محفوظ کریں';

  @override
  String get ljPostJob => 'نوکری پوسٹ کریں';

  @override
  String get ljContinue => 'جاری رکھیں';

  @override
  String get ljPostingBecause => 'میں پوسٹ کر رہا/رہی ہوں کیونکہ *';

  @override
  String get ljNeedWorker => 'مجھے کاریگر چاہیے';

  @override
  String get ljNeedWork => 'مجھے کام چاہیے';

  @override
  String get ljKindRequired => 'کام کی قسم *';

  @override
  String get ljJobTitleLabel => 'نوکری کا عنوان *';

  @override
  String get ljTitleHintSeek => 'جیسے: تجربہ کار ڈرائیور، فل ٹائم کام چاہیے';

  @override
  String get ljTitleHintHire => 'جیسے: اپنی بائیک والا ڈیلیوری پارٹنر';

  @override
  String get ljNameLabelSeek => 'آپ کا نام *';

  @override
  String get ljNameLabelHire => 'آپ کا نام یا دکان کا نام *';

  @override
  String get ljNameHintSeek => 'جیسے: رمیش کمار';

  @override
  String get ljNameHintHire => 'جیسے: شری ریٹیل مارٹ';

  @override
  String get ljTiming => 'وقت';

  @override
  String get ljHowManySeek => 'کتنے کاریگر (آپ اور آپ کی ٹیم)؟';

  @override
  String get ljHowManyHire => 'کتنے لوگ چاہئیں؟';

  @override
  String ljUpTo(int n) {
    return '$n تک';
  }

  @override
  String get ljStartSeek => 'کب سے کام شروع کر سکتے ہیں (اختیاری)';

  @override
  String get ljStartHire => 'کام کب سے شروع ہوگا (اختیاری)';

  @override
  String get ljClearDate => 'تاریخ ہٹائیں';

  @override
  String get ljUrgentSeek => 'فوری: میں ابھی سے کام شروع کر سکتا/سکتی ہوں';

  @override
  String get ljUrgentHire => 'فوری: مجھے آج یا کل کسی کی ضرورت ہے';

  @override
  String get ljDescriptionLabel => 'تفصیل *';

  @override
  String get ljDescHintSeek => 'آپ کا تجربہ، کن علاقوں میں کام کر سکتے ہیں، کب فارغ ہیں…';

  @override
  String get ljDescHintHire => 'کام کیا ہے، وقت، تنخواہ کب ملے گی، آپ کیا دیں گے (کھانا، رہائش)…';

  @override
  String ljAtLeastChars(int n) {
    return 'کم از کم $n حروف۔';
  }

  @override
  String get ljNoPhoneInDesc => 'فون نمبر نہ لکھیں: لوگ Call اور WhatsApp بٹن کے ذریعے محفوظ طریقے سے آپ تک پہنچتے ہیں۔';

  @override
  String get ljPayExpect => 'آپ کو کتنی تنخواہ چاہیے';

  @override
  String get ljPay => 'تنخواہ';

  @override
  String get ljUpToOptional => 'تک (اختیاری)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview۔ \"تنخواہ بات چیت سے طے ہوگی\" کے لیے دونوں خالی چھوڑ دیں۔';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview۔ \"تنخواہ بات چیت سے طے ہوگی\" کے لیے دونوں خالی چھوڑ دیں، لیکن واضح تنخواہ والی پوسٹس کو زیادہ کالز آتی ہیں۔';
  }

  @override
  String get ljCity => 'شہر';

  @override
  String get ljTypeCity => 'اپنا شہر لکھیں';

  @override
  String get ljLocality => 'علاقہ یا محلہ';

  @override
  String get ljLocalityHint => 'اختیاری، جیسے آپ کا علاقہ';

  @override
  String get ljPrivacyNote =>
      'لوگوں کو صرف علاقہ نظر آتا ہے، آپ کا پورا پتا کبھی نہیں۔ آپ کا نمبر تب تک چھپا رہتا ہے جب تک کوئی سائن اِن شدہ شخص Call نہ دبائے۔';

  @override
  String get ljRowPosting => 'پوسٹ کی قسم';

  @override
  String get ljRowKind => 'کام کی قسم';

  @override
  String get ljRowTitle => 'عنوان';

  @override
  String get ljRowName => 'نام';

  @override
  String get ljRowEmployer => 'آجر';

  @override
  String get ljRowPlace => 'جگہ';

  @override
  String get ljRowDescription => 'تفصیل';

  @override
  String ljFreePosts(int count, int days) {
    return 'آپ ہر $days دن میں $count نوکریاں مفت پوسٹ کر سکتے ہیں۔';
  }

  @override
  String get ljAutoPublish => 'زیادہ تر پوسٹس فوراً لائیو ہو جاتی ہیں؛ کچھ کی پہلے جانچ ہوتی ہے۔';

  @override
  String get ljTeamChecks => 'ہماری ٹیم ہر پوسٹ پہلے جانچتی ہے، عموماً 30 منٹ کے اندر۔';

  @override
  String get ljAddMobileFirst => 'پہلے اپنے اکاؤنٹ میں موبائل نمبر شامل کریں';

  @override
  String get ljAddMobileBody => 'کاریگر اسی پر آپ کو کال کریں گے۔ آپ ابھی فارم بھر کر ڈرافٹ محفوظ کر سکتے ہیں، نمبر شامل ہونے کے بعد بھیج دیں۔';

  @override
  String get ljAddNumber => 'اپنا نمبر شامل کریں';

  @override
  String get ljDoneDraft => 'ڈرافٹ کے طور پر محفوظ ہو گیا';

  @override
  String get ljDoneChangesLive => 'آپ کی تبدیلیاں لائیو ہیں';

  @override
  String get ljDoneLive => 'آپ کی نوکری لائیو ہے';

  @override
  String get ljDoneChangesReview => 'آپ کی تبدیلیوں کی جانچ ہو رہی ہے';

  @override
  String get ljDoneReview => 'نوکری جانچ کے لیے بھیج دی گئی';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" محفوظ ہو گئی۔ جب تیار ہوں، میری پوسٹس سے بھیج دیں۔';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" لائیو ہے۔ آس پاس کے لوگ اب آپ کو کال یا WhatsApp کر سکتے ہیں۔';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" مختصر جانچ کے بعد لائیو ہوگی، عموماً 30 منٹ کے اندر۔';
  }

  @override
  String get ljJustNow => 'ابھی ابھی';

  @override
  String get ljQuickCheck => 'ہماری ٹیم کی مختصر جانچ';

  @override
  String get ljPassed => 'مکمل ہو گئی';

  @override
  String get ljAfterSend => 'بھیجنے کے بعد';

  @override
  String get ljAbout30 => 'تقریباً 30 منٹ';

  @override
  String get ljLiveCanCall => 'لائیو: لوگ آپ کو کال کر سکتے ہیں';

  @override
  String get ljNow => 'ابھی';

  @override
  String get ljWeWillTell => 'ہم آپ کو بتائیں گے';

  @override
  String get ljMyPosts => 'میری پوسٹس';

  @override
  String get ljSeeInReview => 'جانچ میں موجود پوسٹس دیکھیں';

  @override
  String get ljSeeYourPost => 'اپنی پوسٹ دیکھیں';

  @override
  String get ljPreviewPost => 'اپنی پوسٹ کا پریویو دیکھیں';

  @override
  String get ljPostAnother => 'ایک اور نوکری پوسٹ کریں';

  @override
  String get ljEmptyActive => 'ابھی کوئی لائیو پوسٹ نہیں ہے۔';

  @override
  String get ljEmptyPending => 'جانچ کے لیے کچھ باقی نہیں۔ نئی پوسٹس ہماری ٹیم کی جانچ کے دوران یہاں نظر آتی ہیں۔';

  @override
  String get ljEmptyDraft => 'کوئی ڈرافٹ نہیں۔';

  @override
  String get ljEmptyClosed => 'جن پوسٹس کو آپ \"جگہ بھر گئی\" مارک کریں گے، وہ یہاں نظر آئیں گی۔';

  @override
  String get ljEmptyExpired => 'کوئی ایکسپائر پوسٹ نہیں۔';

  @override
  String get ljEmptyRejected => 'کوئی پوسٹ نامنظور نہیں ہوئی۔';

  @override
  String get ljEmptyRemoved => 'کوئی پوسٹ ہٹائی نہیں گئی۔';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پوسٹس · آس پاس کے کاریگر اور اسٹاف جنہیں آپ رکھ رہے ہیں',
      one: '$count پوسٹ · آس پاس کے کاریگر اور اسٹاف جنہیں آپ رکھ رہے ہیں',
      zero: '$count پوسٹس · آس پاس کے کاریگر اور اسٹاف جنہیں آپ رکھ رہے ہیں',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'آس پاس کا روزانہ کام اور اسٹاف جسے آپ رکھ رہے ہیں';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پوسٹس جانچ میں',
      one: '$count پوسٹ جانچ میں',
      zero: '$count پوسٹس جانچ میں',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'عموماً 30 منٹ میں لائیو ہو جاتی ہے۔ کاریگروں کی حفاظت کے لیے ہم تنخواہ اور تفصیلات جانچتے ہیں۔';

  @override
  String get ljMyLocalPosts => 'میری لوکل پوسٹس';

  @override
  String get ljNothingHere => 'یہاں کچھ نہیں ہے';

  @override
  String get ljNotPostedYet => 'آپ نے ابھی تک کوئی نوکری پوسٹ نہیں کی';

  @override
  String get ljPickAnotherTab => 'کوئی دوسرا ٹیب منتخب کریں۔';

  @override
  String get ljPostFreePitch => 'لوکل نوکری مفت پوسٹ کریں۔ آس پاس کے لوگ سیدھے آپ کو کال یا WhatsApp کریں گے۔';

  @override
  String get ljShowAllPosts => 'تمام پوسٹس دکھائیں';

  @override
  String get ljActSubmit => 'جانچ کے لیے بھیجیں';

  @override
  String get ljActSubmitDone => 'بھیج دیا۔ مختصر جانچ کے بعد لائیو ہوگی۔';

  @override
  String get ljActRenew => 'مفت رینیو کریں';

  @override
  String get ljActRenewDone => 'رینیو ہو گئی۔';

  @override
  String get ljActClose => 'جگہ بھر گئی مارک کریں';

  @override
  String get ljActCloseDone => 'بند ہو گئی۔ کاریگروں کو نظر آئے گا کہ جگہ بھر گئی ہے۔';

  @override
  String get ljActDeleteDone => 'حذف کر دی گئی۔';

  @override
  String get ljCloseQ => 'اس نوکری کو \"جگہ بھر گئی\" مارک کریں؟';

  @override
  String get ljCloseBody =>
      'یہ تلاش میں نظر آنا بند ہو جائے گی اور کاریگروں کو نظر آئے گا کہ جگہ بھر گئی ہے۔ آپ کا نمبر اب نہیں دکھایا جائے گا۔ دوبارہ کسی کی ضرورت ہو تو بعد میں رینیو کر سکتے ہیں۔';

  @override
  String get ljNotYet => 'ابھی نہیں';

  @override
  String get ljDeleteQ => 'یہ پوسٹ حذف کریں؟';

  @override
  String get ljDeleteBody => 'یہ کاریگروں کے لیے فوراً ہٹ جائے گی اور واپس نہیں لائی جا سکتی۔ حذف کی گئی پوسٹ بھی آپ کی مفت پوسٹس میں گنی جاتی ہے۔';

  @override
  String get ljKeepIt => 'رہنے دیں';

  @override
  String get ljDeletePost => 'پوسٹ حذف کریں';

  @override
  String get ljEditToFix => 'اسے ٹھیک کرنے کے لیے پوسٹ ایڈٹ کریں۔';

  @override
  String get ljNoCityYet => 'ابھی کوئی شہر نہیں';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago پوسٹ ہوئی';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کالز اور WhatsApp',
      one: '$count کال یا WhatsApp',
      zero: '$count کالز اور WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count کو دلچسپی ہے';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count بار محفوظ', one: '$count بار محفوظ', zero: '$count بار محفوظ');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'آج ایکسپائر ہوگی';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن میں ایکسپائر ہوگی',
      one: '$count دن میں ایکسپائر ہوگی',
      zero: '$count دن میں ایکسپائر ہوگی',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن اور لائیو رہے گی',
      one: '$count دن اور لائیو رہے گی',
      zero: '$count دن اور لائیو رہے گی',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'ہماری ٹیم نے ہٹا دی۔';

  @override
  String get ljFixAndSend => 'اسے ٹھیک کر کے دوبارہ بھیجیں۔';

  @override
  String get ljTeamChecksPay => 'ہماری ٹیم تنخواہ اور تفصیلات جانچتی ہے، عموماً 30 منٹ کے اندر۔';

  @override
  String get ljEdit => 'ترمیم کریں';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دلچسپی دکھانے والے $count لوگ اور ان کے نمبر دیکھیں',
      one: 'دلچسپی دکھانے والا $count شخص اور اس کا نمبر دیکھیں',
      zero: 'دلچسپی دکھانے والے $count لوگ اور ان کے نمبر دیکھیں',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link نہیں کھل سکا';
  }

  @override
  String get ljInterestedPeople => 'دلچسپی دکھانے والے لوگ';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اب تک $count لوگ · $contacts',
      one: 'اب تک $count شخص · $contacts',
      zero: 'اب تک $count لوگ · $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'انہوں نے \"مجھے دلچسپی ہے\" دبا کر اپنا نمبر شیئر کیا ہے۔ انہیں صرف اسی کام کے بارے میں کال کریں۔';

  @override
  String get ljNoNumber => 'کوئی نمبر نہیں';

  @override
  String get ljCall => 'کال کریں';

  @override
  String get ljNobodyYet => 'ابھی کوئی نہیں';

  @override
  String get ljNobodyActive =>
      'جب کوئی \"مجھے دلچسپی ہے\" دبائے گا، اس کا نام اور نمبر یہاں نظر آئے گا۔ زیادہ لوگوں تک پہنچنے کے لیے اپنی پوسٹ WhatsApp پر شیئر کریں۔';

  @override
  String get ljNobodyNotLive => 'پوسٹ لائیو ہونے کے بعد لوگ دلچسپی دکھا سکتے ہیں۔';

  @override
  String get chatToday => 'آج';

  @override
  String get chatYesterday => 'کل';

  @override
  String get chatUpdate => 'اپ ڈیٹ';

  @override
  String get chatNoMessages => 'ابھی کوئی میسج نہیں';

  @override
  String get chatMessageDeleted => 'یہ میسج حذف کر دیا گیا';

  @override
  String get chatOffer => 'آفر';

  @override
  String get chatPhoto => 'تصویر';

  @override
  String get chatFile => 'فائل';

  @override
  String chatPreviewMine(String text) {
    return 'آپ: $text';
  }

  @override
  String get chatMute8h => '8 گھنٹے کے لیے میوٹ کریں';

  @override
  String get chatMuteWeek => 'ایک ہفتے کے لیے میوٹ کریں';

  @override
  String get chatMuteForever => 'جب تک میں دوبارہ آن نہ کروں، میوٹ رکھیں';

  @override
  String get chatFilesOpenFailed => 'آپ کی فائلیں نہیں کھل سکیں۔ دوبارہ کوشش کریں۔';

  @override
  String chatFileTypes(String types) {
    return 'آپ $types فائلیں بھیج سکتے ہیں۔';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'فائل زیادہ سے زیادہ $mb MB کی ہو سکتی ہے۔';
  }

  @override
  String get chatFileEmpty => 'یہ فائل خالی ہے۔';

  @override
  String chatAcceptQ(String amount) {
    return '$amount کی آفر قبول کریں؟';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name کو فوراً بتا دیا جائے گا۔ کسی محفوظ جگہ پر ملیں اور پیسے دینے یا سامان سونپنے سے پہلے سب کچھ اچھی طرح چیک کر لیں۔';
  }

  @override
  String get chatAcceptOffer => 'آفر قبول کریں';

  @override
  String get chatDeclineQ => 'یہ آفر رد کریں؟';

  @override
  String chatDeclineBody(String name) {
    return 'جب تک آفرز باقی ہیں، $name نئی آفر بھیج سکتے ہیں۔';
  }

  @override
  String get chatDecline => 'رد کریں';

  @override
  String get chatWithdrawQ => 'اپنی آفر واپس لیں؟';

  @override
  String get chatWithdrawBody => 'جب تک آفرز باقی ہیں، آپ بعد میں نئی آفر دے سکتے ہیں۔';

  @override
  String get chatWithdraw => 'واپس لیں';

  @override
  String get chatUnmute => 'اَن میوٹ کریں';

  @override
  String get chatArchive => 'چیٹ آرکائیو کریں';

  @override
  String get chatUnarchive => 'واپس اِن باکس میں لے جائیں';

  @override
  String chatReportWho(String name) {
    return '$name کی شکایت کریں';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name کو اَن بلاک کریں';
  }

  @override
  String chatBlockWho(String name) {
    return '$name کو بلاک کریں';
  }

  @override
  String get chatReportThanks => 'شکریہ۔ ہماری ٹیم شکایت والی چیٹس پڑھتی ہے اور اصول توڑنے والوں کو بلاک کرتی ہے۔';

  @override
  String chatBlockQ(String name) {
    return '$name کو بلاک کریں؟';
  }

  @override
  String chatBlockBody(String name) {
    return '$name آپ کو کسی بھی چیٹ میں میسج یا آفر نہیں بھیج سکیں گے۔ انہیں اس کی اطلاع نہیں دی جائے گی۔ آپ بعد میں یہیں سے اَن بلاک کر سکتے ہیں۔';
  }

  @override
  String get chatBlock => 'بلاک کریں';

  @override
  String get chatLoadingChat => 'چیٹ لوڈ ہو رہی ہے';

  @override
  String get chatUnavailable => 'یہ چیٹ دستیاب نہیں ہے';

  @override
  String get chatUnavailableBody => 'ہو سکتا ہے اسے ہٹا دیا گیا ہو، یا یہ آپ کی چیٹ نہ ہو۔';

  @override
  String get chatPhoneVerified => 'فون کی تصدیق شدہ';

  @override
  String chatMemberSince(int year) {
    return '$year سے ممبر';
  }

  @override
  String get chatMuted => 'میوٹ';

  @override
  String get chatArchived => 'آرکائیو';

  @override
  String get chatOptions => 'چیٹ کے آپشنز';

  @override
  String get chatDismiss => 'ہٹائیں';

  @override
  String get chatBackToChats => 'چیٹس پر واپس';

  @override
  String get chatShowOlder => 'پرانے میسجز دکھائیں';

  @override
  String get chatSafetyTip => 'محفوظ رہیں: عوامی جگہ پر ملیں، پہلے سامان چیک کریں، اور کبھی OTP شیئر نہ کریں یا پہلے سے ٹوکن رقم نہ دیں۔';

  @override
  String chatSayHi(String name) {
    return '$name کو سلام کہیں۔ قیمت، حالت یا ملنے کے مناسب وقت کے بارے میں پوچھیں۔';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'یہ $type اب $status ہے۔ آپ چیٹ کر سکتے ہیں، لیکن آفرز بند ہیں۔';
  }

  @override
  String get chatQuickReplies => 'فوری جوابات';

  @override
  String get chatCaptionHint => 'نیچے کیپشن لکھیں، یا سیدھے بھیج دیں۔';

  @override
  String get chatRemoveAttachment => 'اٹیچمنٹ ہٹائیں';

  @override
  String get chatAttach => 'تصویر یا فائل شامل کریں';

  @override
  String get chatAddCaption => 'کیپشن لکھیں';

  @override
  String get chatTypeMessage => 'میسج لکھیں';

  @override
  String get chatSend => 'بھیجیں';

  @override
  String chatYouBlocked(String name) {
    return 'آپ نے $name کو بلاک کیا ہے۔ دوبارہ میسج اور آفرز بھیجنے کے لیے اَن بلاک کریں۔';
  }

  @override
  String chatLocked(String name) {
    return 'آپ ابھی اس چیٹ میں میسج نہیں بھیج سکتے۔ ہو سکتا ہے $name نے آپ کو بلاک کیا ہو یا اپنا اکاؤنٹ بند کر دیا ہو، یا آپ کی میسجنگ روکی گئی ہو۔ اگر یہ غلط لگے تو سپورٹ سے رابطہ کریں۔';
  }

  @override
  String get chatUnblock => 'اَن بلاک کریں';

  @override
  String get chatMakeOfferShort => 'آفر دیں';

  @override
  String get chatPriceAgreed => 'قیمت طے ہو گئی';

  @override
  String get chatLoginTitle => 'اپنی چیٹس دیکھنے کے لیے لاگ اِن کریں';

  @override
  String get chatLoginBody => 'اپنا نمبر شیئر کیے بغیر بیچنے والوں، خریداروں اور پوسٹ کرنے والوں سے چیٹ کریں۔';

  @override
  String get chatLoginOrSignUp => 'لاگ اِن یا سائن اپ کریں';

  @override
  String get chatLoadingChats => 'چیٹس لوڈ ہو رہی ہیں';

  @override
  String get chatNoMatches => 'کچھ نہیں ملا';

  @override
  String get chatNoChats => 'یہاں کوئی چیٹ نہیں';

  @override
  String get chatNoMatchesBody => 'آپ کی تلاش سے کوئی چیٹ نہیں ملی۔ کوئی نام یا اشتہار کا عنوان آزمائیں۔';

  @override
  String get chatNoChatsBody => 'شروع کرنے کے لیے کسی بھی اشتہار یا لوکل نوکری پر \"چیٹ\" دبائیں۔ آپ کا نمبر پرائیویٹ رہے گا۔';

  @override
  String chatNothingUnder(String filter) {
    return 'ابھی $filter میں کچھ نہیں ہے۔';
  }

  @override
  String get chatBrowseAds => 'اشتہارات دیکھیں';

  @override
  String get chatSearchHint => 'نام یا اشتہار سے تلاش کریں';

  @override
  String get chatFilterShow => 'دکھائیں';

  @override
  String get chatFilterAbout => 'کس بارے میں';

  @override
  String get chatEverything => 'سب';

  @override
  String chatUnreadCount(String count) {
    return '$count بغیر پڑھے';
  }

  @override
  String get chatBlocked => 'بلاک شدہ';

  @override
  String get chatOfferWaiting => 'ایک آفر آپ کا انتظار کر رہی ہے';

  @override
  String get chatSignInEnded => 'آپ کا سائن اِن ختم ہو گیا ہے۔ چیٹ جاری رکھنے کے لیے دوبارہ لاگ اِن کریں۔';

  @override
  String get chatNoLongerAvailable => 'یہ اب دستیاب نہیں ہے۔ تازہ ترین دیکھنے کے لیے نیچے کھینچیں۔';

  @override
  String chatRiskWarning(String flags) {
    return 'محتاط رہیں: اس میسج میں $flags ہے۔ بات چیت یہیں رکھیں، کبھی پہلے سے پیسے نہ دیں اور کبھی OTP شیئر نہ کریں۔';
  }

  @override
  String get chatAnd => ' اور ';

  @override
  String get chatNotSent => 'نہیں بھیجا گیا · دوبارہ بھیجنے کے لیے ٹیپ کریں';

  @override
  String get chatEdited => 'ترمیم شدہ · ';

  @override
  String get chatSending => 'بھیجا جا رہا ہے';

  @override
  String get chatRead => 'پڑھ لیا';

  @override
  String get chatSent => 'بھیج دیا گیا';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'آپ کی آفر: $amount، $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name کی آفر: $amount، $status';
  }

  @override
  String get chatCounterFromYou => 'آپ کی جوابی آفر';

  @override
  String chatCounterFrom(String name) {
    return '$name کی جوابی آفر';
  }

  @override
  String get chatOfferFromYou => 'آپ کی آفر';

  @override
  String chatOfferFrom(String name) {
    return '$name کی آفر';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day، $time تک کھلی';
  }

  @override
  String chatPhotoSem(String name) {
    return 'تصویر $name';
  }

  @override
  String get chatSavePhoto => 'تصویر محفوظ کریں';

  @override
  String get chatPhotoFailed => 'تصویر لوڈ نہیں ہو سکی';

  @override
  String chatSavedFile(String name) {
    return '$name محفوظ ہو گئی';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name ڈاؤن لوڈ کریں، $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min اور $max کے درمیان۔';
  }

  @override
  String get chatEnterAmount => 'رقم درج کریں۔';

  @override
  String get chatCounterTitle => 'جوابی آفر بھیجیں';

  @override
  String get chatMakeOfferTitle => 'آفر دیں';

  @override
  String chatTheyOffered(String amount) {
    return 'انہوں نے $amount کی آفر دی ہے۔ آپ کتنے میں مانیں گے؟';
  }

  @override
  String get chatOfferIntro => 'بیچنے والا اسے قبول کر سکتا ہے، رد کر سکتا ہے یا جوابی آفر دے سکتا ہے۔';

  @override
  String chatYourOfferLabel(String currency) {
    return 'آپ کی آفر ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اس چیٹ میں $count آفرز باقی ہیں۔',
      one: 'اس چیٹ میں یہ آپ کی آخری آفر ہے۔',
      zero: 'اس چیٹ میں کوئی آفر باقی نہیں ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'جوابی آفر بھیجیں';

  @override
  String get chatSendOffer => 'آفر بھیجیں';

  @override
  String get chatPickReason => 'کوئی وجہ منتخب کریں۔';

  @override
  String get chatTellWrong => 'بتائیں کہ کیا غلط ہے۔';

  @override
  String get chatReportTitle => 'اس چیٹ کی شکایت کریں';

  @override
  String chatReportIntro(String name) {
    return '$name کو نہیں بتایا جائے گا کہ شکایت کس نے کی۔ ہماری ٹیم شکایت والی چیٹس پڑھتی ہے۔';
  }

  @override
  String get chatWhatWrong => 'کیا غلط ہے؟';

  @override
  String get chatAnythingElse => 'کچھ اور بتانا ہے؟ (اختیاری)';

  @override
  String get chatSendReport => 'شکایت بھیجیں';

  @override
  String get authShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get authHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get authCheckMessages => 'اپنے میسجز دیکھیں';

  @override
  String get authResetOnWay => 'اگر کوئی اکاؤنٹ ملتا ہے تو ری سیٹ لنک بھیجا جا رہا ہے۔';

  @override
  String get authOpenResetLink => 'لنک کھول کر نیا پاس ورڈ بنائیں، پھر یہاں لاگ اِن کریں۔';

  @override
  String get authBackToLogin => 'لاگ اِن پر واپس جائیں';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds سیکنڈ میں دوبارہ بھیجیں';
  }

  @override
  String get authSendAgain => 'دوبارہ بھیجیں';

  @override
  String get authForgotTitle => 'اپنا پاس ورڈ بھول گئے؟';

  @override
  String get authForgotBody => 'اپنا ای میل یا موبائل نمبر درج کریں، ہم آپ کو ری سیٹ لنک بھیج دیں گے۔';

  @override
  String get authForgotBodyEmail => 'اپنا ای میل درج کریں، ہم آپ کو ری سیٹ لنک بھیج دیں گے۔';

  @override
  String get authIdentifierLabel => 'ای میل یا موبائل نمبر';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com یا $phone';
  }

  @override
  String get authSendResetLink => 'ری سیٹ لنک بھیجیں';

  @override
  String get authRestored => 'خوش آمدید۔ آپ کا اکاؤنٹ دوبارہ فعال ہو گیا ہے اور اسے حذف کرنے کی درخواست منسوخ ہو گئی ہے۔';

  @override
  String get authWelcomeBack => 'دوبارہ خوش آمدید';

  @override
  String get authLoginPitch => 'نوکری کے لیے درخواست دینے، اسٹاف رکھنے، خریداروں سے چیٹ کرنے اور مفت اشتہار لگانے کے لیے لاگ اِن کریں۔';

  @override
  String get authSignInToContinue => 'آگے بڑھنے کے لیے سائن اِن کریں';

  @override
  String get authForgotLink => 'پاس ورڈ بھول گئے؟';

  @override
  String get authLoggingIn => 'لاگ اِن ہو رہا ہے';

  @override
  String get authLoginWithOtp => 'اس کے بجائے OTP سے لاگ اِن کریں';

  @override
  String get authNewHere => 'پہلی بار آئے ہیں؟';

  @override
  String get authCreateFreeAccount => 'مفت اکاؤنٹ بنائیں';

  @override
  String get authCodeTitle => 'کوڈ سے لاگ اِن کریں';

  @override
  String authCodeBodyEmail(int digits) {
    return 'ہم آپ کے ای میل پر $digits ہندسوں کا کوڈ بھیجیں گے۔ پاس ورڈ کی ضرورت نہیں۔';
  }

  @override
  String authCodeBody(int digits) {
    return 'ہم آپ کے ای میل یا موبائل نمبر پر $digits ہندسوں کا کوڈ بھیجیں گے۔ پاس ورڈ کی ضرورت نہیں۔';
  }

  @override
  String get authSendCode => 'کوڈ بھیجیں';

  @override
  String get authLoginWithPassword => 'اس کے بجائے پاس ورڈ سے لاگ اِن کریں';

  @override
  String get authEnterCode => 'کوڈ درج کریں';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'ہم نے $to پر $digits ہندسوں کا کوڈ بھیجا ہے۔';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'ہم نے آپ کو $digits ہندسوں کا کوڈ بھیجا ہے۔';
  }

  @override
  String get authCode => 'کوڈ';

  @override
  String get authVerifyLogin => 'تصدیق کریں اور لاگ اِن کریں';

  @override
  String get authChecking => 'جانچ ہو رہی ہے';

  @override
  String authResendIn(int seconds) {
    return '$seconds سیکنڈ میں دوبارہ بھیجیں';
  }

  @override
  String get authResendCode => 'کوڈ دوبارہ بھیجیں';

  @override
  String get authUseDifferent => 'کوئی دوسرا ای میل یا نمبر استعمال کریں';

  @override
  String get authPhoneVerified => 'موبائل نمبر کی تصدیق ہو گئی';

  @override
  String get authEmailVerified => 'ای میل کی تصدیق ہو گئی';

  @override
  String get authVerifyContinue => 'تصدیق کریں اور آگے بڑھیں';

  @override
  String get authSendNewCode => 'نیا کوڈ بھیجیں';

  @override
  String get authDoLater => 'یہ بعد میں کریں';

  @override
  String get authSignupPaused => 'نئے سائن اَپ ابھی بند ہیں';

  @override
  String get authSignupPausedBody => 'ابھی نئے اکاؤنٹ نہیں بن سکتے۔ براہ کرم تھوڑی دیر بعد کوشش کریں۔';

  @override
  String get authSignupTitle => 'اپنا مفت اکاؤنٹ بنائیں';

  @override
  String get authSignupBody => 'آپ سب سے پہلے کیا کرنا چاہتے ہیں؟ باقی سب بھی آپ اسی اکاؤنٹ سے کر سکتے ہیں۔';

  @override
  String get authHaveAccount => 'پہلے سے اکاؤنٹ ہے؟';

  @override
  String get authFewDetails => 'کچھ تفصیلات';

  @override
  String authSigningUpAs(String type) {
    return '$type کے طور پر سائن اَپ کر رہے ہیں۔';
  }

  @override
  String get authYourName => 'آپ کا نام';

  @override
  String get authMobileNumber => 'موبائل نمبر';

  @override
  String get authEmail => 'ای میل';

  @override
  String get authCreatingAccount => 'اکاؤنٹ بن رہا ہے';

  @override
  String authStepOf(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get onbSkip => 'چھوڑیں';

  @override
  String get onbGoHome => 'میرے ہوم پر جائیں';

  @override
  String get onbNext => 'اگلا';

  @override
  String get onbGetStarted => 'شروع کریں';

  @override
  String get onbJobsTitle => 'آپ کے قریب نوکریاں، آج ہی';

  @override
  String get onbJobsBody => 'آپ کے شہر میں فل ٹائم اور پارٹ ٹائم نوکریاں۔ ایک ٹیپ میں درخواست دیں اور آجر سے چیٹ کریں۔';

  @override
  String get onbLocalTitle => 'روز کا کام، گھر کے پاس';

  @override
  String get onbLocalBody => 'باورچی، ڈرائیور، الیکٹریشن، ہیلپر: منٹوں میں مقامی کام یا کاریگر تلاش کریں۔';

  @override
  String get onbSellTitle => 'آس پاس خریدیں اور بیچیں';

  @override
  String get onbSellBody => 'جو چیز اب کام کی نہیں اسے بیچیں اور اپنے علاقے کے لوگوں سے اچھی ڈیل پائیں۔';

  @override
  String get onbSafeTitle => 'محفوظ بھی، دلچسپ بھی';

  @override
  String get onbSafeBody => 'تصدیق شدہ بیج دیکھیں، ایپ کے اندر ہی چیٹ کریں، اور گیم کھیل کر پریمیم کے لیے کوائنز کمائیں۔';

  @override
  String get onbWhereTitle => 'آپ کہاں ہیں؟';

  @override
  String get onbWhereBody => 'ہم پہلے آپ کے آس پاس کے اشتہار اور نوکریاں دکھاتے ہیں۔ آپ اسے کبھی بھی بدل سکتے ہیں۔';

  @override
  String get onbSearchCity => 'اپنا شہر تلاش کریں';

  @override
  String onbNoCity(String query) {
    return '“$query” سے کوئی شہر نہیں ملا۔';
  }

  @override
  String get accMobileSaved => 'موبائل نمبر محفوظ ہو گیا';

  @override
  String get accEmailSaved => 'ای میل محفوظ ہو گیا';

  @override
  String get accContactIntro => 'خریدار، آجر اور کاریگر آپ کے نمبر پر آپ سے رابطہ کرتے ہیں۔ آپ دونوں میں سے کسی سے بھی لاگ اِن کر سکتے ہیں۔';

  @override
  String get accMobileSavedBody => 'اس کی تصدیق ہو گئی ہے اور اب یہ آپ کے اکاؤنٹ میں شامل ہے۔';

  @override
  String get accEmailSavedBody => 'اس کی تصدیق ہو گئی ہے اور اب یہ آپ کے اکاؤنٹ میں شامل ہے۔ اگلی بار اس سے لاگ اِن کریں۔';

  @override
  String get accMobileNumber => 'موبائل نمبر';

  @override
  String get accEmail => 'ای میل';

  @override
  String get accNotAddedYet => 'ابھی شامل نہیں کیا گیا';

  @override
  String accContactVerified(String value) {
    return '$value · تصدیق شدہ';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · تصدیق شدہ نہیں';
  }

  @override
  String get accChange => 'تبدیل کریں';

  @override
  String get accAddNumber => 'نمبر شامل کریں';

  @override
  String get accAddEmail => 'ای میل شامل کریں';

  @override
  String get accNewMobileNumber => 'نیا موبائل نمبر';

  @override
  String get accNewEmail => 'نیا ای میل';

  @override
  String accCodeNoteNumber(int n) {
    return 'ہم اس پر $n ہندسوں کا کوڈ بھیجیں گے۔ کوڈ درج کرنے تک آپ کا موجودہ نمبر ہی رہے گا۔';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'ہم اس پر $n ہندسوں کا کوڈ بھیجیں گے۔ کوڈ درج کرنے تک آپ کا موجودہ ای میل ہی رہے گا۔';
  }

  @override
  String get accSendCode => 'کوڈ بھیجیں';

  @override
  String get accSending => 'بھیجا جا رہا ہے';

  @override
  String get accCheckNewNumber => 'اپنا نیا نمبر دیکھیں';

  @override
  String get accCheckNewEmail => 'اپنا نیا ای میل دیکھیں';

  @override
  String accCodeSentTo(int n, String target) {
    return 'ہم نے $target پر $n ہندسوں کا کوڈ بھیجا ہے۔';
  }

  @override
  String get accCode => 'کوڈ';

  @override
  String get accVerifyAndSave => 'تصدیق کریں اور محفوظ کریں';

  @override
  String get accChecking => 'جانچ ہو رہی ہے';

  @override
  String get accUseDifferentNumber => 'دوسرا نمبر استعمال کریں';

  @override
  String get accUseDifferentEmail => 'دوسرا ای میل استعمال کریں';

  @override
  String accResendIn(int seconds) {
    return '$seconds سیکنڈ میں دوبارہ بھیجیں';
  }

  @override
  String get accSendNewCode => 'نیا کوڈ بھیجیں';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'تصدیق کے لیے $word لکھیں۔';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'تصدیق کے لیے $word لکھیں';
  }

  @override
  String get accDeleteForGoodQ => 'کیا آپ اپنا اکاؤنٹ ہمیشہ کے لیے حذف کرنا چاہتے ہیں؟';

  @override
  String get accDeleteForGood => 'اپنا اکاؤنٹ ہمیشہ کے لیے حذف کریں';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days دن', one: '$days دن', zero: '$days دن');
    return 'آپ ہر ڈیوائس سے لاگ آؤٹ ہو جائیں گے۔ منسوخ کرنے کے لیے $_temp0 کے اندر لاگ اِن کریں۔ اس کے بعد اسے واپس نہیں لیا جا سکتا۔';
  }

  @override
  String get accDeleteMyAccount => 'میرا اکاؤنٹ حذف کریں';

  @override
  String get accDeleteScheduled => 'آپ کا اکاؤنٹ حذف ہونے کے لیے طے کر دیا گیا ہے';

  @override
  String accDeleteScheduledBody(String when) {
    return 'آپ ہر جگہ سے لاگ آؤٹ ہو گئے ہیں اور آپ کی پروفائل اور پوسٹس چھپا دی گئی ہیں۔ ارادہ بدل گیا؟ $when سے پہلے لاگ اِن کریں، حذف کرنا منسوخ ہو جائے گا۔';
  }

  @override
  String get accDeleteUndoWindowEnd => 'واپسی کی مدت ختم ہونے';

  @override
  String get accGoToHomePage => 'ہوم پیج پر جائیں';

  @override
  String get accDeleteReadWhat => 'پڑھیں کہ کیا حذف ہوتا ہے اور کیا رکھا جاتا ہے';

  @override
  String get accDeleteBullet1 => 'آپ کی پروفائل، اشتہار اور لوکل نوکری کی پوسٹس فوراً چھپا دی جائیں گی، اور آپ ہر ڈیوائس سے لاگ آؤٹ ہو جائیں گے۔';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days دن', one: '$days دن', zero: '$days دن');
    return 'منسوخ کرنے کے لیے $_temp0 کے اندر لاگ اِن کریں۔ اس کے بعد اسے واپس نہیں لیا جا سکتا۔';
  }

  @override
  String get accDeleteBullet3 => 'پیڈ پلان کی رقم واپس نہیں ہوگی۔';

  @override
  String get accYourPassword => 'آپ کا پاس ورڈ';

  @override
  String get accPasswordAgainEmpty => 'نیا پاس ورڈ دوبارہ لکھیں۔';

  @override
  String get accPasswordMismatch => 'دونوں پاس ورڈ ایک جیسے نہیں ہیں۔';

  @override
  String get accCurrentPasswordEmpty => 'اپنا موجودہ پاس ورڈ درج کریں۔';

  @override
  String get accCurrentPasswordWrong => 'یہ آپ کا موجودہ پاس ورڈ نہیں ہے۔';

  @override
  String get accSetPassword => 'پاس ورڈ بنائیں';

  @override
  String get accChangePassword => 'پاس ورڈ بدلیں';

  @override
  String accPasswordLastChanged(String ago) {
    return 'آخری بار $ago بدلا گیا۔';
  }

  @override
  String get accPasswordIntroChange => 'ایسا پاس ورڈ رکھیں جو آپ کہیں اور استعمال نہیں کرتے۔ باقی ڈیوائسز سے آپ لاگ آؤٹ ہو جائیں گے۔';

  @override
  String get accPasswordIntroSet => 'اپنے ای میل یا نمبر اور اس پاس ورڈ سے لاگ اِن کریں۔';

  @override
  String get accCurrentPassword => 'موجودہ پاس ورڈ';

  @override
  String get accNewPassword => 'نیا پاس ورڈ';

  @override
  String get accPasswordMustDiffer => 'نیا پاس ورڈ موجودہ پاس ورڈ سے مختلف ہونا چاہیے۔';

  @override
  String get accTypeItAgain => 'دوبارہ لکھیں';

  @override
  String get accForgotCurrentPassword => 'موجودہ پاس ورڈ بھول گئے؟';

  @override
  String get accUpdatePassword => 'پاس ورڈ اپ ڈیٹ کریں';

  @override
  String get accSetPasswordButton => 'پاس ورڈ سیٹ کریں';

  @override
  String get accStrongPasswordHas => 'مضبوط پاس ورڈ میں یہ ہونا چاہیے';

  @override
  String accRuleMinChars(int min) {
    return 'کم از کم $min حروف';
  }

  @override
  String get accRuleNumber => 'ایک ہندسہ';

  @override
  String get accRuleSymbol => 'ایک علامت، جیسے ! یا -';

  @override
  String get accPasswordTip => 'تین الگ الگ الفاظ اور ایک ہندسہ، جیسے mango-river-42، مضبوط بھی ہوتے ہیں اور یاد رکھنے میں آسان بھی۔';

  @override
  String get accPasswordChanged => 'پاس ورڈ بدل گیا';

  @override
  String get accPasswordChangedBody => 'اگلی بار لاگ اِن کرتے وقت نیا پاس ورڈ استعمال کریں۔';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دوسری ڈیوائسز',
      one: '$count دوسری ڈیوائس',
      zero: '$count دوسری ڈیوائسز',
    );
    return 'ہم نے آپ کو $_temp0 سے لاگ آؤٹ کر دیا ہے۔';
  }

  @override
  String get accSeeWhereLoggedIn => 'دیکھیں آپ کہاں کہاں لاگ اِن ہیں';

  @override
  String accRuleDone(String label) {
    return '$label: ہو گیا';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: ابھی نہیں';
  }

  @override
  String get accPrivacyHelpShowPhone => 'بند ہونے پر خریدار آپ سے صرف چیٹ پر رابطہ کر سکیں گے';

  @override
  String get accPrivacyHelpShowOnline => 'دوسروں کو چیٹ میں “آن لائن” دکھے گا';

  @override
  String get accPrivacyHelpPersonalisedAds => 'میری سرگرمی کے مطابق متعلقہ اشتہار دکھائیں';

  @override
  String get accPrivacyHelpSearchable => 'آجروں کی تلاش میں آپ کا ریزیومے دکھے گا';

  @override
  String get accPrivacyHelpWhatsapp => 'کوڈ اور اپ ڈیٹس WhatsApp پر، صرف اسے آن کرنے کے بعد';

  @override
  String accSavedAnnounce(String what) {
    return '$what۔ محفوظ ہو گیا۔';
  }

  @override
  String get accNotifIntro => 'منتخب کریں کہ آپ کو کس بارے میں اور کہاں اطلاع ملے۔ تبدیلیاں خود بخود محفوظ ہو جاتی ہیں۔';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$topic، $channel کے ذریعے';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$topic، $channel کے ذریعے آن';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$topic، $channel کے ذریعے آف';
  }

  @override
  String get accSafetyMessagesAlways => 'آپ کے اکاؤنٹ کی حفاظت سے متعلق میسجز، جیسے لاگ اِن کوڈ، ہمیشہ بھیجے جاتے ہیں۔';

  @override
  String get accPrivacyIntro => 'طے کریں کہ دوسروں کو کیا دکھے۔ تبدیلیاں خود بخود محفوظ ہو جاتی ہیں۔';

  @override
  String accOptionOn(String option) {
    return '$option آن';
  }

  @override
  String accOptionOff(String option) {
    return '$option آف';
  }

  @override
  String get accLabelHeadline => 'ہیڈلائن';

  @override
  String get accLabelBio => 'اپنے بارے میں چند سطریں';

  @override
  String get accPhotosOpenFailed => 'آپ کی تصاویر نہیں کھل سکیں۔ دوبارہ کوشش کریں۔';

  @override
  String accPhotoType(String types) {
    return '$types تصویر استعمال کریں۔';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'تصویر زیادہ سے زیادہ $mb MB کی ہو سکتی ہے۔';
  }

  @override
  String get accFileEmpty => 'فائل خالی ہے۔';

  @override
  String get accPhotoSaved => 'تصویر محفوظ ہو گئی';

  @override
  String get accAddPhoto => 'تصویر شامل کریں';

  @override
  String get accChangePhoto => 'تصویر تبدیل کریں';

  @override
  String get accNoMobile => 'موبائل نمبر نہیں ہے';

  @override
  String get accMobileVerified => 'موبائل تصدیق شدہ';

  @override
  String get accMobileNotVerified => 'موبائل تصدیق شدہ نہیں';

  @override
  String get accEmailVerified => 'ای میل تصدیق شدہ';

  @override
  String get accEmailNotVerified => 'ای میل تصدیق شدہ نہیں';

  @override
  String get accProfileUpdated => 'پروفائل اپ ڈیٹ ہو گئی';

  @override
  String get accPersonalDetails => 'ذاتی تفصیلات';

  @override
  String get accFullName => 'پورا نام';

  @override
  String get accCity => 'شہر';

  @override
  String get accTypeYourCity => 'اپنا شہر لکھیں';

  @override
  String get accHeadline => 'ہیڈلائن';

  @override
  String get accHeadlineHint => 'جیسے ڈرائیور، 5 سال · پرانے فون بیچتا ہوں';

  @override
  String get accHeadlineHelp => 'آپ کیا کرتے ہیں، ایک سطر میں۔ یہ ان لوگوں کو دکھتا ہے جن سے آپ چیٹ کرتے ہیں۔';

  @override
  String get accAbout => 'آپ کے بارے میں';

  @override
  String get accAboutHint => 'اپنے بارے میں چند سطریں';

  @override
  String get accUnsavedChanges => 'تبدیلیاں محفوظ نہیں ہوئیں';

  @override
  String get accAllChangesSaved => 'تمام تبدیلیاں محفوظ ہو گئیں';

  @override
  String get accSaveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get accSaving => 'محفوظ ہو رہا ہے';

  @override
  String get accAddMobileHint => 'نمبر شامل کریں تاکہ خریدار، آجر اور کاریگر آپ کو کال کر سکیں';

  @override
  String get accAddEmailHint => 'ای میل شامل کریں تاکہ آپ اس سے لاگ اِن کر سکیں اور اپ ڈیٹس پا سکیں';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system پر $browser';
  }

  @override
  String get accLogOut => 'لاگ آؤٹ کریں';

  @override
  String get accLoggedOutHere => 'اس ڈیوائس سے لاگ آؤٹ ہو گیا';

  @override
  String get accLogOutThisDeviceQ => 'اس ڈیوائس سے لاگ آؤٹ کریں؟';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device سے لاگ آؤٹ کریں؟';
  }

  @override
  String get accLogOutOneBody => 'اسے استعمال کرنے والے کو دوبارہ لاگ اِن کرنا ہوگا۔';

  @override
  String get accDeviceLoggedOut => 'وہ ڈیوائس لاگ آؤٹ ہو گئی۔';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دوسری ڈیوائسز',
      one: '$count دوسری ڈیوائس',
      zero: '$count دوسری ڈیوائسز',
    );
    return '$_temp0 سے لاگ آؤٹ کریں؟';
  }

  @override
  String get accLogOutOthersBody => 'انہیں استعمال کرنے والوں کو دوبارہ لاگ اِن کرنا ہوگا۔ آپ یہاں لاگ اِن رہیں گے۔';

  @override
  String get accLoggedOutOthersDone => 'باقی تمام ڈیوائسز سے لاگ آؤٹ ہو گیا۔';

  @override
  String get accLogOutEverywhereQ => 'ہر جگہ سے لاگ آؤٹ کریں؟';

  @override
  String get accLogOutEverywhereBody => 'ہر ڈیوائس پر، اس پر بھی، دوبارہ لاگ اِن کرنا ہوگا۔';

  @override
  String get accLoggedOutEverywhere => 'ہر جگہ سے لاگ آؤٹ ہو گیا';

  @override
  String get accSessionsIntro => 'کوئی ڈیوائس پہچان میں نہیں آ رہی؟ اسے لاگ آؤٹ کریں اور اپنا پاس ورڈ بدلیں۔';

  @override
  String get accLogOutAllOthers => 'باقی تمام ڈیوائسز سے لاگ آؤٹ کریں';

  @override
  String get accLogOutEverywhere => 'ہر جگہ سے لاگ آؤٹ کریں';

  @override
  String get accActiveNow => 'ابھی فعال';

  @override
  String accLastUsed(String ago) {
    return 'آخری بار $ago استعمال ہوا';
  }

  @override
  String get accThisDevice => 'یہ ڈیوائس';

  @override
  String accLogOutDevice(String device) {
    return '$device سے لاگ آؤٹ کریں';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins کوائنز';
  }

  @override
  String get accEarningPaused => 'آپ کے اکاؤنٹ پر کوائنز کمانا فی الحال رکا ہوا ہے۔';

  @override
  String get accCheckinDuplicate => 'آج کا چیک اِن ہو چکا ہے۔';

  @override
  String get accCheckinNothing => 'ابھی چیک اِن پر کوئی کوائنز نہیں مل رہے۔';

  @override
  String get accEarnCheckin => 'روز چیک اِن کریں۔ لگاتار کرتے رہیں اور بونس پائیں۔';

  @override
  String get accEarnGamePlay => 'لاگ اِن رہتے ہوئے کوئی بھی گیم مکمل کریں۔';

  @override
  String get accEarnGameWin => 'کسی گیم میں نیا لیول پار کریں، یا آج کا گیم کھیلیں۔';

  @override
  String get accEarnGameBadge => 'گیم کا بیج جیتیں۔ ہر بیج پر ایک بار کوائنز ملتے ہیں۔';

  @override
  String get accEarnInvite => 'جب آپ کا دوست آپ کے لنک سے جڑ کر اپنے نمبر کی تصدیق کرے، تب کوائنز ملتے ہیں۔';

  @override
  String get accPlay => 'کھیلیں';

  @override
  String get accSeeGames => 'گیمز دیکھیں';

  @override
  String get accInvite => 'بلائیں';

  @override
  String get accTabEarn => 'کمائیں';

  @override
  String get accTabHistory => 'ہسٹری';

  @override
  String get accTabInvite => 'دوستوں کو بلائیں';

  @override
  String get accRulesNote =>
      'کوائنز پیسے نہیں ہیں۔ انہیں کیش نہیں کرایا جا سکتا اور نہ ہی کسی اور کو بھیجا جا سکتا ہے۔ ہر طریقے سے روز کی مقررہ حد تک ہی کوائنز ملتے ہیں۔';

  @override
  String accRulesNoteExpiry(int days) {
    return 'کوائنز پیسے نہیں ہیں۔ انہیں کیش نہیں کرایا جا سکتا اور نہ ہی کسی اور کو بھیجا جا سکتا ہے، اور کمانے کے $days دن بعد یہ ختم ہو جاتے ہیں، سب سے پرانے پہلے۔ ہر طریقے سے روز کی مقررہ حد تک ہی کوائنز ملتے ہیں۔';
  }

  @override
  String get accPausedBody => 'آپ کے کوائنز آپ کے پاس ہی رہیں گے۔ اگر آپ کو لگتا ہے کہ یہ غلطی ہے تو سپورٹ سے رابطہ کریں۔';

  @override
  String get accWaysToEarn => 'کمانے کے طریقے';

  @override
  String get accNoWaysToEarn => 'ابھی کمانے کا کوئی طریقہ نہیں ہے';

  @override
  String get accNoWaysToEarnBody => 'جلد دوبارہ دیکھیں: کوائنز کمانے کے نئے طریقے آنے والے ہیں۔';

  @override
  String accYourCoinsLabel(String amount) {
    return 'آپ کے کوائنز: $amount';
  }

  @override
  String get accYourCoins => 'آپ کے کوائنز';

  @override
  String accEarnedTotal(String amount) {
    return 'کل $amount کمائے';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'لگاتار $days دن', one: 'لگاتار $days دن', zero: 'لگاتار $days دن');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'اسٹریک شروع کریں';

  @override
  String accStreakLabel(int days, int length) {
    return 'اسٹریک: $length میں سے $days دن';
  }

  @override
  String get accCheckinOff => 'روزانہ چیک اِن ابھی بند ہے۔';

  @override
  String get accCheckedInToday => 'آج چیک اِن ہو گیا';

  @override
  String accCheckinButton(int coins) {
    return 'چیک اِن کریں · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'اسٹریک کے $dayویں دن $coins کوائنز ملتے ہیں۔';
  }

  @override
  String get accPerBadge => 'ہر بیج پر';

  @override
  String accUsedToday(int used, int cap) {
    return 'آج $cap میں سے $used';
  }

  @override
  String get accDoneToday => 'آج ہو گیا';

  @override
  String get accNoCoinsYet => 'ابھی کوئی کوائنز نہیں';

  @override
  String get accNoCoinsYetBody => 'اپنے پہلے کوائنز کمانے کے لیے آج چیک اِن کریں، کوئی گیم کھیلیں یا کسی دوست کو بلائیں۔';

  @override
  String get accCoins => 'کوائنز';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site ٹیم کی طرف سے';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'ہر اُس دوست کے لیے $coins کوائنز جو آپ کے لنک سے جڑ کر $days دن کے اندر اپنے موبائل نمبر کی تصدیق کرے۔';
  }

  @override
  String get accInvitePaused => 'دوستوں کو بلانے کا انعام ابھی رکا ہوا ہے۔ دوست پھر بھی آپ کے لنک سے جڑ سکتے ہیں۔';

  @override
  String get accYourInvites => 'آپ کے بلائے ہوئے دوست';

  @override
  String get accNoInvites => 'ابھی کوئی نہیں۔ جو دوست آپ کے لنک سے جڑیں گے وہ یہاں دکھیں گے۔';

  @override
  String accInviteJoined(String ago) {
    return '$ago جڑے';
  }

  @override
  String get accInviteWaiting => 'ان کے نمبر کی تصدیق کا انتظار ہے';

  @override
  String accInviteShareText(String site, String link) {
    return 'میں $site پر اپنے آس پاس نوکریاں، گھر اور اچھی ڈیلز ڈھونڈتا ہوں۔ یہ مفت ہے۔ میرے لنک سے جڑیں: $link';
  }

  @override
  String get accLinkCopied => 'لنک کاپی ہو گیا';

  @override
  String get accCouldNotOpen => 'یہ کھل نہیں سکا۔ اس کے بجائے لنک کاپی کر لیں۔';

  @override
  String accInviteCode(String code) {
    return 'کوڈ $code';
  }

  @override
  String get accCopied => 'کاپی ہو گیا';

  @override
  String get accCopy => 'کاپی';

  @override
  String accJoinMeOn(String site) {
    return '$site پر میرے ساتھ جڑیں';
  }

  @override
  String get jobsApplyTitle => 'درخواست دیں';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'صرف $role اکاؤنٹ سے درخواست دی جا سکتی ہے';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'آپ نے $role کے طور پر سائن اِن کیا ہے۔';
  }

  @override
  String jobsResumeType(String types) {
    return '$types فائل ہی لگائیں۔';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'فائل زیادہ سے زیادہ $mb MB کی ہو سکتی ہے۔';
  }

  @override
  String get jobsResumeEmpty => 'فائل خالی ہے۔';

  @override
  String get jobsApplicationSent => 'درخواست بھیج دی گئی';

  @override
  String get jobsAnswerThis => 'اس سوال کا جواب دیں۔';

  @override
  String get jobsResume => 'ریزیومے';

  @override
  String jobsUploadingFile(String name) {
    return '$name اپ لوڈ ہو رہا ہے';
  }

  @override
  String get jobsUploadResume => 'ریزیومے اپ لوڈ کریں (اختیاری)';

  @override
  String get jobsCoverNoteName => 'کور نوٹ';

  @override
  String get jobsCoverNoteLabel => 'کور نوٹ (اختیاری)';

  @override
  String get jobsCoverNoteHint => 'آپ اس نوکری کے لیے موزوں کیوں ہیں؟';

  @override
  String get jobsSendApplication => 'درخواست بھیجیں';

  @override
  String get jobsSending => 'بھیجا جا رہا ہے';

  @override
  String get jobsYourAnswerName => 'آپ کا جواب';

  @override
  String get jobsYes => 'ہاں';

  @override
  String get jobsNo => 'نہیں';

  @override
  String get jobsVerifiedCompany => 'تصدیق شدہ کمپنی';

  @override
  String get jobsClosed => 'بند';

  @override
  String jobsAppliedCount(int count) {
    return '$count نے درخواست دی';
  }

  @override
  String get jobsLocation => 'مقام';

  @override
  String get jobsJobType => 'نوکری کی قسم';

  @override
  String get jobsWorkMode => 'کام کا طریقہ';

  @override
  String get jobsExperience => 'تجربہ';

  @override
  String get jobsEducation => 'تعلیم';

  @override
  String get jobsOpenings => 'اسامیاں';

  @override
  String get jobsHiring => 'بھرتی';

  @override
  String get jobsNoLongerTaking => 'اب درخواستیں نہیں لی جا رہیں';

  @override
  String get jobsSkills => 'مہارتیں';

  @override
  String get jobsAboutJob => 'نوکری کے بارے میں';

  @override
  String get jobsRequirements => 'ضروریات';

  @override
  String get jobsResponsibilities => 'ذمہ داریاں';

  @override
  String get jobsPerks => 'آپ کو کیا ملے گا';

  @override
  String get jobsDocuments => 'ساتھ لانے والے کاغذات';

  @override
  String get jobsDocumentsNote => 'انہیں انٹرویو یا جوائننگ پر دکھائیں۔ اس سے پہلے کاپی نہ بھیجیں اور پیسے نہ دیں۔';

  @override
  String get jobsInterviewSteps => 'انٹرویو کیسے ہوگا';

  @override
  String get jobsBenefits => 'فوائد';

  @override
  String get jobsSimilarJobs => 'ملتی جلتی نوکریاں';

  @override
  String get jobsSaved => 'نوکری محفوظ ہو گئی';

  @override
  String get jobsRemovedFromSaved => 'محفوظ کردہ سے ہٹا دیا';

  @override
  String get jobsRemoveFromSaved => 'محفوظ کردہ سے ہٹائیں';

  @override
  String get jobsSaveJob => 'نوکری محفوظ کریں';

  @override
  String get jobsApplyNow => 'ابھی درخواست دیں';

  @override
  String get jobsApplicationsClosed => 'درخواستیں بند ہیں';

  @override
  String get jobsFindNext => 'اپنی اگلی نوکری تلاش کریں';

  @override
  String get jobsSearchHint => 'نوکری کا نام، ہنر یا کمپنی';

  @override
  String get jobsClearSearch => 'تلاش صاف کریں';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count نوکریاں', one: '$count نوکری', zero: '$count نوکریاں');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'کوئی نوکری نہیں ملی';

  @override
  String get jobsNoMatchBody => 'کم فلٹر لگائیں یا کچھ اور تلاش کریں۔';

  @override
  String get jobsAppsForSeekers => 'درخواستیں صرف نوکری تلاش کرنے والوں کے لیے ہیں';

  @override
  String get jobsAppsForSeekersBody =>
      'آپ نے بزنس اکاؤنٹ سے سائن اِن کیا ہے۔ اپنی درخواستیں دیکھنے کے لیے نوکری تلاش کرنے والے اکاؤنٹ سے لاگ اِن کریں۔';

  @override
  String get jobsTrackEvery => 'جن نوکریوں پر درخواست دی، سب کی خبر یہاں رکھیں';

  @override
  String get jobsAll => 'سب';

  @override
  String get jobsNothingInList => 'اس فہرست میں کچھ نہیں ہے';

  @override
  String get jobsTryAnotherStage => 'کوئی اور مرحلہ منتخب کریں۔';

  @override
  String get jobsNoApplications => 'ابھی کوئی درخواست نہیں';

  @override
  String get jobsNoApplicationsBody => 'کسی نوکری کے لیے درخواست دیں اور ہر قدم یہاں دیکھیں: دیکھی گئی، شارٹ لسٹ، انٹرویو، نوکری مل گئی۔';

  @override
  String get jobsFindJobs => 'نوکریاں تلاش کریں';

  @override
  String get jobsMyApplications => 'میری درخواستیں';

  @override
  String get jobsWithdrawQ => 'اپنی درخواست واپس لینی ہے؟';

  @override
  String jobsWithdrawBody(String title) {
    return 'پھر $title کے لیے آپ پر غور نہیں کیا جائے گا۔ اسے واپس نہیں بدلا جا سکتا۔';
  }

  @override
  String get jobsKeepIt => 'رہنے دیں';

  @override
  String get jobsWithdraw => 'واپس لیں';

  @override
  String get jobsWithdrawn => 'درخواست واپس لے لی گئی';

  @override
  String get jobsRejectedNote => 'اس بار انتخاب نہیں ہوا۔ آجر نے دوسرے امیدواروں کو چنا ہے۔';

  @override
  String get jobsWithdrewNote => 'آپ نے یہ درخواست واپس لے لی ہے۔';

  @override
  String jobsAppliedAgo(String ago) {
    return 'درخواست دی: $ago';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return 'اپ ڈیٹ: $ago';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'مرحلہ: $stage';
  }

  @override
  String get companyCity => 'شہر';

  @override
  String get companyTypeCity => 'شہر کا نام لکھیں';

  @override
  String companyClearFilter(String label) {
    return '$label ہٹائیں';
  }

  @override
  String get companyIntro => 'کمپنیوں کی پروفائل اور کھلی نوکریاں۔ براہ راست درخواست دیں، بالکل مفت۔';

  @override
  String get companyNameHint => 'کمپنی کا نام';

  @override
  String get companyIndustry => 'صنعت';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کمپنیاں ملیں',
      one: '$count کمپنی ملی',
      zero: '$count کمپنیاں ملیں',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'ابھی بھرتی کرنے والی کمپنیاں';

  @override
  String get companiesNoMatch => 'کوئی کمپنی نہیں ملی';

  @override
  String get companiesNoneYet => 'ابھی کوئی کمپنی نہیں';

  @override
  String get companiesNoMatchBody => 'چھوٹا نام لکھیں یا کم فلٹر لگائیں۔';

  @override
  String get companiesNoneYetBody => 'کمپنیاں جڑتے ہی یہاں دکھیں گی۔';

  @override
  String get companiesClearAll => 'سارے فلٹر ہٹائیں';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھلی نوکریاں',
      one: '$count کھلی نوکری',
      zero: '$count کھلی نوکریاں',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'کمپنی';

  @override
  String companyCouldNotOpen(String url) {
    return '$url نہیں کھل سکا';
  }

  @override
  String get companySize => 'کمپنی کا سائز';

  @override
  String get companyFounded => 'قائم';

  @override
  String get companyHeadquarters => 'صدر دفتر';

  @override
  String get companyType => 'قسم';

  @override
  String get companyWebsite => 'ویب سائٹ';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نوکریاں پوسٹ کیں',
      one: '$count نوکری پوسٹ کی',
      zero: '$count نوکریاں پوسٹ کیں',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name کے بارے میں';
  }

  @override
  String companyNoDescription(String name) {
    return '$name نے ابھی تک کوئی تفصیل شامل نہیں کی ہے۔';
  }

  @override
  String get companyMission => 'مشن';

  @override
  String get companyBenefits => 'فوائد';

  @override
  String companyJobsAt(String name) {
    return '$name میں نوکریاں';
  }

  @override
  String get companyNoOpenJobs => 'ابھی کوئی کھلی نوکری نہیں';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name کی نئی نوکریاں یہاں اور نوکریوں والے پیج پر دکھیں گی۔';
  }

  @override
  String get companyBrowseAllJobs => 'تمام نوکریاں براؤز کریں';

  @override
  String blogMinRead(int n) {
    return '$n منٹ میں پڑھیں';
  }

  @override
  String get blogAll => 'سب';

  @override
  String get blogIntro => 'نوکری کی تلاش، پیسے اور روز کے کام سے متعلق کام کی باتیں۔';

  @override
  String get blogSearchHint => 'بلاگ میں تلاش کریں';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count پوسٹس', one: '$count پوسٹ', zero: '$count پوسٹس');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'بلاگ';

  @override
  String get blogEmptyTitle => 'یہاں ابھی کوئی پوسٹ نہیں';

  @override
  String blogEmptySearch(String q) {
    return '“$q” کے لیے کچھ نہیں ملا۔ چھوٹا لفظ آزمائیں یا کوئی کیٹیگری دیکھیں۔';
  }

  @override
  String get blogEmptyBody => 'کوئی کیٹیگری دیکھیں یا ساری پوسٹس دیکھیں۔';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار پڑھا گیا',
      one: '$count بار پڑھا گیا',
      zero: '$count بار پڑھا گیا',
    );
    return '$_temp0';
  }

  @override
  String get blogFaq => 'اکثر پوچھے جانے والے سوالات';

  @override
  String get blogWrittenBy => 'مصنف';

  @override
  String get blogReadNext => 'آگے پڑھیں';

  @override
  String get gamesIntro => 'دماغ، الفاظ، یادداشت اور معلوماتِ عامہ کے مفت گیمز۔ جیسے جیسے آگے بڑھیں گے، لیول مشکل ہوتے جائیں گے۔';

  @override
  String get gamesAll => 'سارے گیمز';

  @override
  String get gamesTitle => 'گیمز';

  @override
  String get gamesEmptyTitle => 'یہاں ابھی کوئی گیم نہیں';

  @override
  String get gamesEmptyBody => 'کوئی اور کیٹیگری دیکھیں۔';

  @override
  String get gamesCoins => 'کوائنز';

  @override
  String get gamesDayStreak => 'دن کی اسٹریک';

  @override
  String get gamesPlayToday => 'اسٹریک برقرار رکھنے کے لیے آج کھیلیں';

  @override
  String get gamesBestStreak => 'سب سے لمبی اسٹریک';

  @override
  String get gamesPlays => 'بار کھیلا';

  @override
  String get gamesGuestPitch => 'اسٹریک برقرار رکھنے، کوائنز کمانے اور لیڈر بورڈ میں آنے کے لیے لاگ اِن کریں۔';

  @override
  String gamesDaily(String date) {
    return 'آج کا چیلنج · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count بار کھیلا گیا';
  }

  @override
  String gamesBest(String score) {
    return 'بہترین $score';
  }

  @override
  String get gamesGame => 'گیم';

  @override
  String get gamesSeeAll => 'سارے گیمز دیکھیں';

  @override
  String gamesYourBest(String score) {
    return 'آپ کا بہترین $score';
  }

  @override
  String get gamesNotAvailable => 'یہ گیم ابھی دستیاب نہیں ہے';

  @override
  String get gamesTryAnother => 'ابھی کوئی دوسرا گیم کھیلیں۔';

  @override
  String get gamesPlay => 'کھیلیں';

  @override
  String get gamesOpensInTab => 'ایپ کے اندر ہی براؤزر ٹیب میں کھلے گا۔';

  @override
  String get toolsCouldNotOpenPage => 'یہ پیج نہیں کھل سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get toolsTool => 'ٹول';

  @override
  String get toolsSeeAll => 'سارے ٹولز دیکھیں';

  @override
  String get toolsNotAvailable => 'یہ ٹول ابھی دستیاب نہیں ہے';

  @override
  String get toolsNotAvailableBody => 'اسے اپ ڈیٹ کیا جا رہا ہے۔ ابھی کوئی دوسرا ٹول استعمال کریں۔';

  @override
  String get toolsOpen => 'ٹول کھولیں';

  @override
  String get toolsAllChip => 'سب';

  @override
  String get toolsIntro => 'کیلکولیٹر، کنورٹر، ٹیکسٹ، تصویر اور ڈیولپر ٹولز۔ سائن اَپ کی ضرورت نہیں۔';

  @override
  String get toolsSearchHint => 'ٹولز تلاش کریں، جیسے EMI یا GST';

  @override
  String get toolsMostUsed => 'سب سے زیادہ استعمال ہونے والے';

  @override
  String toolsResultsFor(String term) {
    return '“$term” کے نتائج';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” کے نتائج · $count';
  }

  @override
  String get toolsAll => 'سارے ٹولز';

  @override
  String toolsAllCount(int count) {
    return 'سارے ٹولز · $count';
  }

  @override
  String get toolsTitle => 'مفت ٹولز';

  @override
  String get toolsEmptyTitle => 'یہاں کوئی ٹول نہیں';

  @override
  String toolsEmptySearch(String term) {
    return '“$term” کے لیے ابھی کوئی ٹول نہیں ہے۔ کوئی اور لفظ آزمائیں یا کوئی کیٹیگری دیکھیں۔';
  }

  @override
  String get toolsEmptyBody => 'اس کے بجائے کوئی کیٹیگری دیکھیں۔';

  @override
  String toolsUseCount(String count) {
    return '$count بار استعمال ہوا';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url نہیں کھل سکا';
  }

  @override
  String get infoOfficialSource => 'سرکاری ذریعہ';

  @override
  String infoGovNotice(String site) {
    return '$site ایک نجی پلیٹ فارم ہے اور کسی بھی سرکاری ادارے کی نمائندگی نہیں کرتا۔ یہ معلومات صرف عام رہنمائی کے لیے ہیں؛ تازہ قواعد کے لیے سرکاری ذریعہ ضرور دیکھیں۔';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'سرکاری ذریعہ: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'دستبرداری اور تمام سرکاری ذرائع';

  @override
  String get homeSearch => 'تلاش کریں';

  @override
  String get homeNotifications => 'اطلاعات';

  @override
  String homeNotificationsUnread(int count) {
    return 'اطلاعات، $count بغیر پڑھی';
  }

  @override
  String get homeGuestTitle => 'آپ کے آس پاس نوکریاں، گھر اور اچھی ڈیلز';

  @override
  String homeGoodMorning(String name) {
    return 'صبح بخیر، $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'آداب، $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'شام بخیر، $name';
  }

  @override
  String get homeWhatsNew => 'دیکھیے آج کیا نیا ہے۔';

  @override
  String homeWhatsNewIn(String city) {
    return 'دیکھیے آج $city میں آپ کے لیے کیا نیا ہے۔';
  }

  @override
  String get homeLatestJobs => 'نئی نوکریاں';

  @override
  String homeJobsIn(String city) {
    return '$city میں نوکریاں';
  }

  @override
  String get homeAllJobs => 'ساری نوکریاں';

  @override
  String get homeFreshAds => 'نئے اشتہار';

  @override
  String get homeFreshAdsNear => 'آپ کے آس پاس کے نئے اشتہار';

  @override
  String get homeSeeAll => 'سب دیکھیں';

  @override
  String get homePickCity => 'شہر منتخب کریں';

  @override
  String get homeOneAccount => 'ایک مفت اکاؤنٹ';

  @override
  String get homeOneAccountBody => 'نوکریوں کے لیے درخواست دیں، اشتہار محفوظ کریں اور بیچنے والوں سے چیٹ کریں۔';

  @override
  String get homeNothingYet => 'یہاں ابھی کچھ نہیں ہے';

  @override
  String get homeHeroLine1 => 'کام بھی۔';

  @override
  String get homeHeroLine2 => 'سامان بھی۔';

  @override
  String get homeHeroLine3 => 'سب پاس میں۔';

  @override
  String get homeHeroSub => 'آپ کے آس پاس کی نوکریاں، روز کا کام اور اچھی ڈیلز۔';

  @override
  String get homeSearchHint => 'گھر، نوکری، کار، فون تلاش کریں…';

  @override
  String get homeExplore => 'کیٹیگری کے حساب سے دیکھیں';

  @override
  String get homeLocalWork => 'آج کا کام: روز کا کام';

  @override
  String get homeAllLocalWork => 'سارا لوکل کام';

  @override
  String get homeTrustTitle => 'بھارت کا بھروسے مند لوکل بازار';

  @override
  String get homeTrust1Title => 'تصدیق شدہ لوگ';

  @override
  String get homeTrust1 => 'ہر پوسٹ پر جانچے گئے فون نمبر اور کمپنیاں نشان زد ہوتی ہیں۔';

  @override
  String get homeTrust2Title => 'نمبر دیے بغیر چیٹ';

  @override
  String get homeTrust2 => 'پہلے QuikJob کے اندر بات کریں؛ نمبر تبھی دیں جب آپ چاہیں۔';

  @override
  String get homeTrust3Title => 'پوسٹ کرنا ہمیشہ مفت';

  @override
  String get homeTrust3 => 'نوکری، روز کا کام اور اشتہار، ایک منٹ میں بغیر کسی خرچ کے۔';

  @override
  String get tfTitle => 'دو مرحلہ تصدیق';

  @override
  String get tfAppBody => 'اپنی آتھینٹیکیٹر ایپ کھولیں اور اس اکاؤنٹ کے لیے دکھ رہا 6 ہندسوں کا کوڈ درج کریں۔';

  @override
  String get tfBackupBody => 'اسے آن کرتے وقت محفوظ کیے گئے بیک اپ کوڈز میں سے ایک درج کریں۔ ہر کوڈ ایک ہی بار چلتا ہے۔';

  @override
  String get tfAppLabel => 'ایپ والا کوڈ';

  @override
  String get tfBackupLabel => 'بیک اپ کوڈ';

  @override
  String get tfUseBackup => 'فون کھو گیا؟ بیک اپ کوڈ استعمال کریں';

  @override
  String get tfUseApp => 'اس کے بجائے آتھینٹیکیٹر ایپ استعمال کریں';

  @override
  String get tfExpiredTitle => 'دوبارہ سائن اِن کریں';

  @override
  String get tfExpiredBody => 'اس سائن اِن میں بہت دیر ہوئی یا کئی بار غلط کوڈ ڈالا گیا۔ نیا موقع پانے کے لیے اپنی تفصیلات دوبارہ درج کریں۔';

  @override
  String get tfBackToLogin => 'لاگ اِن پر واپس جائیں';

  @override
  String get valSecondFactor => 'آتھینٹیکیٹر ایپ کا 6 ہندسوں کا کوڈ یا بیک اپ کوڈ درج کریں۔';

  @override
  String get valTotp => 'ایپ کا 6 ہندسوں کا کوڈ درج کریں۔';

  @override
  String get tfPitch => 'ہر لاگ اِن پر آپ کے فون کا ایک کوڈ، تاکہ صرف پاس ورڈ سے کوئی اندر نہ آ سکے۔';

  @override
  String get tfOnTitle => 'دو مرحلہ تصدیق آن ہے';

  @override
  String get tfOffTitle => 'دو مرحلہ تصدیق آف ہے';

  @override
  String get tfOffBody =>
      'کسی مفت آتھینٹیکیٹر ایپ سے اسے آن کریں۔ اگر کسی کو آپ کا پاس ورڈ پتا چل بھی جائے تو آپ کے فون کے بغیر وہ لاگ اِن نہیں کر سکے گا۔';

  @override
  String get tfUnavailable => 'دو مرحلہ تصدیق ابھی دستیاب نہیں ہے۔ براہ کرم کچھ دیر بعد دوبارہ دیکھیں۔';

  @override
  String get tfTurnOn => 'آن کریں';

  @override
  String get tfTurnOff => 'آف کریں';

  @override
  String get tfTurnedOff => 'دو مرحلہ تصدیق آف ہو گئی۔';

  @override
  String get tfAppRow => 'آتھینٹیکیٹر ایپ';

  @override
  String tfOnSince(String when) {
    return '$when آن کیا۔ ہر لاگ اِن پر اس کا کوڈ مانگا جاتا ہے۔';
  }

  @override
  String get tfBackupRow => 'بیک اپ کوڈز';

  @override
  String tfCodesLeft(int n) {
    return '$n غیر استعمال شدہ کوڈ باقی ہیں۔';
  }

  @override
  String get tfNoneLeft => 'کوئی کوڈ باقی نہیں۔ ابھی نئے کوڈ لیں۔';

  @override
  String get tfNewCodes => 'نئے بیک اپ کوڈز';

  @override
  String get tfOffWarning => 'تب آپ کا اکاؤنٹ صرف پاس ورڈ یا لاگ اِن کوڈ سے محفوظ رہے گا۔';

  @override
  String get tfSetupTitle => 'اپنی آتھینٹیکیٹر ایپ سیٹ کریں';

  @override
  String get tfStep1 => 'ایک آتھینٹیکیٹر ایپ انسٹال کریں';

  @override
  String get tfStep1Body => 'Google Authenticator، Microsoft Authenticator یا Authy، Play Store اور App Store پر مفت۔';

  @override
  String tfStep2(String site) {
    return 'ایپ میں $site شامل کریں';
  }

  @override
  String get tfStep2Body => 'ایپ کھولنے کے لیے بٹن دبائیں۔ اگر نہ کھلے تو کی کاپی کر کے ایپ میں خود شامل کریں۔';

  @override
  String get tfOpenApp => 'آتھینٹیکیٹر ایپ میں کھولیں';

  @override
  String get tfNoApp => 'کوئی آتھینٹیکیٹر ایپ نہیں ملی۔ Play Store سے ایک انسٹال کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get tfKeyLabel => 'کی';

  @override
  String get tfCopyKey => 'کی کاپی کریں';

  @override
  String get tfKeyCopied => 'کی کاپی ہو گئی';

  @override
  String get tfStep3 => 'ایپ میں دکھ رہا 6 ہندسوں کا کوڈ درج کریں';

  @override
  String get tfSaveTitle => 'اپنے بیک اپ کوڈز محفوظ کریں';

  @override
  String get tfSaveBody =>
      'اگر فون کھو جائے تو ان میں سے ہر کوڈ سے ایک بار لاگ اِن کر سکتے ہیں۔ انہیں کسی محفوظ جگہ رکھیں، جیسے پاس ورڈ مینیجر یا پرنٹ کی ہوئی کاپی۔ یہ دوبارہ نہیں دکھائے جائیں گے۔';

  @override
  String get tfCopyAll => 'سب کاپی کریں';

  @override
  String get tfCodesCopied => 'بیک اپ کوڈز کاپی ہو گئے';

  @override
  String get tfSaved => 'میں نے محفوظ کر لیے';

  @override
  String get tfConfirmOffTitle => 'دو مرحلہ تصدیق آف کریں';

  @override
  String get tfConfirmOffBody => 'یہ یقینی بنانے کے لیے کہ یہ آپ ہی ہیں، آتھینٹیکیٹر ایپ کا کوڈ یا بیک اپ کوڈ درج کریں۔';

  @override
  String get tfConfirmNewTitle => 'نئے بیک اپ کوڈز لیں';

  @override
  String get tfConfirmNewBody => 'آپ کے پرانے بیک اپ کوڈز کام کرنا بند کر دیں گے۔ آتھینٹیکیٹر ایپ کا کوڈ یا اپنا کوئی بیک اپ کوڈ درج کریں۔';

  @override
  String get tfConfirmLabel => 'ایپ کوڈ یا بیک اپ کوڈ';

  @override
  String pnTitle(int percent) {
    return 'آپ کی پروفائل $percent% مکمل ہے';
  }

  @override
  String pnNext(String step) {
    return 'اگلا قدم: $step';
  }

  @override
  String get pnNotNow => 'ابھی نہیں';

  @override
  String get pnFinish => 'اپنی پروفائل مکمل کریں';

  @override
  String get pnPhone => 'اپنے موبائل نمبر کی تصدیق کریں';

  @override
  String get pnPhoneHint => 'خریدار اور آجر تصدیق شدہ نمبر پر بھروسہ کرتے ہیں۔';

  @override
  String get pnPhoto => 'پروفائل تصویر لگائیں';

  @override
  String get pnPhotoHint => 'تصویر سے چیٹ زیادہ بھروسے مند لگتی ہے۔';

  @override
  String get pnCity => 'اپنا شہر منتخب کریں';

  @override
  String get pnCityHint => 'ہم پہلے آپ کے آس پاس کی نوکریاں اور اشتہار دکھاتے ہیں۔';

  @override
  String get pnHeadline => 'ہیڈلائن شامل کریں';

  @override
  String get pnHeadlineHint => 'ایک سطر، جیسے “ڈرائیور، 5 سال”۔';

  @override
  String get pnAbout => 'اپنے بارے میں چند سطریں لکھیں';

  @override
  String get pnAboutHint => 'آپ کا کام، ہنر یا آپ کیا بیچتے ہیں۔';

  @override
  String get pnEmail => 'اپنے ای میل کی تصدیق کریں';

  @override
  String get pnEmailHint => 'اپ ڈیٹس کے لیے اور اکاؤنٹ واپس پانے کے لیے۔';

  @override
  String get pnPassword => 'پاس ورڈ بنائیں';

  @override
  String get pnPasswordHint => 'کوڈ کا انتظار کیے بغیر لاگ اِن کریں۔';

  @override
  String get accTabShop => 'خرچ کریں';

  @override
  String get shopTitle => 'اپنے کوائنز خرچ کریں';

  @override
  String get shopIntro => 'کوائنز سے ایپ میں کچھ دنوں کے لیے خاص سہولتیں ملتی ہیں۔ ان کی کوئی مالی قیمت نہیں ہے۔';

  @override
  String shopBalance(String coins) {
    return 'آپ کے پاس $coins کوائنز ہیں';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days دن', one: '$days دن', zero: '$days دن');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price کوائنز';
  }

  @override
  String shopUse(String price) {
    return '$price کوائنز لگائیں';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: '$coins کوائنز اور چاہییں',
      one: '$coins کوائن اور چاہیے',
      zero: '$coins کوائنز اور چاہییں',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'ابھی دکان میں کچھ نہیں ہے';

  @override
  String get shopEmptyBody => 'تھوڑی دیر بعد دیکھیں۔';

  @override
  String get shopOnNow => 'ابھی آن';

  @override
  String shopAdFreeUntil(String date) {
    return '$date تک کوئی اشتہار نہیں دکھے گا';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'بوسٹ: $title، $date تک';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price کوائنز خرچ کریں؟';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$name، $days کے لیے۔';
  }

  @override
  String shopConfirmAd(String title) {
    return 'اشتہار: $title';
  }

  @override
  String get shopConfirmNote => 'خرچ کیے گئے کوائنز واپس نہیں ملتے۔';

  @override
  String get shopSpend => 'کوائنز خرچ کریں';

  @override
  String shopDoneBoost(String date) {
    return 'آپ کا اشتہار $date تک بوسٹ ہے۔';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date تک کوئی اشتہار نہیں دکھے گا۔';
  }

  @override
  String get shopPickAd => 'بوسٹ کے لیے اشتہار منتخب کریں';

  @override
  String get shopNoLiveAds => 'کوئی لائیو اشتہار نہیں';

  @override
  String get shopNoLiveAdsBody => 'صرف لائیو اشتہار ہی بوسٹ ہو سکتا ہے۔ پہلے ایک پوسٹ کریں۔';

  @override
  String shopBoosting(String title) {
    return 'بوسٹ ہوگا: $title';
  }

  @override
  String get shopPickAnother => 'دوسرا منتخب کریں';

  @override
  String get adsBoost => 'بوسٹ کریں';

  @override
  String adsBoostedUntil(String date) {
    return '$date تک بوسٹ';
  }

  @override
  String get adsFeatured => 'نمایاں';

  @override
  String accSpentAgo(String ago) {
    return 'دکان میں خرچ · $ago';
  }

  @override
  String get alertsJobTitle => 'جاب الرٹس';

  @override
  String get alertsAdTitle => 'محفوظ کردہ تلاشیں';

  @override
  String get alertsCreate => 'الرٹ بنائیں';

  @override
  String get alertsSaveSearch => 'تلاش محفوظ کریں';

  @override
  String get alertsCreateJobTitle => 'جاب الرٹ بنائیں';

  @override
  String get alertsSaveSearchTitle => 'یہ تلاش محفوظ کریں';

  @override
  String get alertsJobHint => 'ان فلٹرز سے ملتی نئی نوکریاں آنے پر ہم آپ کو بتائیں گے۔';

  @override
  String get alertsAdHint => 'اس تلاش سے ملتے نئے اشتہار آنے پر ہم آپ کو بتائیں گے۔';

  @override
  String get alertsNameLabel => 'نام';

  @override
  String get alertsNameField => 'نام';

  @override
  String get alertsHowOftenLabel => 'کتنی بار';

  @override
  String get alertsJobCreated => 'جاب الرٹ بن گیا';

  @override
  String get alertsSearchSaved => 'تلاش محفوظ ہو گئی';

  @override
  String get alertsAllJobs => 'تمام نوکریاں';

  @override
  String get alertsAllAds => 'تمام اشتہار';

  @override
  String get alertsForSeekers => 'جاب الرٹس نوکری تلاش کرنے والوں کے لیے ہیں';

  @override
  String get alertsForSeekersBody => 'آپ بزنس اکاؤنٹ سے سائن اِن ہیں۔ جاب الرٹس پانے کے لیے نوکری تلاش کرنے والے اکاؤنٹ سے لاگ اِن کریں۔';

  @override
  String get alertsJobEmpty => 'ابھی کوئی جاب الرٹ نہیں';

  @override
  String get alertsJobEmptyBody => 'نوکریاں تلاش کریں، پھر “الرٹ بنائیں” دبائیں۔ نئی نوکریاں ملنے پر ہم آپ کو بتائیں گے۔';

  @override
  String get alertsAdEmpty => 'کوئی محفوظ کردہ تلاش نہیں';

  @override
  String get alertsAdEmptyBody => 'اشتہار تلاش کریں، پھر “تلاش محفوظ کریں” دبائیں۔ کچھ نیا ملنے پر ہم آپ کو بتائیں گے۔';

  @override
  String get alertsSearchAds => 'اشتہار تلاش کریں';

  @override
  String alertsLastSent(String date) {
    return 'آخری الرٹ $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date کو محفوظ کیا';
  }

  @override
  String alertsOnFor(String name) {
    return '$name کے الرٹس';
  }

  @override
  String alertsDelete(String name) {
    return '$name حذف کریں';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” حذف کریں؟';
  }

  @override
  String get alertsDeleteBody => 'اس کے الرٹس آنا بند ہو جائیں گے۔';

  @override
  String get alertsDeleted => 'حذف ہو گیا';

  @override
  String get alertsJobMatches => 'ملتی جلتی نوکریاں';

  @override
  String get alertsAdMatches => 'ملتے جلتے اشتہار';

  @override
  String get alertsNoMatches => 'ابھی کچھ نہیں ملا';

  @override
  String get alertsNoMatchesBody => 'کچھ نیا آنے پر ہم آپ کو بتائیں گے۔';

  @override
  String get jobsNeverPay => 'نوکری پانے کے لیے کبھی پیسے نہ دیں۔ اصلی آجر فیس، ڈپازٹ یا یونیفارم کے پیسے نہیں مانگتے۔';

  @override
  String get gamesEarnTitle => 'کھیلیں اور کوائنز کمائیں';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'ہر مکمل گیم پر +$coins کوائنز (دن میں $cap گیمز تک)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'نیا لیول یا روزانہ چیلنج پورا کرنے پر +$coins کوائنز';
  }

  @override
  String get gamesEarnBadge => 'بیج جیتنے پر اضافی کوائنز';

  @override
  String get gamesEarnSpend => 'کوائنز پیسے نہیں ہیں۔ انہیں ایپ میں اشتہار کے بغیر وقت اور اپنے اشتہار بوسٹ کرنے کے لیے استعمال کریں۔';

  @override
  String get gamesEarnShop => 'کوائنز سے کیا ملتا ہے';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins کوائنز';
  }

  @override
  String get toolsBreakTitle => 'تھوڑا وقفہ لیں: ایک گیم کھیلیں';

  @override
  String get toolsBreakTitleEarn => 'تھوڑا وقفہ لیں: گیم کھیلیں اور کوائنز کمائیں';

  @override
  String get toolsBreakBody => 'الفاظ، یادداشت اور دماغی ورزش کے چھوٹے گیمز۔';

  @override
  String get bannerAdLabel => 'اشتہار';

  @override
  String get accountVerification => 'تصدیق';

  @override
  String get accountReviews => 'ریویوز';

  @override
  String get accountFeedback => 'رائے بھیجیں';

  @override
  String get verifyIntro => 'ہماری ٹیم آپ کی دستاویز جانچ کر تصدیق شدہ نشان لگاتی ہے۔';

  @override
  String get verifyNoneTitle => 'آپ کے اکاؤنٹ کے لیے ابھی کوئی جانچ نہیں ہے';

  @override
  String get verifyNoneText => 'پہلے کوئی اشتہار یا لوکل جاب پوسٹ کریں۔ پھر آپ یہاں شناخت کی جانچ کے لیے کہہ سکتے ہیں۔';

  @override
  String get verifyCompanyFirst => 'پہلے اپنی کمپنی بنائیں۔ پھر آپ اس کے کاغذات یہاں بھیج سکتے ہیں۔';

  @override
  String get verifyCreateCompany => 'کمپنی بنائیں';

  @override
  String get verifyIdentityHint => 'آپ کے اشتہاروں اور لوکل جابز پر آپ کے نام کے ساتھ نشان دکھتا ہے۔';

  @override
  String verifyCompanyHint(String name) {
    return '$name کے لیے تصدیق شدہ نشان دکھتا ہے۔';
  }

  @override
  String get verifySend => 'دستاویزات بھیجیں';

  @override
  String get verifyAgain => 'دوبارہ بھیجیں';

  @override
  String get verifyWithdraw => 'واپس لیں';

  @override
  String get verifyWithdrawQ => 'یہ درخواست واپس لیں؟';

  @override
  String get verifyWithdrawText => 'آپ کی دستاویزات ابھی حذف ہو جائیں گی۔ آپ بعد میں دوبارہ بھیج سکتے ہیں۔';

  @override
  String verifyNumberEnd(String end) {
    return 'نمبر کے آخر میں $end';
  }

  @override
  String get verifyDocType => 'کون سی دستاویز؟';

  @override
  String get verifyNumber => 'دستاویز پر لکھا نمبر';

  @override
  String get verifyFiles => 'دستاویز کی تصویر یا PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types، ہر فائل $mb MB تک';
  }

  @override
  String get verifyAdd => 'فائل شامل کریں';

  @override
  String get verifyUploading => 'اپ لوڈ ہو رہا ہے';

  @override
  String verifyRemove(String name) {
    return '$name ہٹائیں';
  }

  @override
  String get verifyNoAadhaar => 'اپنا آدھار کارڈ نہ بھیجیں۔ ہم اسے قبول نہیں کرتے۔';

  @override
  String get verifyPrivate => 'آپ کی دستاویزات صرف ہماری جانچ ٹیم، صرف اسی جانچ کے لیے کھول سکتی ہے، اور ہر بار کھولنا درج ہوتا ہے۔';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'جواب کے $n دن بعد ہم انہیں حذف کر دیتے ہیں اور نمبر کے صرف آخری حروف رکھتے ہیں۔',
      one: 'جواب کے $n دن بعد ہم انہیں حذف کر دیتے ہیں اور نمبر کے صرف آخری حروف رکھتے ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'میں متفق ہوں کہ $site میری تفصیل جانچنے کے لیے یہ دستاویزات استعمال کرے۔';
  }

  @override
  String get verifySubmit => 'جانچ کے لیے بھیجیں';

  @override
  String get verifySent => 'بھیج دیا۔ ہمارا جواب آپ کو اطلاعات میں ملے گا۔';

  @override
  String get verifyBadge => 'شناخت تصدیق شدہ';

  @override
  String reviewScore(int n) {
    return '5 میں سے $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ریویوز', one: '$n ریویو');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'مزید ریویوز آنے پر اوسط دکھے گا۔';

  @override
  String get reviewNone => 'ابھی کوئی ریویو نہیں';

  @override
  String get reviewWrite => 'ریویو لکھیں';

  @override
  String get reviewEdit => 'اپنا ریویو بدلیں';

  @override
  String get reviewDelete => 'ریویو حذف کریں';

  @override
  String get reviewDeleteQ => 'یہ ریویو حذف کریں؟';

  @override
  String get reviewDeleteText => 'یہ اس صفحے سے بھی ہٹ جائے گا جہاں لوگ اسے پڑھتے ہیں۔';

  @override
  String get reviewStars => 'آپ کی ریٹنگ';

  @override
  String get reviewHeading => 'عنوان';

  @override
  String get reviewText => 'آپ کا ریویو';

  @override
  String get reviewHintCompany => 'وہاں درخواست دینا یا کام کرنا کیسا رہا؟ نام اور فون نمبر نہ لکھیں۔';

  @override
  String get reviewHintSeller => 'کیا چیز ویسی ہی تھی جیسی بتائی گئی اور سودا ٹھیک رہا؟ فون نمبر نہ لکھیں۔';

  @override
  String get reviewRelation => 'آپ اس کمپنی کو کیسے جانتے ہیں؟';

  @override
  String get reviewSend => 'ریویو بھیجیں';

  @override
  String get reviewSentCheck => 'شکریہ۔ دکھانے سے پہلے ہماری ٹیم اسے پڑھتی ہے۔';

  @override
  String get reviewSentLive => 'شکریہ۔ آپ کا ریویو اب دکھ رہا ہے۔';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'آپ اسے $n دن تک بدل سکتے ہیں۔', one: 'آپ اسے $n دن تک بدل سکتے ہیں۔');
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'آپ کا نام نہیں دکھایا جاتا۔';

  @override
  String get reviewShortName => 'صرف آپ کا پہلا نام اور ایک حرف دکھتا ہے۔';

  @override
  String get reviewAnswerCompany => 'کمپنی کا جواب';

  @override
  String get reviewAnswerSeller => 'بیچنے والے کا جواب';

  @override
  String get reviewAnswer => 'جواب دیں';

  @override
  String get reviewYourAnswer => 'آپ کا جواب';

  @override
  String get reviewAnswerHint => 'آپ ایک بار جواب دے سکتے ہیں۔ دکھانے سے پہلے ہماری ٹیم اسے پڑھتی ہے۔';

  @override
  String get reviewReport => 'شکایت کریں';

  @override
  String get reviewReportTitle => 'اس ریویو میں کیا غلط ہے؟';

  @override
  String get reviewNote => 'مزید بتائیں';

  @override
  String get reviewReported => 'شکریہ۔ ہماری ٹیم اسے دیکھے گی۔';

  @override
  String get reviewWhoCompany => 'اس کمپنی میں درخواست دینے والے لوگ ریویو لکھ سکتے ہیں۔';

  @override
  String get reviewWhoSeller => 'بیچنے والے نے جن خریداروں کی تصدیق کی وہ ریویو لکھ سکتے ہیں۔';

  @override
  String get reviewIntro => 'آپ کے لکھے ریویوز، اور آپ یا آپ کی کمپنی کے بارے میں ریویوز۔';

  @override
  String get reviewToWrite => 'سودا کیسا رہا؟';

  @override
  String reviewBought(String title) {
    return 'آپ نے $title خریدا';
  }

  @override
  String get reviewWritten => 'آپ کے لکھے ریویوز';

  @override
  String get reviewReceived => 'آپ کے بارے میں ریویوز';

  @override
  String get reviewWrittenNone => 'کمپنی کی نوکری کے لیے درخواست کے بعد اس کا، اور سودے کے بعد بیچنے والے کا ریویو لکھ سکتے ہیں۔';

  @override
  String get reviewReceivedNone => 'آپ یا آپ کی کمپنی کے منظور شدہ ریویوز یہاں دکھیں گے۔';

  @override
  String get reviewMore => 'مزید ریویوز';

  @override
  String get feedbackIntro => 'بتائیں کیا اچھا ہے اور کیا نہیں۔ اسے صرف ہماری ٹیم پڑھتی ہے۔';

  @override
  String feedbackStars(String site) {
    return 'آپ کو $site کیسا لگتا ہے؟';
  }

  @override
  String get feedbackText => 'آپ کی بات';

  @override
  String get feedbackThanks => 'شکریہ۔ ہماری ٹیم ہر پیغام پڑھتی ہے۔';

  @override
  String get soldWho => 'اسے کس نے خریدا؟ پھر وہ سودے کا ریویو لکھ سکیں گے۔';

  @override
  String get soldSkip => 'میں نہیں بتانا چاہتا';

  @override
  String get valAadhaar => 'یہ آدھار نمبر لگتا ہے۔ ہم آدھار قبول نہیں کرتے۔ کوئی اور دستاویز دیں۔';

  @override
  String get valDocNumber => 'نمبر ویسا ہی لکھیں جیسا دستاویز پر ہے۔';

  @override
  String get valDocType => 'وہ دستاویز چنیں جو آپ بھیج رہے ہیں۔';

  @override
  String get valDocFiles => 'دستاویز کی تصویر یا PDF شامل کریں۔';

  @override
  String get valDocConsent => 'پہلے جانچ کے لیے رضامندی دیں۔';

  @override
  String get valStars => '1 سے 5 ستارے چنیں۔';

  @override
  String get valRelation => 'چنیں کہ آپ اس کمپنی کو کیسے جانتے ہیں۔';

  @override
  String get valReviewReason => 'وجہ چنیں۔';

  @override
  String get valReviewWrong => 'بتائیں کیا غلط ہے۔';

  @override
  String valTooShort(int n) {
    return 'کم از کم $n حروف لکھیں۔';
  }

  @override
  String get accountLimits => 'اکاؤنٹ پر پابندیاں';

  @override
  String get limitsIntro => 'ہماری ٹیم نے آپ کے اکاؤنٹ پر کیا روکا ہے، کیوں، اور کب تک۔';

  @override
  String get limitsNone => 'کوئی پابندی نہیں';

  @override
  String get limitsNoneText => 'آپ پہلے کی طرح پوسٹ، پیغام اور درخواست بھیج سکتے ہیں۔';

  @override
  String get limitsPaused => 'روکا گیا';

  @override
  String limitsUntil(String date) {
    return '$date تک';
  }

  @override
  String get limitsUntilLifted => 'جب تک ہماری ٹیم اسے نہ ہٹائے';

  @override
  String limitsEndedOn(String date) {
    return '$date کو ختم';
  }

  @override
  String get limitsWhy => 'وجہ';

  @override
  String get limitsTeam => 'ہماری ٹیم کی طرف سے';

  @override
  String get limitsAppealTitle => 'اپیل کریں';

  @override
  String get limitsAppealHint => 'ہر پابندی پر ایک بار اپیل کر سکتے ہیں۔ اپنے الفاظ میں بتائیں کہ کیا ہوا تھا۔';

  @override
  String get limitsAppealLabel => 'آپ کی اپیل';

  @override
  String get limitsSend => 'اپیل بھیجیں';

  @override
  String get limitsSent => 'اپیل بھیج دی گئی۔ ہماری ٹیم اسے پڑھ کر یہیں جواب دے گی۔';

  @override
  String get limitsAnswer => 'ہمارا جواب';

  @override
  String get limitsBanner => 'آپ کے اکاؤنٹ پر کچھ چیزیں روکی گئی ہیں۔';

  @override
  String get limitsBannerLink => 'وجہ دیکھیں اور اپیل کریں';

  @override
  String get coursesTitle => 'یہ مہارتیں سیکھیں';

  @override
  String get coursesAll => 'تمام کورسز';

  @override
  String get coursesOpen => 'کورس دیکھیں';

  @override
  String get coursesFree => 'مفت';

  @override
  String get coursesPaidLink => 'پیڈ لنک: آپ کے شامل ہونے پر ہمیں آمدنی ہو سکتی ہے';

  @override
  String gateMore(String count) {
    return '$count مزید';
  }

  @override
  String get festivalSee => 'پوری تفصیل دیکھیں';

  @override
  String festivalCoins(String times) {
    return 'ابھی چیک اِن اور گیمز پر $times گنا کوائنز مل رہے ہیں۔';
  }

  @override
  String moveTitle(String city) {
    return '$city جا رہے ہیں؟';
  }

  @override
  String get moveBody => 'وہاں کے لائیو اشتہارات، جو بسنے میں کام آئیں گے۔';

  @override
  String get moveRooms => 'کمرے اور گھر';

  @override
  String get moveBikes => 'بائیکس';

  @override
  String get moveFurniture => 'فرنیچر';

  @override
  String get ljWorkAgree => 'ایک دن طے کریں';

  @override
  String get ljWorkAgreeHint => 'یہ تبھی کریں جب آپ دونوں راضی ہوں۔ اس دن کے بعد آپ دونوں بتا سکتے ہیں کہ کام کیسا رہا۔';

  @override
  String get ljWorkDay => 'کام کا دن';

  @override
  String get ljWorkSaveDay => 'دن محفوظ کریں';

  @override
  String ljWorkAgreed(String date) {
    return 'طے شدہ دن: $date';
  }

  @override
  String get ljWorkHow => 'کیسا رہا؟';

  @override
  String get ljWorkCame => 'کام ہوا';

  @override
  String get ljWorkNoShow => 'دوسرا شخص نہیں آیا';

  @override
  String get ljWorkNotPaid => 'مجھے پیسے نہیں ملے';

  @override
  String get ljWorkNote => 'کیا ہوا؟ (اختیاری)';

  @override
  String get ljWorkSend => 'بھیجیں';

  @override
  String ljWorkYouSaid(String what) {
    return 'آپ نے کہا: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name نے کہا: $what';
  }

  @override
  String get ljWorkAboutCame => 'کام ہوا';

  @override
  String get ljWorkAboutNoShow => 'آپ نہیں آئے';

  @override
  String get ljWorkAboutNotPaid => 'انہیں پیسے نہیں ملے';

  @override
  String get ljWorkWrong => 'یہ درست نہیں ہے';

  @override
  String get ljWorkWrongLabel => 'اصل میں کیا ہوا؟';

  @override
  String ljWorkWrongHint(String date) {
    return 'آپ $date تک ایک بار اعتراض کر سکتے ہیں۔ ہماری ٹیم آپ دونوں کی بات پڑھتی ہے۔';
  }

  @override
  String get ljWorkOpen => 'ابھی کچھ طے نہیں ہوا۔';

  @override
  String get ljWorkObjected => 'ہماری ٹیم اسے دیکھ رہی ہے۔';

  @override
  String get ljWorkUpheld => 'ہماری ٹیم نے یہ شکایت درست مانی۔';

  @override
  String get ljWorkOverturned => 'ہماری ٹیم نے یہ شکایت نہیں مانی۔';

  @override
  String ljWorkReason(String text) {
    return 'وجہ: $text';
  }

  @override
  String get adsMayBeGone => 'شاید اب نہیں ہے';

  @override
  String get adsMayBeGoneNote => 'مالک نے کچھ عرصے سے جواب نہیں دیا۔ جانے سے پہلے پوچھ لیں۔';

  @override
  String get adsStillAsk => 'کیا یہ اب بھی دستیاب ہے؟ لوگوں نے آپ کو لکھا مگر جواب نہیں ملا۔';

  @override
  String get adsStillYes => 'جی ہاں، اب بھی دستیاب ہے';

  @override
  String get ljInterestedJobs => 'جن نوکریوں میں میری دلچسپی ہے';

  @override
  String get ljInterestedJobsNone => 'آپ نے ابھی تک دلچسپی نہیں دکھائی';

  @override
  String get ljInterestedJobsHow => 'کسی نوکری پر “مجھے دلچسپی ہے” دبائیں، پوسٹ کرنے والے کو آپ کا نمبر مل جائے گا۔ وہ نوکریاں یہاں نظر آئیں گی۔';

  @override
  String get bannerSponsored => 'سپانسر شدہ';

  @override
  String get plansTitle => 'آپ کے پلان';

  @override
  String plansUntil(String day) {
    return '$day تک';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start سے $end تک';
  }

  @override
  String plansCompany(String name) {
    return '$name کے لیے';
  }

  @override
  String plansAds(int count) {
    return 'ہر سیکشن میں $count مزید مفت اشتہار';
  }

  @override
  String plansLocalJobs(int count) {
    return '$count مزید مفت لوکل نوکریاں';
  }

  @override
  String plansJobsDay(int count) {
    return 'روزانہ $count مزید نوکری پوسٹ';
  }

  @override
  String get plansNoAds => 'کوئی اشتہار نہیں دکھے گا';

  @override
  String get cpTitle => 'کیریئر پروفائل';

  @override
  String get cpForSeekers => 'کیریئر پروفائل نوکری ڈھونڈنے والوں کے لیے ہے';

  @override
  String get cpForSeekersBody => 'آپ بزنس اکاؤنٹ سے لاگ ان ہیں۔ کیریئر پروفائل بنانے کے لیے نوکری ڈھونڈنے والے اکاؤنٹ سے لاگ ان کریں۔';

  @override
  String cpPercent(int percent) {
    return 'آپ کی کیریئر پروفائل $percent% مکمل ہے';
  }

  @override
  String get cpCompleteBody => 'آجروں کو ضرورت کی ہر بات نظر آتی ہے۔';

  @override
  String get cpIncompleteBody => 'نیچے والے حصے جوڑیں تاکہ آجر آپ کو بہتر سمجھ سکیں۔';

  @override
  String get cpCompleteProfile => 'پروفائل مکمل کریں';

  @override
  String get cpEditProfile => 'پروفائل بدلیں';

  @override
  String get cpFinish => 'اپنی کیریئر پروفائل مکمل کریں';

  @override
  String get cpStepResume => 'ریزیومے';

  @override
  String get cpStepSkills => 'مہارتیں';

  @override
  String get cpStepExperience => 'کام کا تجربہ';

  @override
  String get cpStepEducation => 'تعلیم';

  @override
  String get cpStepPreference => 'آپ کو کیسی نوکری چاہیے';

  @override
  String get cpStepSalary => 'متوقع تنخواہ';

  @override
  String get cpStepNotice => 'نوٹس پیریڈ';

  @override
  String get cpSaved => 'محفوظ ہو گیا';

  @override
  String get cpDeleted => 'ہٹا دیا';

  @override
  String cpDeleteQ(String name) {
    return '$name ہٹائیں؟';
  }

  @override
  String get cpDeleteBody => 'یہ آپ کی کیریئر پروفائل سے ہٹ جائے گا۔';

  @override
  String cpListFull(int max) {
    return 'حد پوری: یہاں $max تک رکھ سکتے ہیں۔';
  }

  @override
  String get cpResume => 'محفوظ ریزیومے';

  @override
  String get cpResumeNone => 'ابھی کوئی ریزیومے محفوظ نہیں۔ یہاں ایک محفوظ کریں اور ہر درخواست میں استعمال کریں۔';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types فائل، $mb MB تک۔';
  }

  @override
  String get cpUploadResume => 'ریزیومے اپ لوڈ کریں';

  @override
  String get cpResumeReplace => 'ریزیومے بدلیں';

  @override
  String get cpResumeSaved => 'ریزیومے محفوظ ہو گیا';

  @override
  String get cpResumeDeleted => 'ریزیومے ہٹا دیا';

  @override
  String get cpResumeDeleteQ => 'محفوظ ریزیومے ہٹائیں؟';

  @override
  String get cpResumeDeleteBody => 'جن آجروں کو آپ درخواست بھیج چکے ہیں، وہ ملی ہوئی کاپی اب بھی کھول سکتے ہیں۔';

  @override
  String get cpFilesOpenFailed => 'آپ کی فائلیں نہیں کھل سکیں۔ دوبارہ کوشش کریں۔';

  @override
  String get cpSkills => 'مہارتیں';

  @override
  String cpSkillsCount(int count, int max) {
    return '$max میں سے $count شامل';
  }

  @override
  String get cpAddSkill => 'مہارت شامل کریں';

  @override
  String get cpSkillSearch => 'مہارت لکھیں، جیسے Excel یا ڈرائیونگ';

  @override
  String get cpSkillsFull => 'مہارتوں کی حد پوری';

  @override
  String cpRemoveSkill(String name) {
    return '$name ہٹائیں';
  }

  @override
  String get cpExperience => 'کام کا تجربہ';

  @override
  String get cpFresher => 'میں فریشر ہوں';

  @override
  String get cpFresherHelp => 'ابھی کام کا تجربہ نہیں۔ اسے آن کریں، آجروں کو پتا چل جائے گا۔';

  @override
  String get cpAddExperience => 'کام کا تجربہ شامل کریں';

  @override
  String get cpEditExperience => 'کام کا تجربہ بدلیں';

  @override
  String get cpJobTitle => 'عہدے کا نام';

  @override
  String get cpJobTitleHint => 'جیسے سیلز ایگزیکٹو';

  @override
  String get cpValJobTitle => 'عہدے کا نام';

  @override
  String get cpCompany => 'کمپنی';

  @override
  String get cpValCompany => 'کمپنی کا نام';

  @override
  String get cpStarted => 'شروع کیا';

  @override
  String get cpLeft => 'چھوڑا';

  @override
  String get cpMonth => 'مہینہ';

  @override
  String get cpYear => 'سال';

  @override
  String get cpWorkHereNow => 'میں ابھی یہیں کام کرتا/کرتی ہوں';

  @override
  String get cpPresent => 'اب تک';

  @override
  String get cpWhatYouDid => 'وہاں آپ نے کیا کام کیا';

  @override
  String get cpWhatYouDidHint => 'آپ کا کام، ٹولز اور نتائج';

  @override
  String get cpValWhatYouDid => 'کام کی تفصیل';

  @override
  String get cpPickMonth => 'مہینہ چنیں۔';

  @override
  String get cpStartFuture => 'آغاز مستقبل کی تاریخ نہیں ہو سکتا۔';

  @override
  String get cpEndMissing => 'چھوڑنے کا مہینہ چنیں، یا \"میں ابھی یہیں کام کرتا/کرتی ہوں\" آن کریں۔';

  @override
  String get cpEndBeforeStart => 'اختتام آغاز سے پہلے نہیں ہو سکتا۔';

  @override
  String get cpEndFuture => 'اختتام مستقبل کی تاریخ نہیں ہو سکتا۔';

  @override
  String get cpEducation => 'تعلیم';

  @override
  String get cpEducationNone => 'پہلے اپنی سب سے اونچی تعلیم شامل کریں۔';

  @override
  String get cpAddEducation => 'تعلیم شامل کریں';

  @override
  String get cpEditEducation => 'تعلیم بدلیں';

  @override
  String get cpLevel => 'سطح';

  @override
  String get cpPickLevel => 'اپنی سطح چنیں۔';

  @override
  String get cpCourse => 'کورس یا ڈگری';

  @override
  String get cpCourseHint => 'جیسے B.Com یا ITI الیکٹریشن';

  @override
  String get cpValCourse => 'کورس یا ڈگری';

  @override
  String get cpInstitution => 'اسکول یا کالج';

  @override
  String get cpValInstitution => 'اسکول یا کالج کا نام';

  @override
  String get cpEndYear => 'مکمل ہونے کا سال';

  @override
  String get cpEndYearHelp => 'ابھی پڑھ رہے ہیں تو خالی چھوڑیں۔';

  @override
  String get cpYearBad => 'سال درج کریں۔';

  @override
  String get cpYearTooOld => '1950 کے بعد کا سال درج کریں۔';

  @override
  String get cpYearTooFar => 'یہ سال بہت آگے کا ہے۔';

  @override
  String get cpStudying => 'ابھی پڑھ رہے ہیں';

  @override
  String get cpPreferences => 'آپ کو کیسی نوکریاں چاہییں';

  @override
  String cpPreferencesIntro(int max) {
    return '$max تک شامل کریں۔ کسی کو روکنا ہو تو بند کریں۔';
  }

  @override
  String get cpAddPreference => 'مطلوبہ نوکری شامل کریں';

  @override
  String get cpEditPreference => 'مطلوبہ نوکری بدلیں';

  @override
  String get cpWantedJob => 'کون سی نوکری چاہیے';

  @override
  String get cpWantedJobHint => 'جیسے ڈیلیوری ڈرائیور';

  @override
  String get cpValWantedJob => 'مطلوبہ نوکری';

  @override
  String get cpAnyCity => 'کوئی بھی شہر';

  @override
  String get cpPreferenceActive => 'ابھی یہی ڈھونڈ رہے ہیں';

  @override
  String get cpPayNotice => 'تنخواہ اور جوائننگ';

  @override
  String get cpExpectedSalary => 'ماہانہ متوقع تنخواہ';

  @override
  String get cpExpectedSalaryHelp => 'نہیں بتانا تو خالی چھوڑیں۔';

  @override
  String get cpSalaryTooBig => 'یہ رقم بہت بڑی ہے۔';

  @override
  String get cpNotice => 'نوٹس پیریڈ';

  @override
  String get cpVisibility => 'آپ کو کون ڈھونڈ سکتا ہے';

  @override
  String get cpVisibleSwitch => 'آجروں کو میری پروفائل دکھائیں';

  @override
  String get cpVisibleHelp =>
      'آن ہونے پر امیدوار ڈھونڈنے والے آجر آپ کی کیریئر پروفائل دیکھ سکتے ہیں۔ آپ کا فون نمبر اور ای میل چھپے رہتے ہیں۔ شروع میں بند رہتا ہے۔';

  @override
  String get cpUseSavedResume => 'میرا محفوظ ریزیومے استعمال کریں';

  @override
  String get cpUploadNewResume => 'نیا اپ لوڈ کریں';

  @override
  String get dashTitle => 'میرا ڈیش بورڈ';

  @override
  String get dashLine => 'ایک نظر میں آپ کی نوکری کی تلاش';

  @override
  String get dashApplications => 'درخواستیں';

  @override
  String get dashInProgress => 'جاری';

  @override
  String get dashInterviews => 'انٹرویو';

  @override
  String get dashOffers => 'آفرز';

  @override
  String get dashAlerts => 'جاب الرٹس';

  @override
  String get dashRecentApplications => 'حالیہ درخواستیں';

  @override
  String get dashSeeAll => 'سب دیکھیں';

  @override
  String get dashNoSaved => 'کسی نوکری پر بک مارک دبائیں، وہ یہاں دکھے گی۔';

  @override
  String get dashVisible => 'آجر آپ کی پروفائل ڈھونڈ سکتے ہیں';

  @override
  String get dashHidden => 'آپ کی پروفائل آجروں سے چھپی ہے';

  @override
  String get authOr => 'یا';

  @override
  String get authContinueGoogle => 'Google کے ساتھ جاری رکھیں';

  @override
  String get authContinueLinkedIn => 'LinkedIn کے ساتھ جاری رکھیں';

  @override
  String get authEmailLink => 'مجھے سائن اِن لنک ای میل کریں';

  @override
  String get authEmailLinkHint => 'ہم ایک لنک بھیجتے ہیں جو آپ کو ایک بار سائن اِن کرتا ہے۔ پاس ورڈ کی ضرورت نہیں۔';

  @override
  String get authSendLink => 'لنک بھیجیں';

  @override
  String get authLinkSent => 'اپنی ای میل دیکھیں';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'اگر $email والا کوئی اکاؤنٹ ہے تو سائن اِن لنک آ رہا ہے۔ یہ ایک بار، $minutes منٹ کے لیے چلتا ہے۔';
  }

  @override
  String get authProviderFinishing => 'آپ کو سائن اِن کیا جا رہا ہے…';

  @override
  String get authProviderFailed => 'سائن اِن مکمل نہیں ہوا';

  @override
  String get authProviderStartAgain => 'سائن اِن پر واپس جائیں';

  @override
  String get authProviderNoAccount => 'اس ای میل سے ابھی کوئی اکاؤنٹ نہیں۔ پہلے سائن اپ پیج پر ایک بنائیں، پھر اسے لنک کریں۔';

  @override
  String get authMagicTitle => 'اپنے لنک سے سائن اِن کریں';

  @override
  String get authMagicText => 'اس فون پر سائن اِن کرنے کے لیے بٹن دبائیں۔ لنک ایک ہی بار چلتا ہے۔';

  @override
  String get authMagicButton => 'مجھے سائن اِن کریں';

  @override
  String get sigTitle => 'پاس کی اور Google';

  @override
  String get sigIntro => 'پاس کی اور وہ Google یا LinkedIn اکاؤنٹ جو آپ کو سائن اِن کر سکتے ہیں۔';

  @override
  String get sigPasskeys => 'پاس کی';

  @override
  String get sigPasskeysNote => 'ویب سائٹ پر پاس کی شامل کریں۔ یہاں آپ اس کا نام بدل یا اسے ہٹا سکتے ہیں۔';

  @override
  String get sigNoPasskeys => 'ابھی کوئی پاس کی نہیں۔';

  @override
  String get sigSynced => 'آپ کے ڈیوائسز پر سنک';

  @override
  String get sigOneDevice => 'ایک ڈیوائس پر';

  @override
  String get sigNeverUsed => 'ابھی استعمال نہیں ہوئی';

  @override
  String get sigLinked => 'Google اور LinkedIn';

  @override
  String get sigNoLinked => 'کچھ بھی لنک نہیں۔ لنک کرنے کے لیے سائن اِن کرتے وقت Google یا LinkedIn بٹن استعمال کریں۔';

  @override
  String get sigRename => 'نام بدلیں';

  @override
  String get sigNewName => 'پاس کی کا نام';

  @override
  String get sigRemove => 'ہٹائیں';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" ہٹائیں؟';
  }

  @override
  String get sigRemoveBody => 'اس کے بعد یہ آپ کو سائن اِن نہیں کرے گی۔';

  @override
  String get blogLike => 'پسند';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count پسند', one: '$count پسند', zero: '$count پسند');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'پوسٹ محفوظ کریں';

  @override
  String get blogUnsavePost => 'محفوظ سے ہٹائیں';

  @override
  String get blogPostSaved => 'پوسٹ محفوظ ہو گئی';

  @override
  String get blogPostUnsaved => 'محفوظ سے ہٹا دی گئی';

  @override
  String get blogFollow => 'فالو کریں';

  @override
  String get blogFollowing => 'فالو کر رہے ہیں';

  @override
  String get blogReportPost => 'پوسٹ کی شکایت کریں';

  @override
  String get blogReportComment => 'تبصرے کی شکایت کریں';

  @override
  String get blogReportAnonymous => 'شکایت کس نے کی، یہ لکھنے والے کو نہیں بتایا جاتا۔';

  @override
  String get blogReportThanks => 'شکریہ۔ ہماری ٹیم اسے جانچے گی۔';

  @override
  String get blogComments => 'تبصرے';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count تبصرے', one: '$count تبصرہ', zero: '$count تبصرے');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'تبصرہ لکھیں';

  @override
  String get blogReplyHint => 'جواب لکھیں';

  @override
  String get blogPostComment => 'تبصرہ بھیجیں';

  @override
  String get blogReply => 'جواب دیں';

  @override
  String get blogCommentHeld => 'آپ کا تبصرہ جانچ کے لیے رکا ہے۔ تب تک صرف آپ اسے دیکھ سکتے ہیں۔';

  @override
  String get blogCommentHeldTag => 'جانچ باقی';

  @override
  String get blogCommentsEmpty => 'ابھی کوئی تبصرہ نہیں۔ پہلا تبصرہ آپ لکھیں۔';

  @override
  String get blogSignInToComment => 'پسند، محفوظ اور تبصرے کے لیے لاگ ان کریں۔';

  @override
  String blogCommentTooShort(int n) {
    return 'کم از کم $n حروف لکھیں۔';
  }

  @override
  String get blogDeleteCommentQ => 'یہ تبصرہ ہٹائیں؟';

  @override
  String get blogDeleteCommentBody => 'یہ سب کے لیے ہٹ جائے گا۔';

  @override
  String get blogCommentDeleted => 'تبصرہ ہٹا دیا گیا';

  @override
  String get blogMoreComments => 'مزید تبصرے دیکھیں';

  @override
  String get blogMyPosts => 'میری بلاگ پوسٹس';

  @override
  String get blogSavedPosts => 'محفوظ پوسٹس';

  @override
  String get blogMyPostsIntro => 'آپ کی پوسٹس اور ہر ایک کی جانچ کہاں تک پہنچی۔ لکھنا اور بدلنا ویب سائٹ پر ہوتا ہے۔';

  @override
  String get blogWriteOnWeb => 'ویب سائٹ پر لکھیں';

  @override
  String get blogMyPostsEmpty => 'آپ نے ابھی کوئی پوسٹ نہیں لکھی';

  @override
  String get blogMyPostsEmptyBody => 'نوکری اور کام کے بارے میں جو جانتے ہیں، شیئر کریں۔ ہر پوسٹ لائیو ہونے سے پہلے جانچی جاتی ہے۔';

  @override
  String get blogSavedEmpty => 'ابھی کوئی محفوظ پوسٹ نہیں';

  @override
  String get blogSavedEmptyBody => 'بعد میں پڑھنے کے لیے پوسٹ پر بک مارک دبائیں۔';

  @override
  String get blogEditPending => 'آپ کی نئی تبدیلی جانچ کے لیے رکی ہے۔ تب تک پڑھنے والوں کو پرانا متن دکھے گا۔';

  @override
  String blogEditRejected(String reason) {
    return 'آپ کی پچھلی تبدیلی منظور نہیں ہوئی: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'منظور نہیں ہوئی: $reason';
  }

  @override
  String get blogNewsletter => 'ہفتہ وار بلاگ ای میل';

  @override
  String blogNewsletterBody(String email) {
    return 'ہفتے میں ایک بار، بہترین نئی پوسٹس $email پر۔';
  }

  @override
  String get blogNewsletterNeedsEmail => 'اسے پانے کے لیے ای میل پتہ شامل کریں اور تصدیق کریں۔';

  @override
  String get blogNewsletterOn => 'آپ کو ہفتہ وار بلاگ ای میل ملے گی۔';

  @override
  String get blogNewsletterOff => 'ہفتہ وار بلاگ ای میل بند کر دی گئی۔';

  @override
  String get matchForYou => 'آپ کے لیے نوکریاں';

  @override
  String get matchForYouLine => 'آپ کی مہارت، پسند کی نوکری اور حال میں دیکھی نوکریوں سے چنی گئیں۔';

  @override
  String get matchThin => 'اپنی مہارت اور پسند کی نوکری بھریں، ہم آپ کے لیے نوکریاں چنیں گے۔';

  @override
  String get matchThinAction => 'پروفائل بھریں';

  @override
  String get matchNone => 'ابھی کوئی نوکری آپ کی پروفائل سے میل نہیں کھاتی۔ ہر دن نئی نوکریاں آتی ہیں۔';

  @override
  String get matchHide => 'دلچسپی نہیں';

  @override
  String get matchHidden => 'چھپا دیا۔ یہ پھر نہیں دکھے گی۔';

  @override
  String matchScore(int score) {
    return '$score% میل';
  }

  @override
  String matchWhySkills(int count) {
    return 'میل کھاتی مہارتیں: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" سے میل';
  }

  @override
  String matchWhyCity(String name) {
    return '$name میں';
  }

  @override
  String get matchWhyRemote => 'گھر سے کام';

  @override
  String get matchWhySalary => 'آپ کی مانگی تنخواہ';

  @override
  String matchWhyType(String name) {
    return '$name، جیسا آپ چاہتے ہیں';
  }

  @override
  String get matchWhyExperience => 'آپ کے تجربے کے لائق';

  @override
  String get matchWhyBehaviour => 'آپ کی دیکھی نوکریوں جیسی';

  @override
  String get matchInvites => 'درخواست کی دعوتیں';

  @override
  String get matchInvitesLine => 'جن کمپنیوں نے آپ کی پروفائل دیکھی اور چاہتی ہیں کہ آپ درخواست دیں۔';

  @override
  String get matchNoInvites => 'ابھی کوئی دعوت نہیں';

  @override
  String get matchNoInvitesBody => '\"آجر میری پروفائل دیکھ سکیں\" چالو کریں اور مہارتیں اپ ڈیٹ رکھیں۔';

  @override
  String get matchAccept => 'قبول کریں';

  @override
  String get matchDecline => 'انکار کریں';

  @override
  String get matchStatusPending => 'آپ کے جواب کا انتظار';

  @override
  String get matchStatusAccepted => 'قبول کی';

  @override
  String get matchStatusDeclined => 'انکار کیا';

  @override
  String matchProfileViews(int count, int days) {
    return 'پچھلے $days دنوں میں آپ کی پروفائل کھولنے والی کمپنیاں: $count';
  }

  @override
  String get matchPicked => 'آپ کے لیے چنے گئے';

  @override
  String get matchPopular => 'آپ کے قریب مقبول';

  @override
  String updateForceTitle(String siteName) {
    return 'آگے بڑھنے کے لیے $siteName اپ ڈیٹ کریں';
  }

  @override
  String get updateSoftTitle => 'نیا ورژن تیار ہے';

  @override
  String get updateMessage => 'اصلاحات اور نئے فیچرز کے ساتھ نیا ورژن تیار ہے۔';

  @override
  String get updateForceNote => 'یہ ورژن اب کام نہیں کرتا۔ ایک منٹ لگے گا۔';

  @override
  String get updateNow => 'ابھی اپ ڈیٹ کریں';

  @override
  String get updateLater => 'بعد میں';

  @override
  String get updateStoreFailed => 'ایپ اسٹور نہیں کھل سکا۔ وہاں سے ایپ اپ ڈیٹ کریں۔';

  @override
  String get accEarnToolUse => 'لاگ اِن رہتے ہوئے کوئی بھی مفت ٹول استعمال کریں۔ ہر ٹول دن میں ایک بار کوائن دیتا ہے۔';

  @override
  String get accEarnShareVisit => 'جب کوئی آپ کا شیئر کیا لنک کھولتا ہے تو کوائن ملتے ہیں۔ آپ کے اپنے وزٹ نہیں گنے جاتے۔';

  @override
  String get accEarnProfile => 'پروفائل کا ہر حصہ بھریں۔ ایک بار کوائن ملتے ہیں۔';

  @override
  String get accEarnFirstPost => 'اپنا پہلا اشتہار یا نوکری ڈالیں۔ ایک بار کوائن ملتے ہیں۔';

  @override
  String get accUseTools => 'ٹول دیکھیں';

  @override
  String get accEditProfile => 'پروفائل ایڈٹ کریں';

  @override
  String get accPostNow => 'ابھی پوسٹ کریں';

  @override
  String accUsedWeek(int used, int cap) {
    return 'اس ہفتے $cap میں سے $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'نئے اکاؤنٹ $date سے کوائن کمانا شروع کرتے ہیں۔ اس سے جعلی اکاؤنٹ دور رہتے ہیں۔';
  }

  @override
  String get accFrozenSpend => 'کوائن خرچ کرنا بھی روکا ہوا ہے۔';

  @override
  String accRefundedAgo(String ago) {
    return 'غیر استعمال شدہ دنوں کے کوائن واپس · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'ٹیم نے واپس لیے · $ago';
  }

  @override
  String get accRefundNote => 'اگر انلاک ختم ہونے سے پہلے پوسٹ ہٹ جائے تو غیر استعمال شدہ کوائن واپس آ جاتے ہیں۔';

  @override
  String get shopPerkBoost => 'بوسٹ کیا گیا';

  @override
  String get shopPerkBump => 'اوپر لایا گیا';

  @override
  String get shopPerkHighlight => 'ہائی لائٹ کیا گیا';

  @override
  String get shopPerkJob => 'فیچرڈ نوکری';

  @override
  String get shopPerkLocalJob => 'فیچرڈ مقامی نوکری';

  @override
  String get shopPerkExtraPost => 'ایک اضافی مفت پوسٹ';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title، $date تک';
  }

  @override
  String get shopPickPost => 'کون سی پوسٹ؟';

  @override
  String get shopNoPosts => 'اسے لگانے کے لیے ابھی کچھ نہیں';

  @override
  String get shopNoPostsBody => 'پہلے پوسٹ کریں، پھر یہاں واپس آئیں۔';

  @override
  String get shopPickSection => 'کس حصے میں ایک اور مفت پوسٹ چاہیے؟';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed میں سے $left مفت باقی',
      one: '$allowed میں سے $left مفت باقی',
      zero: 'تمام $allowed مفت پوسٹیں استعمال ہو گئیں',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'باقی مفت پوسٹیں';

  @override
  String shopDoneUntil(String date) {
    return 'ہو گیا۔ یہ $date تک چلے گا۔';
  }

  @override
  String shopConfirmOn(String title) {
    return 'کے لیے: $title';
  }

  @override
  String perfHead(int days) {
    return 'پچھلے $days دنوں کے آپ کے اعداد';
  }

  @override
  String get perfLive => 'لائیو';

  @override
  String get perfViews => 'ویوز';

  @override
  String get perfChats => 'چیٹ';

  @override
  String get perfAnswered => 'جواب دیے';

  @override
  String get perfReplyTime => 'جواب کا عام وقت';

  @override
  String get perfNumbers => 'نمبر دیکھے گئے';

  @override
  String get perfOffers => 'آفرز';

  @override
  String get perfSold => 'یہاں بکا';

  @override
  String get perfCalls => 'کال اور WhatsApp';

  @override
  String get perfInterested => 'دلچسپی دکھائی';

  @override
  String get perfFilled => 'بھر گئی';

  @override
  String get perfMin => 'منٹ';

  @override
  String get perfHours => 'گھنٹے';

  @override
  String get perfTip => 'ایک گھنٹے میں جواب دینے سے زیادہ لوگ بات کرتے ہیں۔';

  @override
  String get gamesShare => 'شیئر کریں';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site پر میرے ساتھ $game کھیلیں: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'اپنی پراپرٹی کے بارے میں بتائیں';

  @override
  String get adsTitleHintProperty => 'قسم، سائز اور علاقہ، جیسے بانیر میں 2 BHK فلیٹ';

  @override
  String get adsDescriptionHintProperty => 'سائز، منزل، رخ، پارکنگ، پانی اور آس پاس کیا ہے';

  @override
  String get adsStepDetailsHeadService => 'اپنی سروس کے بارے میں بتائیں';

  @override
  String get adsTitleHintService => 'سروس اور آپ کن علاقوں میں کام کرتے ہیں';

  @override
  String get adsDescriptionHintService => 'آپ کیا کرتے ہیں، تجربہ، وقت اور چارجز';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date یا اس کے بعد کی ہونی چاہیے۔';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date یا اس سے پہلے کی ہونی چاہیے۔';
  }

  @override
  String get adsShare => 'شیئر کریں';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site پر $title: $link';
  }

  @override
  String get adsCopyLink => 'لنک کاپی کریں';

  @override
  String get adsFilters => 'فلٹرز';

  @override
  String adsFiltersOn(int count) {
    return 'فلٹرز ($count)';
  }

  @override
  String get adsFilterCategory => 'زمرہ';

  @override
  String adsFilterAllIn(String vertical) {
    return 'تمام $vertical';
  }

  @override
  String get adsFilterPrice => 'قیمت';

  @override
  String get adsFilterMin => 'کم از کم';

  @override
  String get adsFilterMax => 'زیادہ سے زیادہ';

  @override
  String get adsFilterPostedBy => 'کس نے ڈالا';

  @override
  String get adsFilterPosted => 'کب ڈالا';

  @override
  String get adsFilterAnyTime => 'کبھی بھی';

  @override
  String get adsFilterClear => 'سب ہٹائیں';

  @override
  String get adsFilterShow => 'نتائج دیکھیں';

  @override
  String get adsFilterRangeBad => 'کم از کم، زیادہ سے زیادہ سے بڑا نہیں ہو سکتا۔';

  @override
  String get adsFilterPickSection => 'تفصیلات سے فلٹر کرنے کے لیے اوپر ایک حصہ چنیں۔';

  @override
  String adsMoreNear(String city) {
    return '$city کے قریب مزید اشتہارات';
  }

  @override
  String get adsMoreNearBody => 'پہلے قریبی شہر، پھر پورا بھارت۔';

  @override
  String get adsTakePhoto => 'تصویر کھینچیں';

  @override
  String adsSearchField(String field) {
    return '$field تلاش کریں';
  }

  @override
  String get adsPickerNoMatch => 'کچھ نہیں ملا۔ دوسرے ہجے آزمائیں۔';

  @override
  String get adsSellFaster => 'جلدی بیچیں';

  @override
  String get adsSellFasterBody => 'کوائنز سے اس اشتہار کو نمایاں کریں: کچھ دن یہ باقیوں سے اوپر دکھے گا۔';

  @override
  String get adsBoostWithCoins => 'کوائنز سے بوسٹ کریں';

  @override
  String get adsYourAd => 'آپ کا اشتہار';

  @override
  String get adsPostJobsSub => 'آجروں کے لیے: عملہ رکھیں';

  @override
  String get adsPostLocalSub => 'روزانہ، پارٹ ٹائم یا گھر کا کام';

  @override
  String get adsNeedEmployer => 'نوکری پوسٹ کرنے کے لیے آجر اکاؤنٹ چاہیے';

  @override
  String get adsNeedEmployerBody =>
      'آپ کا اکاؤنٹ آجر اکاؤنٹ نہیں ہے۔ نوکریاں پوسٹ کرنے اور درخواست دہندگان دیکھنے کے لیے آجر اکاؤنٹ سے سائن اپ کریں۔ ڈرائیور یا ہیلپر جیسے مقامی کام کے لیے لوکل نوکری پوسٹ کریں۔';

  @override
  String get adsEmployerOnWeb => 'کیریئر نوکریاں ویب سائٹ پر پوسٹ ہوتی ہیں، وہیں درخواست دہندگان بھی دکھتے ہیں۔';

  @override
  String get adsOpenWebsite => 'ویب سائٹ کھولیں';
}
