import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale.fromSubtags(languageCode: 'hi', scriptCode: 'Latn'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('pa'),
    Locale('ta'),
    Locale('te'),
    Locale('ur'),
  ];

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// No description provided for @commonLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get commonLogIn;

  /// No description provided for @commonCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get commonCreateAccount;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go home'**
  String get commonGoHome;

  /// No description provided for @commonShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get commonShowAll;

  /// No description provided for @commonVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get commonVerified;

  /// No description provided for @commonVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get commonVerify;

  /// No description provided for @commonSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side'**
  String get commonSomethingWrong;

  /// No description provided for @commonNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get commonNotFound;

  /// No description provided for @commonOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get commonOffline;

  /// No description provided for @commonCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load this'**
  String get commonCouldNotLoad;

  /// No description provided for @commonLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load more. Try again'**
  String get commonLoadMoreFailed;

  /// No description provided for @commonPageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get commonPageNotFound;

  /// No description provided for @commonPageNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This link may be old or mistyped.'**
  String get commonPageNotFoundBody;

  /// No description provided for @commonMaintenance.
  ///
  /// In en, this message translates to:
  /// **'We will be back in a few minutes.'**
  String get commonMaintenance;

  /// No description provided for @apiUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'The upload failed. Try again.'**
  String get apiUploadFailed;

  /// No description provided for @apiFileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be loaded. Try again.'**
  String get apiFileLoadFailed;

  /// No description provided for @apiTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long. Try again.'**
  String get apiTimeout;

  /// No description provided for @apiNoConnection.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your connection.'**
  String get apiNoConnection;

  /// No description provided for @fmtJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get fmtJustNow;

  /// No description provided for @fmtMinAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String fmtMinAgo(int n);

  /// No description provided for @fmtHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String fmtHoursAgo(int n);

  /// No description provided for @fmtDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} d ago'**
  String fmtDaysAgo(int n);

  /// No description provided for @fmtMonths.
  ///
  /// In en, this message translates to:
  /// **'Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec'**
  String get fmtMonths;

  /// No description provided for @fmtFresher.
  ///
  /// In en, this message translates to:
  /// **'Fresher'**
  String get fmtFresher;

  /// No description provided for @fmtYearsPlus.
  ///
  /// In en, this message translates to:
  /// **'{n}+ yrs'**
  String fmtYearsPlus(int n);

  /// No description provided for @fmtYears.
  ///
  /// In en, this message translates to:
  /// **'{n} yrs'**
  String fmtYears(int n);

  /// No description provided for @fmtYearsRange.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} yrs'**
  String fmtYearsRange(int min, int max);

  /// No description provided for @valEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter {label}.'**
  String valEnter(String label);

  /// No description provided for @valMinChars.
  ///
  /// In en, this message translates to:
  /// **'{label} needs at least {min} characters.'**
  String valMinChars(String label, int min);

  /// No description provided for @valMaxChars.
  ///
  /// In en, this message translates to:
  /// **'{label} can be at most {max} characters.'**
  String valMaxChars(String label, int max);

  /// No description provided for @valYourName.
  ///
  /// In en, this message translates to:
  /// **'your name'**
  String get valYourName;

  /// No description provided for @valEmailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your email.'**
  String get valEmailEmpty;

  /// No description provided for @valEmailLong.
  ///
  /// In en, this message translates to:
  /// **'This email is too long.'**
  String get valEmailLong;

  /// No description provided for @valEmailBad.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, like name@example.com.'**
  String get valEmailBad;

  /// No description provided for @valPhoneEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number.'**
  String get valPhoneEmpty;

  /// No description provided for @valPhoneBad.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid mobile number, like {example}.'**
  String valPhoneBad(String example);

  /// No description provided for @valPasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a password.'**
  String get valPasswordEmpty;

  /// No description provided for @valPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Use at least {n} characters.'**
  String valPasswordMin(int n);

  /// No description provided for @valPasswordMax.
  ///
  /// In en, this message translates to:
  /// **'Use at most {n} characters.'**
  String valPasswordMax(int n);

  /// No description provided for @valPasswordRepeat.
  ///
  /// In en, this message translates to:
  /// **'Use a mix of characters, not one repeated.'**
  String get valPasswordRepeat;

  /// No description provided for @valLoginPasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get valLoginPasswordEmpty;

  /// No description provided for @valLoginWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong email, mobile number or password.'**
  String get valLoginWrong;

  /// No description provided for @valIdentifierEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or mobile number.'**
  String get valIdentifierEmpty;

  /// No description provided for @valIdentifierLong.
  ///
  /// In en, this message translates to:
  /// **'Your email or mobile number can be at most 254 characters.'**
  String get valIdentifierLong;

  /// No description provided for @valOtpEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter the code.'**
  String get valOtpEmpty;

  /// No description provided for @valOtpBad.
  ///
  /// In en, this message translates to:
  /// **'Enter the {n}-digit code.'**
  String valOtpBad(int n);

  /// No description provided for @attrAsText.
  ///
  /// In en, this message translates to:
  /// **'Enter {label} as text.'**
  String attrAsText(String label);

  /// No description provided for @attrAsNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter {label} as a number.'**
  String attrAsNumber(String label);

  /// No description provided for @attrAsYear.
  ///
  /// In en, this message translates to:
  /// **'Enter {label} as a year, like {year}.'**
  String attrAsYear(String label, int year);

  /// No description provided for @attrAsRange.
  ///
  /// In en, this message translates to:
  /// **'Enter {label} as from and to.'**
  String attrAsRange(String label);

  /// No description provided for @attrAsNumbers.
  ///
  /// In en, this message translates to:
  /// **'Enter {label} as numbers.'**
  String attrAsNumbers(String label);

  /// No description provided for @attrFromMoreThanTo.
  ///
  /// In en, this message translates to:
  /// **'In {label}, \"from\" cannot be more than \"to\".'**
  String attrFromMoreThanTo(String label);

  /// No description provided for @attrPickOne.
  ///
  /// In en, this message translates to:
  /// **'Pick one of the options for {label}.'**
  String attrPickOne(String label);

  /// No description provided for @attrPickListed.
  ///
  /// In en, this message translates to:
  /// **'Pick only listed options for {label}.'**
  String attrPickListed(String label);

  /// No description provided for @attrYesNo.
  ///
  /// In en, this message translates to:
  /// **'Choose yes or no for {label}.'**
  String attrYesNo(String label);

  /// No description provided for @attrAsDate.
  ///
  /// In en, this message translates to:
  /// **'Enter {label} as a date.'**
  String attrAsDate(String label);

  /// No description provided for @attrPick.
  ///
  /// In en, this message translates to:
  /// **'Pick {label}.'**
  String attrPick(String label);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get navJobs;

  /// No description provided for @navPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get navPost;

  /// No description provided for @navChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get navChats;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @navUnreadTooltip.
  ///
  /// In en, this message translates to:
  /// **'{label}, {count} unread'**
  String navUnreadTooltip(String label, int count);

  /// No description provided for @accountNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'You are not signed in'**
  String get accountNotSignedIn;

  /// No description provided for @accountSignInPitch.
  ///
  /// In en, this message translates to:
  /// **'Sign in to apply, save ads and chat.'**
  String get accountSignInPitch;

  /// No description provided for @accountMyApplications.
  ///
  /// In en, this message translates to:
  /// **'My applications'**
  String get accountMyApplications;

  /// No description provided for @accountSavedJobs.
  ///
  /// In en, this message translates to:
  /// **'Saved jobs'**
  String get accountSavedJobs;

  /// No description provided for @accountSavedAds.
  ///
  /// In en, this message translates to:
  /// **'Saved ads'**
  String get accountSavedAds;

  /// No description provided for @accountMyAds.
  ///
  /// In en, this message translates to:
  /// **'My ads'**
  String get accountMyAds;

  /// No description provided for @accountMyLocalJobs.
  ///
  /// In en, this message translates to:
  /// **'My local jobs'**
  String get accountMyLocalJobs;

  /// No description provided for @accountHelp.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get accountHelp;

  /// No description provided for @accountSafety.
  ///
  /// In en, this message translates to:
  /// **'Safety tips'**
  String get accountSafety;

  /// No description provided for @accountDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer and sources'**
  String get accountDisclaimer;

  /// No description provided for @accountPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get accountPrivacyPolicy;

  /// No description provided for @accountTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get accountTerms;

  /// No description provided for @accountProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get accountProfile;

  /// No description provided for @accountRewards.
  ///
  /// In en, this message translates to:
  /// **'Coins and rewards'**
  String get accountRewards;

  /// No description provided for @accountContact.
  ///
  /// In en, this message translates to:
  /// **'Phone and email'**
  String get accountContact;

  /// No description provided for @accountPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get accountPassword;

  /// No description provided for @accountSessions.
  ///
  /// In en, this message translates to:
  /// **'Where you are logged in'**
  String get accountSessions;

  /// No description provided for @accountNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get accountNotifications;

  /// No description provided for @accountPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get accountPrivacy;

  /// No description provided for @accountDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDelete;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountSignOut;

  /// No description provided for @accountSignOutQ.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get accountSignOutQ;

  /// No description provided for @accountSignOutBody.
  ///
  /// In en, this message translates to:
  /// **'You can sign in again any time.'**
  String get accountSignOutBody;

  /// No description provided for @accountSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out'**
  String get accountSignedOut;

  /// No description provided for @accountAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get accountAppearance;

  /// No description provided for @accountThemeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get accountThemeAuto;

  /// No description provided for @accountThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get accountThemeLight;

  /// No description provided for @accountThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get accountThemeDark;

  /// No description provided for @accountLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get accountLanguage;

  /// No description provided for @accountLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get accountLanguageSystem;

  /// No description provided for @accountUnreadTooltip.
  ///
  /// In en, this message translates to:
  /// **'Account, {count} unread notifications'**
  String accountUnreadTooltip(int count);

  /// No description provided for @pushTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications on this device'**
  String get pushTitle;

  /// No description provided for @pushOffBody.
  ///
  /// In en, this message translates to:
  /// **'Get a pop-up here for new messages, applications and alerts, even when the app is closed.'**
  String get pushOffBody;

  /// No description provided for @pushOnBody.
  ///
  /// In en, this message translates to:
  /// **'On. This device shows a pop-up for every topic ticked under App.'**
  String get pushOnBody;

  /// No description provided for @pushTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get pushTurnOn;

  /// No description provided for @pushTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get pushTurnOff;

  /// No description provided for @pushBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications from QuikJob are blocked on this phone. Allow them in the phone settings.'**
  String get pushBlocked;

  /// No description provided for @pushOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get pushOpenSettings;

  /// No description provided for @pushFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change this. Check your connection and try again.'**
  String get pushFailed;

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// No description provided for @notifLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to see your notifications'**
  String get notifLoginTitle;

  /// No description provided for @notifEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Updates on your ads, local jobs, applications, offers and coins show up here.'**
  String get notifEmptyBody;

  /// No description provided for @notifNothingUnread.
  ///
  /// In en, this message translates to:
  /// **'Nothing unread'**
  String get notifNothingUnread;

  /// No description provided for @notifReadEverything.
  ///
  /// In en, this message translates to:
  /// **'You have read everything.'**
  String get notifReadEverything;

  /// No description provided for @notifEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notifEmptyTitle;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAllRead;

  /// No description provided for @notifSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notifSettings;

  /// No description provided for @notifUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String notifUnreadCount(int count);

  /// No description provided for @notifAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notifAll;

  /// No description provided for @notifUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notifUnread;

  /// No description provided for @notifToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notifToday;

  /// No description provided for @notifEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get notifEarlier;

  /// No description provided for @attrAtLeast.
  ///
  /// In en, this message translates to:
  /// **'{label} must be at least {value}.'**
  String attrAtLeast(String label, String value);

  /// No description provided for @attrAtMost.
  ///
  /// In en, this message translates to:
  /// **'{label} can be at most {value}.'**
  String attrAtMost(String label, String value);

  /// No description provided for @maintTitle.
  ///
  /// In en, this message translates to:
  /// **'{siteName} is being updated'**
  String maintTitle(String siteName);

  /// No description provided for @adsBuySellRent.
  ///
  /// In en, this message translates to:
  /// **'Buy, sell and rent'**
  String get adsBuySellRent;

  /// No description provided for @adsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search cars, phones, flats…'**
  String get adsSearchHint;

  /// No description provided for @adsClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get adsClearSearch;

  /// No description provided for @adsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ad} other{{count} ads}}'**
  String adsCount(int count);

  /// No description provided for @adsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No ads match'**
  String get adsNoMatch;

  /// No description provided for @adsNoMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Try another search or fewer filters.'**
  String get adsNoMatchBody;

  /// No description provided for @adsSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get adsSold;

  /// No description provided for @adsPostedViews.
  ///
  /// In en, this message translates to:
  /// **'Posted {ago} · {views} views'**
  String adsPostedViews(String ago, int views);

  /// No description provided for @adsKeyDetails.
  ///
  /// In en, this message translates to:
  /// **'Key details'**
  String get adsKeyDetails;

  /// No description provided for @adsDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get adsDescription;

  /// No description provided for @adsSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get adsSeller;

  /// No description provided for @adsSafetyTip.
  ///
  /// In en, this message translates to:
  /// **'Stay safe: meet in a public place and check the item before paying. Never pay a token amount online to someone you have not met.'**
  String get adsSafetyTip;

  /// No description provided for @adsSimilar.
  ///
  /// In en, this message translates to:
  /// **'Similar ads'**
  String get adsSimilar;

  /// No description provided for @adsPhotoOf.
  ///
  /// In en, this message translates to:
  /// **'Photo {n} of {total}'**
  String adsPhotoOf(int n, int total);

  /// No description provided for @adsMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String adsMemberSince(String date);

  /// No description provided for @adsLiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 live ad} other{{count} live ads}}'**
  String adsLiveCount(int count);

  /// No description provided for @adsPhoneVerified.
  ///
  /// In en, this message translates to:
  /// **'Phone verified'**
  String get adsPhoneVerified;

  /// No description provided for @adsSavedMsg.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get adsSavedMsg;

  /// No description provided for @adsNoNumber.
  ///
  /// In en, this message translates to:
  /// **'This seller has not shared a number. Chat with them instead.'**
  String get adsNoNumber;

  /// No description provided for @adsCallNumber.
  ///
  /// In en, this message translates to:
  /// **'Call {phone}'**
  String adsCallNumber(String phone);

  /// No description provided for @adsRemoveFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get adsRemoveFromSaved;

  /// No description provided for @adsCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get adsCall;

  /// No description provided for @adsChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get adsChat;

  /// No description provided for @adsMyAdsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ad} other{{count} ads}} · manage, renew and mark sold'**
  String adsMyAdsSummary(int count);

  /// No description provided for @adsMyAdsIntro.
  ///
  /// In en, this message translates to:
  /// **'Post, manage and renew your ads'**
  String get adsMyAdsIntro;

  /// No description provided for @adsExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" expires soon'**
  String adsExpiresSoon(String title);

  /// No description provided for @adsRenewToKeep.
  ///
  /// In en, this message translates to:
  /// **'Renew it free to keep it listed.'**
  String get adsRenewToKeep;

  /// No description provided for @adsPostAnAd.
  ///
  /// In en, this message translates to:
  /// **'Post an ad'**
  String get adsPostAnAd;

  /// No description provided for @adsNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get adsNothingHere;

  /// No description provided for @adsNoneYet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t posted an ad yet'**
  String get adsNoneYet;

  /// No description provided for @adsSoldEmpty.
  ///
  /// In en, this message translates to:
  /// **'Ads you mark as sold show up here.'**
  String get adsSoldEmpty;

  /// No description provided for @adsStatusEmpty.
  ///
  /// In en, this message translates to:
  /// **'No ads with this status. Pick another tab.'**
  String get adsStatusEmpty;

  /// No description provided for @adsNoneYetBody.
  ///
  /// In en, this message translates to:
  /// **'Post an ad: it is free and takes a minute.'**
  String get adsNoneYetBody;

  /// No description provided for @adsShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ads'**
  String get adsShowAll;

  /// No description provided for @adsActPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get adsActPublish;

  /// No description provided for @adsActPublishDone.
  ///
  /// In en, this message translates to:
  /// **'Sent. It goes live after the quick check.'**
  String get adsActPublishDone;

  /// No description provided for @adsActRenew.
  ///
  /// In en, this message translates to:
  /// **'Renew free'**
  String get adsActRenew;

  /// No description provided for @adsActRenewDone.
  ///
  /// In en, this message translates to:
  /// **'Renewed.'**
  String get adsActRenewDone;

  /// No description provided for @adsActSold.
  ///
  /// In en, this message translates to:
  /// **'Mark as sold'**
  String get adsActSold;

  /// No description provided for @adsActSoldDone.
  ///
  /// In en, this message translates to:
  /// **'Marked as sold.'**
  String get adsActSoldDone;

  /// No description provided for @adsActRented.
  ///
  /// In en, this message translates to:
  /// **'Mark as rented'**
  String get adsActRented;

  /// No description provided for @adsActRentedDone.
  ///
  /// In en, this message translates to:
  /// **'Marked as rented.'**
  String get adsActRentedDone;

  /// No description provided for @adsActPause.
  ///
  /// In en, this message translates to:
  /// **'Hide for now'**
  String get adsActPause;

  /// No description provided for @adsActPauseDone.
  ///
  /// In en, this message translates to:
  /// **'Hidden. Only you can see it.'**
  String get adsActPauseDone;

  /// No description provided for @adsActResume.
  ///
  /// In en, this message translates to:
  /// **'Show again'**
  String get adsActResume;

  /// No description provided for @adsActResumeDone.
  ///
  /// In en, this message translates to:
  /// **'Visible again.'**
  String get adsActResumeDone;

  /// No description provided for @adsActDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get adsActDeleteDone;

  /// No description provided for @adsDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this ad?'**
  String get adsDeleteQ;

  /// No description provided for @adsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It is removed for buyers at once and can\'t be brought back. A deleted ad still counts towards your free ads.'**
  String get adsDeleteBody;

  /// No description provided for @adsKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get adsKeepIt;

  /// No description provided for @adsDeleteAd.
  ///
  /// In en, this message translates to:
  /// **'Delete ad'**
  String get adsDeleteAd;

  /// No description provided for @adsMarkSoldQ.
  ///
  /// In en, this message translates to:
  /// **'Mark as sold?'**
  String get adsMarkSoldQ;

  /// No description provided for @adsMarkRentedQ.
  ///
  /// In en, this message translates to:
  /// **'Mark as rented?'**
  String get adsMarkRentedQ;

  /// No description provided for @adsSoldWhere.
  ///
  /// In en, this message translates to:
  /// **'Where did it go? This helps us show you better buyers next time.'**
  String get adsSoldWhere;

  /// No description provided for @adsEditToFix.
  ///
  /// In en, this message translates to:
  /// **'{problems} Edit the ad to fix it.'**
  String adsEditToFix(String problems);

  /// No description provided for @adsNoCity.
  ///
  /// In en, this message translates to:
  /// **'No city yet'**
  String get adsNoCity;

  /// No description provided for @adsPostedAgo.
  ///
  /// In en, this message translates to:
  /// **'posted {ago}'**
  String adsPostedAgo(String ago);

  /// No description provided for @adsCreatedAgo.
  ///
  /// In en, this message translates to:
  /// **'created {ago}'**
  String adsCreatedAgo(String ago);

  /// No description provided for @adsViews.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 view} other{{count} views}}'**
  String adsViews(int count);

  /// No description provided for @adsChats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chat} other{{count} chats}}'**
  String adsChats(int count);

  /// No description provided for @adsSaves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 save} other{{count} saves}}'**
  String adsSaves(int count);

  /// No description provided for @adsExpiresToday.
  ///
  /// In en, this message translates to:
  /// **'Expires today'**
  String get adsExpiresToday;

  /// No description provided for @adsExpiresInDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Expires in 1 day} other{Expires in {count} days}}'**
  String adsExpiresInDays(int count);

  /// No description provided for @adsLiveForDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Live for 1 more day} other{Live for {count} more days}}'**
  String adsLiveForDays(int count);

  /// No description provided for @adsRemovedByTeam.
  ///
  /// In en, this message translates to:
  /// **'Removed by our team.'**
  String get adsRemovedByTeam;

  /// No description provided for @adsFixAndPublish.
  ///
  /// In en, this message translates to:
  /// **'Fix it and publish again.'**
  String get adsFixAndPublish;

  /// No description provided for @adsPendingNote.
  ///
  /// In en, this message translates to:
  /// **'Our team checks new ads quickly. We tell you when it is live.'**
  String get adsPendingNote;

  /// No description provided for @adsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get adsEdit;

  /// No description provided for @adsPickCategory.
  ///
  /// In en, this message translates to:
  /// **'Pick a category.'**
  String get adsPickCategory;

  /// No description provided for @adsLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'the ad title'**
  String get adsLabelTitle;

  /// No description provided for @adsLabelDescription.
  ///
  /// In en, this message translates to:
  /// **'the description'**
  String get adsLabelDescription;

  /// No description provided for @adsPhotosUploading.
  ///
  /// In en, this message translates to:
  /// **'Wait for the photos to finish uploading.'**
  String get adsPhotosUploading;

  /// No description provided for @adsPhotosFailed.
  ///
  /// In en, this message translates to:
  /// **'Remove the photos that failed to upload, or add them again.'**
  String get adsPhotosFailed;

  /// No description provided for @adsPhotosMax.
  ///
  /// In en, this message translates to:
  /// **'Add at most {max} photos.'**
  String adsPhotosMax(int max);

  /// No description provided for @adsPhotosMin.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add at least 1 photo.} other{Add at least {count} photos.}}'**
  String adsPhotosMin(int count);

  /// No description provided for @adsEnterPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter the price.'**
  String get adsEnterPrice;

  /// No description provided for @adsPickCity.
  ///
  /// In en, this message translates to:
  /// **'Pick a city from the list.'**
  String get adsPickCity;

  /// No description provided for @adsStepCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get adsStepCategory;

  /// No description provided for @adsStepCategoryHead.
  ///
  /// In en, this message translates to:
  /// **'What are you posting?'**
  String get adsStepCategoryHead;

  /// No description provided for @adsStepDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get adsStepDetails;

  /// No description provided for @adsStepDetailsHead.
  ///
  /// In en, this message translates to:
  /// **'Describe what you are selling'**
  String get adsStepDetailsHead;

  /// No description provided for @adsStepPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get adsStepPhotos;

  /// No description provided for @adsAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get adsAddPhotos;

  /// No description provided for @adsStepPrice.
  ///
  /// In en, this message translates to:
  /// **'Price & place'**
  String get adsStepPrice;

  /// No description provided for @adsStepPriceHead.
  ///
  /// In en, this message translates to:
  /// **'Set a price and place'**
  String get adsStepPriceHead;

  /// No description provided for @adsStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get adsStepReview;

  /// No description provided for @adsStepReviewHead.
  ///
  /// In en, this message translates to:
  /// **'Check your ad'**
  String get adsStepReviewHead;

  /// No description provided for @adsPostFree.
  ///
  /// In en, this message translates to:
  /// **'Post a free ad'**
  String get adsPostFree;

  /// No description provided for @adsEditYourAd.
  ///
  /// In en, this message translates to:
  /// **'Edit your ad'**
  String get adsEditYourAd;

  /// No description provided for @adsFieldsFailed.
  ///
  /// In en, this message translates to:
  /// **'The fields for this category could not be loaded. Check your connection and try again.'**
  String get adsFieldsFailed;

  /// No description provided for @adsFieldsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the fields for this category…'**
  String get adsFieldsLoading;

  /// No description provided for @adsPhotosOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open your photos. Try again.'**
  String get adsPhotosOpenFailed;

  /// No description provided for @adsPhotosUpTo.
  ///
  /// In en, this message translates to:
  /// **'An ad takes up to {max} photos.'**
  String adsPhotosUpTo(int max);

  /// No description provided for @adsPhotoWrongType.
  ///
  /// In en, this message translates to:
  /// **'{file}: use a {types} photo.'**
  String adsPhotoWrongType(String file, String types);

  /// No description provided for @adsPhotoTooBig.
  ///
  /// In en, this message translates to:
  /// **'{file}: a photo can be at most {mb} MB.'**
  String adsPhotoTooBig(String file, int mb);

  /// No description provided for @adsFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file is empty.'**
  String get adsFileEmpty;

  /// No description provided for @adsSetCover.
  ///
  /// In en, this message translates to:
  /// **'Set as the cover photo.'**
  String get adsSetCover;

  /// No description provided for @adsMovedTo.
  ///
  /// In en, this message translates to:
  /// **'Moved to position {n}.'**
  String adsMovedTo(int n);

  /// No description provided for @adsStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total}: {name}'**
  String adsStepOf(int n, int total, String name);

  /// No description provided for @adsStepShort.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total} · {name}'**
  String adsStepShort(int n, int total, String name);

  /// No description provided for @adsTakesMinute.
  ///
  /// In en, this message translates to:
  /// **'Takes about a minute'**
  String get adsTakesMinute;

  /// No description provided for @adsLimitHit.
  ///
  /// In en, this message translates to:
  /// **'You have reached your free ad limit'**
  String get adsLimitHit;

  /// No description provided for @adsPleaseCheck.
  ///
  /// In en, this message translates to:
  /// **'Please check your ad'**
  String get adsPleaseCheck;

  /// No description provided for @adsGoToMyAds.
  ///
  /// In en, this message translates to:
  /// **'Go to my ads'**
  String get adsGoToMyAds;

  /// No description provided for @adsSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get adsSaveChanges;

  /// No description provided for @adsSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get adsSaveDraft;

  /// No description provided for @adsPublishAd.
  ///
  /// In en, this message translates to:
  /// **'Publish ad'**
  String get adsPublishAd;

  /// No description provided for @adsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get adsContinue;

  /// No description provided for @adsChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get adsChange;

  /// No description provided for @adsChangeCategory.
  ///
  /// In en, this message translates to:
  /// **'Change category'**
  String get adsChangeCategory;

  /// No description provided for @adsTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Ad title *'**
  String get adsTitleLabel;

  /// No description provided for @adsTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Brand, model and the one thing buyers look for'**
  String get adsTitleHint;

  /// No description provided for @adsCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection, then try again.'**
  String get adsCheckConnection;

  /// No description provided for @adsFieldsFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The fields for this category could not be loaded'**
  String get adsFieldsFailedTitle;

  /// No description provided for @adsDetailsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the details for this category…'**
  String get adsDetailsLoading;

  /// No description provided for @adsDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description *'**
  String get adsDescriptionLabel;

  /// No description provided for @adsDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Condition, age, what is included, why you are selling'**
  String get adsDescriptionHint;

  /// No description provided for @adsDescriptionHelp.
  ///
  /// In en, this message translates to:
  /// **'Don\'t add phone numbers: buyers reach you safely through chat.'**
  String get adsDescriptionHelp;

  /// No description provided for @adsDescriptionHelpMin.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters. Don\'t add phone numbers: buyers reach you safely through chat.'**
  String adsDescriptionHelpMin(int min);

  /// No description provided for @adsPhotosIntro.
  ///
  /// In en, this message translates to:
  /// **'Add up to {max} photos. The first photo is the cover.'**
  String adsPhotosIntro(int max);

  /// No description provided for @adsPhotosIntroMin.
  ///
  /// In en, this message translates to:
  /// **'Add up to {max} photos, at least {min}. The first photo is the cover.'**
  String adsPhotosIntroMin(int max, int min);

  /// No description provided for @adsAddPhotosSemantics.
  ///
  /// In en, this message translates to:
  /// **'Add photos, {count} of {max} added'**
  String adsAddPhotosSemantics(int count, int max);

  /// No description provided for @adsPhotosAdded.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max} added'**
  String adsPhotosAdded(int count, int max);

  /// No description provided for @adsPhotosRules.
  ///
  /// In en, this message translates to:
  /// **'{types} · up to {mb} MB each. Use the arrows to reorder; the first photo is the cover.'**
  String adsPhotosRules(String types, int mb);

  /// No description provided for @adsPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get adsPrice;

  /// No description provided for @adsAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount *'**
  String get adsAmountLabel;

  /// No description provided for @adsPriceIsFor.
  ///
  /// In en, this message translates to:
  /// **'Price is for'**
  String get adsPriceIsFor;

  /// No description provided for @adsYouAre.
  ///
  /// In en, this message translates to:
  /// **'You are'**
  String get adsYouAre;

  /// No description provided for @adsYouAreHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Left empty, we use your account type.'**
  String get adsYouAreHint;

  /// No description provided for @adsCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get adsCity;

  /// No description provided for @adsCityHint.
  ///
  /// In en, this message translates to:
  /// **'Type your city'**
  String get adsCityHint;

  /// No description provided for @adsLocality.
  ///
  /// In en, this message translates to:
  /// **'Area or locality'**
  String get adsLocality;

  /// No description provided for @adsLocalityHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, e.g. your area'**
  String get adsLocalityHint;

  /// No description provided for @adsAreaNote.
  ///
  /// In en, this message translates to:
  /// **'Buyers see the area, never your exact address.'**
  String get adsAreaNote;

  /// No description provided for @adsYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get adsYes;

  /// No description provided for @adsNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get adsNo;

  /// No description provided for @adsTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get adsTitle;

  /// No description provided for @adsPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get adsPlace;

  /// No description provided for @adsNoneYetShort.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get adsNoneYetShort;

  /// No description provided for @adsPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String adsPhotoCount(int count);

  /// No description provided for @adsAutoPublishNote.
  ///
  /// In en, this message translates to:
  /// **'Most ads go live at once; some are checked by our team first.'**
  String get adsAutoPublishNote;

  /// No description provided for @adsReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Our team checks every ad first, usually within 30 minutes.'**
  String get adsReviewNote;

  /// No description provided for @adsCategoryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category} other{{count} categories}}'**
  String adsCategoryCount(int count);

  /// No description provided for @adsPhotoN.
  ///
  /// In en, this message translates to:
  /// **'Photo {n}'**
  String adsPhotoN(int n);

  /// No description provided for @adsPhotoCover.
  ///
  /// In en, this message translates to:
  /// **'Photo {n}, cover'**
  String adsPhotoCover(int n);

  /// No description provided for @adsPhotoUploading.
  ///
  /// In en, this message translates to:
  /// **'{name}, uploading'**
  String adsPhotoUploading(String name);

  /// No description provided for @adsPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'{name}, failed: {error}'**
  String adsPhotoFailed(String name, String error);

  /// No description provided for @adsUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed'**
  String get adsUploadFailed;

  /// No description provided for @adsCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get adsCover;

  /// No description provided for @adsUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get adsUploading;

  /// No description provided for @adsRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo {n}'**
  String adsRemovePhoto(int n);

  /// No description provided for @adsMovePhotoEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move photo {n} earlier'**
  String adsMovePhotoEarlier(int n);

  /// No description provided for @adsMakeCover.
  ///
  /// In en, this message translates to:
  /// **'Make photo {n} the cover'**
  String adsMakeCover(int n);

  /// No description provided for @adsMovePhotoLater.
  ///
  /// In en, this message translates to:
  /// **'Move photo {n} later'**
  String adsMovePhotoLater(int n);

  /// No description provided for @adsDoneDraft.
  ///
  /// In en, this message translates to:
  /// **'Saved as a draft'**
  String get adsDoneDraft;

  /// No description provided for @adsDoneChangesLive.
  ///
  /// In en, this message translates to:
  /// **'Your changes are live'**
  String get adsDoneChangesLive;

  /// No description provided for @adsDoneLive.
  ///
  /// In en, this message translates to:
  /// **'Your ad is live'**
  String get adsDoneLive;

  /// No description provided for @adsDoneChangesReview.
  ///
  /// In en, this message translates to:
  /// **'Your changes are in review'**
  String get adsDoneChangesReview;

  /// No description provided for @adsDoneReview.
  ///
  /// In en, this message translates to:
  /// **'Your ad is in review'**
  String get adsDoneReview;

  /// No description provided for @adsDoneDraftBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is saved. Publish it from My ads when you are ready.'**
  String adsDoneDraftBody(String title);

  /// No description provided for @adsDoneLiveBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is now visible to buyers.'**
  String adsDoneLiveBody(String title);

  /// No description provided for @adsDoneReviewBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" goes live after a quick check. We will let you know.'**
  String adsDoneReviewBody(String title);

  /// No description provided for @adsDoneSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get adsDoneSaved;

  /// No description provided for @adsDonePassed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get adsDonePassed;

  /// No description provided for @adsDoneAfterPublish.
  ///
  /// In en, this message translates to:
  /// **'After you publish'**
  String get adsDoneAfterPublish;

  /// No description provided for @adsDoneWithin30.
  ///
  /// In en, this message translates to:
  /// **'Usually within 30 minutes'**
  String get adsDoneWithin30;

  /// No description provided for @adsDoneLiveStep.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get adsDoneLiveStep;

  /// No description provided for @adsDoneBuyersSee.
  ///
  /// In en, this message translates to:
  /// **'Buyers can see it'**
  String get adsDoneBuyersSee;

  /// No description provided for @adsDoneThenBuyersSee.
  ///
  /// In en, this message translates to:
  /// **'Then buyers can see it'**
  String get adsDoneThenBuyersSee;

  /// No description provided for @adsSeeYourAd.
  ///
  /// In en, this message translates to:
  /// **'See your ad'**
  String get adsSeeYourAd;

  /// No description provided for @adsPostAnother.
  ///
  /// In en, this message translates to:
  /// **'Post another ad'**
  String get adsPostAnother;

  /// No description provided for @savedRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get savedRemoved;

  /// No description provided for @savedTabAds.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get savedTabAds;

  /// No description provided for @savedTabJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get savedTabJobs;

  /// No description provided for @savedAdsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved ad} other{{count} saved ads}}'**
  String savedAdsCount(int count);

  /// No description provided for @savedJobsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved job} other{{count} saved jobs}}'**
  String savedJobsCount(int count);

  /// No description provided for @savedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedTitle;

  /// No description provided for @savedRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove {title} from saved'**
  String savedRemoveItem(String title);

  /// No description provided for @savedNoAds.
  ///
  /// In en, this message translates to:
  /// **'No saved ads yet'**
  String get savedNoAds;

  /// No description provided for @savedNoAdsBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any ad to keep it here and come back to it later.'**
  String get savedNoAdsBody;

  /// No description provided for @savedBrowseAds.
  ///
  /// In en, this message translates to:
  /// **'Browse ads'**
  String get savedBrowseAds;

  /// No description provided for @savedNoJobs.
  ///
  /// In en, this message translates to:
  /// **'No saved jobs yet'**
  String get savedNoJobs;

  /// No description provided for @savedNoJobsBody.
  ///
  /// In en, this message translates to:
  /// **'Save jobs to compare them and apply later.'**
  String get savedNoJobsBody;

  /// No description provided for @savedFindJobs.
  ///
  /// In en, this message translates to:
  /// **'Find jobs'**
  String get savedFindJobs;

  /// No description provided for @ljPayOnDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Pay on discussion'**
  String get ljPayOnDiscussion;

  /// No description provided for @ljVerifiedNumber.
  ///
  /// In en, this message translates to:
  /// **'Verified number'**
  String get ljVerifiedNumber;

  /// No description provided for @ljUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get ljUrgent;

  /// No description provided for @ljEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount.'**
  String get ljEnterAmount;

  /// No description provided for @ljWholeAmounts.
  ///
  /// In en, this message translates to:
  /// **'Use whole amounts.'**
  String get ljWholeAmounts;

  /// No description provided for @ljTooSmall.
  ///
  /// In en, this message translates to:
  /// **'Too small: expected number to be >={n}'**
  String ljTooSmall(int n);

  /// No description provided for @ljTooBig.
  ///
  /// In en, this message translates to:
  /// **'Too big: expected number to be <={n}'**
  String ljTooBig(int n);

  /// No description provided for @ljWriteAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Write at least {n} characters.'**
  String ljWriteAtLeast(int n);

  /// No description provided for @ljPickKind.
  ///
  /// In en, this message translates to:
  /// **'Pick the kind of work.'**
  String get ljPickKind;

  /// No description provided for @ljLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'the title'**
  String get ljLabelTitle;

  /// No description provided for @ljLabelDescription.
  ///
  /// In en, this message translates to:
  /// **'the description'**
  String get ljLabelDescription;

  /// No description provided for @ljLabelPosterName.
  ///
  /// In en, this message translates to:
  /// **'the employer or shop name'**
  String get ljLabelPosterName;

  /// No description provided for @ljEnterOpenings.
  ///
  /// In en, this message translates to:
  /// **'Enter the number of openings.'**
  String get ljEnterOpenings;

  /// No description provided for @ljMaxOpenings.
  ///
  /// In en, this message translates to:
  /// **'Use at most {n} openings.'**
  String ljMaxOpenings(int n);

  /// No description provided for @ljLowestPayToo.
  ///
  /// In en, this message translates to:
  /// **'Enter the lowest pay too, or leave both empty.'**
  String get ljLowestPayToo;

  /// No description provided for @ljHighestBelowLowest.
  ///
  /// In en, this message translates to:
  /// **'The highest pay cannot be less than the lowest.'**
  String get ljHighestBelowLowest;

  /// No description provided for @ljPickCity.
  ///
  /// In en, this message translates to:
  /// **'Pick a city from the list.'**
  String get ljPickCity;

  /// No description provided for @ljListIntro.
  ///
  /// In en, this message translates to:
  /// **'Daily and monthly work near you. Call, WhatsApp or show interest in one tap.'**
  String get ljListIntro;

  /// No description provided for @ljSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Driver, cook, delivery, security'**
  String get ljSearchHint;

  /// No description provided for @ljClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get ljClearSearch;

  /// No description provided for @ljCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 local job} other{{count} local jobs}}'**
  String ljCount(int count);

  /// No description provided for @ljNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No local jobs match'**
  String get ljNoMatch;

  /// No description provided for @ljNothingFor.
  ///
  /// In en, this message translates to:
  /// **'Nothing for \"{query}\". Try a shorter word or fewer filters.'**
  String ljNothingFor(String query);

  /// No description provided for @ljTryFewerFilters.
  ///
  /// In en, this message translates to:
  /// **'Try fewer filters or another city.'**
  String get ljTryFewerFilters;

  /// No description provided for @ljReportJob.
  ///
  /// In en, this message translates to:
  /// **'Report this job'**
  String get ljReportJob;

  /// No description provided for @ljReportThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks. Our team checks reported jobs and removes the ones that break the rules.'**
  String get ljReportThanks;

  /// No description provided for @ljErrNotOpen.
  ///
  /// In en, this message translates to:
  /// **'This job is not open any more. See the similar jobs below.'**
  String get ljErrNotOpen;

  /// No description provided for @ljErrNoNumber.
  ///
  /// In en, this message translates to:
  /// **'This poster has not shared a number. Tap \"I am interested\" and they can call you.'**
  String get ljErrNoNumber;

  /// No description provided for @ljErrAlreadyInterested.
  ///
  /// In en, this message translates to:
  /// **'You already showed interest. The poster has your number.'**
  String get ljErrAlreadyInterested;

  /// No description provided for @ljErrForbidden.
  ///
  /// In en, this message translates to:
  /// **'Your account cannot do this right now. Contact support if this looks wrong.'**
  String get ljErrForbidden;

  /// No description provided for @ljFactPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get ljFactPaid;

  /// No description provided for @ljFactShift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get ljFactShift;

  /// No description provided for @ljFactWorkers.
  ///
  /// In en, this message translates to:
  /// **'Workers'**
  String get ljFactWorkers;

  /// No description provided for @ljFactOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings'**
  String get ljFactOpenings;

  /// No description provided for @ljFactStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get ljFactStarts;

  /// No description provided for @ljOwnerNote.
  ///
  /// In en, this message translates to:
  /// **'This is your post ({status}). Workers see it like this.'**
  String ljOwnerNote(String status);

  /// No description provided for @ljStaffPreview.
  ///
  /// In en, this message translates to:
  /// **'Staff preview: {status}. This post is not public.'**
  String ljStaffPreview(String status);

  /// No description provided for @ljFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled. The poster is not taking calls for it any more.'**
  String get ljFilled;

  /// No description provided for @ljFilledOn.
  ///
  /// In en, this message translates to:
  /// **'Filled on {date}. The poster is not taking calls for it any more.'**
  String ljFilledOn(String date);

  /// No description provided for @ljPostIsStatus.
  ///
  /// In en, this message translates to:
  /// **'This post is {status}. The poster is not taking calls for it any more.'**
  String ljPostIsStatus(String status);

  /// No description provided for @ljPostedAgo.
  ///
  /// In en, this message translates to:
  /// **'Posted {ago}'**
  String ljPostedAgo(String ago);

  /// No description provided for @ljViews.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 view} other{{count} views}}'**
  String ljViews(int count);

  /// No description provided for @ljAboutWorker.
  ///
  /// In en, this message translates to:
  /// **'About the worker'**
  String get ljAboutWorker;

  /// No description provided for @ljAboutWork.
  ///
  /// In en, this message translates to:
  /// **'About the work'**
  String get ljAboutWork;

  /// No description provided for @ljLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get ljLocation;

  /// No description provided for @ljPlaceAddressOnCall.
  ///
  /// In en, this message translates to:
  /// **'{place} · the exact address is shared on the call'**
  String ljPlaceAddressOnCall(String place);

  /// No description provided for @ljPostedBy.
  ///
  /// In en, this message translates to:
  /// **'Posted by'**
  String get ljPostedBy;

  /// No description provided for @ljMobileVerified.
  ///
  /// In en, this message translates to:
  /// **'Mobile verified'**
  String get ljMobileVerified;

  /// No description provided for @ljMobileNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Mobile not verified'**
  String get ljMobileNotVerified;

  /// No description provided for @ljMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {year}'**
  String ljMemberSince(int year);

  /// No description provided for @ljLivePosts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 live post} other{{count} live posts}}'**
  String ljLivePosts(int count);

  /// No description provided for @ljOpenUntil.
  ///
  /// In en, this message translates to:
  /// **'Open until {date}'**
  String ljOpenUntil(String date);

  /// No description provided for @ljStaySafe.
  ///
  /// In en, this message translates to:
  /// **'Stay safe: meet at the workplace in daylight. Never pay a fee, deposit or uniform charge to get a job. {site} never asks for an OTP.'**
  String ljStaySafe(String site);

  /// No description provided for @ljSimilarNear.
  ///
  /// In en, this message translates to:
  /// **'Similar jobs near you'**
  String get ljSimilarNear;

  /// No description provided for @ljCouldNotOpenDialer.
  ///
  /// In en, this message translates to:
  /// **'Could not open the dialer. The number is {phone}'**
  String ljCouldNotOpenDialer(String phone);

  /// No description provided for @ljCouldNotOpenWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Could not open WhatsApp. The number is {phone}'**
  String ljCouldNotOpenWhatsapp(String phone);

  /// No description provided for @ljInterestSent.
  ///
  /// In en, this message translates to:
  /// **'{name} has your number now. Most posters call within a day.'**
  String ljInterestSent(String name);

  /// No description provided for @ljNumberHidden.
  ///
  /// In en, this message translates to:
  /// **'Number is hidden: {masked}'**
  String ljNumberHidden(String masked);

  /// No description provided for @ljPosterNumber.
  ///
  /// In en, this message translates to:
  /// **'Poster\'s number: {phone}'**
  String ljPosterNumber(String phone);

  /// No description provided for @ljChatPoster.
  ///
  /// In en, this message translates to:
  /// **'Chat with the poster'**
  String get ljChatPoster;

  /// No description provided for @ljSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get ljSent;

  /// No description provided for @ljInterested.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get ljInterested;

  /// No description provided for @ljIAmInterested.
  ///
  /// In en, this message translates to:
  /// **'I am interested'**
  String get ljIAmInterested;

  /// No description provided for @ljInterestBody.
  ///
  /// In en, this message translates to:
  /// **'{name} gets your name and mobile number and can call you.'**
  String ljInterestBody(String name);

  /// No description provided for @ljInterestLineLabel.
  ///
  /// In en, this message translates to:
  /// **'A line for the poster (optional)'**
  String get ljInterestLineLabel;

  /// No description provided for @ljInterestLineHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. I have 2 years of experience and live nearby. I can start tomorrow.'**
  String get ljInterestLineHint;

  /// No description provided for @ljNeverPay.
  ///
  /// In en, this message translates to:
  /// **'Never pay a fee or deposit to get a job.'**
  String get ljNeverPay;

  /// No description provided for @ljSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get ljSend;

  /// No description provided for @ljSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get ljSending;

  /// No description provided for @ljPickReason.
  ///
  /// In en, this message translates to:
  /// **'Pick a reason.'**
  String get ljPickReason;

  /// No description provided for @ljTellWhatWrong.
  ///
  /// In en, this message translates to:
  /// **'Tell us what is wrong.'**
  String get ljTellWhatWrong;

  /// No description provided for @ljReportAnonymous.
  ///
  /// In en, this message translates to:
  /// **'The poster is not told who reported.'**
  String get ljReportAnonymous;

  /// No description provided for @ljWhatWrong.
  ///
  /// In en, this message translates to:
  /// **'What is wrong?'**
  String get ljWhatWrong;

  /// No description provided for @ljAnythingElse.
  ///
  /// In en, this message translates to:
  /// **'Anything else (optional)'**
  String get ljAnythingElse;

  /// No description provided for @ljSendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get ljSendReport;

  /// No description provided for @ljChooseLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose {label}'**
  String ljChooseLabel(String label);

  /// No description provided for @ljYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get ljYes;

  /// No description provided for @ljNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get ljNo;

  /// No description provided for @ljFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get ljFrom;

  /// No description provided for @ljTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get ljTo;

  /// No description provided for @ljPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get ljPickDate;

  /// No description provided for @ljEgYear.
  ///
  /// In en, this message translates to:
  /// **'e.g. {year}'**
  String ljEgYear(int year);

  /// No description provided for @ljPickLabel.
  ///
  /// In en, this message translates to:
  /// **'Pick {label}'**
  String ljPickLabel(String label);

  /// No description provided for @ljPlaceChange.
  ///
  /// In en, this message translates to:
  /// **'{label}: {place}. Change'**
  String ljPlaceChange(String label, String place);

  /// No description provided for @ljPick.
  ///
  /// In en, this message translates to:
  /// **'Pick'**
  String get ljPick;

  /// No description provided for @ljChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get ljChange;

  /// No description provided for @ljNoPlaceMatch.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get ljNoPlaceMatch;

  /// No description provided for @ljKeepTyping.
  ///
  /// In en, this message translates to:
  /// **'Keep typing, or try another spelling.'**
  String get ljKeepTyping;

  /// No description provided for @ljCheckForm.
  ///
  /// In en, this message translates to:
  /// **'Please check the form'**
  String get ljCheckForm;

  /// No description provided for @ljStepKind.
  ///
  /// In en, this message translates to:
  /// **'Kaam'**
  String get ljStepKind;

  /// No description provided for @ljStepKindHead.
  ///
  /// In en, this message translates to:
  /// **'What kind of work?'**
  String get ljStepKindHead;

  /// No description provided for @ljStepDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get ljStepDetails;

  /// No description provided for @ljStepDetailsHead.
  ///
  /// In en, this message translates to:
  /// **'Describe the work'**
  String get ljStepDetailsHead;

  /// No description provided for @ljStepPay.
  ///
  /// In en, this message translates to:
  /// **'Pay & place'**
  String get ljStepPay;

  /// No description provided for @ljStepPayHead.
  ///
  /// In en, this message translates to:
  /// **'Pay and place'**
  String get ljStepPayHead;

  /// No description provided for @ljStepReview.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get ljStepReview;

  /// No description provided for @ljStepReviewHead.
  ///
  /// In en, this message translates to:
  /// **'Check your post'**
  String get ljStepReviewHead;

  /// No description provided for @ljStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total}: {name}'**
  String ljStepOf(int n, int total, String name);

  /// No description provided for @ljStepLine.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total} · {name}'**
  String ljStepLine(int n, int total, String name);

  /// No description provided for @ljFreeMinute.
  ///
  /// In en, this message translates to:
  /// **'Free, takes about a minute'**
  String get ljFreeMinute;

  /// No description provided for @ljPostTitle.
  ///
  /// In en, this message translates to:
  /// **'Post a local job'**
  String get ljPostTitle;

  /// No description provided for @ljEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your post'**
  String get ljEditTitle;

  /// No description provided for @ljFieldsFailedLong.
  ///
  /// In en, this message translates to:
  /// **'The questions for this kind of work could not be loaded. Check your connection and try again.'**
  String get ljFieldsFailedLong;

  /// No description provided for @ljFieldsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the questions for this kind of work…'**
  String get ljFieldsLoading;

  /// No description provided for @ljFieldsFailed.
  ///
  /// In en, this message translates to:
  /// **'The questions for this kind of work could not be loaded'**
  String get ljFieldsFailed;

  /// No description provided for @ljCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection, then try again.'**
  String get ljCheckConnection;

  /// No description provided for @ljLimitHit.
  ///
  /// In en, this message translates to:
  /// **'You have used your free posts'**
  String get ljLimitHit;

  /// No description provided for @ljCheckPost.
  ///
  /// In en, this message translates to:
  /// **'Please check your post'**
  String get ljCheckPost;

  /// No description provided for @ljGoMyPosts.
  ///
  /// In en, this message translates to:
  /// **'Go to my posts'**
  String get ljGoMyPosts;

  /// No description provided for @ljSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get ljSaveChanges;

  /// No description provided for @ljSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get ljSaveDraft;

  /// No description provided for @ljPostJob.
  ///
  /// In en, this message translates to:
  /// **'Post job'**
  String get ljPostJob;

  /// No description provided for @ljContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get ljContinue;

  /// No description provided for @ljPostingBecause.
  ///
  /// In en, this message translates to:
  /// **'I am posting because *'**
  String get ljPostingBecause;

  /// No description provided for @ljNeedWorker.
  ///
  /// In en, this message translates to:
  /// **'I need a worker'**
  String get ljNeedWorker;

  /// No description provided for @ljNeedWork.
  ///
  /// In en, this message translates to:
  /// **'I need work'**
  String get ljNeedWork;

  /// No description provided for @ljKindRequired.
  ///
  /// In en, this message translates to:
  /// **'Kind of work *'**
  String get ljKindRequired;

  /// No description provided for @ljJobTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Job title *'**
  String get ljJobTitleLabel;

  /// No description provided for @ljTitleHintSeek.
  ///
  /// In en, this message translates to:
  /// **'e.g. Experienced driver looking for full-time work'**
  String get ljTitleHintSeek;

  /// No description provided for @ljTitleHintHire.
  ///
  /// In en, this message translates to:
  /// **'e.g. Delivery partner with own bike'**
  String get ljTitleHintHire;

  /// No description provided for @ljNameLabelSeek.
  ///
  /// In en, this message translates to:
  /// **'Your name *'**
  String get ljNameLabelSeek;

  /// No description provided for @ljNameLabelHire.
  ///
  /// In en, this message translates to:
  /// **'Your name or shop name *'**
  String get ljNameLabelHire;

  /// No description provided for @ljNameHintSeek.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ramesh Kumar'**
  String get ljNameHintSeek;

  /// No description provided for @ljNameHintHire.
  ///
  /// In en, this message translates to:
  /// **'e.g. Shree Retail Mart'**
  String get ljNameHintHire;

  /// No description provided for @ljTiming.
  ///
  /// In en, this message translates to:
  /// **'Timing'**
  String get ljTiming;

  /// No description provided for @ljHowManySeek.
  ///
  /// In en, this message translates to:
  /// **'How many workers (you and your team)?'**
  String get ljHowManySeek;

  /// No description provided for @ljHowManyHire.
  ///
  /// In en, this message translates to:
  /// **'How many people?'**
  String get ljHowManyHire;

  /// No description provided for @ljUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to {n}'**
  String ljUpTo(int n);

  /// No description provided for @ljStartSeek.
  ///
  /// In en, this message translates to:
  /// **'Free to start from (optional)'**
  String get ljStartSeek;

  /// No description provided for @ljStartHire.
  ///
  /// In en, this message translates to:
  /// **'Work starts on (optional)'**
  String get ljStartHire;

  /// No description provided for @ljClearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear the date'**
  String get ljClearDate;

  /// No description provided for @ljUrgentSeek.
  ///
  /// In en, this message translates to:
  /// **'Urgent: I can start at once'**
  String get ljUrgentSeek;

  /// No description provided for @ljUrgentHire.
  ///
  /// In en, this message translates to:
  /// **'Urgent: I need someone today or tomorrow'**
  String get ljUrgentHire;

  /// No description provided for @ljDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description *'**
  String get ljDescriptionLabel;

  /// No description provided for @ljDescHintSeek.
  ///
  /// In en, this message translates to:
  /// **'Your experience, the areas you can work in, when you are free…'**
  String get ljDescHintSeek;

  /// No description provided for @ljDescHintHire.
  ///
  /// In en, this message translates to:
  /// **'What the work is, timing, pay day, what you provide (meals, stay)…'**
  String get ljDescHintHire;

  /// No description provided for @ljAtLeastChars.
  ///
  /// In en, this message translates to:
  /// **'At least {n} characters.'**
  String ljAtLeastChars(int n);

  /// No description provided for @ljNoPhoneInDesc.
  ///
  /// In en, this message translates to:
  /// **'Don\'t add phone numbers: people reach you safely through the Call and WhatsApp buttons.'**
  String get ljNoPhoneInDesc;

  /// No description provided for @ljPayExpect.
  ///
  /// In en, this message translates to:
  /// **'Pay you expect'**
  String get ljPayExpect;

  /// No description provided for @ljPay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get ljPay;

  /// No description provided for @ljUpToOptional.
  ///
  /// In en, this message translates to:
  /// **'Up to (optional)'**
  String get ljUpToOptional;

  /// No description provided for @ljPayHintSeek.
  ///
  /// In en, this message translates to:
  /// **'{preview}. Leave both empty for \"pay on discussion\".'**
  String ljPayHintSeek(String preview);

  /// No description provided for @ljPayHintHire.
  ///
  /// In en, this message translates to:
  /// **'{preview}. Leave both empty for \"pay on discussion\", but posts with clear pay get more calls.'**
  String ljPayHintHire(String preview);

  /// No description provided for @ljCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get ljCity;

  /// No description provided for @ljTypeCity.
  ///
  /// In en, this message translates to:
  /// **'Type your city'**
  String get ljTypeCity;

  /// No description provided for @ljLocality.
  ///
  /// In en, this message translates to:
  /// **'Area or locality'**
  String get ljLocality;

  /// No description provided for @ljLocalityHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, e.g. your area'**
  String get ljLocalityHint;

  /// No description provided for @ljPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'People see the area, never your exact address. Your number stays hidden until a signed-in person taps Call.'**
  String get ljPrivacyNote;

  /// No description provided for @ljRowPosting.
  ///
  /// In en, this message translates to:
  /// **'Posting'**
  String get ljRowPosting;

  /// No description provided for @ljRowKind.
  ///
  /// In en, this message translates to:
  /// **'Kind of work'**
  String get ljRowKind;

  /// No description provided for @ljRowTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get ljRowTitle;

  /// No description provided for @ljRowName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get ljRowName;

  /// No description provided for @ljRowEmployer.
  ///
  /// In en, this message translates to:
  /// **'Employer'**
  String get ljRowEmployer;

  /// No description provided for @ljRowPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get ljRowPlace;

  /// No description provided for @ljRowDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get ljRowDescription;

  /// No description provided for @ljFreePosts.
  ///
  /// In en, this message translates to:
  /// **'You can post {count} jobs free every {days} days.'**
  String ljFreePosts(int count, int days);

  /// No description provided for @ljAutoPublish.
  ///
  /// In en, this message translates to:
  /// **'Most posts go live at once; some are checked first.'**
  String get ljAutoPublish;

  /// No description provided for @ljTeamChecks.
  ///
  /// In en, this message translates to:
  /// **'Our team checks every post first, usually within 30 minutes.'**
  String get ljTeamChecks;

  /// No description provided for @ljAddMobileFirst.
  ///
  /// In en, this message translates to:
  /// **'Add a mobile number to your account first'**
  String get ljAddMobileFirst;

  /// No description provided for @ljAddMobileBody.
  ///
  /// In en, this message translates to:
  /// **'Workers call you on it. You can fill the form and save a draft now, then send it once your number is added.'**
  String get ljAddMobileBody;

  /// No description provided for @ljAddNumber.
  ///
  /// In en, this message translates to:
  /// **'Add your number'**
  String get ljAddNumber;

  /// No description provided for @ljDoneDraft.
  ///
  /// In en, this message translates to:
  /// **'Saved as a draft'**
  String get ljDoneDraft;

  /// No description provided for @ljDoneChangesLive.
  ///
  /// In en, this message translates to:
  /// **'Your changes are live'**
  String get ljDoneChangesLive;

  /// No description provided for @ljDoneLive.
  ///
  /// In en, this message translates to:
  /// **'Your job is live'**
  String get ljDoneLive;

  /// No description provided for @ljDoneChangesReview.
  ///
  /// In en, this message translates to:
  /// **'Your changes are in review'**
  String get ljDoneChangesReview;

  /// No description provided for @ljDoneReview.
  ///
  /// In en, this message translates to:
  /// **'Job sent for review'**
  String get ljDoneReview;

  /// No description provided for @ljDoneDraftBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is saved. Send it from My posts when you are ready.'**
  String ljDoneDraftBody(String title);

  /// No description provided for @ljDoneLiveBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is live. People nearby can call or WhatsApp you now.'**
  String ljDoneLiveBody(String title);

  /// No description provided for @ljDoneReviewBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" goes live after a quick check, usually within 30 minutes.'**
  String ljDoneReviewBody(String title);

  /// No description provided for @ljJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get ljJustNow;

  /// No description provided for @ljQuickCheck.
  ///
  /// In en, this message translates to:
  /// **'Quick check by our team'**
  String get ljQuickCheck;

  /// No description provided for @ljPassed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get ljPassed;

  /// No description provided for @ljAfterSend.
  ///
  /// In en, this message translates to:
  /// **'After you send it'**
  String get ljAfterSend;

  /// No description provided for @ljAbout30.
  ///
  /// In en, this message translates to:
  /// **'About 30 minutes'**
  String get ljAbout30;

  /// No description provided for @ljLiveCanCall.
  ///
  /// In en, this message translates to:
  /// **'Live: people can call you'**
  String get ljLiveCanCall;

  /// No description provided for @ljNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get ljNow;

  /// No description provided for @ljWeWillTell.
  ///
  /// In en, this message translates to:
  /// **'We will let you know'**
  String get ljWeWillTell;

  /// No description provided for @ljMyPosts.
  ///
  /// In en, this message translates to:
  /// **'My posts'**
  String get ljMyPosts;

  /// No description provided for @ljSeeInReview.
  ///
  /// In en, this message translates to:
  /// **'See posts in review'**
  String get ljSeeInReview;

  /// No description provided for @ljSeeYourPost.
  ///
  /// In en, this message translates to:
  /// **'See your post'**
  String get ljSeeYourPost;

  /// No description provided for @ljPreviewPost.
  ///
  /// In en, this message translates to:
  /// **'Preview your post'**
  String get ljPreviewPost;

  /// No description provided for @ljPostAnother.
  ///
  /// In en, this message translates to:
  /// **'Post another job'**
  String get ljPostAnother;

  /// No description provided for @ljEmptyActive.
  ///
  /// In en, this message translates to:
  /// **'No live posts right now.'**
  String get ljEmptyActive;

  /// No description provided for @ljEmptyPending.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting for review. New posts show here while our team checks them.'**
  String get ljEmptyPending;

  /// No description provided for @ljEmptyDraft.
  ///
  /// In en, this message translates to:
  /// **'No drafts.'**
  String get ljEmptyDraft;

  /// No description provided for @ljEmptyClosed.
  ///
  /// In en, this message translates to:
  /// **'Posts you mark as filled show up here.'**
  String get ljEmptyClosed;

  /// No description provided for @ljEmptyExpired.
  ///
  /// In en, this message translates to:
  /// **'No expired posts.'**
  String get ljEmptyExpired;

  /// No description provided for @ljEmptyRejected.
  ///
  /// In en, this message translates to:
  /// **'Nothing was turned down.'**
  String get ljEmptyRejected;

  /// No description provided for @ljEmptyRemoved.
  ///
  /// In en, this message translates to:
  /// **'Nothing was removed.'**
  String get ljEmptyRemoved;

  /// No description provided for @ljMyIntroCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 post · workers and staff you are hiring nearby} other{{count} posts · workers and staff you are hiring nearby}}'**
  String ljMyIntroCount(int count);

  /// No description provided for @ljMyIntro.
  ///
  /// In en, this message translates to:
  /// **'Daily work and staff you are hiring nearby'**
  String get ljMyIntro;

  /// No description provided for @ljInReviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 post in review} other{{count} posts in review}}'**
  String ljInReviewCount(int count);

  /// No description provided for @ljInReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Usually live within 30 minutes. We check the pay and details so workers stay safe.'**
  String get ljInReviewBody;

  /// No description provided for @ljMyLocalPosts.
  ///
  /// In en, this message translates to:
  /// **'My local posts'**
  String get ljMyLocalPosts;

  /// No description provided for @ljNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get ljNothingHere;

  /// No description provided for @ljNotPostedYet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t posted a job yet'**
  String get ljNotPostedYet;

  /// No description provided for @ljPickAnotherTab.
  ///
  /// In en, this message translates to:
  /// **'Pick another tab.'**
  String get ljPickAnotherTab;

  /// No description provided for @ljPostFreePitch.
  ///
  /// In en, this message translates to:
  /// **'Post a local job free. People nearby call or WhatsApp you directly.'**
  String get ljPostFreePitch;

  /// No description provided for @ljShowAllPosts.
  ///
  /// In en, this message translates to:
  /// **'Show all posts'**
  String get ljShowAllPosts;

  /// No description provided for @ljActSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send for review'**
  String get ljActSubmit;

  /// No description provided for @ljActSubmitDone.
  ///
  /// In en, this message translates to:
  /// **'Sent. It goes live after a quick check.'**
  String get ljActSubmitDone;

  /// No description provided for @ljActRenew.
  ///
  /// In en, this message translates to:
  /// **'Renew free'**
  String get ljActRenew;

  /// No description provided for @ljActRenewDone.
  ///
  /// In en, this message translates to:
  /// **'Renewed.'**
  String get ljActRenewDone;

  /// No description provided for @ljActClose.
  ///
  /// In en, this message translates to:
  /// **'Mark as filled'**
  String get ljActClose;

  /// No description provided for @ljActCloseDone.
  ///
  /// In en, this message translates to:
  /// **'Closed. Workers see it is filled.'**
  String get ljActCloseDone;

  /// No description provided for @ljActDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get ljActDeleteDone;

  /// No description provided for @ljCloseQ.
  ///
  /// In en, this message translates to:
  /// **'Mark this job as filled?'**
  String get ljCloseQ;

  /// No description provided for @ljCloseBody.
  ///
  /// In en, this message translates to:
  /// **'It stops showing in search and workers see it is filled. Your number is no longer shown. You can renew it later if you need someone again.'**
  String get ljCloseBody;

  /// No description provided for @ljNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get ljNotYet;

  /// No description provided for @ljDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this post?'**
  String get ljDeleteQ;

  /// No description provided for @ljDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It is removed for workers at once and can\'t be brought back. A deleted post still counts towards your free posts.'**
  String get ljDeleteBody;

  /// No description provided for @ljKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get ljKeepIt;

  /// No description provided for @ljDeletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get ljDeletePost;

  /// No description provided for @ljEditToFix.
  ///
  /// In en, this message translates to:
  /// **'Edit the post to fix it.'**
  String get ljEditToFix;

  /// No description provided for @ljNoCityYet.
  ///
  /// In en, this message translates to:
  /// **'No city yet'**
  String get ljNoCityYet;

  /// No description provided for @ljPlacePosted.
  ///
  /// In en, this message translates to:
  /// **'{place} · posted {ago}'**
  String ljPlacePosted(String place, String ago);

  /// No description provided for @ljContacts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 call or WhatsApp} other{{count} calls and WhatsApps}}'**
  String ljContacts(int count);

  /// No description provided for @ljInterestedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} interested'**
  String ljInterestedCount(int count);

  /// No description provided for @ljSaves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 save} other{{count} saves}}'**
  String ljSaves(int count);

  /// No description provided for @ljExpiresToday.
  ///
  /// In en, this message translates to:
  /// **'Expires today'**
  String get ljExpiresToday;

  /// No description provided for @ljExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Expires in 1 day} other{Expires in {count} days}}'**
  String ljExpiresIn(int count);

  /// No description provided for @ljLiveFor.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Live for 1 more day} other{Live for {count} more days}}'**
  String ljLiveFor(int count);

  /// No description provided for @ljRemovedByTeam.
  ///
  /// In en, this message translates to:
  /// **'Removed by our team.'**
  String get ljRemovedByTeam;

  /// No description provided for @ljFixAndSend.
  ///
  /// In en, this message translates to:
  /// **'Fix it and send it again.'**
  String get ljFixAndSend;

  /// No description provided for @ljTeamChecksPay.
  ///
  /// In en, this message translates to:
  /// **'Our team checks the pay and details, usually within 30 minutes.'**
  String get ljTeamChecksPay;

  /// No description provided for @ljEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get ljEdit;

  /// No description provided for @ljSeeInterested.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{See 1 interested person and their numbers} other{See {count} interested people and their numbers}}'**
  String ljSeeInterested(int count);

  /// No description provided for @ljCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open {link}'**
  String ljCouldNotOpen(String link);

  /// No description provided for @ljInterestedPeople.
  ///
  /// In en, this message translates to:
  /// **'Interested people'**
  String get ljInterestedPeople;

  /// No description provided for @ljInterestSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person · {contacts} so far} other{{count} people · {contacts} so far}}'**
  String ljInterestSummary(int count, String contacts);

  /// No description provided for @ljSharedNumberNote.
  ///
  /// In en, this message translates to:
  /// **'They shared their number by tapping \"I am interested\". Call them only about this work.'**
  String get ljSharedNumberNote;

  /// No description provided for @ljNoNumber.
  ///
  /// In en, this message translates to:
  /// **'No number'**
  String get ljNoNumber;

  /// No description provided for @ljCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get ljCall;

  /// No description provided for @ljNobodyYet.
  ///
  /// In en, this message translates to:
  /// **'Nobody yet'**
  String get ljNobodyYet;

  /// No description provided for @ljNobodyActive.
  ///
  /// In en, this message translates to:
  /// **'When someone taps \"I am interested\", their name and number show here. Share your post on WhatsApp to reach more people.'**
  String get ljNobodyActive;

  /// No description provided for @ljNobodyNotLive.
  ///
  /// In en, this message translates to:
  /// **'People can show interest once the post is live.'**
  String get ljNobodyNotLive;

  /// No description provided for @chatToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chatToday;

  /// No description provided for @chatYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatYesterday;

  /// No description provided for @chatUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get chatUpdate;

  /// No description provided for @chatNoMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chatNoMessages;

  /// No description provided for @chatMessageDeleted.
  ///
  /// In en, this message translates to:
  /// **'This message was deleted'**
  String get chatMessageDeleted;

  /// No description provided for @chatOffer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get chatOffer;

  /// No description provided for @chatPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatPhoto;

  /// No description provided for @chatFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get chatFile;

  /// No description provided for @chatPreviewMine.
  ///
  /// In en, this message translates to:
  /// **'You: {text}'**
  String chatPreviewMine(String text);

  /// No description provided for @chatMute8h.
  ///
  /// In en, this message translates to:
  /// **'Mute for 8 hours'**
  String get chatMute8h;

  /// No description provided for @chatMuteWeek.
  ///
  /// In en, this message translates to:
  /// **'Mute for a week'**
  String get chatMuteWeek;

  /// No description provided for @chatMuteForever.
  ///
  /// In en, this message translates to:
  /// **'Mute until I turn it back on'**
  String get chatMuteForever;

  /// No description provided for @chatFilesOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open your files. Try again.'**
  String get chatFilesOpenFailed;

  /// No description provided for @chatFileTypes.
  ///
  /// In en, this message translates to:
  /// **'You can send {types} files.'**
  String chatFileTypes(String types);

  /// No description provided for @chatFileTooBig.
  ///
  /// In en, this message translates to:
  /// **'Files can be at most {mb} MB.'**
  String chatFileTooBig(int mb);

  /// No description provided for @chatFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file is empty.'**
  String get chatFileEmpty;

  /// No description provided for @chatAcceptQ.
  ///
  /// In en, this message translates to:
  /// **'Accept {amount}?'**
  String chatAcceptQ(String amount);

  /// No description provided for @chatAcceptBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is told at once. Meet in a safe place and check everything before you pay or hand over.'**
  String chatAcceptBody(String name);

  /// No description provided for @chatAcceptOffer.
  ///
  /// In en, this message translates to:
  /// **'Accept offer'**
  String get chatAcceptOffer;

  /// No description provided for @chatDeclineQ.
  ///
  /// In en, this message translates to:
  /// **'Decline this offer?'**
  String get chatDeclineQ;

  /// No description provided for @chatDeclineBody.
  ///
  /// In en, this message translates to:
  /// **'{name} can send a new offer while offers are left.'**
  String chatDeclineBody(String name);

  /// No description provided for @chatDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get chatDecline;

  /// No description provided for @chatWithdrawQ.
  ///
  /// In en, this message translates to:
  /// **'Withdraw your offer?'**
  String get chatWithdrawQ;

  /// No description provided for @chatWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'You can make a new offer afterwards while offers are left.'**
  String get chatWithdrawBody;

  /// No description provided for @chatWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get chatWithdraw;

  /// No description provided for @chatUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get chatUnmute;

  /// No description provided for @chatArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive chat'**
  String get chatArchive;

  /// No description provided for @chatUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Move back to inbox'**
  String get chatUnarchive;

  /// No description provided for @chatReportWho.
  ///
  /// In en, this message translates to:
  /// **'Report {name}'**
  String chatReportWho(String name);

  /// No description provided for @chatUnblockWho.
  ///
  /// In en, this message translates to:
  /// **'Unblock {name}'**
  String chatUnblockWho(String name);

  /// No description provided for @chatBlockWho.
  ///
  /// In en, this message translates to:
  /// **'Block {name}'**
  String chatBlockWho(String name);

  /// No description provided for @chatReportThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks. Our team reads reported chats and blocks people who break the rules.'**
  String get chatReportThanks;

  /// No description provided for @chatBlockQ.
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String chatBlockQ(String name);

  /// No description provided for @chatBlockBody.
  ///
  /// In en, this message translates to:
  /// **'{name} can\'t message you or make offers in any chat. They are not told. You can unblock them here later.'**
  String chatBlockBody(String name);

  /// No description provided for @chatBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get chatBlock;

  /// No description provided for @chatLoadingChat.
  ///
  /// In en, this message translates to:
  /// **'Loading chat'**
  String get chatLoadingChat;

  /// No description provided for @chatUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This chat is not available'**
  String get chatUnavailable;

  /// No description provided for @chatUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been removed, or it is not yours.'**
  String get chatUnavailableBody;

  /// No description provided for @chatPhoneVerified.
  ///
  /// In en, this message translates to:
  /// **'Phone verified'**
  String get chatPhoneVerified;

  /// No description provided for @chatMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {year}'**
  String chatMemberSince(int year);

  /// No description provided for @chatMuted.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get chatMuted;

  /// No description provided for @chatArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get chatArchived;

  /// No description provided for @chatOptions.
  ///
  /// In en, this message translates to:
  /// **'Chat options'**
  String get chatOptions;

  /// No description provided for @chatDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get chatDismiss;

  /// No description provided for @chatBackToChats.
  ///
  /// In en, this message translates to:
  /// **'Back to chats'**
  String get chatBackToChats;

  /// No description provided for @chatShowOlder.
  ///
  /// In en, this message translates to:
  /// **'Show older messages'**
  String get chatShowOlder;

  /// No description provided for @chatSafetyTip.
  ///
  /// In en, this message translates to:
  /// **'Stay safe: meet in public, check the item first, and never share an OTP or pay a token amount in advance.'**
  String get chatSafetyTip;

  /// No description provided for @chatSayHi.
  ///
  /// In en, this message translates to:
  /// **'Say hi to {name}. Ask about the price, condition or a good time to meet.'**
  String chatSayHi(String name);

  /// No description provided for @chatSubjectClosed.
  ///
  /// In en, this message translates to:
  /// **'This {type} is {status}. You can still chat; offers are closed.'**
  String chatSubjectClosed(String type, String status);

  /// No description provided for @chatQuickReplies.
  ///
  /// In en, this message translates to:
  /// **'Quick replies'**
  String get chatQuickReplies;

  /// No description provided for @chatCaptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add a caption below, or just send.'**
  String get chatCaptionHint;

  /// No description provided for @chatRemoveAttachment.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get chatRemoveAttachment;

  /// No description provided for @chatAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach a photo or file'**
  String get chatAttach;

  /// No description provided for @chatAddCaption.
  ///
  /// In en, this message translates to:
  /// **'Add a caption'**
  String get chatAddCaption;

  /// No description provided for @chatTypeMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get chatTypeMessage;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @chatYouBlocked.
  ///
  /// In en, this message translates to:
  /// **'You blocked {name}. Unblock to send messages and offers again.'**
  String chatYouBlocked(String name);

  /// No description provided for @chatLocked.
  ///
  /// In en, this message translates to:
  /// **'You can\'t send messages in this chat right now. {name} may have blocked you or closed their account, or your messaging may be paused. Contact support if this looks wrong.'**
  String chatLocked(String name);

  /// No description provided for @chatUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get chatUnblock;

  /// No description provided for @chatMakeOfferShort.
  ///
  /// In en, this message translates to:
  /// **'Make offer'**
  String get chatMakeOfferShort;

  /// No description provided for @chatPriceAgreed.
  ///
  /// In en, this message translates to:
  /// **'Price agreed'**
  String get chatPriceAgreed;

  /// No description provided for @chatLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to see your chats'**
  String get chatLoginTitle;

  /// No description provided for @chatLoginBody.
  ///
  /// In en, this message translates to:
  /// **'Chat with sellers, buyers and posters without sharing your number.'**
  String get chatLoginBody;

  /// No description provided for @chatLoginOrSignUp.
  ///
  /// In en, this message translates to:
  /// **'Log in or sign up'**
  String get chatLoginOrSignUp;

  /// No description provided for @chatLoadingChats.
  ///
  /// In en, this message translates to:
  /// **'Loading chats'**
  String get chatLoadingChats;

  /// No description provided for @chatNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get chatNoMatches;

  /// No description provided for @chatNoChats.
  ///
  /// In en, this message translates to:
  /// **'No chats here'**
  String get chatNoChats;

  /// No description provided for @chatNoMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'No chats match your search. Try a name or an ad title.'**
  String get chatNoMatchesBody;

  /// No description provided for @chatNoChatsBody.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Chat\" on any ad or local job to start. Your number stays private.'**
  String get chatNoChatsBody;

  /// No description provided for @chatNothingUnder.
  ///
  /// In en, this message translates to:
  /// **'Nothing under {filter} right now.'**
  String chatNothingUnder(String filter);

  /// No description provided for @chatBrowseAds.
  ///
  /// In en, this message translates to:
  /// **'Browse ads'**
  String get chatBrowseAds;

  /// No description provided for @chatSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or ad'**
  String get chatSearchHint;

  /// No description provided for @chatFilterShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get chatFilterShow;

  /// No description provided for @chatFilterAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get chatFilterAbout;

  /// No description provided for @chatEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get chatEverything;

  /// No description provided for @chatUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String chatUnreadCount(String count);

  /// No description provided for @chatBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get chatBlocked;

  /// No description provided for @chatOfferWaiting.
  ///
  /// In en, this message translates to:
  /// **'An offer is waiting'**
  String get chatOfferWaiting;

  /// No description provided for @chatSignInEnded.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in has ended. Log in again to keep chatting.'**
  String get chatSignInEnded;

  /// No description provided for @chatNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'This is no longer available. Pull down to see the latest.'**
  String get chatNoLongerAvailable;

  /// No description provided for @chatRiskWarning.
  ///
  /// In en, this message translates to:
  /// **'Be careful: this message has {flags}. Keep the chat here, never pay in advance and never share an OTP.'**
  String chatRiskWarning(String flags);

  /// No description provided for @chatAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get chatAnd;

  /// No description provided for @chatNotSent.
  ///
  /// In en, this message translates to:
  /// **'Not sent · Tap to retry'**
  String get chatNotSent;

  /// No description provided for @chatEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited · '**
  String get chatEdited;

  /// No description provided for @chatSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get chatSending;

  /// No description provided for @chatRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chatRead;

  /// No description provided for @chatSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get chatSent;

  /// No description provided for @chatYourOfferSem.
  ///
  /// In en, this message translates to:
  /// **'Your offer: {amount}, {status}'**
  String chatYourOfferSem(String amount, String status);

  /// No description provided for @chatOfferFromSem.
  ///
  /// In en, this message translates to:
  /// **'Offer from {name}: {amount}, {status}'**
  String chatOfferFromSem(String name, String amount, String status);

  /// No description provided for @chatCounterFromYou.
  ///
  /// In en, this message translates to:
  /// **'Counter offer from you'**
  String get chatCounterFromYou;

  /// No description provided for @chatCounterFrom.
  ///
  /// In en, this message translates to:
  /// **'Counter offer from {name}'**
  String chatCounterFrom(String name);

  /// No description provided for @chatOfferFromYou.
  ///
  /// In en, this message translates to:
  /// **'Offer from you'**
  String get chatOfferFromYou;

  /// No description provided for @chatOfferFrom.
  ///
  /// In en, this message translates to:
  /// **'Offer from {name}'**
  String chatOfferFrom(String name);

  /// No description provided for @chatOpenUntil.
  ///
  /// In en, this message translates to:
  /// **'Open until {time}, {day}'**
  String chatOpenUntil(String time, String day);

  /// No description provided for @chatPhotoSem.
  ///
  /// In en, this message translates to:
  /// **'Photo {name}'**
  String chatPhotoSem(String name);

  /// No description provided for @chatSavePhoto.
  ///
  /// In en, this message translates to:
  /// **'Save photo'**
  String get chatSavePhoto;

  /// No description provided for @chatPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'The photo could not be loaded'**
  String get chatPhotoFailed;

  /// No description provided for @chatSavedFile.
  ///
  /// In en, this message translates to:
  /// **'Saved {name}'**
  String chatSavedFile(String name);

  /// No description provided for @chatDownloadSem.
  ///
  /// In en, this message translates to:
  /// **'Download {name}, {size}'**
  String chatDownloadSem(String name, String size);

  /// No description provided for @chatOfferBounds.
  ///
  /// In en, this message translates to:
  /// **'Between {min} and {max}.'**
  String chatOfferBounds(String min, String max);

  /// No description provided for @chatEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount.'**
  String get chatEnterAmount;

  /// No description provided for @chatCounterTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a counter offer'**
  String get chatCounterTitle;

  /// No description provided for @chatMakeOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Make an offer'**
  String get chatMakeOfferTitle;

  /// No description provided for @chatTheyOffered.
  ///
  /// In en, this message translates to:
  /// **'They offered {amount}. What would you accept?'**
  String chatTheyOffered(String amount);

  /// No description provided for @chatOfferIntro.
  ///
  /// In en, this message translates to:
  /// **'The seller can accept, decline or counter it.'**
  String get chatOfferIntro;

  /// No description provided for @chatYourOfferLabel.
  ///
  /// In en, this message translates to:
  /// **'Your offer ({currency})'**
  String chatYourOfferLabel(String currency);

  /// No description provided for @chatOffersLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This is your last offer in this chat.} other{{count} offers left in this chat.}}'**
  String chatOffersLeft(int count);

  /// No description provided for @chatSendCounter.
  ///
  /// In en, this message translates to:
  /// **'Send counter offer'**
  String get chatSendCounter;

  /// No description provided for @chatSendOffer.
  ///
  /// In en, this message translates to:
  /// **'Send offer'**
  String get chatSendOffer;

  /// No description provided for @chatPickReason.
  ///
  /// In en, this message translates to:
  /// **'Pick a reason.'**
  String get chatPickReason;

  /// No description provided for @chatTellWrong.
  ///
  /// In en, this message translates to:
  /// **'Tell us what is wrong.'**
  String get chatTellWrong;

  /// No description provided for @chatReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this chat'**
  String get chatReportTitle;

  /// No description provided for @chatReportIntro.
  ///
  /// In en, this message translates to:
  /// **'{name} is not told who reported. Our team reads reported chats.'**
  String chatReportIntro(String name);

  /// No description provided for @chatWhatWrong.
  ///
  /// In en, this message translates to:
  /// **'What is wrong?'**
  String get chatWhatWrong;

  /// No description provided for @chatAnythingElse.
  ///
  /// In en, this message translates to:
  /// **'Anything else (optional)'**
  String get chatAnythingElse;

  /// No description provided for @chatSendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get chatSendReport;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @authCheckMessages.
  ///
  /// In en, this message translates to:
  /// **'Check your messages'**
  String get authCheckMessages;

  /// No description provided for @authResetOnWay.
  ///
  /// In en, this message translates to:
  /// **'If an account matches, a reset link is on its way.'**
  String get authResetOnWay;

  /// No description provided for @authOpenResetLink.
  ///
  /// In en, this message translates to:
  /// **'Open the link to set a new password, then log in here.'**
  String get authOpenResetLink;

  /// No description provided for @authBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to log in'**
  String get authBackToLogin;

  /// No description provided for @authSendAgainIn.
  ///
  /// In en, this message translates to:
  /// **'Send again in {seconds}s'**
  String authSendAgainIn(int seconds);

  /// No description provided for @authSendAgain.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get authSendAgain;

  /// No description provided for @authForgotTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get authForgotTitle;

  /// No description provided for @authForgotBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or mobile and we\'ll send you a reset link.'**
  String get authForgotBody;

  /// No description provided for @authForgotBodyEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a reset link.'**
  String get authForgotBodyEmail;

  /// No description provided for @authIdentifierLabel.
  ///
  /// In en, this message translates to:
  /// **'Email or mobile number'**
  String get authIdentifierLabel;

  /// No description provided for @authIdentifierHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com or {phone}'**
  String authIdentifierHint(String phone);

  /// No description provided for @authSendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get authSendResetLink;

  /// No description provided for @authRestored.
  ///
  /// In en, this message translates to:
  /// **'Welcome back. Your account is active again. The deletion was cancelled.'**
  String get authRestored;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBack;

  /// No description provided for @authLoginPitch.
  ///
  /// In en, this message translates to:
  /// **'Log in to apply for jobs, hire staff, chat with buyers and post free ads.'**
  String get authLoginPitch;

  /// No description provided for @authSignInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get authSignInToContinue;

  /// No description provided for @authForgotLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotLink;

  /// No description provided for @authLoggingIn.
  ///
  /// In en, this message translates to:
  /// **'Logging in'**
  String get authLoggingIn;

  /// No description provided for @authLoginWithOtp.
  ///
  /// In en, this message translates to:
  /// **'Log in with OTP instead'**
  String get authLoginWithOtp;

  /// No description provided for @authNewHere.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get authNewHere;

  /// No description provided for @authCreateFreeAccount.
  ///
  /// In en, this message translates to:
  /// **'Create a free account'**
  String get authCreateFreeAccount;

  /// No description provided for @authCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in with a code'**
  String get authCodeTitle;

  /// No description provided for @authCodeBodyEmail.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a {digits}-digit code to your email. No password needed.'**
  String authCodeBodyEmail(int digits);

  /// No description provided for @authCodeBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a {digits}-digit code to your email or mobile number. No password needed.'**
  String authCodeBody(int digits);

  /// No description provided for @authSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get authSendCode;

  /// No description provided for @authLoginWithPassword.
  ///
  /// In en, this message translates to:
  /// **'Log in with password instead'**
  String get authLoginWithPassword;

  /// No description provided for @authEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get authEnterCode;

  /// No description provided for @authCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a {digits}-digit code to {to}.'**
  String authCodeSentTo(int digits, String to);

  /// No description provided for @authCodeSentToYou.
  ///
  /// In en, this message translates to:
  /// **'We sent you a {digits}-digit code.'**
  String authCodeSentToYou(int digits);

  /// No description provided for @authCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get authCode;

  /// No description provided for @authVerifyLogin.
  ///
  /// In en, this message translates to:
  /// **'Verify and log in'**
  String get authVerifyLogin;

  /// No description provided for @authChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get authChecking;

  /// No description provided for @authResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String authResendIn(int seconds);

  /// No description provided for @authResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get authResendCode;

  /// No description provided for @authUseDifferent.
  ///
  /// In en, this message translates to:
  /// **'Use a different email or number'**
  String get authUseDifferent;

  /// No description provided for @authPhoneVerified.
  ///
  /// In en, this message translates to:
  /// **'Mobile number verified'**
  String get authPhoneVerified;

  /// No description provided for @authEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get authEmailVerified;

  /// No description provided for @authVerifyContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get authVerifyContinue;

  /// No description provided for @authSendNewCode.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get authSendNewCode;

  /// No description provided for @authDoLater.
  ///
  /// In en, this message translates to:
  /// **'Do this later'**
  String get authDoLater;

  /// No description provided for @authSignupPaused.
  ///
  /// In en, this message translates to:
  /// **'Sign-ups are paused'**
  String get authSignupPaused;

  /// No description provided for @authSignupPausedBody.
  ///
  /// In en, this message translates to:
  /// **'New accounts cannot be made right now. Please try again later.'**
  String get authSignupPausedBody;

  /// No description provided for @authSignupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your free account'**
  String get authSignupTitle;

  /// No description provided for @authSignupBody.
  ///
  /// In en, this message translates to:
  /// **'What do you want to do first? You can do the rest with the same account.'**
  String get authSignupBody;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHaveAccount;

  /// No description provided for @authFewDetails.
  ///
  /// In en, this message translates to:
  /// **'A few details'**
  String get authFewDetails;

  /// No description provided for @authSigningUpAs.
  ///
  /// In en, this message translates to:
  /// **'Signing up as {type}.'**
  String authSigningUpAs(String type);

  /// No description provided for @authYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get authYourName;

  /// No description provided for @authMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get authMobileNumber;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authCreatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Creating account'**
  String get authCreatingAccount;

  /// No description provided for @authStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String authStepOf(int step, int total);

  /// No description provided for @onbSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// No description provided for @onbGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to my home'**
  String get onbGoHome;

  /// No description provided for @onbNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onbNext;

  /// No description provided for @onbGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onbGetStarted;

  /// No description provided for @onbJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Jobs near you, today'**
  String get onbJobsTitle;

  /// No description provided for @onbJobsBody.
  ///
  /// In en, this message translates to:
  /// **'Full-time and part-time jobs in your city. Apply in one tap and chat with the employer.'**
  String get onbJobsBody;

  /// No description provided for @onbLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily work, close to home'**
  String get onbLocalTitle;

  /// No description provided for @onbLocalBody.
  ///
  /// In en, this message translates to:
  /// **'Cook, driver, electrician, helper: find local work or a worker in minutes.'**
  String get onbLocalBody;

  /// No description provided for @onbSellTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy and sell nearby'**
  String get onbSellTitle;

  /// No description provided for @onbSellBody.
  ///
  /// In en, this message translates to:
  /// **'Sell what you no longer need and find good deals from people in your area.'**
  String get onbSellBody;

  /// No description provided for @onbSafeTitle.
  ///
  /// In en, this message translates to:
  /// **'Safe, and fun too'**
  String get onbSafeTitle;

  /// No description provided for @onbSafeBody.
  ///
  /// In en, this message translates to:
  /// **'Look for the verified badge, chat inside the app, and play games to earn coins for premium.'**
  String get onbSafeBody;

  /// No description provided for @onbWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where are you?'**
  String get onbWhereTitle;

  /// No description provided for @onbWhereBody.
  ///
  /// In en, this message translates to:
  /// **'We show ads and jobs near you first. You can change this any time.'**
  String get onbWhereBody;

  /// No description provided for @onbSearchCity.
  ///
  /// In en, this message translates to:
  /// **'Search your city'**
  String get onbSearchCity;

  /// No description provided for @onbNoCity.
  ///
  /// In en, this message translates to:
  /// **'No city matches \"{query}\".'**
  String onbNoCity(String query);

  /// No description provided for @accMobileSaved.
  ///
  /// In en, this message translates to:
  /// **'Mobile number saved'**
  String get accMobileSaved;

  /// No description provided for @accEmailSaved.
  ///
  /// In en, this message translates to:
  /// **'Email saved'**
  String get accEmailSaved;

  /// No description provided for @accContactIntro.
  ///
  /// In en, this message translates to:
  /// **'Buyers, employers and workers reach you on your number. You can log in with either.'**
  String get accContactIntro;

  /// No description provided for @accMobileSavedBody.
  ///
  /// In en, this message translates to:
  /// **'It is verified and on your account now.'**
  String get accMobileSavedBody;

  /// No description provided for @accEmailSavedBody.
  ///
  /// In en, this message translates to:
  /// **'It is verified and on your account now. Log in with it next time.'**
  String get accEmailSavedBody;

  /// No description provided for @accMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get accMobileNumber;

  /// No description provided for @accEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get accEmail;

  /// No description provided for @accNotAddedYet.
  ///
  /// In en, this message translates to:
  /// **'Not added yet'**
  String get accNotAddedYet;

  /// No description provided for @accContactVerified.
  ///
  /// In en, this message translates to:
  /// **'{value} · verified'**
  String accContactVerified(String value);

  /// No description provided for @accContactNotVerified.
  ///
  /// In en, this message translates to:
  /// **'{value} · not verified'**
  String accContactNotVerified(String value);

  /// No description provided for @accChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get accChange;

  /// No description provided for @accAddNumber.
  ///
  /// In en, this message translates to:
  /// **'Add number'**
  String get accAddNumber;

  /// No description provided for @accAddEmail.
  ///
  /// In en, this message translates to:
  /// **'Add email'**
  String get accAddEmail;

  /// No description provided for @accNewMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'New mobile number'**
  String get accNewMobileNumber;

  /// No description provided for @accNewEmail.
  ///
  /// In en, this message translates to:
  /// **'New email'**
  String get accNewEmail;

  /// No description provided for @accCodeNoteNumber.
  ///
  /// In en, this message translates to:
  /// **'We send a {n}-digit code to it. Your current number stays until you enter the code.'**
  String accCodeNoteNumber(int n);

  /// No description provided for @accCodeNoteEmail.
  ///
  /// In en, this message translates to:
  /// **'We send a {n}-digit code to it. Your current email stays until you enter the code.'**
  String accCodeNoteEmail(int n);

  /// No description provided for @accSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get accSendCode;

  /// No description provided for @accSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get accSending;

  /// No description provided for @accCheckNewNumber.
  ///
  /// In en, this message translates to:
  /// **'Check your new number'**
  String get accCheckNewNumber;

  /// No description provided for @accCheckNewEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your new email'**
  String get accCheckNewEmail;

  /// No description provided for @accCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a {n}-digit code to {target}.'**
  String accCodeSentTo(int n, String target);

  /// No description provided for @accCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get accCode;

  /// No description provided for @accVerifyAndSave.
  ///
  /// In en, this message translates to:
  /// **'Verify and save'**
  String get accVerifyAndSave;

  /// No description provided for @accChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get accChecking;

  /// No description provided for @accUseDifferentNumber.
  ///
  /// In en, this message translates to:
  /// **'Use a different number'**
  String get accUseDifferentNumber;

  /// No description provided for @accUseDifferentEmail.
  ///
  /// In en, this message translates to:
  /// **'Use a different email'**
  String get accUseDifferentEmail;

  /// No description provided for @accResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String accResendIn(int seconds);

  /// No description provided for @accSendNewCode.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get accSendNewCode;

  /// No description provided for @accDeleteTypeToConfirmErr.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm.'**
  String accDeleteTypeToConfirmErr(String word);

  /// No description provided for @accDeleteTypeToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String accDeleteTypeToConfirm(String word);

  /// No description provided for @accDeleteForGoodQ.
  ///
  /// In en, this message translates to:
  /// **'Delete your account for good?'**
  String get accDeleteForGoodQ;

  /// No description provided for @accDeleteForGood.
  ///
  /// In en, this message translates to:
  /// **'Delete your account for good'**
  String get accDeleteForGood;

  /// No description provided for @accDeleteConfirmText.
  ///
  /// In en, this message translates to:
  /// **'You are logged out on every device. Log in within {days, plural, =1{1 day} other{{days} days}} to cancel. After that it can\'t be undone.'**
  String accDeleteConfirmText(int days);

  /// No description provided for @accDeleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get accDeleteMyAccount;

  /// No description provided for @accDeleteScheduled.
  ///
  /// In en, this message translates to:
  /// **'Your account is scheduled for deletion'**
  String get accDeleteScheduled;

  /// No description provided for @accDeleteScheduledBody.
  ///
  /// In en, this message translates to:
  /// **'You are logged out everywhere and your profile and posts are hidden. Changed your mind? Log in before {when} and it is cancelled.'**
  String accDeleteScheduledBody(String when);

  /// No description provided for @accDeleteUndoWindowEnd.
  ///
  /// In en, this message translates to:
  /// **'the end of the undo window'**
  String get accDeleteUndoWindowEnd;

  /// No description provided for @accGoToHomePage.
  ///
  /// In en, this message translates to:
  /// **'Go to the home page'**
  String get accGoToHomePage;

  /// No description provided for @accDeleteReadWhat.
  ///
  /// In en, this message translates to:
  /// **'Read what is deleted and what is kept'**
  String get accDeleteReadWhat;

  /// No description provided for @accDeleteBullet1.
  ///
  /// In en, this message translates to:
  /// **'Your profile, ads and local job posts are hidden at once, and you are logged out on every device.'**
  String get accDeleteBullet1;

  /// No description provided for @accDeleteBullet2.
  ///
  /// In en, this message translates to:
  /// **'Log in within {days, plural, =1{1 day} other{{days} days}} to cancel. After that it can\'t be undone.'**
  String accDeleteBullet2(int days);

  /// No description provided for @accDeleteBullet3.
  ///
  /// In en, this message translates to:
  /// **'Paid plans are not refunded.'**
  String get accDeleteBullet3;

  /// No description provided for @accYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get accYourPassword;

  /// No description provided for @accPasswordAgainEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type the new password again.'**
  String get accPasswordAgainEmpty;

  /// No description provided for @accPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match.'**
  String get accPasswordMismatch;

  /// No description provided for @accCurrentPasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password.'**
  String get accCurrentPasswordEmpty;

  /// No description provided for @accCurrentPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t your current password.'**
  String get accCurrentPasswordWrong;

  /// No description provided for @accSetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set a password'**
  String get accSetPassword;

  /// No description provided for @accChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accChangePassword;

  /// No description provided for @accPasswordLastChanged.
  ///
  /// In en, this message translates to:
  /// **'Last changed {ago}.'**
  String accPasswordLastChanged(String ago);

  /// No description provided for @accPasswordIntroChange.
  ///
  /// In en, this message translates to:
  /// **'Use a password you don\'t use anywhere else. Other devices are logged out.'**
  String get accPasswordIntroChange;

  /// No description provided for @accPasswordIntroSet.
  ///
  /// In en, this message translates to:
  /// **'Log in with your email or number and this password.'**
  String get accPasswordIntroSet;

  /// No description provided for @accCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get accCurrentPassword;

  /// No description provided for @accNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get accNewPassword;

  /// No description provided for @accPasswordMustDiffer.
  ///
  /// In en, this message translates to:
  /// **'Your new password must be different from the current one.'**
  String get accPasswordMustDiffer;

  /// No description provided for @accTypeItAgain.
  ///
  /// In en, this message translates to:
  /// **'Type it again'**
  String get accTypeItAgain;

  /// No description provided for @accForgotCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your current password?'**
  String get accForgotCurrentPassword;

  /// No description provided for @accUpdatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get accUpdatePassword;

  /// No description provided for @accSetPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Set password'**
  String get accSetPasswordButton;

  /// No description provided for @accStrongPasswordHas.
  ///
  /// In en, this message translates to:
  /// **'A strong password has'**
  String get accStrongPasswordHas;

  /// No description provided for @accRuleMinChars.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters'**
  String accRuleMinChars(int min);

  /// No description provided for @accRuleNumber.
  ///
  /// In en, this message translates to:
  /// **'A number'**
  String get accRuleNumber;

  /// No description provided for @accRuleSymbol.
  ///
  /// In en, this message translates to:
  /// **'A symbol, like ! or -'**
  String get accRuleSymbol;

  /// No description provided for @accPasswordTip.
  ///
  /// In en, this message translates to:
  /// **'Three random words with a number, like mango-river-42, are strong and easy to remember.'**
  String get accPasswordTip;

  /// No description provided for @accPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get accPasswordChanged;

  /// No description provided for @accPasswordChangedBody.
  ///
  /// In en, this message translates to:
  /// **'Use your new password next time you log in.'**
  String get accPasswordChangedBody;

  /// No description provided for @accLoggedOutOthers.
  ///
  /// In en, this message translates to:
  /// **'We logged you out on {count, plural, =1{1 other device} other{{count} other devices}}.'**
  String accLoggedOutOthers(int count);

  /// No description provided for @accSeeWhereLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'See where you are logged in'**
  String get accSeeWhereLoggedIn;

  /// No description provided for @accRuleDone.
  ///
  /// In en, this message translates to:
  /// **'{label}: done'**
  String accRuleDone(String label);

  /// No description provided for @accRuleNotYet.
  ///
  /// In en, this message translates to:
  /// **'{label}: not yet'**
  String accRuleNotYet(String label);

  /// No description provided for @accPrivacyHelpShowPhone.
  ///
  /// In en, this message translates to:
  /// **'Off: buyers reach you by chat only'**
  String get accPrivacyHelpShowPhone;

  /// No description provided for @accPrivacyHelpShowOnline.
  ///
  /// In en, this message translates to:
  /// **'Others see \"Online\" in chat'**
  String get accPrivacyHelpShowOnline;

  /// No description provided for @accPrivacyHelpPersonalisedAds.
  ///
  /// In en, this message translates to:
  /// **'Use my activity to show relevant ads'**
  String get accPrivacyHelpPersonalisedAds;

  /// No description provided for @accPrivacyHelpSearchable.
  ///
  /// In en, this message translates to:
  /// **'Your resume appears in employer search'**
  String get accPrivacyHelpSearchable;

  /// No description provided for @accPrivacyHelpWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Codes and updates on WhatsApp, only after you turn this on'**
  String get accPrivacyHelpWhatsapp;

  /// No description provided for @accSavedAnnounce.
  ///
  /// In en, this message translates to:
  /// **'{what}. Saved.'**
  String accSavedAnnounce(String what);

  /// No description provided for @accNotifIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose what you hear about, and where. Changes save as you go.'**
  String get accNotifIntro;

  /// No description provided for @accTopicByChannel.
  ///
  /// In en, this message translates to:
  /// **'{topic} by {channel}'**
  String accTopicByChannel(String topic, String channel);

  /// No description provided for @accTopicByChannelOn.
  ///
  /// In en, this message translates to:
  /// **'{topic} by {channel} on'**
  String accTopicByChannelOn(String topic, String channel);

  /// No description provided for @accTopicByChannelOff.
  ///
  /// In en, this message translates to:
  /// **'{topic} by {channel} off'**
  String accTopicByChannelOff(String topic, String channel);

  /// No description provided for @accSafetyMessagesAlways.
  ///
  /// In en, this message translates to:
  /// **'Messages about your account\'s safety, like login codes, are always sent.'**
  String get accSafetyMessagesAlways;

  /// No description provided for @accPrivacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Decide what others see. Changes save as you go.'**
  String get accPrivacyIntro;

  /// No description provided for @accOptionOn.
  ///
  /// In en, this message translates to:
  /// **'{option} on'**
  String accOptionOn(String option);

  /// No description provided for @accOptionOff.
  ///
  /// In en, this message translates to:
  /// **'{option} off'**
  String accOptionOff(String option);

  /// No description provided for @accLabelHeadline.
  ///
  /// In en, this message translates to:
  /// **'a headline'**
  String get accLabelHeadline;

  /// No description provided for @accLabelBio.
  ///
  /// In en, this message translates to:
  /// **'a few lines about you'**
  String get accLabelBio;

  /// No description provided for @accPhotosOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open your photos. Try again.'**
  String get accPhotosOpenFailed;

  /// No description provided for @accPhotoType.
  ///
  /// In en, this message translates to:
  /// **'Use a {types} photo.'**
  String accPhotoType(String types);

  /// No description provided for @accPhotoTooBig.
  ///
  /// In en, this message translates to:
  /// **'The photo can be at most {mb} MB.'**
  String accPhotoTooBig(int mb);

  /// No description provided for @accFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file is empty.'**
  String get accFileEmpty;

  /// No description provided for @accPhotoSaved.
  ///
  /// In en, this message translates to:
  /// **'Photo saved'**
  String get accPhotoSaved;

  /// No description provided for @accAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get accAddPhoto;

  /// No description provided for @accChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get accChangePhoto;

  /// No description provided for @accNoMobile.
  ///
  /// In en, this message translates to:
  /// **'No mobile number'**
  String get accNoMobile;

  /// No description provided for @accMobileVerified.
  ///
  /// In en, this message translates to:
  /// **'Mobile verified'**
  String get accMobileVerified;

  /// No description provided for @accMobileNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Mobile not verified'**
  String get accMobileNotVerified;

  /// No description provided for @accEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get accEmailVerified;

  /// No description provided for @accEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Email not verified'**
  String get accEmailNotVerified;

  /// No description provided for @accProfileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get accProfileUpdated;

  /// No description provided for @accPersonalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get accPersonalDetails;

  /// No description provided for @accFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get accFullName;

  /// No description provided for @accCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get accCity;

  /// No description provided for @accTypeYourCity.
  ///
  /// In en, this message translates to:
  /// **'Type your city'**
  String get accTypeYourCity;

  /// No description provided for @accHeadline.
  ///
  /// In en, this message translates to:
  /// **'Headline'**
  String get accHeadline;

  /// No description provided for @accHeadlineHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Driver, 5 years · Sells used phones'**
  String get accHeadlineHint;

  /// No description provided for @accHeadlineHelp.
  ///
  /// In en, this message translates to:
  /// **'What you do, in one line. Shown to people you chat with.'**
  String get accHeadlineHelp;

  /// No description provided for @accAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get accAbout;

  /// No description provided for @accAboutHint.
  ///
  /// In en, this message translates to:
  /// **'A few lines about you'**
  String get accAboutHint;

  /// No description provided for @accUnsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get accUnsavedChanges;

  /// No description provided for @accAllChangesSaved.
  ///
  /// In en, this message translates to:
  /// **'All changes saved'**
  String get accAllChangesSaved;

  /// No description provided for @accSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get accSaveChanges;

  /// No description provided for @accSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get accSaving;

  /// No description provided for @accAddMobileHint.
  ///
  /// In en, this message translates to:
  /// **'Add one so buyers, employers and workers can call you'**
  String get accAddMobileHint;

  /// No description provided for @accAddEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Add one to log in with it and get updates'**
  String get accAddEmailHint;

  /// No description provided for @accDeviceOn.
  ///
  /// In en, this message translates to:
  /// **'{browser} on {system}'**
  String accDeviceOn(String browser, String system);

  /// No description provided for @accLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get accLogOut;

  /// No description provided for @accLoggedOutHere.
  ///
  /// In en, this message translates to:
  /// **'Logged out on this device'**
  String get accLoggedOutHere;

  /// No description provided for @accLogOutThisDeviceQ.
  ///
  /// In en, this message translates to:
  /// **'Log out on this device?'**
  String get accLogOutThisDeviceQ;

  /// No description provided for @accLogOutDeviceQ.
  ///
  /// In en, this message translates to:
  /// **'Log out {device}?'**
  String accLogOutDeviceQ(String device);

  /// No description provided for @accLogOutOneBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone using it will need to log in again.'**
  String get accLogOutOneBody;

  /// No description provided for @accDeviceLoggedOut.
  ///
  /// In en, this message translates to:
  /// **'That device is logged out.'**
  String get accDeviceLoggedOut;

  /// No description provided for @accLogOutOthersQ.
  ///
  /// In en, this message translates to:
  /// **'Log out {count, plural, =1{1 other device} other{{count} other devices}}?'**
  String accLogOutOthersQ(int count);

  /// No description provided for @accLogOutOthersBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone using them will need to log in again. You stay logged in here.'**
  String get accLogOutOthersBody;

  /// No description provided for @accLoggedOutOthersDone.
  ///
  /// In en, this message translates to:
  /// **'Logged out on every other device.'**
  String get accLoggedOutOthersDone;

  /// No description provided for @accLogOutEverywhereQ.
  ///
  /// In en, this message translates to:
  /// **'Log out everywhere?'**
  String get accLogOutEverywhereQ;

  /// No description provided for @accLogOutEverywhereBody.
  ///
  /// In en, this message translates to:
  /// **'Every device, this one too, will need to log in again.'**
  String get accLogOutEverywhereBody;

  /// No description provided for @accLoggedOutEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Logged out everywhere'**
  String get accLoggedOutEverywhere;

  /// No description provided for @accSessionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Don\'t recognise a device? Log it out and change your password.'**
  String get accSessionsIntro;

  /// No description provided for @accLogOutAllOthers.
  ///
  /// In en, this message translates to:
  /// **'Log out all other devices'**
  String get accLogOutAllOthers;

  /// No description provided for @accLogOutEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Log out everywhere'**
  String get accLogOutEverywhere;

  /// No description provided for @accActiveNow.
  ///
  /// In en, this message translates to:
  /// **'active now'**
  String get accActiveNow;

  /// No description provided for @accLastUsed.
  ///
  /// In en, this message translates to:
  /// **'last used {ago}'**
  String accLastUsed(String ago);

  /// No description provided for @accThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get accThisDevice;

  /// No description provided for @accLogOutDevice.
  ///
  /// In en, this message translates to:
  /// **'Log out {device}'**
  String accLogOutDevice(String device);

  /// No description provided for @accCheckinPaid.
  ///
  /// In en, this message translates to:
  /// **'+{coins} coins'**
  String accCheckinPaid(int coins);

  /// No description provided for @accEarningPaused.
  ///
  /// In en, this message translates to:
  /// **'Earning is paused on your account.'**
  String get accEarningPaused;

  /// No description provided for @accCheckinDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Already checked in today.'**
  String get accCheckinDuplicate;

  /// No description provided for @accCheckinNothing.
  ///
  /// In en, this message translates to:
  /// **'Check-in pays nothing right now.'**
  String get accCheckinNothing;

  /// No description provided for @accEarnCheckin.
  ///
  /// In en, this message translates to:
  /// **'Check in every day. Keep a streak for a bonus.'**
  String get accEarnCheckin;

  /// No description provided for @accEarnGamePlay.
  ///
  /// In en, this message translates to:
  /// **'Finish any game while logged in.'**
  String get accEarnGamePlay;

  /// No description provided for @accEarnGameWin.
  ///
  /// In en, this message translates to:
  /// **'Reach a new level in a game, or play the daily game.'**
  String get accEarnGameWin;

  /// No description provided for @accEarnGameBadge.
  ///
  /// In en, this message translates to:
  /// **'Earn a game badge. Each badge pays once.'**
  String get accEarnGameBadge;

  /// No description provided for @accEarnInvite.
  ///
  /// In en, this message translates to:
  /// **'Paid when your friend joins with your link and verifies their number.'**
  String get accEarnInvite;

  /// No description provided for @accPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get accPlay;

  /// No description provided for @accSeeGames.
  ///
  /// In en, this message translates to:
  /// **'See games'**
  String get accSeeGames;

  /// No description provided for @accInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get accInvite;

  /// No description provided for @accTabEarn.
  ///
  /// In en, this message translates to:
  /// **'Earn'**
  String get accTabEarn;

  /// No description provided for @accTabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get accTabHistory;

  /// No description provided for @accTabInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get accTabInvite;

  /// No description provided for @accRulesNote.
  ///
  /// In en, this message translates to:
  /// **'Coins are not money. They can\'t be cashed out or sent to someone else. Each way to earn pays up to its daily limit.'**
  String get accRulesNote;

  /// No description provided for @accRulesNoteExpiry.
  ///
  /// In en, this message translates to:
  /// **'Coins are not money. They can\'t be cashed out or sent to someone else, and they expire {days} days after you earn them, oldest first. Each way to earn pays up to its daily limit.'**
  String accRulesNoteExpiry(int days);

  /// No description provided for @accPausedBody.
  ///
  /// In en, this message translates to:
  /// **'You keep your coins. If you think this is a mistake, contact support.'**
  String get accPausedBody;

  /// No description provided for @accWaysToEarn.
  ///
  /// In en, this message translates to:
  /// **'Ways to earn'**
  String get accWaysToEarn;

  /// No description provided for @accNoWaysToEarn.
  ///
  /// In en, this message translates to:
  /// **'No ways to earn right now'**
  String get accNoWaysToEarn;

  /// No description provided for @accNoWaysToEarnBody.
  ///
  /// In en, this message translates to:
  /// **'Check back soon: new ways to earn coins are on the way.'**
  String get accNoWaysToEarnBody;

  /// No description provided for @accYourCoinsLabel.
  ///
  /// In en, this message translates to:
  /// **'Your coins: {amount}'**
  String accYourCoinsLabel(String amount);

  /// No description provided for @accYourCoins.
  ///
  /// In en, this message translates to:
  /// **'Your coins'**
  String get accYourCoins;

  /// No description provided for @accEarnedTotal.
  ///
  /// In en, this message translates to:
  /// **'{amount} earned in total'**
  String accEarnedTotal(String amount);

  /// No description provided for @accStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day in a row} other{{days} days in a row}}'**
  String accStreakDays(int days);

  /// No description provided for @accStartStreak.
  ///
  /// In en, this message translates to:
  /// **'Start a streak'**
  String get accStartStreak;

  /// No description provided for @accStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Streak: {days} of {length} days'**
  String accStreakLabel(int days, int length);

  /// No description provided for @accCheckinOff.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in is off for now.'**
  String get accCheckinOff;

  /// No description provided for @accCheckedInToday.
  ///
  /// In en, this message translates to:
  /// **'Checked in today'**
  String get accCheckedInToday;

  /// No description provided for @accCheckinButton.
  ///
  /// In en, this message translates to:
  /// **'Check in · +{coins}'**
  String accCheckinButton(int coins);

  /// No description provided for @accStreakBonus.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of a streak pays {coins} coins.'**
  String accStreakBonus(int day, int coins);

  /// No description provided for @accPerBadge.
  ///
  /// In en, this message translates to:
  /// **'Per badge'**
  String get accPerBadge;

  /// No description provided for @accUsedToday.
  ///
  /// In en, this message translates to:
  /// **'{used} of {cap} today'**
  String accUsedToday(int used, int cap);

  /// No description provided for @accDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get accDoneToday;

  /// No description provided for @accNoCoinsYet.
  ///
  /// In en, this message translates to:
  /// **'No coins yet'**
  String get accNoCoinsYet;

  /// No description provided for @accNoCoinsYetBody.
  ///
  /// In en, this message translates to:
  /// **'Check in today, play a game or invite a friend to earn your first coins.'**
  String get accNoCoinsYetBody;

  /// No description provided for @accCoins.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get accCoins;

  /// No description provided for @accByTeam.
  ///
  /// In en, this message translates to:
  /// **'{ago} · by the {site} team'**
  String accByTeam(String ago, String site);

  /// No description provided for @accInviteOffer.
  ///
  /// In en, this message translates to:
  /// **'{coins} coins for each friend who joins with your link and verifies their mobile number within {days} days.'**
  String accInviteOffer(int coins, int days);

  /// No description provided for @accInvitePaused.
  ///
  /// In en, this message translates to:
  /// **'Invite rewards are paused right now. Friends can still join with your link.'**
  String get accInvitePaused;

  /// No description provided for @accYourInvites.
  ///
  /// In en, this message translates to:
  /// **'Your invites'**
  String get accYourInvites;

  /// No description provided for @accNoInvites.
  ///
  /// In en, this message translates to:
  /// **'Nobody yet. Friends who join with your link show up here.'**
  String get accNoInvites;

  /// No description provided for @accInviteJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined {ago}'**
  String accInviteJoined(String ago);

  /// No description provided for @accInviteWaiting.
  ///
  /// In en, this message translates to:
  /// **'waiting for them to verify their number'**
  String get accInviteWaiting;

  /// No description provided for @accInviteShareText.
  ///
  /// In en, this message translates to:
  /// **'I find jobs, homes and good deals near me on {site}. It\'s free. Join with my link: {link}'**
  String accInviteShareText(String site, String link);

  /// No description provided for @accLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get accLinkCopied;

  /// No description provided for @accCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open it. Copy the link instead.'**
  String get accCouldNotOpen;

  /// No description provided for @accInviteCode.
  ///
  /// In en, this message translates to:
  /// **'code {code}'**
  String accInviteCode(String code);

  /// No description provided for @accCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get accCopied;

  /// No description provided for @accCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get accCopy;

  /// No description provided for @accJoinMeOn.
  ///
  /// In en, this message translates to:
  /// **'Join me on {site}'**
  String accJoinMeOn(String site);

  /// No description provided for @jobsApplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get jobsApplyTitle;

  /// No description provided for @jobsOnlyRoleCanApply.
  ///
  /// In en, this message translates to:
  /// **'Only {role} accounts can apply'**
  String jobsOnlyRoleCanApply(String role);

  /// No description provided for @jobsSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'You are signed in as {role}.'**
  String jobsSignedInAs(String role);

  /// No description provided for @jobsResumeType.
  ///
  /// In en, this message translates to:
  /// **'Use a {types} file.'**
  String jobsResumeType(String types);

  /// No description provided for @jobsResumeTooBig.
  ///
  /// In en, this message translates to:
  /// **'The file can be at most {mb} MB.'**
  String jobsResumeTooBig(int mb);

  /// No description provided for @jobsResumeEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file is empty.'**
  String get jobsResumeEmpty;

  /// No description provided for @jobsApplicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent'**
  String get jobsApplicationSent;

  /// No description provided for @jobsAnswerThis.
  ///
  /// In en, this message translates to:
  /// **'Answer this question.'**
  String get jobsAnswerThis;

  /// No description provided for @jobsResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get jobsResume;

  /// No description provided for @jobsUploadingFile.
  ///
  /// In en, this message translates to:
  /// **'Uploading {name}'**
  String jobsUploadingFile(String name);

  /// No description provided for @jobsUploadResume.
  ///
  /// In en, this message translates to:
  /// **'Upload resume (optional)'**
  String get jobsUploadResume;

  /// No description provided for @jobsCoverNoteName.
  ///
  /// In en, this message translates to:
  /// **'a cover note'**
  String get jobsCoverNoteName;

  /// No description provided for @jobsCoverNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover note (optional)'**
  String get jobsCoverNoteLabel;

  /// No description provided for @jobsCoverNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Why are you a good fit?'**
  String get jobsCoverNoteHint;

  /// No description provided for @jobsSendApplication.
  ///
  /// In en, this message translates to:
  /// **'Send application'**
  String get jobsSendApplication;

  /// No description provided for @jobsSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get jobsSending;

  /// No description provided for @jobsYourAnswerName.
  ///
  /// In en, this message translates to:
  /// **'your answer'**
  String get jobsYourAnswerName;

  /// No description provided for @jobsYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get jobsYes;

  /// No description provided for @jobsNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get jobsNo;

  /// No description provided for @jobsVerifiedCompany.
  ///
  /// In en, this message translates to:
  /// **'Verified company'**
  String get jobsVerifiedCompany;

  /// No description provided for @jobsClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get jobsClosed;

  /// No description provided for @jobsAppliedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} applied'**
  String jobsAppliedCount(int count);

  /// No description provided for @jobsLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get jobsLocation;

  /// No description provided for @jobsJobType.
  ///
  /// In en, this message translates to:
  /// **'Job type'**
  String get jobsJobType;

  /// No description provided for @jobsWorkMode.
  ///
  /// In en, this message translates to:
  /// **'Work mode'**
  String get jobsWorkMode;

  /// No description provided for @jobsExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get jobsExperience;

  /// No description provided for @jobsEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get jobsEducation;

  /// No description provided for @jobsOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings'**
  String get jobsOpenings;

  /// No description provided for @jobsHiring.
  ///
  /// In en, this message translates to:
  /// **'Hiring'**
  String get jobsHiring;

  /// No description provided for @jobsNoLongerTaking.
  ///
  /// In en, this message translates to:
  /// **'No longer taking applications'**
  String get jobsNoLongerTaking;

  /// No description provided for @jobsSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get jobsSkills;

  /// No description provided for @jobsAboutJob.
  ///
  /// In en, this message translates to:
  /// **'About the job'**
  String get jobsAboutJob;

  /// No description provided for @jobsRequirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get jobsRequirements;

  /// No description provided for @jobsResponsibilities.
  ///
  /// In en, this message translates to:
  /// **'Responsibilities'**
  String get jobsResponsibilities;

  /// No description provided for @jobsPerks.
  ///
  /// In en, this message translates to:
  /// **'What you get'**
  String get jobsPerks;

  /// No description provided for @jobsDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents to bring'**
  String get jobsDocuments;

  /// No description provided for @jobsDocumentsNote.
  ///
  /// In en, this message translates to:
  /// **'Show them at the interview or on joining. Never send copies or pay money before that.'**
  String get jobsDocumentsNote;

  /// No description provided for @jobsInterviewSteps.
  ///
  /// In en, this message translates to:
  /// **'How the interview goes'**
  String get jobsInterviewSteps;

  /// No description provided for @jobsBenefits.
  ///
  /// In en, this message translates to:
  /// **'Benefits'**
  String get jobsBenefits;

  /// No description provided for @jobsSimilarJobs.
  ///
  /// In en, this message translates to:
  /// **'Similar jobs'**
  String get jobsSimilarJobs;

  /// No description provided for @jobsSaved.
  ///
  /// In en, this message translates to:
  /// **'Job saved'**
  String get jobsSaved;

  /// No description provided for @jobsRemovedFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get jobsRemovedFromSaved;

  /// No description provided for @jobsRemoveFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get jobsRemoveFromSaved;

  /// No description provided for @jobsSaveJob.
  ///
  /// In en, this message translates to:
  /// **'Save job'**
  String get jobsSaveJob;

  /// No description provided for @jobsApplyNow.
  ///
  /// In en, this message translates to:
  /// **'Apply now'**
  String get jobsApplyNow;

  /// No description provided for @jobsApplicationsClosed.
  ///
  /// In en, this message translates to:
  /// **'Applications closed'**
  String get jobsApplicationsClosed;

  /// No description provided for @jobsFindNext.
  ///
  /// In en, this message translates to:
  /// **'Find your next job'**
  String get jobsFindNext;

  /// No description provided for @jobsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Job title, skill or company'**
  String get jobsSearchHint;

  /// No description provided for @jobsClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get jobsClearSearch;

  /// No description provided for @jobsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 job} other{{count} jobs}}'**
  String jobsCount(int count);

  /// No description provided for @jobsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No jobs match'**
  String get jobsNoMatch;

  /// No description provided for @jobsNoMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Try fewer filters or another search.'**
  String get jobsNoMatchBody;

  /// No description provided for @jobsAppsForSeekers.
  ///
  /// In en, this message translates to:
  /// **'Applications are for job seekers'**
  String get jobsAppsForSeekers;

  /// No description provided for @jobsAppsForSeekersBody.
  ///
  /// In en, this message translates to:
  /// **'You are signed in with a business account. Log in with a job seeker account to see your applications.'**
  String get jobsAppsForSeekersBody;

  /// No description provided for @jobsTrackEvery.
  ///
  /// In en, this message translates to:
  /// **'Track every job you applied to'**
  String get jobsTrackEvery;

  /// No description provided for @jobsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get jobsAll;

  /// No description provided for @jobsNothingInList.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this list'**
  String get jobsNothingInList;

  /// No description provided for @jobsTryAnotherStage.
  ///
  /// In en, this message translates to:
  /// **'Try another stage.'**
  String get jobsTryAnotherStage;

  /// No description provided for @jobsNoApplications.
  ///
  /// In en, this message translates to:
  /// **'No applications yet'**
  String get jobsNoApplications;

  /// No description provided for @jobsNoApplicationsBody.
  ///
  /// In en, this message translates to:
  /// **'Apply to a job and follow every step here: viewed, shortlisted, interview, hired.'**
  String get jobsNoApplicationsBody;

  /// No description provided for @jobsFindJobs.
  ///
  /// In en, this message translates to:
  /// **'Find jobs'**
  String get jobsFindJobs;

  /// No description provided for @jobsMyApplications.
  ///
  /// In en, this message translates to:
  /// **'My applications'**
  String get jobsMyApplications;

  /// No description provided for @jobsWithdrawQ.
  ///
  /// In en, this message translates to:
  /// **'Withdraw your application?'**
  String get jobsWithdrawQ;

  /// No description provided for @jobsWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'You won\'t be considered for {title}. This cannot be undone.'**
  String jobsWithdrawBody(String title);

  /// No description provided for @jobsKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get jobsKeepIt;

  /// No description provided for @jobsWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get jobsWithdraw;

  /// No description provided for @jobsWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Application withdrawn'**
  String get jobsWithdrawn;

  /// No description provided for @jobsRejectedNote.
  ///
  /// In en, this message translates to:
  /// **'Not selected this time. The employer moved ahead with other candidates.'**
  String get jobsRejectedNote;

  /// No description provided for @jobsWithdrewNote.
  ///
  /// In en, this message translates to:
  /// **'You withdrew this application.'**
  String get jobsWithdrewNote;

  /// No description provided for @jobsAppliedAgo.
  ///
  /// In en, this message translates to:
  /// **'Applied {ago}'**
  String jobsAppliedAgo(String ago);

  /// No description provided for @jobsUpdatedAgo.
  ///
  /// In en, this message translates to:
  /// **'updated {ago}'**
  String jobsUpdatedAgo(String ago);

  /// No description provided for @jobsStageLabel.
  ///
  /// In en, this message translates to:
  /// **'Stage: {stage}'**
  String jobsStageLabel(String stage);

  /// No description provided for @companyCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get companyCity;

  /// No description provided for @companyTypeCity.
  ///
  /// In en, this message translates to:
  /// **'Type a city'**
  String get companyTypeCity;

  /// No description provided for @companyClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear {label}'**
  String companyClearFilter(String label);

  /// No description provided for @companyIntro.
  ///
  /// In en, this message translates to:
  /// **'Profiles and open jobs. Apply directly, free.'**
  String get companyIntro;

  /// No description provided for @companyNameHint.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get companyNameHint;

  /// No description provided for @companyIndustry.
  ///
  /// In en, this message translates to:
  /// **'Industry'**
  String get companyIndustry;

  /// No description provided for @companiesFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 company found} other{{count} companies found}}'**
  String companiesFound(int count);

  /// No description provided for @companiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Companies hiring now'**
  String get companiesTitle;

  /// No description provided for @companiesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No companies match'**
  String get companiesNoMatch;

  /// No description provided for @companiesNoneYet.
  ///
  /// In en, this message translates to:
  /// **'No companies yet'**
  String get companiesNoneYet;

  /// No description provided for @companiesNoMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Try a shorter name or fewer filters.'**
  String get companiesNoMatchBody;

  /// No description provided for @companiesNoneYetBody.
  ///
  /// In en, this message translates to:
  /// **'Companies show here as they join.'**
  String get companiesNoneYetBody;

  /// No description provided for @companiesClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all filters'**
  String get companiesClearAll;

  /// No description provided for @companyOpenJobs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 open job} other{{count} open jobs}}'**
  String companyOpenJobs(int count);

  /// No description provided for @companyTitle.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get companyTitle;

  /// No description provided for @companyCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open {url}'**
  String companyCouldNotOpen(String url);

  /// No description provided for @companySize.
  ///
  /// In en, this message translates to:
  /// **'Company size'**
  String get companySize;

  /// No description provided for @companyFounded.
  ///
  /// In en, this message translates to:
  /// **'Founded'**
  String get companyFounded;

  /// No description provided for @companyHeadquarters.
  ///
  /// In en, this message translates to:
  /// **'Headquarters'**
  String get companyHeadquarters;

  /// No description provided for @companyType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get companyType;

  /// No description provided for @companyWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get companyWebsite;

  /// No description provided for @companyJobsSummary.
  ///
  /// In en, this message translates to:
  /// **'{open} · {posted}'**
  String companyJobsSummary(String open, String posted);

  /// No description provided for @companyJobsPosted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 job posted} other{{count} jobs posted}}'**
  String companyJobsPosted(int count);

  /// No description provided for @companyAbout.
  ///
  /// In en, this message translates to:
  /// **'About {name}'**
  String companyAbout(String name);

  /// No description provided for @companyNoDescription.
  ///
  /// In en, this message translates to:
  /// **'{name} has not added a description yet.'**
  String companyNoDescription(String name);

  /// No description provided for @companyMission.
  ///
  /// In en, this message translates to:
  /// **'Mission'**
  String get companyMission;

  /// No description provided for @companyBenefits.
  ///
  /// In en, this message translates to:
  /// **'Benefits'**
  String get companyBenefits;

  /// No description provided for @companyJobsAt.
  ///
  /// In en, this message translates to:
  /// **'Jobs at {name}'**
  String companyJobsAt(String name);

  /// No description provided for @companyNoOpenJobs.
  ///
  /// In en, this message translates to:
  /// **'No open jobs right now'**
  String get companyNoOpenJobs;

  /// No description provided for @companyNoOpenJobsBody.
  ///
  /// In en, this message translates to:
  /// **'New jobs from {name} show here and on the jobs page.'**
  String companyNoOpenJobsBody(String name);

  /// No description provided for @companyBrowseAllJobs.
  ///
  /// In en, this message translates to:
  /// **'Browse all jobs'**
  String get companyBrowseAllJobs;

  /// No description provided for @blogMinRead.
  ///
  /// In en, this message translates to:
  /// **'{n} min read'**
  String blogMinRead(int n);

  /// No description provided for @blogAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get blogAll;

  /// No description provided for @blogIntro.
  ///
  /// In en, this message translates to:
  /// **'Tips for your job search, money and everyday work.'**
  String get blogIntro;

  /// No description provided for @blogSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search the blog'**
  String get blogSearchHint;

  /// No description provided for @blogPostCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 post} other{{count} posts}}'**
  String blogPostCount(int count);

  /// No description provided for @blogTitle.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blogTitle;

  /// No description provided for @blogEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No posts here yet'**
  String get blogEmptyTitle;

  /// No description provided for @blogEmptySearch.
  ///
  /// In en, this message translates to:
  /// **'Nothing for \"{q}\". Try a shorter word, or browse a category.'**
  String blogEmptySearch(String q);

  /// No description provided for @blogEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Browse a category, or see every post.'**
  String get blogEmptyBody;

  /// No description provided for @blogReads.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 read} other{{count} reads}}'**
  String blogReads(int count);

  /// No description provided for @blogFaq.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get blogFaq;

  /// No description provided for @blogWrittenBy.
  ///
  /// In en, this message translates to:
  /// **'Written by'**
  String get blogWrittenBy;

  /// No description provided for @blogReadNext.
  ///
  /// In en, this message translates to:
  /// **'Read next'**
  String get blogReadNext;

  /// No description provided for @gamesIntro.
  ///
  /// In en, this message translates to:
  /// **'Free brain, word, memory and trivia games. Levels get harder as you climb.'**
  String get gamesIntro;

  /// No description provided for @gamesAll.
  ///
  /// In en, this message translates to:
  /// **'All games'**
  String get gamesAll;

  /// No description provided for @gamesTitle.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get gamesTitle;

  /// No description provided for @gamesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No games here yet'**
  String get gamesEmptyTitle;

  /// No description provided for @gamesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another category.'**
  String get gamesEmptyBody;

  /// No description provided for @gamesCoins.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get gamesCoins;

  /// No description provided for @gamesDayStreak.
  ///
  /// In en, this message translates to:
  /// **'Day streak'**
  String get gamesDayStreak;

  /// No description provided for @gamesPlayToday.
  ///
  /// In en, this message translates to:
  /// **'Play today to keep it'**
  String get gamesPlayToday;

  /// No description provided for @gamesBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get gamesBestStreak;

  /// No description provided for @gamesPlays.
  ///
  /// In en, this message translates to:
  /// **'Plays'**
  String get gamesPlays;

  /// No description provided for @gamesGuestPitch.
  ///
  /// In en, this message translates to:
  /// **'Log in to keep a streak, earn coins and join the leaderboards.'**
  String get gamesGuestPitch;

  /// No description provided for @gamesDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge · {date}'**
  String gamesDaily(String date);

  /// No description provided for @gamesPlayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} plays'**
  String gamesPlayCount(String count);

  /// No description provided for @gamesBest.
  ///
  /// In en, this message translates to:
  /// **'Best {score}'**
  String gamesBest(String score);

  /// No description provided for @gamesGame.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get gamesGame;

  /// No description provided for @gamesSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all games'**
  String get gamesSeeAll;

  /// No description provided for @gamesYourBest.
  ///
  /// In en, this message translates to:
  /// **'Your best {score}'**
  String gamesYourBest(String score);

  /// No description provided for @gamesNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This game is not available'**
  String get gamesNotAvailable;

  /// No description provided for @gamesTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another game for now.'**
  String get gamesTryAnother;

  /// No description provided for @gamesPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get gamesPlay;

  /// No description provided for @gamesOpensInTab.
  ///
  /// In en, this message translates to:
  /// **'Opens in a browser tab inside the app.'**
  String get gamesOpensInTab;

  /// No description provided for @toolsCouldNotOpenPage.
  ///
  /// In en, this message translates to:
  /// **'Could not open this page. Try again.'**
  String get toolsCouldNotOpenPage;

  /// No description provided for @toolsTool.
  ///
  /// In en, this message translates to:
  /// **'Tool'**
  String get toolsTool;

  /// No description provided for @toolsSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all tools'**
  String get toolsSeeAll;

  /// No description provided for @toolsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This tool is not available'**
  String get toolsNotAvailable;

  /// No description provided for @toolsNotAvailableBody.
  ///
  /// In en, this message translates to:
  /// **'It is being updated. Try another tool for now.'**
  String get toolsNotAvailableBody;

  /// No description provided for @toolsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open tool'**
  String get toolsOpen;

  /// No description provided for @toolsAllChip.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get toolsAllChip;

  /// No description provided for @toolsIntro.
  ///
  /// In en, this message translates to:
  /// **'Calculators, converters, text, image and developer tools. No sign-up.'**
  String get toolsIntro;

  /// No description provided for @toolsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tools, e.g. EMI or GST'**
  String get toolsSearchHint;

  /// No description provided for @toolsMostUsed.
  ///
  /// In en, this message translates to:
  /// **'Most used'**
  String get toolsMostUsed;

  /// No description provided for @toolsResultsFor.
  ///
  /// In en, this message translates to:
  /// **'Results for “{term}”'**
  String toolsResultsFor(String term);

  /// No description provided for @toolsResultsForCount.
  ///
  /// In en, this message translates to:
  /// **'Results for “{term}” · {count}'**
  String toolsResultsForCount(String term, int count);

  /// No description provided for @toolsAll.
  ///
  /// In en, this message translates to:
  /// **'All tools'**
  String get toolsAll;

  /// No description provided for @toolsAllCount.
  ///
  /// In en, this message translates to:
  /// **'All tools · {count}'**
  String toolsAllCount(int count);

  /// No description provided for @toolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Free tools'**
  String get toolsTitle;

  /// No description provided for @toolsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No tools here'**
  String get toolsEmptyTitle;

  /// No description provided for @toolsEmptySearch.
  ///
  /// In en, this message translates to:
  /// **'No tool for \"{term}\" yet. Try another word, or browse a category.'**
  String toolsEmptySearch(String term);

  /// No description provided for @toolsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Browse a category instead.'**
  String get toolsEmptyBody;

  /// No description provided for @toolsUseCount.
  ///
  /// In en, this message translates to:
  /// **'{count} uses'**
  String toolsUseCount(String count);

  /// No description provided for @infoCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open {url}'**
  String infoCouldNotOpen(String url);

  /// No description provided for @infoOfficialSource.
  ///
  /// In en, this message translates to:
  /// **'Official source'**
  String get infoOfficialSource;

  /// No description provided for @infoGovNotice.
  ///
  /// In en, this message translates to:
  /// **'{site} is a private platform and does not represent any government entity. This information is for general guidance; check the official source for the latest rules.'**
  String infoGovNotice(String site);

  /// No description provided for @infoOfficialSourceLink.
  ///
  /// In en, this message translates to:
  /// **'Official source: {name} ({host})'**
  String infoOfficialSourceLink(String name, String host);

  /// No description provided for @infoDisclaimerAllSources.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer and all official sources'**
  String get infoDisclaimerAllSources;

  /// No description provided for @homeSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get homeSearch;

  /// No description provided for @homeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// No description provided for @homeNotificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Notifications, {count} unread'**
  String homeNotificationsUnread(int count);

  /// No description provided for @homeGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Jobs, homes and deals near you'**
  String get homeGuestTitle;

  /// No description provided for @homeGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String homeGoodMorning(String name);

  /// No description provided for @homeGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String homeGoodAfternoon(String name);

  /// No description provided for @homeGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String homeGoodEvening(String name);

  /// No description provided for @homeWhatsNew.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what\'s new today.'**
  String get homeWhatsNew;

  /// No description provided for @homeWhatsNewIn.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what\'s new for you in {city} today.'**
  String homeWhatsNewIn(String city);

  /// No description provided for @homeLatestJobs.
  ///
  /// In en, this message translates to:
  /// **'Latest jobs'**
  String get homeLatestJobs;

  /// No description provided for @homeJobsIn.
  ///
  /// In en, this message translates to:
  /// **'Jobs in {city}'**
  String homeJobsIn(String city);

  /// No description provided for @homeAllJobs.
  ///
  /// In en, this message translates to:
  /// **'All jobs'**
  String get homeAllJobs;

  /// No description provided for @homeFreshAds.
  ///
  /// In en, this message translates to:
  /// **'Fresh ads'**
  String get homeFreshAds;

  /// No description provided for @homeFreshAdsNear.
  ///
  /// In en, this message translates to:
  /// **'Fresh ads near you'**
  String get homeFreshAdsNear;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homePickCity.
  ///
  /// In en, this message translates to:
  /// **'Pick city'**
  String get homePickCity;

  /// No description provided for @homeOneAccount.
  ///
  /// In en, this message translates to:
  /// **'One free account'**
  String get homeOneAccount;

  /// No description provided for @homeOneAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Apply for jobs, save ads and chat with sellers.'**
  String get homeOneAccountBody;

  /// No description provided for @homeNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get homeNothingYet;

  /// No description provided for @homeHeroLine1.
  ///
  /// In en, this message translates to:
  /// **'Kaam bhi.'**
  String get homeHeroLine1;

  /// No description provided for @homeHeroLine2.
  ///
  /// In en, this message translates to:
  /// **'Saamaan bhi.'**
  String get homeHeroLine2;

  /// No description provided for @homeHeroLine3.
  ///
  /// In en, this message translates to:
  /// **'Sab paas mein.'**
  String get homeHeroLine3;

  /// No description provided for @homeHeroSub.
  ///
  /// In en, this message translates to:
  /// **'Jobs, daily work and great deals near you.'**
  String get homeHeroSub;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search homes, jobs, cars, phones…'**
  String get homeSearchHint;

  /// No description provided for @homeExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore by category'**
  String get homeExplore;

  /// No description provided for @homeLocalWork.
  ///
  /// In en, this message translates to:
  /// **'Aaj ka kaam: daily work'**
  String get homeLocalWork;

  /// No description provided for @homeAllLocalWork.
  ///
  /// In en, this message translates to:
  /// **'All local work'**
  String get homeAllLocalWork;

  /// No description provided for @homeTrustTitle.
  ///
  /// In en, this message translates to:
  /// **'India’s trusted local marketplace'**
  String get homeTrustTitle;

  /// No description provided for @homeTrust1Title.
  ///
  /// In en, this message translates to:
  /// **'Verified people'**
  String get homeTrust1Title;

  /// No description provided for @homeTrust1.
  ///
  /// In en, this message translates to:
  /// **'Checked phone numbers and companies are marked on every post.'**
  String get homeTrust1;

  /// No description provided for @homeTrust2Title.
  ///
  /// In en, this message translates to:
  /// **'Chat without sharing your number'**
  String get homeTrust2Title;

  /// No description provided for @homeTrust2.
  ///
  /// In en, this message translates to:
  /// **'Talk inside QuikJob first; share your number only when you want.'**
  String get homeTrust2;

  /// No description provided for @homeTrust3Title.
  ///
  /// In en, this message translates to:
  /// **'Always free to post'**
  String get homeTrust3Title;

  /// No description provided for @homeTrust3.
  ///
  /// In en, this message translates to:
  /// **'Jobs, daily work and ads, posted in a minute at no cost.'**
  String get homeTrust3;

  /// No description provided for @tfTitle.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification'**
  String get tfTitle;

  /// No description provided for @tfAppBody.
  ///
  /// In en, this message translates to:
  /// **'Open your authenticator app and enter the 6-digit code it shows for this account.'**
  String get tfAppBody;

  /// No description provided for @tfBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Enter one of the backup codes you saved when you turned this on. Each code works once.'**
  String get tfBackupBody;

  /// No description provided for @tfAppLabel.
  ///
  /// In en, this message translates to:
  /// **'Code from the app'**
  String get tfAppLabel;

  /// No description provided for @tfBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Backup code'**
  String get tfBackupLabel;

  /// No description provided for @tfUseBackup.
  ///
  /// In en, this message translates to:
  /// **'Lost your phone? Use a backup code'**
  String get tfUseBackup;

  /// No description provided for @tfUseApp.
  ///
  /// In en, this message translates to:
  /// **'Use the authenticator app instead'**
  String get tfUseApp;

  /// No description provided for @tfExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get tfExpiredTitle;

  /// No description provided for @tfExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'This sign-in took too long or had too many wrong codes. Enter your details again to get a new chance.'**
  String get tfExpiredBody;

  /// No description provided for @tfBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to log in'**
  String get tfBackToLogin;

  /// No description provided for @valSecondFactor.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your authenticator app, or a backup code.'**
  String get valSecondFactor;

  /// No description provided for @valTotp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from the app.'**
  String get valTotp;

  /// No description provided for @tfPitch.
  ///
  /// In en, this message translates to:
  /// **'A code from your phone at every login, so your password alone is not enough to get in.'**
  String get tfPitch;

  /// No description provided for @tfOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification is on'**
  String get tfOnTitle;

  /// No description provided for @tfOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification is off'**
  String get tfOffTitle;

  /// No description provided for @tfOffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn it on with a free authenticator app. Even if someone learns your password, they can\'t log in without your phone.'**
  String get tfOffBody;

  /// No description provided for @tfUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification is not available right now. Please check again later.'**
  String get tfUnavailable;

  /// No description provided for @tfTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get tfTurnOn;

  /// No description provided for @tfTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get tfTurnOff;

  /// No description provided for @tfTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification is off.'**
  String get tfTurnedOff;

  /// No description provided for @tfAppRow.
  ///
  /// In en, this message translates to:
  /// **'Authenticator app'**
  String get tfAppRow;

  /// No description provided for @tfOnSince.
  ///
  /// In en, this message translates to:
  /// **'Turned on {when}. Every login asks for its code.'**
  String tfOnSince(String when);

  /// No description provided for @tfBackupRow.
  ///
  /// In en, this message translates to:
  /// **'Backup codes'**
  String get tfBackupRow;

  /// No description provided for @tfCodesLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} unused codes left.'**
  String tfCodesLeft(int n);

  /// No description provided for @tfNoneLeft.
  ///
  /// In en, this message translates to:
  /// **'None left. Get new ones now.'**
  String get tfNoneLeft;

  /// No description provided for @tfNewCodes.
  ///
  /// In en, this message translates to:
  /// **'New backup codes'**
  String get tfNewCodes;

  /// No description provided for @tfOffWarning.
  ///
  /// In en, this message translates to:
  /// **'Your account will be protected by your password or login code only.'**
  String get tfOffWarning;

  /// No description provided for @tfSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your authenticator app'**
  String get tfSetupTitle;

  /// No description provided for @tfStep1.
  ///
  /// In en, this message translates to:
  /// **'Install an authenticator app'**
  String get tfStep1;

  /// No description provided for @tfStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Google Authenticator, Microsoft Authenticator or Authy, free on Play Store and App Store.'**
  String get tfStep1Body;

  /// No description provided for @tfStep2.
  ///
  /// In en, this message translates to:
  /// **'Add {site} to the app'**
  String tfStep2(String site);

  /// No description provided for @tfStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Tap the button to open the app. If it doesn\'t open, copy the key and add it in the app by hand.'**
  String get tfStep2Body;

  /// No description provided for @tfOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open in authenticator app'**
  String get tfOpenApp;

  /// No description provided for @tfNoApp.
  ///
  /// In en, this message translates to:
  /// **'No authenticator app found. Install one from Play Store, then try again.'**
  String get tfNoApp;

  /// No description provided for @tfKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get tfKeyLabel;

  /// No description provided for @tfCopyKey.
  ///
  /// In en, this message translates to:
  /// **'Copy key'**
  String get tfCopyKey;

  /// No description provided for @tfKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Key copied'**
  String get tfKeyCopied;

  /// No description provided for @tfStep3.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code the app shows'**
  String get tfStep3;

  /// No description provided for @tfSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your backup codes'**
  String get tfSaveTitle;

  /// No description provided for @tfSaveBody.
  ///
  /// In en, this message translates to:
  /// **'If you lose your phone, each of these codes lets you log in once. Keep them somewhere safe, like a password manager or a printed copy. We will not show them again.'**
  String get tfSaveBody;

  /// No description provided for @tfCopyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy all'**
  String get tfCopyAll;

  /// No description provided for @tfCodesCopied.
  ///
  /// In en, this message translates to:
  /// **'Backup codes copied'**
  String get tfCodesCopied;

  /// No description provided for @tfSaved.
  ///
  /// In en, this message translates to:
  /// **'I saved them'**
  String get tfSaved;

  /// No description provided for @tfConfirmOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off two-step verification'**
  String get tfConfirmOffTitle;

  /// No description provided for @tfConfirmOffBody.
  ///
  /// In en, this message translates to:
  /// **'To make sure it is you, enter a code from your authenticator app or a backup code.'**
  String get tfConfirmOffBody;

  /// No description provided for @tfConfirmNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Get new backup codes'**
  String get tfConfirmNewTitle;

  /// No description provided for @tfConfirmNewBody.
  ///
  /// In en, this message translates to:
  /// **'Your old backup codes will stop working. Enter a code from your authenticator app or one of your backup codes.'**
  String get tfConfirmNewBody;

  /// No description provided for @tfConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'App code or backup code'**
  String get tfConfirmLabel;

  /// No description provided for @pnTitle.
  ///
  /// In en, this message translates to:
  /// **'Your profile is {percent}% done'**
  String pnTitle(int percent);

  /// No description provided for @pnNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {step}'**
  String pnNext(String step);

  /// No description provided for @pnNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get pnNotNow;

  /// No description provided for @pnFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish your profile'**
  String get pnFinish;

  /// No description provided for @pnPhone.
  ///
  /// In en, this message translates to:
  /// **'Verify your mobile number'**
  String get pnPhone;

  /// No description provided for @pnPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Buyers and employers trust a verified number.'**
  String get pnPhoneHint;

  /// No description provided for @pnPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a profile photo'**
  String get pnPhoto;

  /// No description provided for @pnPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'A face makes chats feel safer.'**
  String get pnPhotoHint;

  /// No description provided for @pnCity.
  ///
  /// In en, this message translates to:
  /// **'Choose your city'**
  String get pnCity;

  /// No description provided for @pnCityHint.
  ///
  /// In en, this message translates to:
  /// **'We show jobs and ads near you first.'**
  String get pnCityHint;

  /// No description provided for @pnHeadline.
  ///
  /// In en, this message translates to:
  /// **'Add a headline'**
  String get pnHeadline;

  /// No description provided for @pnHeadlineHint.
  ///
  /// In en, this message translates to:
  /// **'One line, like \"Driver, 5 years\".'**
  String get pnHeadlineHint;

  /// No description provided for @pnAbout.
  ///
  /// In en, this message translates to:
  /// **'Write a few lines about you'**
  String get pnAbout;

  /// No description provided for @pnAboutHint.
  ///
  /// In en, this message translates to:
  /// **'Your work, skills or what you sell.'**
  String get pnAboutHint;

  /// No description provided for @pnEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get pnEmail;

  /// No description provided for @pnEmailHint.
  ///
  /// In en, this message translates to:
  /// **'For updates and to get back into your account.'**
  String get pnEmailHint;

  /// No description provided for @pnPassword.
  ///
  /// In en, this message translates to:
  /// **'Set a password'**
  String get pnPassword;

  /// No description provided for @pnPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Log in without waiting for a code.'**
  String get pnPasswordHint;

  /// No description provided for @accTabShop.
  ///
  /// In en, this message translates to:
  /// **'Spend'**
  String get accTabShop;

  /// No description provided for @shopTitle.
  ///
  /// In en, this message translates to:
  /// **'Spend your coins'**
  String get shopTitle;

  /// No description provided for @shopIntro.
  ///
  /// In en, this message translates to:
  /// **'Coins unlock extras in the app for a few days. They have no money value.'**
  String get shopIntro;

  /// No description provided for @shopBalance.
  ///
  /// In en, this message translates to:
  /// **'You have {coins} coins'**
  String shopBalance(String coins);

  /// No description provided for @shopDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String shopDays(int days);

  /// No description provided for @shopPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} coins'**
  String shopPrice(String price);

  /// No description provided for @shopUse.
  ///
  /// In en, this message translates to:
  /// **'Use {price} coins'**
  String shopUse(String price);

  /// No description provided for @shopShort.
  ///
  /// In en, this message translates to:
  /// **'{coins, plural, =1{1 more coin} other{{coins} more coins}}'**
  String shopShort(int coins);

  /// No description provided for @shopEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing in the shop right now'**
  String get shopEmpty;

  /// No description provided for @shopEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Check back soon.'**
  String get shopEmptyBody;

  /// No description provided for @shopOnNow.
  ///
  /// In en, this message translates to:
  /// **'On now'**
  String get shopOnNow;

  /// No description provided for @shopAdFreeUntil.
  ///
  /// In en, this message translates to:
  /// **'No ads until {date}'**
  String shopAdFreeUntil(String date);

  /// No description provided for @shopBoostedUntil.
  ///
  /// In en, this message translates to:
  /// **'Boosted: {title} until {date}'**
  String shopBoostedUntil(String title, String date);

  /// No description provided for @shopConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Spend {price} coins?'**
  String shopConfirmTitle(String price);

  /// No description provided for @shopConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{name} for {days}.'**
  String shopConfirmBody(String name, String days);

  /// No description provided for @shopConfirmAd.
  ///
  /// In en, this message translates to:
  /// **'Ad: {title}'**
  String shopConfirmAd(String title);

  /// No description provided for @shopConfirmNote.
  ///
  /// In en, this message translates to:
  /// **'Spent coins don\'t come back.'**
  String get shopConfirmNote;

  /// No description provided for @shopSpend.
  ///
  /// In en, this message translates to:
  /// **'Spend coins'**
  String get shopSpend;

  /// No description provided for @shopDoneBoost.
  ///
  /// In en, this message translates to:
  /// **'Your ad is boosted until {date}.'**
  String shopDoneBoost(String date);

  /// No description provided for @shopDoneAdFree.
  ///
  /// In en, this message translates to:
  /// **'No ads until {date}.'**
  String shopDoneAdFree(String date);

  /// No description provided for @shopPickAd.
  ///
  /// In en, this message translates to:
  /// **'Pick the ad to boost'**
  String get shopPickAd;

  /// No description provided for @shopNoLiveAds.
  ///
  /// In en, this message translates to:
  /// **'No live ads'**
  String get shopNoLiveAds;

  /// No description provided for @shopNoLiveAdsBody.
  ///
  /// In en, this message translates to:
  /// **'Only a live ad can be boosted. Post one first.'**
  String get shopNoLiveAdsBody;

  /// No description provided for @shopBoosting.
  ///
  /// In en, this message translates to:
  /// **'Boosting: {title}'**
  String shopBoosting(String title);

  /// No description provided for @shopPickAnother.
  ///
  /// In en, this message translates to:
  /// **'Pick another'**
  String get shopPickAnother;

  /// No description provided for @adsBoost.
  ///
  /// In en, this message translates to:
  /// **'Boost'**
  String get adsBoost;

  /// No description provided for @adsBoostedUntil.
  ///
  /// In en, this message translates to:
  /// **'Boosted until {date}'**
  String adsBoostedUntil(String date);

  /// No description provided for @adsFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get adsFeatured;

  /// No description provided for @accSpentAgo.
  ///
  /// In en, this message translates to:
  /// **'Spent in the shop · {ago}'**
  String accSpentAgo(String ago);

  /// No description provided for @alertsJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job alerts'**
  String get alertsJobTitle;

  /// No description provided for @alertsAdTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get alertsAdTitle;

  /// No description provided for @alertsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create alert'**
  String get alertsCreate;

  /// No description provided for @alertsSaveSearch.
  ///
  /// In en, this message translates to:
  /// **'Save search'**
  String get alertsSaveSearch;

  /// No description provided for @alertsCreateJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Create job alert'**
  String get alertsCreateJobTitle;

  /// No description provided for @alertsSaveSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Save this search'**
  String get alertsSaveSearchTitle;

  /// No description provided for @alertsJobHint.
  ///
  /// In en, this message translates to:
  /// **'We tell you when new jobs match these filters.'**
  String get alertsJobHint;

  /// No description provided for @alertsAdHint.
  ///
  /// In en, this message translates to:
  /// **'We tell you when new ads match this search.'**
  String get alertsAdHint;

  /// No description provided for @alertsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get alertsNameLabel;

  /// No description provided for @alertsNameField.
  ///
  /// In en, this message translates to:
  /// **'a name'**
  String get alertsNameField;

  /// No description provided for @alertsHowOftenLabel.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get alertsHowOftenLabel;

  /// No description provided for @alertsJobCreated.
  ///
  /// In en, this message translates to:
  /// **'Job alert created'**
  String get alertsJobCreated;

  /// No description provided for @alertsSearchSaved.
  ///
  /// In en, this message translates to:
  /// **'Search saved'**
  String get alertsSearchSaved;

  /// No description provided for @alertsAllJobs.
  ///
  /// In en, this message translates to:
  /// **'All jobs'**
  String get alertsAllJobs;

  /// No description provided for @alertsAllAds.
  ///
  /// In en, this message translates to:
  /// **'All ads'**
  String get alertsAllAds;

  /// No description provided for @alertsForSeekers.
  ///
  /// In en, this message translates to:
  /// **'Job alerts are for job seekers'**
  String get alertsForSeekers;

  /// No description provided for @alertsForSeekersBody.
  ///
  /// In en, this message translates to:
  /// **'You are signed in with a business account. Log in with a job seeker account to get job alerts.'**
  String get alertsForSeekersBody;

  /// No description provided for @alertsJobEmpty.
  ///
  /// In en, this message translates to:
  /// **'No job alerts yet'**
  String get alertsJobEmpty;

  /// No description provided for @alertsJobEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Search for jobs, then tap “Create alert”. We tell you when new jobs match.'**
  String get alertsJobEmptyBody;

  /// No description provided for @alertsAdEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved searches'**
  String get alertsAdEmpty;

  /// No description provided for @alertsAdEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Search for ads, then tap “Save search”. We tell you when something new matches.'**
  String get alertsAdEmptyBody;

  /// No description provided for @alertsSearchAds.
  ///
  /// In en, this message translates to:
  /// **'Search ads'**
  String get alertsSearchAds;

  /// No description provided for @alertsLastSent.
  ///
  /// In en, this message translates to:
  /// **'Last alert {date}'**
  String alertsLastSent(String date);

  /// No description provided for @alertsSavedOn.
  ///
  /// In en, this message translates to:
  /// **'Saved {date}'**
  String alertsSavedOn(String date);

  /// No description provided for @alertsOnFor.
  ///
  /// In en, this message translates to:
  /// **'Alerts for {name}'**
  String alertsOnFor(String name);

  /// No description provided for @alertsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}'**
  String alertsDelete(String name);

  /// No description provided for @alertsDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String alertsDeleteQ(String name);

  /// No description provided for @alertsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'You will stop getting alerts for it.'**
  String get alertsDeleteBody;

  /// No description provided for @alertsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get alertsDeleted;

  /// No description provided for @alertsJobMatches.
  ///
  /// In en, this message translates to:
  /// **'Matching jobs'**
  String get alertsJobMatches;

  /// No description provided for @alertsAdMatches.
  ///
  /// In en, this message translates to:
  /// **'Matching ads'**
  String get alertsAdMatches;

  /// No description provided for @alertsNoMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches right now'**
  String get alertsNoMatches;

  /// No description provided for @alertsNoMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'We tell you when something new comes in.'**
  String get alertsNoMatchesBody;

  /// No description provided for @jobsNeverPay.
  ///
  /// In en, this message translates to:
  /// **'Never pay to get a job. Real employers don\'t ask for fees, deposits or uniform charges.'**
  String get jobsNeverPay;

  /// No description provided for @gamesEarnTitle.
  ///
  /// In en, this message translates to:
  /// **'Play and earn coins'**
  String get gamesEarnTitle;

  /// No description provided for @gamesEarnPlay.
  ///
  /// In en, this message translates to:
  /// **'+{coins} coins for each game you finish (up to {cap} games a day)'**
  String gamesEarnPlay(String coins, String cap);

  /// No description provided for @gamesEarnWin.
  ///
  /// In en, this message translates to:
  /// **'+{coins} coins for a new level or the daily challenge'**
  String gamesEarnWin(String coins);

  /// No description provided for @gamesEarnBadge.
  ///
  /// In en, this message translates to:
  /// **'Extra coins when you win a badge'**
  String get gamesEarnBadge;

  /// No description provided for @gamesEarnSpend.
  ///
  /// In en, this message translates to:
  /// **'Coins are not money. Use them in the app for ad-free time and to boost your ads.'**
  String get gamesEarnSpend;

  /// No description provided for @gamesEarnShop.
  ///
  /// In en, this message translates to:
  /// **'What coins unlock'**
  String get gamesEarnShop;

  /// No description provided for @gamesCoinChip.
  ///
  /// In en, this message translates to:
  /// **'+{coins} coins'**
  String gamesCoinChip(String coins);

  /// No description provided for @toolsBreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a break: play a game'**
  String get toolsBreakTitle;

  /// No description provided for @toolsBreakTitleEarn.
  ///
  /// In en, this message translates to:
  /// **'Take a break: play a game and earn coins'**
  String get toolsBreakTitleEarn;

  /// No description provided for @toolsBreakBody.
  ///
  /// In en, this message translates to:
  /// **'Quick word, memory and brain games.'**
  String get toolsBreakBody;

  /// Small label above an in-app banner ad, and its screen-reader name.
  ///
  /// In en, this message translates to:
  /// **'Advertisement'**
  String get bannerAdLabel;

  /// No description provided for @accountVerification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get accountVerification;

  /// No description provided for @accountReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get accountReviews;

  /// No description provided for @accountFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get accountFeedback;

  /// No description provided for @verifyIntro.
  ///
  /// In en, this message translates to:
  /// **'Our team checks your document and then adds a Verified mark.'**
  String get verifyIntro;

  /// No description provided for @verifyNoneTitle.
  ///
  /// In en, this message translates to:
  /// **'No checks for your account yet'**
  String get verifyNoneTitle;

  /// No description provided for @verifyNoneText.
  ///
  /// In en, this message translates to:
  /// **'Post an ad or a local job first. Then you can ask for an identity check here.'**
  String get verifyNoneText;

  /// No description provided for @verifyCompanyFirst.
  ///
  /// In en, this message translates to:
  /// **'Create your company first. Then you can send its papers here.'**
  String get verifyCompanyFirst;

  /// No description provided for @verifyCreateCompany.
  ///
  /// In en, this message translates to:
  /// **'Create company'**
  String get verifyCreateCompany;

  /// No description provided for @verifyIdentityHint.
  ///
  /// In en, this message translates to:
  /// **'Shows a mark next to your name on your ads and local jobs.'**
  String get verifyIdentityHint;

  /// No description provided for @verifyCompanyHint.
  ///
  /// In en, this message translates to:
  /// **'Shows a Verified mark for {name}.'**
  String verifyCompanyHint(String name);

  /// No description provided for @verifySend.
  ///
  /// In en, this message translates to:
  /// **'Send documents'**
  String get verifySend;

  /// No description provided for @verifyAgain.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get verifyAgain;

  /// No description provided for @verifyWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Take back'**
  String get verifyWithdraw;

  /// No description provided for @verifyWithdrawQ.
  ///
  /// In en, this message translates to:
  /// **'Take back this request?'**
  String get verifyWithdrawQ;

  /// No description provided for @verifyWithdrawText.
  ///
  /// In en, this message translates to:
  /// **'Your documents are deleted now. You can send them again later.'**
  String get verifyWithdrawText;

  /// No description provided for @verifyNumberEnd.
  ///
  /// In en, this message translates to:
  /// **'Number ends in {end}'**
  String verifyNumberEnd(String end);

  /// No description provided for @verifyDocType.
  ///
  /// In en, this message translates to:
  /// **'Which document?'**
  String get verifyDocType;

  /// No description provided for @verifyNumber.
  ///
  /// In en, this message translates to:
  /// **'Number on the document'**
  String get verifyNumber;

  /// No description provided for @verifyFiles.
  ///
  /// In en, this message translates to:
  /// **'Photo or PDF of the document'**
  String get verifyFiles;

  /// No description provided for @verifyFileRules.
  ///
  /// In en, this message translates to:
  /// **'{types}, up to {mb} MB each'**
  String verifyFileRules(String types, int mb);

  /// No description provided for @verifyAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a file'**
  String get verifyAdd;

  /// No description provided for @verifyUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get verifyUploading;

  /// No description provided for @verifyRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String verifyRemove(String name);

  /// No description provided for @verifyNoAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Do not send your Aadhaar card. We do not accept it.'**
  String get verifyNoAadhaar;

  /// No description provided for @verifyPrivate.
  ///
  /// In en, this message translates to:
  /// **'Only our checking team can open your documents, only for this check, and every opening is recorded.'**
  String get verifyPrivate;

  /// No description provided for @verifyKeepDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{We delete them {n} day after our answer and keep only the last characters of the number.} other{We delete them {n} days after our answer and keep only the last characters of the number.}}'**
  String verifyKeepDays(int n);

  /// No description provided for @verifyConsent.
  ///
  /// In en, this message translates to:
  /// **'I agree that {site} uses these documents to check my details.'**
  String verifyConsent(String site);

  /// No description provided for @verifySubmit.
  ///
  /// In en, this message translates to:
  /// **'Send for a check'**
  String get verifySubmit;

  /// No description provided for @verifySent.
  ///
  /// In en, this message translates to:
  /// **'Sent. You get our answer in your notifications.'**
  String get verifySent;

  /// No description provided for @verifyBadge.
  ///
  /// In en, this message translates to:
  /// **'Identity verified'**
  String get verifyBadge;

  /// No description provided for @reviewScore.
  ///
  /// In en, this message translates to:
  /// **'{n} out of 5'**
  String reviewScore(int n);

  /// No description provided for @reviewCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{{n} review} other{{n} reviews}}'**
  String reviewCount(int n);

  /// No description provided for @reviewLater.
  ///
  /// In en, this message translates to:
  /// **'The average shows once there are more reviews.'**
  String get reviewLater;

  /// No description provided for @reviewNone.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get reviewNone;

  /// No description provided for @reviewWrite.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get reviewWrite;

  /// No description provided for @reviewEdit.
  ///
  /// In en, this message translates to:
  /// **'Change your review'**
  String get reviewEdit;

  /// No description provided for @reviewDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete review'**
  String get reviewDelete;

  /// No description provided for @reviewDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this review?'**
  String get reviewDeleteQ;

  /// No description provided for @reviewDeleteText.
  ///
  /// In en, this message translates to:
  /// **'It also goes from the page where people read it.'**
  String get reviewDeleteText;

  /// No description provided for @reviewStars.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get reviewStars;

  /// No description provided for @reviewHeading.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get reviewHeading;

  /// No description provided for @reviewText.
  ///
  /// In en, this message translates to:
  /// **'Your review'**
  String get reviewText;

  /// No description provided for @reviewHintCompany.
  ///
  /// In en, this message translates to:
  /// **'How was applying or working there? Leave out names and phone numbers.'**
  String get reviewHintCompany;

  /// No description provided for @reviewHintSeller.
  ///
  /// In en, this message translates to:
  /// **'Was the item as described and the deal fair? Leave out phone numbers.'**
  String get reviewHintSeller;

  /// No description provided for @reviewRelation.
  ///
  /// In en, this message translates to:
  /// **'How do you know this company?'**
  String get reviewRelation;

  /// No description provided for @reviewSend.
  ///
  /// In en, this message translates to:
  /// **'Send review'**
  String get reviewSend;

  /// No description provided for @reviewSentCheck.
  ///
  /// In en, this message translates to:
  /// **'Thank you. Our team reads it before it is shown.'**
  String get reviewSentCheck;

  /// No description provided for @reviewSentLive.
  ///
  /// In en, this message translates to:
  /// **'Thank you. Your review is shown now.'**
  String get reviewSentLive;

  /// No description provided for @reviewEditDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{You can change it for {n} day.} other{You can change it for {n} days.}}'**
  String reviewEditDays(int n);

  /// No description provided for @reviewNoName.
  ///
  /// In en, this message translates to:
  /// **'Your name is not shown.'**
  String get reviewNoName;

  /// No description provided for @reviewShortName.
  ///
  /// In en, this message translates to:
  /// **'Only your first name and one letter are shown.'**
  String get reviewShortName;

  /// No description provided for @reviewAnswerCompany.
  ///
  /// In en, this message translates to:
  /// **'Answer from the company'**
  String get reviewAnswerCompany;

  /// No description provided for @reviewAnswerSeller.
  ///
  /// In en, this message translates to:
  /// **'Answer from the seller'**
  String get reviewAnswerSeller;

  /// No description provided for @reviewAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get reviewAnswer;

  /// No description provided for @reviewYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get reviewYourAnswer;

  /// No description provided for @reviewAnswerHint.
  ///
  /// In en, this message translates to:
  /// **'You can answer once. Our team reads it before it is shown.'**
  String get reviewAnswerHint;

  /// No description provided for @reviewReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reviewReport;

  /// No description provided for @reviewReportTitle.
  ///
  /// In en, this message translates to:
  /// **'What is wrong with this review?'**
  String get reviewReportTitle;

  /// No description provided for @reviewNote.
  ///
  /// In en, this message translates to:
  /// **'Tell us more'**
  String get reviewNote;

  /// No description provided for @reviewReported.
  ///
  /// In en, this message translates to:
  /// **'Thank you. Our team will look at it.'**
  String get reviewReported;

  /// No description provided for @reviewWhoCompany.
  ///
  /// In en, this message translates to:
  /// **'People who applied to this company can review it.'**
  String get reviewWhoCompany;

  /// No description provided for @reviewWhoSeller.
  ///
  /// In en, this message translates to:
  /// **'Buyers the seller confirmed can review the deal.'**
  String get reviewWhoSeller;

  /// No description provided for @reviewIntro.
  ///
  /// In en, this message translates to:
  /// **'Reviews you wrote, and reviews about you or your company.'**
  String get reviewIntro;

  /// No description provided for @reviewToWrite.
  ///
  /// In en, this message translates to:
  /// **'How was the deal?'**
  String get reviewToWrite;

  /// No description provided for @reviewBought.
  ///
  /// In en, this message translates to:
  /// **'You bought {title}'**
  String reviewBought(String title);

  /// No description provided for @reviewWritten.
  ///
  /// In en, this message translates to:
  /// **'Reviews you wrote'**
  String get reviewWritten;

  /// No description provided for @reviewReceived.
  ///
  /// In en, this message translates to:
  /// **'Reviews about you'**
  String get reviewReceived;

  /// No description provided for @reviewWrittenNone.
  ///
  /// In en, this message translates to:
  /// **'You can review a company after you apply to one of its jobs, and a seller after a deal.'**
  String get reviewWrittenNone;

  /// No description provided for @reviewReceivedNone.
  ///
  /// In en, this message translates to:
  /// **'Approved reviews about you or your company show here.'**
  String get reviewReceivedNone;

  /// No description provided for @reviewMore.
  ///
  /// In en, this message translates to:
  /// **'More reviews'**
  String get reviewMore;

  /// No description provided for @feedbackIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us what works and what does not. Only our team reads it.'**
  String get feedbackIntro;

  /// No description provided for @feedbackStars.
  ///
  /// In en, this message translates to:
  /// **'How do you like {site}?'**
  String feedbackStars(String site);

  /// No description provided for @feedbackText.
  ///
  /// In en, this message translates to:
  /// **'Your words'**
  String get feedbackText;

  /// No description provided for @feedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you. Our team reads every message.'**
  String get feedbackThanks;

  /// No description provided for @soldWho.
  ///
  /// In en, this message translates to:
  /// **'Who bought it? They can then review the deal.'**
  String get soldWho;

  /// No description provided for @soldSkip.
  ///
  /// In en, this message translates to:
  /// **'I do not want to say'**
  String get soldSkip;

  /// No description provided for @valAadhaar.
  ///
  /// In en, this message translates to:
  /// **'This looks like an Aadhaar number. We do not accept Aadhaar. Use another document.'**
  String get valAadhaar;

  /// No description provided for @valDocNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter the number as it is on the document.'**
  String get valDocNumber;

  /// No description provided for @valDocType.
  ///
  /// In en, this message translates to:
  /// **'Pick the document you are sending.'**
  String get valDocType;

  /// No description provided for @valDocFiles.
  ///
  /// In en, this message translates to:
  /// **'Add a photo or PDF of the document.'**
  String get valDocFiles;

  /// No description provided for @valDocConsent.
  ///
  /// In en, this message translates to:
  /// **'Agree to the check first.'**
  String get valDocConsent;

  /// No description provided for @valStars.
  ///
  /// In en, this message translates to:
  /// **'Pick 1 to 5 stars.'**
  String get valStars;

  /// No description provided for @valRelation.
  ///
  /// In en, this message translates to:
  /// **'Pick how you know this company.'**
  String get valRelation;

  /// No description provided for @valReviewReason.
  ///
  /// In en, this message translates to:
  /// **'Pick a reason.'**
  String get valReviewReason;

  /// No description provided for @valReviewWrong.
  ///
  /// In en, this message translates to:
  /// **'Tell us what is wrong.'**
  String get valReviewWrong;

  /// No description provided for @valTooShort.
  ///
  /// In en, this message translates to:
  /// **'Write at least {n} characters.'**
  String valTooShort(int n);

  /// No description provided for @accountLimits.
  ///
  /// In en, this message translates to:
  /// **'Account limits'**
  String get accountLimits;

  /// No description provided for @limitsIntro.
  ///
  /// In en, this message translates to:
  /// **'What our team has paused on your account, why, and until when.'**
  String get limitsIntro;

  /// No description provided for @limitsNone.
  ///
  /// In en, this message translates to:
  /// **'No limits'**
  String get limitsNone;

  /// No description provided for @limitsNoneText.
  ///
  /// In en, this message translates to:
  /// **'You can post, send messages and apply as usual.'**
  String get limitsNoneText;

  /// No description provided for @limitsPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get limitsPaused;

  /// No description provided for @limitsUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String limitsUntil(String date);

  /// No description provided for @limitsUntilLifted.
  ///
  /// In en, this message translates to:
  /// **'Until our team lifts it'**
  String get limitsUntilLifted;

  /// No description provided for @limitsEndedOn.
  ///
  /// In en, this message translates to:
  /// **'Ended {date}'**
  String limitsEndedOn(String date);

  /// No description provided for @limitsWhy.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get limitsWhy;

  /// No description provided for @limitsTeam.
  ///
  /// In en, this message translates to:
  /// **'From our team'**
  String get limitsTeam;

  /// No description provided for @limitsAppealTitle.
  ///
  /// In en, this message translates to:
  /// **'Appeal this'**
  String get limitsAppealTitle;

  /// No description provided for @limitsAppealHint.
  ///
  /// In en, this message translates to:
  /// **'You can appeal each limit once. Tell us what happened, in your own words.'**
  String get limitsAppealHint;

  /// No description provided for @limitsAppealLabel.
  ///
  /// In en, this message translates to:
  /// **'Your appeal'**
  String get limitsAppealLabel;

  /// No description provided for @limitsSend.
  ///
  /// In en, this message translates to:
  /// **'Send appeal'**
  String get limitsSend;

  /// No description provided for @limitsSent.
  ///
  /// In en, this message translates to:
  /// **'Appeal sent. Our team reads it and answers here.'**
  String get limitsSent;

  /// No description provided for @limitsAnswer.
  ///
  /// In en, this message translates to:
  /// **'Our answer'**
  String get limitsAnswer;

  /// No description provided for @limitsBanner.
  ///
  /// In en, this message translates to:
  /// **'Some things are paused on your account.'**
  String get limitsBanner;

  /// No description provided for @limitsBannerLink.
  ///
  /// In en, this message translates to:
  /// **'See why, and appeal'**
  String get limitsBannerLink;

  /// No description provided for @coursesTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn these skills'**
  String get coursesTitle;

  /// No description provided for @coursesAll.
  ///
  /// In en, this message translates to:
  /// **'All courses'**
  String get coursesAll;

  /// No description provided for @coursesOpen.
  ///
  /// In en, this message translates to:
  /// **'See course'**
  String get coursesOpen;

  /// No description provided for @coursesFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get coursesFree;

  /// No description provided for @coursesPaidLink.
  ///
  /// In en, this message translates to:
  /// **'Paid link: we may earn if you join'**
  String get coursesPaidLink;

  /// No description provided for @gateMore.
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String gateMore(String count);

  /// No description provided for @festivalSee.
  ///
  /// In en, this message translates to:
  /// **'See details'**
  String get festivalSee;

  /// No description provided for @festivalCoins.
  ///
  /// In en, this message translates to:
  /// **'Check-ins and games pay {times} times the coins now.'**
  String festivalCoins(String times);

  /// No description provided for @moveTitle.
  ///
  /// In en, this message translates to:
  /// **'Moving to {city}?'**
  String moveTitle(String city);

  /// No description provided for @moveBody.
  ///
  /// In en, this message translates to:
  /// **'Live ads there that can help you settle in.'**
  String get moveBody;

  /// No description provided for @moveRooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms and homes'**
  String get moveRooms;

  /// No description provided for @moveBikes.
  ///
  /// In en, this message translates to:
  /// **'Bikes'**
  String get moveBikes;

  /// No description provided for @moveFurniture.
  ///
  /// In en, this message translates to:
  /// **'Furniture'**
  String get moveFurniture;

  /// No description provided for @ljWorkAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree on a day'**
  String get ljWorkAgree;

  /// No description provided for @ljWorkAgreeHint.
  ///
  /// In en, this message translates to:
  /// **'Do this only after you both said yes. After that day each of you can say how it went.'**
  String get ljWorkAgreeHint;

  /// No description provided for @ljWorkDay.
  ///
  /// In en, this message translates to:
  /// **'Day of work'**
  String get ljWorkDay;

  /// No description provided for @ljWorkSaveDay.
  ///
  /// In en, this message translates to:
  /// **'Save the day'**
  String get ljWorkSaveDay;

  /// No description provided for @ljWorkAgreed.
  ///
  /// In en, this message translates to:
  /// **'Agreed day: {date}'**
  String ljWorkAgreed(String date);

  /// No description provided for @ljWorkHow.
  ///
  /// In en, this message translates to:
  /// **'How did it go?'**
  String get ljWorkHow;

  /// No description provided for @ljWorkCame.
  ///
  /// In en, this message translates to:
  /// **'The work happened'**
  String get ljWorkCame;

  /// No description provided for @ljWorkNoShow.
  ///
  /// In en, this message translates to:
  /// **'The other person did not come'**
  String get ljWorkNoShow;

  /// No description provided for @ljWorkNotPaid.
  ///
  /// In en, this message translates to:
  /// **'I was not paid'**
  String get ljWorkNotPaid;

  /// No description provided for @ljWorkNote.
  ///
  /// In en, this message translates to:
  /// **'What happened? (optional)'**
  String get ljWorkNote;

  /// No description provided for @ljWorkSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get ljWorkSend;

  /// No description provided for @ljWorkYouSaid.
  ///
  /// In en, this message translates to:
  /// **'You said: {what}'**
  String ljWorkYouSaid(String what);

  /// No description provided for @ljWorkTheySaid.
  ///
  /// In en, this message translates to:
  /// **'{name} said: {what}'**
  String ljWorkTheySaid(String name, String what);

  /// No description provided for @ljWorkAboutCame.
  ///
  /// In en, this message translates to:
  /// **'the work happened'**
  String get ljWorkAboutCame;

  /// No description provided for @ljWorkAboutNoShow.
  ///
  /// In en, this message translates to:
  /// **'you did not come'**
  String get ljWorkAboutNoShow;

  /// No description provided for @ljWorkAboutNotPaid.
  ///
  /// In en, this message translates to:
  /// **'they were not paid'**
  String get ljWorkAboutNotPaid;

  /// No description provided for @ljWorkWrong.
  ///
  /// In en, this message translates to:
  /// **'This is not right'**
  String get ljWorkWrong;

  /// No description provided for @ljWorkWrongLabel.
  ///
  /// In en, this message translates to:
  /// **'What really happened?'**
  String get ljWorkWrongLabel;

  /// No description provided for @ljWorkWrongHint.
  ///
  /// In en, this message translates to:
  /// **'You can object once, until {date}. Our team reads what both of you wrote.'**
  String ljWorkWrongHint(String date);

  /// No description provided for @ljWorkOpen.
  ///
  /// In en, this message translates to:
  /// **'Nothing is decided yet.'**
  String get ljWorkOpen;

  /// No description provided for @ljWorkObjected.
  ///
  /// In en, this message translates to:
  /// **'Our team is looking at it.'**
  String get ljWorkObjected;

  /// No description provided for @ljWorkUpheld.
  ///
  /// In en, this message translates to:
  /// **'Our team agreed with this report.'**
  String get ljWorkUpheld;

  /// No description provided for @ljWorkOverturned.
  ///
  /// In en, this message translates to:
  /// **'Our team did not accept this report.'**
  String get ljWorkOverturned;

  /// No description provided for @ljWorkReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {text}'**
  String ljWorkReason(String text);

  /// No description provided for @adsMayBeGone.
  ///
  /// In en, this message translates to:
  /// **'May be gone'**
  String get adsMayBeGone;

  /// No description provided for @adsMayBeGoneNote.
  ///
  /// In en, this message translates to:
  /// **'The owner has not answered for a while. Ask before you go.'**
  String get adsMayBeGoneNote;

  /// No description provided for @adsStillAsk.
  ///
  /// In en, this message translates to:
  /// **'Is it still available? People wrote to you and got no answer.'**
  String get adsStillAsk;

  /// No description provided for @adsStillYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, still available'**
  String get adsStillYes;

  /// No description provided for @ljInterestedJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs I am interested in'**
  String get ljInterestedJobs;

  /// No description provided for @ljInterestedJobsNone.
  ///
  /// In en, this message translates to:
  /// **'You have not shown interest yet'**
  String get ljInterestedJobsNone;

  /// No description provided for @ljInterestedJobsHow.
  ///
  /// In en, this message translates to:
  /// **'Tap \"I am interested\" on a job and the poster gets your number. Those jobs show up here.'**
  String get ljInterestedJobsHow;

  /// No description provided for @bannerSponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get bannerSponsored;

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'Your plans'**
  String get plansTitle;

  /// No description provided for @plansUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {day}'**
  String plansUntil(String day);

  /// No description provided for @plansFrom.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String plansFrom(String start, String end);

  /// No description provided for @plansCompany.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String plansCompany(String name);

  /// No description provided for @plansAds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more free ad in each section} other{{count} more free ads in each section}}'**
  String plansAds(int count);

  /// No description provided for @plansLocalJobs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more free local job} other{{count} more free local jobs}}'**
  String plansLocalJobs(int count);

  /// No description provided for @plansJobsDay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more job post a day} other{{count} more job posts a day}}'**
  String plansJobsDay(int count);

  /// No description provided for @plansNoAds.
  ///
  /// In en, this message translates to:
  /// **'No ads'**
  String get plansNoAds;

  /// No description provided for @cpTitle.
  ///
  /// In en, this message translates to:
  /// **'Career profile'**
  String get cpTitle;

  /// No description provided for @cpForSeekers.
  ///
  /// In en, this message translates to:
  /// **'The career profile is for job seekers'**
  String get cpForSeekers;

  /// No description provided for @cpForSeekersBody.
  ///
  /// In en, this message translates to:
  /// **'You are signed in with a business account. Log in with a job seeker account to build your career profile.'**
  String get cpForSeekersBody;

  /// No description provided for @cpPercent.
  ///
  /// In en, this message translates to:
  /// **'Your career profile is {percent}% complete'**
  String cpPercent(int percent);

  /// No description provided for @cpCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Employers see everything they need.'**
  String get cpCompleteBody;

  /// No description provided for @cpIncompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Add the parts below so employers can judge you better.'**
  String get cpIncompleteBody;

  /// No description provided for @cpCompleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete profile'**
  String get cpCompleteProfile;

  /// No description provided for @cpEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get cpEditProfile;

  /// No description provided for @cpFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish your career profile'**
  String get cpFinish;

  /// No description provided for @cpStepResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get cpStepResume;

  /// No description provided for @cpStepSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get cpStepSkills;

  /// No description provided for @cpStepExperience.
  ///
  /// In en, this message translates to:
  /// **'Work experience'**
  String get cpStepExperience;

  /// No description provided for @cpStepEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get cpStepEducation;

  /// No description provided for @cpStepPreference.
  ///
  /// In en, this message translates to:
  /// **'Job you want'**
  String get cpStepPreference;

  /// No description provided for @cpStepSalary.
  ///
  /// In en, this message translates to:
  /// **'Expected salary'**
  String get cpStepSalary;

  /// No description provided for @cpStepNotice.
  ///
  /// In en, this message translates to:
  /// **'Notice period'**
  String get cpStepNotice;

  /// No description provided for @cpSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get cpSaved;

  /// No description provided for @cpDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get cpDeleted;

  /// No description provided for @cpDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String cpDeleteQ(String name);

  /// No description provided for @cpDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes it from your career profile.'**
  String get cpDeleteBody;

  /// No description provided for @cpListFull.
  ///
  /// In en, this message translates to:
  /// **'Limit reached: you can keep {max} here.'**
  String cpListFull(int max);

  /// No description provided for @cpResume.
  ///
  /// In en, this message translates to:
  /// **'Saved resume'**
  String get cpResume;

  /// No description provided for @cpResumeNone.
  ///
  /// In en, this message translates to:
  /// **'No resume saved yet. Save one here and use it for every application.'**
  String get cpResumeNone;

  /// No description provided for @cpResumeRules.
  ///
  /// In en, this message translates to:
  /// **'{types} file, up to {mb} MB.'**
  String cpResumeRules(String types, int mb);

  /// No description provided for @cpUploadResume.
  ///
  /// In en, this message translates to:
  /// **'Upload resume'**
  String get cpUploadResume;

  /// No description provided for @cpResumeReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace resume'**
  String get cpResumeReplace;

  /// No description provided for @cpResumeSaved.
  ///
  /// In en, this message translates to:
  /// **'Resume saved'**
  String get cpResumeSaved;

  /// No description provided for @cpResumeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Resume deleted'**
  String get cpResumeDeleted;

  /// No description provided for @cpResumeDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete your saved resume?'**
  String get cpResumeDeleteQ;

  /// No description provided for @cpResumeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Employers you already applied to can still open the copy they got.'**
  String get cpResumeDeleteBody;

  /// No description provided for @cpFilesOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open your files. Try again.'**
  String get cpFilesOpenFailed;

  /// No description provided for @cpSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get cpSkills;

  /// No description provided for @cpSkillsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} added'**
  String cpSkillsCount(int count, int max);

  /// No description provided for @cpAddSkill.
  ///
  /// In en, this message translates to:
  /// **'Add a skill'**
  String get cpAddSkill;

  /// No description provided for @cpSkillSearch.
  ///
  /// In en, this message translates to:
  /// **'Type a skill, like Excel or driving'**
  String get cpSkillSearch;

  /// No description provided for @cpSkillsFull.
  ///
  /// In en, this message translates to:
  /// **'Skill limit reached'**
  String get cpSkillsFull;

  /// No description provided for @cpRemoveSkill.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String cpRemoveSkill(String name);

  /// No description provided for @cpExperience.
  ///
  /// In en, this message translates to:
  /// **'Work experience'**
  String get cpExperience;

  /// No description provided for @cpFresher.
  ///
  /// In en, this message translates to:
  /// **'I am a fresher'**
  String get cpFresher;

  /// No description provided for @cpFresherHelp.
  ///
  /// In en, this message translates to:
  /// **'No work experience yet. Turn this on and employers will know.'**
  String get cpFresherHelp;

  /// No description provided for @cpAddExperience.
  ///
  /// In en, this message translates to:
  /// **'Add work experience'**
  String get cpAddExperience;

  /// No description provided for @cpEditExperience.
  ///
  /// In en, this message translates to:
  /// **'Edit work experience'**
  String get cpEditExperience;

  /// No description provided for @cpJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get cpJobTitle;

  /// No description provided for @cpJobTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Like Sales executive'**
  String get cpJobTitleHint;

  /// No description provided for @cpValJobTitle.
  ///
  /// In en, this message translates to:
  /// **'your job title'**
  String get cpValJobTitle;

  /// No description provided for @cpCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get cpCompany;

  /// No description provided for @cpValCompany.
  ///
  /// In en, this message translates to:
  /// **'the company name'**
  String get cpValCompany;

  /// No description provided for @cpStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get cpStarted;

  /// No description provided for @cpLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get cpLeft;

  /// No description provided for @cpMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get cpMonth;

  /// No description provided for @cpYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get cpYear;

  /// No description provided for @cpWorkHereNow.
  ///
  /// In en, this message translates to:
  /// **'I work here now'**
  String get cpWorkHereNow;

  /// No description provided for @cpPresent.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get cpPresent;

  /// No description provided for @cpWhatYouDid.
  ///
  /// In en, this message translates to:
  /// **'What you did there'**
  String get cpWhatYouDid;

  /// No description provided for @cpWhatYouDidHint.
  ///
  /// In en, this message translates to:
  /// **'Your work, tools and results'**
  String get cpWhatYouDidHint;

  /// No description provided for @cpValWhatYouDid.
  ///
  /// In en, this message translates to:
  /// **'what you did there'**
  String get cpValWhatYouDid;

  /// No description provided for @cpPickMonth.
  ///
  /// In en, this message translates to:
  /// **'Pick a month.'**
  String get cpPickMonth;

  /// No description provided for @cpStartFuture.
  ///
  /// In en, this message translates to:
  /// **'The start cannot be in the future.'**
  String get cpStartFuture;

  /// No description provided for @cpEndMissing.
  ///
  /// In en, this message translates to:
  /// **'Pick the month you left, or turn on \"I work here now\".'**
  String get cpEndMissing;

  /// No description provided for @cpEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'The end cannot be before the start.'**
  String get cpEndBeforeStart;

  /// No description provided for @cpEndFuture.
  ///
  /// In en, this message translates to:
  /// **'The end cannot be in the future.'**
  String get cpEndFuture;

  /// No description provided for @cpEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get cpEducation;

  /// No description provided for @cpEducationNone.
  ///
  /// In en, this message translates to:
  /// **'Add your highest education first.'**
  String get cpEducationNone;

  /// No description provided for @cpAddEducation.
  ///
  /// In en, this message translates to:
  /// **'Add education'**
  String get cpAddEducation;

  /// No description provided for @cpEditEducation.
  ///
  /// In en, this message translates to:
  /// **'Edit education'**
  String get cpEditEducation;

  /// No description provided for @cpLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get cpLevel;

  /// No description provided for @cpPickLevel.
  ///
  /// In en, this message translates to:
  /// **'Pick your level.'**
  String get cpPickLevel;

  /// No description provided for @cpCourse.
  ///
  /// In en, this message translates to:
  /// **'Course or degree'**
  String get cpCourse;

  /// No description provided for @cpCourseHint.
  ///
  /// In en, this message translates to:
  /// **'Like B.Com or ITI Electrician'**
  String get cpCourseHint;

  /// No description provided for @cpValCourse.
  ///
  /// In en, this message translates to:
  /// **'the course or degree'**
  String get cpValCourse;

  /// No description provided for @cpInstitution.
  ///
  /// In en, this message translates to:
  /// **'School or college'**
  String get cpInstitution;

  /// No description provided for @cpValInstitution.
  ///
  /// In en, this message translates to:
  /// **'the school or college'**
  String get cpValInstitution;

  /// No description provided for @cpEndYear.
  ///
  /// In en, this message translates to:
  /// **'Year finished'**
  String get cpEndYear;

  /// No description provided for @cpEndYearHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty if you are still studying.'**
  String get cpEndYearHelp;

  /// No description provided for @cpYearBad.
  ///
  /// In en, this message translates to:
  /// **'Enter a year.'**
  String get cpYearBad;

  /// No description provided for @cpYearTooOld.
  ///
  /// In en, this message translates to:
  /// **'Enter a year after 1950.'**
  String get cpYearTooOld;

  /// No description provided for @cpYearTooFar.
  ///
  /// In en, this message translates to:
  /// **'That year is too far ahead.'**
  String get cpYearTooFar;

  /// No description provided for @cpStudying.
  ///
  /// In en, this message translates to:
  /// **'Still studying'**
  String get cpStudying;

  /// No description provided for @cpPreferences.
  ///
  /// In en, this message translates to:
  /// **'Jobs you want'**
  String get cpPreferences;

  /// No description provided for @cpPreferencesIntro.
  ///
  /// In en, this message translates to:
  /// **'Add up to {max}. Turn one off to pause it.'**
  String cpPreferencesIntro(int max);

  /// No description provided for @cpAddPreference.
  ///
  /// In en, this message translates to:
  /// **'Add a job you want'**
  String get cpAddPreference;

  /// No description provided for @cpEditPreference.
  ///
  /// In en, this message translates to:
  /// **'Edit job you want'**
  String get cpEditPreference;

  /// No description provided for @cpWantedJob.
  ///
  /// In en, this message translates to:
  /// **'Job you want'**
  String get cpWantedJob;

  /// No description provided for @cpWantedJobHint.
  ///
  /// In en, this message translates to:
  /// **'Like Delivery driver'**
  String get cpWantedJobHint;

  /// No description provided for @cpValWantedJob.
  ///
  /// In en, this message translates to:
  /// **'the job you want'**
  String get cpValWantedJob;

  /// No description provided for @cpAnyCity.
  ///
  /// In en, this message translates to:
  /// **'Any city'**
  String get cpAnyCity;

  /// No description provided for @cpPreferenceActive.
  ///
  /// In en, this message translates to:
  /// **'Looking for this now'**
  String get cpPreferenceActive;

  /// No description provided for @cpPayNotice.
  ///
  /// In en, this message translates to:
  /// **'Salary and joining'**
  String get cpPayNotice;

  /// No description provided for @cpExpectedSalary.
  ///
  /// In en, this message translates to:
  /// **'Expected salary per month'**
  String get cpExpectedSalary;

  /// No description provided for @cpExpectedSalaryHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to keep it to yourself.'**
  String get cpExpectedSalaryHelp;

  /// No description provided for @cpSalaryTooBig.
  ///
  /// In en, this message translates to:
  /// **'That amount is too large.'**
  String get cpSalaryTooBig;

  /// No description provided for @cpNotice.
  ///
  /// In en, this message translates to:
  /// **'Notice period'**
  String get cpNotice;

  /// No description provided for @cpVisibility.
  ///
  /// In en, this message translates to:
  /// **'Who can find you'**
  String get cpVisibility;

  /// No description provided for @cpVisibleSwitch.
  ///
  /// In en, this message translates to:
  /// **'Show my profile to employers'**
  String get cpVisibleSwitch;

  /// No description provided for @cpVisibleHelp.
  ///
  /// In en, this message translates to:
  /// **'When on, employers searching for candidates can see your career profile. Your phone number and email stay hidden. Off by default.'**
  String get cpVisibleHelp;

  /// No description provided for @cpUseSavedResume.
  ///
  /// In en, this message translates to:
  /// **'Use my saved resume'**
  String get cpUseSavedResume;

  /// No description provided for @cpUploadNewResume.
  ///
  /// In en, this message translates to:
  /// **'Upload a new one'**
  String get cpUploadNewResume;

  /// No description provided for @dashTitle.
  ///
  /// In en, this message translates to:
  /// **'My dashboard'**
  String get dashTitle;

  /// No description provided for @dashLine.
  ///
  /// In en, this message translates to:
  /// **'Your job search at a glance'**
  String get dashLine;

  /// No description provided for @dashApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get dashApplications;

  /// No description provided for @dashInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get dashInProgress;

  /// No description provided for @dashInterviews.
  ///
  /// In en, this message translates to:
  /// **'Interviews'**
  String get dashInterviews;

  /// No description provided for @dashOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get dashOffers;

  /// No description provided for @dashAlerts.
  ///
  /// In en, this message translates to:
  /// **'Job alerts'**
  String get dashAlerts;

  /// No description provided for @dashRecentApplications.
  ///
  /// In en, this message translates to:
  /// **'Recent applications'**
  String get dashRecentApplications;

  /// No description provided for @dashSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get dashSeeAll;

  /// No description provided for @dashNoSaved.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on a job to keep it here.'**
  String get dashNoSaved;

  /// No description provided for @dashVisible.
  ///
  /// In en, this message translates to:
  /// **'Employers can find your profile'**
  String get dashVisible;

  /// No description provided for @dashHidden.
  ///
  /// In en, this message translates to:
  /// **'Your profile is hidden from employers'**
  String get dashHidden;

  /// No description provided for @authOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get authOr;

  /// No description provided for @authContinueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueGoogle;

  /// No description provided for @authContinueLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'Continue with LinkedIn'**
  String get authContinueLinkedIn;

  /// No description provided for @authEmailLink.
  ///
  /// In en, this message translates to:
  /// **'Email me a sign-in link'**
  String get authEmailLink;

  /// No description provided for @authEmailLinkHint.
  ///
  /// In en, this message translates to:
  /// **'We send a link that signs you in once. No password needed.'**
  String get authEmailLinkHint;

  /// No description provided for @authSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get authSendLink;

  /// No description provided for @authLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get authLinkSent;

  /// No description provided for @authLinkSentBody.
  ///
  /// In en, this message translates to:
  /// **'If an account uses {email}, a sign-in link is on its way. It works once, for {minutes} minutes.'**
  String authLinkSentBody(String email, int minutes);

  /// No description provided for @authProviderFinishing.
  ///
  /// In en, this message translates to:
  /// **'Signing you in…'**
  String get authProviderFinishing;

  /// No description provided for @authProviderFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in did not finish'**
  String get authProviderFailed;

  /// No description provided for @authProviderStartAgain.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get authProviderStartAgain;

  /// No description provided for @authProviderNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account uses this email yet. Create one on the sign-up page first, then link it.'**
  String get authProviderNoAccount;

  /// No description provided for @authMagicTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your link'**
  String get authMagicTitle;

  /// No description provided for @authMagicText.
  ///
  /// In en, this message translates to:
  /// **'Press the button to sign in on this phone. The link works once.'**
  String get authMagicText;

  /// No description provided for @authMagicButton.
  ///
  /// In en, this message translates to:
  /// **'Sign me in'**
  String get authMagicButton;

  /// No description provided for @sigTitle.
  ///
  /// In en, this message translates to:
  /// **'Passkeys and Google'**
  String get sigTitle;

  /// No description provided for @sigIntro.
  ///
  /// In en, this message translates to:
  /// **'Passkeys and the Google or LinkedIn accounts that can sign you in.'**
  String get sigIntro;

  /// No description provided for @sigPasskeys.
  ///
  /// In en, this message translates to:
  /// **'Passkeys'**
  String get sigPasskeys;

  /// No description provided for @sigPasskeysNote.
  ///
  /// In en, this message translates to:
  /// **'Add a passkey on the website. Here you can rename or remove one.'**
  String get sigPasskeysNote;

  /// No description provided for @sigNoPasskeys.
  ///
  /// In en, this message translates to:
  /// **'No passkeys yet.'**
  String get sigNoPasskeys;

  /// No description provided for @sigSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced to your devices'**
  String get sigSynced;

  /// No description provided for @sigOneDevice.
  ///
  /// In en, this message translates to:
  /// **'On one device'**
  String get sigOneDevice;

  /// No description provided for @sigNeverUsed.
  ///
  /// In en, this message translates to:
  /// **'not used yet'**
  String get sigNeverUsed;

  /// No description provided for @sigLinked.
  ///
  /// In en, this message translates to:
  /// **'Google and LinkedIn'**
  String get sigLinked;

  /// No description provided for @sigNoLinked.
  ///
  /// In en, this message translates to:
  /// **'None linked. Use the Google or LinkedIn button when you sign in to link one.'**
  String get sigNoLinked;

  /// No description provided for @sigRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get sigRename;

  /// No description provided for @sigNewName.
  ///
  /// In en, this message translates to:
  /// **'Passkey name'**
  String get sigNewName;

  /// No description provided for @sigRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sigRemove;

  /// No description provided for @sigRemoveQ.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\"?'**
  String sigRemoveQ(String name);

  /// No description provided for @sigRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'It will stop signing you in.'**
  String get sigRemoveBody;

  /// No description provided for @blogLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get blogLike;

  /// No description provided for @blogLikeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 like} other{{count} likes}}'**
  String blogLikeCount(int count);

  /// No description provided for @blogSavePost.
  ///
  /// In en, this message translates to:
  /// **'Save post'**
  String get blogSavePost;

  /// No description provided for @blogUnsavePost.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get blogUnsavePost;

  /// No description provided for @blogPostSaved.
  ///
  /// In en, this message translates to:
  /// **'Post saved'**
  String get blogPostSaved;

  /// No description provided for @blogPostUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get blogPostUnsaved;

  /// No description provided for @blogFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get blogFollow;

  /// No description provided for @blogFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get blogFollowing;

  /// No description provided for @blogReportPost.
  ///
  /// In en, this message translates to:
  /// **'Report post'**
  String get blogReportPost;

  /// No description provided for @blogReportComment.
  ///
  /// In en, this message translates to:
  /// **'Report comment'**
  String get blogReportComment;

  /// No description provided for @blogReportAnonymous.
  ///
  /// In en, this message translates to:
  /// **'The writer is not told who reported.'**
  String get blogReportAnonymous;

  /// No description provided for @blogReportThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks. Our team will check it.'**
  String get blogReportThanks;

  /// No description provided for @blogComments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get blogComments;

  /// No description provided for @blogCommentCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 comment} other{{count} comments}}'**
  String blogCommentCount(int count);

  /// No description provided for @blogCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Write a comment'**
  String get blogCommentHint;

  /// No description provided for @blogReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a reply'**
  String get blogReplyHint;

  /// No description provided for @blogPostComment.
  ///
  /// In en, this message translates to:
  /// **'Post comment'**
  String get blogPostComment;

  /// No description provided for @blogReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get blogReply;

  /// No description provided for @blogCommentHeld.
  ///
  /// In en, this message translates to:
  /// **'Your comment is waiting for review. Only you can see it until then.'**
  String get blogCommentHeld;

  /// No description provided for @blogCommentHeldTag.
  ///
  /// In en, this message translates to:
  /// **'Waiting for review'**
  String get blogCommentHeldTag;

  /// No description provided for @blogCommentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Be the first to write one.'**
  String get blogCommentsEmpty;

  /// No description provided for @blogSignInToComment.
  ///
  /// In en, this message translates to:
  /// **'Log in to like, save and comment.'**
  String get blogSignInToComment;

  /// No description provided for @blogCommentTooShort.
  ///
  /// In en, this message translates to:
  /// **'Write at least {n} characters.'**
  String blogCommentTooShort(int n);

  /// No description provided for @blogDeleteCommentQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this comment?'**
  String get blogDeleteCommentQ;

  /// No description provided for @blogDeleteCommentBody.
  ///
  /// In en, this message translates to:
  /// **'It will be removed for everyone.'**
  String get blogDeleteCommentBody;

  /// No description provided for @blogCommentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted'**
  String get blogCommentDeleted;

  /// No description provided for @blogMoreComments.
  ///
  /// In en, this message translates to:
  /// **'Show more comments'**
  String get blogMoreComments;

  /// No description provided for @blogMyPosts.
  ///
  /// In en, this message translates to:
  /// **'My blog posts'**
  String get blogMyPosts;

  /// No description provided for @blogSavedPosts.
  ///
  /// In en, this message translates to:
  /// **'Saved posts'**
  String get blogSavedPosts;

  /// No description provided for @blogMyPostsIntro.
  ///
  /// In en, this message translates to:
  /// **'Your posts and where each one is in review. You write and edit them on the website.'**
  String get blogMyPostsIntro;

  /// No description provided for @blogWriteOnWeb.
  ///
  /// In en, this message translates to:
  /// **'Write on the website'**
  String get blogWriteOnWeb;

  /// No description provided for @blogMyPostsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have not written a post yet'**
  String get blogMyPostsEmpty;

  /// No description provided for @blogMyPostsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Share what you know about jobs and work. Every post is checked before it goes live.'**
  String get blogMyPostsEmptyBody;

  /// No description provided for @blogSavedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved posts yet'**
  String get blogSavedEmpty;

  /// No description provided for @blogSavedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on a post to read it later.'**
  String get blogSavedEmptyBody;

  /// No description provided for @blogEditPending.
  ///
  /// In en, this message translates to:
  /// **'Your latest edit is waiting for review. Readers see the old text until then.'**
  String get blogEditPending;

  /// No description provided for @blogEditRejected.
  ///
  /// In en, this message translates to:
  /// **'Your last edit was not approved: {reason}'**
  String blogEditRejected(String reason);

  /// No description provided for @blogNotApproved.
  ///
  /// In en, this message translates to:
  /// **'Not approved: {reason}'**
  String blogNotApproved(String reason);

  /// No description provided for @blogNewsletter.
  ///
  /// In en, this message translates to:
  /// **'Weekly blog email'**
  String get blogNewsletter;

  /// No description provided for @blogNewsletterBody.
  ///
  /// In en, this message translates to:
  /// **'The best new posts, once a week, to {email}.'**
  String blogNewsletterBody(String email);

  /// No description provided for @blogNewsletterNeedsEmail.
  ///
  /// In en, this message translates to:
  /// **'Add and verify an email address to get it.'**
  String get blogNewsletterNeedsEmail;

  /// No description provided for @blogNewsletterOn.
  ///
  /// In en, this message translates to:
  /// **'You will get the weekly blog email.'**
  String get blogNewsletterOn;

  /// No description provided for @blogNewsletterOff.
  ///
  /// In en, this message translates to:
  /// **'Weekly blog email turned off.'**
  String get blogNewsletterOff;

  /// No description provided for @matchForYou.
  ///
  /// In en, this message translates to:
  /// **'Jobs for you'**
  String get matchForYou;

  /// No description provided for @matchForYouLine.
  ///
  /// In en, this message translates to:
  /// **'Picked from your skills, the jobs you want and what you looked at lately.'**
  String get matchForYouLine;

  /// No description provided for @matchThin.
  ///
  /// In en, this message translates to:
  /// **'Add your skills and the job you want, and we will pick jobs for you.'**
  String get matchThin;

  /// No description provided for @matchThinAction.
  ///
  /// In en, this message translates to:
  /// **'Fill in your profile'**
  String get matchThinAction;

  /// No description provided for @matchNone.
  ///
  /// In en, this message translates to:
  /// **'No open job fits your profile right now. New jobs come in every day.'**
  String get matchNone;

  /// No description provided for @matchHide.
  ///
  /// In en, this message translates to:
  /// **'Not interested'**
  String get matchHide;

  /// No description provided for @matchHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden. You will not see it again.'**
  String get matchHidden;

  /// No description provided for @matchScore.
  ///
  /// In en, this message translates to:
  /// **'{score}% match'**
  String matchScore(int score);

  /// No description provided for @matchWhySkills.
  ///
  /// In en, this message translates to:
  /// **'Skills that match: {count}'**
  String matchWhySkills(int count);

  /// No description provided for @matchWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Fits \"{name}\"'**
  String matchWhyTitle(String name);

  /// No description provided for @matchWhyCity.
  ///
  /// In en, this message translates to:
  /// **'In {name}'**
  String matchWhyCity(String name);

  /// No description provided for @matchWhyRemote.
  ///
  /// In en, this message translates to:
  /// **'Work from home'**
  String get matchWhyRemote;

  /// No description provided for @matchWhySalary.
  ///
  /// In en, this message translates to:
  /// **'Pays what you asked for'**
  String get matchWhySalary;

  /// No description provided for @matchWhyType.
  ///
  /// In en, this message translates to:
  /// **'{name}, as you want'**
  String matchWhyType(String name);

  /// No description provided for @matchWhyExperience.
  ///
  /// In en, this message translates to:
  /// **'Fits your experience'**
  String get matchWhyExperience;

  /// No description provided for @matchWhyBehaviour.
  ///
  /// In en, this message translates to:
  /// **'Like jobs you looked at'**
  String get matchWhyBehaviour;

  /// No description provided for @matchInvites.
  ///
  /// In en, this message translates to:
  /// **'Invitations to apply'**
  String get matchInvites;

  /// No description provided for @matchInvitesLine.
  ///
  /// In en, this message translates to:
  /// **'Employers who found your profile and want you to apply.'**
  String get matchInvitesLine;

  /// No description provided for @matchNoInvites.
  ///
  /// In en, this message translates to:
  /// **'No invitations yet'**
  String get matchNoInvites;

  /// No description provided for @matchNoInvitesBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on \"Let employers find my profile\" and keep your skills up to date.'**
  String get matchNoInvitesBody;

  /// No description provided for @matchAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get matchAccept;

  /// No description provided for @matchDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get matchDecline;

  /// No description provided for @matchStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you'**
  String get matchStatusPending;

  /// No description provided for @matchStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get matchStatusAccepted;

  /// No description provided for @matchStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get matchStatusDeclined;

  /// No description provided for @matchProfileViews.
  ///
  /// In en, this message translates to:
  /// **'Companies that opened your profile in the last {days} days: {count}'**
  String matchProfileViews(int count, int days);

  /// No description provided for @matchPicked.
  ///
  /// In en, this message translates to:
  /// **'Picked for you'**
  String get matchPicked;

  /// No description provided for @matchPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular near you'**
  String get matchPopular;

  /// No description provided for @updateForceTitle.
  ///
  /// In en, this message translates to:
  /// **'Update {siteName} to go on'**
  String updateForceTitle(String siteName);

  /// No description provided for @updateSoftTitle.
  ///
  /// In en, this message translates to:
  /// **'A new version is ready'**
  String get updateSoftTitle;

  /// No description provided for @updateMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version is ready, with fixes and new features.'**
  String get updateMessage;

  /// No description provided for @updateForceNote.
  ///
  /// In en, this message translates to:
  /// **'This version no longer works. It takes a minute.'**
  String get updateForceNote;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @updateStoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the app store. Update the app from there.'**
  String get updateStoreFailed;

  /// No description provided for @accEarnToolUse.
  ///
  /// In en, this message translates to:
  /// **'Use any free tool while logged in. Each tool pays once a day.'**
  String get accEarnToolUse;

  /// No description provided for @accEarnShareVisit.
  ///
  /// In en, this message translates to:
  /// **'Paid when someone opens a link you shared. Your own visits do not count.'**
  String get accEarnShareVisit;

  /// No description provided for @accEarnProfile.
  ///
  /// In en, this message translates to:
  /// **'Fill in every part of your profile. Pays once.'**
  String get accEarnProfile;

  /// No description provided for @accEarnFirstPost.
  ///
  /// In en, this message translates to:
  /// **'Put up your first ad or job. Pays once.'**
  String get accEarnFirstPost;

  /// No description provided for @accUseTools.
  ///
  /// In en, this message translates to:
  /// **'See tools'**
  String get accUseTools;

  /// No description provided for @accEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get accEditProfile;

  /// No description provided for @accPostNow.
  ///
  /// In en, this message translates to:
  /// **'Post now'**
  String get accPostNow;

  /// No description provided for @accUsedWeek.
  ///
  /// In en, this message translates to:
  /// **'{used} of {cap} this week'**
  String accUsedWeek(int used, int cap);

  /// No description provided for @accEarnFrom.
  ///
  /// In en, this message translates to:
  /// **'New accounts start earning coins on {date}. This keeps fake accounts out.'**
  String accEarnFrom(String date);

  /// No description provided for @accFrozenSpend.
  ///
  /// In en, this message translates to:
  /// **'Spending coins is on hold too.'**
  String get accFrozenSpend;

  /// No description provided for @accRefundedAgo.
  ///
  /// In en, this message translates to:
  /// **'Coins back for unused days · {ago}'**
  String accRefundedAgo(String ago);

  /// No description provided for @accReversedAgo.
  ///
  /// In en, this message translates to:
  /// **'Taken back by the team · {ago}'**
  String accReversedAgo(String ago);

  /// No description provided for @accRefundNote.
  ///
  /// In en, this message translates to:
  /// **'If a post goes down before its unlock ends, the unused coins come back.'**
  String get accRefundNote;

  /// No description provided for @shopPerkBoost.
  ///
  /// In en, this message translates to:
  /// **'Boosted'**
  String get shopPerkBoost;

  /// No description provided for @shopPerkBump.
  ///
  /// In en, this message translates to:
  /// **'Bumped'**
  String get shopPerkBump;

  /// No description provided for @shopPerkHighlight.
  ///
  /// In en, this message translates to:
  /// **'Highlighted'**
  String get shopPerkHighlight;

  /// No description provided for @shopPerkJob.
  ///
  /// In en, this message translates to:
  /// **'Featured job'**
  String get shopPerkJob;

  /// No description provided for @shopPerkLocalJob.
  ///
  /// In en, this message translates to:
  /// **'Featured local job'**
  String get shopPerkLocalJob;

  /// No description provided for @shopPerkExtraPost.
  ///
  /// In en, this message translates to:
  /// **'Extra free post'**
  String get shopPerkExtraPost;

  /// No description provided for @shopPerkUntil.
  ///
  /// In en, this message translates to:
  /// **'{perk}: {title} until {date}'**
  String shopPerkUntil(String perk, String title, String date);

  /// No description provided for @shopPickPost.
  ///
  /// In en, this message translates to:
  /// **'Which post?'**
  String get shopPickPost;

  /// No description provided for @shopNoPosts.
  ///
  /// In en, this message translates to:
  /// **'Nothing to put this on yet'**
  String get shopNoPosts;

  /// No description provided for @shopNoPostsBody.
  ///
  /// In en, this message translates to:
  /// **'Post first, then come back here.'**
  String get shopNoPostsBody;

  /// No description provided for @shopPickSection.
  ///
  /// In en, this message translates to:
  /// **'Which section do you want one more free post in?'**
  String get shopPickSection;

  /// No description provided for @shopSectionLeft.
  ///
  /// In en, this message translates to:
  /// **'{left, plural, =0{All {allowed} free posts used} =1{{left} of {allowed} free left} other{{left} of {allowed} free left}}'**
  String shopSectionLeft(int left, int allowed);

  /// No description provided for @shopFreeLeft.
  ///
  /// In en, this message translates to:
  /// **'Free posts left'**
  String get shopFreeLeft;

  /// No description provided for @shopDoneUntil.
  ///
  /// In en, this message translates to:
  /// **'Done. It runs until {date}.'**
  String shopDoneUntil(String date);

  /// No description provided for @shopConfirmOn.
  ///
  /// In en, this message translates to:
  /// **'For: {title}'**
  String shopConfirmOn(String title);

  /// No description provided for @perfHead.
  ///
  /// In en, this message translates to:
  /// **'Your numbers, last {days} days'**
  String perfHead(int days);

  /// No description provided for @perfLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get perfLive;

  /// No description provided for @perfViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get perfViews;

  /// No description provided for @perfChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get perfChats;

  /// No description provided for @perfAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get perfAnswered;

  /// No description provided for @perfReplyTime.
  ///
  /// In en, this message translates to:
  /// **'Usual reply time'**
  String get perfReplyTime;

  /// No description provided for @perfNumbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers shown'**
  String get perfNumbers;

  /// No description provided for @perfOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get perfOffers;

  /// No description provided for @perfSold.
  ///
  /// In en, this message translates to:
  /// **'Sold here'**
  String get perfSold;

  /// No description provided for @perfCalls.
  ///
  /// In en, this message translates to:
  /// **'Calls and WhatsApp'**
  String get perfCalls;

  /// No description provided for @perfInterested.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get perfInterested;

  /// No description provided for @perfFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get perfFilled;

  /// No description provided for @perfMin.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get perfMin;

  /// No description provided for @perfHours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get perfHours;

  /// No description provided for @perfTip.
  ///
  /// In en, this message translates to:
  /// **'People talk to you more when you answer within an hour.'**
  String get perfTip;

  /// No description provided for @gamesShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get gamesShare;

  /// No description provided for @gamesShareText.
  ///
  /// In en, this message translates to:
  /// **'Play {game} with me on {site}: {link}'**
  String gamesShareText(String game, String site, String link);

  /// No description provided for @adsStepDetailsHeadProperty.
  ///
  /// In en, this message translates to:
  /// **'Describe your property'**
  String get adsStepDetailsHeadProperty;

  /// No description provided for @adsTitleHintProperty.
  ///
  /// In en, this message translates to:
  /// **'Type, size and area, like 2 BHK flat in Baner'**
  String get adsTitleHintProperty;

  /// No description provided for @adsDescriptionHintProperty.
  ///
  /// In en, this message translates to:
  /// **'Size, floor, facing, parking, water and what is nearby'**
  String get adsDescriptionHintProperty;

  /// No description provided for @adsStepDetailsHeadService.
  ///
  /// In en, this message translates to:
  /// **'Describe your service'**
  String get adsStepDetailsHeadService;

  /// No description provided for @adsTitleHintService.
  ///
  /// In en, this message translates to:
  /// **'The service and the areas you cover'**
  String get adsTitleHintService;

  /// No description provided for @adsDescriptionHintService.
  ///
  /// In en, this message translates to:
  /// **'What you do, your experience, timings and charges'**
  String get adsDescriptionHintService;

  /// No description provided for @attrDateFrom.
  ///
  /// In en, this message translates to:
  /// **'{label} can be {date} or later.'**
  String attrDateFrom(String label, String date);

  /// No description provided for @attrDateUntil.
  ///
  /// In en, this message translates to:
  /// **'{label} can be {date} or earlier.'**
  String attrDateUntil(String label, String date);

  /// No description provided for @adsShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get adsShare;

  /// No description provided for @adsShareText.
  ///
  /// In en, this message translates to:
  /// **'{title} on {site}: {link}'**
  String adsShareText(String title, String site, String link);

  /// No description provided for @adsCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get adsCopyLink;

  /// No description provided for @adsFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get adsFilters;

  /// No description provided for @adsFiltersOn.
  ///
  /// In en, this message translates to:
  /// **'Filters ({count})'**
  String adsFiltersOn(int count);

  /// No description provided for @adsFilterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get adsFilterCategory;

  /// No description provided for @adsFilterAllIn.
  ///
  /// In en, this message translates to:
  /// **'All of {vertical}'**
  String adsFilterAllIn(String vertical);

  /// No description provided for @adsFilterPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get adsFilterPrice;

  /// No description provided for @adsFilterMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get adsFilterMin;

  /// No description provided for @adsFilterMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get adsFilterMax;

  /// No description provided for @adsFilterPostedBy.
  ///
  /// In en, this message translates to:
  /// **'Posted by'**
  String get adsFilterPostedBy;

  /// No description provided for @adsFilterPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get adsFilterPosted;

  /// No description provided for @adsFilterAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get adsFilterAnyTime;

  /// No description provided for @adsFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get adsFilterClear;

  /// No description provided for @adsFilterShow.
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get adsFilterShow;

  /// No description provided for @adsFilterRangeBad.
  ///
  /// In en, this message translates to:
  /// **'The lowest cannot be more than the highest.'**
  String get adsFilterRangeBad;

  /// No description provided for @adsFilterPickSection.
  ///
  /// In en, this message translates to:
  /// **'Pick a section above to filter by its details.'**
  String get adsFilterPickSection;

  /// No description provided for @adsMoreNear.
  ///
  /// In en, this message translates to:
  /// **'More ads near {city}'**
  String adsMoreNear(String city);

  /// No description provided for @adsMoreNearBody.
  ///
  /// In en, this message translates to:
  /// **'Nearby cities first, then the rest of India.'**
  String get adsMoreNearBody;

  /// No description provided for @adsTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get adsTakePhoto;

  /// No description provided for @adsSearchField.
  ///
  /// In en, this message translates to:
  /// **'Search {field}'**
  String adsSearchField(String field);

  /// No description provided for @adsPickerNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match. Try another spelling.'**
  String get adsPickerNoMatch;

  /// No description provided for @adsSellFaster.
  ///
  /// In en, this message translates to:
  /// **'Sell faster'**
  String get adsSellFaster;

  /// No description provided for @adsSellFasterBody.
  ///
  /// In en, this message translates to:
  /// **'Feature this ad with coins: it shows above the others for a few days.'**
  String get adsSellFasterBody;

  /// No description provided for @adsBoostWithCoins.
  ///
  /// In en, this message translates to:
  /// **'Boost with coins'**
  String get adsBoostWithCoins;

  /// No description provided for @adsYourAd.
  ///
  /// In en, this message translates to:
  /// **'Your ad'**
  String get adsYourAd;

  /// No description provided for @adsPostJobsSub.
  ///
  /// In en, this message translates to:
  /// **'For employers: hire staff'**
  String get adsPostJobsSub;

  /// No description provided for @adsPostLocalSub.
  ///
  /// In en, this message translates to:
  /// **'Daily, part-time or home work'**
  String get adsPostLocalSub;

  /// No description provided for @adsNeedEmployer.
  ///
  /// In en, this message translates to:
  /// **'Job posts need an employer account'**
  String get adsNeedEmployer;

  /// No description provided for @adsNeedEmployerBody.
  ///
  /// In en, this message translates to:
  /// **'Your account is not an employer account. Sign up with an employer account to post jobs and review applicants. For local work like drivers or helpers, post a local job instead.'**
  String get adsNeedEmployerBody;

  /// No description provided for @adsEmployerOnWeb.
  ///
  /// In en, this message translates to:
  /// **'Career jobs are posted on the website, where you also see applicants.'**
  String get adsEmployerOnWeb;

  /// No description provided for @adsOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Open the website'**
  String get adsOpenWebsite;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['bn', 'en', 'gu', 'hi', 'kn', 'ml', 'mr', 'pa', 'ta', 'te', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'hi':
      {
        switch (locale.scriptCode) {
          case 'Latn':
            return AppLocalizationsHiLatn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'pa':
      return AppLocalizationsPa();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
