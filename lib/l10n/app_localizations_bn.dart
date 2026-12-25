// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get commonBack => 'ফিরে যান';

  @override
  String get commonCancel => 'বাতিল';

  @override
  String get commonTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get commonLoading => 'লোড হচ্ছে';

  @override
  String get commonLogIn => 'লগ ইন';

  @override
  String get commonCreateAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get commonSave => 'সংরক্ষণ';

  @override
  String get commonDelete => 'মুছুন';

  @override
  String get commonClose => 'বন্ধ করুন';

  @override
  String get commonGoHome => 'হোমে যান';

  @override
  String get commonShowAll => 'সব দেখান';

  @override
  String get commonVerified => 'যাচাইকৃত';

  @override
  String get commonVerify => 'যাচাই করুন';

  @override
  String get commonSomethingWrong => 'আমাদের দিকে কিছু সমস্যা হয়েছে';

  @override
  String get commonNotFound => 'পাওয়া যায়নি';

  @override
  String get commonOffline => 'আপনি অফলাইনে আছেন';

  @override
  String get commonCouldNotLoad => 'এটি লোড করা যায়নি';

  @override
  String get commonLoadMoreFailed => 'আরও লোড করা যায়নি। আবার চেষ্টা করুন';

  @override
  String get commonPageNotFound => 'পেজটি পাওয়া যায়নি';

  @override
  String get commonPageNotFoundBody => 'লিংকটি পুরোনো বা ভুল টাইপ করা হতে পারে।';

  @override
  String get commonMaintenance => 'আমরা কয়েক মিনিটের মধ্যে ফিরে আসছি।';

  @override
  String get apiUploadFailed => 'আপলোড হয়নি। আবার চেষ্টা করুন।';

  @override
  String get apiFileLoadFailed => 'ফাইলটি লোড করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get apiTimeout => 'সার্ভার অনেক সময় নিয়েছে। আবার চেষ্টা করুন।';

  @override
  String get apiNoConnection => 'সার্ভারে পৌঁছানো যায়নি। আপনার কানেকশন দেখুন।';

  @override
  String get fmtJustNow => 'এইমাত্র';

  @override
  String fmtMinAgo(int n) {
    return '$n মিনিট আগে';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n ঘণ্টা আগে';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n দিন আগে';
  }

  @override
  String get fmtMonths => 'জানু,ফেব্রু,মার্চ,এপ্রি,মে,জুন,জুলা,আগ,সেপ্টে,অক্টো,নভে,ডিসে';

  @override
  String get fmtFresher => 'ফ্রেশার';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ বছর';
  }

  @override
  String fmtYears(int n) {
    return '$n বছর';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max বছর';
  }

  @override
  String valEnter(String label) {
    return '$label লিখুন।';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label-এ কমপক্ষে $minটি অক্ষর দরকার।';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label সর্বোচ্চ $maxটি অক্ষর হতে পারে।';
  }

  @override
  String get valYourName => 'আপনার নাম';

  @override
  String get valEmailEmpty => 'আপনার ইমেল লিখুন।';

  @override
  String get valEmailLong => 'এই ইমেলটি খুব লম্বা।';

  @override
  String get valEmailBad => 'সঠিক ইমেল লিখুন, যেমন name@example.com।';

  @override
  String get valPhoneEmpty => 'আপনার মোবাইল নম্বর লিখুন।';

  @override
  String valPhoneBad(String example) {
    return 'সঠিক মোবাইল নম্বর লিখুন, যেমন $example।';
  }

  @override
  String get valPasswordEmpty => 'একটি পাসওয়ার্ড লিখুন।';

  @override
  String valPasswordMin(int n) {
    return 'কমপক্ষে $nটি অক্ষর ব্যবহার করুন।';
  }

  @override
  String valPasswordMax(int n) {
    return 'সর্বোচ্চ $nটি অক্ষর ব্যবহার করুন।';
  }

  @override
  String get valPasswordRepeat => 'একই অক্ষর বারবার নয়, বিভিন্ন অক্ষর মিলিয়ে ব্যবহার করুন।';

  @override
  String get valLoginPasswordEmpty => 'আপনার পাসওয়ার্ড লিখুন।';

  @override
  String get valLoginWrong => 'ইমেল, মোবাইল নম্বর বা পাসওয়ার্ড ভুল।';

  @override
  String get valIdentifierEmpty => 'আপনার ইমেল বা মোবাইল নম্বর লিখুন।';

  @override
  String get valIdentifierLong => 'আপনার ইমেল বা মোবাইল নম্বর সর্বোচ্চ 254টি অক্ষর হতে পারে।';

  @override
  String get valOtpEmpty => 'কোডটি লিখুন।';

  @override
  String valOtpBad(int n) {
    return '$n সংখ্যার কোডটি লিখুন।';
  }

  @override
  String attrAsText(String label) {
    return '$label লেখা হিসেবে দিন।';
  }

  @override
  String attrAsNumber(String label) {
    return '$label সংখ্যায় দিন।';
  }

  @override
  String attrAsYear(String label, int year) {
    return '$label বছর হিসেবে দিন, যেমন $year।';
  }

  @override
  String attrAsRange(String label) {
    return '$label থেকে ও পর্যন্ত হিসেবে দিন।';
  }

  @override
  String attrAsNumbers(String label) {
    return '$label সংখ্যায় দিন।';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return '$label-এ \"থেকে\" \"পর্যন্ত\"-এর চেয়ে বেশি হতে পারে না।';
  }

  @override
  String attrPickOne(String label) {
    return '$label-এর জন্য একটি অপশন বেছে নিন।';
  }

  @override
  String attrPickListed(String label) {
    return '$label-এর জন্য শুধু তালিকার অপশন বেছে নিন।';
  }

  @override
  String attrYesNo(String label) {
    return '$label-এর জন্য হ্যাঁ বা না বেছে নিন।';
  }

  @override
  String attrAsDate(String label) {
    return '$label তারিখ হিসেবে দিন।';
  }

  @override
  String attrPick(String label) {
    return '$label বেছে নিন।';
  }

  @override
  String get navHome => 'হোম';

  @override
  String get navJobs => 'চাকরি';

  @override
  String get navPost => 'পোস্ট';

  @override
  String get navChats => 'চ্যাট';

  @override
  String get navAccount => 'অ্যাকাউন্ট';

  @override
  String navUnreadTooltip(String label, int count) {
    return '$label, $countটি না-পড়া';
  }

  @override
  String get accountNotSignedIn => 'আপনি সাইন ইন করেননি';

  @override
  String get accountSignInPitch => 'আবেদন, বিজ্ঞাপন সেভ ও চ্যাট করতে সাইন ইন করুন।';

  @override
  String get accountMyApplications => 'আমার আবেদন';

  @override
  String get accountSavedJobs => 'সেভ করা চাকরি';

  @override
  String get accountSavedAds => 'সেভ করা বিজ্ঞাপন';

  @override
  String get accountMyAds => 'আমার বিজ্ঞাপন';

  @override
  String get accountMyLocalJobs => 'আমার লোকাল কাজ';

  @override
  String get accountHelp => 'সাহায্য ও সাপোর্ট';

  @override
  String get accountSafety => 'নিরাপত্তা টিপস';

  @override
  String get accountDisclaimer => 'দায়মুক্তি ও সূত্র';

  @override
  String get accountPrivacyPolicy => 'প্রাইভেসি পলিসি';

  @override
  String get accountTerms => 'শর্তাবলী';

  @override
  String get accountProfile => 'প্রোফাইল';

  @override
  String get accountRewards => 'কয়েন ও রিওয়ার্ড';

  @override
  String get accountContact => 'ফোন ও ইমেল';

  @override
  String get accountPassword => 'পাসওয়ার্ড';

  @override
  String get accountSessions => 'আপনি কোথায় লগ ইন আছেন';

  @override
  String get accountNotifications => 'নোটিফিকেশন';

  @override
  String get accountPrivacy => 'প্রাইভেসি';

  @override
  String get accountDelete => 'অ্যাকাউন্ট মুছুন';

  @override
  String get accountSignOut => 'সাইন আউট';

  @override
  String get accountSignOutQ => 'সাইন আউট করবেন?';

  @override
  String get accountSignOutBody => 'আপনি যেকোনো সময় আবার সাইন ইন করতে পারবেন।';

  @override
  String get accountSignedOut => 'সাইন আউট হয়েছে';

  @override
  String get accountAppearance => 'থিম';

  @override
  String get accountThemeAuto => 'অটো';

  @override
  String get accountThemeLight => 'লাইট';

  @override
  String get accountThemeDark => 'ডার্ক';

  @override
  String get accountLanguage => 'ভাষা';

  @override
  String get accountLanguageSystem => 'অটো';

  @override
  String accountUnreadTooltip(int count) {
    return 'অ্যাকাউন্ট, $countটি না-পড়া নোটিফিকেশন';
  }

  @override
  String get pushTitle => 'এই ডিভাইসে নোটিফিকেশন';

  @override
  String get pushOffBody => 'নতুন মেসেজ, আবেদন আর অ্যালার্টের খবর এখানেই পান, অ্যাপ বন্ধ থাকলেও।';

  @override
  String get pushOnBody => 'চালু আছে। নিচে অ্যাপে টিক দেওয়া প্রতিটি বিষয়ের খবর এই ডিভাইসে দেখা যাবে।';

  @override
  String get pushTurnOn => 'চালু করুন';

  @override
  String get pushTurnOff => 'বন্ধ করুন';

  @override
  String get pushBlocked => 'এই ফোনে QuikJob-এর নোটিফিকেশন বন্ধ আছে। ফোনের সেটিংসে অনুমতি দিন।';

  @override
  String get pushOpenSettings => 'ফোনের সেটিংস খুলুন';

  @override
  String get pushFailed => 'এটি বদলানো যায়নি। ইন্টারনেট দেখে আবার চেষ্টা করুন।';

  @override
  String get notifTitle => 'নোটিফিকেশন';

  @override
  String get notifLoginTitle => 'নোটিফিকেশন দেখতে লগ ইন করুন';

  @override
  String get notifEmptyBody => 'আপনার বিজ্ঞাপন, লোকাল কাজ, আবেদন, অফার ও কয়েনের আপডেট এখানে দেখা যাবে।';

  @override
  String get notifNothingUnread => 'না-পড়া কিছু নেই';

  @override
  String get notifReadEverything => 'আপনি সব পড়ে ফেলেছেন।';

  @override
  String get notifEmptyTitle => 'এখনো কোনো নোটিফিকেশন নেই';

  @override
  String get notifMarkAllRead => 'সব পড়া হিসেবে চিহ্নিত করুন';

  @override
  String get notifSettings => 'নোটিফিকেশন সেটিংস';

  @override
  String notifUnreadCount(int count) {
    return '$countটি না-পড়া';
  }

  @override
  String get notifAll => 'সব';

  @override
  String get notifUnread => 'না-পড়া';

  @override
  String get notifToday => 'আজ';

  @override
  String get notifEarlier => 'আগের';

  @override
  String attrAtLeast(String label, String value) {
    return '$label কমপক্ষে $value হতে হবে।';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label সর্বোচ্চ $value হতে পারে।';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName আপডেট হচ্ছে';
  }

  @override
  String get adsBuySellRent => 'কিনুন, বেচুন ও ভাড়া দিন';

  @override
  String get adsSearchHint => 'গাড়ি, ফোন, ফ্ল্যাট খুঁজুন…';

  @override
  String get adsClearSearch => 'সার্চ মুছুন';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি বিজ্ঞাপন', one: '$countটি বিজ্ঞাপন', zero: '$countটি বিজ্ঞাপন');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'কোনো বিজ্ঞাপন মেলেনি';

  @override
  String get adsNoMatchBody => 'অন্য কিছু খুঁজুন বা কম ফিল্টার ব্যবহার করুন।';

  @override
  String get adsSold => 'বিক্রি হয়ে গেছে';

  @override
  String adsPostedViews(String ago, int views) {
    return '$ago পোস্ট করা · $views বার দেখা';
  }

  @override
  String get adsKeyDetails => 'মূল তথ্য';

  @override
  String get adsDescription => 'বিবরণ';

  @override
  String get adsSeller => 'বিক্রেতা';

  @override
  String get adsSafetyTip =>
      'নিরাপদ থাকুন: প্রকাশ্য জায়গায় দেখা করুন এবং টাকা দেওয়ার আগে জিনিসটি দেখে নিন। যার সঙ্গে দেখা হয়নি তাকে কখনো অনলাইনে টোকেন টাকা দেবেন না।';

  @override
  String get adsSimilar => 'একই রকম বিজ্ঞাপন';

  @override
  String adsPhotoOf(int n, int total) {
    return 'ছবি $n / $total';
  }

  @override
  String adsMemberSince(String date) {
    return '$date থেকে সদস্য';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লাইভ বিজ্ঞাপন',
      one: '$countটি লাইভ বিজ্ঞাপন',
      zero: '$countটি লাইভ বিজ্ঞাপন',
    );
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'ফোন যাচাই করা';

  @override
  String get adsSavedMsg => 'সংরক্ষিত';

  @override
  String get adsNoNumber => 'এই বিক্রেতা নম্বর শেয়ার করেননি। তার সঙ্গে চ্যাট করুন।';

  @override
  String adsCallNumber(String phone) {
    return '$phone-এ কল করুন';
  }

  @override
  String get adsRemoveFromSaved => 'সেভ থেকে সরান';

  @override
  String get adsCall => 'কল';

  @override
  String get adsChat => 'চ্যাট';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি বিজ্ঞাপন', one: '$countটি বিজ্ঞাপন', zero: '$countটি বিজ্ঞাপন');
    return '$_temp0 · ম্যানেজ, রিনিউ ও বিক্রি চিহ্নিত করুন';
  }

  @override
  String get adsMyAdsIntro => 'আপনার বিজ্ঞাপন পোস্ট, ম্যানেজ ও রিনিউ করুন';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" শীঘ্রই মেয়াদ শেষ হবে';
  }

  @override
  String get adsRenewToKeep => 'তালিকায় রাখতে বিনামূল্যে রিনিউ করুন।';

  @override
  String get adsPostAnAd => 'বিজ্ঞাপন দিন';

  @override
  String get adsNothingHere => 'এখানে কিছু নেই';

  @override
  String get adsNoneYet => 'আপনি এখনো কোনো বিজ্ঞাপন দেননি';

  @override
  String get adsSoldEmpty => 'যে বিজ্ঞাপনগুলো বিক্রি হয়েছে বলে চিহ্নিত করবেন, সেগুলো এখানে দেখা যাবে।';

  @override
  String get adsStatusEmpty => 'এই স্ট্যাটাসে কোনো বিজ্ঞাপন নেই। অন্য ট্যাব বেছে নিন।';

  @override
  String get adsNoneYetBody => 'একটি বিজ্ঞাপন দিন: এটি বিনামূল্যে এবং এক মিনিট লাগে।';

  @override
  String get adsShowAll => 'সব বিজ্ঞাপন দেখুন';

  @override
  String get adsActPublish => 'প্রকাশ করুন';

  @override
  String get adsActPublishDone => 'পাঠানো হয়েছে। দ্রুত যাচাইয়ের পর এটি লাইভ হবে।';

  @override
  String get adsActRenew => 'বিনামূল্যে রিনিউ';

  @override
  String get adsActRenewDone => 'রিনিউ হয়েছে।';

  @override
  String get adsActSold => 'বিক্রি হয়েছে চিহ্নিত করুন';

  @override
  String get adsActSoldDone => 'বিক্রি হয়েছে বলে চিহ্নিত।';

  @override
  String get adsActRented => 'ভাড়া হয়েছে চিহ্নিত করুন';

  @override
  String get adsActRentedDone => 'ভাড়া হয়েছে বলে চিহ্নিত।';

  @override
  String get adsActPause => 'আপাতত লুকান';

  @override
  String get adsActPauseDone => 'লুকানো হয়েছে। শুধু আপনি দেখতে পাবেন।';

  @override
  String get adsActResume => 'আবার দেখান';

  @override
  String get adsActResumeDone => 'আবার দেখা যাচ্ছে।';

  @override
  String get adsActDeleteDone => 'মুছে ফেলা হয়েছে।';

  @override
  String get adsDeleteQ => 'এই বিজ্ঞাপনটি মুছবেন?';

  @override
  String get adsDeleteBody =>
      'এটি সঙ্গে সঙ্গে ক্রেতাদের কাছ থেকে সরে যাবে এবং ফেরত আনা যাবে না। মুছে ফেলা বিজ্ঞাপনও আপনার ফ্রি বিজ্ঞাপনের মধ্যে গোনা হবে।';

  @override
  String get adsKeepIt => 'রেখে দিন';

  @override
  String get adsDeleteAd => 'বিজ্ঞাপন মুছুন';

  @override
  String get adsMarkSoldQ => 'বিক্রি হয়েছে চিহ্নিত করবেন?';

  @override
  String get adsMarkRentedQ => 'ভাড়া হয়েছে চিহ্নিত করবেন?';

  @override
  String get adsSoldWhere => 'কোথায় বিক্রি হলো? এতে পরের বার আমরা আপনাকে আরও ভালো ক্রেতা দেখাতে পারব।';

  @override
  String adsEditToFix(String problems) {
    return '$problems ঠিক করতে বিজ্ঞাপনটি এডিট করুন।';
  }

  @override
  String get adsNoCity => 'এখনো কোনো শহর নেই';

  @override
  String adsPostedAgo(String ago) {
    return '$ago পোস্ট করা';
  }

  @override
  String adsCreatedAgo(String ago) {
    return '$ago তৈরি';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count বার দেখা', one: '$count বার দেখা', zero: '$count বার দেখা');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি চ্যাট', one: '$countটি চ্যাট', zero: '$countটি চ্যাট');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count বার সেভ', one: '$count বার সেভ', zero: '$count বার সেভ');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'আজ মেয়াদ শেষ';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিনে মেয়াদ শেষ',
      one: '$count দিনে মেয়াদ শেষ',
      zero: 'আজ মেয়াদ শেষ',
    );
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'আর $count দিন লাইভ', one: 'আর $count দিন লাইভ', zero: 'আজই শেষ দিন');
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'আমাদের টিম সরিয়ে দিয়েছে।';

  @override
  String get adsFixAndPublish => 'ঠিক করে আবার পাবলিশ করুন।';

  @override
  String get adsPendingNote => 'আমাদের টিম নতুন বিজ্ঞাপন দ্রুত দেখে নেয়। লাইভ হলে আমরা আপনাকে জানাব।';

  @override
  String get adsEdit => 'সম্পাদনা করুন';

  @override
  String get adsPickCategory => 'একটি ক্যাটাগরি বেছে নিন।';

  @override
  String get adsLabelTitle => 'বিজ্ঞাপনের শিরোনাম';

  @override
  String get adsLabelDescription => 'বিবরণ';

  @override
  String get adsPhotosUploading => 'ছবিগুলো আপলোড শেষ হওয়া পর্যন্ত অপেক্ষা করুন।';

  @override
  String get adsPhotosFailed => 'যে ছবিগুলো আপলোড হয়নি সেগুলো সরান, বা আবার যোগ করুন।';

  @override
  String adsPhotosMax(int max) {
    return 'সর্বোচ্চ $maxটি ছবি যোগ করুন।';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'কমপক্ষে $countটি ছবি যোগ করুন।',
      one: 'কমপক্ষে $countটি ছবি যোগ করুন।',
      zero: 'কোনো ছবি বাধ্যতামূলক নয়।',
    );
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'দাম লিখুন।';

  @override
  String get adsPickCity => 'তালিকা থেকে একটি শহর বেছে নিন।';

  @override
  String get adsStepCategory => 'বিভাগ';

  @override
  String get adsStepCategoryHead => 'আপনি কী পোস্ট করছেন?';

  @override
  String get adsStepDetails => 'বিবরণ';

  @override
  String get adsStepDetailsHead => 'আপনি কী বিক্রি করছেন তা লিখুন';

  @override
  String get adsStepPhotos => 'ছবি';

  @override
  String get adsAddPhotos => 'ছবি যোগ করুন';

  @override
  String get adsStepPrice => 'দাম ও জায়গা';

  @override
  String get adsStepPriceHead => 'দাম ও জায়গা ঠিক করুন';

  @override
  String get adsStepReview => 'রিভিউ';

  @override
  String get adsStepReviewHead => 'আপনার বিজ্ঞাপন দেখে নিন';

  @override
  String get adsPostFree => 'বিনামূল্যে বিজ্ঞাপন দিন';

  @override
  String get adsEditYourAd => 'আপনার বিজ্ঞাপন এডিট করুন';

  @override
  String get adsFieldsFailed => 'এই ক্যাটাগরির ঘরগুলো লোড করা যায়নি। কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get adsFieldsLoading => 'এই ক্যাটাগরির ঘরগুলো লোড হচ্ছে…';

  @override
  String get adsPhotosOpenFailed => 'আপনার ছবি খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String adsPhotosUpTo(int max) {
    return 'একটি বিজ্ঞাপনে সর্বোচ্চ $maxটি ছবি দেওয়া যায়।';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: $types ছবি ব্যবহার করুন।';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: একটি ছবি সর্বোচ্চ $mb MB হতে পারে।';
  }

  @override
  String get adsFileEmpty => 'ফাইলটি খালি।';

  @override
  String get adsSetCover => 'কভার ছবি করা হয়েছে।';

  @override
  String adsMovedTo(int n) {
    return '$n নম্বর জায়গায় সরানো হয়েছে।';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'ধাপ $n / $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'ধাপ $n / $total · $name';
  }

  @override
  String get adsTakesMinute => 'প্রায় এক মিনিট লাগে';

  @override
  String get adsLimitHit => 'আপনার ফ্রি বিজ্ঞাপনের সীমা শেষ';

  @override
  String get adsPleaseCheck => 'অনুগ্রহ করে আপনার বিজ্ঞাপন দেখে নিন';

  @override
  String get adsGoToMyAds => 'আমার বিজ্ঞাপনে যান';

  @override
  String get adsSaveChanges => 'পরিবর্তন সেভ করুন';

  @override
  String get adsSaveDraft => 'ড্রাফট হিসেবে সেভ করুন';

  @override
  String get adsPublishAd => 'বিজ্ঞাপন পাবলিশ করুন';

  @override
  String get adsContinue => 'চালিয়ে যান';

  @override
  String get adsChange => 'পরিবর্তন';

  @override
  String get adsChangeCategory => 'ক্যাটাগরি বদলান';

  @override
  String get adsTitleLabel => 'বিজ্ঞাপনের শিরোনাম *';

  @override
  String get adsTitleHint => 'ব্র্যান্ড, মডেল আর ক্রেতারা যা সবচেয়ে বেশি খোঁজেন';

  @override
  String get adsCheckConnection => 'কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get adsFieldsFailedTitle => 'এই ক্যাটাগরির ঘরগুলো লোড করা যায়নি';

  @override
  String get adsDetailsLoading => 'এই ক্যাটাগরির তথ্য লোড হচ্ছে…';

  @override
  String get adsDescriptionLabel => 'বিবরণ *';

  @override
  String get adsDescriptionHint => 'অবস্থা, কত দিনের পুরোনো, সঙ্গে কী আছে, কেন বিক্রি করছেন';

  @override
  String get adsDescriptionHelp => 'ফোন নম্বর দেবেন না: ক্রেতারা চ্যাটের মাধ্যমে নিরাপদে আপনার সঙ্গে যোগাযোগ করবেন।';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'কমপক্ষে $minটি অক্ষর। ফোন নম্বর দেবেন না: ক্রেতারা চ্যাটের মাধ্যমে নিরাপদে আপনার সঙ্গে যোগাযোগ করবেন।';
  }

  @override
  String adsPhotosIntro(int max) {
    return 'সর্বোচ্চ $maxটি ছবি যোগ করুন। প্রথম ছবিটি কভার হবে।';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return 'সর্বোচ্চ $maxটি, কমপক্ষে $minটি ছবি যোগ করুন। প্রথম ছবিটি কভার হবে।';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'ছবি যোগ করুন, $maxটির মধ্যে $countটি যোগ হয়েছে';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max যোগ হয়েছে';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · প্রতিটি সর্বোচ্চ $mb MB। ক্রম বদলাতে তীর চিহ্ন ব্যবহার করুন; প্রথম ছবিটি কভার।';
  }

  @override
  String get adsPrice => 'দাম';

  @override
  String get adsAmountLabel => 'পরিমাণ *';

  @override
  String get adsPriceIsFor => 'দাম কিসের জন্য';

  @override
  String get adsYouAre => 'আপনি';

  @override
  String get adsYouAreHint => 'ঐচ্ছিক। খালি রাখলে আপনার অ্যাকাউন্টের ধরন ব্যবহার হবে।';

  @override
  String get adsCity => 'শহর';

  @override
  String get adsCityHint => 'আপনার শহরের নাম লিখুন';

  @override
  String get adsLocality => 'এলাকা বা পাড়া';

  @override
  String get adsLocalityHint => 'ঐচ্ছিক, যেমন আপনার এলাকা';

  @override
  String get adsAreaNote => 'ক্রেতারা শুধু এলাকা দেখবেন, আপনার পুরো ঠিকানা কখনো নয়।';

  @override
  String get adsYes => 'হ্যাঁ';

  @override
  String get adsNo => 'না';

  @override
  String get adsTitle => 'শিরোনাম';

  @override
  String get adsPlace => 'জায়গা';

  @override
  String get adsNoneYetShort => 'এখনো নেই';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি ছবি', one: '$countটি ছবি', zero: '$countটি ছবি');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'বেশিরভাগ বিজ্ঞাপন সঙ্গে সঙ্গে লাইভ হয়; কিছু আগে আমাদের টিম দেখে নেয়।';

  @override
  String get adsReviewNote => 'আমাদের টিম প্রতিটি বিজ্ঞাপন আগে দেখে নেয়, সাধারণত 30 মিনিটের মধ্যে।';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্যাটাগরি',
      one: '$countটি ক্যাটাগরি',
      zero: '$countটি ক্যাটাগরি',
    );
    return '$_temp0';
  }

  @override
  String adsPhotoN(int n) {
    return 'ছবি $n';
  }

  @override
  String adsPhotoCover(int n) {
    return 'ছবি $n, কভার';
  }

  @override
  String adsPhotoUploading(String name) {
    return '$name, আপলোড হচ্ছে';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, ব্যর্থ: $error';
  }

  @override
  String get adsUploadFailed => 'আপলোড ব্যর্থ';

  @override
  String get adsCover => 'কভার';

  @override
  String get adsUploading => 'আপলোড হচ্ছে';

  @override
  String adsRemovePhoto(int n) {
    return 'ছবি $n সরান';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'ছবি $n আগে সরান';
  }

  @override
  String adsMakeCover(int n) {
    return 'ছবি $n কভার করুন';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'ছবি $n পরে সরান';
  }

  @override
  String get adsDoneDraft => 'ড্রাফট হিসেবে সেভ হয়েছে';

  @override
  String get adsDoneChangesLive => 'আপনার পরিবর্তন লাইভ হয়েছে';

  @override
  String get adsDoneLive => 'আপনার বিজ্ঞাপন লাইভ';

  @override
  String get adsDoneChangesReview => 'আপনার পরিবর্তন রিভিউতে আছে';

  @override
  String get adsDoneReview => 'আপনার বিজ্ঞাপন রিভিউতে আছে';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" সেভ হয়েছে। তৈরি হলে আমার বিজ্ঞাপন থেকে পাবলিশ করুন।';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" এখন ক্রেতারা দেখতে পাচ্ছেন।';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" দ্রুত যাচাইয়ের পর লাইভ হবে। আমরা আপনাকে জানাব।';
  }

  @override
  String get adsDoneSaved => 'সংরক্ষিত';

  @override
  String get adsDonePassed => 'পাস হয়েছে';

  @override
  String get adsDoneAfterPublish => 'পাবলিশ করার পর';

  @override
  String get adsDoneWithin30 => 'সাধারণত 30 মিনিটের মধ্যে';

  @override
  String get adsDoneLiveStep => 'লাইভ';

  @override
  String get adsDoneBuyersSee => 'ক্রেতারা দেখতে পাবেন';

  @override
  String get adsDoneThenBuyersSee => 'তারপর ক্রেতারা দেখতে পাবেন';

  @override
  String get adsSeeYourAd => 'আপনার বিজ্ঞাপন দেখুন';

  @override
  String get adsPostAnother => 'আরেকটি বিজ্ঞাপন দিন';

  @override
  String get savedRemoved => 'সেভ থেকে সরানো হয়েছে';

  @override
  String get savedTabAds => 'বিজ্ঞাপন';

  @override
  String get savedTabJobs => 'চাকরি';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সেভ করা বিজ্ঞাপন',
      one: '$countটি সেভ করা বিজ্ঞাপন',
      zero: '$countটি সেভ করা বিজ্ঞাপন',
    );
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সেভ করা চাকরি',
      one: '$countটি সেভ করা চাকরি',
      zero: '$countটি সেভ করা চাকরি',
    );
    return '$_temp0';
  }

  @override
  String get savedTitle => 'সংরক্ষিত';

  @override
  String savedRemoveItem(String title) {
    return '$title সেভ থেকে সরান';
  }

  @override
  String get savedNoAds => 'এখনো কোনো সেভ করা বিজ্ঞাপন নেই';

  @override
  String get savedNoAdsBody => 'যেকোনো বিজ্ঞাপনে হার্টে ট্যাপ করুন, এখানে থাকবে, পরে আবার দেখতে পারবেন।';

  @override
  String get savedBrowseAds => 'বিজ্ঞাপন দেখুন';

  @override
  String get savedNoJobs => 'এখনো কোনো সংরক্ষিত চাকরি নেই';

  @override
  String get savedNoJobsBody => 'চাকরি সেভ করুন, তুলনা করুন আর পরে আবেদন করুন।';

  @override
  String get savedFindJobs => 'চাকরি খুঁজুন';

  @override
  String get ljPayOnDiscussion => 'বেতন আলোচনা সাপেক্ষে';

  @override
  String get ljVerifiedNumber => 'যাচাই করা নম্বর';

  @override
  String get ljUrgent => 'জরুরি';

  @override
  String get ljEnterAmount => 'একটি পরিমাণ লিখুন।';

  @override
  String get ljWholeAmounts => 'পূর্ণ সংখ্যায় লিখুন।';

  @override
  String ljTooSmall(int n) {
    return 'খুব কম: সংখ্যা কমপক্ষে $n হতে হবে';
  }

  @override
  String ljTooBig(int n) {
    return 'খুব বেশি: সংখ্যা সর্বোচ্চ $n হতে পারে';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'কমপক্ষে $nটি অক্ষর লিখুন।';
  }

  @override
  String get ljPickKind => 'কাজের ধরন বেছে নিন।';

  @override
  String get ljLabelTitle => 'শিরোনাম';

  @override
  String get ljLabelDescription => 'বিবরণ';

  @override
  String get ljLabelPosterName => 'মালিক বা দোকানের নাম';

  @override
  String get ljEnterOpenings => 'কতজন লোক দরকার লিখুন।';

  @override
  String ljMaxOpenings(int n) {
    return 'সর্বোচ্চ $nটি পদ দিন।';
  }

  @override
  String get ljLowestPayToo => 'সবচেয়ে কম বেতনও লিখুন, বা দুটোই খালি রাখুন।';

  @override
  String get ljHighestBelowLowest => 'সবচেয়ে বেশি বেতন সবচেয়ে কমের চেয়ে কম হতে পারে না।';

  @override
  String get ljPickCity => 'তালিকা থেকে একটি শহর বেছে নিন।';

  @override
  String get ljListIntro => 'আপনার কাছাকাছি দৈনিক ও মাসিক কাজ। এক ট্যাপে কল, WhatsApp বা আগ্রহ জানান।';

  @override
  String get ljSearchHint => 'ড্রাইভার, রাঁধুনি, ডেলিভারি, সিকিউরিটি';

  @override
  String get ljClearSearch => 'সার্চ মুছুন';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লোকাল কাজ',
      one: '$countটি লোকাল কাজ',
      zero: '$countটি লোকাল কাজ',
    );
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'কোনো লোকাল কাজ মেলেনি';

  @override
  String ljNothingFor(String query) {
    return '\"$query\"-এর জন্য কিছু নেই। ছোট শব্দ বা কম ফিল্টার দিয়ে চেষ্টা করুন।';
  }

  @override
  String get ljTryFewerFilters => 'কম ফিল্টার বা অন্য শহর দিয়ে চেষ্টা করুন।';

  @override
  String get ljReportJob => 'এই কাজটি রিপোর্ট করুন';

  @override
  String get ljReportThanks => 'ধন্যবাদ। আমাদের টিম রিপোর্ট করা কাজ দেখে এবং নিয়ম ভাঙলে সরিয়ে দেয়।';

  @override
  String get ljErrNotOpen => 'এই কাজটি আর খোলা নেই। নিচে একই রকম কাজ দেখুন।';

  @override
  String get ljErrNoNumber => 'পোস্টকারী নম্বর শেয়ার করেননি। \"আমি আগ্রহী\"-তে ট্যাপ করুন, উনি আপনাকে কল করতে পারবেন।';

  @override
  String get ljErrAlreadyInterested => 'আপনি আগেই আগ্রহ জানিয়েছেন। পোস্টকারীর কাছে আপনার নম্বর আছে।';

  @override
  String get ljErrForbidden => 'আপনার অ্যাকাউন্ট এখন এটি করতে পারবে না। ভুল মনে হলে সাপোর্টে যোগাযোগ করুন।';

  @override
  String get ljFactPaid => 'বেতন';

  @override
  String get ljFactShift => 'শিফট';

  @override
  String get ljFactWorkers => 'কর্মী';

  @override
  String get ljFactOpenings => 'শূন্যপদ';

  @override
  String get ljFactStarts => 'শুরু';

  @override
  String ljOwnerNote(String status) {
    return 'এটি আপনার পোস্ট ($status)। কর্মীরা এটি এভাবেই দেখবেন।';
  }

  @override
  String ljStaffPreview(String status) {
    return 'স্টাফ প্রিভিউ: $status। এই পোস্ট পাবলিক নয়।';
  }

  @override
  String get ljFilled => 'পদ পূরণ হয়েছে। পোস্টকারী এর জন্য আর কল নিচ্ছেন না।';

  @override
  String ljFilledOn(String date) {
    return '$date-এ পদ পূরণ হয়েছে। পোস্টকারী এর জন্য আর কল নিচ্ছেন না।';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'এই পোস্টটি $status। পোস্টকারী এর জন্য আর কল নিচ্ছেন না।';
  }

  @override
  String ljPostedAgo(String ago) {
    return '$ago পোস্ট করা';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count বার দেখা', one: '$count বার দেখা', zero: '$count বার দেখা');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'কর্মী সম্পর্কে';

  @override
  String get ljAboutWork => 'কাজ সম্পর্কে';

  @override
  String get ljLocation => 'অবস্থান';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · সঠিক ঠিকানা কলে জানানো হবে';
  }

  @override
  String get ljPostedBy => 'পোস্ট করেছেন';

  @override
  String get ljMobileVerified => 'মোবাইল যাচাই করা';

  @override
  String get ljMobileNotVerified => 'মোবাইল যাচাই করা নয়';

  @override
  String ljMemberSince(int year) {
    return '$year থেকে সদস্য';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লাইভ পোস্ট',
      one: '$countটি লাইভ পোস্ট',
      zero: '$countটি লাইভ পোস্ট',
    );
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return '$date পর্যন্ত খোলা';
  }

  @override
  String ljStaySafe(String site) {
    return 'নিরাপদ থাকুন: দিনের আলোয় কাজের জায়গায় দেখা করুন। চাকরির জন্য কখনো ফি, ডিপোজিট বা ইউনিফর্মের টাকা দেবেন না। $site কখনো OTP চায় না।';
  }

  @override
  String get ljSimilarNear => 'আপনার কাছাকাছি একই রকম কাজ';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'ডায়ালার খোলা যায়নি। নম্বরটি হলো $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'WhatsApp খোলা যায়নি। নম্বরটি হলো $phone';
  }

  @override
  String ljInterestSent(String name) {
    return '$name এখন আপনার নম্বর পেয়েছেন। বেশিরভাগ পোস্টকারী এক দিনের মধ্যে কল করেন।';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'নম্বর লুকানো: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'পোস্টকারীর নম্বর: $phone';
  }

  @override
  String get ljChatPoster => 'পোস্টকারীর সঙ্গে চ্যাট করুন';

  @override
  String get ljSent => 'পাঠানো হয়েছে';

  @override
  String get ljInterested => 'আগ্রহী';

  @override
  String get ljIAmInterested => 'আমি আগ্রহী';

  @override
  String ljInterestBody(String name) {
    return '$name আপনার নাম ও মোবাইল নম্বর পাবেন এবং আপনাকে কল করতে পারবেন।';
  }

  @override
  String get ljInterestLineLabel => 'পোস্টকারীর জন্য এক লাইন (ঐচ্ছিক)';

  @override
  String get ljInterestLineHint => 'যেমন: আমার 2 বছরের অভিজ্ঞতা আছে এবং কাছেই থাকি। কাল থেকে শুরু করতে পারি।';

  @override
  String get ljNeverPay => 'চাকরি পেতে কখনো ফি বা ডিপোজিট দেবেন না।';

  @override
  String get ljSend => 'পাঠান';

  @override
  String get ljSending => 'পাঠানো হচ্ছে';

  @override
  String get ljPickReason => 'একটি কারণ বেছে নিন।';

  @override
  String get ljTellWhatWrong => 'কী সমস্যা আমাদের বলুন।';

  @override
  String get ljReportAnonymous => 'কে রিপোর্ট করেছেন তা পোস্টকারীকে জানানো হয় না।';

  @override
  String get ljWhatWrong => 'কী সমস্যা?';

  @override
  String get ljAnythingElse => 'আর কিছু (ঐচ্ছিক)';

  @override
  String get ljSendReport => 'রিপোর্ট পাঠান';

  @override
  String ljChooseLabel(String label) {
    return '$label বেছে নিন';
  }

  @override
  String get ljYes => 'হ্যাঁ';

  @override
  String get ljNo => 'না';

  @override
  String get ljFrom => 'থেকে';

  @override
  String get ljTo => 'পর্যন্ত';

  @override
  String get ljPickDate => 'তারিখ বেছে নিন';

  @override
  String ljEgYear(int year) {
    return 'যেমন $year';
  }

  @override
  String ljPickLabel(String label) {
    return '$label বেছে নিন';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place। বদলান';
  }

  @override
  String get ljPick => 'বেছে নিন';

  @override
  String get ljChange => 'পরিবর্তন';

  @override
  String get ljNoPlaceMatch => 'কিছু মেলেনি';

  @override
  String get ljKeepTyping => 'আরও লিখুন, বা অন্য বানানে চেষ্টা করুন।';

  @override
  String get ljCheckForm => 'অনুগ্রহ করে ফর্মটি দেখে নিন';

  @override
  String get ljStepKind => 'কাজ';

  @override
  String get ljStepKindHead => 'কী ধরনের কাজ?';

  @override
  String get ljStepDetails => 'বিবরণ';

  @override
  String get ljStepDetailsHead => 'কাজের বিবরণ দিন';

  @override
  String get ljStepPay => 'বেতন ও জায়গা';

  @override
  String get ljStepPayHead => 'বেতন ও জায়গা';

  @override
  String get ljStepReview => 'দেখে নিন';

  @override
  String get ljStepReviewHead => 'আপনার পোস্ট দেখে নিন';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'ধাপ $n / $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'ধাপ $n / $total · $name';
  }

  @override
  String get ljFreeMinute => 'বিনামূল্যে, প্রায় এক মিনিট লাগে';

  @override
  String get ljPostTitle => 'লোকাল কাজ পোস্ট করুন';

  @override
  String get ljEditTitle => 'আপনার পোস্ট এডিট করুন';

  @override
  String get ljFieldsFailedLong => 'এই ধরনের কাজের প্রশ্নগুলো লোড করা যায়নি। কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get ljFieldsLoading => 'এই ধরনের কাজের প্রশ্নগুলো লোড হচ্ছে…';

  @override
  String get ljFieldsFailed => 'এই ধরনের কাজের প্রশ্নগুলো লোড করা যায়নি';

  @override
  String get ljCheckConnection => 'কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get ljLimitHit => 'আপনার ফ্রি পোস্ট শেষ হয়ে গেছে';

  @override
  String get ljCheckPost => 'অনুগ্রহ করে আপনার পোস্ট দেখে নিন';

  @override
  String get ljGoMyPosts => 'আমার পোস্টে যান';

  @override
  String get ljSaveChanges => 'পরিবর্তন সেভ করুন';

  @override
  String get ljSaveDraft => 'ড্রাফট হিসেবে সেভ করুন';

  @override
  String get ljPostJob => 'কাজ পোস্ট করুন';

  @override
  String get ljContinue => 'চালিয়ে যান';

  @override
  String get ljPostingBecause => 'আমি পোস্ট করছি কারণ *';

  @override
  String get ljNeedWorker => 'আমার কর্মী দরকার';

  @override
  String get ljNeedWork => 'আমার কাজ দরকার';

  @override
  String get ljKindRequired => 'কাজের ধরন *';

  @override
  String get ljJobTitleLabel => 'কাজের শিরোনাম *';

  @override
  String get ljTitleHintSeek => 'যেমন: অভিজ্ঞ ড্রাইভার, ফুল-টাইম কাজ খুঁজছি';

  @override
  String get ljTitleHintHire => 'যেমন: নিজের বাইক সহ ডেলিভারি পার্টনার';

  @override
  String get ljNameLabelSeek => 'আপনার নাম *';

  @override
  String get ljNameLabelHire => 'আপনার নাম বা দোকানের নাম *';

  @override
  String get ljNameHintSeek => 'যেমন: রমেশ কুমার';

  @override
  String get ljNameHintHire => 'যেমন: শ্রী রিটেল মার্ট';

  @override
  String get ljTiming => 'সময়';

  @override
  String get ljHowManySeek => 'কতজন কর্মী (আপনি ও আপনার টিম)?';

  @override
  String get ljHowManyHire => 'কতজন লোক?';

  @override
  String ljUpTo(int n) {
    return 'সর্বোচ্চ $n';
  }

  @override
  String get ljStartSeek => 'কবে থেকে শুরু করতে পারবেন (ঐচ্ছিক)';

  @override
  String get ljStartHire => 'কাজ শুরু হবে (ঐচ্ছিক)';

  @override
  String get ljClearDate => 'তারিখ মুছুন';

  @override
  String get ljUrgentSeek => 'জরুরি: আমি এখনই শুরু করতে পারি';

  @override
  String get ljUrgentHire => 'জরুরি: আজ বা কালের মধ্যে লোক দরকার';

  @override
  String get ljDescriptionLabel => 'বিবরণ *';

  @override
  String get ljDescHintSeek => 'আপনার অভিজ্ঞতা, কোন এলাকায় কাজ করতে পারেন, কখন ফাঁকা আছেন…';

  @override
  String get ljDescHintHire => 'কী কাজ, সময়, বেতনের দিন, আপনি কী দেবেন (খাবার, থাকা)…';

  @override
  String ljAtLeastChars(int n) {
    return 'কমপক্ষে $nটি অক্ষর।';
  }

  @override
  String get ljNoPhoneInDesc => 'ফোন নম্বর দেবেন না: লোকেরা কল ও WhatsApp বোতামের মাধ্যমে নিরাপদে আপনার সঙ্গে যোগাযোগ করবেন।';

  @override
  String get ljPayExpect => 'আপনার প্রত্যাশিত বেতন';

  @override
  String get ljPay => 'বেতন';

  @override
  String get ljUpToOptional => 'সর্বোচ্চ (ঐচ্ছিক)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview। \"বেতন আলোচনা সাপেক্ষে\" রাখতে দুটোই খালি রাখুন।';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview। \"বেতন আলোচনা সাপেক্ষে\" রাখতে দুটোই খালি রাখুন, তবে বেতন স্পষ্ট লেখা পোস্টে বেশি কল আসে।';
  }

  @override
  String get ljCity => 'শহর';

  @override
  String get ljTypeCity => 'আপনার শহরের নাম লিখুন';

  @override
  String get ljLocality => 'এলাকা বা পাড়া';

  @override
  String get ljLocalityHint => 'ঐচ্ছিক, যেমন আপনার এলাকা';

  @override
  String get ljPrivacyNote =>
      'লোকেরা শুধু এলাকা দেখবেন, আপনার পুরো ঠিকানা কখনো নয়। সাইন ইন করা কেউ কল-এ ট্যাপ না করা পর্যন্ত আপনার নম্বর লুকানো থাকে।';

  @override
  String get ljRowPosting => 'পোস্টের ধরন';

  @override
  String get ljRowKind => 'কাজের ধরন';

  @override
  String get ljRowTitle => 'শিরোনাম';

  @override
  String get ljRowName => 'নাম';

  @override
  String get ljRowEmployer => 'নিয়োগকর্তা';

  @override
  String get ljRowPlace => 'জায়গা';

  @override
  String get ljRowDescription => 'বিবরণ';

  @override
  String ljFreePosts(int count, int days) {
    return 'আপনি প্রতি $days দিনে $countটি কাজ বিনামূল্যে পোস্ট করতে পারবেন।';
  }

  @override
  String get ljAutoPublish => 'বেশিরভাগ পোস্ট সঙ্গে সঙ্গে লাইভ হয়; কিছু আগে যাচাই করা হয়।';

  @override
  String get ljTeamChecks => 'আমাদের টিম প্রতিটি পোস্ট আগে দেখে নেয়, সাধারণত 30 মিনিটের মধ্যে।';

  @override
  String get ljAddMobileFirst => 'আগে আপনার অ্যাকাউন্টে মোবাইল নম্বর যোগ করুন';

  @override
  String get ljAddMobileBody => 'কর্মীরা এই নম্বরে আপনাকে কল করবেন। এখন ফর্ম পূরণ করে ড্রাফট সেভ করতে পারেন, নম্বর যোগ হলে পাঠিয়ে দিন।';

  @override
  String get ljAddNumber => 'আপনার নম্বর যোগ করুন';

  @override
  String get ljDoneDraft => 'ড্রাফট হিসেবে সেভ হয়েছে';

  @override
  String get ljDoneChangesLive => 'আপনার পরিবর্তন লাইভ হয়েছে';

  @override
  String get ljDoneLive => 'আপনার কাজ লাইভ';

  @override
  String get ljDoneChangesReview => 'আপনার পরিবর্তন রিভিউতে আছে';

  @override
  String get ljDoneReview => 'কাজটি রিভিউতে পাঠানো হয়েছে';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" সেভ হয়েছে। তৈরি হলে আমার পোস্ট থেকে পাঠান।';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" লাইভ। কাছাকাছি লোকেরা এখন আপনাকে কল বা WhatsApp করতে পারবেন।';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" দ্রুত যাচাইয়ের পর লাইভ হবে, সাধারণত 30 মিনিটের মধ্যে।';
  }

  @override
  String get ljJustNow => 'এইমাত্র';

  @override
  String get ljQuickCheck => 'আমাদের টিমের দ্রুত যাচাই';

  @override
  String get ljPassed => 'পাস হয়েছে';

  @override
  String get ljAfterSend => 'পাঠানোর পর';

  @override
  String get ljAbout30 => 'প্রায় 30 মিনিট';

  @override
  String get ljLiveCanCall => 'লাইভ: লোকেরা আপনাকে কল করতে পারবেন';

  @override
  String get ljNow => 'এখন';

  @override
  String get ljWeWillTell => 'আমরা আপনাকে জানাব';

  @override
  String get ljMyPosts => 'আমার পোস্ট';

  @override
  String get ljSeeInReview => 'রিভিউতে থাকা পোস্ট দেখুন';

  @override
  String get ljSeeYourPost => 'আপনার পোস্ট দেখুন';

  @override
  String get ljPreviewPost => 'আপনার পোস্টের প্রিভিউ দেখুন';

  @override
  String get ljPostAnother => 'আরেকটি কাজ পোস্ট করুন';

  @override
  String get ljEmptyActive => 'এখন কোনো লাইভ পোস্ট নেই।';

  @override
  String get ljEmptyPending => 'রিভিউয়ের অপেক্ষায় কিছু নেই। আমাদের টিম যাচাই করার সময় নতুন পোস্ট এখানে দেখা যাবে।';

  @override
  String get ljEmptyDraft => 'কোনো ড্রাফট নেই।';

  @override
  String get ljEmptyClosed => 'যে পোস্টগুলো পূরণ হয়েছে বলে চিহ্নিত করবেন, সেগুলো এখানে দেখা যাবে।';

  @override
  String get ljEmptyExpired => 'মেয়াদ শেষ হওয়া কোনো পোস্ট নেই।';

  @override
  String get ljEmptyRejected => 'কিছুই বাতিল হয়নি।';

  @override
  String get ljEmptyRemoved => 'কিছুই সরানো হয়নি।';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পোস্ট · কাছাকাছি যে কর্মী ও স্টাফ নিচ্ছেন',
      one: '$countটি পোস্ট · কাছাকাছি যে কর্মী ও স্টাফ নিচ্ছেন',
      zero: '$countটি পোস্ট · কাছাকাছি যে কর্মী ও স্টাফ নিচ্ছেন',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'কাছাকাছি যে দৈনিক কাজ ও স্টাফ নিচ্ছেন';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পোস্ট রিভিউতে',
      one: '$countটি পোস্ট রিভিউতে',
      zero: 'রিভিউতে কোনো পোস্ট নেই',
    );
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'সাধারণত 30 মিনিটের মধ্যে লাইভ হয়। কর্মীদের নিরাপত্তার জন্য আমরা বেতন ও তথ্য যাচাই করি।';

  @override
  String get ljMyLocalPosts => 'আমার লোকাল পোস্ট';

  @override
  String get ljNothingHere => 'এখানে কিছু নেই';

  @override
  String get ljNotPostedYet => 'আপনি এখনো কোনো কাজ পোস্ট করেননি';

  @override
  String get ljPickAnotherTab => 'অন্য ট্যাব বেছে নিন।';

  @override
  String get ljPostFreePitch => 'বিনামূল্যে লোকাল কাজ পোস্ট করুন। কাছাকাছি লোকেরা সরাসরি আপনাকে কল বা WhatsApp করবেন।';

  @override
  String get ljShowAllPosts => 'সব পোস্ট দেখুন';

  @override
  String get ljActSubmit => 'রিভিউতে পাঠান';

  @override
  String get ljActSubmitDone => 'পাঠানো হয়েছে। দ্রুত যাচাইয়ের পর লাইভ হবে।';

  @override
  String get ljActRenew => 'বিনামূল্যে রিনিউ';

  @override
  String get ljActRenewDone => 'রিনিউ হয়েছে।';

  @override
  String get ljActClose => 'পূরণ হয়েছে চিহ্নিত করুন';

  @override
  String get ljActCloseDone => 'বন্ধ হয়েছে। কর্মীরা দেখবেন পদ পূরণ হয়েছে।';

  @override
  String get ljActDeleteDone => 'মুছে ফেলা হয়েছে।';

  @override
  String get ljCloseQ => 'এই কাজটি পূরণ হয়েছে চিহ্নিত করবেন?';

  @override
  String get ljCloseBody =>
      'এটি আর সার্চে দেখাবে না এবং কর্মীরা দেখবেন পদ পূরণ হয়েছে। আপনার নম্বর আর দেখানো হবে না। আবার লোক দরকার হলে পরে রিনিউ করতে পারবেন।';

  @override
  String get ljNotYet => 'এখন নয়';

  @override
  String get ljDeleteQ => 'এই পোস্টটি মুছবেন?';

  @override
  String get ljDeleteBody => 'এটি সঙ্গে সঙ্গে কর্মীদের কাছ থেকে সরে যাবে এবং ফেরত আনা যাবে না। মুছে ফেলা পোস্টও আপনার ফ্রি পোস্টের মধ্যে গোনা হবে।';

  @override
  String get ljKeepIt => 'রেখে দিন';

  @override
  String get ljDeletePost => 'পোস্ট মুছুন';

  @override
  String get ljEditToFix => 'ঠিক করতে পোস্টটি এডিট করুন।';

  @override
  String get ljNoCityYet => 'এখনো কোনো শহর নেই';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · $ago পোস্ট করা';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি কল ও WhatsApp',
      one: '$countটি কল বা WhatsApp',
      zero: '$countটি কল ও WhatsApp',
    );
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count জন আগ্রহী';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count বার সেভ', one: '$count বার সেভ', zero: '$count বার সেভ');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'আজ মেয়াদ শেষ';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিনে মেয়াদ শেষ',
      one: '$count দিনে মেয়াদ শেষ',
      zero: 'আজ মেয়াদ শেষ',
    );
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'আর $count দিন লাইভ', one: 'আর $count দিন লাইভ', zero: 'আজই শেষ দিন');
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'আমাদের টিম সরিয়ে দিয়েছে।';

  @override
  String get ljFixAndSend => 'ঠিক করে আবার পাঠান।';

  @override
  String get ljTeamChecksPay => 'আমাদের টিম বেতন ও তথ্য যাচাই করে, সাধারণত 30 মিনিটের মধ্যে।';

  @override
  String get ljEdit => 'সম্পাদনা করুন';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন আগ্রহী ব্যক্তি ও তাদের নম্বর দেখুন',
      one: '$count জন আগ্রহী ব্যক্তি ও তার নম্বর দেখুন',
      zero: 'এখনো কেউ আগ্রহী নন',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return '$link খোলা যায়নি';
  }

  @override
  String get ljInterestedPeople => 'আগ্রহী ব্যক্তিরা';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এখন পর্যন্ত $count জন · $contacts',
      one: 'এখন পর্যন্ত $count জন · $contacts',
      zero: 'এখন পর্যন্ত $count জন · $contacts',
    );
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'এঁরা \"আমি আগ্রহী\"-তে ট্যাপ করে নম্বর শেয়ার করেছেন। শুধু এই কাজের বিষয়েই কল করুন।';

  @override
  String get ljNoNumber => 'নম্বর নেই';

  @override
  String get ljCall => 'কল';

  @override
  String get ljNobodyYet => 'এখনো কেউ নেই';

  @override
  String get ljNobodyActive =>
      'কেউ \"আমি আগ্রহী\"-তে ট্যাপ করলে তার নাম ও নম্বর এখানে দেখা যাবে। আরও লোকের কাছে পৌঁছাতে আপনার পোস্ট WhatsApp-এ শেয়ার করুন।';

  @override
  String get ljNobodyNotLive => 'পোস্ট লাইভ হলে লোকেরা আগ্রহ জানাতে পারবেন।';

  @override
  String get chatToday => 'আজ';

  @override
  String get chatYesterday => 'গতকাল';

  @override
  String get chatUpdate => 'আপডেট';

  @override
  String get chatNoMessages => 'এখনো কোনো মেসেজ নেই';

  @override
  String get chatMessageDeleted => 'এই মেসেজটি মুছে ফেলা হয়েছে';

  @override
  String get chatOffer => 'অফার';

  @override
  String get chatPhoto => 'ছবি';

  @override
  String get chatFile => 'ফাইল';

  @override
  String chatPreviewMine(String text) {
    return 'আপনি: $text';
  }

  @override
  String get chatMute8h => '8 ঘণ্টার জন্য মিউট';

  @override
  String get chatMuteWeek => 'এক সপ্তাহের জন্য মিউট';

  @override
  String get chatMuteForever => 'আমি আবার চালু না করা পর্যন্ত মিউট';

  @override
  String get chatFilesOpenFailed => 'আপনার ফাইল খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String chatFileTypes(String types) {
    return 'আপনি $types ফাইল পাঠাতে পারবেন।';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'ফাইল সর্বোচ্চ $mb MB হতে পারে।';
  }

  @override
  String get chatFileEmpty => 'ফাইলটি খালি।';

  @override
  String chatAcceptQ(String amount) {
    return '$amount গ্রহণ করবেন?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name-কে সঙ্গে সঙ্গে জানানো হবে। নিরাপদ জায়গায় দেখা করুন এবং টাকা দেওয়া বা জিনিস দেওয়ার আগে সব দেখে নিন।';
  }

  @override
  String get chatAcceptOffer => 'অফার গ্রহণ করুন';

  @override
  String get chatDeclineQ => 'এই অফারটি ফিরিয়ে দেবেন?';

  @override
  String chatDeclineBody(String name) {
    return 'অফার বাকি থাকলে $name নতুন অফার পাঠাতে পারবেন।';
  }

  @override
  String get chatDecline => 'ফিরিয়ে দিন';

  @override
  String get chatWithdrawQ => 'আপনার অফার তুলে নেবেন?';

  @override
  String get chatWithdrawBody => 'অফার বাকি থাকলে পরে নতুন অফার দিতে পারবেন।';

  @override
  String get chatWithdraw => 'তুলে নিন';

  @override
  String get chatUnmute => 'আনমিউট';

  @override
  String get chatArchive => 'চ্যাট আর্কাইভ করুন';

  @override
  String get chatUnarchive => 'ইনবক্সে ফেরত আনুন';

  @override
  String chatReportWho(String name) {
    return '$name-কে রিপোর্ট করুন';
  }

  @override
  String chatUnblockWho(String name) {
    return '$name-কে আনব্লক করুন';
  }

  @override
  String chatBlockWho(String name) {
    return '$name-কে ব্লক করুন';
  }

  @override
  String get chatReportThanks => 'ধন্যবাদ। আমাদের টিম রিপোর্ট করা চ্যাট পড়ে এবং নিয়ম ভাঙলে ব্লক করে দেয়।';

  @override
  String chatBlockQ(String name) {
    return '$name-কে ব্লক করবেন?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name কোনো চ্যাটে আপনাকে মেসেজ বা অফার পাঠাতে পারবেন না। তাকে জানানো হবে না। পরে এখান থেকে আনব্লক করতে পারবেন।';
  }

  @override
  String get chatBlock => 'ব্লক করুন';

  @override
  String get chatLoadingChat => 'চ্যাট লোড হচ্ছে';

  @override
  String get chatUnavailable => 'এই চ্যাটটি পাওয়া যাচ্ছে না';

  @override
  String get chatUnavailableBody => 'এটি হয়তো সরানো হয়েছে, বা এটি আপনার নয়।';

  @override
  String get chatPhoneVerified => 'ফোন যাচাই করা';

  @override
  String chatMemberSince(int year) {
    return '$year থেকে সদস্য';
  }

  @override
  String get chatMuted => 'মিউট করা';

  @override
  String get chatArchived => 'আর্কাইভ করা';

  @override
  String get chatOptions => 'চ্যাট অপশন';

  @override
  String get chatDismiss => 'বন্ধ করুন';

  @override
  String get chatBackToChats => 'চ্যাটে ফিরে যান';

  @override
  String get chatShowOlder => 'পুরোনো মেসেজ দেখুন';

  @override
  String get chatSafetyTip =>
      'নিরাপদ থাকুন: প্রকাশ্য জায়গায় দেখা করুন, আগে জিনিসটি দেখে নিন, এবং কখনো OTP শেয়ার করবেন না বা আগে টোকেন টাকা দেবেন না।';

  @override
  String chatSayHi(String name) {
    return '$name-কে হাই বলুন। দাম, অবস্থা বা দেখা করার সুবিধামতো সময় জিজ্ঞেস করুন।';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'এই $type এখন $status। আপনি চ্যাট চালিয়ে যেতে পারেন; অফার বন্ধ।';
  }

  @override
  String get chatQuickReplies => 'দ্রুত উত্তর';

  @override
  String get chatCaptionHint => 'নিচে ক্যাপশন যোগ করুন, বা সরাসরি পাঠান।';

  @override
  String get chatRemoveAttachment => 'অ্যাটাচমেন্ট সরান';

  @override
  String get chatAttach => 'ছবি বা ফাইল যোগ করুন';

  @override
  String get chatAddCaption => 'ক্যাপশন যোগ করুন';

  @override
  String get chatTypeMessage => 'মেসেজ লিখুন';

  @override
  String get chatSend => 'পাঠান';

  @override
  String chatYouBlocked(String name) {
    return 'আপনি $name-কে ব্লক করেছেন। আবার মেসেজ ও অফার পাঠাতে আনব্লক করুন।';
  }

  @override
  String chatLocked(String name) {
    return 'এই চ্যাটে আপনি এখন মেসেজ পাঠাতে পারবেন না। $name হয়তো আপনাকে ব্লক করেছেন বা অ্যাকাউন্ট বন্ধ করেছেন, অথবা আপনার মেসেজিং সাময়িক বন্ধ আছে। ভুল মনে হলে সাপোর্টে যোগাযোগ করুন।';
  }

  @override
  String get chatUnblock => 'আনব্লক';

  @override
  String get chatMakeOfferShort => 'অফার দিন';

  @override
  String get chatPriceAgreed => 'দাম ঠিক হয়েছে';

  @override
  String get chatLoginTitle => 'চ্যাট দেখতে লগ ইন করুন';

  @override
  String get chatLoginBody => 'নম্বর শেয়ার না করেই বিক্রেতা, ক্রেতা ও পোস্টকারীদের সঙ্গে চ্যাট করুন।';

  @override
  String get chatLoginOrSignUp => 'লগ ইন বা সাইন আপ করুন';

  @override
  String get chatLoadingChats => 'চ্যাট লোড হচ্ছে';

  @override
  String get chatNoMatches => 'কিছু মেলেনি';

  @override
  String get chatNoChats => 'এখানে কোনো চ্যাট নেই';

  @override
  String get chatNoMatchesBody => 'আপনার সার্চের সঙ্গে কোনো চ্যাট মেলেনি। নাম বা বিজ্ঞাপনের শিরোনাম দিয়ে চেষ্টা করুন।';

  @override
  String get chatNoChatsBody => 'শুরু করতে যেকোনো বিজ্ঞাপন বা লোকাল কাজে \"চ্যাট\"-এ ট্যাপ করুন। আপনার নম্বর গোপন থাকবে।';

  @override
  String chatNothingUnder(String filter) {
    return 'এখন $filter-এ কিছু নেই।';
  }

  @override
  String get chatBrowseAds => 'বিজ্ঞাপন দেখুন';

  @override
  String get chatSearchHint => 'নাম বা বিজ্ঞাপন দিয়ে খুঁজুন';

  @override
  String get chatFilterShow => 'দেখান';

  @override
  String get chatFilterAbout => 'বিষয়';

  @override
  String get chatEverything => 'সব';

  @override
  String chatUnreadCount(String count) {
    return '$countটি না-পড়া';
  }

  @override
  String get chatBlocked => 'ব্লক করা';

  @override
  String get chatOfferWaiting => 'একটি অফার অপেক্ষায় আছে';

  @override
  String get chatSignInEnded => 'আপনার সাইন-ইন শেষ হয়ে গেছে। চ্যাট চালিয়ে যেতে আবার লগ ইন করুন।';

  @override
  String get chatNoLongerAvailable => 'এটি আর পাওয়া যাচ্ছে না। সর্বশেষ দেখতে নিচে টানুন।';

  @override
  String chatRiskWarning(String flags) {
    return 'সাবধান: এই মেসেজে $flags আছে। চ্যাট এখানেই রাখুন, কখনো আগে টাকা দেবেন না এবং কখনো OTP শেয়ার করবেন না।';
  }

  @override
  String get chatAnd => ' এবং ';

  @override
  String get chatNotSent => 'পাঠানো হয়নি · আবার চেষ্টা করতে ট্যাপ করুন';

  @override
  String get chatEdited => 'এডিট করা · ';

  @override
  String get chatSending => 'পাঠানো হচ্ছে';

  @override
  String get chatRead => 'পড়া হয়েছে';

  @override
  String get chatSent => 'পাঠানো হয়েছে';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'আপনার অফার: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return '$name-এর অফার: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'আপনার পাল্টা অফার';

  @override
  String chatCounterFrom(String name) {
    return '$name-এর পাল্টা অফার';
  }

  @override
  String get chatOfferFromYou => 'আপনার অফার';

  @override
  String chatOfferFrom(String name) {
    return '$name-এর অফার';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return '$day, $time পর্যন্ত খোলা';
  }

  @override
  String chatPhotoSem(String name) {
    return 'ছবি $name';
  }

  @override
  String get chatSavePhoto => 'ছবি সেভ করুন';

  @override
  String get chatPhotoFailed => 'ছবিটি লোড করা যায়নি';

  @override
  String chatSavedFile(String name) {
    return '$name সেভ হয়েছে';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return '$name ডাউনলোড করুন, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return '$min থেকে $max-এর মধ্যে।';
  }

  @override
  String get chatEnterAmount => 'একটি পরিমাণ লিখুন।';

  @override
  String get chatCounterTitle => 'পাল্টা অফার পাঠান';

  @override
  String get chatMakeOfferTitle => 'অফার দিন';

  @override
  String chatTheyOffered(String amount) {
    return 'উনি $amount অফার করেছেন। আপনি কত হলে রাজি?';
  }

  @override
  String get chatOfferIntro => 'বিক্রেতা এটি গ্রহণ, ফিরিয়ে দিতে বা পাল্টা অফার দিতে পারবেন।';

  @override
  String chatYourOfferLabel(String currency) {
    return 'আপনার অফার ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই চ্যাটে আর $countটি অফার বাকি আছে।',
      one: 'এই চ্যাটে এটি আপনার শেষ অফার।',
      zero: 'এই চ্যাটে আর কোনো অফার বাকি নেই।',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'পাল্টা অফার পাঠান';

  @override
  String get chatSendOffer => 'অফার পাঠান';

  @override
  String get chatPickReason => 'একটি কারণ বেছে নিন।';

  @override
  String get chatTellWrong => 'কী সমস্যা আমাদের বলুন।';

  @override
  String get chatReportTitle => 'এই চ্যাটটি রিপোর্ট করুন';

  @override
  String chatReportIntro(String name) {
    return 'কে রিপোর্ট করেছেন তা $name-কে জানানো হয় না। আমাদের টিম রিপোর্ট করা চ্যাট পড়ে।';
  }

  @override
  String get chatWhatWrong => 'কী সমস্যা?';

  @override
  String get chatAnythingElse => 'আর কিছু (ঐচ্ছিক)';

  @override
  String get chatSendReport => 'রিপোর্ট পাঠান';

  @override
  String get authShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get authHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get authCheckMessages => 'আপনার মেসেজ দেখুন';

  @override
  String get authResetOnWay => 'কোনো অ্যাকাউন্ট মিললে, রিসেট লিংক পাঠানো হচ্ছে।';

  @override
  String get authOpenResetLink => 'নতুন পাসওয়ার্ড দিতে লিংকটি খুলুন, তারপর এখানে লগ ইন করুন।';

  @override
  String get authBackToLogin => 'লগ ইনে ফিরে যান';

  @override
  String authSendAgainIn(int seconds) {
    return '$seconds সেকেন্ড পরে আবার পাঠান';
  }

  @override
  String get authSendAgain => 'আবার পাঠান';

  @override
  String get authForgotTitle => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get authForgotBody => 'আপনার ইমেল বা মোবাইল দিন, আমরা আপনাকে রিসেট লিংক পাঠাব।';

  @override
  String get authForgotBodyEmail => 'আপনার ইমেল দিন, আমরা আপনাকে রিসেট লিংক পাঠাব।';

  @override
  String get authIdentifierLabel => 'ইমেল বা মোবাইল নম্বর';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com বা $phone';
  }

  @override
  String get authSendResetLink => 'রিসেট লিংক পাঠান';

  @override
  String get authRestored => 'আবার স্বাগতম। আপনার অ্যাকাউন্ট আবার চালু হয়েছে। মুছে ফেলা বাতিল করা হয়েছে।';

  @override
  String get authWelcomeBack => 'আবার স্বাগতম';

  @override
  String get authLoginPitch => 'চাকরিতে আবেদন, স্টাফ নিয়োগ, ক্রেতাদের সঙ্গে চ্যাট ও বিনামূল্যে বিজ্ঞাপন দিতে লগ ইন করুন।';

  @override
  String get authSignInToContinue => 'চালিয়ে যেতে সাইন ইন করুন';

  @override
  String get authForgotLink => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get authLoggingIn => 'লগ ইন হচ্ছে';

  @override
  String get authLoginWithOtp => 'এর বদলে OTP দিয়ে লগ ইন করুন';

  @override
  String get authNewHere => 'এখানে নতুন?';

  @override
  String get authCreateFreeAccount => 'বিনামূল্যে অ্যাকাউন্ট খুলুন';

  @override
  String get authCodeTitle => 'কোড দিয়ে লগ ইন করুন';

  @override
  String authCodeBodyEmail(int digits) {
    return 'আমরা আপনার ইমেলে $digits সংখ্যার একটি কোড পাঠাব। পাসওয়ার্ড লাগবে না।';
  }

  @override
  String authCodeBody(int digits) {
    return 'আমরা আপনার ইমেল বা মোবাইল নম্বরে $digits সংখ্যার একটি কোড পাঠাব। পাসওয়ার্ড লাগবে না।';
  }

  @override
  String get authSendCode => 'কোড পাঠান';

  @override
  String get authLoginWithPassword => 'এর বদলে পাসওয়ার্ড দিয়ে লগ ইন করুন';

  @override
  String get authEnterCode => 'কোডটি লিখুন';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'আমরা $to-এ $digits সংখ্যার একটি কোড পাঠিয়েছি।';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'আমরা আপনাকে $digits সংখ্যার একটি কোড পাঠিয়েছি।';
  }

  @override
  String get authCode => 'কোড';

  @override
  String get authVerifyLogin => 'যাচাই করে লগ ইন করুন';

  @override
  String get authChecking => 'যাচাই হচ্ছে';

  @override
  String authResendIn(int seconds) {
    return '$seconds সেকেন্ড পরে আবার পাঠান';
  }

  @override
  String get authResendCode => 'কোড আবার পাঠান';

  @override
  String get authUseDifferent => 'অন্য ইমেল বা নম্বর ব্যবহার করুন';

  @override
  String get authPhoneVerified => 'মোবাইল নম্বর যাচাই হয়েছে';

  @override
  String get authEmailVerified => 'ইমেল যাচাই হয়েছে';

  @override
  String get authVerifyContinue => 'যাচাই করে এগিয়ে যান';

  @override
  String get authSendNewCode => 'নতুন কোড পাঠান';

  @override
  String get authDoLater => 'পরে করব';

  @override
  String get authSignupPaused => 'সাইন আপ আপাতত বন্ধ';

  @override
  String get authSignupPausedBody => 'এখন নতুন অ্যাকাউন্ট খোলা যাচ্ছে না। অনুগ্রহ করে পরে আবার চেষ্টা করুন।';

  @override
  String get authSignupTitle => 'আপনার ফ্রি অ্যাকাউন্ট খুলুন';

  @override
  String get authSignupBody => 'আপনি প্রথমে কী করতে চান? বাকি সব একই অ্যাকাউন্ট দিয়ে করতে পারবেন।';

  @override
  String get authHaveAccount => 'ইতিমধ্যে অ্যাকাউন্ট আছে?';

  @override
  String get authFewDetails => 'কিছু তথ্য';

  @override
  String authSigningUpAs(String type) {
    return '$type হিসেবে সাইন আপ করছেন।';
  }

  @override
  String get authYourName => 'আপনার নাম';

  @override
  String get authMobileNumber => 'মোবাইল নম্বর';

  @override
  String get authEmail => 'ইমেল';

  @override
  String get authCreatingAccount => 'অ্যাকাউন্ট খোলা হচ্ছে';

  @override
  String authStepOf(int step, int total) {
    return 'ধাপ $step / $total';
  }

  @override
  String get onbSkip => 'এড়িয়ে যান';

  @override
  String get onbGoHome => 'আমার হোমে যান';

  @override
  String get onbNext => 'পরবর্তী';

  @override
  String get onbGetStarted => 'শুরু করুন';

  @override
  String get onbJobsTitle => 'আপনার কাছাকাছি চাকরি, আজই';

  @override
  String get onbJobsBody => 'আপনার শহরে ফুল-টাইম ও পার্ট-টাইম চাকরি। এক ট্যাপে আবেদন করুন আর নিয়োগকর্তার সঙ্গে চ্যাট করুন।';

  @override
  String get onbLocalTitle => 'বাড়ির কাছেই দৈনিক কাজ';

  @override
  String get onbLocalBody => 'রাঁধুনি, ড্রাইভার, ইলেকট্রিশিয়ান, হেল্পার: কয়েক মিনিটে লোকাল কাজ বা কর্মী খুঁজুন।';

  @override
  String get onbSellTitle => 'কাছাকাছি কেনা-বেচা করুন';

  @override
  String get onbSellBody => 'যা আর দরকার নেই বিক্রি করুন, আর আপনার এলাকার লোকেদের কাছ থেকে ভালো ডিল খুঁজুন।';

  @override
  String get onbSafeTitle => 'নিরাপদ, আবার মজারও';

  @override
  String get onbSafeBody => 'যাচাই করা ব্যাজ দেখুন, অ্যাপের ভেতরেই চ্যাট করুন, আর প্রিমিয়ামের জন্য গেম খেলে কয়েন জিতুন।';

  @override
  String get onbWhereTitle => 'আপনি কোথায় আছেন?';

  @override
  String get onbWhereBody => 'আমরা আগে আপনার কাছাকাছি বিজ্ঞাপন ও চাকরি দেখাই। যেকোনো সময় এটি বদলাতে পারবেন।';

  @override
  String get onbSearchCity => 'আপনার শহর খুঁজুন';

  @override
  String onbNoCity(String query) {
    return '\"$query\"-এর সঙ্গে কোনো শহর মেলেনি।';
  }

  @override
  String get accMobileSaved => 'মোবাইল নম্বর সেভ হয়েছে';

  @override
  String get accEmailSaved => 'ইমেল সেভ হয়েছে';

  @override
  String get accContactIntro => 'ক্রেতা, নিয়োগকর্তা ও কর্মীরা আপনার নম্বরে যোগাযোগ করেন। যেকোনোটি দিয়ে লগ ইন করতে পারবেন।';

  @override
  String get accMobileSavedBody => 'এটি যাচাই হয়েছে এবং এখন আপনার অ্যাকাউন্টে আছে।';

  @override
  String get accEmailSavedBody => 'এটি যাচাই হয়েছে এবং এখন আপনার অ্যাকাউন্টে আছে। পরের বার এটি দিয়ে লগ ইন করুন।';

  @override
  String get accMobileNumber => 'মোবাইল নম্বর';

  @override
  String get accEmail => 'ইমেল';

  @override
  String get accNotAddedYet => 'এখনো যোগ করা হয়নি';

  @override
  String accContactVerified(String value) {
    return '$value · যাচাই করা';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · যাচাই করা নয়';
  }

  @override
  String get accChange => 'পরিবর্তন';

  @override
  String get accAddNumber => 'নম্বর যোগ করুন';

  @override
  String get accAddEmail => 'ইমেল যোগ করুন';

  @override
  String get accNewMobileNumber => 'নতুন মোবাইল নম্বর';

  @override
  String get accNewEmail => 'নতুন ইমেল';

  @override
  String accCodeNoteNumber(int n) {
    return 'আমরা এতে $n সংখ্যার একটি কোড পাঠাব। কোড না দেওয়া পর্যন্ত আপনার বর্তমান নম্বর থাকবে।';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'আমরা এতে $n সংখ্যার একটি কোড পাঠাব। কোড না দেওয়া পর্যন্ত আপনার বর্তমান ইমেল থাকবে।';
  }

  @override
  String get accSendCode => 'কোড পাঠান';

  @override
  String get accSending => 'পাঠানো হচ্ছে';

  @override
  String get accCheckNewNumber => 'আপনার নতুন নম্বর দেখুন';

  @override
  String get accCheckNewEmail => 'আপনার নতুন ইমেল দেখুন';

  @override
  String accCodeSentTo(int n, String target) {
    return 'আমরা $target-এ $n সংখ্যার একটি কোড পাঠিয়েছি।';
  }

  @override
  String get accCode => 'কোড';

  @override
  String get accVerifyAndSave => 'যাচাই করে সেভ করুন';

  @override
  String get accChecking => 'যাচাই হচ্ছে';

  @override
  String get accUseDifferentNumber => 'অন্য নম্বর ব্যবহার করুন';

  @override
  String get accUseDifferentEmail => 'অন্য ইমেল ব্যবহার করুন';

  @override
  String accResendIn(int seconds) {
    return '$seconds সেকেন্ড পরে আবার পাঠান';
  }

  @override
  String get accSendNewCode => 'নতুন কোড পাঠান';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'নিশ্চিত করতে $word লিখুন।';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'নিশ্চিত করতে $word লিখুন';
  }

  @override
  String get accDeleteForGoodQ => 'আপনার অ্যাকাউন্ট চিরতরে মুছবেন?';

  @override
  String get accDeleteForGood => 'আপনার অ্যাকাউন্ট চিরতরে মুছুন';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days দিনের', one: '$days দিনের', zero: '$days দিনের');
    return 'সব ডিভাইস থেকে আপনি লগ আউট হয়ে যাবেন। বাতিল করতে $_temp0 মধ্যে লগ ইন করুন। তারপর আর ফেরানো যাবে না।';
  }

  @override
  String get accDeleteMyAccount => 'আমার অ্যাকাউন্ট মুছুন';

  @override
  String get accDeleteScheduled => 'আপনার অ্যাকাউন্ট মুছে ফেলার জন্য নির্ধারিত হয়েছে';

  @override
  String accDeleteScheduledBody(String when) {
    return 'সব জায়গা থেকে আপনি লগ আউট হয়েছেন এবং আপনার প্রোফাইল ও পোস্ট লুকানো হয়েছে। মত বদলেছেন? $when-এর আগে লগ ইন করুন, মুছে ফেলা বাতিল হয়ে যাবে।';
  }

  @override
  String get accDeleteUndoWindowEnd => 'ফেরানোর সময়সীমা শেষ হওয়া';

  @override
  String get accGoToHomePage => 'হোম পেজে যান';

  @override
  String get accDeleteReadWhat => 'কী মুছে যাবে আর কী থাকবে পড়ে নিন';

  @override
  String get accDeleteBullet1 => 'আপনার প্রোফাইল, বিজ্ঞাপন ও লোকাল কাজের পোস্ট সঙ্গে সঙ্গে লুকানো হবে, এবং সব ডিভাইস থেকে আপনি লগ আউট হয়ে যাবেন।';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days দিনের', one: '$days দিনের', zero: '$days দিনের');
    return 'বাতিল করতে $_temp0 মধ্যে লগ ইন করুন। তারপর আর ফেরানো যাবে না।';
  }

  @override
  String get accDeleteBullet3 => 'পেইড প্ল্যানের টাকা ফেরত দেওয়া হয় না।';

  @override
  String get accYourPassword => 'আপনার পাসওয়ার্ড';

  @override
  String get accPasswordAgainEmpty => 'নতুন পাসওয়ার্ডটি আবার লিখুন।';

  @override
  String get accPasswordMismatch => 'পাসওয়ার্ড মিলছে না।';

  @override
  String get accCurrentPasswordEmpty => 'আপনার বর্তমান পাসওয়ার্ড লিখুন।';

  @override
  String get accCurrentPasswordWrong => 'এটি আপনার বর্তমান পাসওয়ার্ড নয়।';

  @override
  String get accSetPassword => 'পাসওয়ার্ড সেট করুন';

  @override
  String get accChangePassword => 'পাসওয়ার্ড বদলান';

  @override
  String accPasswordLastChanged(String ago) {
    return 'শেষ বদলানো হয়েছে $ago।';
  }

  @override
  String get accPasswordIntroChange => 'এমন পাসওয়ার্ড দিন যা আর কোথাও ব্যবহার করেন না। অন্য ডিভাইস থেকে লগ আউট হয়ে যাবে।';

  @override
  String get accPasswordIntroSet => 'আপনার ইমেল বা নম্বর আর এই পাসওয়ার্ড দিয়ে লগ ইন করুন।';

  @override
  String get accCurrentPassword => 'বর্তমান পাসওয়ার্ড';

  @override
  String get accNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get accPasswordMustDiffer => 'নতুন পাসওয়ার্ড বর্তমানটি থেকে আলাদা হতে হবে।';

  @override
  String get accTypeItAgain => 'আবার লিখুন';

  @override
  String get accForgotCurrentPassword => 'বর্তমান পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get accUpdatePassword => 'পাসওয়ার্ড আপডেট করুন';

  @override
  String get accSetPasswordButton => 'পাসওয়ার্ড সেট করুন';

  @override
  String get accStrongPasswordHas => 'শক্তিশালী পাসওয়ার্ডে থাকে';

  @override
  String accRuleMinChars(int min) {
    return 'কমপক্ষে $minটি অক্ষর';
  }

  @override
  String get accRuleNumber => 'একটি সংখ্যা';

  @override
  String get accRuleSymbol => 'একটি চিহ্ন, যেমন ! বা -';

  @override
  String get accPasswordTip => 'একটি সংখ্যা সহ তিনটি এলোমেলো শব্দ, যেমন mango-river-42, শক্তিশালী এবং মনে রাখা সহজ।';

  @override
  String get accPasswordChanged => 'পাসওয়ার্ড বদলানো হয়েছে';

  @override
  String get accPasswordChangedBody => 'পরের বার লগ ইন করার সময় নতুন পাসওয়ার্ড ব্যবহার করুন।';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আমরা অন্য $countটি ডিভাইস থেকে আপনাকে লগ আউট করেছি।',
      one: 'আমরা অন্য $countটি ডিভাইস থেকে আপনাকে লগ আউট করেছি।',
      zero: 'অন্য কোনো ডিভাইসে লগ ইন ছিল না।',
    );
    return '$_temp0';
  }

  @override
  String get accSeeWhereLoggedIn => 'কোথায় লগ ইন আছেন দেখুন';

  @override
  String accRuleDone(String label) {
    return '$label: হয়েছে';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: এখনো হয়নি';
  }

  @override
  String get accPrivacyHelpShowPhone => 'বন্ধ: ক্রেতারা শুধু চ্যাটে যোগাযোগ করবেন';

  @override
  String get accPrivacyHelpShowOnline => 'অন্যরা চ্যাটে \"অনলাইন\" দেখবেন';

  @override
  String get accPrivacyHelpPersonalisedAds => 'প্রাসঙ্গিক বিজ্ঞাপন দেখাতে আমার অ্যাক্টিভিটি ব্যবহার করুন';

  @override
  String get accPrivacyHelpSearchable => 'নিয়োগকর্তাদের সার্চে আপনার রেজিউমে দেখা যাবে';

  @override
  String get accPrivacyHelpWhatsapp => 'কোড ও আপডেট WhatsApp-এ, শুধু এটি চালু করার পরে';

  @override
  String accSavedAnnounce(String what) {
    return '$what। সেভ হয়েছে।';
  }

  @override
  String get accNotifIntro => 'কোন বিষয়ে এবং কোথায় খবর পাবেন বেছে নিন। পরিবর্তন সঙ্গে সঙ্গে সেভ হয়।';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$channel-এ $topic';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$channel-এ $topic চালু';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$channel-এ $topic বন্ধ';
  }

  @override
  String get accSafetyMessagesAlways => 'আপনার অ্যাকাউন্টের নিরাপত্তা সংক্রান্ত মেসেজ, যেমন লগ ইন কোড, সবসময় পাঠানো হয়।';

  @override
  String get accPrivacyIntro => 'অন্যরা কী দেখবেন তা ঠিক করুন। পরিবর্তন সঙ্গে সঙ্গে সেভ হয়।';

  @override
  String accOptionOn(String option) {
    return '$option চালু';
  }

  @override
  String accOptionOff(String option) {
    return '$option বন্ধ';
  }

  @override
  String get accLabelHeadline => 'একটি হেডলাইন';

  @override
  String get accLabelBio => 'আপনার সম্পর্কে কয়েক লাইন';

  @override
  String get accPhotosOpenFailed => 'আপনার ছবি খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String accPhotoType(String types) {
    return '$types ছবি ব্যবহার করুন।';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'ছবি সর্বোচ্চ $mb MB হতে পারে।';
  }

  @override
  String get accFileEmpty => 'ফাইলটি খালি।';

  @override
  String get accPhotoSaved => 'ছবি সেভ হয়েছে';

  @override
  String get accAddPhoto => 'ছবি যোগ করুন';

  @override
  String get accChangePhoto => 'ছবি পরিবর্তন করুন';

  @override
  String get accNoMobile => 'মোবাইল নম্বর নেই';

  @override
  String get accMobileVerified => 'মোবাইল যাচাই করা';

  @override
  String get accMobileNotVerified => 'মোবাইল যাচাই করা নয়';

  @override
  String get accEmailVerified => 'ইমেল যাচাই করা';

  @override
  String get accEmailNotVerified => 'ইমেল যাচাই করা নয়';

  @override
  String get accProfileUpdated => 'প্রোফাইল আপডেট হয়েছে';

  @override
  String get accPersonalDetails => 'ব্যক্তিগত বিবরণ';

  @override
  String get accFullName => 'পুরো নাম';

  @override
  String get accCity => 'শহর';

  @override
  String get accTypeYourCity => 'আপনার শহরের নাম লিখুন';

  @override
  String get accHeadline => 'হেডলাইন';

  @override
  String get accHeadlineHint => 'যেমন: ড্রাইভার, 5 বছর · পুরোনো ফোন বিক্রি করি';

  @override
  String get accHeadlineHelp => 'আপনি কী করেন, এক লাইনে। যাদের সঙ্গে চ্যাট করেন তারা দেখবেন।';

  @override
  String get accAbout => 'আপনার সম্পর্কে';

  @override
  String get accAboutHint => 'আপনার সম্পর্কে কয়েক লাইন';

  @override
  String get accUnsavedChanges => 'পরিবর্তন সেভ হয়নি';

  @override
  String get accAllChangesSaved => 'সব পরিবর্তন সেভ হয়েছে';

  @override
  String get accSaveChanges => 'পরিবর্তন সেভ করুন';

  @override
  String get accSaving => 'সেভ হচ্ছে';

  @override
  String get accAddMobileHint => 'একটি যোগ করুন যাতে ক্রেতা, নিয়োগকর্তা ও কর্মীরা আপনাকে কল করতে পারেন';

  @override
  String get accAddEmailHint => 'এটি দিয়ে লগ ইন ও আপডেট পেতে একটি যোগ করুন';

  @override
  String accDeviceOn(String browser, String system) {
    return '$system-এ $browser';
  }

  @override
  String get accLogOut => 'লগ আউট';

  @override
  String get accLoggedOutHere => 'এই ডিভাইস থেকে লগ আউট হয়েছে';

  @override
  String get accLogOutThisDeviceQ => 'এই ডিভাইস থেকে লগ আউট করবেন?';

  @override
  String accLogOutDeviceQ(String device) {
    return '$device থেকে লগ আউট করবেন?';
  }

  @override
  String get accLogOutOneBody => 'যিনি এটি ব্যবহার করছেন তাকে আবার লগ ইন করতে হবে।';

  @override
  String get accDeviceLoggedOut => 'ওই ডিভাইস থেকে লগ আউট হয়েছে।';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'অন্য $countটি ডিভাইস থেকে লগ আউট করবেন?',
      one: 'অন্য $countটি ডিভাইস থেকে লগ আউট করবেন?',
      zero: 'অন্য কোনো ডিভাইস নেই',
    );
    return '$_temp0';
  }

  @override
  String get accLogOutOthersBody => 'যারা এগুলো ব্যবহার করছেন তাদের আবার লগ ইন করতে হবে। এখানে আপনি লগ ইন থাকবেন।';

  @override
  String get accLoggedOutOthersDone => 'অন্য সব ডিভাইস থেকে লগ আউট হয়েছে।';

  @override
  String get accLogOutEverywhereQ => 'সব জায়গা থেকে লগ আউট করবেন?';

  @override
  String get accLogOutEverywhereBody => 'এটি সহ সব ডিভাইসে আবার লগ ইন করতে হবে।';

  @override
  String get accLoggedOutEverywhere => 'সব জায়গা থেকে লগ আউট হয়েছে';

  @override
  String get accSessionsIntro => 'কোনো ডিভাইস চিনতে পারছেন না? সেটি লগ আউট করে পাসওয়ার্ড বদলে নিন।';

  @override
  String get accLogOutAllOthers => 'অন্য সব ডিভাইস থেকে লগ আউট';

  @override
  String get accLogOutEverywhere => 'সব জায়গা থেকে লগ আউট';

  @override
  String get accActiveNow => 'এখন সক্রিয়';

  @override
  String accLastUsed(String ago) {
    return 'শেষ ব্যবহার $ago';
  }

  @override
  String get accThisDevice => 'এই ডিভাইস';

  @override
  String accLogOutDevice(String device) {
    return '$device থেকে লগ আউট';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins কয়েন';
  }

  @override
  String get accEarningPaused => 'আপনার অ্যাকাউন্টে আয় করা সাময়িক বন্ধ আছে।';

  @override
  String get accCheckinDuplicate => 'আজ আগেই চেক ইন করেছেন।';

  @override
  String get accCheckinNothing => 'এখন চেক ইন করে কিছু পাওয়া যাচ্ছে না।';

  @override
  String get accEarnCheckin => 'প্রতিদিন চেক ইন করুন। টানা চালিয়ে গেলে বোনাস পাবেন।';

  @override
  String get accEarnGamePlay => 'লগ ইন থাকা অবস্থায় যেকোনো গেম শেষ করুন।';

  @override
  String get accEarnGameWin => 'গেমে নতুন লেভেলে পৌঁছান, বা দৈনিক গেম খেলুন।';

  @override
  String get accEarnGameBadge => 'গেম ব্যাজ জিতুন। প্রতিটি ব্যাজে একবারই কয়েন পাবেন।';

  @override
  String get accEarnInvite => 'আপনার লিংক দিয়ে বন্ধু যোগ দিয়ে নম্বর যাচাই করলে পাবেন।';

  @override
  String get accPlay => 'খেলুন';

  @override
  String get accSeeGames => 'গেম দেখুন';

  @override
  String get accInvite => 'আমন্ত্রণ জানান';

  @override
  String get accTabEarn => 'আয় করুন';

  @override
  String get accTabHistory => 'ইতিহাস';

  @override
  String get accTabInvite => 'বন্ধুদের আমন্ত্রণ জানান';

  @override
  String get accRulesNote => 'কয়েন টাকা নয়। এগুলো ক্যাশ করা বা অন্য কাউকে পাঠানো যায় না। প্রতিটি উপায়ে দৈনিক সীমা পর্যন্ত কয়েন পাওয়া যায়।';

  @override
  String accRulesNoteExpiry(int days) {
    return 'কয়েন টাকা নয়। এগুলো ক্যাশ করা বা অন্য কাউকে পাঠানো যায় না, এবং পাওয়ার $days দিন পরে মেয়াদ শেষ হয়, পুরোনোগুলো আগে। প্রতিটি উপায়ে দৈনিক সীমা পর্যন্ত কয়েন পাওয়া যায়।';
  }

  @override
  String get accPausedBody => 'আপনার কয়েন থেকে যাবে। ভুল মনে হলে সাপোর্টে যোগাযোগ করুন।';

  @override
  String get accWaysToEarn => 'আয়ের উপায়';

  @override
  String get accNoWaysToEarn => 'এখন আয়ের কোনো উপায় নেই';

  @override
  String get accNoWaysToEarnBody => 'শীঘ্রই আবার দেখুন: কয়েন আয়ের নতুন উপায় আসছে।';

  @override
  String accYourCoinsLabel(String amount) {
    return 'আপনার কয়েন: $amount';
  }

  @override
  String get accYourCoins => 'আপনার কয়েন';

  @override
  String accEarnedTotal(String amount) {
    return 'মোট $amount আয় হয়েছে';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'টানা $days দিন', one: 'টানা $days দিন', zero: 'টানা $days দিন');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'টানা চেক ইন শুরু করুন';

  @override
  String accStreakLabel(int days, int length) {
    return 'স্ট্রিক: $length দিনের মধ্যে $days দিন';
  }

  @override
  String get accCheckinOff => 'দৈনিক চেক ইন আপাতত বন্ধ।';

  @override
  String get accCheckedInToday => 'আজ চেক ইন করা হয়েছে';

  @override
  String accCheckinButton(int coins) {
    return 'চেক ইন · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'স্ট্রিকের $day নম্বর দিনে $coins কয়েন পাবেন।';
  }

  @override
  String get accPerBadge => 'প্রতি ব্যাজে';

  @override
  String accUsedToday(int used, int cap) {
    return 'আজ $cap-এর মধ্যে $used';
  }

  @override
  String get accDoneToday => 'আজ হয়ে গেছে';

  @override
  String get accNoCoinsYet => 'এখনো কোনো কয়েন নেই';

  @override
  String get accNoCoinsYetBody => 'প্রথম কয়েন পেতে আজ চেক ইন করুন, গেম খেলুন বা বন্ধুকে আমন্ত্রণ জানান।';

  @override
  String get accCoins => 'কয়েন';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · $site টিমের পক্ষ থেকে';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return 'আপনার লিংক দিয়ে যোগ দিয়ে $days দিনের মধ্যে মোবাইল নম্বর যাচাই করা প্রতিটি বন্ধুর জন্য $coins কয়েন।';
  }

  @override
  String get accInvitePaused => 'আমন্ত্রণের রিওয়ার্ড এখন বন্ধ আছে। বন্ধুরা তবুও আপনার লিংক দিয়ে যোগ দিতে পারবেন।';

  @override
  String get accYourInvites => 'আপনার আমন্ত্রণ';

  @override
  String get accNoInvites => 'এখনো কেউ নেই। আপনার লিংক দিয়ে যোগ দেওয়া বন্ধুরা এখানে দেখা যাবে।';

  @override
  String accInviteJoined(String ago) {
    return '$ago যোগ দিয়েছেন';
  }

  @override
  String get accInviteWaiting => 'নম্বর যাচাইয়ের অপেক্ষায়';

  @override
  String accInviteShareText(String site, String link) {
    return 'আমি $site-এ আমার কাছাকাছি চাকরি, বাড়ি আর ভালো ডিল খুঁজে পাই। এটি বিনামূল্যে। আমার লিংক দিয়ে যোগ দিন: $link';
  }

  @override
  String get accLinkCopied => 'লিংক কপি হয়েছে';

  @override
  String get accCouldNotOpen => 'খোলা যায়নি। এর বদলে লিংকটি কপি করুন।';

  @override
  String accInviteCode(String code) {
    return 'কোড $code';
  }

  @override
  String get accCopied => 'কপি হয়েছে';

  @override
  String get accCopy => 'কপি';

  @override
  String accJoinMeOn(String site) {
    return '$site-এ আমার সঙ্গে যোগ দিন';
  }

  @override
  String get jobsApplyTitle => 'আবেদন করুন';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'শুধু $role অ্যাকাউন্ট আবেদন করতে পারে';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'আপনি $role হিসেবে সাইন ইন করেছেন।';
  }

  @override
  String jobsResumeType(String types) {
    return '$types ফাইল ব্যবহার করুন।';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'ফাইল সর্বোচ্চ $mb MB হতে পারে।';
  }

  @override
  String get jobsResumeEmpty => 'ফাইলটি খালি।';

  @override
  String get jobsApplicationSent => 'আবেদন পাঠানো হয়েছে';

  @override
  String get jobsAnswerThis => 'এই প্রশ্নের উত্তর দিন।';

  @override
  String get jobsResume => 'রেজিউমে';

  @override
  String jobsUploadingFile(String name) {
    return '$name আপলোড হচ্ছে';
  }

  @override
  String get jobsUploadResume => 'রেজিউমে আপলোড করুন (ঐচ্ছিক)';

  @override
  String get jobsCoverNoteName => 'একটি কভার নোট';

  @override
  String get jobsCoverNoteLabel => 'কভার নোট (ঐচ্ছিক)';

  @override
  String get jobsCoverNoteHint => 'আপনি কেন এই কাজের উপযুক্ত?';

  @override
  String get jobsSendApplication => 'আবেদন পাঠান';

  @override
  String get jobsSending => 'পাঠানো হচ্ছে';

  @override
  String get jobsYourAnswerName => 'আপনার উত্তর';

  @override
  String get jobsYes => 'হ্যাঁ';

  @override
  String get jobsNo => 'না';

  @override
  String get jobsVerifiedCompany => 'যাচাই করা কোম্পানি';

  @override
  String get jobsClosed => 'বন্ধ';

  @override
  String jobsAppliedCount(int count) {
    return '$count জন আবেদন করেছেন';
  }

  @override
  String get jobsLocation => 'অবস্থান';

  @override
  String get jobsJobType => 'চাকরির ধরন';

  @override
  String get jobsWorkMode => 'কাজের ধরন';

  @override
  String get jobsExperience => 'অভিজ্ঞতা';

  @override
  String get jobsEducation => 'শিক্ষা';

  @override
  String get jobsOpenings => 'শূন্যপদ';

  @override
  String get jobsHiring => 'নিয়োগ';

  @override
  String get jobsNoLongerTaking => 'আর আবেদন নেওয়া হচ্ছে না';

  @override
  String get jobsSkills => 'দক্ষতা';

  @override
  String get jobsAboutJob => 'চাকরি সম্পর্কে';

  @override
  String get jobsRequirements => 'প্রয়োজনীয়তা';

  @override
  String get jobsResponsibilities => 'দায়িত্ব';

  @override
  String get jobsPerks => 'আপনি কী পাবেন';

  @override
  String get jobsDocuments => 'সঙ্গে আনার কাগজপত্র';

  @override
  String get jobsDocumentsNote => 'ইন্টারভিউ বা যোগ দেওয়ার দিন দেখান। তার আগে কপি পাঠাবেন না, টাকাও দেবেন না।';

  @override
  String get jobsInterviewSteps => 'ইন্টারভিউ কীভাবে হবে';

  @override
  String get jobsBenefits => 'সুবিধা';

  @override
  String get jobsSimilarJobs => 'একই রকম চাকরি';

  @override
  String get jobsSaved => 'চাকরি সেভ হয়েছে';

  @override
  String get jobsRemovedFromSaved => 'সেভ থেকে সরানো হয়েছে';

  @override
  String get jobsRemoveFromSaved => 'সেভ থেকে সরান';

  @override
  String get jobsSaveJob => 'চাকরি সেভ করুন';

  @override
  String get jobsApplyNow => 'এখনই আবেদন করুন';

  @override
  String get jobsApplicationsClosed => 'আবেদন বন্ধ';

  @override
  String get jobsFindNext => 'আপনার পরবর্তী চাকরি খুঁজুন';

  @override
  String get jobsSearchHint => 'চাকরির পদ, দক্ষতা বা কোম্পানি';

  @override
  String get jobsClearSearch => 'সার্চ মুছুন';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি চাকরি', one: '$countটি চাকরি', zero: '$countটি চাকরি');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'কোনো চাকরি মেলেনি';

  @override
  String get jobsNoMatchBody => 'কম ফিল্টার বা অন্য কিছু দিয়ে খুঁজুন।';

  @override
  String get jobsAppsForSeekers => 'আবেদন শুধু চাকরিপ্রার্থীদের জন্য';

  @override
  String get jobsAppsForSeekersBody => 'আপনি বিজনেস অ্যাকাউন্টে সাইন ইন করেছেন। আপনার আবেদন দেখতে চাকরিপ্রার্থী অ্যাকাউন্টে লগ ইন করুন।';

  @override
  String get jobsTrackEvery => 'যত চাকরিতে আবেদন করেছেন সব ট্র্যাক করুন';

  @override
  String get jobsAll => 'সব';

  @override
  String get jobsNothingInList => 'এই তালিকায় কিছু নেই';

  @override
  String get jobsTryAnotherStage => 'অন্য ধাপ দেখুন।';

  @override
  String get jobsNoApplications => 'এখনো কোনো আবেদন নেই';

  @override
  String get jobsNoApplicationsBody => 'কোনো চাকরিতে আবেদন করুন আর প্রতিটি ধাপ এখানে দেখুন: দেখা হয়েছে, শর্টলিস্ট, ইন্টারভিউ, নিয়োগ।';

  @override
  String get jobsFindJobs => 'চাকরি খুঁজুন';

  @override
  String get jobsMyApplications => 'আমার আবেদন';

  @override
  String get jobsWithdrawQ => 'আপনার আবেদন তুলে নেবেন?';

  @override
  String jobsWithdrawBody(String title) {
    return '$title-এর জন্য আপনাকে আর বিবেচনা করা হবে না। এটি ফেরানো যাবে না।';
  }

  @override
  String get jobsKeepIt => 'রেখে দিন';

  @override
  String get jobsWithdraw => 'তুলে নিন';

  @override
  String get jobsWithdrawn => 'আবেদন তুলে নেওয়া হয়েছে';

  @override
  String get jobsRejectedNote => 'এবার নির্বাচিত হননি। নিয়োগকর্তা অন্য প্রার্থীদের নিয়ে এগিয়েছেন।';

  @override
  String get jobsWithdrewNote => 'আপনি এই আবেদনটি তুলে নিয়েছেন।';

  @override
  String jobsAppliedAgo(String ago) {
    return '$ago আবেদন করেছেন';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return '$ago আপডেট হয়েছে';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'ধাপ: $stage';
  }

  @override
  String get companyCity => 'শহর';

  @override
  String get companyTypeCity => 'শহরের নাম লিখুন';

  @override
  String companyClearFilter(String label) {
    return '$label মুছুন';
  }

  @override
  String get companyIntro => 'প্রোফাইল ও খোলা চাকরি। সরাসরি আবেদন করুন, বিনামূল্যে।';

  @override
  String get companyNameHint => 'কোম্পানির নাম';

  @override
  String get companyIndustry => 'শিল্প';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি কোম্পানি পাওয়া গেছে',
      one: '$countটি কোম্পানি পাওয়া গেছে',
      zero: 'কোনো কোম্পানি পাওয়া যায়নি',
    );
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'এখন যে কোম্পানিগুলো নিয়োগ করছে';

  @override
  String get companiesNoMatch => 'কোনো কোম্পানি মেলেনি';

  @override
  String get companiesNoneYet => 'এখনো কোনো কোম্পানি নেই';

  @override
  String get companiesNoMatchBody => 'ছোট নাম বা কম ফিল্টার দিয়ে চেষ্টা করুন।';

  @override
  String get companiesNoneYetBody => 'কোম্পানিগুলো যোগ দিলে এখানে দেখা যাবে।';

  @override
  String get companiesClearAll => 'সব ফিল্টার মুছুন';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খোলা চাকরি',
      one: '$countটি খোলা চাকরি',
      zero: '$countটি খোলা চাকরি',
    );
    return '$_temp0';
  }

  @override
  String get companyTitle => 'কোম্পানি';

  @override
  String companyCouldNotOpen(String url) {
    return '$url খোলা যায়নি';
  }

  @override
  String get companySize => 'কোম্পানির আকার';

  @override
  String get companyFounded => 'প্রতিষ্ঠিত';

  @override
  String get companyHeadquarters => 'সদর দপ্তর';

  @override
  String get companyType => 'ধরন';

  @override
  String get companyWebsite => 'ওয়েবসাইট';

  @override
  String companyJobsSummary(String open, String posted) {
    return '$open · $posted';
  }

  @override
  String companyJobsPosted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি চাকরি পোস্ট করা',
      one: '$countটি চাকরি পোস্ট করা',
      zero: '$countটি চাকরি পোস্ট করা',
    );
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return '$name সম্পর্কে';
  }

  @override
  String companyNoDescription(String name) {
    return '$name এখনো কোনো বিবরণ যোগ করেনি।';
  }

  @override
  String get companyMission => 'মিশন';

  @override
  String get companyBenefits => 'সুবিধা';

  @override
  String companyJobsAt(String name) {
    return '$name-এ চাকরি';
  }

  @override
  String get companyNoOpenJobs => 'এখন কোনো খোলা চাকরি নেই';

  @override
  String companyNoOpenJobsBody(String name) {
    return '$name-এর নতুন চাকরি এখানে এবং চাকরির পেজে দেখা যাবে।';
  }

  @override
  String get companyBrowseAllJobs => 'সব চাকরি ব্রাউজ করুন';

  @override
  String blogMinRead(int n) {
    return '$n মিনিটে পড়ুন';
  }

  @override
  String get blogAll => 'সব';

  @override
  String get blogIntro => 'চাকরি খোঁজা, টাকাপয়সা আর রোজকার কাজের টিপস।';

  @override
  String get blogSearchHint => 'ব্লগে খুঁজুন';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি পোস্ট', one: '$countটি পোস্ট', zero: '$countটি পোস্ট');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'ব্লগ';

  @override
  String get blogEmptyTitle => 'এখানে এখনো কোনো পোস্ট নেই';

  @override
  String blogEmptySearch(String q) {
    return '\"$q\"-এর জন্য কিছু নেই। ছোট শব্দ দিয়ে চেষ্টা করুন, বা কোনো ক্যাটাগরি দেখুন।';
  }

  @override
  String get blogEmptyBody => 'কোনো ক্যাটাগরি দেখুন, বা সব পোস্ট দেখুন।';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count বার পড়া', one: '$count বার পড়া', zero: '$count বার পড়া');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'সচরাচর জিজ্ঞাসিত প্রশ্ন';

  @override
  String get blogWrittenBy => 'লিখেছেন';

  @override
  String get blogReadNext => 'এরপর পড়ুন';

  @override
  String get gamesIntro => 'বিনামূল্যে ব্রেন, শব্দ, মেমরি ও কুইজ গেম। যত এগোবেন, লেভেল তত কঠিন হবে।';

  @override
  String get gamesAll => 'সব গেম';

  @override
  String get gamesTitle => 'গেমস';

  @override
  String get gamesEmptyTitle => 'এখানে এখনো কোনো গেম নেই';

  @override
  String get gamesEmptyBody => 'অন্য ক্যাটাগরি দেখুন।';

  @override
  String get gamesCoins => 'কয়েন';

  @override
  String get gamesDayStreak => 'টানা দিন';

  @override
  String get gamesPlayToday => 'ধরে রাখতে আজ খেলুন';

  @override
  String get gamesBestStreak => 'সেরা স্ট্রিক';

  @override
  String get gamesPlays => 'বার খেলা';

  @override
  String get gamesGuestPitch => 'স্ট্রিক রাখতে, কয়েন পেতে ও লিডারবোর্ডে যোগ দিতে লগ ইন করুন।';

  @override
  String gamesDaily(String date) {
    return 'দৈনিক চ্যালেঞ্জ · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count বার খেলা হয়েছে';
  }

  @override
  String gamesBest(String score) {
    return 'সেরা $score';
  }

  @override
  String get gamesGame => 'গেম';

  @override
  String get gamesSeeAll => 'সব গেম দেখুন';

  @override
  String gamesYourBest(String score) {
    return 'আপনার সেরা $score';
  }

  @override
  String get gamesNotAvailable => 'এই গেমটি এখন পাওয়া যাচ্ছে না';

  @override
  String get gamesTryAnother => 'আপাতত অন্য গেম খেলুন।';

  @override
  String get gamesPlay => 'খেলুন';

  @override
  String get gamesOpensInTab => 'অ্যাপের ভেতরে ব্রাউজার ট্যাবে খুলবে।';

  @override
  String get toolsCouldNotOpenPage => 'এই পেজটি খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get toolsTool => 'টুল';

  @override
  String get toolsSeeAll => 'সব টুল দেখুন';

  @override
  String get toolsNotAvailable => 'এই টুলটি এখন পাওয়া যাচ্ছে না';

  @override
  String get toolsNotAvailableBody => 'এটি আপডেট হচ্ছে। আপাতত অন্য টুল ব্যবহার করুন।';

  @override
  String get toolsOpen => 'টুল খুলুন';

  @override
  String get toolsAllChip => 'সব';

  @override
  String get toolsIntro => 'ক্যালকুলেটর, কনভার্টার, টেক্সট, ছবি ও ডেভেলপার টুল। সাইন আপ লাগবে না।';

  @override
  String get toolsSearchHint => 'টুল খুঁজুন, যেমন EMI বা GST';

  @override
  String get toolsMostUsed => 'সবচেয়ে বেশি ব্যবহৃত';

  @override
  String toolsResultsFor(String term) {
    return '“$term”-এর ফলাফল';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return '“$term”-এর ফলাফল · $count';
  }

  @override
  String get toolsAll => 'সব টুল';

  @override
  String toolsAllCount(int count) {
    return 'সব টুল · $count';
  }

  @override
  String get toolsTitle => 'ফ্রি টুল';

  @override
  String get toolsEmptyTitle => 'এখানে কোনো টুল নেই';

  @override
  String toolsEmptySearch(String term) {
    return '\"$term\"-এর জন্য এখনো কোনো টুল নেই। অন্য শব্দ দিয়ে চেষ্টা করুন, বা কোনো ক্যাটাগরি দেখুন।';
  }

  @override
  String get toolsEmptyBody => 'এর বদলে কোনো ক্যাটাগরি দেখুন।';

  @override
  String toolsUseCount(String count) {
    return '$count বার ব্যবহৃত';
  }

  @override
  String infoCouldNotOpen(String url) {
    return '$url খোলা যায়নি';
  }

  @override
  String get infoOfficialSource => 'সরকারি সূত্র';

  @override
  String infoGovNotice(String site) {
    return '$site একটি বেসরকারি প্ল্যাটফর্ম এবং কোনো সরকারি সংস্থার প্রতিনিধিত্ব করে না। এই তথ্য সাধারণ নির্দেশনার জন্য; সর্বশেষ নিয়মের জন্য সরকারি সূত্র দেখুন।';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'সরকারি সূত্র: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'দায়মুক্তি ও সব সরকারি সূত্র';

  @override
  String get homeSearch => 'খুঁজুন';

  @override
  String get homeNotifications => 'নোটিফিকেশন';

  @override
  String homeNotificationsUnread(int count) {
    return 'নোটিফিকেশন, $countটি না-পড়া';
  }

  @override
  String get homeGuestTitle => 'আপনার কাছাকাছি চাকরি, বাড়ি আর ডিল';

  @override
  String homeGoodMorning(String name) {
    return 'সুপ্রভাত, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'শুভ দুপুর, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'শুভ সন্ধ্যা, $name';
  }

  @override
  String get homeWhatsNew => 'আজ নতুন যা আছে দেখুন।';

  @override
  String homeWhatsNewIn(String city) {
    return 'আজ $city-এ আপনার জন্য নতুন যা আছে দেখুন।';
  }

  @override
  String get homeLatestJobs => 'সর্বশেষ চাকরি';

  @override
  String homeJobsIn(String city) {
    return '$city-এ চাকরি';
  }

  @override
  String get homeAllJobs => 'সব চাকরি';

  @override
  String get homeFreshAds => 'নতুন বিজ্ঞাপন';

  @override
  String get homeFreshAdsNear => 'আপনার কাছাকাছি নতুন বিজ্ঞাপন';

  @override
  String get homeSeeAll => 'সব দেখুন';

  @override
  String get homePickCity => 'শহর বেছে নিন';

  @override
  String get homeOneAccount => 'একটি ফ্রি অ্যাকাউন্ট';

  @override
  String get homeOneAccountBody => 'চাকরিতে আবেদন করুন, বিজ্ঞাপন সেভ করুন আর বিক্রেতাদের সঙ্গে চ্যাট করুন।';

  @override
  String get homeNothingYet => 'এখানে এখনো কিছু নেই';

  @override
  String get homeHeroLine1 => 'কাজও।';

  @override
  String get homeHeroLine2 => 'জিনিসও।';

  @override
  String get homeHeroLine3 => 'সব কাছেই।';

  @override
  String get homeHeroSub => 'আপনার কাছাকাছি চাকরি, দৈনিক কাজ আর দারুণ ডিল।';

  @override
  String get homeSearchHint => 'বাড়ি, চাকরি, গাড়ি, ফোন খুঁজুন…';

  @override
  String get homeExplore => 'ক্যাটাগরি অনুযায়ী দেখুন';

  @override
  String get homeLocalWork => 'আজকের কাজ: দৈনিক কাজ';

  @override
  String get homeAllLocalWork => 'সব লোকাল কাজ';

  @override
  String get homeTrustTitle => 'ভারতের বিশ্বস্ত লোকাল মার্কেটপ্লেস';

  @override
  String get homeTrust1Title => 'যাচাই করা মানুষ';

  @override
  String get homeTrust1 => 'যাচাই করা ফোন নম্বর ও কোম্পানি প্রতিটি পোস্টে চিহ্নিত থাকে।';

  @override
  String get homeTrust2Title => 'নম্বর শেয়ার না করেই চ্যাট';

  @override
  String get homeTrust2 => 'আগে QuikJob-এর ভেতরে কথা বলুন; চাইলে তবেই নম্বর শেয়ার করুন।';

  @override
  String get homeTrust3Title => 'পোস্ট করা সবসময় বিনামূল্যে';

  @override
  String get homeTrust3 => 'চাকরি, দৈনিক কাজ ও বিজ্ঞাপন, এক মিনিটে পোস্ট, কোনো খরচ নেই।';

  @override
  String get tfTitle => 'টু-স্টেপ ভেরিফিকেশন';

  @override
  String get tfAppBody => 'আপনার অথেনটিকেটর অ্যাপ খুলুন এবং এই অ্যাকাউন্টের জন্য দেখানো 6 সংখ্যার কোডটি লিখুন।';

  @override
  String get tfBackupBody => 'এটি চালু করার সময় সেভ করা ব্যাকআপ কোডগুলোর একটি লিখুন। প্রতিটি কোড একবারই কাজ করে।';

  @override
  String get tfAppLabel => 'অ্যাপের কোড';

  @override
  String get tfBackupLabel => 'ব্যাকআপ কোড';

  @override
  String get tfUseBackup => 'ফোন হারিয়েছেন? ব্যাকআপ কোড ব্যবহার করুন';

  @override
  String get tfUseApp => 'এর বদলে অথেনটিকেটর অ্যাপ ব্যবহার করুন';

  @override
  String get tfExpiredTitle => 'আবার সাইন ইন করুন';

  @override
  String get tfExpiredBody => 'এই সাইন-ইনে অনেক সময় লেগেছে বা অনেকবার ভুল কোড দেওয়া হয়েছে। নতুন সুযোগ পেতে আবার তথ্য দিন।';

  @override
  String get tfBackToLogin => 'লগ ইনে ফিরে যান';

  @override
  String get valSecondFactor => 'আপনার অথেনটিকেটর অ্যাপের 6 সংখ্যার কোড, বা একটি ব্যাকআপ কোড লিখুন।';

  @override
  String get valTotp => 'অ্যাপের 6 সংখ্যার কোডটি লিখুন।';

  @override
  String get tfPitch => 'প্রতিবার লগ ইনে আপনার ফোনের একটি কোড লাগবে, তাই শুধু পাসওয়ার্ড দিয়ে কেউ ঢুকতে পারবে না।';

  @override
  String get tfOnTitle => 'টু-স্টেপ ভেরিফিকেশন চালু আছে';

  @override
  String get tfOffTitle => 'টু-স্টেপ ভেরিফিকেশন বন্ধ আছে';

  @override
  String get tfOffBody => 'একটি ফ্রি অথেনটিকেটর অ্যাপ দিয়ে এটি চালু করুন। কেউ আপনার পাসওয়ার্ড জেনে গেলেও আপনার ফোন ছাড়া লগ ইন করতে পারবে না।';

  @override
  String get tfUnavailable => 'টু-স্টেপ ভেরিফিকেশন এখন পাওয়া যাচ্ছে না। অনুগ্রহ করে পরে আবার দেখুন।';

  @override
  String get tfTurnOn => 'চালু করুন';

  @override
  String get tfTurnOff => 'বন্ধ করুন';

  @override
  String get tfTurnedOff => 'টু-স্টেপ ভেরিফিকেশন বন্ধ হয়েছে।';

  @override
  String get tfAppRow => 'অথেনটিকেটর অ্যাপ';

  @override
  String tfOnSince(String when) {
    return '$when চালু করা হয়েছে। প্রতিবার লগ ইনে এর কোড চাওয়া হয়।';
  }

  @override
  String get tfBackupRow => 'ব্যাকআপ কোড';

  @override
  String tfCodesLeft(int n) {
    return '$nটি অব্যবহৃত কোড বাকি আছে।';
  }

  @override
  String get tfNoneLeft => 'কোনো কোড বাকি নেই। এখনই নতুন নিন।';

  @override
  String get tfNewCodes => 'নতুন ব্যাকআপ কোড';

  @override
  String get tfOffWarning => 'আপনার অ্যাকাউন্ট শুধু পাসওয়ার্ড বা লগ ইন কোড দিয়ে সুরক্ষিত থাকবে।';

  @override
  String get tfSetupTitle => 'আপনার অথেনটিকেটর অ্যাপ সেট আপ করুন';

  @override
  String get tfStep1 => 'একটি অথেনটিকেটর অ্যাপ ইনস্টল করুন';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator বা Authy, Play Store ও App Store-এ বিনামূল্যে।';

  @override
  String tfStep2(String site) {
    return 'অ্যাপে $site যোগ করুন';
  }

  @override
  String get tfStep2Body => 'অ্যাপটি খুলতে বোতামে ট্যাপ করুন। না খুললে, কী কপি করে অ্যাপে নিজে যোগ করুন।';

  @override
  String get tfOpenApp => 'অথেনটিকেটর অ্যাপে খুলুন';

  @override
  String get tfNoApp => 'কোনো অথেনটিকেটর অ্যাপ পাওয়া যায়নি। Play Store থেকে একটি ইনস্টল করে আবার চেষ্টা করুন।';

  @override
  String get tfKeyLabel => 'কী';

  @override
  String get tfCopyKey => 'কী কপি করুন';

  @override
  String get tfKeyCopied => 'কী কপি হয়েছে';

  @override
  String get tfStep3 => 'অ্যাপে দেখানো 6 সংখ্যার কোডটি লিখুন';

  @override
  String get tfSaveTitle => 'আপনার ব্যাকআপ কোড সেভ করুন';

  @override
  String get tfSaveBody =>
      'ফোন হারালে এই কোডগুলোর প্রতিটি দিয়ে একবার লগ ইন করা যাবে। এগুলো নিরাপদ জায়গায় রাখুন, যেমন পাসওয়ার্ড ম্যানেজার বা প্রিন্ট করা কপি। আমরা এগুলো আর দেখাব না।';

  @override
  String get tfCopyAll => 'সব কপি করুন';

  @override
  String get tfCodesCopied => 'ব্যাকআপ কোড কপি হয়েছে';

  @override
  String get tfSaved => 'আমি সেভ করেছি';

  @override
  String get tfConfirmOffTitle => 'টু-স্টেপ ভেরিফিকেশন বন্ধ করুন';

  @override
  String get tfConfirmOffBody => 'এটি আপনিই কিনা নিশ্চিত করতে, অথেনটিকেটর অ্যাপের কোড বা একটি ব্যাকআপ কোড লিখুন।';

  @override
  String get tfConfirmNewTitle => 'নতুন ব্যাকআপ কোড নিন';

  @override
  String get tfConfirmNewBody => 'আপনার পুরোনো ব্যাকআপ কোডগুলো আর কাজ করবে না। অথেনটিকেটর অ্যাপের কোড বা একটি ব্যাকআপ কোড লিখুন।';

  @override
  String get tfConfirmLabel => 'অ্যাপ কোড বা ব্যাকআপ কোড';

  @override
  String pnTitle(int percent) {
    return 'আপনার প্রোফাইল $percent% সম্পূর্ণ';
  }

  @override
  String pnNext(String step) {
    return 'এরপর: $step';
  }

  @override
  String get pnNotNow => 'এখন নয়';

  @override
  String get pnFinish => 'আপনার প্রোফাইল সম্পূর্ণ করুন';

  @override
  String get pnPhone => 'আপনার মোবাইল নম্বর যাচাই করুন';

  @override
  String get pnPhoneHint => 'ক্রেতা ও নিয়োগকর্তারা যাচাই করা নম্বরে বেশি ভরসা করেন।';

  @override
  String get pnPhoto => 'প্রোফাইল ছবি যোগ করুন';

  @override
  String get pnPhotoHint => 'মুখের ছবি থাকলে চ্যাট বেশি নিরাপদ লাগে।';

  @override
  String get pnCity => 'আপনার শহর বেছে নিন';

  @override
  String get pnCityHint => 'আমরা আগে আপনার কাছাকাছি চাকরি ও বিজ্ঞাপন দেখাই।';

  @override
  String get pnHeadline => 'একটি হেডলাইন যোগ করুন';

  @override
  String get pnHeadlineHint => 'এক লাইনে, যেমন \"ড্রাইভার, 5 বছর\"।';

  @override
  String get pnAbout => 'আপনার সম্পর্কে কয়েক লাইন লিখুন';

  @override
  String get pnAboutHint => 'আপনার কাজ, দক্ষতা বা আপনি কী বিক্রি করেন।';

  @override
  String get pnEmail => 'আপনার ইমেল যাচাই করুন';

  @override
  String get pnEmailHint => 'আপডেট পেতে ও অ্যাকাউন্টে আবার ঢুকতে।';

  @override
  String get pnPassword => 'পাসওয়ার্ড সেট করুন';

  @override
  String get pnPasswordHint => 'কোডের অপেক্ষা না করেই লগ ইন করুন।';

  @override
  String get accTabShop => 'খরচ করুন';

  @override
  String get shopTitle => 'আপনার কয়েন খরচ করুন';

  @override
  String get shopIntro => 'কয়েন দিয়ে কয়েক দিনের জন্য অ্যাপে বাড়তি সুবিধা খোলে। এগুলোর কোনো টাকার মূল্য নেই।';

  @override
  String shopBalance(String coins) {
    return 'আপনার কাছে $coins কয়েন আছে';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days দিন', one: '$days দিন', zero: '$days দিন');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price কয়েন';
  }

  @override
  String shopUse(String price) {
    return '$price কয়েন ব্যবহার করুন';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(coins, locale: localeName, other: 'আরও $coins কয়েন', one: 'আরও $coins কয়েন', zero: 'আরও $coins কয়েন');
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'এখন শপে কিছু নেই';

  @override
  String get shopEmptyBody => 'শীঘ্রই আবার দেখুন।';

  @override
  String get shopOnNow => 'এখন চালু';

  @override
  String shopAdFreeUntil(String date) {
    return '$date পর্যন্ত কোনো বিজ্ঞাপন নেই';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'বুস্ট করা: $title, $date পর্যন্ত';
  }

  @override
  String shopConfirmTitle(String price) {
    return '$price কয়েন খরচ করবেন?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$days-এর জন্য $name।';
  }

  @override
  String shopConfirmAd(String title) {
    return 'বিজ্ঞাপন: $title';
  }

  @override
  String get shopConfirmNote => 'খরচ করা কয়েন ফেরত আসে না।';

  @override
  String get shopSpend => 'কয়েন খরচ করুন';

  @override
  String shopDoneBoost(String date) {
    return 'আপনার বিজ্ঞাপন $date পর্যন্ত বুস্ট করা হয়েছে।';
  }

  @override
  String shopDoneAdFree(String date) {
    return '$date পর্যন্ত কোনো বিজ্ঞাপন নেই।';
  }

  @override
  String get shopPickAd => 'বুস্ট করার বিজ্ঞাপন বেছে নিন';

  @override
  String get shopNoLiveAds => 'কোনো লাইভ বিজ্ঞাপন নেই';

  @override
  String get shopNoLiveAdsBody => 'শুধু লাইভ বিজ্ঞাপন বুস্ট করা যায়। আগে একটি পোস্ট করুন।';

  @override
  String shopBoosting(String title) {
    return 'বুস্ট হচ্ছে: $title';
  }

  @override
  String get shopPickAnother => 'অন্যটি বেছে নিন';

  @override
  String get adsBoost => 'বুস্ট';

  @override
  String adsBoostedUntil(String date) {
    return '$date পর্যন্ত বুস্ট করা';
  }

  @override
  String get adsFeatured => 'ফিচার্ড';

  @override
  String accSpentAgo(String ago) {
    return 'শপে খরচ · $ago';
  }

  @override
  String get alertsJobTitle => 'চাকরির অ্যালার্ট';

  @override
  String get alertsAdTitle => 'সেভ করা সার্চ';

  @override
  String get alertsCreate => 'অ্যালার্ট তৈরি করুন';

  @override
  String get alertsSaveSearch => 'সার্চ সেভ করুন';

  @override
  String get alertsCreateJobTitle => 'চাকরির অ্যালার্ট তৈরি করুন';

  @override
  String get alertsSaveSearchTitle => 'এই সার্চটি সেভ করুন';

  @override
  String get alertsJobHint => 'এই ফিল্টারের সঙ্গে নতুন চাকরি মিললে আমরা আপনাকে জানাব।';

  @override
  String get alertsAdHint => 'এই সার্চের সঙ্গে নতুন বিজ্ঞাপন মিললে আমরা আপনাকে জানাব।';

  @override
  String get alertsNameLabel => 'নাম';

  @override
  String get alertsNameField => 'একটি নাম';

  @override
  String get alertsHowOftenLabel => 'কত ঘন ঘন';

  @override
  String get alertsJobCreated => 'চাকরির অ্যালার্ট তৈরি হয়েছে';

  @override
  String get alertsSearchSaved => 'সার্চ সেভ হয়েছে';

  @override
  String get alertsAllJobs => 'সব চাকরি';

  @override
  String get alertsAllAds => 'সব বিজ্ঞাপন';

  @override
  String get alertsForSeekers => 'চাকরির অ্যালার্ট শুধু চাকরিপ্রার্থীদের জন্য';

  @override
  String get alertsForSeekersBody => 'আপনি বিজনেস অ্যাকাউন্টে সাইন ইন করেছেন। চাকরির অ্যালার্ট পেতে চাকরিপ্রার্থী অ্যাকাউন্টে লগ ইন করুন।';

  @override
  String get alertsJobEmpty => 'এখনো কোনো চাকরির অ্যালার্ট নেই';

  @override
  String get alertsJobEmptyBody => 'চাকরি খুঁজুন, তারপর “অ্যালার্ট তৈরি করুন”-এ ট্যাপ করুন। নতুন চাকরি মিললে আমরা জানাব।';

  @override
  String get alertsAdEmpty => 'কোনো সেভ করা সার্চ নেই';

  @override
  String get alertsAdEmptyBody => 'বিজ্ঞাপন খুঁজুন, তারপর “সার্চ সেভ করুন”-এ ট্যাপ করুন। নতুন কিছু মিললে আমরা জানাব।';

  @override
  String get alertsSearchAds => 'বিজ্ঞাপন খুঁজুন';

  @override
  String alertsLastSent(String date) {
    return 'শেষ অ্যালার্ট $date';
  }

  @override
  String alertsSavedOn(String date) {
    return '$date সেভ করা';
  }

  @override
  String alertsOnFor(String name) {
    return '$name-এর অ্যালার্ট';
  }

  @override
  String alertsDelete(String name) {
    return '$name মুছুন';
  }

  @override
  String alertsDeleteQ(String name) {
    return '“$name” মুছবেন?';
  }

  @override
  String get alertsDeleteBody => 'এর জন্য আর অ্যালার্ট পাবেন না।';

  @override
  String get alertsDeleted => 'মুছে ফেলা হয়েছে';

  @override
  String get alertsJobMatches => 'মিলে যাওয়া চাকরি';

  @override
  String get alertsAdMatches => 'মিলে যাওয়া বিজ্ঞাপন';

  @override
  String get alertsNoMatches => 'এখন কিছু মিলছে না';

  @override
  String get alertsNoMatchesBody => 'নতুন কিছু এলে আমরা আপনাকে জানাব।';

  @override
  String get jobsNeverPay => 'চাকরি পেতে কখনো টাকা দেবেন না। আসল নিয়োগকর্তারা ফি, ডিপোজিট বা ইউনিফর্মের টাকা চান না।';

  @override
  String get gamesEarnTitle => 'খেলুন আর কয়েন জিতুন';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return 'প্রতিটি গেম শেষ করলে +$coins কয়েন (দিনে সর্বোচ্চ $capটি গেম)';
  }

  @override
  String gamesEarnWin(String coins) {
    return 'নতুন লেভেল বা দৈনিক চ্যালেঞ্জে +$coins কয়েন';
  }

  @override
  String get gamesEarnBadge => 'ব্যাজ জিতলে বাড়তি কয়েন';

  @override
  String get gamesEarnSpend => 'কয়েন টাকা নয়। অ্যাপে বিজ্ঞাপন-মুক্ত সময় ও বিজ্ঞাপন বুস্ট করতে এগুলো ব্যবহার করুন।';

  @override
  String get gamesEarnShop => 'কয়েন দিয়ে কী পাবেন';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins কয়েন';
  }

  @override
  String get toolsBreakTitle => 'একটু বিরতি নিন: একটি গেম খেলুন';

  @override
  String get toolsBreakTitleEarn => 'একটু বিরতি নিন: গেম খেলুন আর কয়েন জিতুন';

  @override
  String get toolsBreakBody => 'ছোট শব্দ, মেমরি ও ব্রেন গেম।';

  @override
  String get bannerAdLabel => 'বিজ্ঞাপন';

  @override
  String get accountVerification => 'যাচাই';

  @override
  String get accountReviews => 'রিভিউ';

  @override
  String get accountFeedback => 'মতামত পাঠান';

  @override
  String get verifyIntro => 'আমাদের টিম আপনার নথি দেখে তারপর যাচাইকৃত চিহ্ন যোগ করে।';

  @override
  String get verifyNoneTitle => 'আপনার অ্যাকাউন্টের জন্য এখনও কোনো যাচাই নেই';

  @override
  String get verifyNoneText => 'আগে একটি বিজ্ঞাপন বা লোকাল জব পোস্ট করুন। তারপর এখানে পরিচয় যাচাই চাইতে পারবেন।';

  @override
  String get verifyCompanyFirst => 'আগে আপনার কোম্পানি তৈরি করুন। তারপর এখানে তার কাগজ পাঠাতে পারবেন।';

  @override
  String get verifyCreateCompany => 'কোম্পানি তৈরি করুন';

  @override
  String get verifyIdentityHint => 'আপনার বিজ্ঞাপন ও লোকাল জবে আপনার নামের পাশে একটি চিহ্ন দেখায়।';

  @override
  String verifyCompanyHint(String name) {
    return '$name এর জন্য যাচাইকৃত চিহ্ন দেখায়।';
  }

  @override
  String get verifySend => 'নথি পাঠান';

  @override
  String get verifyAgain => 'আবার পাঠান';

  @override
  String get verifyWithdraw => 'ফেরত নিন';

  @override
  String get verifyWithdrawQ => 'এই অনুরোধ ফেরত নেবেন?';

  @override
  String get verifyWithdrawText => 'আপনার নথি এখনই মুছে যাবে। পরে আবার পাঠাতে পারবেন।';

  @override
  String verifyNumberEnd(String end) {
    return 'নম্বরের শেষে $end';
  }

  @override
  String get verifyDocType => 'কোন নথি?';

  @override
  String get verifyNumber => 'নথিতে লেখা নম্বর';

  @override
  String get verifyFiles => 'নথির ছবি বা PDF';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, প্রতিটি সর্বোচ্চ $mb MB';
  }

  @override
  String get verifyAdd => 'ফাইল যোগ করুন';

  @override
  String get verifyUploading => 'আপলোড হচ্ছে';

  @override
  String verifyRemove(String name) {
    return '$name সরান';
  }

  @override
  String get verifyNoAadhaar => 'আধার কার্ড পাঠাবেন না। আমরা তা গ্রহণ করি না।';

  @override
  String get verifyPrivate => 'শুধু আমাদের যাচাই টিম, শুধু এই যাচাইয়ের জন্য আপনার নথি খুলতে পারে, আর প্রতিবার খোলা রেকর্ড হয়।';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'উত্তরের $n দিন পরে আমরা সেগুলি মুছে ফেলি এবং শুধু নম্বরের শেষ অক্ষরগুলি রাখি।',
      one: 'উত্তরের $n দিন পরে আমরা সেগুলি মুছে ফেলি এবং শুধু নম্বরের শেষ অক্ষরগুলি রাখি।',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'আমার তথ্য যাচাই করতে $site এই নথিগুলি ব্যবহার করবে, এতে আমি রাজি।';
  }

  @override
  String get verifySubmit => 'যাচাইয়ের জন্য পাঠান';

  @override
  String get verifySent => 'পাঠানো হয়েছে। আমাদের উত্তর নোটিফিকেশনে পাবেন।';

  @override
  String get verifyBadge => 'পরিচয় যাচাইকৃত';

  @override
  String reviewScore(int n) {
    return '৫-এর মধ্যে $n';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি রিভিউ', one: '$nটি রিভিউ');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'আরও রিভিউ এলে গড় দেখানো হবে।';

  @override
  String get reviewNone => 'এখনও কোনো রিভিউ নেই';

  @override
  String get reviewWrite => 'রিভিউ লিখুন';

  @override
  String get reviewEdit => 'আপনার রিভিউ বদলান';

  @override
  String get reviewDelete => 'রিভিউ মুছুন';

  @override
  String get reviewDeleteQ => 'এই রিভিউ মুছবেন?';

  @override
  String get reviewDeleteText => 'লোকেরা যে পাতায় পড়ে সেখান থেকেও এটি সরে যাবে।';

  @override
  String get reviewStars => 'আপনার রেটিং';

  @override
  String get reviewHeading => 'শিরোনাম';

  @override
  String get reviewText => 'আপনার রিভিউ';

  @override
  String get reviewHintCompany => 'সেখানে আবেদন বা কাজ করা কেমন ছিল? নাম ও ফোন নম্বর লিখবেন না।';

  @override
  String get reviewHintSeller => 'জিনিসটি কি বর্ণনার মতো ছিল, লেনদেন কি ঠিকঠাক ছিল? ফোন নম্বর লিখবেন না।';

  @override
  String get reviewRelation => 'এই কোম্পানিকে কীভাবে চেনেন?';

  @override
  String get reviewSend => 'রিভিউ পাঠান';

  @override
  String get reviewSentCheck => 'ধন্যবাদ। দেখানোর আগে আমাদের টিম এটি পড়ে।';

  @override
  String get reviewSentLive => 'ধন্যবাদ। আপনার রিভিউ এখন দেখা যাচ্ছে।';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন পর্যন্ত এটি বদলাতে পারবেন।',
      one: '$n দিন পর্যন্ত এটি বদলাতে পারবেন।',
    );
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'আপনার নাম দেখানো হয় না।';

  @override
  String get reviewShortName => 'শুধু আপনার প্রথম নাম ও একটি অক্ষর দেখানো হয়।';

  @override
  String get reviewAnswerCompany => 'কোম্পানির উত্তর';

  @override
  String get reviewAnswerSeller => 'বিক্রেতার উত্তর';

  @override
  String get reviewAnswer => 'উত্তর দিন';

  @override
  String get reviewYourAnswer => 'আপনার উত্তর';

  @override
  String get reviewAnswerHint => 'একবার উত্তর দিতে পারবেন। দেখানোর আগে আমাদের টিম এটি পড়ে।';

  @override
  String get reviewReport => 'অভিযোগ করুন';

  @override
  String get reviewReportTitle => 'এই রিভিউতে কী সমস্যা?';

  @override
  String get reviewNote => 'আরও বলুন';

  @override
  String get reviewReported => 'ধন্যবাদ। আমাদের টিম এটি দেখবে।';

  @override
  String get reviewWhoCompany => 'যাঁরা এই কোম্পানিতে আবেদন করেছেন তাঁরা রিভিউ লিখতে পারেন।';

  @override
  String get reviewWhoSeller => 'বিক্রেতা যাঁদের ক্রেতা হিসেবে নিশ্চিত করেছেন তাঁরা রিভিউ লিখতে পারেন।';

  @override
  String get reviewIntro => 'আপনার লেখা রিভিউ, আর আপনার বা আপনার কোম্পানি সম্পর্কে রিভিউ।';

  @override
  String get reviewToWrite => 'লেনদেন কেমন ছিল?';

  @override
  String reviewBought(String title) {
    return 'আপনি $title কিনেছেন';
  }

  @override
  String get reviewWritten => 'আপনার লেখা রিভিউ';

  @override
  String get reviewReceived => 'আপনার সম্পর্কে রিভিউ';

  @override
  String get reviewWrittenNone => 'কোনো কোম্পানির চাকরিতে আবেদনের পরে তার, আর লেনদেনের পরে বিক্রেতার রিভিউ লিখতে পারবেন।';

  @override
  String get reviewReceivedNone => 'আপনার বা আপনার কোম্পানির অনুমোদিত রিভিউ এখানে দেখা যাবে।';

  @override
  String get reviewMore => 'আরও রিভিউ';

  @override
  String get feedbackIntro => 'কী ভালো আর কী নয় আমাদের বলুন। শুধু আমাদের টিম এটি পড়ে।';

  @override
  String feedbackStars(String site) {
    return '$site আপনার কেমন লাগে?';
  }

  @override
  String get feedbackText => 'আপনার কথা';

  @override
  String get feedbackThanks => 'ধন্যবাদ। আমাদের টিম প্রতিটি বার্তা পড়ে।';

  @override
  String get soldWho => 'কে কিনেছেন? তিনি তারপর লেনদেনের রিভিউ লিখতে পারবেন।';

  @override
  String get soldSkip => 'আমি বলতে চাই না';

  @override
  String get valAadhaar => 'এটি আধার নম্বর মনে হচ্ছে। আমরা আধার গ্রহণ করি না। অন্য নথি দিন।';

  @override
  String get valDocNumber => 'নথিতে যেমন আছে তেমন নম্বর লিখুন।';

  @override
  String get valDocType => 'যে নথি পাঠাচ্ছেন তা বেছে নিন।';

  @override
  String get valDocFiles => 'নথির ছবি বা PDF যোগ করুন।';

  @override
  String get valDocConsent => 'আগে যাচাইয়ে সম্মতি দিন।';

  @override
  String get valStars => '১ থেকে ৫ তারা বেছে নিন।';

  @override
  String get valRelation => 'এই কোম্পানিকে কীভাবে চেনেন বেছে নিন।';

  @override
  String get valReviewReason => 'কারণ বেছে নিন।';

  @override
  String get valReviewWrong => 'কী সমস্যা তা বলুন।';

  @override
  String valTooShort(int n) {
    return 'কমপক্ষে $nটি অক্ষর লিখুন।';
  }

  @override
  String get accountLimits => 'অ্যাকাউন্টে বিধিনিষেধ';

  @override
  String get limitsIntro => 'আমাদের টিম আপনার অ্যাকাউন্টে কী বন্ধ রেখেছে, কেন, আর কতদিন।';

  @override
  String get limitsNone => 'কোনো বিধিনিষেধ নেই';

  @override
  String get limitsNoneText => 'আপনি আগের মতোই পোস্ট, মেসেজ আর আবেদন করতে পারেন।';

  @override
  String get limitsPaused => 'বন্ধ রাখা হয়েছে';

  @override
  String limitsUntil(String date) {
    return '$date পর্যন্ত';
  }

  @override
  String get limitsUntilLifted => 'আমাদের টিম তুলে না নেওয়া পর্যন্ত';

  @override
  String limitsEndedOn(String date) {
    return '$date শেষ হয়েছে';
  }

  @override
  String get limitsWhy => 'কারণ';

  @override
  String get limitsTeam => 'আমাদের টিমের কথা';

  @override
  String get limitsAppealTitle => 'আপিল করুন';

  @override
  String get limitsAppealHint => 'প্রতিটি বিধিনিষেধে একবার আপিল করা যায়। কী হয়েছিল নিজের ভাষায় লিখুন।';

  @override
  String get limitsAppealLabel => 'আপনার আপিল';

  @override
  String get limitsSend => 'আপিল পাঠান';

  @override
  String get limitsSent => 'আপিল পাঠানো হয়েছে। আমাদের টিম পড়ে এখানেই উত্তর দেবে।';

  @override
  String get limitsAnswer => 'আমাদের উত্তর';

  @override
  String get limitsBanner => 'আপনার অ্যাকাউন্টে কিছু জিনিস বন্ধ রাখা হয়েছে।';

  @override
  String get limitsBannerLink => 'কারণ দেখুন ও আপিল করুন';

  @override
  String get coursesTitle => 'এই দক্ষতাগুলো শিখুন';

  @override
  String get coursesAll => 'সব কোর্স';

  @override
  String get coursesOpen => 'কোর্স দেখুন';

  @override
  String get coursesFree => 'ফ্রি';

  @override
  String get coursesPaidLink => 'পেইড লিংক: যোগ দিলে আমাদের আয় হতে পারে';

  @override
  String gateMore(String count) {
    return 'আরও $count';
  }

  @override
  String get festivalSee => 'বিস্তারিত দেখুন';

  @override
  String festivalCoins(String times) {
    return 'এখন চেক-ইন আর গেমে $times গুণ কয়েন মিলছে।';
  }

  @override
  String moveTitle(String city) {
    return '$city যাচ্ছেন?';
  }

  @override
  String get moveBody => 'সেখানকার চালু বিজ্ঞাপন, গুছিয়ে বসতে কাজে লাগবে।';

  @override
  String get moveRooms => 'ঘর ও বাড়ি';

  @override
  String get moveBikes => 'বাইক';

  @override
  String get moveFurniture => 'ফার্নিচার';

  @override
  String get ljWorkAgree => 'একটি দিন ঠিক করুন';

  @override
  String get ljWorkAgreeHint => 'দুজনেই রাজি হলে তবেই এটি করুন। সেই দিনের পরে দুজনেই জানাতে পারবেন কাজ কেমন হলো।';

  @override
  String get ljWorkDay => 'কাজের দিন';

  @override
  String get ljWorkSaveDay => 'দিনটি সেভ করুন';

  @override
  String ljWorkAgreed(String date) {
    return 'ঠিক করা দিন: $date';
  }

  @override
  String get ljWorkHow => 'কেমন হলো?';

  @override
  String get ljWorkCame => 'কাজ হয়েছে';

  @override
  String get ljWorkNoShow => 'অন্যজন আসেননি';

  @override
  String get ljWorkNotPaid => 'আমি টাকা পাইনি';

  @override
  String get ljWorkNote => 'কী হয়েছিল? (ঐচ্ছিক)';

  @override
  String get ljWorkSend => 'পাঠান';

  @override
  String ljWorkYouSaid(String what) {
    return 'আপনি বলেছেন: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name বলেছেন: $what';
  }

  @override
  String get ljWorkAboutCame => 'কাজ হয়েছে';

  @override
  String get ljWorkAboutNoShow => 'আপনি আসেননি';

  @override
  String get ljWorkAboutNotPaid => 'তিনি টাকা পাননি';

  @override
  String get ljWorkWrong => 'এটা ঠিক নয়';

  @override
  String get ljWorkWrongLabel => 'আসলে কী হয়েছিল?';

  @override
  String ljWorkWrongHint(String date) {
    return 'আপনি $date পর্যন্ত একবার আপত্তি জানাতে পারেন। আমাদের টিম দুজনের লেখাই পড়ে।';
  }

  @override
  String get ljWorkOpen => 'এখনও কিছু ঠিক হয়নি।';

  @override
  String get ljWorkObjected => 'আমাদের টিম এটি দেখছে।';

  @override
  String get ljWorkUpheld => 'আমাদের টিম এই অভিযোগ মেনে নিয়েছে।';

  @override
  String get ljWorkOverturned => 'আমাদের টিম এই অভিযোগ মানেনি।';

  @override
  String ljWorkReason(String text) {
    return 'কারণ: $text';
  }

  @override
  String get adsMayBeGone => 'হয়তো আর নেই';

  @override
  String get adsMayBeGoneNote => 'মালিক কিছুদিন উত্তর দেননি। যাওয়ার আগে জিজ্ঞাসা করুন।';

  @override
  String get adsStillAsk => 'এটি কি এখনও আছে? লোকে আপনাকে লিখেছেন কিন্তু উত্তর পাননি।';

  @override
  String get adsStillYes => 'হ্যাঁ, এখনও আছে';

  @override
  String get ljInterestedJobs => 'যে কাজগুলোতে আমি আগ্রহী';

  @override
  String get ljInterestedJobsNone => 'আপনি এখনো আগ্রহ জানাননি';

  @override
  String get ljInterestedJobsHow => 'কোনো কাজে “আমি আগ্রহী”-তে ট্যাপ করুন, পোস্টকারী আপনার নম্বর পাবেন। সেই কাজগুলো এখানে দেখা যাবে।';

  @override
  String get bannerSponsored => 'স্পনসর করা';

  @override
  String get plansTitle => 'আপনার প্ল্যান';

  @override
  String plansUntil(String day) {
    return '$day পর্যন্ত';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start থেকে $end পর্যন্ত';
  }

  @override
  String plansCompany(String name) {
    return '$name-এর জন্য';
  }

  @override
  String plansAds(int count) {
    return 'প্রতিটি বিভাগে আরও $countটি বিনামূল্যের বিজ্ঞাপন';
  }

  @override
  String plansLocalJobs(int count) {
    return 'আরও $countটি বিনামূল্যের লোকাল কাজ';
  }

  @override
  String plansJobsDay(int count) {
    return 'দিনে আরও $countটি চাকরির পোস্ট';
  }

  @override
  String get plansNoAds => 'কোনো বিজ্ঞাপন দেখাবে না';

  @override
  String get cpTitle => 'ক্যারিয়ার প্রোফাইল';

  @override
  String get cpForSeekers => 'ক্যারিয়ার প্রোফাইল চাকরিপ্রার্থীদের জন্য';

  @override
  String get cpForSeekersBody => 'আপনি ব্যবসায়িক অ্যাকাউন্টে লগ ইন করেছেন। ক্যারিয়ার প্রোফাইল বানাতে চাকরিপ্রার্থীর অ্যাকাউন্টে লগ ইন করুন।';

  @override
  String cpPercent(int percent) {
    return 'আপনার ক্যারিয়ার প্রোফাইল $percent% সম্পূর্ণ';
  }

  @override
  String get cpCompleteBody => 'নিয়োগকর্তারা দরকারি সব দেখতে পান।';

  @override
  String get cpIncompleteBody => 'নিচের অংশগুলো যোগ করুন, যাতে নিয়োগকর্তারা আপনাকে ভালো বুঝতে পারেন।';

  @override
  String get cpCompleteProfile => 'প্রোফাইল সম্পূর্ণ করুন';

  @override
  String get cpEditProfile => 'প্রোফাইল বদলান';

  @override
  String get cpFinish => 'আপনার ক্যারিয়ার প্রোফাইল শেষ করুন';

  @override
  String get cpStepResume => 'রিজিউমে';

  @override
  String get cpStepSkills => 'দক্ষতা';

  @override
  String get cpStepExperience => 'কাজের অভিজ্ঞতা';

  @override
  String get cpStepEducation => 'শিক্ষা';

  @override
  String get cpStepPreference => 'আপনি যে চাকরি চান';

  @override
  String get cpStepSalary => 'প্রত্যাশিত বেতন';

  @override
  String get cpStepNotice => 'নোটিস পিরিয়ড';

  @override
  String get cpSaved => 'সেভ হয়েছে';

  @override
  String get cpDeleted => 'মুছে ফেলা হয়েছে';

  @override
  String cpDeleteQ(String name) {
    return '$name মুছবেন?';
  }

  @override
  String get cpDeleteBody => 'এটি আপনার ক্যারিয়ার প্রোফাইল থেকে সরে যাবে।';

  @override
  String cpListFull(int max) {
    return 'সীমা পূর্ণ: এখানে $maxটি পর্যন্ত রাখা যায়।';
  }

  @override
  String get cpResume => 'সেভ করা রিজিউমে';

  @override
  String get cpResumeNone => 'এখনও কোনো রিজিউমে সেভ নেই। এখানে একটি সেভ করুন এবং প্রতিটি আবেদনে ব্যবহার করুন।';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types ফাইল, $mb MB পর্যন্ত।';
  }

  @override
  String get cpUploadResume => 'রিজিউমে আপলোড করুন';

  @override
  String get cpResumeReplace => 'রিজিউমে বদলান';

  @override
  String get cpResumeSaved => 'রিজিউমে সেভ হয়েছে';

  @override
  String get cpResumeDeleted => 'রিজিউমে মুছে ফেলা হয়েছে';

  @override
  String get cpResumeDeleteQ => 'সেভ করা রিজিউমে মুছবেন?';

  @override
  String get cpResumeDeleteBody => 'যেসব নিয়োগকর্তাকে আপনি আবেদন পাঠিয়েছেন, তাঁরা পাওয়া কপিটি এখনও খুলতে পারবেন।';

  @override
  String get cpFilesOpenFailed => 'আপনার ফাইল খোলা গেল না। আবার চেষ্টা করুন।';

  @override
  String get cpSkills => 'দক্ষতা';

  @override
  String cpSkillsCount(int count, int max) {
    return '$maxটির মধ্যে $countটি যোগ হয়েছে';
  }

  @override
  String get cpAddSkill => 'দক্ষতা যোগ করুন';

  @override
  String get cpSkillSearch => 'দক্ষতা লিখুন, যেমন Excel বা ড্রাইভিং';

  @override
  String get cpSkillsFull => 'দক্ষতার সীমা পূর্ণ';

  @override
  String cpRemoveSkill(String name) {
    return '$name সরান';
  }

  @override
  String get cpExperience => 'কাজের অভিজ্ঞতা';

  @override
  String get cpFresher => 'আমি ফ্রেশার';

  @override
  String get cpFresherHelp => 'এখনও কাজের অভিজ্ঞতা নেই। এটি চালু করুন, নিয়োগকর্তারা জানবেন।';

  @override
  String get cpAddExperience => 'কাজের অভিজ্ঞতা যোগ করুন';

  @override
  String get cpEditExperience => 'কাজের অভিজ্ঞতা বদলান';

  @override
  String get cpJobTitle => 'পদের নাম';

  @override
  String get cpJobTitleHint => 'যেমন সেলস এক্সিকিউটিভ';

  @override
  String get cpValJobTitle => 'পদের নাম';

  @override
  String get cpCompany => 'কোম্পানি';

  @override
  String get cpValCompany => 'কোম্পানির নাম';

  @override
  String get cpStarted => 'শুরু';

  @override
  String get cpLeft => 'ছেড়েছেন';

  @override
  String get cpMonth => 'মাস';

  @override
  String get cpYear => 'বছর';

  @override
  String get cpWorkHereNow => 'আমি এখন এখানেই কাজ করি';

  @override
  String get cpPresent => 'এখন পর্যন্ত';

  @override
  String get cpWhatYouDid => 'সেখানে আপনি কী কাজ করেছেন';

  @override
  String get cpWhatYouDidHint => 'আপনার কাজ, টুল ও ফলাফল';

  @override
  String get cpValWhatYouDid => 'কাজের বিবরণ';

  @override
  String get cpPickMonth => 'মাস বেছে নিন।';

  @override
  String get cpStartFuture => 'শুরু ভবিষ্যতের হতে পারে না।';

  @override
  String get cpEndMissing => 'যে মাসে ছেড়েছেন সেটি বেছে নিন, অথবা \"আমি এখন এখানেই কাজ করি\" চালু করুন।';

  @override
  String get cpEndBeforeStart => 'শেষ শুরুর আগে হতে পারে না।';

  @override
  String get cpEndFuture => 'শেষ ভবিষ্যতের হতে পারে না।';

  @override
  String get cpEducation => 'শিক্ষা';

  @override
  String get cpEducationNone => 'আগে আপনার সর্বোচ্চ শিক্ষা যোগ করুন।';

  @override
  String get cpAddEducation => 'শিক্ষা যোগ করুন';

  @override
  String get cpEditEducation => 'শিক্ষা বদলান';

  @override
  String get cpLevel => 'স্তর';

  @override
  String get cpPickLevel => 'আপনার স্তর বেছে নিন।';

  @override
  String get cpCourse => 'কোর্স বা ডিগ্রি';

  @override
  String get cpCourseHint => 'যেমন B.Com বা ITI ইলেকট্রিশিয়ান';

  @override
  String get cpValCourse => 'কোর্স বা ডিগ্রি';

  @override
  String get cpInstitution => 'স্কুল বা কলেজ';

  @override
  String get cpValInstitution => 'স্কুল বা কলেজের নাম';

  @override
  String get cpEndYear => 'শেষের বছর';

  @override
  String get cpEndYearHelp => 'এখনও পড়লে ফাঁকা রাখুন।';

  @override
  String get cpYearBad => 'বছর লিখুন।';

  @override
  String get cpYearTooOld => '১৯৫০-এর পরের বছর লিখুন।';

  @override
  String get cpYearTooFar => 'এই বছরটি অনেক দূরের।';

  @override
  String get cpStudying => 'এখনও পড়ছেন';

  @override
  String get cpPreferences => 'আপনি যে চাকরি চান';

  @override
  String cpPreferencesIntro(int max) {
    return '$maxটি পর্যন্ত যোগ করুন। কোনোটি থামাতে বন্ধ করুন।';
  }

  @override
  String get cpAddPreference => 'চাওয়া চাকরি যোগ করুন';

  @override
  String get cpEditPreference => 'চাওয়া চাকরি বদলান';

  @override
  String get cpWantedJob => 'কোন চাকরি চান';

  @override
  String get cpWantedJobHint => 'যেমন ডেলিভারি ড্রাইভার';

  @override
  String get cpValWantedJob => 'চাওয়া চাকরি';

  @override
  String get cpAnyCity => 'যেকোনো শহর';

  @override
  String get cpPreferenceActive => 'এখন এটিই খুঁজছি';

  @override
  String get cpPayNotice => 'বেতন ও যোগদান';

  @override
  String get cpExpectedSalary => 'মাসিক প্রত্যাশিত বেতন';

  @override
  String get cpExpectedSalaryHelp => 'জানাতে না চাইলে ফাঁকা রাখুন।';

  @override
  String get cpSalaryTooBig => 'এই পরিমাণ খুব বেশি।';

  @override
  String get cpNotice => 'নোটিস পিরিয়ড';

  @override
  String get cpVisibility => 'কে আপনাকে খুঁজে পাবে';

  @override
  String get cpVisibleSwitch => 'নিয়োগকর্তাদের আমার প্রোফাইল দেখান';

  @override
  String get cpVisibleHelp =>
      'চালু থাকলে প্রার্থী খোঁজা নিয়োগকর্তারা আপনার ক্যারিয়ার প্রোফাইল দেখতে পারেন। আপনার ফোন নম্বর ও ইমেল লুকানো থাকে। শুরুতে বন্ধ থাকে।';

  @override
  String get cpUseSavedResume => 'আমার সেভ করা রিজিউমে ব্যবহার করুন';

  @override
  String get cpUploadNewResume => 'নতুন একটি আপলোড করুন';

  @override
  String get dashTitle => 'আমার ড্যাশবোর্ড';

  @override
  String get dashLine => 'এক নজরে আপনার চাকরি খোঁজা';

  @override
  String get dashApplications => 'আবেদন';

  @override
  String get dashInProgress => 'চলছে';

  @override
  String get dashInterviews => 'ইন্টারভিউ';

  @override
  String get dashOffers => 'অফার';

  @override
  String get dashAlerts => 'চাকরির অ্যালার্ট';

  @override
  String get dashRecentApplications => 'সাম্প্রতিক আবেদন';

  @override
  String get dashSeeAll => 'সব দেখুন';

  @override
  String get dashNoSaved => 'কোনো চাকরিতে বুকমার্ক চাপুন, সেটি এখানে থাকবে।';

  @override
  String get dashVisible => 'নিয়োগকর্তারা আপনার প্রোফাইল খুঁজে পান';

  @override
  String get dashHidden => 'আপনার প্রোফাইল নিয়োগকর্তাদের থেকে লুকানো';

  @override
  String get authOr => 'অথবা';

  @override
  String get authContinueGoogle => 'Google দিয়ে চালিয়ে যান';

  @override
  String get authContinueLinkedIn => 'LinkedIn দিয়ে চালিয়ে যান';

  @override
  String get authEmailLink => 'আমাকে সাইন-ইন লিংক ইমেল করুন';

  @override
  String get authEmailLinkHint => 'আমরা একটি লিংক পাঠাই যা একবার আপনাকে সাইন ইন করায়। পাসওয়ার্ড লাগবে না।';

  @override
  String get authSendLink => 'লিংক পাঠান';

  @override
  String get authLinkSent => 'আপনার ইমেল দেখুন';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'যদি $email দিয়ে কোনো অ্যাকাউন্ট থাকে, সাইন-ইন লিংক আসছে। এটি একবার, $minutes মিনিটের জন্য কাজ করবে।';
  }

  @override
  String get authProviderFinishing => 'আপনাকে সাইন ইন করানো হচ্ছে…';

  @override
  String get authProviderFailed => 'সাইন ইন শেষ হয়নি';

  @override
  String get authProviderStartAgain => 'সাইন ইনে ফিরে যান';

  @override
  String get authProviderNoAccount => 'এই ইমেল দিয়ে এখনও কোনো অ্যাকাউন্ট নেই। আগে সাইন-আপ পেজে একটি তৈরি করুন, তারপর লিংক করুন।';

  @override
  String get authMagicTitle => 'আপনার লিংক দিয়ে সাইন ইন করুন';

  @override
  String get authMagicText => 'এই ফোনে সাইন ইন করতে বোতাম টিপুন। লিংকটি একবারই কাজ করে।';

  @override
  String get authMagicButton => 'আমাকে সাইন ইন করান';

  @override
  String get sigTitle => 'পাসকি ও Google';

  @override
  String get sigIntro => 'পাসকি এবং যে Google বা LinkedIn অ্যাকাউন্ট দিয়ে আপনি সাইন ইন করতে পারেন।';

  @override
  String get sigPasskeys => 'পাসকি';

  @override
  String get sigPasskeysNote => 'ওয়েবসাইটে পাসকি যোগ করুন। এখানে আপনি নাম বদলাতে বা সরাতে পারেন।';

  @override
  String get sigNoPasskeys => 'এখনও কোনো পাসকি নেই।';

  @override
  String get sigSynced => 'আপনার ডিভাইসগুলোতে সিঙ্ক করা';

  @override
  String get sigOneDevice => 'একটি ডিভাইসে';

  @override
  String get sigNeverUsed => 'এখনও ব্যবহার হয়নি';

  @override
  String get sigLinked => 'Google ও LinkedIn';

  @override
  String get sigNoLinked => 'কিছুই লিংক করা নেই। লিংক করতে সাইন ইনের সময় Google বা LinkedIn বোতাম ব্যবহার করুন।';

  @override
  String get sigRename => 'নাম বদলান';

  @override
  String get sigNewName => 'পাসকির নাম';

  @override
  String get sigRemove => 'সরান';

  @override
  String sigRemoveQ(String name) {
    return '\"$name\" সরাবেন?';
  }

  @override
  String get sigRemoveBody => 'এটি দিয়ে আর সাইন ইন হবে না।';

  @override
  String get blogLike => 'পছন্দ';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি পছন্দ', one: '$countটি পছন্দ', zero: '$countটি পছন্দ');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'পোস্ট সেভ করুন';

  @override
  String get blogUnsavePost => 'সেভ থেকে সরান';

  @override
  String get blogPostSaved => 'পোস্ট সেভ হয়েছে';

  @override
  String get blogPostUnsaved => 'সেভ থেকে সরানো হয়েছে';

  @override
  String get blogFollow => 'ফলো করুন';

  @override
  String get blogFollowing => 'ফলো করছেন';

  @override
  String get blogReportPost => 'পোস্টের বিরুদ্ধে রিপোর্ট করুন';

  @override
  String get blogReportComment => 'মন্তব্যের বিরুদ্ধে রিপোর্ট করুন';

  @override
  String get blogReportAnonymous => 'কে রিপোর্ট করেছে, লেখককে জানানো হয় না।';

  @override
  String get blogReportThanks => 'ধন্যবাদ। আমাদের টিম এটি দেখবে।';

  @override
  String get blogComments => 'মন্তব্য';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি মন্তব্য', one: '$countটি মন্তব্য', zero: '$countটি মন্তব্য');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'মন্তব্য লিখুন';

  @override
  String get blogReplyHint => 'উত্তর লিখুন';

  @override
  String get blogPostComment => 'মন্তব্য পাঠান';

  @override
  String get blogReply => 'উত্তর দিন';

  @override
  String get blogCommentHeld => 'আপনার মন্তব্য যাচাইয়ের অপেক্ষায় আছে। ততক্ষণ শুধু আপনি এটি দেখতে পাবেন।';

  @override
  String get blogCommentHeldTag => 'যাচাই বাকি';

  @override
  String get blogCommentsEmpty => 'এখনও কোনো মন্তব্য নেই। প্রথম মন্তব্যটি আপনি লিখুন।';

  @override
  String get blogSignInToComment => 'পছন্দ, সেভ ও মন্তব্য করতে লগ ইন করুন।';

  @override
  String blogCommentTooShort(int n) {
    return 'অন্তত $nটি অক্ষর লিখুন।';
  }

  @override
  String get blogDeleteCommentQ => 'এই মন্তব্যটি মুছবেন?';

  @override
  String get blogDeleteCommentBody => 'এটি সবার জন্য সরে যাবে।';

  @override
  String get blogCommentDeleted => 'মন্তব্য মুছে ফেলা হয়েছে';

  @override
  String get blogMoreComments => 'আরও মন্তব্য দেখুন';

  @override
  String get blogMyPosts => 'আমার ব্লগ পোস্ট';

  @override
  String get blogSavedPosts => 'সেভ করা পোস্ট';

  @override
  String get blogMyPostsIntro => 'আপনার পোস্ট আর প্রতিটির যাচাই কোথায় আছে। লেখা ও বদলানো হয় ওয়েবসাইটে।';

  @override
  String get blogWriteOnWeb => 'ওয়েবসাইটে লিখুন';

  @override
  String get blogMyPostsEmpty => 'আপনি এখনও কোনো পোস্ট লেখেননি';

  @override
  String get blogMyPostsEmptyBody => 'চাকরি আর কাজ নিয়ে যা জানেন, শেয়ার করুন। প্রতিটি পোস্ট লাইভ হওয়ার আগে যাচাই করা হয়।';

  @override
  String get blogSavedEmpty => 'এখনও কোনো সেভ করা পোস্ট নেই';

  @override
  String get blogSavedEmptyBody => 'পরে পড়তে পোস্টে বুকমার্ক চাপুন।';

  @override
  String get blogEditPending => 'আপনার নতুন বদল যাচাইয়ের অপেক্ষায়। ততক্ষণ পাঠকেরা পুরোনো লেখা দেখবেন।';

  @override
  String blogEditRejected(String reason) {
    return 'আপনার আগের বদল অনুমোদন পায়নি: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'অনুমোদন পায়নি: $reason';
  }

  @override
  String get blogNewsletter => 'সাপ্তাহিক ব্লগ ইমেল';

  @override
  String blogNewsletterBody(String email) {
    return 'সপ্তাহে একবার, সেরা নতুন পোস্ট $email-এ।';
  }

  @override
  String get blogNewsletterNeedsEmail => 'এটি পেতে একটি ইমেল ঠিকানা যোগ করে যাচাই করুন।';

  @override
  String get blogNewsletterOn => 'আপনি সাপ্তাহিক ব্লগ ইমেল পাবেন।';

  @override
  String get blogNewsletterOff => 'সাপ্তাহিক ব্লগ ইমেল বন্ধ করা হয়েছে।';

  @override
  String get matchForYou => 'আপনার জন্য চাকরি';

  @override
  String get matchForYouLine => 'আপনার দক্ষতা, পছন্দের চাকরি আর সম্প্রতি দেখা চাকরি থেকে বাছাই।';

  @override
  String get matchThin => 'আপনার দক্ষতা আর পছন্দের চাকরি লিখুন, আমরা আপনার জন্য চাকরি বাছব।';

  @override
  String get matchThinAction => 'প্রোফাইল পূরণ করুন';

  @override
  String get matchNone => 'এখন কোনো খোলা চাকরি আপনার প্রোফাইলের সঙ্গে মেলে না। রোজ নতুন চাকরি আসে।';

  @override
  String get matchHide => 'আগ্রহ নেই';

  @override
  String get matchHidden => 'লুকানো হয়েছে। আর দেখা যাবে না।';

  @override
  String matchScore(int score) {
    return '$score% মিল';
  }

  @override
  String matchWhySkills(int count) {
    return 'মিলে যাওয়া দক্ষতা: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return '\"$name\"-এর সঙ্গে মেলে';
  }

  @override
  String matchWhyCity(String name) {
    return '$name-এ';
  }

  @override
  String get matchWhyRemote => 'বাড়ি থেকে কাজ';

  @override
  String get matchWhySalary => 'আপনার চাওয়া বেতন';

  @override
  String matchWhyType(String name) {
    return '$name, যেমন চান';
  }

  @override
  String get matchWhyExperience => 'আপনার অভিজ্ঞতার উপযুক্ত';

  @override
  String get matchWhyBehaviour => 'আপনার দেখা চাকরির মতো';

  @override
  String get matchInvites => 'আবেদনের আমন্ত্রণ';

  @override
  String get matchInvitesLine => 'যে কোম্পানিগুলো আপনার প্রোফাইল দেখে চায় আপনি আবেদন করুন।';

  @override
  String get matchNoInvites => 'এখনো কোনো আমন্ত্রণ নেই';

  @override
  String get matchNoInvitesBody => '\"নিয়োগকর্তারা আমার প্রোফাইল দেখতে পারবেন\" চালু করুন আর দক্ষতা আপডেট রাখুন।';

  @override
  String get matchAccept => 'গ্রহণ করুন';

  @override
  String get matchDecline => 'না বলুন';

  @override
  String get matchStatusPending => 'আপনার উত্তরের অপেক্ষা';

  @override
  String get matchStatusAccepted => 'গৃহীত';

  @override
  String get matchStatusDeclined => 'না বলেছেন';

  @override
  String matchProfileViews(int count, int days) {
    return 'গত $days দিনে আপনার প্রোফাইল খোলা কোম্পানি: $count';
  }

  @override
  String get matchPicked => 'আপনার জন্য বাছাই';

  @override
  String get matchPopular => 'আপনার কাছে জনপ্রিয়';

  @override
  String updateForceTitle(String siteName) {
    return 'চালিয়ে যেতে $siteName আপডেট করুন';
  }

  @override
  String get updateSoftTitle => 'নতুন ভার্সন তৈরি';

  @override
  String get updateMessage => 'নতুন ভার্সন তৈরি, সংশোধন ও নতুন ফিচার সহ।';

  @override
  String get updateForceNote => 'এই ভার্সন আর কাজ করে না। এক মিনিট লাগবে।';

  @override
  String get updateNow => 'এখনই আপডেট করুন';

  @override
  String get updateLater => 'পরে';

  @override
  String get updateStoreFailed => 'অ্যাপ স্টোর খোলা যায়নি। সেখান থেকে অ্যাপ আপডেট করুন।';

  @override
  String get accEarnToolUse => 'লগ ইন থাকা অবস্থায় যেকোনো ফ্রি টুল ব্যবহার করুন। প্রতিটি টুল দিনে একবার কয়েন দেয়।';

  @override
  String get accEarnShareVisit => 'আপনার শেয়ার করা লিংক কেউ খুললে কয়েন পাবেন। নিজের ভিজিট গণনা হয় না।';

  @override
  String get accEarnProfile => 'প্রোফাইলের সব অংশ পূরণ করুন। একবার কয়েন দেয়।';

  @override
  String get accEarnFirstPost => 'আপনার প্রথম বিজ্ঞাপন বা জব দিন। একবার কয়েন দেয়।';

  @override
  String get accUseTools => 'টুল দেখুন';

  @override
  String get accEditProfile => 'প্রোফাইল এডিট করুন';

  @override
  String get accPostNow => 'এখনই পোস্ট করুন';

  @override
  String accUsedWeek(int used, int cap) {
    return 'এই সপ্তাহে $cap এর মধ্যে $used';
  }

  @override
  String accEarnFrom(String date) {
    return 'নতুন অ্যাকাউন্ট $date থেকে কয়েন পাওয়া শুরু করে। এতে ভুয়া অ্যাকাউন্ট আটকানো যায়।';
  }

  @override
  String get accFrozenSpend => 'কয়েন খরচ করাও বন্ধ রাখা আছে।';

  @override
  String accRefundedAgo(String ago) {
    return 'অব্যবহৃত দিনের কয়েন ফেরত · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'টিম ফেরত নিয়েছে · $ago';
  }

  @override
  String get accRefundNote => 'আনলক শেষ হওয়ার আগে পোস্ট সরে গেলে অব্যবহৃত কয়েন ফেরত আসে।';

  @override
  String get shopPerkBoost => 'বুস্ট করা';

  @override
  String get shopPerkBump => 'উপরে তোলা';

  @override
  String get shopPerkHighlight => 'হাইলাইট করা';

  @override
  String get shopPerkJob => 'ফিচার্ড জব';

  @override
  String get shopPerkLocalJob => 'ফিচার্ড লোকাল জব';

  @override
  String get shopPerkExtraPost => 'একটি অতিরিক্ত ফ্রি পোস্ট';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title, $date পর্যন্ত';
  }

  @override
  String get shopPickPost => 'কোন পোস্ট?';

  @override
  String get shopNoPosts => 'এটি লাগানোর মতো এখনও কিছু নেই';

  @override
  String get shopNoPostsBody => 'আগে পোস্ট করুন, তারপর এখানে ফিরে আসুন।';

  @override
  String get shopPickSection => 'কোন বিভাগে আরও একটি ফ্রি পোস্ট চান?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$allowedটির মধ্যে $leftটি ফ্রি বাকি',
      one: '$allowedটির মধ্যে $leftটি ফ্রি বাকি',
      zero: 'সব $allowedটি ফ্রি পোস্ট ব্যবহার হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'বাকি ফ্রি পোস্ট';

  @override
  String shopDoneUntil(String date) {
    return 'হয়ে গেছে। এটি $date পর্যন্ত চলবে।';
  }

  @override
  String shopConfirmOn(String title) {
    return 'জন্য: $title';
  }

  @override
  String perfHead(int days) {
    return 'গত $days দিনে আপনার হিসাব';
  }

  @override
  String get perfLive => 'লাইভ';

  @override
  String get perfViews => 'ভিউ';

  @override
  String get perfChats => 'চ্যাট';

  @override
  String get perfAnswered => 'উত্তর দিয়েছেন';

  @override
  String get perfReplyTime => 'উত্তরের সাধারণ সময়';

  @override
  String get perfNumbers => 'নম্বর দেখা হয়েছে';

  @override
  String get perfOffers => 'অফার';

  @override
  String get perfSold => 'এখানে বিক্রি';

  @override
  String get perfCalls => 'কল ও WhatsApp';

  @override
  String get perfInterested => 'আগ্রহী';

  @override
  String get perfFilled => 'পূরণ হয়েছে';

  @override
  String get perfMin => 'মিনিট';

  @override
  String get perfHours => 'ঘণ্টা';

  @override
  String get perfTip => 'এক ঘণ্টার মধ্যে উত্তর দিলে বেশি মানুষ কথা বলেন।';

  @override
  String get gamesShare => 'শেয়ার করুন';

  @override
  String gamesShareText(String game, String site, String link) {
    return '$site-এ আমার সঙ্গে $game খেলুন: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'আপনার প্রপার্টির বিবরণ দিন';

  @override
  String get adsTitleHintProperty => 'ধরন, মাপ ও এলাকা, যেমন বানেরে 2 BHK ফ্ল্যাট';

  @override
  String get adsDescriptionHintProperty => 'মাপ, তলা, কোন দিকে মুখ, পার্কিং, জল আর কাছাকাছি কী আছে';

  @override
  String get adsStepDetailsHeadService => 'আপনার পরিষেবার বিবরণ দিন';

  @override
  String get adsTitleHintService => 'পরিষেবা আর আপনি কোন এলাকায় কাজ করেন';

  @override
  String get adsDescriptionHintService => 'আপনি কী করেন, অভিজ্ঞতা, সময় ও চার্জ';

  @override
  String attrDateFrom(String label, String date) {
    return '$label $date বা তার পরের হতে হবে।';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label $date বা তার আগের হতে হবে।';
  }

  @override
  String get adsShare => 'শেয়ার করুন';

  @override
  String adsShareText(String title, String site, String link) {
    return '$site-এ $title: $link';
  }

  @override
  String get adsCopyLink => 'লিংক কপি করুন';

  @override
  String get adsFilters => 'ফিল্টার';

  @override
  String adsFiltersOn(int count) {
    return 'ফিল্টার ($count)';
  }

  @override
  String get adsFilterCategory => 'বিভাগ';

  @override
  String adsFilterAllIn(String vertical) {
    return 'সব $vertical';
  }

  @override
  String get adsFilterPrice => 'দাম';

  @override
  String get adsFilterMin => 'সর্বনিম্ন';

  @override
  String get adsFilterMax => 'সর্বোচ্চ';

  @override
  String get adsFilterPostedBy => 'কে পোস্ট করেছে';

  @override
  String get adsFilterPosted => 'কবে পোস্ট';

  @override
  String get adsFilterAnyTime => 'যেকোনো সময়';

  @override
  String get adsFilterClear => 'সব মুছুন';

  @override
  String get adsFilterShow => 'ফলাফল দেখুন';

  @override
  String get adsFilterRangeBad => 'সর্বনিম্ন সর্বোচ্চের বেশি হতে পারে না।';

  @override
  String get adsFilterPickSection => 'বিস্তারিত দিয়ে ফিল্টার করতে উপরে একটি বিভাগ বেছে নিন।';

  @override
  String adsMoreNear(String city) {
    return '$city-এর কাছে আরও বিজ্ঞাপন';
  }

  @override
  String get adsMoreNearBody => 'আগে কাছের শহর, তারপর সারা ভারত।';

  @override
  String get adsTakePhoto => 'ছবি তুলুন';

  @override
  String adsSearchField(String field) {
    return '$field খুঁজুন';
  }

  @override
  String get adsPickerNoMatch => 'কিছু মেলেনি। অন্য বানান চেষ্টা করুন।';

  @override
  String get adsSellFaster => 'তাড়াতাড়ি বিক্রি করুন';

  @override
  String get adsSellFasterBody => 'কয়েন দিয়ে এই বিজ্ঞাপনটি ফিচার করুন: কয়েক দিন এটি অন্যদের উপরে দেখাবে।';

  @override
  String get adsBoostWithCoins => 'কয়েন দিয়ে বুস্ট করুন';

  @override
  String get adsYourAd => 'আপনার বিজ্ঞাপন';

  @override
  String get adsPostJobsSub => 'নিয়োগকর্তাদের জন্য: কর্মী নিন';

  @override
  String get adsPostLocalSub => 'দৈনিক, পার্ট-টাইম বা বাড়ির কাজ';

  @override
  String get adsNeedEmployer => 'চাকরি পোস্ট করতে নিয়োগকর্তা অ্যাকাউন্ট লাগবে';

  @override
  String get adsNeedEmployerBody =>
      'আপনার অ্যাকাউন্টটি নিয়োগকর্তা অ্যাকাউন্ট নয়। চাকরি পোস্ট করতে ও আবেদনকারী দেখতে নিয়োগকর্তা অ্যাকাউন্ট দিয়ে সাইন আপ করুন। ড্রাইভার বা হেল্পারের মতো লোকাল কাজের জন্য লোকাল চাকরি পোস্ট করুন।';

  @override
  String get adsEmployerOnWeb => 'ক্যারিয়ার চাকরি ওয়েবসাইটে পোস্ট হয়, সেখানেই আবেদনকারীদের দেখা যায়।';

  @override
  String get adsOpenWebsite => 'ওয়েবসাইট খুলুন';
}
