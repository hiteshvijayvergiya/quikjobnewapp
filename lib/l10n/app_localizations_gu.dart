// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get commonBack => 'પાછળ';

  @override
  String get commonCancel => 'રદ કરો';

  @override
  String get commonTryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get commonLoading => 'લોડ થઈ રહ્યું છે';

  @override
  String get commonLogIn => 'લૉગ ઇન કરો';

  @override
  String get commonCreateAccount => 'એકાઉન્ટ બનાવો';

  @override
  String get commonSave => 'સાચવો';

  @override
  String get commonDelete => 'કાઢી નાખો';

  @override
  String get commonClose => 'બંધ કરો';

  @override
  String get commonGoHome => 'હોમ પર જાઓ';

  @override
  String get commonShowAll => 'બધું બતાવો';

  @override
  String get commonVerified => 'ચકાસાયેલ';

  @override
  String get commonVerify => 'ચકાસો';

  @override
  String get commonSomethingWrong => 'અમારી બાજુએ કંઈક ખોટું થયું';

  @override
  String get commonNotFound => 'મળ્યું નહીં';

  @override
  String get commonOffline => 'તમે ઑફલાઇન છો';

  @override
  String get commonCouldNotLoad => 'આ લોડ થઈ શક્યું નહીં';

  @override
  String get commonLoadMoreFailed => 'વધુ લોડ થઈ શક્યું નહીં. ફરી પ્રયાસ કરો';

  @override
  String get commonPageNotFound => 'પેજ મળ્યું નહીં';

  @override
  String get commonPageNotFoundBody => 'આ લિંક જૂની હોઈ શકે અથવા ખોટી લખાઈ હોઈ શકે.';

  @override
  String get commonMaintenance => 'અમે થોડી મિનિટોમાં પાછા આવીશું.';

  @override
  String get apiUploadFailed => 'અપલોડ નિષ્ફળ ગયું. ફરી પ્રયાસ કરો.';

  @override
  String get apiFileLoadFailed => 'ફાઇલ લોડ થઈ શકી નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get apiTimeout => 'સર્વરે બહુ સમય લીધો. ફરી પ્રયાસ કરો.';

  @override
  String get apiNoConnection => 'સર્વર સુધી પહોંચી શક્યા નહીં. તમારું કનેક્શન તપાસો.';

  @override
  String get fmtJustNow => 'હમણાં જ';

  @override
  String fmtMinAgo(int n) {
    return '$n મિનિટ પહેલાં';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n કલાક પહેલાં';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n દિવસ પહેલાં';
  }

  @override
  String get fmtMonths => 'જાન્યુ,ફેબ્રુ,માર્ચ,એપ્રિલ,મે,જૂન,જુલાઈ,ઑગ,સપ્ટે,ઑક્ટો,નવે,ડિસે';

  @override
  String get fmtFresher => 'ફ્રેશર';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ વર્ષ';
  }

  @override
  String fmtYears(int n) {
    return '$n વર્ષ';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max વર્ષ';
  }

  @override
  String valEnter(String label) {
    return '$label દાખલ કરો.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label માં ઓછામાં ઓછા $min અક્ષર જોઈએ.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label માં વધુમાં વધુ $max અક્ષર હોઈ શકે.';
  }

  @override
  String get valYourName => 'તમારું નામ';

  @override
  String get valEmailEmpty => 'તમારો ઇમેઇલ દાખલ કરો.';

  @override
  String get valEmailLong => 'આ ઇમેઇલ બહુ લાંબો છે.';

  @override
  String get valEmailBad => 'સાચો ઇમેઇલ દાખલ કરો, જેમ કે name@example.com.';

  @override
  String get valPhoneEmpty => 'તમારો મોબાઇલ નંબર દાખલ કરો.';

  @override
  String valPhoneBad(String example) {
    return 'સાચો મોબાઇલ નંબર દાખલ કરો, જેમ કે $example.';
  }

  @override
  String get valPasswordEmpty => 'પાસવર્ડ દાખલ કરો.';

  @override
  String valPasswordMin(int n) {
    return 'ઓછામાં ઓછા $n અક્ષર વાપરો.';
  }

  @override
  String valPasswordMax(int n) {
    return 'વધુમાં વધુ $n અક્ષર વાપરો.';
  }

  @override
  String get valPasswordRepeat => 'અલગ અલગ અક્ષરો વાપરો, એક જ અક્ષર વારંવાર નહીં.';

  @override
  String get valLoginPasswordEmpty => 'તમારો પાસવર્ડ દાખલ કરો.';

  @override
  String get valLoginWrong => 'ઇમેઇલ, મોબાઇલ નંબર અથવા પાસવર્ડ ખોટો છે.';

  @override
  String get valIdentifierEmpty => 'તમારો ઇમેઇલ અથવા મોબાઇલ નંબર દાખલ કરો.';

  @override
  String get valIdentifierLong => 'તમારો ઇમેઇલ અથવા મોબાઇલ નંબર વધુમાં વધુ 254 અક્ષરનો હોઈ શકે.';

  @override
  String get valOtpEmpty => 'કોડ દાખલ કરો.';

  @override
  String valOtpBad(int n) {
    return '$n અંકનો કોડ દાખલ કરો.';
  }

  @override
  String attrAsText(String label) {
    return '$label લખાણ તરીકે દાખલ કરો.';
  }

  @override
  String attrAsNumber(String label) {
    return '$label નંબર તરીકે દાખલ કરો.';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label વર્ષ તરીકે દાખલ કરો, જેમ કે $year.';
  }

  @override
  String attrAsRange(String label) {
    return '$label થી અને સુધી તરીકે દાખલ કરો.';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label નંબરોમાં દાખલ કરો.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label માં \"થી\" એ \"સુધી\" કરતાં વધુ ન હોઈ શકે.';
  }

  @override
  String attrPickOne(String label) {
    return '$label માટે એક વિકલ્પ પસંદ કરો.';
  }

  @override
  String attrPickListed(String label) {
    return '$label માટે ફક્ત યાદીમાંના વિકલ્પો પસંદ કરો.';
  }

  @override
  String attrYesNo(String label) {
    return '$label માટે હા અથવા ના પસંદ કરો.';
  }

  @override
  String attrAsDate(String label) {
    return '$label તારીખ તરીકે દાખલ કરો.';
  }

  @override
  String attrPick(String label) {
    return '$label પસંદ કરો.';
  }

  @override
  String get navHome => 'હોમ';

  @override
  String get navJobs => 'નોકરીઓ';

  @override
  String get navPost => 'પોસ્ટ';

  @override
  String get navChats => 'ચૅટ';

  @override
  String get navAccount => 'એકાઉન્ટ';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $count વાંચ્યા વગરના';
  }

  @override
  String get accountNotSignedIn => 'તમે સાઇન ઇન નથી';

  @override
  String get accountSignInPitch => 'અરજી કરવા, જાહેરાતો સેવ કરવા અને ચૅટ કરવા સાઇન ઇન કરો.';

  @override
  String get accountMyApplications => 'મારી અરજીઓ';

  @override
  String get accountSavedJobs => 'સેવ કરેલી નોકરીઓ';

  @override
  String get accountSavedAds => 'સેવ કરેલી જાહેરાતો';

  @override
  String get accountMyAds => 'મારી જાહેરાતો';

  @override
  String get accountMyLocalJobs => 'મારી લોકલ નોકરીઓ';

  @override
  String get accountHelp => 'મદદ અને સપોર્ટ';

  @override
  String get accountSafety => 'સલામતી ટિપ્સ';

  @override
  String get accountDisclaimer => 'અસ્વીકરણ અને સ્રોત';

  @override
  String get accountPrivacyPolicy => 'પ્રાઇવસી પૉલિસી';

  @override
  String get accountTerms => 'નિયમો અને શરતો';

  @override
  String get accountProfile => 'પ્રોફાઇલ';

  @override
  String get accountRewards => 'કોઇન અને ઇનામ';

  @override
  String get accountContact => 'ફોન અને ઇમેઇલ';

  @override
  String get accountPassword => 'પાસવર્ડ';

  @override
  String get accountSessions => 'તમે ક્યાં લૉગ ઇન છો';

  @override
  String get accountNotifications => 'સૂચનાઓ';

  @override
  String get accountPrivacy => 'પ્રાઇવસી';

  @override
  String get accountDelete => 'એકાઉન્ટ ડિલીટ કરો';

  @override
  String get accountSignOut => 'સાઇન આઉટ';

  @override
  String get accountSignOutQ => 'સાઇન આઉટ કરવું છે?';

  @override
  String get accountSignOutBody => 'તમે ગમે ત્યારે ફરી સાઇન ઇન કરી શકો છો.';

  @override
  String get accountSignedOut => 'સાઇન આઉટ થઈ ગયા';

  @override
  String get accountAppearance => 'દેખાવ';

  @override
  String get accountThemeAuto => 'ઑટો';

  @override
  String get accountThemeLight => 'લાઇટ';

  @override
  String get accountThemeDark => 'ડાર્ક';

  @override
  String get accountLanguage => 'ભાષા';

  @override
  String get accountLanguageSystem => 'ઑટો';

  @override
  String accountUnreadTooltip(int count) {
    return 'એકાઉન્ટ, $count વાંચ્યા વગરની સૂચનાઓ';
  }

  @override
  String get pushTitle => 'આ ડિવાઇસ પર સૂચનાઓ';

  @override
  String get pushOffBody => 'નવા મેસેજ, અરજી અને અલર્ટની સૂચના અહીં જ મેળવો, ઍપ બંધ હોય તો પણ.';

  @override
  String get pushOnBody => 'ચાલુ છે. નીચે ઍપમાં ટિક કરેલા દરેક વિષયની સૂચના આ ડિવાઇસ પર દેખાશે.';

  @override
  String get pushTurnOn => 'ચાલુ કરો';

  @override
  String get pushTurnOff => 'બંધ કરો';

  @override
  String get pushBlocked => 'આ ફોન પર QuikJobની સૂચનાઓ બંધ છે. ફોનના સેટિંગમાં મંજૂરી આપો.';

  @override
  String get pushOpenSettings => 'ફોન સેટિંગ ખોલો';

  @override
  String get pushFailed => 'આ બદલી શકાયું નહીં. ઇન્ટરનેટ તપાસો અને ફરી પ્રયત્ન કરો.';

  @override
  String get notifTitle => 'સૂચનાઓ';

  @override
  String get notifLoginTitle => 'તમારી સૂચનાઓ જોવા લૉગ ઇન કરો';

  @override
  String get notifEmptyBody => 'તમારી જાહેરાતો, લોકલ નોકરીઓ, અરજીઓ, ઑફર અને કોઇનની અપડેટ અહીં દેખાશે.';

  @override
  String get notifNothingUnread => 'વાંચ્યા વગરનું કંઈ નથી';

  @override
  String get notifReadEverything => 'તમે બધું વાંચી લીધું છે.';

  @override
  String get notifEmptyTitle => 'હજુ કોઈ સૂચના નથી';

  @override
  String get notifMarkAllRead => 'બધું વાંચ્યું તરીકે ચિહ્નિત કરો';

  @override
  String get notifSettings => 'સૂચના સેટિંગ્સ';

  @override
  String notifUnreadCount(int count) {
    return '$count વાંચ્યા વગરની';
  }

  @override
  String get notifAll => 'બધું';

  @override
  String get notifUnread => 'વાંચ્યા વગરની';

  @override
  String get notifToday => 'આજે';

  @override
  String get notifEarlier => 'અગાઉની';

  @override
  String attrAtLeast(String label, String value) {
    return '$label ઓછામાં ઓછું $value હોવું જોઈએ.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label વધુમાં વધુ $value હોઈ શકે.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName અપડેટ થઈ રહ્યું છે';
  }

  @override
  String get adsBuySellRent => 'ખરીદો, વેચો અને ભાડે આપો';

  @override
  String get adsSearchHint => 'કાર, ફોન, ફ્લેટ શોધો…';

  @override
  String get adsClearSearch => 'શોધ સાફ કરો';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count જાહેરાતો', one: '$count જાહેરાત', zero: '$count જાહેરાતો');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'કોઈ જાહેરાત મળી નહીં';

  @override
  String get adsNoMatchBody => 'બીજી શોધ અથવા ઓછા ફિલ્ટર અજમાવો.';

  @override
  String get adsSold => 'વેચાઈ ગયું';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago પોસ્ટ કર્યું · $views વાર જોવાયું';
  }

  @override
  String get adsKeyDetails => 'મુખ્ય વિગતો';

  @override
  String get adsDescription => 'વર્ણન';

  @override
  String get adsSeller => 'વેચનાર';

  @override
  String get adsSafetyTip => 'સલામત રહો: જાહેર જગ્યાએ મળો અને પૈસા આપતા પહેલાં વસ્તુ તપાસો. જેને મળ્યા નથી તેને ક્યારેય ઑનલાઇન ટોકન રકમ ન આપો.';

  @override
  String get adsSimilar => 'મળતી આવતી જાહેરાતો';

  @override
  String adsPhotoOf(int n, int total) {
    return 'ફોટો $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date થી સભ્ય';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ચાલુ જાહેરાતો',
      one: '$count ચાલુ જાહેરાત',
      zero: '$count ચાલુ જાહેરાતો',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'ફોન ચકાસાયેલ';

  @override
  String get adsSavedMsg => 'સેવ કર્યું';

  @override
  String get adsNoNumber => 'આ વેચનારે નંબર શેર કર્યો નથી. તેના બદલે ચૅટ કરો.';

  @override
  String adsCallNumber(String phone) {
    return '$phone પર કૉલ કરો';
  }

  @override
  String get adsRemoveFromSaved => 'સેવ કરેલામાંથી કાઢો';

  @override
  String get adsCall => 'કૉલ';

  @override
  String get adsChat => 'ચૅટ';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count જાહેરાતો', one: '$count જાહેરાત', zero: '$count જાહેરાતો');
    return '$_temp0 · મેનેજ કરો, રિન્યૂ કરો અને વેચાયેલ માર્ક કરો';
  }

  @override
  String get adsMyAdsIntro => 'તમારી જાહેરાતો પોસ્ટ, મેનેજ અને રિન્યૂ કરો';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" જલ્દી પૂરી થશે';
  }

  @override
  String get adsRenewToKeep => 'તેને લિસ્ટમાં રાખવા મફતમાં રિન્યૂ કરો.';

  @override
  String get adsPostAnAd => 'જાહેરાત પોસ્ટ કરો';

  @override
  String get adsNothingHere => 'અહીં કંઈ નથી';

  @override
  String get adsNoneYet => 'તમે હજી કોઈ જાહેરાત પોસ્ટ કરી નથી';

  @override
  String get adsSoldEmpty => 'તમે વેચાયેલ માર્ક કરેલી જાહેરાતો અહીં દેખાશે.';

  @override
  String get adsStatusEmpty => 'આ સ્ટેટસની કોઈ જાહેરાત નથી. બીજું ટૅબ પસંદ કરો.';

  @override
  String get adsNoneYetBody => 'જાહેરાત પોસ્ટ કરો: તે મફત છે અને એક મિનિટ લાગે છે.';

  @override
  String get adsShowAll => 'બધી જાહેરાતો બતાવો';

  @override
  String get adsActPublish => 'પ્રકાશિત કરો';

  @override
  String get adsActPublishDone => 'મોકલ્યું. ઝડપી તપાસ પછી તે લાઇવ થશે.';

  @override
  String get adsActRenew => 'મફત રિન્યૂ કરો';

  @override
  String get adsActRenewDone => 'રિન્યૂ થયું.';

  @override
  String get adsActSold => 'વેચાયેલ માર્ક કરો';

  @override
  String get adsActSoldDone => 'વેચાયેલ માર્ક કર્યું.';

  @override
  String get adsActRented => 'ભાડે અપાયેલ માર્ક કરો';

  @override
  String get adsActRentedDone => 'ભાડે અપાયેલ માર્ક કર્યું.';

  @override
  String get adsActPause => 'હમણાં છુપાવો';

  @override
  String get adsActPauseDone => 'છુપાવ્યું. ફક્ત તમે જ જોઈ શકો છો.';

  @override
  String get adsActResume => 'ફરી બતાવો';

  @override
  String get adsActResumeDone => 'ફરી દેખાય છે.';

  @override
  String get adsActDeleteDone => 'ડિલીટ થયું.';

  @override
  String get adsDeleteQ => 'આ જાહેરાત ડિલીટ કરવી છે?';

  @override
  String get adsDeleteBody => 'તે ખરીદનારાઓ માટે તરત હટી જશે અને પાછી લાવી શકાશે નહીં. ડિલીટ કરેલી જાહેરાત પણ તમારી મફત જાહેરાતોમાં ગણાય છે.';

  @override
  String get adsKeepIt => 'રહેવા દો';

  @override
  String get adsDeleteAd => 'જાહેરાત ડિલીટ કરો';

  @override
  String get adsMarkSoldQ => 'વેચાયેલ માર્ક કરવું છે?';

  @override
  String get adsMarkRentedQ => 'ભાડે અપાયેલ માર્ક કરવું છે?';

  @override
  String get adsSoldWhere => 'તે ક્યાં વેચાયું? આનાથી આગલી વખતે અમે તમને વધુ સારા ખરીદનાર બતાવી શકીશું.';

  @override
  String adsEditToFix(String problems) {
    return '$problems સુધારવા માટે જાહેરાતમાં ફેરફાર કરો.';
  }

  @override
  String get adsNoCity => 'હજી કોઈ શહેર નથી';

  @override
  String adsPostedAgo(String ago) {
    return '$ago પોસ્ટ કર્યું';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago બનાવ્યું';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count વાર જોવાયું',
      one: '$count વાર જોવાયું',
      zero: '$count વાર જોવાયું',
    );
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ચૅટ', one: '$count ચૅટ', zero: '$count ચૅટ');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count વાર સેવ', one: '$count વાર સેવ', zero: '$count વાર સેવ');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'આજે પૂરી થશે';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count દિવસમાં પૂરી થશે',
      one: '$count દિવસમાં પૂરી થશે',
      zero: '$count દિવસમાં પૂરી થશે',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'હજી $count દિવસ લાઇવ રહેશે',
      one: 'હજી $count દિવસ લાઇવ રહેશે',
      zero: 'હજી $count દિવસ લાઇવ રહેશે',
    );
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'અમારી ટીમે હટાવી.';

  @override
  String get adsFixAndPublish => 'સુધારો કરીને ફરી પબ્લિશ કરો.';

  @override
  String get adsPendingNote => 'અમારી ટીમ નવી જાહેરાતો ઝડપથી તપાસે છે. લાઇવ થાય ત્યારે અમે તમને જણાવીશું.';

  @override
  String get adsEdit => 'સંપાદિત કરો';

  @override
  String get adsPickCategory => 'કૅટેગરી પસંદ કરો.';

  @override
  String get adsLabelTitle => 'જાહેરાતનું શીર્ષક';

  @override
  String get adsLabelDescription => 'વર્ણન';

  @override
  String get adsPhotosUploading => 'ફોટા અપલોડ થઈ જાય ત્યાં સુધી રાહ જુઓ.';

  @override
  String get adsPhotosFailed => 'જે ફોટા અપલોડ ન થયા તે કાઢી નાખો, અથવા ફરી ઉમેરો.';

  @override
  String adsPhotosMax(int max) {
    return 'વધુમાં વધુ $max ફોટા ઉમેરો.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ઓછામાં ઓછા $count ફોટા ઉમેરો.',
      one: 'ઓછામાં ઓછો $count ફોટો ઉમેરો.',
      zero: 'ઓછામાં ઓછા $count ફોટા ઉમેરો.',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'કિંમત દાખલ કરો.';

  @override
  String get adsPickCity => 'યાદીમાંથી શહેર પસંદ કરો.';

  @override
  String get adsStepCategory => 'શ્રેણી';

  @override
  String get adsStepCategoryHead => 'તમે શું પોસ્ટ કરી રહ્યા છો?';

  @override
  String get adsStepDetails => 'વિગતો';

  @override
  String get adsStepDetailsHead => 'તમે શું વેચી રહ્યા છો તેનું વર્ણન કરો';

  @override
  String get adsStepPhotos => 'ફોટા';

  @override
  String get adsAddPhotos => 'ફોટા ઉમેરો';

  @override
  String get adsStepPrice => 'કિંમત અને જગ્યા';

  @override
  String get adsStepPriceHead => 'કિંમત અને જગ્યા નક્કી કરો';

  @override
  String get adsStepReview => 'રિવ્યૂ';

  @override
  String get adsStepReviewHead => 'તમારી જાહેરાત તપાસો';

  @override
  String get adsPostFree => 'મફત જાહેરાત પોસ્ટ કરો';

  @override
  String get adsEditYourAd => 'તમારી જાહેરાતમાં ફેરફાર કરો';

  @override
  String get adsFieldsFailed => 'આ કૅટેગરીના ફીલ્ડ લોડ થઈ શક્યા નહીં. તમારું કનેક્શન તપાસીને ફરી પ્રયાસ કરો.';

  @override
  String get adsFieldsLoading => 'આ કૅટેગરીના ફીલ્ડ લોડ થઈ રહ્યા છે…';

  @override
  String get adsPhotosOpenFailed => 'તમારા ફોટા ખોલી શકાયા નહીં. ફરી પ્રયાસ કરો.';

  @override
  String adsPhotosUpTo(int max) {
    return 'એક જાહેરાતમાં $max ફોટા સુધી ઉમેરી શકાય.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types ફોટો વાપરો.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: ફોટો વધુમાં વધુ $mb MB નો હોઈ શકે.';
  }

  @override
  String get adsFileEmpty => 'ફાઇલ ખાલી છે.';

  @override
  String get adsSetCover => 'કવર ફોટો તરીકે સેટ કર્યો.';

  @override
  String adsMovedTo(int n) {
    return 'સ્થાન $n પર ખસેડ્યો.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'પગલું $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'પગલું $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'લગભગ એક મિનિટ લાગે છે';

  @override
  String get adsLimitHit => 'તમે મફત જાહેરાતોની મર્યાદા સુધી પહોંચી ગયા છો';

  @override
  String get adsPleaseCheck => 'કૃપા કરીને તમારી જાહેરાત તપાસો';

  @override
  String get adsGoToMyAds => 'મારી જાહેરાતો પર જાઓ';

  @override
  String get adsSaveChanges => 'ફેરફાર સેવ કરો';

  @override
  String get adsSaveDraft => 'ડ્રાફ્ટ તરીકે સેવ કરો';

  @override
  String get adsPublishAd => 'જાહેરાત પબ્લિશ કરો';

  @override
  String get adsContinue => 'ચાલુ રાખો';

  @override
  String get adsChange => 'બદલો';

  @override
  String get adsChangeCategory => 'કૅટેગરી બદલો';

  @override
  String get adsTitleLabel => 'જાહેરાતનું શીર્ષક *';

  @override
  String get adsTitleHint => 'બ્રાન્ડ, મોડેલ અને ખરીદનાર જે ખાસ વાત શોધે છે તે';

  @override
  String get adsCheckConnection => 'તમારું કનેક્શન તપાસો, પછી ફરી પ્રયાસ કરો.';

  @override
  String get adsFieldsFailedTitle => 'આ કૅટેગરીના ફીલ્ડ લોડ થઈ શક્યા નહીં';

  @override
  String get adsDetailsLoading => 'આ કૅટેગરીની વિગતો લોડ થઈ રહી છે…';

  @override
  String get adsDescriptionLabel => 'વર્ણન *';

  @override
  String get adsDescriptionHint => 'હાલત, કેટલું જૂનું, સાથે શું મળશે, કેમ વેચો છો';

  @override
  String get adsDescriptionHelp => 'ફોન નંબર ન લખો: ખરીદનાર ચૅટ દ્વારા સલામત રીતે તમારો સંપર્ક કરે છે.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'ઓછામાં ઓછા $min અક્ષર. ફોન નંબર ન લખો: ખરીદનાર ચૅટ દ્વારા સલામત રીતે તમારો સંપર્ક કરે છે.';
  }

  @override
  String adsPhotosIntro(int max) {
    return '$max ફોટા સુધી ઉમેરો. પહેલો ફોટો કવર બને છે.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return '$max ફોટા સુધી ઉમેરો, ઓછામાં ઓછા $min. પહેલો ફોટો કવર બને છે.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'ફોટા ઉમેરો, $max માંથી $count ઉમેર્યા';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max ઉમેર્યા';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · દરેક $mb MB સુધી. ક્રમ બદલવા તીર વાપરો; પહેલો ફોટો કવર છે.';
  }

  @override
  String get adsPrice => 'કિંમત';

  @override
  String get adsAmountLabel => 'રકમ *';

  @override
  String get adsPriceIsFor => 'કિંમત શેના માટે';

  @override
  String get adsYouAre => 'તમે છો';

  @override
  String get adsYouAreHint => 'વૈકલ્પિક. ખાલી રાખશો તો તમારા એકાઉન્ટનો પ્રકાર વાપરીશું.';

  @override
  String get adsCity => 'શહેર';

  @override
  String get adsCityHint => 'તમારું શહેર લખો';

  @override
  String get adsLocality => 'વિસ્તાર અથવા લોકાલિટી';

  @override
  String get adsLocalityHint => 'વૈકલ્પિક, જેમ કે તમારો વિસ્તાર';

  @override
  String get adsAreaNote => 'ખરીદનાર ફક્ત વિસ્તાર જુએ છે, તમારું ચોક્કસ સરનામું ક્યારેય નહીં.';

  @override
  String get adsYes => 'હા';

  @override
  String get adsNo => 'ના';

  @override
  String get adsTitle => 'શીર્ષક';

  @override
  String get adsPlace => 'જગ્યા';

  @override
  String get adsNoneYetShort => 'હજી કંઈ નથી';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ફોટા', one: '$count ફોટો', zero: '$count ફોટા');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'મોટા ભાગની જાહેરાતો તરત લાઇવ થાય છે; કેટલીક પહેલાં અમારી ટીમ તપાસે છે.';

  @override
  String get adsReviewNote => 'અમારી ટીમ દરેક જાહેરાત પહેલાં તપાસે છે, સામાન્ય રીતે 30 મિનિટમાં.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count કૅટેગરી', one: '$count કૅટેગરી', zero: '$count કૅટેગરી');
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'ફોટો $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'ફોટો $n, કવર';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, અપલોડ થઈ રહ્યો છે';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, નિષ્ફળ: $error';
  }

  @override
  String get adsUploadFailed => 'અપલોડ નિષ્ફળ';

  @override
  String get adsCover => 'કવર';

  @override
  String get adsUploading => 'અપલોડ થઈ રહ્યું છે';

  @override
  String adsRemovePhoto(int n) {
    return 'ફોટો $n કાઢો';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'ફોટો $n આગળ ખસેડો';
  }

  @override
  String adsMakeCover(int n) {
    return 'ફોટો $n ને કવર બનાવો';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'ફોટો $n પાછળ ખસેડો';
  }

  @override
  String get adsDoneDraft => 'ડ્રાફ્ટ તરીકે સેવ થયું';

  @override
  String get adsDoneChangesLive => 'તમારા ફેરફાર લાઇવ છે';

  @override
  String get adsDoneLive => 'તમારી જાહેરાત લાઇવ છે';

  @override
  String get adsDoneChangesReview => 'તમારા ફેરફાર તપાસમાં છે';

  @override
  String get adsDoneReview => 'તમારી જાહેરાત તપાસમાં છે';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" સેવ થઈ ગઈ. તૈયાર હો ત્યારે મારી જાહેરાતોમાંથી પબ્લિશ કરો.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" હવે ખરીદનારાઓને દેખાય છે.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" ઝડપી તપાસ પછી લાઇવ થશે. અમે તમને જણાવીશું.';
  }

  @override
  String get adsDoneSaved => 'સેવ કર્યું';

  @override
  String get adsDonePassed => 'પાસ થયું';

  @override
  String get adsDoneAfterPublish => 'તમે પબ્લિશ કરો પછી';

  @override
  String get adsDoneWithin30 => 'સામાન્ય રીતે 30 મિનિટમાં';

  @override
  String get adsDoneLiveStep => 'લાઇવ';

  @override
  String get adsDoneBuyersSee => 'ખરીદનાર તેને જોઈ શકે છે';

  @override
  String get adsDoneThenBuyersSee => 'પછી ખરીદનાર તેને જોઈ શકશે';

  @override
  String get adsSeeYourAd => 'તમારી જાહેરાત જુઓ';

  @override
  String get adsPostAnother => 'બીજી જાહેરાત પોસ્ટ કરો';

  @override
  String get savedRemoved => 'સેવ કરેલામાંથી કાઢ્યું';

  @override
  String get savedTabAds => 'જાહેરાતો';

  @override
  String get savedTabJobs => 'નોકરીઓ';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સેવ કરેલી જાહેરાતો',
      one: '$count સેવ કરેલી જાહેરાત',
      zero: '$count સેવ કરેલી જાહેરાતો',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સેવ કરેલી નોકરીઓ',
      one: '$count સેવ કરેલી નોકરી',
      zero: '$count સેવ કરેલી નોકરીઓ',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'સેવ કર્યું';

  @override
  String savedRemoveItem(String title) {
    return '$title ને સેવ કરેલામાંથી કાઢો';
  }

  @override
  String get savedNoAds => 'હજી કોઈ જાહેરાત સેવ કરી નથી';

  @override
  String get savedNoAdsBody => 'કોઈ પણ જાહેરાત પર દિલ ટૅપ કરો, તે અહીં રહેશે અને પછી જોઈ શકશો.';

  @override
  String get savedBrowseAds => 'જાહેરાતો જુઓ';

  @override
  String get savedNoJobs => 'હજુ કોઈ સેવ નોકરી નથી';

  @override
  String get savedNoJobsBody => 'નોકરીઓ સેવ કરો, સરખાવો અને પછી અરજી કરો.';

  @override
  String get savedFindJobs => 'નોકરીઓ શોધો';

  @override
  String get ljPayOnDiscussion => 'પગાર વાતચીત પછી';

  @override
  String get ljVerifiedNumber => 'ચકાસાયેલ નંબર';

  @override
  String get ljUrgent => 'તાત્કાલિક';

  @override
  String get ljEnterAmount => 'રકમ દાખલ કરો.';

  @override
  String get ljWholeAmounts => 'પૂરી રકમ વાપરો, દશાંશ નહીં.';

  @override
  String ljTooSmall(int n) {
    return 'બહુ નાનું: નંબર >=$n હોવો જોઈએ';
  }

  @override
  String ljTooBig(int n) {
    return 'બહુ મોટું: નંબર <=$n હોવો જોઈએ';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'ઓછામાં ઓછા $n અક્ષર લખો.';
  }

  @override
  String get ljPickKind => 'કામનો પ્રકાર પસંદ કરો.';

  @override
  String get ljLabelTitle => 'શીર્ષક';

  @override
  String get ljLabelDescription => 'વર્ણન';

  @override
  String get ljLabelPosterName => 'માલિક અથવા દુકાનનું નામ';

  @override
  String get ljEnterOpenings => 'જગ્યાઓની સંખ્યા દાખલ કરો.';

  @override
  String ljMaxOpenings(int n) {
    return 'વધુમાં વધુ $n જગ્યાઓ રાખો.';
  }

  @override
  String get ljLowestPayToo => 'સૌથી ઓછો પગાર પણ દાખલ કરો, અથવા બંને ખાલી રાખો.';

  @override
  String get ljHighestBelowLowest => 'સૌથી વધુ પગાર સૌથી ઓછા પગારથી ઓછો ન હોઈ શકે.';

  @override
  String get ljPickCity => 'યાદીમાંથી શહેર પસંદ કરો.';

  @override
  String get ljListIntro => 'તમારી નજીક રોજનું અને મહિનાનું કામ. એક ટૅપમાં કૉલ, WhatsApp અથવા રસ બતાવો.';

  @override
  String get ljSearchHint => 'ડ્રાઇવર, રસોઇયો, ડિલિવરી, સિક્યુરિટી';

  @override
  String get ljClearSearch => 'શોધ સાફ કરો';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count લોકલ નોકરીઓ',
      one: '$count લોકલ નોકરી',
      zero: '$count લોકલ નોકરીઓ',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'કોઈ લોકલ નોકરી મળી નહીં';

  @override
  String ljNothingFor(String query) {
    return '\"$query\" માટે કંઈ મળ્યું નહીં. ટૂંકો શબ્દ અથવા ઓછા ફિલ્ટર અજમાવો.';
  }

  @override
  String get ljTryFewerFilters => 'ઓછા ફિલ્ટર અથવા બીજું શહેર અજમાવો.';

  @override
  String get ljReportJob => 'આ નોકરીની ફરિયાદ કરો';

  @override
  String get ljReportThanks => 'આભાર. અમારી ટીમ ફરિયાદ થયેલી નોકરીઓ તપાસે છે અને નિયમ તોડતી નોકરીઓ હટાવે છે.';

  @override
  String get ljErrNotOpen => 'આ નોકરી હવે ખુલ્લી નથી. નીચે મળતી આવતી નોકરીઓ જુઓ.';

  @override
  String get ljErrNoNumber => 'પોસ્ટ કરનારે નંબર શેર કર્યો નથી. \"મને રસ છે\" ટૅપ કરો, તે તમને કૉલ કરી શકશે.';

  @override
  String get ljErrAlreadyInterested => 'તમે પહેલેથી રસ બતાવ્યો છે. પોસ્ટ કરનાર પાસે તમારો નંબર છે.';

  @override
  String get ljErrForbidden => 'તમારું એકાઉન્ટ હમણાં આ કરી શકતું નથી. આ ખોટું લાગે તો સપોર્ટનો સંપર્ક કરો.';

  @override
  String get ljFactPaid => 'પગાર';

  @override
  String get ljFactShift => 'શિફ્ટ';

  @override
  String get ljFactWorkers => 'કામદારો';

  @override
  String get ljFactOpenings => 'ખાલી જગ્યાઓ';

  @override
  String get ljFactStarts => 'શરૂઆત';

  @override
  String ljOwnerNote(String status) {
    return 'આ તમારી પોસ્ટ છે ($status). કામદારો તેને આ રીતે જુએ છે.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'સ્ટાફ પ્રિવ્યૂ: $status. આ પોસ્ટ જાહેર નથી.';
  }

  @override
  String get ljFilled => 'જગ્યા ભરાઈ ગઈ. પોસ્ટ કરનાર હવે આ માટે કૉલ લેતા નથી.';

  @override
  String ljFilledOn(String date) {
    return '$date ના રોજ જગ્યા ભરાઈ. પોસ્ટ કરનાર હવે આ માટે કૉલ લેતા નથી.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'આ પોસ્ટ $status છે. પોસ્ટ કરનાર હવે આ માટે કૉલ લેતા નથી.';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago પોસ્ટ કર્યું';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count વાર જોવાઈ', one: '$count વાર જોવાઈ', zero: '$count વાર જોવાઈ');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'કામદાર વિશે';

  @override
  String get ljAboutWork => 'કામ વિશે';

  @override
  String get ljLocation => 'સ્થાન';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · ચોક્કસ સરનામું કૉલ પર જણાવાશે';
  }

  @override
  String get ljPostedBy => 'પોસ્ટ કરનાર';

  @override
  String get ljMobileVerified => 'મોબાઇલ ચકાસાયેલ';

  @override
  String get ljMobileNotVerified => 'મોબાઇલ ચકાસાયેલ નથી';

  @override
  String ljMemberSince(int year) {
    return '$year થી સભ્ય';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ચાલુ પોસ્ટ', one: '$count ચાલુ પોસ્ટ', zero: '$count ચાલુ પોસ્ટ');
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date સુધી ખુલ્લી';
  }

  @override
  String ljStaySafe(String site) {
    return 'સલામત રહો: દિવસના અજવાળામાં કામની જગ્યાએ મળો. નોકરી માટે ક્યારેય ફી, ડિપોઝિટ કે યુનિફોર્મ ચાર્જ ન આપો. $site ક્યારેય OTP માગતું નથી.';
  }

  @override
  String get ljSimilarNear => 'તમારી નજીક મળતી આવતી નોકરીઓ';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'ડાયલર ખોલી શકાયું નહીં. નંબર $phone છે';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp ખોલી શકાયું નહીં. નંબર $phone છે';
  }

  @override
  String ljInterestSent(String name) {
    return 'હવે $name પાસે તમારો નંબર છે. મોટા ભાગના પોસ્ટ કરનાર એક દિવસમાં કૉલ કરે છે.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'નંબર છુપાયેલો છે: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'પોસ્ટ કરનારનો નંબર: $phone';
  }

  @override
  String get ljChatPoster => 'પોસ્ટ કરનાર સાથે ચૅટ કરો';

  @override
  String get ljSent => 'મોકલ્યું';

  @override
  String get ljInterested => 'રસ છે';

  @override
  String get ljIAmInterested => 'મને રસ છે';

  @override
  String ljInterestBody(String name) {
    return '$name ને તમારું નામ અને મોબાઇલ નંબર મળશે અને તે તમને કૉલ કરી શકશે.';
  }

  @override
  String get ljInterestLineLabel => 'પોસ્ટ કરનાર માટે એક લાઇન (વૈકલ્પિક)';

  @override
  String get ljInterestLineHint => 'જેમ કે મને 2 વર્ષનો અનુભવ છે અને નજીકમાં રહું છું. કાલથી શરૂ કરી શકું છું.';

  @override
  String get ljNeverPay => 'નોકરી મેળવવા ક્યારેય ફી કે ડિપોઝિટ ન આપો.';

  @override
  String get ljSend => 'મોકલો';

  @override
  String get ljSending => 'મોકલી રહ્યા છીએ';

  @override
  String get ljPickReason => 'કારણ પસંદ કરો.';

  @override
  String get ljTellWhatWrong => 'શું ખોટું છે તે અમને જણાવો.';

  @override
  String get ljReportAnonymous => 'પોસ્ટ કરનારને ફરિયાદ કોણે કરી તે જણાવાતું નથી.';

  @override
  String get ljWhatWrong => 'શું ખોટું છે?';

  @override
  String get ljAnythingElse => 'બીજું કંઈ (વૈકલ્પિક)';

  @override
  String get ljSendReport => 'ફરિયાદ મોકલો';

  @override
  String ljChooseLabel(String label) {
    return '$label પસંદ કરો';
  }

  @override
  String get ljYes => 'હા';

  @override
  String get ljNo => 'ના';

  @override
  String get ljFrom => 'ઓછામાં ઓછો';

  @override
  String get ljTo => 'સુધી';

  @override
  String get ljPickDate => 'તારીખ પસંદ કરો';

  @override
  String ljEgYear(int year) {
    return 'જેમ કે $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label પસંદ કરો';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. બદલો';
  }

  @override
  String get ljPick => 'પસંદ કરો';

  @override
  String get ljChange => 'બદલો';

  @override
  String get ljNoPlaceMatch => 'કંઈ મળ્યું નહીં';

  @override
  String get ljKeepTyping => 'લખવાનું ચાલુ રાખો, અથવા બીજી જોડણી અજમાવો.';

  @override
  String get ljCheckForm => 'કૃપા કરીને ફોર્મ તપાસો';

  @override
  String get ljStepKind => 'કામ';

  @override
  String get ljStepKindHead => 'કયા પ્રકારનું કામ?';

  @override
  String get ljStepDetails => 'વિગતો';

  @override
  String get ljStepDetailsHead => 'કામનું વર્ણન કરો';

  @override
  String get ljStepPay => 'પગાર અને જગ્યા';

  @override
  String get ljStepPayHead => 'પગાર અને જગ્યા';

  @override
  String get ljStepReview => 'તપાસ';

  @override
  String get ljStepReviewHead => 'તમારી પોસ્ટ તપાસો';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'પગલું $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'પગલું $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'મફત, લગભગ એક મિનિટ લાગે છે';

  @override
  String get ljPostTitle => 'લોકલ નોકરી પોસ્ટ કરો';

  @override
  String get ljEditTitle => 'તમારી પોસ્ટમાં ફેરફાર કરો';

  @override
  String get ljFieldsFailedLong => 'આ કામ માટેના પ્રશ્નો લોડ થઈ શક્યા નહીં. તમારું કનેક્શન તપાસીને ફરી પ્રયાસ કરો.';

  @override
  String get ljFieldsLoading => 'આ કામ માટેના પ્રશ્નો લોડ થઈ રહ્યા છે…';

  @override
  String get ljFieldsFailed => 'આ કામ માટેના પ્રશ્નો લોડ થઈ શક્યા નહીં';

  @override
  String get ljCheckConnection => 'તમારું કનેક્શન તપાસો, પછી ફરી પ્રયાસ કરો.';

  @override
  String get ljLimitHit => 'તમે તમારી મફત પોસ્ટ વાપરી લીધી છે';

  @override
  String get ljCheckPost => 'કૃપા કરીને તમારી પોસ્ટ તપાસો';

  @override
  String get ljGoMyPosts => 'મારી પોસ્ટ પર જાઓ';

  @override
  String get ljSaveChanges => 'ફેરફાર સેવ કરો';

  @override
  String get ljSaveDraft => 'ડ્રાફ્ટ તરીકે સેવ કરો';

  @override
  String get ljPostJob => 'નોકરી પોસ્ટ કરો';

  @override
  String get ljContinue => 'ચાલુ રાખો';

  @override
  String get ljPostingBecause => 'હું પોસ્ટ કરું છું કારણ કે *';

  @override
  String get ljNeedWorker => 'મારે કામદાર જોઈએ છે';

  @override
  String get ljNeedWork => 'મારે કામ જોઈએ છે';

  @override
  String get ljKindRequired => 'કામનો પ્રકાર *';

  @override
  String get ljJobTitleLabel => 'નોકરીનું શીર્ષક *';

  @override
  String get ljTitleHintSeek => 'જેમ કે અનુભવી ડ્રાઇવર ફુલ-ટાઇમ કામ શોધે છે';

  @override
  String get ljTitleHintHire => 'જેમ કે પોતાની બાઇક સાથે ડિલિવરી પાર્ટનર';

  @override
  String get ljNameLabelSeek => 'તમારું નામ *';

  @override
  String get ljNameLabelHire => 'તમારું નામ અથવા દુકાનનું નામ *';

  @override
  String get ljNameHintSeek => 'જેમ કે રમેશ પટેલ';

  @override
  String get ljNameHintHire => 'જેમ કે શ્રી રિટેલ માર્ટ';

  @override
  String get ljTiming => 'સમય';

  @override
  String get ljHowManySeek => 'કેટલા કામદારો (તમે અને તમારી ટીમ)?';

  @override
  String get ljHowManyHire => 'કેટલા લોકો?';

  @override
  String ljUpTo(int n) {
    return '$n સુધી';
  }

  @override
  String get ljStartSeek => 'ક્યારથી શરૂ કરી શકો (વૈકલ્પિક)';

  @override
  String get ljStartHire => 'કામ ક્યારથી શરૂ થશે (વૈકલ્પિક)';

  @override
  String get ljClearDate => 'તારીખ સાફ કરો';

  @override
  String get ljUrgentSeek => 'તાત્કાલિક: હું તરત શરૂ કરી શકું છું';

  @override
  String get ljUrgentHire => 'તાત્કાલિક: મારે આજે કે કાલે કોઈ જોઈએ છે';

  @override
  String get ljDescriptionLabel => 'વર્ણન *';

  @override
  String get ljDescHintSeek => 'તમારો અનુભવ, તમે કયા વિસ્તારોમાં કામ કરી શકો, ક્યારે ફ્રી છો…';

  @override
  String get ljDescHintHire => 'કામ શું છે, સમય, પગારનો દિવસ, તમે શું આપો છો (જમવાનું, રહેવાનું)…';

  @override
  String ljAtLeastChars(int n) {
    return 'ઓછામાં ઓછા $n અક્ષર.';
  }

  @override
  String get ljNoPhoneInDesc => 'ફોન નંબર ન લખો: લોકો કૉલ અને WhatsApp બટનથી સલામત રીતે તમારો સંપર્ક કરે છે.';

  @override
  String get ljPayExpect => 'તમે અપેક્ષા રાખો છો તે પગાર';

  @override
  String get ljPay => 'પગાર';

  @override
  String get ljUpToOptional => 'સુધી (વૈકલ્પિક)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. \"પગાર વાતચીત પછી\" માટે બંને ખાલી રાખો.';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. \"પગાર વાતચીત પછી\" માટે બંને ખાલી રાખો, પણ સ્પષ્ટ પગારવાળી પોસ્ટને વધુ કૉલ આવે છે.';
  }

  @override
  String get ljCity => 'શહેર';

  @override
  String get ljTypeCity => 'તમારું શહેર લખો';

  @override
  String get ljLocality => 'વિસ્તાર અથવા લોકાલિટી';

  @override
  String get ljLocalityHint => 'વૈકલ્પિક, જેમ કે તમારો વિસ્તાર';

  @override
  String get ljPrivacyNote =>
      'લોકો ફક્ત વિસ્તાર જુએ છે, તમારું ચોક્કસ સરનામું ક્યારેય નહીં. સાઇન ઇન કરેલી વ્યક્તિ કૉલ ટૅપ કરે ત્યાં સુધી તમારો નંબર છુપાયેલો રહે છે.';

  @override
  String get ljRowPosting => 'પોસ્ટનો હેતુ';

  @override
  String get ljRowKind => 'કામનો પ્રકાર';

  @override
  String get ljRowTitle => 'શીર્ષક';

  @override
  String get ljRowName => 'નામ';

  @override
  String get ljRowEmployer => 'નિયોક્તા';

  @override
  String get ljRowPlace => 'જગ્યા';

  @override
  String get ljRowDescription => 'વર્ણન';

  @override
  String ljFreePosts(int count, int days) {
    return 'તમે દર $days દિવસે $count નોકરીઓ મફત પોસ્ટ કરી શકો છો.';
  }

  @override
  String get ljAutoPublish => 'મોટા ભાગની પોસ્ટ તરત લાઇવ થાય છે; કેટલીક પહેલાં તપાસાય છે.';

  @override
  String get ljTeamChecks => 'અમારી ટીમ દરેક પોસ્ટ પહેલાં તપાસે છે, સામાન્ય રીતે 30 મિનિટમાં.';

  @override
  String get ljAddMobileFirst => 'પહેલાં તમારા એકાઉન્ટમાં મોબાઇલ નંબર ઉમેરો';

  @override
  String get ljAddMobileBody => 'કામદારો તમને તેના પર કૉલ કરશે. તમે હમણાં ફોર્મ ભરીને ડ્રાફ્ટ સેવ કરી શકો છો, નંબર ઉમેરાય પછી મોકલો.';

  @override
  String get ljAddNumber => 'તમારો નંબર ઉમેરો';

  @override
  String get ljDoneDraft => 'ડ્રાફ્ટ તરીકે સેવ થયું';

  @override
  String get ljDoneChangesLive => 'તમારા ફેરફાર લાઇવ છે';

  @override
  String get ljDoneLive => 'તમારી નોકરી લાઇવ છે';

  @override
  String get ljDoneChangesReview => 'તમારા ફેરફાર તપાસમાં છે';

  @override
  String get ljDoneReview => 'નોકરી તપાસ માટે મોકલી';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" સેવ થઈ ગઈ. તૈયાર હો ત્યારે મારી પોસ્ટમાંથી મોકલો.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" લાઇવ છે. નજીકના લોકો હવે તમને કૉલ કે WhatsApp કરી શકે છે.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" ઝડપી તપાસ પછી લાઇવ થશે, સામાન્ય રીતે 30 મિનિટમાં.';
  }

  @override
  String get ljJustNow => 'હમણાં જ';

  @override
  String get ljQuickCheck => 'અમારી ટીમ દ્વારા ઝડપી તપાસ';

  @override
  String get ljPassed => 'પાસ થયું';

  @override
  String get ljAfterSend => 'તમે મોકલો પછી';

  @override
  String get ljAbout30 => 'લગભગ 30 મિનિટ';

  @override
  String get ljLiveCanCall => 'લાઇવ: લોકો તમને કૉલ કરી શકે છે';

  @override
  String get ljNow => 'હમણાં';

  @override
  String get ljWeWillTell => 'અમે તમને જણાવીશું';

  @override
  String get ljMyPosts => 'મારી પોસ્ટ';

  @override
  String get ljSeeInReview => 'તપાસમાંની પોસ્ટ જુઓ';

  @override
  String get ljSeeYourPost => 'તમારી પોસ્ટ જુઓ';

  @override
  String get ljPreviewPost => 'તમારી પોસ્ટનો પ્રિવ્યૂ જુઓ';

  @override
  String get ljPostAnother => 'બીજી નોકરી પોસ્ટ કરો';

  @override
  String get ljEmptyActive => 'હમણાં કોઈ ચાલુ પોસ્ટ નથી.';

  @override
  String get ljEmptyPending => 'તપાસ માટે કંઈ બાકી નથી. અમારી ટીમ તપાસે ત્યારે નવી પોસ્ટ અહીં દેખાય છે.';

  @override
  String get ljEmptyDraft => 'કોઈ ડ્રાફ્ટ નથી.';

  @override
  String get ljEmptyClosed => 'તમે ભરાઈ ગયેલી માર્ક કરેલી પોસ્ટ અહીં દેખાશે.';

  @override
  String get ljEmptyExpired => 'કોઈ પૂરી થયેલી પોસ્ટ નથી.';

  @override
  String get ljEmptyRejected => 'કંઈ નામંજૂર થયું નથી.';

  @override
  String get ljEmptyRemoved => 'કંઈ હટાવાયું નથી.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પોસ્ટ · નજીકમાં તમે રાખી રહ્યા છો તે કામદાર અને સ્ટાફ',
      one: '$count પોસ્ટ · નજીકમાં તમે રાખી રહ્યા છો તે કામદાર અને સ્ટાફ',
      zero: '$count પોસ્ટ · નજીકમાં તમે રાખી રહ્યા છો તે કામદાર અને સ્ટાફ',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'નજીકમાં તમે રાખી રહ્યા છો તે રોજનું કામ અને સ્ટાફ';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પોસ્ટ તપાસમાં',
      one: '$count પોસ્ટ તપાસમાં',
      zero: '$count પોસ્ટ તપાસમાં',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'સામાન્ય રીતે 30 મિનિટમાં લાઇવ. કામદારો સલામત રહે તે માટે અમે પગાર અને વિગતો તપાસીએ છીએ.';

  @override
  String get ljMyLocalPosts => 'મારી લોકલ પોસ્ટ';

  @override
  String get ljNothingHere => 'અહીં કંઈ નથી';

  @override
  String get ljNotPostedYet => 'તમે હજી કોઈ નોકરી પોસ્ટ કરી નથી';

  @override
  String get ljPickAnotherTab => 'બીજું ટૅબ પસંદ કરો.';

  @override
  String get ljPostFreePitch => 'લોકલ નોકરી મફત પોસ્ટ કરો. નજીકના લોકો તમને સીધો કૉલ કે WhatsApp કરે છે.';

  @override
  String get ljShowAllPosts => 'બધી પોસ્ટ બતાવો';

  @override
  String get ljActSubmit => 'તપાસ માટે મોકલો';

  @override
  String get ljActSubmitDone => 'મોકલ્યું. ઝડપી તપાસ પછી તે લાઇવ થશે.';

  @override
  String get ljActRenew => 'મફત રિન્યૂ કરો';

  @override
  String get ljActRenewDone => 'રિન્યૂ થયું.';

  @override
  String get ljActClose => 'ભરાઈ ગયું માર્ક કરો';

  @override
  String get ljActCloseDone => 'બંધ કર્યું. કામદારોને દેખાય છે કે જગ્યા ભરાઈ ગઈ.';

  @override
  String get ljActDeleteDone => 'ડિલીટ થયું.';

  @override
  String get ljCloseQ => 'આ નોકરી ભરાઈ ગઈ માર્ક કરવી છે?';

  @override
  String get ljCloseBody =>
      'તે શોધમાં દેખાવાનું બંધ થશે અને કામદારોને દેખાશે કે જગ્યા ભરાઈ ગઈ. તમારો નંબર હવે બતાવાશે નહીં. ફરી કોઈની જરૂર પડે તો પછી રિન્યૂ કરી શકો છો.';

  @override
  String get ljNotYet => 'હજી નહીં';

  @override
  String get ljDeleteQ => 'આ પોસ્ટ ડિલીટ કરવી છે?';

  @override
  String get ljDeleteBody => 'તે કામદારો માટે તરત હટી જશે અને પાછી લાવી શકાશે નહીં. ડિલીટ કરેલી પોસ્ટ પણ તમારી મફત પોસ્ટમાં ગણાય છે.';

  @override
  String get ljKeepIt => 'રહેવા દો';

  @override
  String get ljDeletePost => 'પોસ્ટ ડિલીટ કરો';

  @override
  String get ljEditToFix => 'સુધારવા માટે પોસ્ટમાં ફેરફાર કરો.';

  @override
  String get ljNoCityYet => 'હજી કોઈ શહેર નથી';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago પોસ્ટ કર્યું';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count કૉલ અને WhatsApp',
      one: '$count કૉલ અથવા WhatsApp',
      zero: '$count કૉલ અને WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count ને રસ છે';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count વાર સેવ', one: '$count વાર સેવ', zero: '$count વાર સેવ');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'આજે પૂરી થશે';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count દિવસમાં પૂરી થશે',
      one: '$count દિવસમાં પૂરી થશે',
      zero: '$count દિવસમાં પૂરી થશે',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'હજી $count દિવસ લાઇવ રહેશે',
      one: 'હજી $count દિવસ લાઇવ રહેશે',
      zero: 'હજી $count દિવસ લાઇવ રહેશે',
    );
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'અમારી ટીમે હટાવી.';

  @override
  String get ljFixAndSend => 'સુધારો કરીને ફરી મોકલો.';

  @override
  String get ljTeamChecksPay => 'અમારી ટીમ પગાર અને વિગતો તપાસે છે, સામાન્ય રીતે 30 મિનિટમાં.';

  @override
  String get ljEdit => 'સંપાદિત કરો';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'રસ બતાવનાર $count લોકો અને તેમના નંબર જુઓ',
      one: 'રસ બતાવનાર $count વ્યક્તિ અને તેનો નંબર જુઓ',
      zero: 'રસ બતાવનાર $count લોકો અને તેમના નંબર જુઓ',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link ખોલી શકાયું નહીં';
  }

  @override
  String get ljInterestedPeople => 'રસ બતાવનાર લોકો';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'અત્યાર સુધી $count લોકો · $contacts',
      one: 'અત્યાર સુધી $count વ્યક્તિ · $contacts',
      zero: 'અત્યાર સુધી $count લોકો · $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'તેમણે \"મને રસ છે\" ટૅપ કરીને પોતાનો નંબર શેર કર્યો છે. ફક્ત આ કામ વિશે જ કૉલ કરો.';

  @override
  String get ljNoNumber => 'નંબર નથી';

  @override
  String get ljCall => 'કૉલ';

  @override
  String get ljNobodyYet => 'હજી કોઈ નહીં';

  @override
  String get ljNobodyActive =>
      'કોઈ \"મને રસ છે\" ટૅપ કરે ત્યારે તેમનું નામ અને નંબર અહીં દેખાશે. વધુ લોકો સુધી પહોંચવા તમારી પોસ્ટ WhatsApp પર શેર કરો.';

  @override
  String get ljNobodyNotLive => 'પોસ્ટ લાઇવ થાય પછી લોકો રસ બતાવી શકશે.';

  @override
  String get chatToday => 'આજે';

  @override
  String get chatYesterday => 'ગઈકાલે';

  @override
  String get chatUpdate => 'અપડેટ';

  @override
  String get chatNoMessages => 'હજી કોઈ મેસેજ નથી';

  @override
  String get chatMessageDeleted => 'આ મેસેજ ડિલીટ થયો હતો';

  @override
  String get chatOffer => 'ઑફર';

  @override
  String get chatPhoto => 'ફોટો';

  @override
  String get chatFile => 'ફાઇલ';

  @override
  String chatPreviewMine(String text) {
    return 'તમે: $text';
  }

  @override
  String get chatMute8h => '8 કલાક માટે મ્યૂટ કરો';

  @override
  String get chatMuteWeek => 'એક અઠવાડિયા માટે મ્યૂટ કરો';

  @override
  String get chatMuteForever => 'હું ફરી ચાલુ ન કરું ત્યાં સુધી મ્યૂટ કરો';

  @override
  String get chatFilesOpenFailed => 'તમારી ફાઇલો ખોલી શકાઈ નહીં. ફરી પ્રયાસ કરો.';

  @override
  String chatFileTypes(String types) {
    return 'તમે $types ફાઇલો મોકલી શકો છો.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'ફાઇલ વધુમાં વધુ $mb MB ની હોઈ શકે.';
  }

  @override
  String get chatFileEmpty => 'ફાઇલ ખાલી છે.';

  @override
  String chatAcceptQ(String amount) {
    return '$amount સ્વીકારવું છે?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name ને તરત જણાવાશે. સલામત જગ્યાએ મળો અને પૈસા આપતા કે વસ્તુ સોંપતા પહેલાં બધું તપાસો.';
  }

  @override
  String get chatAcceptOffer => 'ઑફર સ્વીકારો';

  @override
  String get chatDeclineQ => 'આ ઑફર નકારવી છે?';

  @override
  String chatDeclineBody(String name) {
    return 'ઑફર બાકી હોય ત્યાં સુધી $name નવી ઑફર મોકલી શકે છે.';
  }

  @override
  String get chatDecline => 'નકારો';

  @override
  String get chatWithdrawQ => 'તમારી ઑફર પાછી ખેંચવી છે?';

  @override
  String get chatWithdrawBody => 'ઑફર બાકી હોય ત્યાં સુધી પછીથી નવી ઑફર કરી શકો છો.';

  @override
  String get chatWithdraw => 'પાછી ખેંચો';

  @override
  String get chatUnmute => 'અનમ્યૂટ કરો';

  @override
  String get chatArchive => 'ચૅટ આર્કાઇવ કરો';

  @override
  String get chatUnarchive => 'ઇનબૉક્સમાં પાછી ખસેડો';

  @override
  String chatReportWho(String name) {
    return '$name ની ફરિયાદ કરો';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name ને અનબ્લૉક કરો';
  }

  @override
  String chatBlockWho(String name) {
    return '$name ને બ્લૉક કરો';
  }

  @override
  String get chatReportThanks => 'આભાર. અમારી ટીમ ફરિયાદ થયેલી ચૅટ વાંચે છે અને નિયમ તોડનારને બ્લૉક કરે છે.';

  @override
  String chatBlockQ(String name) {
    return '$name ને બ્લૉક કરવું છે?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name કોઈ પણ ચૅટમાં તમને મેસેજ કે ઑફર મોકલી શકશે નહીં. તેમને જણાવાશે નહીં. પછીથી અહીંથી અનબ્લૉક કરી શકો છો.';
  }

  @override
  String get chatBlock => 'બ્લૉક કરો';

  @override
  String get chatLoadingChat => 'ચૅટ લોડ થઈ રહી છે';

  @override
  String get chatUnavailable => 'આ ચૅટ ઉપલબ્ધ નથી';

  @override
  String get chatUnavailableBody => 'તે હટાવાઈ હોઈ શકે, અથવા તે તમારી નથી.';

  @override
  String get chatPhoneVerified => 'ફોન ચકાસાયેલ';

  @override
  String chatMemberSince(int year) {
    return '$year થી સભ્ય';
  }

  @override
  String get chatMuted => 'મ્યૂટ';

  @override
  String get chatArchived => 'આર્કાઇવ';

  @override
  String get chatOptions => 'ચૅટ વિકલ્પો';

  @override
  String get chatDismiss => 'બંધ કરો';

  @override
  String get chatBackToChats => 'ચૅટ પર પાછા જાઓ';

  @override
  String get chatShowOlder => 'જૂના મેસેજ બતાવો';

  @override
  String get chatSafetyTip => 'સલામત રહો: જાહેર જગ્યાએ મળો, પહેલાં વસ્તુ તપાસો, અને ક્યારેય OTP શેર ન કરો કે ટોકન રકમ અગાઉથી ન આપો.';

  @override
  String chatSayHi(String name) {
    return '$name ને હાય કહો. કિંમત, હાલત અથવા મળવાના યોગ્ય સમય વિશે પૂછો.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'આ $type $status છે. તમે હજી ચૅટ કરી શકો છો; ઑફર બંધ છે.';
  }

  @override
  String get chatQuickReplies => 'ઝડપી જવાબ';

  @override
  String get chatCaptionHint => 'નીચે કૅપ્શન ઉમેરો, અથવા સીધું મોકલો.';

  @override
  String get chatRemoveAttachment => 'અટૅચમેન્ટ કાઢો';

  @override
  String get chatAttach => 'ફોટો અથવા ફાઇલ જોડો';

  @override
  String get chatAddCaption => 'કૅપ્શન ઉમેરો';

  @override
  String get chatTypeMessage => 'મેસેજ લખો';

  @override
  String get chatSend => 'મોકલો';

  @override
  String chatYouBlocked(String name) {
    return 'તમે $name ને બ્લૉક કર્યા છે. ફરી મેસેજ અને ઑફર મોકલવા અનબ્લૉક કરો.';
  }

  @override
  String chatLocked(String name) {
    return 'તમે હમણાં આ ચૅટમાં મેસેજ મોકલી શકતા નથી. $name એ તમને બ્લૉક કર્યા હોય કે એકાઉન્ટ બંધ કર્યું હોય, અથવા તમારું મેસેજિંગ રોકાયું હોય. આ ખોટું લાગે તો સપોર્ટનો સંપર્ક કરો.';
  }

  @override
  String get chatUnblock => 'અનબ્લૉક કરો';

  @override
  String get chatMakeOfferShort => 'ઑફર કરો';

  @override
  String get chatPriceAgreed => 'કિંમત નક્કી થઈ';

  @override
  String get chatLoginTitle => 'તમારી ચૅટ જોવા લૉગ ઇન કરો';

  @override
  String get chatLoginBody => 'તમારો નંબર શેર કર્યા વગર વેચનાર, ખરીદનાર અને પોસ્ટ કરનાર સાથે ચૅટ કરો.';

  @override
  String get chatLoginOrSignUp => 'લૉગ ઇન અથવા સાઇન અપ કરો';

  @override
  String get chatLoadingChats => 'ચૅટ લોડ થઈ રહી છે';

  @override
  String get chatNoMatches => 'કંઈ મળ્યું નહીં';

  @override
  String get chatNoChats => 'અહીં કોઈ ચૅટ નથી';

  @override
  String get chatNoMatchesBody => 'તમારી શોધ સાથે કોઈ ચૅટ મળતી નથી. નામ અથવા જાહેરાતનું શીર્ષક અજમાવો.';

  @override
  String get chatNoChatsBody => 'શરૂ કરવા કોઈ પણ જાહેરાત કે લોકલ નોકરી પર \"ચૅટ\" ટૅપ કરો. તમારો નંબર ખાનગી રહે છે.';

  @override
  String chatNothingUnder(String filter) {
    return 'હમણાં $filter માં કંઈ નથી.';
  }

  @override
  String get chatBrowseAds => 'જાહેરાતો જુઓ';

  @override
  String get chatSearchHint => 'નામ અથવા જાહેરાતથી શોધો';

  @override
  String get chatFilterShow => 'બતાવો';

  @override
  String get chatFilterAbout => 'વિષય';

  @override
  String get chatEverything => 'બધું';

  @override
  String chatUnreadCount(String count) {
    return '$count વાંચ્યા વગરની';
  }

  @override
  String get chatBlocked => 'બ્લૉક કરેલ';

  @override
  String get chatOfferWaiting => 'એક ઑફર રાહ જોઈ રહી છે';

  @override
  String get chatSignInEnded => 'તમારું સાઇન ઇન પૂરું થયું. ચૅટ ચાલુ રાખવા ફરી લૉગ ઇન કરો.';

  @override
  String get chatNoLongerAvailable => 'આ હવે ઉપલબ્ધ નથી. નવું જોવા નીચે ખેંચો.';

  @override
  String chatRiskWarning(String flags) {
    return 'સાવધાન: આ મેસેજમાં $flags છે. ચૅટ અહીં જ રાખો, ક્યારેય અગાઉથી પૈસા ન આપો અને OTP શેર ન કરો.';
  }

  @override
  String get chatAnd => ' અને ';

  @override
  String get chatNotSent => 'મોકલાયો નહીં · ફરી પ્રયાસ કરવા ટૅપ કરો';

  @override
  String get chatEdited => 'બદલ્યો · ';

  @override
  String get chatSending => 'મોકલી રહ્યા છીએ';

  @override
  String get chatRead => 'વાંચ્યો';

  @override
  String get chatSent => 'મોકલ્યો';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'તમારી ઑફર: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name તરફથી ઑફર: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'તમારી તરફથી સામી ઑફર';

  @override
  String chatCounterFrom(String name) {
    return '$name તરફથી સામી ઑફર';
  }

  @override
  String get chatOfferFromYou => 'તમારી તરફથી ઑફર';

  @override
  String chatOfferFrom(String name) {
    return '$name તરફથી ઑફર';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time સુધી ખુલ્લી';
  }

  @override
  String chatPhotoSem(String name) {
    return 'ફોટો $name';
  }

  @override
  String get chatSavePhoto => 'ફોટો સેવ કરો';

  @override
  String get chatPhotoFailed => 'ફોટો લોડ થઈ શક્યો નહીં';

  @override
  String chatSavedFile(String name) {
    return '$name સેવ થયું';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name ડાઉનલોડ કરો, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min અને $max ની વચ્ચે.';
  }

  @override
  String get chatEnterAmount => 'રકમ દાખલ કરો.';

  @override
  String get chatCounterTitle => 'સામી ઑફર મોકલો';

  @override
  String get chatMakeOfferTitle => 'ઑફર કરો';

  @override
  String chatTheyOffered(String amount) {
    return 'તેમણે $amount ની ઑફર કરી. તમે કેટલામાં માનશો?';
  }

  @override
  String get chatOfferIntro => 'વેચનાર તેને સ્વીકારી, નકારી અથવા સામી ઑફર કરી શકે છે.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'તમારી ઑફર ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'આ ચૅટમાં $count ઑફર બાકી છે.',
      one: 'આ ચૅટમાં $count જ ઑફર બાકી છે: આ તમારી છેલ્લી ઑફર છે.',
      zero: 'આ ચૅટમાં કોઈ ઑફર બાકી નથી.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'સામી ઑફર મોકલો';

  @override
  String get chatSendOffer => 'ઑફર મોકલો';

  @override
  String get chatPickReason => 'કારણ પસંદ કરો.';

  @override
  String get chatTellWrong => 'શું ખોટું છે તે અમને જણાવો.';

  @override
  String get chatReportTitle => 'આ ચૅટની ફરિયાદ કરો';

  @override
  String chatReportIntro(String name) {
    return '$name ને ફરિયાદ કોણે કરી તે જણાવાતું નથી. અમારી ટીમ ફરિયાદ થયેલી ચૅટ વાંચે છે.';
  }

  @override
  String get chatWhatWrong => 'શું ખોટું છે?';

  @override
  String get chatAnythingElse => 'બીજું કંઈ (વૈકલ્પિક)';

  @override
  String get chatSendReport => 'ફરિયાદ મોકલો';

  @override
  String get authShowPassword => 'પાસવર્ડ બતાવો';

  @override
  String get authHidePassword => 'પાસવર્ડ છુપાવો';

  @override
  String get authCheckMessages => 'તમારા મેસેજ તપાસો';

  @override
  String get authResetOnWay => 'જો કોઈ એકાઉન્ટ મેળ ખાય, તો રીસેટ લિંક આવી રહી છે.';

  @override
  String get authOpenResetLink => 'નવો પાસવર્ડ સેટ કરવા લિંક ખોલો, પછી અહીં લૉગ ઇન કરો.';

  @override
  String get authBackToLogin => 'લૉગ ઇન પર પાછા જાઓ';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds સેકન્ડમાં ફરી મોકલો';
  }

  @override
  String get authSendAgain => 'ફરી મોકલો';

  @override
  String get authForgotTitle => 'પાસવર્ડ ભૂલી ગયા?';

  @override
  String get authForgotBody => 'તમારો ઇમેઇલ અથવા મોબાઇલ દાખલ કરો, અમે તમને રીસેટ લિંક મોકલીશું.';

  @override
  String get authForgotBodyEmail => 'તમારો ઇમેઇલ દાખલ કરો, અમે તમને રીસેટ લિંક મોકલીશું.';

  @override
  String get authIdentifierLabel => 'ઇમેઇલ અથવા મોબાઇલ નંબર';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com અથવા $phone';
  }

  @override
  String get authSendResetLink => 'રીસેટ લિંક મોકલો';

  @override
  String get authRestored => 'ફરી સ્વાગત છે. તમારું એકાઉન્ટ ફરી સક્રિય છે. ડિલીટ કરવાનું રદ થયું.';

  @override
  String get authWelcomeBack => 'ફરી સ્વાગત છે';

  @override
  String get authLoginPitch => 'નોકરી માટે અરજી કરવા, સ્ટાફ રાખવા, ખરીદનાર સાથે ચૅટ કરવા અને મફત જાહેરાતો પોસ્ટ કરવા લૉગ ઇન કરો.';

  @override
  String get authSignInToContinue => 'ચાલુ રાખવા સાઇન ઇન કરો';

  @override
  String get authForgotLink => 'પાસવર્ડ ભૂલી ગયા?';

  @override
  String get authLoggingIn => 'લૉગ ઇન થઈ રહ્યું છે';

  @override
  String get authLoginWithOtp => 'તેના બદલે OTP થી લૉગ ઇન કરો';

  @override
  String get authNewHere => 'અહીં નવા છો?';

  @override
  String get authCreateFreeAccount => 'મફત એકાઉન્ટ બનાવો';

  @override
  String get authCodeTitle => 'કોડથી લૉગ ઇન કરો';

  @override
  String authCodeBodyEmail(int digits) {
    return 'અમે તમારા ઇમેઇલ પર $digits અંકનો કોડ મોકલીશું. પાસવર્ડની જરૂર નથી.';
  }

  @override
  String authCodeBody(int digits) {
    return 'અમે તમારા ઇમેઇલ અથવા મોબાઇલ નંબર પર $digits અંકનો કોડ મોકલીશું. પાસવર્ડની જરૂર નથી.';
  }

  @override
  String get authSendCode => 'કોડ મોકલો';

  @override
  String get authLoginWithPassword => 'તેના બદલે પાસવર્ડથી લૉગ ઇન કરો';

  @override
  String get authEnterCode => 'કોડ દાખલ કરો';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'અમે $to પર $digits અંકનો કોડ મોકલ્યો છે.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'અમે તમને $digits અંકનો કોડ મોકલ્યો છે.';
  }

  @override
  String get authCode => 'કોડ';

  @override
  String get authVerifyLogin => 'ચકાસીને લૉગ ઇન કરો';

  @override
  String get authChecking => 'તપાસી રહ્યા છીએ';

  @override
  String authResendIn(int seconds) {
    return '$seconds સેકન્ડમાં ફરી મોકલો';
  }

  @override
  String get authResendCode => 'કોડ ફરી મોકલો';

  @override
  String get authUseDifferent => 'બીજો ઇમેઇલ અથવા નંબર વાપરો';

  @override
  String get authPhoneVerified => 'મોબાઇલ નંબર ચકાસાયો';

  @override
  String get authEmailVerified => 'ઇમેઇલ ચકાસાયો';

  @override
  String get authVerifyContinue => 'ચકાસીને ચાલુ રાખો';

  @override
  String get authSendNewCode => 'નવો કોડ મોકલો';

  @override
  String get authDoLater => 'પછી કરીશ';

  @override
  String get authSignupPaused => 'સાઇન અપ હમણાં બંધ છે';

  @override
  String get authSignupPausedBody => 'હમણાં નવા એકાઉન્ટ બનાવી શકાતા નથી. કૃપા કરીને પછી પ્રયાસ કરો.';

  @override
  String get authSignupTitle => 'તમારું મફત એકાઉન્ટ બનાવો';

  @override
  String get authSignupBody => 'તમે પહેલાં શું કરવા માગો છો? બાકીનું એ જ એકાઉન્ટથી કરી શકો છો.';

  @override
  String get authHaveAccount => 'પહેલેથી એકાઉન્ટ છે?';

  @override
  String get authFewDetails => 'થોડી વિગતો';

  @override
  String authSigningUpAs(String type) {
    return '$type તરીકે સાઇન અપ કરી રહ્યા છો.';
  }

  @override
  String get authYourName => 'તમારું નામ';

  @override
  String get authMobileNumber => 'મોબાઇલ નંબર';

  @override
  String get authEmail => 'ઇમેઇલ';

  @override
  String get authCreatingAccount => 'એકાઉન્ટ બની રહ્યું છે';

  @override
  String authStepOf(int step, int total) {
    return 'પગલું $step / $total';
  }

  @override
  String get onbSkip => 'છોડો';

  @override
  String get onbGoHome => 'મારા હોમ પર જાઓ';

  @override
  String get onbNext => 'આગળ';

  @override
  String get onbGetStarted => 'શરૂ કરો';

  @override
  String get onbJobsTitle => 'તમારી નજીક નોકરીઓ, આજે જ';

  @override
  String get onbJobsBody => 'તમારા શહેરમાં ફુલ-ટાઇમ અને પાર્ટ-ટાઇમ નોકરીઓ. એક ટૅપમાં અરજી કરો અને માલિક સાથે ચૅટ કરો.';

  @override
  String get onbLocalTitle => 'ઘરની નજીક રોજનું કામ';

  @override
  String get onbLocalBody => 'રસોઇયો, ડ્રાઇવર, ઇલેક્ટ્રિશિયન, હેલ્પર: મિનિટોમાં લોકલ કામ અથવા કામદાર શોધો.';

  @override
  String get onbSellTitle => 'નજીકમાં ખરીદો અને વેચો';

  @override
  String get onbSellBody => 'જેની હવે જરૂર નથી તે વેચો અને તમારા વિસ્તારના લોકો પાસેથી સારા સોદા મેળવો.';

  @override
  String get onbSafeTitle => 'સલામત, અને મજેદાર પણ';

  @override
  String get onbSafeBody => 'ચકાસાયેલ બૅજ જુઓ, ઍપમાં જ ચૅટ કરો, અને પ્રીમિયમ માટે કોઇન કમાવા ગેમ રમો.';

  @override
  String get onbWhereTitle => 'તમે ક્યાં છો?';

  @override
  String get onbWhereBody => 'અમે પહેલાં તમારી નજીકની જાહેરાતો અને નોકરીઓ બતાવીએ છીએ. તમે આ ગમે ત્યારે બદલી શકો છો.';

  @override
  String get onbSearchCity => 'તમારું શહેર શોધો';

  @override
  String onbNoCity(String query) {
    return '\"$query\" સાથે કોઈ શહેર મળતું નથી.';
  }

  @override
  String get accMobileSaved => 'મોબાઇલ નંબર સેવ થયો';

  @override
  String get accEmailSaved => 'ઇમેઇલ સેવ થયો';

  @override
  String get accContactIntro => 'ખરીદનાર, માલિક અને કામદારો તમારા નંબર પર સંપર્ક કરે છે. તમે બંનેમાંથી કોઈથી પણ લૉગ ઇન કરી શકો છો.';

  @override
  String get accMobileSavedBody => 'તે ચકાસાયો છે અને હવે તમારા એકાઉન્ટમાં છે.';

  @override
  String get accEmailSavedBody => 'તે ચકાસાયો છે અને હવે તમારા એકાઉન્ટમાં છે. આગલી વખતે તેનાથી લૉગ ઇન કરો.';

  @override
  String get accMobileNumber => 'મોબાઇલ નંબર';

  @override
  String get accEmail => 'ઇમેઇલ';

  @override
  String get accNotAddedYet => 'હજી ઉમેર્યો નથી';

  @override
  String accContactVerified(String value) {
    return '$value · ચકાસાયેલ';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · ચકાસાયેલ નથી';
  }

  @override
  String get accChange => 'બદલો';

  @override
  String get accAddNumber => 'નંબર ઉમેરો';

  @override
  String get accAddEmail => 'ઇમેઇલ ઉમેરો';

  @override
  String get accNewMobileNumber => 'નવો મોબાઇલ નંબર';

  @override
  String get accNewEmail => 'નવો ઇમેઇલ';

  @override
  String accCodeNoteNumber(int n) {
    return 'અમે તેના પર $n અંકનો કોડ મોકલીશું. તમે કોડ દાખલ ન કરો ત્યાં સુધી તમારો હાલનો નંબર રહેશે.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'અમે તેના પર $n અંકનો કોડ મોકલીશું. તમે કોડ દાખલ ન કરો ત્યાં સુધી તમારો હાલનો ઇમેઇલ રહેશે.';
  }

  @override
  String get accSendCode => 'કોડ મોકલો';

  @override
  String get accSending => 'મોકલી રહ્યા છીએ';

  @override
  String get accCheckNewNumber => 'તમારો નવો નંબર તપાસો';

  @override
  String get accCheckNewEmail => 'તમારો નવો ઇમેઇલ તપાસો';

  @override
  String accCodeSentTo(int n, String target) {
    return 'અમે $target પર $n અંકનો કોડ મોકલ્યો છે.';
  }

  @override
  String get accCode => 'કોડ';

  @override
  String get accVerifyAndSave => 'ચકાસીને સેવ કરો';

  @override
  String get accChecking => 'તપાસી રહ્યા છીએ';

  @override
  String get accUseDifferentNumber => 'બીજો નંબર વાપરો';

  @override
  String get accUseDifferentEmail => 'બીજો ઇમેઇલ વાપરો';

  @override
  String accResendIn(int seconds) {
    return '$seconds સેકન્ડમાં ફરી મોકલો';
  }

  @override
  String get accSendNewCode => 'નવો કોડ મોકલો';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'ખાતરી કરવા $word લખો.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'ખાતરી કરવા $word લખો';
  }

  @override
  String get accDeleteForGoodQ => 'તમારું એકાઉન્ટ કાયમ માટે ડિલીટ કરવું છે?';

  @override
  String get accDeleteForGood => 'તમારું એકાઉન્ટ કાયમ માટે ડિલીટ કરો';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days દિવસ', one: '$days દિવસ', zero: '$days દિવસ');
    return 'તમે દરેક ડિવાઇસમાંથી લૉગ આઉટ થઈ જશો. રદ કરવા $_temp0 ની અંદર લૉગ ઇન કરો. તે પછી તે પાછું નહીં થાય.';
  }

  @override
  String get accDeleteMyAccount => 'મારું એકાઉન્ટ ડિલીટ કરો';

  @override
  String get accDeleteScheduled => 'તમારું એકાઉન્ટ ડિલીટ થવા માટે નક્કી થયું છે';

  @override
  String accDeleteScheduledBody(String when) {
    return 'તમે બધેથી લૉગ આઉટ થઈ ગયા છો અને તમારી પ્રોફાઇલ અને પોસ્ટ છુપાયેલી છે. મન બદલાયું? $when પહેલાં લૉગ ઇન કરો, તે રદ થઈ જશે.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'પાછું લેવાનો સમય પૂરો થાય તે';

  @override
  String get accGoToHomePage => 'હોમ પેજ પર જાઓ';

  @override
  String get accDeleteReadWhat => 'શું ડિલીટ થાય છે અને શું રહે છે તે વાંચો';

  @override
  String get accDeleteBullet1 => 'તમારી પ્રોફાઇલ, જાહેરાતો અને લોકલ નોકરીની પોસ્ટ તરત છુપાઈ જશે, અને તમે દરેક ડિવાઇસમાંથી લૉગ આઉટ થઈ જશો.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days દિવસ', one: '$days દિવસ', zero: '$days દિવસ');
    return 'રદ કરવા $_temp0 ની અંદર લૉગ ઇન કરો. તે પછી તે પાછું નહીં થાય.';
  }

  @override
  String get accDeleteBullet3 => 'પેઇડ પ્લાનના પૈસા પાછા મળતા નથી.';

  @override
  String get accYourPassword => 'તમારો પાસવર્ડ';

  @override
  String get accPasswordAgainEmpty => 'નવો પાસવર્ડ ફરી લખો.';

  @override
  String get accPasswordMismatch => 'પાસવર્ડ મેળ ખાતા નથી.';

  @override
  String get accCurrentPasswordEmpty => 'તમારો હાલનો પાસવર્ડ દાખલ કરો.';

  @override
  String get accCurrentPasswordWrong => 'આ તમારો હાલનો પાસવર્ડ નથી.';

  @override
  String get accSetPassword => 'પાસવર્ડ સેટ કરો';

  @override
  String get accChangePassword => 'પાસવર્ડ બદલો';

  @override
  String accPasswordLastChanged(String ago) {
    return 'છેલ્લે $ago બદલ્યો.';
  }

  @override
  String get accPasswordIntroChange => 'એવો પાસવર્ડ વાપરો જે તમે બીજે ક્યાંય વાપરતા નથી. બીજા ડિવાઇસ લૉગ આઉટ થઈ જશે.';

  @override
  String get accPasswordIntroSet => 'તમારા ઇમેઇલ અથવા નંબર અને આ પાસવર્ડથી લૉગ ઇન કરો.';

  @override
  String get accCurrentPassword => 'હાલનો પાસવર્ડ';

  @override
  String get accNewPassword => 'નવો પાસવર્ડ';

  @override
  String get accPasswordMustDiffer => 'તમારો નવો પાસવર્ડ હાલના પાસવર્ડથી અલગ હોવો જોઈએ.';

  @override
  String get accTypeItAgain => 'ફરી લખો';

  @override
  String get accForgotCurrentPassword => 'હાલનો પાસવર્ડ ભૂલી ગયા?';

  @override
  String get accUpdatePassword => 'પાસવર્ડ અપડેટ કરો';

  @override
  String get accSetPasswordButton => 'પાસવર્ડ સેટ કરો';

  @override
  String get accStrongPasswordHas => 'મજબૂત પાસવર્ડમાં હોય છે';

  @override
  String accRuleMinChars(int min) {
    return 'ઓછામાં ઓછા $min અક્ષર';
  }

  @override
  String get accRuleNumber => 'એક નંબર';

  @override
  String get accRuleSymbol => 'એક ચિહ્ન, જેમ કે ! અથવા -';

  @override
  String get accPasswordTip => 'નંબર સાથે ત્રણ રેન્ડમ શબ્દો, જેમ કે mango-river-42, મજબૂત અને યાદ રાખવામાં સરળ છે.';

  @override
  String get accPasswordChanged => 'પાસવર્ડ બદલાયો';

  @override
  String get accPasswordChangedBody => 'આગલી વખતે લૉગ ઇન કરો ત્યારે નવો પાસવર્ડ વાપરો.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count બીજા ડિવાઇસમાંથી',
      one: '$count બીજા ડિવાઇસમાંથી',
      zero: '$count બીજા ડિવાઇસમાંથી',
    );
    return 'અમે તમને $_temp0 લૉગ આઉટ કર્યા.';
  }

  @override
  String get accSeeWhereLoggedIn => 'તમે ક્યાં લૉગ ઇન છો તે જુઓ';

  @override
  String accRuleDone(String label) {
    return '$label: થઈ ગયું';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: હજી નહીં';
  }

  @override
  String get accPrivacyHelpShowPhone => 'બંધ: ખરીદનાર ફક્ત ચૅટથી સંપર્ક કરશે';

  @override
  String get accPrivacyHelpShowOnline => 'બીજાને ચૅટમાં \"ઑનલાઇન\" દેખાય છે';

  @override
  String get accPrivacyHelpPersonalisedAds => 'યોગ્ય જાહેરાતો બતાવવા મારી પ્રવૃત્તિ વાપરો';

  @override
  String get accPrivacyHelpSearchable => 'તમારો બાયોડેટા માલિકોની શોધમાં દેખાય છે';

  @override
  String get accPrivacyHelpWhatsapp => 'કોડ અને અપડેટ WhatsApp પર, ફક્ત આ ચાલુ કર્યા પછી';

  @override
  String accSavedAnnounce(String what) {
    return '$what. સેવ થયું.';
  }

  @override
  String get accNotifIntro => 'તમે શેના વિશે અને ક્યાં જાણવા માગો છો તે પસંદ કરો. ફેરફાર તરત સેવ થાય છે.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$channel દ્વારા $topic';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$channel દ્વારા $topic ચાલુ';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$channel દ્વારા $topic બંધ';
  }

  @override
  String get accSafetyMessagesAlways => 'તમારા એકાઉન્ટની સલામતીના મેસેજ, જેમ કે લૉગ ઇન કોડ, હંમેશા મોકલાય છે.';

  @override
  String get accPrivacyIntro => 'બીજા શું જુએ તે તમે નક્કી કરો. ફેરફાર તરત સેવ થાય છે.';

  @override
  String accOptionOn(String option) {
    return '$option ચાલુ';
  }

  @override
  String accOptionOff(String option) {
    return '$option બંધ';
  }

  @override
  String get accLabelHeadline => 'હેડલાઇન';

  @override
  String get accLabelBio => 'તમારા વિશે થોડી લાઇનો';

  @override
  String get accPhotosOpenFailed => 'તમારા ફોટા ખોલી શકાયા નહીં. ફરી પ્રયાસ કરો.';

  @override
  String accPhotoType(String types) {
    return '$types ફોટો વાપરો.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'ફોટો વધુમાં વધુ $mb MB નો હોઈ શકે.';
  }

  @override
  String get accFileEmpty => 'ફાઇલ ખાલી છે.';

  @override
  String get accPhotoSaved => 'ફોટો સેવ થયો';

  @override
  String get accAddPhoto => 'ફોટો ઉમેરો';

  @override
  String get accChangePhoto => 'ફોટો બદલો';

  @override
  String get accNoMobile => 'મોબાઇલ નંબર નથી';

  @override
  String get accMobileVerified => 'મોબાઇલ ચકાસાયેલ';

  @override
  String get accMobileNotVerified => 'મોબાઇલ ચકાસાયેલ નથી';

  @override
  String get accEmailVerified => 'ઇમેઇલ ચકાસાયેલ';

  @override
  String get accEmailNotVerified => 'ઇમેઇલ ચકાસાયેલ નથી';

  @override
  String get accProfileUpdated => 'પ્રોફાઇલ અપડેટ થઈ';

  @override
  String get accPersonalDetails => 'વ્યક્તિગત વિગતો';

  @override
  String get accFullName => 'પૂરું નામ';

  @override
  String get accCity => 'શહેર';

  @override
  String get accTypeYourCity => 'તમારું શહેર લખો';

  @override
  String get accHeadline => 'હેડલાઇન';

  @override
  String get accHeadlineHint => 'જેમ કે ડ્રાઇવર, 5 વર્ષ · જૂના ફોન વેચું છું';

  @override
  String get accHeadlineHelp => 'તમે શું કરો છો, એક લાઇનમાં. તમે જેમની સાથે ચૅટ કરો તેમને દેખાય છે.';

  @override
  String get accAbout => 'તમારા વિશે';

  @override
  String get accAboutHint => 'તમારા વિશે થોડી લાઇનો';

  @override
  String get accUnsavedChanges => 'સેવ ન થયેલા ફેરફાર';

  @override
  String get accAllChangesSaved => 'બધા ફેરફાર સેવ થયા';

  @override
  String get accSaveChanges => 'ફેરફાર સેવ કરો';

  @override
  String get accSaving => 'સેવ થઈ રહ્યું છે';

  @override
  String get accAddMobileHint => 'ઉમેરો જેથી ખરીદનાર, માલિક અને કામદારો તમને કૉલ કરી શકે';

  @override
  String get accAddEmailHint => 'તેનાથી લૉગ ઇન કરવા અને અપડેટ મેળવવા ઉમેરો';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system પર $browser';
  }

  @override
  String get accLogOut => 'લૉગ આઉટ';

  @override
  String get accLoggedOutHere => 'આ ડિવાઇસમાંથી લૉગ આઉટ થયા';

  @override
  String get accLogOutThisDeviceQ => 'આ ડિવાઇસમાંથી લૉગ આઉટ કરવું છે?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device માંથી લૉગ આઉટ કરવું છે?';
  }

  @override
  String get accLogOutOneBody => 'તેને વાપરનાર કોઈને પણ ફરી લૉગ ઇન કરવું પડશે.';

  @override
  String get accDeviceLoggedOut => 'તે ડિવાઇસ લૉગ આઉટ થયું.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count બીજા ડિવાઇસમાંથી',
      one: '$count બીજા ડિવાઇસમાંથી',
      zero: '$count બીજા ડિવાઇસમાંથી',
    );
    return '$_temp0 લૉગ આઉટ કરવું છે?';
  }

  @override
  String get accLogOutOthersBody => 'તેમને વાપરનાર કોઈને પણ ફરી લૉગ ઇન કરવું પડશે. તમે અહીં લૉગ ઇન રહેશો.';

  @override
  String get accLoggedOutOthersDone => 'બીજા દરેક ડિવાઇસમાંથી લૉગ આઉટ કર્યું.';

  @override
  String get accLogOutEverywhereQ => 'બધેથી લૉગ આઉટ કરવું છે?';

  @override
  String get accLogOutEverywhereBody => 'દરેક ડિવાઇસ પર, આ ડિવાઇસ પર પણ, ફરી લૉગ ઇન કરવું પડશે.';

  @override
  String get accLoggedOutEverywhere => 'બધેથી લૉગ આઉટ થયા';

  @override
  String get accSessionsIntro => 'કોઈ ડિવાઇસ ઓળખાતું નથી? તેને લૉગ આઉટ કરો અને પાસવર્ડ બદલો.';

  @override
  String get accLogOutAllOthers => 'બીજા બધા ડિવાઇસ લૉગ આઉટ કરો';

  @override
  String get accLogOutEverywhere => 'બધેથી લૉગ આઉટ કરો';

  @override
  String get accActiveNow => 'હમણાં સક્રિય';

  @override
  String accLastUsed(String ago) {
    return 'છેલ્લે $ago વાપર્યું';
  }

  @override
  String get accThisDevice => 'આ ડિવાઇસ';

  @override
  String accLogOutDevice(String device) {
    return '$device લૉગ આઉટ કરો';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins કોઇન';
  }

  @override
  String get accEarningPaused => 'તમારા એકાઉન્ટ પર કમાણી રોકાયેલી છે.';

  @override
  String get accCheckinDuplicate => 'આજે ચેક-ઇન થઈ ગયું છે.';

  @override
  String get accCheckinNothing => 'હમણાં ચેક-ઇન પર કંઈ મળતું નથી.';

  @override
  String get accEarnCheckin => 'રોજ ચેક-ઇન કરો. સળંગ ચેક-ઇન પર બોનસ મેળવો.';

  @override
  String get accEarnGamePlay => 'લૉગ ઇન રહીને કોઈ પણ ગેમ પૂરી કરો.';

  @override
  String get accEarnGameWin => 'ગેમમાં નવું લેવલ પાર કરો, અથવા રોજની ગેમ રમો.';

  @override
  String get accEarnGameBadge => 'ગેમ બૅજ કમાઓ. દરેક બૅજ પર એક જ વાર મળે છે.';

  @override
  String get accEarnInvite => 'તમારો મિત્ર તમારી લિંકથી જોડાય અને પોતાનો નંબર ચકાસે ત્યારે મળે છે.';

  @override
  String get accPlay => 'રમો';

  @override
  String get accSeeGames => 'ગેમ જુઓ';

  @override
  String get accInvite => 'આમંત્રણ આપો';

  @override
  String get accTabEarn => 'કમાઓ';

  @override
  String get accTabHistory => 'ઇતિહાસ';

  @override
  String get accTabInvite => 'મિત્રોને આમંત્રણ આપો';

  @override
  String get accRulesNote => 'કોઇન પૈસા નથી. તેને રોકડમાં બદલી કે બીજાને મોકલી શકાતા નથી. કમાવાની દરેક રીત તેની રોજની મર્યાદા સુધી જ આપે છે.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'કોઇન પૈસા નથી. તેને રોકડમાં બદલી કે બીજાને મોકલી શકાતા નથી, અને કમાયા પછી $days દિવસે તે પૂરા થાય છે, સૌથી જૂના પહેલાં. કમાવાની દરેક રીત તેની રોજની મર્યાદા સુધી જ આપે છે.';
  }

  @override
  String get accPausedBody => 'તમારા કોઇન તમારી પાસે રહેશે. આ ભૂલ લાગે તો સપોર્ટનો સંપર્ક કરો.';

  @override
  String get accWaysToEarn => 'કમાવાની રીતો';

  @override
  String get accNoWaysToEarn => 'હમણાં કમાવાની કોઈ રીત નથી';

  @override
  String get accNoWaysToEarnBody => 'જલ્દી ફરી જુઓ: કોઇન કમાવાની નવી રીતો આવી રહી છે.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'તમારા કોઇન: $amount';
  }

  @override
  String get accYourCoins => 'તમારા કોઇન';

  @override
  String accEarnedTotal(String amount) {
    return 'કુલ $amount કમાયા';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'સળંગ $days દિવસ', one: 'સળંગ $days દિવસ', zero: 'સળંગ $days દિવસ');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'સળંગ ચેક-ઇન શરૂ કરો';

  @override
  String accStreakLabel(int days, int length) {
    return 'સળંગ: $length માંથી $days દિવસ';
  }

  @override
  String get accCheckinOff => 'રોજનું ચેક-ઇન હમણાં બંધ છે.';

  @override
  String get accCheckedInToday => 'આજે ચેક-ઇન થયું';

  @override
  String accCheckinButton(int coins) {
    return 'ચેક-ઇન · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'સળંગ $dayમા દિવસે $coins કોઇન મળે છે.';
  }

  @override
  String get accPerBadge => 'દરેક બૅજ પર';

  @override
  String accUsedToday(int used, int cap) {
    return 'આજે $cap માંથી $used';
  }

  @override
  String get accDoneToday => 'આજે થઈ ગયું';

  @override
  String get accNoCoinsYet => 'હજી કોઈ કોઇન નથી';

  @override
  String get accNoCoinsYetBody => 'પહેલા કોઇન કમાવા આજે ચેક-ઇન કરો, ગેમ રમો અથવા મિત્રને આમંત્રણ આપો.';

  @override
  String get accCoins => 'કોઇન';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site ટીમ દ્વારા';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'તમારી લિંકથી જોડાઈને $days દિવસમાં પોતાનો મોબાઇલ નંબર ચકાસનાર દરેક મિત્ર માટે $coins કોઇન.';
  }

  @override
  String get accInvitePaused => 'આમંત્રણ ઇનામ હમણાં બંધ છે. મિત્રો હજી પણ તમારી લિંકથી જોડાઈ શકે છે.';

  @override
  String get accYourInvites => 'તમારા આમંત્રણ';

  @override
  String get accNoInvites => 'હજી કોઈ નહીં. તમારી લિંકથી જોડાનાર મિત્રો અહીં દેખાશે.';

  @override
  String accInviteJoined(String ago) {
    return '$ago જોડાયા';
  }

  @override
  String get accInviteWaiting => 'તેમનો નંબર ચકાસાય તેની રાહ';

  @override
  String accInviteShareText(String site, String link) {
    return 'હું $site પર મારી નજીક નોકરીઓ, ઘર અને સારા સોદા શોધું છું. તે મફત છે. મારી લિંકથી જોડાઓ: $link';
  }

  @override
  String get accLinkCopied => 'લિંક કૉપિ થઈ';

  @override
  String get accCouldNotOpen => 'ખોલી શકાયું નહીં. તેના બદલે લિંક કૉપિ કરો.';

  @override
  String accInviteCode(String code) {
    return 'કોડ $code';
  }

  @override
  String get accCopied => 'કૉપિ થયું';

  @override
  String get accCopy => 'કૉપિ';

  @override
  String accJoinMeOn(String site) {
    return 'મારી સાથે $site પર જોડાઓ';
  }

  @override
  String get jobsApplyTitle => 'અરજી કરો';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'ફક્ત $role એકાઉન્ટ જ અરજી કરી શકે છે';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'તમે $role તરીકે સાઇન ઇન છો.';
  }

  @override
  String jobsResumeType(String types) {
    return '$types ફાઇલ વાપરો.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'ફાઇલ વધુમાં વધુ $mb MB ની હોઈ શકે.';
  }

  @override
  String get jobsResumeEmpty => 'ફાઇલ ખાલી છે.';

  @override
  String get jobsApplicationSent => 'અરજી મોકલાઈ';

  @override
  String get jobsAnswerThis => 'આ પ્રશ્નનો જવાબ આપો.';

  @override
  String get jobsResume => 'બાયોડેટા';

  @override
  String jobsUploadingFile(String name) {
    return '$name અપલોડ થઈ રહી છે';
  }

  @override
  String get jobsUploadResume => 'બાયોડેટા અપલોડ કરો (વૈકલ્પિક)';

  @override
  String get jobsCoverNoteName => 'કવર નોટ';

  @override
  String get jobsCoverNoteLabel => 'કવર નોટ (વૈકલ્પિક)';

  @override
  String get jobsCoverNoteHint => 'તમે આ નોકરી માટે યોગ્ય કેમ છો?';

  @override
  String get jobsSendApplication => 'અરજી મોકલો';

  @override
  String get jobsSending => 'મોકલી રહ્યા છીએ';

  @override
  String get jobsYourAnswerName => 'તમારો જવાબ';

  @override
  String get jobsYes => 'હા';

  @override
  String get jobsNo => 'ના';

  @override
  String get jobsVerifiedCompany => 'ચકાસાયેલ કંપની';

  @override
  String get jobsClosed => 'બંધ';

  @override
  String jobsAppliedCount(int count) {
    return '$count જણે અરજી કરી';
  }

  @override
  String get jobsLocation => 'સ્થાન';

  @override
  String get jobsJobType => 'નોકરીનો પ્રકાર';

  @override
  String get jobsWorkMode => 'કામની રીત';

  @override
  String get jobsExperience => 'અનુભવ';

  @override
  String get jobsEducation => 'શિક્ષણ';

  @override
  String get jobsOpenings => 'ખાલી જગ્યાઓ';

  @override
  String get jobsHiring => 'ભરતીનો પ્રકાર';

  @override
  String get jobsNoLongerTaking => 'હવે અરજીઓ લેવાતી નથી';

  @override
  String get jobsSkills => 'કૌશલ્ય';

  @override
  String get jobsAboutJob => 'નોકરી વિશે';

  @override
  String get jobsRequirements => 'જરૂરિયાતો';

  @override
  String get jobsResponsibilities => 'જવાબદારીઓ';

  @override
  String get jobsPerks => 'તમને શું મળશે';

  @override
  String get jobsDocuments => 'સાથે લાવવાના દસ્તાવેજ';

  @override
  String get jobsDocumentsNote => 'ઇન્ટરવ્યૂમાં કે જોડાતી વખતે બતાવો. તે પહેલાં નકલ ન મોકલો અને પૈસા ન આપો.';

  @override
  String get jobsInterviewSteps => 'ઇન્ટરવ્યૂ કેવી રીતે થશે';

  @override
  String get jobsBenefits => 'લાભ';

  @override
  String get jobsSimilarJobs => 'મળતી આવતી નોકરીઓ';

  @override
  String get jobsSaved => 'નોકરી સેવ થઈ';

  @override
  String get jobsRemovedFromSaved => 'સેવ કરેલામાંથી કાઢી';

  @override
  String get jobsRemoveFromSaved => 'સેવ કરેલામાંથી કાઢો';

  @override
  String get jobsSaveJob => 'નોકરી સેવ કરો';

  @override
  String get jobsApplyNow => 'હમણાં અરજી કરો';

  @override
  String get jobsApplicationsClosed => 'અરજીઓ બંધ';

  @override
  String get jobsFindNext => 'તમારી આગામી નોકરી શોધો';

  @override
  String get jobsSearchHint => 'નોકરીનું શીર્ષક, આવડત અથવા કંપની';

  @override
  String get jobsClearSearch => 'શોધ સાફ કરો';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count નોકરીઓ', one: '$count નોકરી', zero: '$count નોકરીઓ');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'કોઈ નોકરી મળી નહીં';

  @override
  String get jobsNoMatchBody => 'ઓછા ફિલ્ટર અથવા બીજી શોધ અજમાવો.';

  @override
  String get jobsAppsForSeekers => 'અરજીઓ નોકરી શોધનારાઓ માટે છે';

  @override
  String get jobsAppsForSeekersBody => 'તમે બિઝનેસ એકાઉન્ટથી સાઇન ઇન છો. તમારી અરજીઓ જોવા નોકરી શોધનાર એકાઉન્ટથી લૉગ ઇન કરો.';

  @override
  String get jobsTrackEvery => 'તમે અરજી કરેલી દરેક નોકરી પર નજર રાખો';

  @override
  String get jobsAll => 'બધું';

  @override
  String get jobsNothingInList => 'આ યાદીમાં કંઈ નથી';

  @override
  String get jobsTryAnotherStage => 'બીજો તબક્કો અજમાવો.';

  @override
  String get jobsNoApplications => 'હજુ કોઈ અરજી નથી';

  @override
  String get jobsNoApplicationsBody => 'નોકરી માટે અરજી કરો અને દરેક પગલું અહીં જુઓ: જોવાઈ, શૉર્ટલિસ્ટ, ઇન્ટરવ્યૂ, પસંદગી.';

  @override
  String get jobsFindJobs => 'નોકરીઓ શોધો';

  @override
  String get jobsMyApplications => 'મારી અરજીઓ';

  @override
  String get jobsWithdrawQ => 'તમારી અરજી પાછી ખેંચવી છે?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title માટે તમારો વિચાર નહીં થાય. આ પાછું નહીં લઈ શકાય.';
  }

  @override
  String get jobsKeepIt => 'રહેવા દો';

  @override
  String get jobsWithdraw => 'પાછી ખેંચો';

  @override
  String get jobsWithdrawn => 'અરજી પાછી ખેંચી';

  @override
  String get jobsRejectedNote => 'આ વખતે પસંદગી ન થઈ. માલિકે બીજા ઉમેદવારો પસંદ કર્યા છે.';

  @override
  String get jobsWithdrewNote => 'તમે આ અરજી પાછી ખેંચી છે.';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago અરજી કરી';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago અપડેટ થયું';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'તબક્કો: $stage';
  }

  @override
  String get companyCity => 'શહેર';

  @override
  String get companyTypeCity => 'શહેર લખો';

  @override
  String companyClearFilter(String label) {
    return '$label સાફ કરો';
  }

  @override
  String get companyIntro => 'પ્રોફાઇલ અને ખુલ્લી નોકરીઓ. સીધી અરજી કરો, મફત.';

  @override
  String get companyNameHint => 'કંપનીનું નામ';

  @override
  String get companyIndustry => 'ઉદ્યોગ';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count કંપનીઓ મળી', one: '$count કંપની મળી', zero: '$count કંપનીઓ મળી');
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'હમણાં ભરતી કરતી કંપનીઓ';

  @override
  String get companiesNoMatch => 'કોઈ કંપની મળી નહીં';

  @override
  String get companiesNoneYet => 'હજી કોઈ કંપની નથી';

  @override
  String get companiesNoMatchBody => 'ટૂંકું નામ અથવા ઓછા ફિલ્ટર અજમાવો.';

  @override
  String get companiesNoneYetBody => 'કંપનીઓ જોડાય તેમ અહીં દેખાશે.';

  @override
  String get companiesClearAll => 'બધા ફિલ્ટર સાફ કરો';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ખુલ્લી નોકરીઓ',
      one: '$count ખુલ્લી નોકરી',
      zero: '$count ખુલ્લી નોકરીઓ',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'કંપની';

  @override
  String companyCouldNotOpen(String url) {
    return '$url ખોલી શકાયું નહીં';
  }

  @override
  String get companySize => 'કંપનીનું કદ';

  @override
  String get companyFounded => 'સ્થાપના';

  @override
  String get companyHeadquarters => 'મુખ્યાલય';

  @override
  String get companyType => 'પ્રકાર';

  @override
  String get companyWebsite => 'વેબસાઇટ';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count નોકરીઓ પોસ્ટ કરી',
      one: '$count નોકરી પોસ્ટ કરી',
      zero: '$count નોકરીઓ પોસ્ટ કરી',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name વિશે';
  }

  @override
  String companyNoDescription(String name) {
    return '$name એ હજી વર્ણન ઉમેર્યું નથી.';
  }

  @override
  String get companyMission => 'મિશન';

  @override
  String get companyBenefits => 'લાભ';

  @override
  String companyJobsAt(String name) {
    return '$name માં નોકરીઓ';
  }

  @override
  String get companyNoOpenJobs => 'હમણાં કોઈ ખુલ્લી નોકરી નથી';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name ની નવી નોકરીઓ અહીં અને નોકરીઓના પેજ પર દેખાશે.';
  }

  @override
  String get companyBrowseAllJobs => 'બધી નોકરીઓ બ્રાઉઝ કરો';

  @override
  String blogMinRead(int n) {
    return '$n મિનિટનું વાંચન';
  }

  @override
  String get blogAll => 'બધું';

  @override
  String get blogIntro => 'તમારી નોકરીની શોધ, પૈસા અને રોજના કામ માટે ટિપ્સ.';

  @override
  String get blogSearchHint => 'બ્લૉગમાં શોધો';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count પોસ્ટ', one: '$count પોસ્ટ', zero: '$count પોસ્ટ');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'બ્લોગ';

  @override
  String get blogEmptyTitle => 'અહીં હજી કોઈ પોસ્ટ નથી';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\" માટે કંઈ મળ્યું નહીં. ટૂંકો શબ્દ અજમાવો, અથવા કૅટેગરી જુઓ.';
  }

  @override
  String get blogEmptyBody => 'કૅટેગરી જુઓ, અથવા બધી પોસ્ટ જુઓ.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count વાર વંચાયું',
      one: '$count વાર વંચાયું',
      zero: '$count વાર વંચાયું',
    );
    return '$_temp0';
  }

  @override
  String get blogFaq => 'વારંવાર પૂછાતા પ્રશ્નો';

  @override
  String get blogWrittenBy => 'લેખક';

  @override
  String get blogReadNext => 'આગળ વાંચો';

  @override
  String get gamesIntro => 'મગજ, શબ્દ, યાદશક્તિ અને સામાન્ય જ્ઞાનની મફત ગેમ. આગળ વધો તેમ લેવલ અઘરાં થાય છે.';

  @override
  String get gamesAll => 'બધી ગેમ';

  @override
  String get gamesTitle => 'ગેમ્સ';

  @override
  String get gamesEmptyTitle => 'અહીં હજી કોઈ ગેમ નથી';

  @override
  String get gamesEmptyBody => 'બીજી કૅટેગરી અજમાવો.';

  @override
  String get gamesCoins => 'કોઇન';

  @override
  String get gamesDayStreak => 'સળંગ દિવસો';

  @override
  String get gamesPlayToday => 'તેને ચાલુ રાખવા આજે રમો';

  @override
  String get gamesBestStreak => 'શ્રેષ્ઠ સળંગ';

  @override
  String get gamesPlays => 'વખત રમ્યા';

  @override
  String get gamesGuestPitch => 'સળંગ ચાલુ રાખવા, કોઇન કમાવા અને લીડરબોર્ડમાં જોડાવા લૉગ ઇન કરો.';

  @override
  String gamesDaily(String date) {
    return 'રોજની ચેલેન્જ · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count વાર રમાઈ';
  }

  @override
  String gamesBest(String score) {
    return 'શ્રેષ્ઠ $score';
  }

  @override
  String get gamesGame => 'ગેમ';

  @override
  String get gamesSeeAll => 'બધી ગેમ જુઓ';

  @override
  String gamesYourBest(String score) {
    return 'તમારો શ્રેષ્ઠ $score';
  }

  @override
  String get gamesNotAvailable => 'આ ગેમ ઉપલબ્ધ નથી';

  @override
  String get gamesTryAnother => 'હમણાં બીજી ગેમ અજમાવો.';

  @override
  String get gamesPlay => 'રમો';

  @override
  String get gamesOpensInTab => 'ઍપની અંદર બ્રાઉઝર ટૅબમાં ખૂલે છે.';

  @override
  String get toolsCouldNotOpenPage => 'આ પેજ ખોલી શકાયું નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get toolsTool => 'ટૂલ';

  @override
  String get toolsSeeAll => 'બધાં ટૂલ જુઓ';

  @override
  String get toolsNotAvailable => 'આ ટૂલ ઉપલબ્ધ નથી';

  @override
  String get toolsNotAvailableBody => 'તે અપડેટ થઈ રહ્યું છે. હમણાં બીજું ટૂલ અજમાવો.';

  @override
  String get toolsOpen => 'ટૂલ ખોલો';

  @override
  String get toolsAllChip => 'બધું';

  @override
  String get toolsIntro => 'કેલ્ક્યુલેટર, કન્વર્ટર, ટેક્સ્ટ, ઇમેજ અને ડેવલપર ટૂલ. સાઇન અપની જરૂર નથી.';

  @override
  String get toolsSearchHint => 'ટૂલ શોધો, જેમ કે EMI અથવા GST';

  @override
  String get toolsMostUsed => 'સૌથી વધુ વપરાયેલાં';

  @override
  String toolsResultsFor(String term) {
    return '“$term” માટે પરિણામ';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term” માટે પરિણામ · $count';
  }

  @override
  String get toolsAll => 'બધાં ટૂલ';

  @override
  String toolsAllCount(int count) {
    return 'બધાં ટૂલ · $count';
  }

  @override
  String get toolsTitle => 'મફત ટૂલ';

  @override
  String get toolsEmptyTitle => 'અહીં કોઈ ટૂલ નથી';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\" માટે હજી કોઈ ટૂલ નથી. બીજો શબ્દ અજમાવો, અથવા કૅટેગરી જુઓ.';
  }

  @override
  String get toolsEmptyBody => 'તેના બદલે કૅટેગરી જુઓ.';

  @override
  String toolsUseCount(String count) {
    return '$count વાર વપરાયું';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url ખોલી શકાયું નહીં';
  }

  @override
  String get infoOfficialSource => 'સત્તાવાર સ્રોત';

  @override
  String infoGovNotice(String site) {
    return '$site એક ખાનગી પ્લેટફોર્મ છે અને કોઈ સરકારી સંસ્થાનું પ્રતિનિધિત્વ કરતું નથી. આ માહિતી સામાન્ય માર્ગદર્શન માટે છે; નવા નિયમો માટે સત્તાવાર સ્રોત તપાસો.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'સત્તાવાર સ્રોત: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'અસ્વીકરણ અને બધા સત્તાવાર સ્રોત';

  @override
  String get homeSearch => 'શોધો';

  @override
  String get homeNotifications => 'સૂચનાઓ';

  @override
  String homeNotificationsUnread(int count) {
    return 'સૂચનાઓ, $count વાંચ્યા વગરની';
  }

  @override
  String get homeGuestTitle => 'તમારી નજીક નોકરીઓ, ઘર અને સોદા';

  @override
  String homeGoodMorning(String name) {
    return 'સુપ્રભાત, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'નમસ્તે, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'શુભ સાંજ, $name';
  }

  @override
  String get homeWhatsNew => 'આજે નવું શું છે તે જુઓ.';

  @override
  String homeWhatsNewIn(String city) {
    return 'આજે $city માં તમારા માટે નવું શું છે તે જુઓ.';
  }

  @override
  String get homeLatestJobs => 'નવી નોકરીઓ';

  @override
  String homeJobsIn(String city) {
    return '$city માં નોકરીઓ';
  }

  @override
  String get homeAllJobs => 'બધી નોકરીઓ';

  @override
  String get homeFreshAds => 'નવી જાહેરાતો';

  @override
  String get homeFreshAdsNear => 'તમારી નજીક નવી જાહેરાતો';

  @override
  String get homeSeeAll => 'બધું જુઓ';

  @override
  String get homePickCity => 'શહેર પસંદ કરો';

  @override
  String get homeOneAccount => 'એક મફત એકાઉન્ટ';

  @override
  String get homeOneAccountBody => 'નોકરી માટે અરજી કરો, જાહેરાતો સેવ કરો અને વેચનાર સાથે ચૅટ કરો.';

  @override
  String get homeNothingYet => 'અહીં હજી કંઈ નથી';

  @override
  String get homeHeroLine1 => 'કામ પણ.';

  @override
  String get homeHeroLine2 => 'સામાન પણ.';

  @override
  String get homeHeroLine3 => 'બધું નજીકમાં.';

  @override
  String get homeHeroSub => 'તમારી નજીક નોકરીઓ, રોજનું કામ અને સરસ સોદા.';

  @override
  String get homeSearchHint => 'ઘર, નોકરી, કાર, ફોન શોધો…';

  @override
  String get homeExplore => 'કૅટેગરી પ્રમાણે જુઓ';

  @override
  String get homeLocalWork => 'આજનું કામ: રોજનું કામ';

  @override
  String get homeAllLocalWork => 'બધું લોકલ કામ';

  @override
  String get homeTrustTitle => 'ભારતનું ભરોસાપાત્ર લોકલ માર્કેટપ્લેસ';

  @override
  String get homeTrust1Title => 'ચકાસાયેલ લોકો';

  @override
  String get homeTrust1 => 'ચકાસાયેલ ફોન નંબર અને કંપનીઓ દરેક પોસ્ટ પર દર્શાવેલ છે.';

  @override
  String get homeTrust2Title => 'નંબર શેર કર્યા વગર ચૅટ કરો';

  @override
  String get homeTrust2 => 'પહેલાં QuikJob ની અંદર વાત કરો; તમે ઇચ્છો ત્યારે જ નંબર શેર કરો.';

  @override
  String get homeTrust3Title => 'પોસ્ટ કરવું હંમેશા મફત';

  @override
  String get homeTrust3 => 'નોકરીઓ, રોજનું કામ અને જાહેરાતો, એક મિનિટમાં મફત પોસ્ટ.';

  @override
  String get tfTitle => 'ટુ-સ્ટેપ વેરિફિકેશન';

  @override
  String get tfAppBody => 'તમારી ઑથેન્ટિકેટર ઍપ ખોલો અને આ એકાઉન્ટ માટે તે બતાવે તે 6 અંકનો કોડ દાખલ કરો.';

  @override
  String get tfBackupBody => 'આ ચાલુ કરતી વખતે સેવ કરેલા બૅકઅપ કોડમાંથી એક દાખલ કરો. દરેક કોડ એક જ વાર ચાલે છે.';

  @override
  String get tfAppLabel => 'ઍપનો કોડ';

  @override
  String get tfBackupLabel => 'બૅકઅપ કોડ';

  @override
  String get tfUseBackup => 'ફોન ખોવાઈ ગયો? બૅકઅપ કોડ વાપરો';

  @override
  String get tfUseApp => 'તેના બદલે ઑથેન્ટિકેટર ઍપ વાપરો';

  @override
  String get tfExpiredTitle => 'ફરી સાઇન ઇન કરો';

  @override
  String get tfExpiredBody => 'આ સાઇન ઇનમાં બહુ સમય લાગ્યો અથવા ઘણા ખોટા કોડ નાખ્યા. નવી તક માટે તમારી વિગતો ફરી દાખલ કરો.';

  @override
  String get tfBackToLogin => 'લૉગ ઇન પર પાછા જાઓ';

  @override
  String get valSecondFactor => 'તમારી ઑથેન્ટિકેટર ઍપનો 6 અંકનો કોડ, અથવા બૅકઅપ કોડ દાખલ કરો.';

  @override
  String get valTotp => 'ઍપનો 6 અંકનો કોડ દાખલ કરો.';

  @override
  String get tfPitch => 'દરેક લૉગ ઇન વખતે તમારા ફોનમાંથી કોડ, જેથી ફક્ત પાસવર્ડથી કોઈ અંદર ન આવી શકે.';

  @override
  String get tfOnTitle => 'ટુ-સ્ટેપ વેરિફિકેશન ચાલુ છે';

  @override
  String get tfOffTitle => 'ટુ-સ્ટેપ વેરિફિકેશન બંધ છે';

  @override
  String get tfOffBody => 'મફત ઑથેન્ટિકેટર ઍપથી તેને ચાલુ કરો. કોઈને તમારો પાસવર્ડ ખબર પડી જાય તો પણ તમારા ફોન વગર તે લૉગ ઇન કરી શકશે નહીં.';

  @override
  String get tfUnavailable => 'ટુ-સ્ટેપ વેરિફિકેશન હમણાં ઉપલબ્ધ નથી. કૃપા કરીને પછી ફરી તપાસો.';

  @override
  String get tfTurnOn => 'ચાલુ કરો';

  @override
  String get tfTurnOff => 'બંધ કરો';

  @override
  String get tfTurnedOff => 'ટુ-સ્ટેપ વેરિફિકેશન બંધ છે.';

  @override
  String get tfAppRow => 'ઑથેન્ટિકેટર ઍપ';

  @override
  String tfOnSince(String when) {
    return '$when ચાલુ કર્યું. દરેક લૉગ ઇન વખતે તેનો કોડ પૂછાય છે.';
  }

  @override
  String get tfBackupRow => 'બૅકઅપ કોડ';

  @override
  String tfCodesLeft(int n) {
    return '$n ન વપરાયેલા કોડ બાકી છે.';
  }

  @override
  String get tfNoneLeft => 'કોઈ બાકી નથી. હમણાં નવા મેળવો.';

  @override
  String get tfNewCodes => 'નવા બૅકઅપ કોડ';

  @override
  String get tfOffWarning => 'તમારું એકાઉન્ટ ફક્ત તમારા પાસવર્ડ અથવા લૉગ ઇન કોડથી સુરક્ષિત રહેશે.';

  @override
  String get tfSetupTitle => 'તમારી ઑથેન્ટિકેટર ઍપ સેટ કરો';

  @override
  String get tfStep1 => 'ઑથેન્ટિકેટર ઍપ ઇન્સ્ટોલ કરો';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator અથવા Authy, Play Store અને App Store પર મફત.';

  @override
  String tfStep2(String site) {
    return 'ઍપમાં $site ઉમેરો';
  }

  @override
  String get tfStep2Body => 'ઍપ ખોલવા બટન ટૅપ કરો. તે ન ખૂલે તો કી કૉપિ કરીને ઍપમાં જાતે ઉમેરો.';

  @override
  String get tfOpenApp => 'ઑથેન્ટિકેટર ઍપમાં ખોલો';

  @override
  String get tfNoApp => 'કોઈ ઑથેન્ટિકેટર ઍપ મળી નહીં. Play Store માંથી એક ઇન્સ્ટોલ કરો, પછી ફરી પ્રયાસ કરો.';

  @override
  String get tfKeyLabel => 'કી';

  @override
  String get tfCopyKey => 'કી કૉપિ કરો';

  @override
  String get tfKeyCopied => 'કી કૉપિ થઈ';

  @override
  String get tfStep3 => 'ઍપ બતાવે તે 6 અંકનો કોડ દાખલ કરો';

  @override
  String get tfSaveTitle => 'તમારા બૅકઅપ કોડ સેવ કરો';

  @override
  String get tfSaveBody =>
      'ફોન ખોવાઈ જાય તો, આમાંનો દરેક કોડ તમને એક વાર લૉગ ઇન કરવા દે છે. તેને સલામત જગ્યાએ રાખો, જેમ કે પાસવર્ડ મેનેજર અથવા છાપેલી નકલ. અમે તે ફરી બતાવીશું નહીં.';

  @override
  String get tfCopyAll => 'બધું કૉપિ કરો';

  @override
  String get tfCodesCopied => 'બૅકઅપ કોડ કૉપિ થયા';

  @override
  String get tfSaved => 'મેં સેવ કરી લીધા';

  @override
  String get tfConfirmOffTitle => 'ટુ-સ્ટેપ વેરિફિકેશન બંધ કરો';

  @override
  String get tfConfirmOffBody => 'આ તમે જ છો તેની ખાતરી કરવા, ઑથેન્ટિકેટર ઍપનો કોડ અથવા બૅકઅપ કોડ દાખલ કરો.';

  @override
  String get tfConfirmNewTitle => 'નવા બૅકઅપ કોડ મેળવો';

  @override
  String get tfConfirmNewBody => 'તમારા જૂના બૅકઅપ કોડ ચાલવાનું બંધ થશે. ઑથેન્ટિકેટર ઍપનો કોડ અથવા તમારા બૅકઅપ કોડમાંથી એક દાખલ કરો.';

  @override
  String get tfConfirmLabel => 'ઍપ કોડ અથવા બૅકઅપ કોડ';

  @override
  String pnTitle(int percent) {
    return 'તમારી પ્રોફાઇલ $percent% પૂરી થઈ';
  }

  @override
  String pnNext(String step) {
    return 'આગળ: $step';
  }

  @override
  String get pnNotNow => 'હમણાં નહીં';

  @override
  String get pnFinish => 'તમારી પ્રોફાઇલ પૂરી કરો';

  @override
  String get pnPhone => 'તમારો મોબાઇલ નંબર ચકાસો';

  @override
  String get pnPhoneHint => 'ખરીદનાર અને માલિકો ચકાસાયેલ નંબર પર ભરોસો કરે છે.';

  @override
  String get pnPhoto => 'પ્રોફાઇલ ફોટો ઉમેરો';

  @override
  String get pnPhotoHint => 'ચહેરો હોય તો ચૅટ વધુ સલામત લાગે છે.';

  @override
  String get pnCity => 'તમારું શહેર પસંદ કરો';

  @override
  String get pnCityHint => 'અમે પહેલાં તમારી નજીકની નોકરીઓ અને જાહેરાતો બતાવીએ છીએ.';

  @override
  String get pnHeadline => 'હેડલાઇન ઉમેરો';

  @override
  String get pnHeadlineHint => 'એક લાઇન, જેમ કે \"ડ્રાઇવર, 5 વર્ષ\".';

  @override
  String get pnAbout => 'તમારા વિશે થોડી લાઇનો લખો';

  @override
  String get pnAboutHint => 'તમારું કામ, આવડત અથવા તમે શું વેચો છો.';

  @override
  String get pnEmail => 'તમારો ઇમેઇલ ચકાસો';

  @override
  String get pnEmailHint => 'અપડેટ માટે અને તમારા એકાઉન્ટમાં પાછા આવવા માટે.';

  @override
  String get pnPassword => 'પાસવર્ડ સેટ કરો';

  @override
  String get pnPasswordHint => 'કોડની રાહ જોયા વગર લૉગ ઇન કરો.';

  @override
  String get accTabShop => 'વાપરો';

  @override
  String get shopTitle => 'તમારા કોઇન વાપરો';

  @override
  String get shopIntro => 'કોઇનથી ઍપમાં થોડા દિવસ માટે વધારાની સુવિધાઓ ખૂલે છે. તેની કોઈ પૈસાની કિંમત નથી.';

  @override
  String shopBalance(String coins) {
    return 'તમારી પાસે $coins કોઇન છે';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days દિવસ', one: '$days દિવસ', zero: '$days દિવસ');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price કોઇન';
  }

  @override
  String shopUse(String price) {
    return '$price કોઇન વાપરો';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      coins,
      locale: localeName,
      other: 'હજી $coins કોઇન જોઈએ',
      one: 'હજી $coins કોઇન જોઈએ',
      zero: 'હજી $coins કોઇન જોઈએ',
    );
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'હમણાં શૉપમાં કંઈ નથી';

  @override
  String get shopEmptyBody => 'જલ્દી ફરી જુઓ.';

  @override
  String get shopOnNow => 'હમણાં ચાલુ';

  @override
  String shopAdFreeUntil(String date) {
    return '$date સુધી કોઈ જાહેરાત નહીં';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'બૂસ્ટ કરેલ: $title, $date સુધી';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price કોઇન વાપરવા છે?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$days માટે $name.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'જાહેરાત: $title';
  }

  @override
  String get shopConfirmNote => 'વાપરેલા કોઇન પાછા મળતા નથી.';

  @override
  String get shopSpend => 'કોઇન વાપરો';

  @override
  String shopDoneBoost(String date) {
    return 'તમારી જાહેરાત $date સુધી બૂસ્ટ થઈ.';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date સુધી કોઈ જાહેરાત નહીં.';
  }

  @override
  String get shopPickAd => 'બૂસ્ટ કરવા જાહેરાત પસંદ કરો';

  @override
  String get shopNoLiveAds => 'કોઈ ચાલુ જાહેરાત નથી';

  @override
  String get shopNoLiveAdsBody => 'ફક્ત ચાલુ જાહેરાત જ બૂસ્ટ થઈ શકે. પહેલાં એક પોસ્ટ કરો.';

  @override
  String shopBoosting(String title) {
    return 'બૂસ્ટ થઈ રહી છે: $title';
  }

  @override
  String get shopPickAnother => 'બીજી પસંદ કરો';

  @override
  String get adsBoost => 'બૂસ્ટ';

  @override
  String adsBoostedUntil(String date) {
    return '$date સુધી બૂસ્ટ કરેલ';
  }

  @override
  String get adsFeatured => 'ફીચર્ડ';

  @override
  String accSpentAgo(String ago) {
    return 'શૉપમાં વાપર્યા · $ago';
  }

  @override
  String get alertsJobTitle => 'નોકરી અલર્ટ';

  @override
  String get alertsAdTitle => 'સેવ કરેલી શોધ';

  @override
  String get alertsCreate => 'અલર્ટ બનાવો';

  @override
  String get alertsSaveSearch => 'શોધ સેવ કરો';

  @override
  String get alertsCreateJobTitle => 'નોકરી અલર્ટ બનાવો';

  @override
  String get alertsSaveSearchTitle => 'આ શોધ સેવ કરો';

  @override
  String get alertsJobHint => 'આ ફિલ્ટર સાથે નવી નોકરીઓ મળે ત્યારે અમે તમને જણાવીશું.';

  @override
  String get alertsAdHint => 'આ શોધ સાથે નવી જાહેરાતો મળે ત્યારે અમે તમને જણાવીશું.';

  @override
  String get alertsNameLabel => 'નામ';

  @override
  String get alertsNameField => 'નામ';

  @override
  String get alertsHowOftenLabel => 'કેટલી વાર';

  @override
  String get alertsJobCreated => 'નોકરી અલર્ટ બની';

  @override
  String get alertsSearchSaved => 'શોધ સેવ થઈ';

  @override
  String get alertsAllJobs => 'બધી નોકરીઓ';

  @override
  String get alertsAllAds => 'બધી જાહેરાતો';

  @override
  String get alertsForSeekers => 'નોકરી અલર્ટ નોકરી શોધનારાઓ માટે છે';

  @override
  String get alertsForSeekersBody => 'તમે બિઝનેસ એકાઉન્ટથી સાઇન ઇન છો. નોકરી અલર્ટ મેળવવા નોકરી શોધનાર એકાઉન્ટથી લૉગ ઇન કરો.';

  @override
  String get alertsJobEmpty => 'હજી કોઈ નોકરી અલર્ટ નથી';

  @override
  String get alertsJobEmptyBody => 'નોકરીઓ શોધો, પછી “અલર્ટ બનાવો” ટૅપ કરો. નવી નોકરીઓ મળે ત્યારે અમે તમને જણાવીશું.';

  @override
  String get alertsAdEmpty => 'કોઈ સેવ કરેલી શોધ નથી';

  @override
  String get alertsAdEmptyBody => 'જાહેરાતો શોધો, પછી “શોધ સેવ કરો” ટૅપ કરો. કંઈક નવું મળે ત્યારે અમે તમને જણાવીશું.';

  @override
  String get alertsSearchAds => 'જાહેરાતો શોધો';

  @override
  String alertsLastSent(String date) {
    return 'છેલ્લી અલર્ટ $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date સેવ કરી';
  }

  @override
  String alertsOnFor(String name) {
    return '$name માટે અલર્ટ';
  }

  @override
  String alertsDelete(String name) {
    return '$name ડિલીટ કરો';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” ડિલીટ કરવી છે?';
  }

  @override
  String get alertsDeleteBody => 'તેના માટે અલર્ટ આવવાનું બંધ થશે.';

  @override
  String get alertsDeleted => 'ડિલીટ થયું';

  @override
  String get alertsJobMatches => 'મેળ ખાતી નોકરીઓ';

  @override
  String get alertsAdMatches => 'મેળ ખાતી જાહેરાતો';

  @override
  String get alertsNoMatches => 'હમણાં કંઈ મેળ ખાતું નથી';

  @override
  String get alertsNoMatchesBody => 'કંઈક નવું આવે ત્યારે અમે તમને જણાવીશું.';

  @override
  String get jobsNeverPay => 'નોકરી મેળવવા ક્યારેય પૈસા ન આપો. સાચા માલિકો ફી, ડિપોઝિટ કે યુનિફોર્મ ચાર્જ માગતા નથી.';

  @override
  String get gamesEarnTitle => 'રમો અને કોઇન કમાઓ';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'પૂરી કરેલી દરેક ગેમ માટે +$coins કોઇન (દિવસમાં $cap ગેમ સુધી)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'નવા લેવલ અથવા રોજની ચેલેન્જ માટે +$coins કોઇન';
  }

  @override
  String get gamesEarnBadge => 'બૅજ જીતો ત્યારે વધારાના કોઇન';

  @override
  String get gamesEarnSpend => 'કોઇન પૈસા નથી. જાહેરાત વગરના સમય માટે અને તમારી જાહેરાતો બૂસ્ટ કરવા ઍપમાં વાપરો.';

  @override
  String get gamesEarnShop => 'કોઇનથી શું મળે છે';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins કોઇન';
  }

  @override
  String get toolsBreakTitle => 'થોડો વિરામ લો: ગેમ રમો';

  @override
  String get toolsBreakTitleEarn => 'થોડો વિરામ લો: ગેમ રમો અને કોઇન કમાઓ';

  @override
  String get toolsBreakBody => 'ઝડપી શબ્દ, યાદશક્તિ અને મગજની ગેમ.';

  @override
  String get bannerAdLabel => 'જાહેરાત';

  @override
  String get accountVerification => 'ચકાસણી';

  @override
  String get accountReviews => 'રિવ્યૂ';

  @override
  String get accountFeedback => 'અભિપ્રાય મોકલો';

  @override
  String get verifyIntro => 'અમારી ટીમ તમારો દસ્તાવેજ તપાસીને પછી ચકાસાયેલ નિશાન ઉમેરે છે.';

  @override
  String get verifyNoneTitle => 'તમારા ખાતા માટે હજી કોઈ ચકાસણી નથી';

  @override
  String get verifyNoneText => 'પહેલાં કોઈ જાહેરાત કે લોકલ જોબ પોસ્ટ કરો. પછી અહીં ઓળખની ચકાસણી માગી શકશો.';

  @override
  String get verifyCompanyFirst => 'પહેલાં તમારી કંપની બનાવો. પછી તેના કાગળ અહીં મોકલી શકશો.';

  @override
  String get verifyCreateCompany => 'કંપની બનાવો';

  @override
  String get verifyIdentityHint => 'તમારી જાહેરાતો અને લોકલ જોબ પર તમારા નામની બાજુમાં નિશાન દેખાય છે.';

  @override
  String verifyCompanyHint(String name) {
    return '$name માટે ચકાસાયેલ નિશાન દેખાય છે.';
  }

  @override
  String get verifySend => 'દસ્તાવેજો મોકલો';

  @override
  String get verifyAgain => 'ફરી મોકલો';

  @override
  String get verifyWithdraw => 'પાછું લો';

  @override
  String get verifyWithdrawQ => 'આ વિનંતી પાછી લેવી છે?';

  @override
  String get verifyWithdrawText => 'તમારા દસ્તાવેજો હમણાં જ કાઢી નખાશે. પછીથી ફરી મોકલી શકશો.';

  @override
  String verifyNumberEnd(String end) {
    return 'નંબરના અંતે $end';
  }

  @override
  String get verifyDocType => 'કયો દસ્તાવેજ?';

  @override
  String get verifyNumber => 'દસ્તાવેજ પરનો નંબર';

  @override
  String get verifyFiles => 'દસ્તાવેજનો ફોટો કે PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, દરેક $mb MB સુધી';
  }

  @override
  String get verifyAdd => 'ફાઇલ ઉમેરો';

  @override
  String get verifyUploading => 'અપલોડ થઈ રહ્યું છે';

  @override
  String verifyRemove(String name) {
    return '$name દૂર કરો';
  }

  @override
  String get verifyNoAadhaar => 'તમારું આધાર કાર્ડ મોકલશો નહીં. અમે તે સ્વીકારતા નથી.';

  @override
  String get verifyPrivate => 'તમારા દસ્તાવેજો ફક્ત અમારી તપાસ ટીમ, ફક્ત આ તપાસ માટે ખોલી શકે છે, અને દરેક વખત ખોલવાની નોંધ થાય છે.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'જવાબના $n દિવસ પછી અમે તેને કાઢી નાખીએ છીએ અને નંબરના ફક્ત છેલ્લા અક્ષરો રાખીએ છીએ.',
      one: 'જવાબના $n દિવસ પછી અમે તેને કાઢી નાખીએ છીએ અને નંબરના ફક્ત છેલ્લા અક્ષરો રાખીએ છીએ.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'મારી વિગતો તપાસવા $site આ દસ્તાવેજો વાપરે તે માટે હું સંમત છું.';
  }

  @override
  String get verifySubmit => 'તપાસ માટે મોકલો';

  @override
  String get verifySent => 'મોકલ્યું. અમારો જવાબ તમને નોટિફિકેશનમાં મળશે.';

  @override
  String get verifyBadge => 'ઓળખ ચકાસાયેલ';

  @override
  String reviewScore(int n) {
    return '5 માંથી $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n રિવ્યૂ', one: '$n રિવ્યૂ');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'વધુ રિવ્યૂ આવ્યા પછી સરેરાશ દેખાશે.';

  @override
  String get reviewNone => 'હજી કોઈ રિવ્યૂ નથી';

  @override
  String get reviewWrite => 'રિવ્યૂ લખો';

  @override
  String get reviewEdit => 'તમારો રિવ્યૂ બદલો';

  @override
  String get reviewDelete => 'રિવ્યૂ કાઢી નાખો';

  @override
  String get reviewDeleteQ => 'આ રિવ્યૂ કાઢી નાખવો છે?';

  @override
  String get reviewDeleteText => 'લોકો જ્યાં વાંચે છે તે પેજ પરથી પણ તે નીકળી જશે.';

  @override
  String get reviewStars => 'તમારું રેટિંગ';

  @override
  String get reviewHeading => 'શીર્ષક';

  @override
  String get reviewText => 'તમારો રિવ્યૂ';

  @override
  String get reviewHintCompany => 'ત્યાં અરજી કરવી કે કામ કરવું કેવું રહ્યું? નામ અને ફોન નંબર લખશો નહીં.';

  @override
  String get reviewHintSeller => 'વસ્તુ વર્ણન પ્રમાણે હતી અને સોદો યોગ્ય હતો? ફોન નંબર લખશો નહીં.';

  @override
  String get reviewRelation => 'તમે આ કંપનીને કેવી રીતે જાણો છો?';

  @override
  String get reviewSend => 'રિવ્યૂ મોકલો';

  @override
  String get reviewSentCheck => 'આભાર. દેખાડતાં પહેલાં અમારી ટીમ તે વાંચે છે.';

  @override
  String get reviewSentLive => 'આભાર. તમારો રિવ્યૂ હવે દેખાય છે.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'તમે તેને $n દિવસ સુધી બદલી શકો છો.',
      one: 'તમે તેને $n દિવસ સુધી બદલી શકો છો.',
    );
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'તમારું નામ દેખાડાતું નથી.';

  @override
  String get reviewShortName => 'ફક્ત તમારું પહેલું નામ અને એક અક્ષર દેખાય છે.';

  @override
  String get reviewAnswerCompany => 'કંપનીનો જવાબ';

  @override
  String get reviewAnswerSeller => 'વેચનારનો જવાબ';

  @override
  String get reviewAnswer => 'જવાબ આપો';

  @override
  String get reviewYourAnswer => 'તમારો જવાબ';

  @override
  String get reviewAnswerHint => 'તમે એક વાર જવાબ આપી શકો છો. દેખાડતાં પહેલાં અમારી ટીમ તે વાંચે છે.';

  @override
  String get reviewReport => 'ફરિયાદ કરો';

  @override
  String get reviewReportTitle => 'આ રિવ્યૂમાં શું ખોટું છે?';

  @override
  String get reviewNote => 'વધુ જણાવો';

  @override
  String get reviewReported => 'આભાર. અમારી ટીમ તે જોશે.';

  @override
  String get reviewWhoCompany => 'આ કંપનીમાં અરજી કરનારા લોકો રિવ્યૂ લખી શકે છે.';

  @override
  String get reviewWhoSeller => 'વેચનારે પુષ્ટિ કરેલા ખરીદનાર રિવ્યૂ લખી શકે છે.';

  @override
  String get reviewIntro => 'તમે લખેલા રિવ્યૂ, અને તમારા કે તમારી કંપની વિશેના રિવ્યૂ.';

  @override
  String get reviewToWrite => 'સોદો કેવો રહ્યો?';

  @override
  String reviewBought(String title) {
    return 'તમે $title ખરીદ્યું';
  }

  @override
  String get reviewWritten => 'તમે લખેલા રિવ્યૂ';

  @override
  String get reviewReceived => 'તમારા વિશેના રિવ્યૂ';

  @override
  String get reviewWrittenNone => 'કંપનીની નોકરી માટે અરજી કર્યા પછી તેનો, અને સોદા પછી વેચનારનો રિવ્યૂ લખી શકો છો.';

  @override
  String get reviewReceivedNone => 'તમારા કે તમારી કંપની વિશેના મંજૂર રિવ્યૂ અહીં દેખાશે.';

  @override
  String get reviewMore => 'વધુ રિવ્યૂ';

  @override
  String get feedbackIntro => 'શું સારું છે અને શું નથી તે જણાવો. તે ફક્ત અમારી ટીમ વાંચે છે.';

  @override
  String feedbackStars(String site) {
    return 'તમને $site કેવું લાગે છે?';
  }

  @override
  String get feedbackText => 'તમારી વાત';

  @override
  String get feedbackThanks => 'આભાર. અમારી ટીમ દરેક સંદેશ વાંચે છે.';

  @override
  String get soldWho => 'આ કોણે ખરીદ્યું? પછી તેઓ સોદાનો રિવ્યૂ લખી શકશે.';

  @override
  String get soldSkip => 'હું કહેવા માગતો નથી';

  @override
  String get valAadhaar => 'આ આધાર નંબર લાગે છે. અમે આધાર સ્વીકારતા નથી. બીજો દસ્તાવેજ આપો.';

  @override
  String get valDocNumber => 'દસ્તાવેજ પર છે તેવો જ નંબર લખો.';

  @override
  String get valDocType => 'તમે મોકલો છો તે દસ્તાવેજ પસંદ કરો.';

  @override
  String get valDocFiles => 'દસ્તાવેજનો ફોટો કે PDF ઉમેરો.';

  @override
  String get valDocConsent => 'પહેલાં તપાસ માટે સંમતિ આપો.';

  @override
  String get valStars => '1 થી 5 સ્ટાર પસંદ કરો.';

  @override
  String get valRelation => 'તમે આ કંપનીને કેવી રીતે જાણો છો તે પસંદ કરો.';

  @override
  String get valReviewReason => 'કારણ પસંદ કરો.';

  @override
  String get valReviewWrong => 'શું ખોટું છે તે જણાવો.';

  @override
  String valTooShort(int n) {
    return 'ઓછામાં ઓછા $n અક્ષર લખો.';
  }

  @override
  String get accountLimits => 'એકાઉન્ટ પર રોક';

  @override
  String get limitsIntro => 'અમારી ટીમે તમારા એકાઉન્ટ પર શું રોક્યું છે, કેમ, અને ક્યાં સુધી.';

  @override
  String get limitsNone => 'કોઈ રોક નથી';

  @override
  String get limitsNoneText => 'તમે પહેલાંની જેમ પોસ્ટ, મેસેજ અને અરજી કરી શકો છો.';

  @override
  String get limitsPaused => 'રોકાયેલું';

  @override
  String limitsUntil(String date) {
    return '$date સુધી';
  }

  @override
  String get limitsUntilLifted => 'અમારી ટીમ હટાવે ત્યાં સુધી';

  @override
  String limitsEndedOn(String date) {
    return '$dateના રોજ પૂરી';
  }

  @override
  String get limitsWhy => 'કારણ';

  @override
  String get limitsTeam => 'અમારી ટીમ તરફથી';

  @override
  String get limitsAppealTitle => 'અપીલ કરો';

  @override
  String get limitsAppealHint => 'દરેક રોક પર એક વાર અપીલ કરી શકાય. શું થયું હતું તે તમારા શબ્દોમાં જણાવો.';

  @override
  String get limitsAppealLabel => 'તમારી અપીલ';

  @override
  String get limitsSend => 'અપીલ મોકલો';

  @override
  String get limitsSent => 'અપીલ મોકલાઈ ગઈ. અમારી ટીમ વાંચીને અહીં જ જવાબ આપશે.';

  @override
  String get limitsAnswer => 'અમારો જવાબ';

  @override
  String get limitsBanner => 'તમારા એકાઉન્ટ પર કેટલીક વસ્તુઓ રોકાયેલી છે.';

  @override
  String get limitsBannerLink => 'કારણ જુઓ અને અપીલ કરો';

  @override
  String get coursesTitle => 'આ સ્કિલ શીખો';

  @override
  String get coursesAll => 'બધા કોર્સ';

  @override
  String get coursesOpen => 'કોર્સ જુઓ';

  @override
  String get coursesFree => 'મફત';

  @override
  String get coursesPaidLink => 'પેઇડ લિંક: તમે જોડાઓ તો અમને કમાણી થઈ શકે';

  @override
  String gateMore(String count) {
    return 'વધુ $count';
  }

  @override
  String get festivalSee => 'વિગતો જુઓ';

  @override
  String festivalCoins(String times) {
    return 'અત્યારે ચેક-ઇન અને ગેમ પર $times ગણા કોઇન મળે છે.';
  }

  @override
  String moveTitle(String city) {
    return '$city જઈ રહ્યા છો?';
  }

  @override
  String get moveBody => 'ત્યાંની ચાલુ જાહેરાતો, જે ગોઠવાવામાં કામ લાગશે.';

  @override
  String get moveRooms => 'રૂમ અને ઘર';

  @override
  String get moveBikes => 'બાઇક';

  @override
  String get moveFurniture => 'ફર્નિચર';

  @override
  String get ljWorkAgree => 'એક દિવસ નક્કી કરો';

  @override
  String get ljWorkAgreeHint => 'તમે બંને રાજી હો પછી જ આ કરો. તે દિવસ પછી કામ કેવું રહ્યું તે તમે બંને કહી શકો છો.';

  @override
  String get ljWorkDay => 'કામનો દિવસ';

  @override
  String get ljWorkSaveDay => 'દિવસ સેવ કરો';

  @override
  String ljWorkAgreed(String date) {
    return 'નક્કી થયેલો દિવસ: $date';
  }

  @override
  String get ljWorkHow => 'કેવું રહ્યું?';

  @override
  String get ljWorkCame => 'કામ થયું';

  @override
  String get ljWorkNoShow => 'સામેની વ્યક્તિ આવી નહીં';

  @override
  String get ljWorkNotPaid => 'મને પૈસા મળ્યા નથી';

  @override
  String get ljWorkNote => 'શું થયું? (વૈકલ્પિક)';

  @override
  String get ljWorkSend => 'મોકલો';

  @override
  String ljWorkYouSaid(String what) {
    return 'તમે કહ્યું: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name એ કહ્યું: $what';
  }

  @override
  String get ljWorkAboutCame => 'કામ થયું';

  @override
  String get ljWorkAboutNoShow => 'તમે આવ્યા નહીં';

  @override
  String get ljWorkAboutNotPaid => 'તેમને પૈસા મળ્યા નથી';

  @override
  String get ljWorkWrong => 'આ સાચું નથી';

  @override
  String get ljWorkWrongLabel => 'ખરેખર શું થયું?';

  @override
  String ljWorkWrongHint(String date) {
    return 'તમે $date સુધી એક વાર વાંધો લઈ શકો છો. તમે બંનેએ લખેલું અમારી ટીમ વાંચે છે.';
  }

  @override
  String get ljWorkOpen => 'હજી કંઈ નક્કી થયું નથી.';

  @override
  String get ljWorkObjected => 'અમારી ટીમ આ જોઈ રહી છે.';

  @override
  String get ljWorkUpheld => 'અમારી ટીમે આ ફરિયાદ માન્ય રાખી.';

  @override
  String get ljWorkOverturned => 'અમારી ટીમે આ ફરિયાદ માન્ય રાખી નથી.';

  @override
  String ljWorkReason(String text) {
    return 'કારણ: $text';
  }

  @override
  String get adsMayBeGone => 'કદાચ હવે નથી';

  @override
  String get adsMayBeGoneNote => 'માલિકે થોડા સમયથી જવાબ આપ્યો નથી. જતા પહેલા પૂછી લો.';

  @override
  String get adsStillAsk => 'શું આ હજી ઉપલબ્ધ છે? લોકોએ તમને લખ્યું પણ જવાબ મળ્યો નથી.';

  @override
  String get adsStillYes => 'હા, હજી ઉપલબ્ધ છે';

  @override
  String get ljInterestedJobs => 'જે નોકરીઓમાં મને રસ છે';

  @override
  String get ljInterestedJobsNone => 'તમે હજી રસ બતાવ્યો નથી';

  @override
  String get ljInterestedJobsHow => 'કોઈ નોકરી પર “મને રસ છે” ટૅપ કરો, પોસ્ટ કરનારને તમારો નંબર મળશે. તે નોકરીઓ અહીં દેખાશે.';

  @override
  String get bannerSponsored => 'પ્રાયોજિત';

  @override
  String get plansTitle => 'તમારા પ્લાન';

  @override
  String plansUntil(String day) {
    return '$day સુધી';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start થી $end સુધી';
  }

  @override
  String plansCompany(String name) {
    return '$name માટે';
  }

  @override
  String plansAds(int count) {
    return 'દરેક વિભાગમાં વધુ $count મફત જાહેરાત';
  }

  @override
  String plansLocalJobs(int count) {
    return 'વધુ $count મફત લોકલ નોકરી';
  }

  @override
  String plansJobsDay(int count) {
    return 'રોજ વધુ $count નોકરી પોસ્ટ';
  }

  @override
  String get plansNoAds => 'જાહેરાતો દેખાશે નહીં';

  @override
  String get cpTitle => 'કારકિર્દી પ્રોફાઇલ';

  @override
  String get cpForSeekers => 'કારકિર્દી પ્રોફાઇલ નોકરી શોધનારાઓ માટે છે';

  @override
  String get cpForSeekersBody => 'તમે બિઝનેસ એકાઉન્ટથી લોગ ઇન છો. કારકિર્દી પ્રોફાઇલ બનાવવા નોકરી શોધનારના એકાઉન્ટથી લોગ ઇન કરો.';

  @override
  String cpPercent(int percent) {
    return 'તમારી કારકિર્દી પ્રોફાઇલ $percent% પૂર્ણ છે';
  }

  @override
  String get cpCompleteBody => 'નિયોક્તાઓને જરૂરી બધું દેખાય છે.';

  @override
  String get cpIncompleteBody => 'નિયોક્તાઓ તમને સારી રીતે સમજી શકે માટે નીચેના ભાગો ઉમેરો.';

  @override
  String get cpCompleteProfile => 'પ્રોફાઇલ પૂર્ણ કરો';

  @override
  String get cpEditProfile => 'પ્રોફાઇલ બદલો';

  @override
  String get cpFinish => 'તમારી કારકિર્દી પ્રોફાઇલ પૂર્ણ કરો';

  @override
  String get cpStepResume => 'રિઝ્યુમ';

  @override
  String get cpStepSkills => 'કૌશલ્યો';

  @override
  String get cpStepExperience => 'કામનો અનુભવ';

  @override
  String get cpStepEducation => 'શિક્ષણ';

  @override
  String get cpStepPreference => 'તમને જોઈતી નોકરી';

  @override
  String get cpStepSalary => 'અપેક્ષિત પગાર';

  @override
  String get cpStepNotice => 'નોટિસ પિરિયડ';

  @override
  String get cpSaved => 'સેવ થયું';

  @override
  String get cpDeleted => 'કાઢી નાખ્યું';

  @override
  String cpDeleteQ(String name) {
    return '$name કાઢી નાખવું?';
  }

  @override
  String get cpDeleteBody => 'આ તમારી કારકિર્દી પ્રોફાઇલમાંથી નીકળી જશે.';

  @override
  String cpListFull(int max) {
    return 'મર્યાદા પૂરી: અહીં $max સુધી રાખી શકો.';
  }

  @override
  String get cpResume => 'સેવ કરેલો રિઝ્યુમ';

  @override
  String get cpResumeNone => 'હજી કોઈ રિઝ્યુમ સેવ નથી. અહીં એક સેવ કરો અને દરેક અરજીમાં વાપરો.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types ફાઇલ, $mb MB સુધી.';
  }

  @override
  String get cpUploadResume => 'રિઝ્યુમ અપલોડ કરો';

  @override
  String get cpResumeReplace => 'રિઝ્યુમ બદલો';

  @override
  String get cpResumeSaved => 'રિઝ્યુમ સેવ થયો';

  @override
  String get cpResumeDeleted => 'રિઝ્યુમ કાઢી નાખ્યો';

  @override
  String get cpResumeDeleteQ => 'સેવ કરેલો રિઝ્યુમ કાઢી નાખવો?';

  @override
  String get cpResumeDeleteBody => 'જે નિયોક્તાઓને તમે અરજી મોકલી છે, તેઓ મળેલી નકલ હજી ખોલી શકે છે.';

  @override
  String get cpFilesOpenFailed => 'તમારી ફાઇલો ખૂલી ન શકી. ફરી પ્રયાસ કરો.';

  @override
  String get cpSkills => 'કૌશલ્યો';

  @override
  String cpSkillsCount(int count, int max) {
    return '$maxમાંથી $count ઉમેર્યા';
  }

  @override
  String get cpAddSkill => 'કૌશલ્ય ઉમેરો';

  @override
  String get cpSkillSearch => 'કૌશલ્ય લખો, જેમ કે Excel અથવા ડ્રાઇવિંગ';

  @override
  String get cpSkillsFull => 'કૌશલ્યની મર્યાદા પૂરી';

  @override
  String cpRemoveSkill(String name) {
    return '$name કાઢો';
  }

  @override
  String get cpExperience => 'કામનો અનુભવ';

  @override
  String get cpFresher => 'હું ફ્રેશર છું';

  @override
  String get cpFresherHelp => 'હજી કામનો અનુભવ નથી. આ ચાલુ કરો, નિયોક્તાઓને ખબર પડશે.';

  @override
  String get cpAddExperience => 'કામનો અનુભવ ઉમેરો';

  @override
  String get cpEditExperience => 'કામનો અનુભવ બદલો';

  @override
  String get cpJobTitle => 'પદનું નામ';

  @override
  String get cpJobTitleHint => 'જેમ કે સેલ્સ એક્ઝિક્યુટિવ';

  @override
  String get cpValJobTitle => 'પદનું નામ';

  @override
  String get cpCompany => 'કંપની';

  @override
  String get cpValCompany => 'કંપનીનું નામ';

  @override
  String get cpStarted => 'શરૂઆત';

  @override
  String get cpLeft => 'છોડ્યું';

  @override
  String get cpMonth => 'મહિનો';

  @override
  String get cpYear => 'વર્ષ';

  @override
  String get cpWorkHereNow => 'હું હાલ અહીં જ કામ કરું છું';

  @override
  String get cpPresent => 'અત્યાર સુધી';

  @override
  String get cpWhatYouDid => 'ત્યાં તમે શું કામ કર્યું';

  @override
  String get cpWhatYouDidHint => 'તમારું કામ, સાધનો અને પરિણામો';

  @override
  String get cpValWhatYouDid => 'કામની વિગત';

  @override
  String get cpPickMonth => 'મહિનો પસંદ કરો.';

  @override
  String get cpStartFuture => 'શરૂઆત ભવિષ્યની ન હોઈ શકે.';

  @override
  String get cpEndMissing => 'છોડ્યાનો મહિનો પસંદ કરો, અથવા \"હું હાલ અહીં જ કામ કરું છું\" ચાલુ કરો.';

  @override
  String get cpEndBeforeStart => 'અંત શરૂઆત પહેલાં ન હોઈ શકે.';

  @override
  String get cpEndFuture => 'અંત ભવિષ્યનો ન હોઈ શકે.';

  @override
  String get cpEducation => 'શિક્ષણ';

  @override
  String get cpEducationNone => 'પહેલાં તમારું સૌથી ઊંચું શિક્ષણ ઉમેરો.';

  @override
  String get cpAddEducation => 'શિક્ષણ ઉમેરો';

  @override
  String get cpEditEducation => 'શિક્ષણ બદલો';

  @override
  String get cpLevel => 'સ્તર';

  @override
  String get cpPickLevel => 'તમારું સ્તર પસંદ કરો.';

  @override
  String get cpCourse => 'કોર્સ અથવા ડિગ્રી';

  @override
  String get cpCourseHint => 'જેમ કે B.Com અથવા ITI ઇલેક્ટ્રિશિયન';

  @override
  String get cpValCourse => 'કોર્સ અથવા ડિગ્રી';

  @override
  String get cpInstitution => 'શાળા અથવા કૉલેજ';

  @override
  String get cpValInstitution => 'શાળા અથવા કૉલેજનું નામ';

  @override
  String get cpEndYear => 'પૂર્ણ થયાનું વર્ષ';

  @override
  String get cpEndYearHelp => 'હજી ભણતા હો તો ખાલી રાખો.';

  @override
  String get cpYearBad => 'વર્ષ દાખલ કરો.';

  @override
  String get cpYearTooOld => '1950 પછીનું વર્ષ દાખલ કરો.';

  @override
  String get cpYearTooFar => 'આ વર્ષ બહુ આગળનું છે.';

  @override
  String get cpStudying => 'હજી ભણે છે';

  @override
  String get cpPreferences => 'તમને જોઈતી નોકરીઓ';

  @override
  String cpPreferencesIntro(int max) {
    return '$max સુધી ઉમેરો. કોઈને રોકવું હોય તો બંધ કરો.';
  }

  @override
  String get cpAddPreference => 'જોઈતી નોકરી ઉમેરો';

  @override
  String get cpEditPreference => 'જોઈતી નોકરી બદલો';

  @override
  String get cpWantedJob => 'કઈ નોકરી જોઈએ';

  @override
  String get cpWantedJobHint => 'જેમ કે ડિલિવરી ડ્રાઇવર';

  @override
  String get cpValWantedJob => 'જોઈતી નોકરી';

  @override
  String get cpAnyCity => 'કોઈ પણ શહેર';

  @override
  String get cpPreferenceActive => 'હાલ આ જ શોધું છું';

  @override
  String get cpPayNotice => 'પગાર અને જોડાવું';

  @override
  String get cpExpectedSalary => 'દર મહિને અપેક્ષિત પગાર';

  @override
  String get cpExpectedSalaryHelp => 'જણાવવું ન હોય તો ખાલી રાખો.';

  @override
  String get cpSalaryTooBig => 'આ રકમ બહુ મોટી છે.';

  @override
  String get cpNotice => 'નોટિસ પિરિયડ';

  @override
  String get cpVisibility => 'તમને કોણ શોધી શકે';

  @override
  String get cpVisibleSwitch => 'નિયોક્તાઓને મારી પ્રોફાઇલ બતાવો';

  @override
  String get cpVisibleHelp =>
      'ચાલુ હોય ત્યારે ઉમેદવાર શોધતા નિયોક્તાઓ તમારી કારકિર્દી પ્રોફાઇલ જોઈ શકે. તમારો ફોન નંબર અને ઇમેઇલ છુપાયેલા રહે. શરૂઆતમાં બંધ રહે છે.';

  @override
  String get cpUseSavedResume => 'મારો સેવ કરેલો રિઝ્યુમ વાપરો';

  @override
  String get cpUploadNewResume => 'નવો અપલોડ કરો';

  @override
  String get dashTitle => 'મારું ડેશબોર્ડ';

  @override
  String get dashLine => 'એક નજરે તમારી નોકરીની શોધ';

  @override
  String get dashApplications => 'અરજીઓ';

  @override
  String get dashInProgress => 'ચાલુ';

  @override
  String get dashInterviews => 'ઇન્ટરવ્યૂ';

  @override
  String get dashOffers => 'ઑફર';

  @override
  String get dashAlerts => 'નોકરી અલર્ટ';

  @override
  String get dashRecentApplications => 'તાજેતરની અરજીઓ';

  @override
  String get dashSeeAll => 'બધું જુઓ';

  @override
  String get dashNoSaved => 'કોઈ નોકરી પર બુકમાર્ક દબાવો, તે અહીં દેખાશે.';

  @override
  String get dashVisible => 'નિયોક્તાઓ તમારી પ્રોફાઇલ શોધી શકે છે';

  @override
  String get dashHidden => 'તમારી પ્રોફાઇલ નિયોક્તાઓથી છુપાયેલી છે';

  @override
  String get authOr => 'અથવા';

  @override
  String get authContinueGoogle => 'Google સાથે આગળ વધો';

  @override
  String get authContinueLinkedIn => 'LinkedIn સાથે આગળ વધો';

  @override
  String get authEmailLink => 'મને સાઇન-ઇન લિંક ઇમેઇલ કરો';

  @override
  String get authEmailLinkHint => 'અમે એક લિંક મોકલીએ છીએ જે તમને એક વાર સાઇન ઇન કરે છે. પાસવર્ડની જરૂર નથી.';

  @override
  String get authSendLink => 'લિંક મોકલો';

  @override
  String get authLinkSent => 'તમારો ઇમેઇલ જુઓ';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'જો $email વાપરતું એકાઉન્ટ હોય, તો સાઇન-ઇન લિંક આવી રહી છે. તે એક વાર, $minutes મિનિટ માટે ચાલે છે.';
  }

  @override
  String get authProviderFinishing => 'તમને સાઇન ઇન કરી રહ્યા છીએ…';

  @override
  String get authProviderFailed => 'સાઇન ઇન પૂરું ન થયું';

  @override
  String get authProviderStartAgain => 'સાઇન ઇન પર પાછા જાઓ';

  @override
  String get authProviderNoAccount => 'આ ઇમેઇલ વાપરતું કોઈ એકાઉન્ટ હજી નથી. પહેલા સાઇન-અપ પેજ પર એક બનાવો, પછી તેને લિંક કરો.';

  @override
  String get authMagicTitle => 'તમારી લિંકથી સાઇન ઇન કરો';

  @override
  String get authMagicText => 'આ ફોન પર સાઇન ઇન કરવા બટન દબાવો. લિંક એક જ વાર ચાલે છે.';

  @override
  String get authMagicButton => 'મને સાઇન ઇન કરો';

  @override
  String get sigTitle => 'પાસકી અને Google';

  @override
  String get sigIntro => 'પાસકી અને Google કે LinkedIn એકાઉન્ટ જે તમને સાઇન ઇન કરી શકે છે.';

  @override
  String get sigPasskeys => 'પાસકી';

  @override
  String get sigPasskeysNote => 'વેબસાઇટ પર પાસકી ઉમેરો. અહીં તમે તેનું નામ બદલી કે તેને કાઢી શકો છો.';

  @override
  String get sigNoPasskeys => 'હજી કોઈ પાસકી નથી.';

  @override
  String get sigSynced => 'તમારા ડિવાઇસ પર સિંક';

  @override
  String get sigOneDevice => 'એક ડિવાઇસ પર';

  @override
  String get sigNeverUsed => 'હજી વપરાઈ નથી';

  @override
  String get sigLinked => 'Google અને LinkedIn';

  @override
  String get sigNoLinked => 'કંઈ લિંક નથી. લિંક કરવા સાઇન ઇન વખતે Google કે LinkedIn બટન વાપરો.';

  @override
  String get sigRename => 'નામ બદલો';

  @override
  String get sigNewName => 'પાસકીનું નામ';

  @override
  String get sigRemove => 'કાઢો';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" કાઢવી છે?';
  }

  @override
  String get sigRemoveBody => 'તે પછી તમને સાઇન ઇન નહીં કરે.';

  @override
  String get blogLike => 'પસંદ';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count પસંદ', one: '$count પસંદ', zero: '$count પસંદ');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'પોસ્ટ સેવ કરો';

  @override
  String get blogUnsavePost => 'સેવમાંથી કાઢો';

  @override
  String get blogPostSaved => 'પોસ્ટ સેવ થઈ';

  @override
  String get blogPostUnsaved => 'સેવમાંથી કાઢી';

  @override
  String get blogFollow => 'ફોલો કરો';

  @override
  String get blogFollowing => 'ફોલો કરો છો';

  @override
  String get blogReportPost => 'પોસ્ટની ફરિયાદ કરો';

  @override
  String get blogReportComment => 'ટિપ્પણીની ફરિયાદ કરો';

  @override
  String get blogReportAnonymous => 'ફરિયાદ કોણે કરી તે લેખકને કહેવાતું નથી.';

  @override
  String get blogReportThanks => 'આભાર. અમારી ટીમ તેને તપાસશે.';

  @override
  String get blogComments => 'ટિપ્પણીઓ';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ટિપ્પણીઓ', one: '$count ટિપ્પણી', zero: '$count ટિપ્પણીઓ');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'ટિપ્પણી લખો';

  @override
  String get blogReplyHint => 'જવાબ લખો';

  @override
  String get blogPostComment => 'ટિપ્પણી મોકલો';

  @override
  String get blogReply => 'જવાબ આપો';

  @override
  String get blogCommentHeld => 'તમારી ટિપ્પણી તપાસ માટે રાહ જુએ છે. ત્યાં સુધી ફક્ત તમે જ તેને જોઈ શકો છો.';

  @override
  String get blogCommentHeldTag => 'તપાસ બાકી';

  @override
  String get blogCommentsEmpty => 'હજી કોઈ ટિપ્પણી નથી. પહેલી ટિપ્પણી તમે લખો.';

  @override
  String get blogSignInToComment => 'પસંદ, સેવ અને ટિપ્પણી માટે લૉગ ઇન કરો.';

  @override
  String blogCommentTooShort(int n) {
    return 'ઓછામાં ઓછા $n અક્ષર લખો.';
  }

  @override
  String get blogDeleteCommentQ => 'આ ટિપ્પણી કાઢી નાખવી છે?';

  @override
  String get blogDeleteCommentBody => 'તે બધા માટે દૂર થશે.';

  @override
  String get blogCommentDeleted => 'ટિપ્પણી કાઢી નાખી';

  @override
  String get blogMoreComments => 'વધુ ટિપ્પણીઓ જુઓ';

  @override
  String get blogMyPosts => 'મારી બ્લોગ પોસ્ટ';

  @override
  String get blogSavedPosts => 'સેવ કરેલી પોસ્ટ';

  @override
  String get blogMyPostsIntro => 'તમારી પોસ્ટ અને દરેકની તપાસ ક્યાં પહોંચી. લખવાનું અને બદલવાનું વેબસાઇટ પર થાય છે.';

  @override
  String get blogWriteOnWeb => 'વેબસાઇટ પર લખો';

  @override
  String get blogMyPostsEmpty => 'તમે હજી કોઈ પોસ્ટ લખી નથી';

  @override
  String get blogMyPostsEmptyBody => 'નોકરી અને કામ વિશે તમે જે જાણો છો તે શેર કરો. દરેક પોસ્ટ લાઇવ થાય તે પહેલાં તપાસાય છે.';

  @override
  String get blogSavedEmpty => 'હજી કોઈ સેવ કરેલી પોસ્ટ નથી';

  @override
  String get blogSavedEmptyBody => 'પછી વાંચવા માટે પોસ્ટ પર બુકમાર્ક દબાવો.';

  @override
  String get blogEditPending => 'તમારો નવો ફેરફાર તપાસ માટે રાહ જુએ છે. ત્યાં સુધી વાચકોને જૂનું લખાણ દેખાશે.';

  @override
  String blogEditRejected(String reason) {
    return 'તમારો છેલ્લો ફેરફાર મંજૂર થયો નથી: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'મંજૂર થઈ નથી: $reason';
  }

  @override
  String get blogNewsletter => 'અઠવાડિક બ્લોગ ઇમેઇલ';

  @override
  String blogNewsletterBody(String email) {
    return 'અઠવાડિયામાં એક વાર, શ્રેષ્ઠ નવી પોસ્ટ $email પર.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'તે મેળવવા ઇમેઇલ સરનામું ઉમેરો અને ચકાસો.';

  @override
  String get blogNewsletterOn => 'તમને અઠવાડિક બ્લોગ ઇમેઇલ મળશે.';

  @override
  String get blogNewsletterOff => 'અઠવાડિક બ્લોગ ઇમેઇલ બંધ કર્યો.';

  @override
  String get matchForYou => 'તમારા માટે નોકરીઓ';

  @override
  String get matchForYouLine => 'તમારી આવડત, જોઈતી નોકરી અને તાજેતરમાં જોયેલી નોકરીઓ પરથી પસંદ કરેલી.';

  @override
  String get matchThin => 'તમારી આવડત અને જોઈતી નોકરી ભરો, અમે તમારા માટે નોકરીઓ પસંદ કરીશું.';

  @override
  String get matchThinAction => 'પ્રોફાઇલ ભરો';

  @override
  String get matchNone => 'હમણાં કોઈ નોકરી તમારી પ્રોફાઇલ સાથે મેળ ખાતી નથી. રોજ નવી નોકરીઓ આવે છે.';

  @override
  String get matchHide => 'રસ નથી';

  @override
  String get matchHidden => 'છુપાવ્યું. આ ફરી નહીં દેખાય.';

  @override
  String matchScore(int score) {
    return '$score% મેળ';
  }

  @override
  String matchWhySkills(int count) {
    return 'મેળ ખાતી આવડત: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\" સાથે મેળ';
  }

  @override
  String matchWhyCity(String name) {
    return '$nameમાં';
  }

  @override
  String get matchWhyRemote => 'ઘરેથી કામ';

  @override
  String get matchWhySalary => 'તમે માંગેલો પગાર';

  @override
  String matchWhyType(String name) {
    return '$name, જેમ તમે ઇચ્છો';
  }

  @override
  String get matchWhyExperience => 'તમારા અનુભવને લાયક';

  @override
  String get matchWhyBehaviour => 'તમે જોયેલી નોકરીઓ જેવી';

  @override
  String get matchInvites => 'અરજીના આમંત્રણો';

  @override
  String get matchInvitesLine => 'જે કંપનીઓએ તમારી પ્રોફાઇલ જોઈ અને ઇચ્છે છે કે તમે અરજી કરો.';

  @override
  String get matchNoInvites => 'હજુ કોઈ આમંત્રણ નથી';

  @override
  String get matchNoInvitesBody => '\"નોકરીદાતાઓ મારી પ્રોફાઇલ જોઈ શકે\" ચાલુ કરો અને આવડત અપડેટ રાખો.';

  @override
  String get matchAccept => 'સ્વીકારો';

  @override
  String get matchDecline => 'ના પાડો';

  @override
  String get matchStatusPending => 'તમારા જવાબની રાહ';

  @override
  String get matchStatusAccepted => 'સ્વીકાર્યું';

  @override
  String get matchStatusDeclined => 'ના પાડી';

  @override
  String matchProfileViews(int count, int days) {
    return 'છેલ્લા $days દિવસમાં તમારી પ્રોફાઇલ ખોલનારી કંપનીઓ: $count';
  }

  @override
  String get matchPicked => 'તમારા માટે પસંદ કરેલું';

  @override
  String get matchPopular => 'તમારી નજીક લોકપ્રિય';

  @override
  String updateForceTitle(String siteName) {
    return 'આગળ વધવા $siteName અપડેટ કરો';
  }

  @override
  String get updateSoftTitle => 'નવું વર્ઝન તૈયાર છે';

  @override
  String get updateMessage => 'સુધારા અને નવા ફીચર સાથે નવું વર્ઝન તૈયાર છે.';

  @override
  String get updateForceNote => 'આ વર્ઝન હવે ચાલતું નથી. એક મિનિટ લાગશે.';

  @override
  String get updateNow => 'હમણાં અપડેટ કરો';

  @override
  String get updateLater => 'પછી';

  @override
  String get updateStoreFailed => 'એપ સ્ટોર ખોલી ન શકાયું. ત્યાંથી એપ અપડેટ કરો.';

  @override
  String get accEarnToolUse => 'લૉગ ઇન હોય ત્યારે કોઈ પણ મફત ટૂલ વાપરો. દરેક ટૂલ દિવસમાં એક વાર કોઇન આપે છે.';

  @override
  String get accEarnShareVisit => 'તમે શેર કરેલી લિંક કોઈ ખોલે ત્યારે કોઇન મળે છે. તમારી પોતાની મુલાકાત ગણાતી નથી.';

  @override
  String get accEarnProfile => 'પ્રોફાઇલનો દરેક ભાગ ભરો. એક વાર કોઇન મળે છે.';

  @override
  String get accEarnFirstPost => 'તમારી પહેલી જાહેરાત કે નોકરી મૂકો. એક વાર કોઇન મળે છે.';

  @override
  String get accUseTools => 'ટૂલ જુઓ';

  @override
  String get accEditProfile => 'પ્રોફાઇલ એડિટ કરો';

  @override
  String get accPostNow => 'હમણાં પોસ્ટ કરો';

  @override
  String accUsedWeek(int used, int cap) {
    return 'આ અઠવાડિયે $cap માંથી $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'નવા એકાઉન્ટ $date થી કોઇન કમાવાનું શરૂ કરે છે. આથી નકલી એકાઉન્ટ દૂર રહે છે.';
  }

  @override
  String get accFrozenSpend => 'કોઇન ખર્ચવાનું પણ અટકાવેલું છે.';

  @override
  String accRefundedAgo(String ago) {
    return 'ન વપરાયેલા દિવસોના કોઇન પાછા · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'ટીમે પાછા લીધા · $ago';
  }

  @override
  String get accRefundNote => 'અનલૉક પૂરું થાય તે પહેલાં પોસ્ટ હટે તો ન વપરાયેલા કોઇન પાછા આવે છે.';

  @override
  String get shopPerkBoost => 'બૂસ્ટ કરેલું';

  @override
  String get shopPerkBump => 'ઉપર લાવેલું';

  @override
  String get shopPerkHighlight => 'હાઇલાઇટ કરેલું';

  @override
  String get shopPerkJob => 'ફીચર્ડ નોકરી';

  @override
  String get shopPerkLocalJob => 'ફીચર્ડ સ્થાનિક નોકરી';

  @override
  String get shopPerkExtraPost => 'એક વધારાની મફત પોસ્ટ';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date સુધી';
  }

  @override
  String get shopPickPost => 'કઈ પોસ્ટ?';

  @override
  String get shopNoPosts => 'આ લગાવવા માટે હજી કંઈ નથી';

  @override
  String get shopNoPostsBody => 'પહેલા પોસ્ટ કરો, પછી અહીં પાછા આવો.';

  @override
  String get shopPickSection => 'કયા વિભાગમાં એક વધુ મફત પોસ્ટ જોઈએ છે?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowed માંથી $left મફત બાકી',
      one: '$allowed માંથી $left મફત બાકી',
      zero: 'બધી $allowed મફત પોસ્ટ વપરાઈ ગઈ',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'બાકી મફત પોસ્ટ';

  @override
  String shopDoneUntil(String date) {
    return 'થઈ ગયું. તે $date સુધી ચાલશે.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'માટે: $title';
  }

  @override
  String perfHead(int days) {
    return 'છેલ્લા $days દિવસના તમારા આંકડા';
  }

  @override
  String get perfLive => 'લાઇવ';

  @override
  String get perfViews => 'વ્યૂ';

  @override
  String get perfChats => 'ચેટ';

  @override
  String get perfAnswered => 'જવાબ આપ્યા';

  @override
  String get perfReplyTime => 'જવાબનો સામાન્ય સમય';

  @override
  String get perfNumbers => 'નંબર જોયા';

  @override
  String get perfOffers => 'ઓફર';

  @override
  String get perfSold => 'અહીં વેચાયું';

  @override
  String get perfCalls => 'કૉલ અને WhatsApp';

  @override
  String get perfInterested => 'રસ બતાવ્યો';

  @override
  String get perfFilled => 'ભરાઈ ગઈ';

  @override
  String get perfMin => 'મિનિટ';

  @override
  String get perfHours => 'કલાક';

  @override
  String get perfTip => 'એક કલાકમાં જવાબ આપવાથી વધુ લોકો વાત કરે છે.';

  @override
  String get gamesShare => 'શેર કરો';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site પર મારી સાથે $game રમો: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'તમારી પ્રોપર્ટી વિશે જણાવો';

  @override
  String get adsTitleHintProperty => 'પ્રકાર, સાઇઝ અને વિસ્તાર, જેમ કે બાનેરમાં 2 BHK ફ્લેટ';

  @override
  String get adsDescriptionHintProperty => 'સાઇઝ, માળ, દિશા, પાર્કિંગ, પાણી અને નજીકમાં શું છે';

  @override
  String get adsStepDetailsHeadService => 'તમારી સેવા વિશે જણાવો';

  @override
  String get adsTitleHintService => 'સેવા અને તમે કયા વિસ્તારોમાં કામ કરો છો';

  @override
  String get adsDescriptionHintService => 'તમે શું કરો છો, અનુભવ, સમય અને ચાર્જ';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date કે પછીની હોવી જોઈએ.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date કે પહેલાંની હોવી જોઈએ.';
  }

  @override
  String get adsShare => 'શેર કરો';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site પર $title: $link';
  }

  @override
  String get adsCopyLink => 'લિંક કૉપી કરો';

  @override
  String get adsFilters => 'ફિલ્ટર';

  @override
  String adsFiltersOn(int count) {
    return 'ફિલ્ટર ($count)';
  }

  @override
  String get adsFilterCategory => 'કેટેગરી';

  @override
  String adsFilterAllIn(String vertical) {
    return 'બધા $vertical';
  }

  @override
  String get adsFilterPrice => 'કિંમત';

  @override
  String get adsFilterMin => 'ઓછામાં ઓછું';

  @override
  String get adsFilterMax => 'વધુમાં વધુ';

  @override
  String get adsFilterPostedBy => 'કોણે મૂકી';

  @override
  String get adsFilterPosted => 'ક્યારે મૂકી';

  @override
  String get adsFilterAnyTime => 'ક્યારેય પણ';

  @override
  String get adsFilterClear => 'બધું હટાવો';

  @override
  String get adsFilterShow => 'પરિણામ જુઓ';

  @override
  String get adsFilterRangeBad => 'ઓછામાં ઓછું, વધુમાં વધુથી મોટું ન હોઈ શકે.';

  @override
  String get adsFilterPickSection => 'વિગતોથી ફિલ્ટર કરવા ઉપર એક વિભાગ પસંદ કરો.';

  @override
  String adsMoreNear(String city) {
    return '$city નજીક વધુ જાહેરાતો';
  }

  @override
  String get adsMoreNearBody => 'પહેલાં નજીકનાં શહેરો, પછી આખું ભારત.';

  @override
  String get adsTakePhoto => 'ફોટો પાડો';

  @override
  String adsSearchField(String field) {
    return '$field શોધો';
  }

  @override
  String get adsPickerNoMatch => 'કંઈ મળ્યું નહીં. બીજી જોડણી અજમાવો.';

  @override
  String get adsSellFaster => 'ઝડપથી વેચો';

  @override
  String get adsSellFasterBody => 'કૉઇનથી આ જાહેરાત ફીચર કરો: થોડા દિવસ તે બીજી જાહેરાતો ઉપર દેખાશે.';

  @override
  String get adsBoostWithCoins => 'કૉઇનથી બૂસ્ટ કરો';

  @override
  String get adsYourAd => 'તમારી જાહેરાત';

  @override
  String get adsPostJobsSub => 'નોકરીદાતાઓ માટે: સ્ટાફ રાખો';

  @override
  String get adsPostLocalSub => 'રોજનું, પાર્ટ-ટાઇમ કે ઘરનું કામ';

  @override
  String get adsNeedEmployer => 'નોકરી પોસ્ટ કરવા નિયોક્તા એકાઉન્ટ જોઈએ';

  @override
  String get adsNeedEmployerBody =>
      'તમારું એકાઉન્ટ નિયોક્તા એકાઉન્ટ નથી. નોકરીઓ પોસ્ટ કરવા અને અરજદારો જોવા નિયોક્તા એકાઉન્ટથી સાઇન અપ કરો. ડ્રાઇવર કે હેલ્પર જેવા લોકલ કામ માટે લોકલ નોકરી પોસ્ટ કરો.';

  @override
  String get adsEmployerOnWeb => 'કારકિર્દી નોકરીઓ વેબસાઇટ પર પોસ્ટ થાય છે, ત્યાં જ અરજદારો પણ દેખાય છે.';

  @override
  String get adsOpenWebsite => 'વેબસાઇટ ખોલો';
}
