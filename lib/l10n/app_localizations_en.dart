// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonBack => 'Back';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonLogIn => 'Log in';

  @override
  String get commonCreateAccount => 'Create account';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String get commonGoHome => 'Go home';

  @override
  String get commonShowAll => 'Show all';

  @override
  String get commonVerified => 'Verified';

  @override
  String get commonVerify => 'Verify';

  @override
  String get commonSomethingWrong => 'Something went wrong on our side';

  @override
  String get commonNotFound => 'Not found';

  @override
  String get commonOffline => 'You are offline';

  @override
  String get commonCouldNotLoad => 'Could not load this';

  @override
  String get commonLoadMoreFailed => 'Could not load more. Try again';

  @override
  String get commonPageNotFound => 'Page not found';

  @override
  String get commonPageNotFoundBody => 'This link may be old or mistyped.';

  @override
  String get commonMaintenance => 'We will be back in a few minutes.';

  @override
  String get apiUploadFailed => 'The upload failed. Try again.';

  @override
  String get apiFileLoadFailed => 'The file could not be loaded. Try again.';

  @override
  String get apiTimeout => 'The server took too long. Try again.';

  @override
  String get apiNoConnection => 'Could not reach the server. Check your connection.';

  @override
  String get fmtJustNow => 'just now';

  @override
  String fmtMinAgo(int n) {
    return '$n min ago';
  }

  @override
  String fmtHoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String fmtDaysAgo(int n) {
    return '$n d ago';
  }

  @override
  String get fmtMonths => 'Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec';

  @override
  String get fmtFresher => 'Fresher';

  @override
  String fmtYearsPlus(int n) {
    return '$n+ yrs';
  }

  @override
  String fmtYears(int n) {
    return '$n yrs';
  }

  @override
  String fmtYearsRange(int min, int max) {
    return '$min–$max yrs';
  }

  @override
  String valEnter(String label) {
    return 'Enter $label.';
  }

  @override
  String valMinChars(String label, int min) {
    return '$label needs at least $min characters.';
  }

  @override
  String valMaxChars(String label, int max) {
    return '$label can be at most $max characters.';
  }

  @override
  String get valYourName => 'your name';

  @override
  String get valEmailEmpty => 'Enter your email.';

  @override
  String get valEmailLong => 'This email is too long.';

  @override
  String get valEmailBad => 'Enter a valid email, like name@example.com.';

  @override
  String get valPhoneEmpty => 'Enter your mobile number.';

  @override
  String valPhoneBad(String example) {
    return 'Enter a valid mobile number, like $example.';
  }

  @override
  String get valPasswordEmpty => 'Enter a password.';

  @override
  String valPasswordMin(int n) {
    return 'Use at least $n characters.';
  }

  @override
  String valPasswordMax(int n) {
    return 'Use at most $n characters.';
  }

  @override
  String get valPasswordRepeat => 'Use a mix of characters, not one repeated.';

  @override
  String get valLoginPasswordEmpty => 'Enter your password.';

  @override
  String get valLoginWrong => 'Wrong email, mobile number or password.';

  @override
  String get valIdentifierEmpty => 'Enter your email or mobile number.';

  @override
  String get valIdentifierLong => 'Your email or mobile number can be at most 254 characters.';

  @override
  String get valOtpEmpty => 'Enter the code.';

  @override
  String valOtpBad(int n) {
    return 'Enter the $n-digit code.';
  }

  @override
  String attrAsText(String label) {
    return 'Enter $label as text.';
  }

  @override
  String attrAsNumber(String label) {
    return 'Enter $label as a number.';
  }

  @override
  String attrAsYear(String label, int year) {
    return 'Enter $label as a year, like $year.';
  }

  @override
  String attrAsRange(String label) {
    return 'Enter $label as from and to.';
  }

  @override
  String attrAsNumbers(String label) {
    return 'Enter $label as numbers.';
  }

  @override
  String attrFromMoreThanTo(String label) {
    return 'In $label, \"from\" cannot be more than \"to\".';
  }

  @override
  String attrPickOne(String label) {
    return 'Pick one of the options for $label.';
  }

  @override
  String attrPickListed(String label) {
    return 'Pick only listed options for $label.';
  }

  @override
  String attrYesNo(String label) {
    return 'Choose yes or no for $label.';
  }

  @override
  String attrAsDate(String label) {
    return 'Enter $label as a date.';
  }

  @override
  String attrPick(String label) {
    return 'Pick $label.';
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
  String get accountNotSignedIn => 'You are not signed in';

  @override
  String get accountSignInPitch => 'Sign in to apply, save ads and chat.';

  @override
  String get accountMyApplications => 'My applications';

  @override
  String get accountSavedJobs => 'Saved jobs';

  @override
  String get accountSavedAds => 'Saved ads';

  @override
  String get accountMyAds => 'My ads';

  @override
  String get accountMyLocalJobs => 'My local jobs';

  @override
  String get accountHelp => 'Help and support';

  @override
  String get accountSafety => 'Safety tips';

  @override
  String get accountDisclaimer => 'Disclaimer and sources';

  @override
  String get accountPrivacyPolicy => 'Privacy policy';

  @override
  String get accountTerms => 'Terms and conditions';

  @override
  String get accountProfile => 'Profile';

  @override
  String get accountRewards => 'Coins and rewards';

  @override
  String get accountContact => 'Phone and email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountSessions => 'Where you are logged in';

  @override
  String get accountNotifications => 'Notifications';

  @override
  String get accountPrivacy => 'Privacy';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountSignOutQ => 'Sign out?';

  @override
  String get accountSignOutBody => 'You can sign in again any time.';

  @override
  String get accountSignedOut => 'Signed out';

  @override
  String get accountAppearance => 'Appearance';

  @override
  String get accountThemeAuto => 'Auto';

  @override
  String get accountThemeLight => 'Light';

  @override
  String get accountThemeDark => 'Dark';

  @override
  String get accountLanguage => 'Language';

  @override
  String get accountLanguageSystem => 'Auto';

  @override
  String accountUnreadTooltip(int count) {
    return 'Account, $count unread notifications';
  }

  @override
  String get pushTitle => 'Notifications on this device';

  @override
  String get pushOffBody => 'Get a pop-up here for new messages, applications and alerts, even when the app is closed.';

  @override
  String get pushOnBody => 'On. This device shows a pop-up for every topic ticked under App.';

  @override
  String get pushTurnOn => 'Turn on';

  @override
  String get pushTurnOff => 'Turn off';

  @override
  String get pushBlocked => 'Notifications from QuikJob are blocked on this phone. Allow them in the phone settings.';

  @override
  String get pushOpenSettings => 'Open phone settings';

  @override
  String get pushFailed => 'Couldn\'t change this. Check your connection and try again.';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifLoginTitle => 'Log in to see your notifications';

  @override
  String get notifEmptyBody => 'Updates on your ads, local jobs, applications, offers and coins show up here.';

  @override
  String get notifNothingUnread => 'Nothing unread';

  @override
  String get notifReadEverything => 'You have read everything.';

  @override
  String get notifEmptyTitle => 'No notifications yet';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get notifSettings => 'Notification settings';

  @override
  String notifUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String get notifAll => 'All';

  @override
  String get notifUnread => 'Unread';

  @override
  String get notifToday => 'Today';

  @override
  String get notifEarlier => 'Earlier';

  @override
  String attrAtLeast(String label, String value) {
    return '$label must be at least $value.';
  }

  @override
  String attrAtMost(String label, String value) {
    return '$label can be at most $value.';
  }

  @override
  String maintTitle(String siteName) {
    return '$siteName is being updated';
  }

  @override
  String get adsBuySellRent => 'Buy, sell and rent';

  @override
  String get adsSearchHint => 'Search cars, phones, flats…';

  @override
  String get adsClearSearch => 'Clear search';

  @override
  String adsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ads', one: '1 ad');
    return '$_temp0';
  }

  @override
  String get adsNoMatch => 'No ads match';

  @override
  String get adsNoMatchBody => 'Try another search or fewer filters.';

  @override
  String get adsSold => 'Sold';

  @override
  String adsPostedViews(String ago, int views) {
    return 'Posted $ago · $views views';
  }

  @override
  String get adsKeyDetails => 'Key details';

  @override
  String get adsDescription => 'Description';

  @override
  String get adsSeller => 'Seller';

  @override
  String get adsSafetyTip =>
      'Stay safe: meet in a public place and check the item before paying. Never pay a token amount online to someone you have not met.';

  @override
  String get adsSimilar => 'Similar ads';

  @override
  String adsPhotoOf(int n, int total) {
    return 'Photo $n of $total';
  }

  @override
  String adsMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String adsLiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count live ads', one: '1 live ad');
    return '$_temp0';
  }

  @override
  String get adsPhoneVerified => 'Phone verified';

  @override
  String get adsSavedMsg => 'Saved';

  @override
  String get adsNoNumber => 'This seller has not shared a number. Chat with them instead.';

  @override
  String adsCallNumber(String phone) {
    return 'Call $phone';
  }

  @override
  String get adsRemoveFromSaved => 'Remove from saved';

  @override
  String get adsCall => 'Call';

  @override
  String get adsChat => 'Chat';

  @override
  String adsMyAdsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ads', one: '1 ad');
    return '$_temp0 · manage, renew and mark sold';
  }

  @override
  String get adsMyAdsIntro => 'Post, manage and renew your ads';

  @override
  String adsExpiresSoon(String title) {
    return '\"$title\" expires soon';
  }

  @override
  String get adsRenewToKeep => 'Renew it free to keep it listed.';

  @override
  String get adsPostAnAd => 'Post an ad';

  @override
  String get adsNothingHere => 'Nothing here';

  @override
  String get adsNoneYet => 'You haven\'t posted an ad yet';

  @override
  String get adsSoldEmpty => 'Ads you mark as sold show up here.';

  @override
  String get adsStatusEmpty => 'No ads with this status. Pick another tab.';

  @override
  String get adsNoneYetBody => 'Post an ad: it is free and takes a minute.';

  @override
  String get adsShowAll => 'Show all ads';

  @override
  String get adsActPublish => 'Publish';

  @override
  String get adsActPublishDone => 'Sent. It goes live after the quick check.';

  @override
  String get adsActRenew => 'Renew free';

  @override
  String get adsActRenewDone => 'Renewed.';

  @override
  String get adsActSold => 'Mark as sold';

  @override
  String get adsActSoldDone => 'Marked as sold.';

  @override
  String get adsActRented => 'Mark as rented';

  @override
  String get adsActRentedDone => 'Marked as rented.';

  @override
  String get adsActPause => 'Hide for now';

  @override
  String get adsActPauseDone => 'Hidden. Only you can see it.';

  @override
  String get adsActResume => 'Show again';

  @override
  String get adsActResumeDone => 'Visible again.';

  @override
  String get adsActDeleteDone => 'Deleted.';

  @override
  String get adsDeleteQ => 'Delete this ad?';

  @override
  String get adsDeleteBody => 'It is removed for buyers at once and can\'t be brought back. A deleted ad still counts towards your free ads.';

  @override
  String get adsKeepIt => 'Keep it';

  @override
  String get adsDeleteAd => 'Delete ad';

  @override
  String get adsMarkSoldQ => 'Mark as sold?';

  @override
  String get adsMarkRentedQ => 'Mark as rented?';

  @override
  String get adsSoldWhere => 'Where did it go? This helps us show you better buyers next time.';

  @override
  String adsEditToFix(String problems) {
    return '$problems Edit the ad to fix it.';
  }

  @override
  String get adsNoCity => 'No city yet';

  @override
  String adsPostedAgo(String ago) {
    return 'posted $ago';
  }

  @override
  String adsCreatedAgo(String ago) {
    return 'created $ago';
  }

  @override
  String adsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count views', one: '1 view');
    return '$_temp0';
  }

  @override
  String adsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count chats', one: '1 chat');
    return '$_temp0';
  }

  @override
  String adsSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saves', one: '1 save');
    return '$_temp0';
  }

  @override
  String get adsExpiresToday => 'Expires today';

  @override
  String adsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Expires in $count days', one: 'Expires in 1 day');
    return '$_temp0';
  }

  @override
  String adsLiveForDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Live for $count more days', one: 'Live for 1 more day');
    return '$_temp0';
  }

  @override
  String get adsRemovedByTeam => 'Removed by our team.';

  @override
  String get adsFixAndPublish => 'Fix it and publish again.';

  @override
  String get adsPendingNote => 'Our team checks new ads quickly. We tell you when it is live.';

  @override
  String get adsEdit => 'Edit';

  @override
  String get adsPickCategory => 'Pick a category.';

  @override
  String get adsLabelTitle => 'the ad title';

  @override
  String get adsLabelDescription => 'the description';

  @override
  String get adsPhotosUploading => 'Wait for the photos to finish uploading.';

  @override
  String get adsPhotosFailed => 'Remove the photos that failed to upload, or add them again.';

  @override
  String adsPhotosMax(int max) {
    return 'Add at most $max photos.';
  }

  @override
  String adsPhotosMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Add at least $count photos.', one: 'Add at least 1 photo.');
    return '$_temp0';
  }

  @override
  String get adsEnterPrice => 'Enter the price.';

  @override
  String get adsPickCity => 'Pick a city from the list.';

  @override
  String get adsStepCategory => 'Category';

  @override
  String get adsStepCategoryHead => 'What are you posting?';

  @override
  String get adsStepDetails => 'Details';

  @override
  String get adsStepDetailsHead => 'Describe what you are selling';

  @override
  String get adsStepPhotos => 'Photos';

  @override
  String get adsAddPhotos => 'Add photos';

  @override
  String get adsStepPrice => 'Price & place';

  @override
  String get adsStepPriceHead => 'Set a price and place';

  @override
  String get adsStepReview => 'Review';

  @override
  String get adsStepReviewHead => 'Check your ad';

  @override
  String get adsPostFree => 'Post a free ad';

  @override
  String get adsEditYourAd => 'Edit your ad';

  @override
  String get adsFieldsFailed => 'The fields for this category could not be loaded. Check your connection and try again.';

  @override
  String get adsFieldsLoading => 'Loading the fields for this category…';

  @override
  String get adsPhotosOpenFailed => 'Could not open your photos. Try again.';

  @override
  String adsPhotosUpTo(int max) {
    return 'An ad takes up to $max photos.';
  }

  @override
  String adsPhotoWrongType(String file, String types) {
    return '$file: use a $types photo.';
  }

  @override
  String adsPhotoTooBig(String file, int mb) {
    return '$file: a photo can be at most $mb MB.';
  }

  @override
  String get adsFileEmpty => 'The file is empty.';

  @override
  String get adsSetCover => 'Set as the cover photo.';

  @override
  String adsMovedTo(int n) {
    return 'Moved to position $n.';
  }

  @override
  String adsStepOf(int n, int total, String name) {
    return 'Step $n of $total: $name';
  }

  @override
  String adsStepShort(int n, int total, String name) {
    return 'Step $n of $total · $name';
  }

  @override
  String get adsTakesMinute => 'Takes about a minute';

  @override
  String get adsLimitHit => 'You have reached your free ad limit';

  @override
  String get adsPleaseCheck => 'Please check your ad';

  @override
  String get adsGoToMyAds => 'Go to my ads';

  @override
  String get adsSaveChanges => 'Save changes';

  @override
  String get adsSaveDraft => 'Save as draft';

  @override
  String get adsPublishAd => 'Publish ad';

  @override
  String get adsContinue => 'Continue';

  @override
  String get adsChange => 'Change';

  @override
  String get adsChangeCategory => 'Change category';

  @override
  String get adsTitleLabel => 'Ad title *';

  @override
  String get adsTitleHint => 'Brand, model and the one thing buyers look for';

  @override
  String get adsCheckConnection => 'Check your connection, then try again.';

  @override
  String get adsFieldsFailedTitle => 'The fields for this category could not be loaded';

  @override
  String get adsDetailsLoading => 'Loading the details for this category…';

  @override
  String get adsDescriptionLabel => 'Description *';

  @override
  String get adsDescriptionHint => 'Condition, age, what is included, why you are selling';

  @override
  String get adsDescriptionHelp => 'Don\'t add phone numbers: buyers reach you safely through chat.';

  @override
  String adsDescriptionHelpMin(int min) {
    return 'At least $min characters. Don\'t add phone numbers: buyers reach you safely through chat.';
  }

  @override
  String adsPhotosIntro(int max) {
    return 'Add up to $max photos. The first photo is the cover.';
  }

  @override
  String adsPhotosIntroMin(int max, int min) {
    return 'Add up to $max photos, at least $min. The first photo is the cover.';
  }

  @override
  String adsAddPhotosSemantics(int count, int max) {
    return 'Add photos, $count of $max added';
  }

  @override
  String adsPhotosAdded(int count, int max) {
    return '$count/$max added';
  }

  @override
  String adsPhotosRules(String types, int mb) {
    return '$types · up to $mb MB each. Use the arrows to reorder; the first photo is the cover.';
  }

  @override
  String get adsPrice => 'Price';

  @override
  String get adsAmountLabel => 'Amount *';

  @override
  String get adsPriceIsFor => 'Price is for';

  @override
  String get adsYouAre => 'You are';

  @override
  String get adsYouAreHint => 'Optional. Left empty, we use your account type.';

  @override
  String get adsCity => 'City';

  @override
  String get adsCityHint => 'Type your city';

  @override
  String get adsLocality => 'Area or locality';

  @override
  String get adsLocalityHint => 'Optional, e.g. your area';

  @override
  String get adsAreaNote => 'Buyers see the area, never your exact address.';

  @override
  String get adsYes => 'Yes';

  @override
  String get adsNo => 'No';

  @override
  String get adsTitle => 'Title';

  @override
  String get adsPlace => 'Place';

  @override
  String get adsNoneYetShort => 'None yet';

  @override
  String adsPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count photos', one: '1 photo');
    return '$_temp0';
  }

  @override
  String get adsAutoPublishNote => 'Most ads go live at once; some are checked by our team first.';

  @override
  String get adsReviewNote => 'Our team checks every ad first, usually within 30 minutes.';

  @override
  String adsCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count categories', one: '1 category');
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
    return '$name, uploading';
  }

  @override
  String adsPhotoFailed(String name, String error) {
    return '$name, failed: $error';
  }

  @override
  String get adsUploadFailed => 'Upload failed';

  @override
  String get adsCover => 'Cover';

  @override
  String get adsUploading => 'Uploading';

  @override
  String adsRemovePhoto(int n) {
    return 'Remove photo $n';
  }

  @override
  String adsMovePhotoEarlier(int n) {
    return 'Move photo $n earlier';
  }

  @override
  String adsMakeCover(int n) {
    return 'Make photo $n the cover';
  }

  @override
  String adsMovePhotoLater(int n) {
    return 'Move photo $n later';
  }

  @override
  String get adsDoneDraft => 'Saved as a draft';

  @override
  String get adsDoneChangesLive => 'Your changes are live';

  @override
  String get adsDoneLive => 'Your ad is live';

  @override
  String get adsDoneChangesReview => 'Your changes are in review';

  @override
  String get adsDoneReview => 'Your ad is in review';

  @override
  String adsDoneDraftBody(String title) {
    return '\"$title\" is saved. Publish it from My ads when you are ready.';
  }

  @override
  String adsDoneLiveBody(String title) {
    return '\"$title\" is now visible to buyers.';
  }

  @override
  String adsDoneReviewBody(String title) {
    return '\"$title\" goes live after a quick check. We will let you know.';
  }

  @override
  String get adsDoneSaved => 'Saved';

  @override
  String get adsDonePassed => 'Passed';

  @override
  String get adsDoneAfterPublish => 'After you publish';

  @override
  String get adsDoneWithin30 => 'Usually within 30 minutes';

  @override
  String get adsDoneLiveStep => 'Live';

  @override
  String get adsDoneBuyersSee => 'Buyers can see it';

  @override
  String get adsDoneThenBuyersSee => 'Then buyers can see it';

  @override
  String get adsSeeYourAd => 'See your ad';

  @override
  String get adsPostAnother => 'Post another ad';

  @override
  String get savedRemoved => 'Removed from saved';

  @override
  String get savedTabAds => 'Ads';

  @override
  String get savedTabJobs => 'Jobs';

  @override
  String savedAdsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saved ads', one: '1 saved ad');
    return '$_temp0';
  }

  @override
  String savedJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saved jobs', one: '1 saved job');
    return '$_temp0';
  }

  @override
  String get savedTitle => 'Saved';

  @override
  String savedRemoveItem(String title) {
    return 'Remove $title from saved';
  }

  @override
  String get savedNoAds => 'No saved ads yet';

  @override
  String get savedNoAdsBody => 'Tap the heart on any ad to keep it here and come back to it later.';

  @override
  String get savedBrowseAds => 'Browse ads';

  @override
  String get savedNoJobs => 'No saved jobs yet';

  @override
  String get savedNoJobsBody => 'Save jobs to compare them and apply later.';

  @override
  String get savedFindJobs => 'Find jobs';

  @override
  String get ljPayOnDiscussion => 'Pay on discussion';

  @override
  String get ljVerifiedNumber => 'Verified number';

  @override
  String get ljUrgent => 'Urgent';

  @override
  String get ljEnterAmount => 'Enter an amount.';

  @override
  String get ljWholeAmounts => 'Use whole amounts.';

  @override
  String ljTooSmall(int n) {
    return 'Too small: expected number to be >=$n';
  }

  @override
  String ljTooBig(int n) {
    return 'Too big: expected number to be <=$n';
  }

  @override
  String ljWriteAtLeast(int n) {
    return 'Write at least $n characters.';
  }

  @override
  String get ljPickKind => 'Pick the kind of work.';

  @override
  String get ljLabelTitle => 'the title';

  @override
  String get ljLabelDescription => 'the description';

  @override
  String get ljLabelPosterName => 'the employer or shop name';

  @override
  String get ljEnterOpenings => 'Enter the number of openings.';

  @override
  String ljMaxOpenings(int n) {
    return 'Use at most $n openings.';
  }

  @override
  String get ljLowestPayToo => 'Enter the lowest pay too, or leave both empty.';

  @override
  String get ljHighestBelowLowest => 'The highest pay cannot be less than the lowest.';

  @override
  String get ljPickCity => 'Pick a city from the list.';

  @override
  String get ljListIntro => 'Daily and monthly work near you. Call, WhatsApp or show interest in one tap.';

  @override
  String get ljSearchHint => 'Driver, cook, delivery, security';

  @override
  String get ljClearSearch => 'Clear search';

  @override
  String ljCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count local jobs', one: '1 local job');
    return '$_temp0';
  }

  @override
  String get ljNoMatch => 'No local jobs match';

  @override
  String ljNothingFor(String query) {
    return 'Nothing for \"$query\". Try a shorter word or fewer filters.';
  }

  @override
  String get ljTryFewerFilters => 'Try fewer filters or another city.';

  @override
  String get ljReportJob => 'Report this job';

  @override
  String get ljReportThanks => 'Thanks. Our team checks reported jobs and removes the ones that break the rules.';

  @override
  String get ljErrNotOpen => 'This job is not open any more. See the similar jobs below.';

  @override
  String get ljErrNoNumber => 'This poster has not shared a number. Tap \"I am interested\" and they can call you.';

  @override
  String get ljErrAlreadyInterested => 'You already showed interest. The poster has your number.';

  @override
  String get ljErrForbidden => 'Your account cannot do this right now. Contact support if this looks wrong.';

  @override
  String get ljFactPaid => 'Paid';

  @override
  String get ljFactShift => 'Shift';

  @override
  String get ljFactWorkers => 'Workers';

  @override
  String get ljFactOpenings => 'Openings';

  @override
  String get ljFactStarts => 'Starts';

  @override
  String ljOwnerNote(String status) {
    return 'This is your post ($status). Workers see it like this.';
  }

  @override
  String ljStaffPreview(String status) {
    return 'Staff preview: $status. This post is not public.';
  }

  @override
  String get ljFilled => 'Filled. The poster is not taking calls for it any more.';

  @override
  String ljFilledOn(String date) {
    return 'Filled on $date. The poster is not taking calls for it any more.';
  }

  @override
  String ljPostIsStatus(String status) {
    return 'This post is $status. The poster is not taking calls for it any more.';
  }

  @override
  String ljPostedAgo(String ago) {
    return 'Posted $ago';
  }

  @override
  String ljViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count views', one: '1 view');
    return '$_temp0';
  }

  @override
  String get ljAboutWorker => 'About the worker';

  @override
  String get ljAboutWork => 'About the work';

  @override
  String get ljLocation => 'Location';

  @override
  String ljPlaceAddressOnCall(String place) {
    return '$place · the exact address is shared on the call';
  }

  @override
  String get ljPostedBy => 'Posted by';

  @override
  String get ljMobileVerified => 'Mobile verified';

  @override
  String get ljMobileNotVerified => 'Mobile not verified';

  @override
  String ljMemberSince(int year) {
    return 'Member since $year';
  }

  @override
  String ljLivePosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count live posts', one: '1 live post');
    return '$_temp0';
  }

  @override
  String ljOpenUntil(String date) {
    return 'Open until $date';
  }

  @override
  String ljStaySafe(String site) {
    return 'Stay safe: meet at the workplace in daylight. Never pay a fee, deposit or uniform charge to get a job. $site never asks for an OTP.';
  }

  @override
  String get ljSimilarNear => 'Similar jobs near you';

  @override
  String ljCouldNotOpenDialer(String phone) {
    return 'Could not open the dialer. The number is $phone';
  }

  @override
  String ljCouldNotOpenWhatsapp(String phone) {
    return 'Could not open WhatsApp. The number is $phone';
  }

  @override
  String ljInterestSent(String name) {
    return '$name has your number now. Most posters call within a day.';
  }

  @override
  String ljNumberHidden(String masked) {
    return 'Number is hidden: $masked';
  }

  @override
  String ljPosterNumber(String phone) {
    return 'Poster\'s number: $phone';
  }

  @override
  String get ljChatPoster => 'Chat with the poster';

  @override
  String get ljSent => 'Sent';

  @override
  String get ljInterested => 'Interested';

  @override
  String get ljIAmInterested => 'I am interested';

  @override
  String ljInterestBody(String name) {
    return '$name gets your name and mobile number and can call you.';
  }

  @override
  String get ljInterestLineLabel => 'A line for the poster (optional)';

  @override
  String get ljInterestLineHint => 'E.g. I have 2 years of experience and live nearby. I can start tomorrow.';

  @override
  String get ljNeverPay => 'Never pay a fee or deposit to get a job.';

  @override
  String get ljSend => 'Send';

  @override
  String get ljSending => 'Sending';

  @override
  String get ljPickReason => 'Pick a reason.';

  @override
  String get ljTellWhatWrong => 'Tell us what is wrong.';

  @override
  String get ljReportAnonymous => 'The poster is not told who reported.';

  @override
  String get ljWhatWrong => 'What is wrong?';

  @override
  String get ljAnythingElse => 'Anything else (optional)';

  @override
  String get ljSendReport => 'Send report';

  @override
  String ljChooseLabel(String label) {
    return 'Choose $label';
  }

  @override
  String get ljYes => 'Yes';

  @override
  String get ljNo => 'No';

  @override
  String get ljFrom => 'From';

  @override
  String get ljTo => 'To';

  @override
  String get ljPickDate => 'Pick a date';

  @override
  String ljEgYear(int year) {
    return 'e.g. $year';
  }

  @override
  String ljPickLabel(String label) {
    return 'Pick $label';
  }

  @override
  String ljPlaceChange(String label, String place) {
    return '$label: $place. Change';
  }

  @override
  String get ljPick => 'Pick';

  @override
  String get ljChange => 'Change';

  @override
  String get ljNoPlaceMatch => 'No match';

  @override
  String get ljKeepTyping => 'Keep typing, or try another spelling.';

  @override
  String get ljCheckForm => 'Please check the form';

  @override
  String get ljStepKind => 'Kaam';

  @override
  String get ljStepKindHead => 'What kind of work?';

  @override
  String get ljStepDetails => 'Details';

  @override
  String get ljStepDetailsHead => 'Describe the work';

  @override
  String get ljStepPay => 'Pay & place';

  @override
  String get ljStepPayHead => 'Pay and place';

  @override
  String get ljStepReview => 'Check';

  @override
  String get ljStepReviewHead => 'Check your post';

  @override
  String ljStepOf(int n, int total, String name) {
    return 'Step $n of $total: $name';
  }

  @override
  String ljStepLine(int n, int total, String name) {
    return 'Step $n of $total · $name';
  }

  @override
  String get ljFreeMinute => 'Free, takes about a minute';

  @override
  String get ljPostTitle => 'Post a local job';

  @override
  String get ljEditTitle => 'Edit your post';

  @override
  String get ljFieldsFailedLong => 'The questions for this kind of work could not be loaded. Check your connection and try again.';

  @override
  String get ljFieldsLoading => 'Loading the questions for this kind of work…';

  @override
  String get ljFieldsFailed => 'The questions for this kind of work could not be loaded';

  @override
  String get ljCheckConnection => 'Check your connection, then try again.';

  @override
  String get ljLimitHit => 'You have used your free posts';

  @override
  String get ljCheckPost => 'Please check your post';

  @override
  String get ljGoMyPosts => 'Go to my posts';

  @override
  String get ljSaveChanges => 'Save changes';

  @override
  String get ljSaveDraft => 'Save as draft';

  @override
  String get ljPostJob => 'Post job';

  @override
  String get ljContinue => 'Continue';

  @override
  String get ljPostingBecause => 'I am posting because *';

  @override
  String get ljNeedWorker => 'I need a worker';

  @override
  String get ljNeedWork => 'I need work';

  @override
  String get ljKindRequired => 'Kind of work *';

  @override
  String get ljJobTitleLabel => 'Job title *';

  @override
  String get ljTitleHintSeek => 'e.g. Experienced driver looking for full-time work';

  @override
  String get ljTitleHintHire => 'e.g. Delivery partner with own bike';

  @override
  String get ljNameLabelSeek => 'Your name *';

  @override
  String get ljNameLabelHire => 'Your name or shop name *';

  @override
  String get ljNameHintSeek => 'e.g. Ramesh Kumar';

  @override
  String get ljNameHintHire => 'e.g. Shree Retail Mart';

  @override
  String get ljTiming => 'Timing';

  @override
  String get ljHowManySeek => 'How many workers (you and your team)?';

  @override
  String get ljHowManyHire => 'How many people?';

  @override
  String ljUpTo(int n) {
    return 'Up to $n';
  }

  @override
  String get ljStartSeek => 'Free to start from (optional)';

  @override
  String get ljStartHire => 'Work starts on (optional)';

  @override
  String get ljClearDate => 'Clear the date';

  @override
  String get ljUrgentSeek => 'Urgent: I can start at once';

  @override
  String get ljUrgentHire => 'Urgent: I need someone today or tomorrow';

  @override
  String get ljDescriptionLabel => 'Description *';

  @override
  String get ljDescHintSeek => 'Your experience, the areas you can work in, when you are free…';

  @override
  String get ljDescHintHire => 'What the work is, timing, pay day, what you provide (meals, stay)…';

  @override
  String ljAtLeastChars(int n) {
    return 'At least $n characters.';
  }

  @override
  String get ljNoPhoneInDesc => 'Don\'t add phone numbers: people reach you safely through the Call and WhatsApp buttons.';

  @override
  String get ljPayExpect => 'Pay you expect';

  @override
  String get ljPay => 'Pay';

  @override
  String get ljUpToOptional => 'Up to (optional)';

  @override
  String ljPayHintSeek(String preview) {
    return '$preview. Leave both empty for \"pay on discussion\".';
  }

  @override
  String ljPayHintHire(String preview) {
    return '$preview. Leave both empty for \"pay on discussion\", but posts with clear pay get more calls.';
  }

  @override
  String get ljCity => 'City';

  @override
  String get ljTypeCity => 'Type your city';

  @override
  String get ljLocality => 'Area or locality';

  @override
  String get ljLocalityHint => 'Optional, e.g. your area';

  @override
  String get ljPrivacyNote => 'People see the area, never your exact address. Your number stays hidden until a signed-in person taps Call.';

  @override
  String get ljRowPosting => 'Posting';

  @override
  String get ljRowKind => 'Kind of work';

  @override
  String get ljRowTitle => 'Title';

  @override
  String get ljRowName => 'Name';

  @override
  String get ljRowEmployer => 'Employer';

  @override
  String get ljRowPlace => 'Place';

  @override
  String get ljRowDescription => 'Description';

  @override
  String ljFreePosts(int count, int days) {
    return 'You can post $count jobs free every $days days.';
  }

  @override
  String get ljAutoPublish => 'Most posts go live at once; some are checked first.';

  @override
  String get ljTeamChecks => 'Our team checks every post first, usually within 30 minutes.';

  @override
  String get ljAddMobileFirst => 'Add a mobile number to your account first';

  @override
  String get ljAddMobileBody => 'Workers call you on it. You can fill the form and save a draft now, then send it once your number is added.';

  @override
  String get ljAddNumber => 'Add your number';

  @override
  String get ljDoneDraft => 'Saved as a draft';

  @override
  String get ljDoneChangesLive => 'Your changes are live';

  @override
  String get ljDoneLive => 'Your job is live';

  @override
  String get ljDoneChangesReview => 'Your changes are in review';

  @override
  String get ljDoneReview => 'Job sent for review';

  @override
  String ljDoneDraftBody(String title) {
    return '\"$title\" is saved. Send it from My posts when you are ready.';
  }

  @override
  String ljDoneLiveBody(String title) {
    return '\"$title\" is live. People nearby can call or WhatsApp you now.';
  }

  @override
  String ljDoneReviewBody(String title) {
    return '\"$title\" goes live after a quick check, usually within 30 minutes.';
  }

  @override
  String get ljJustNow => 'Just now';

  @override
  String get ljQuickCheck => 'Quick check by our team';

  @override
  String get ljPassed => 'Passed';

  @override
  String get ljAfterSend => 'After you send it';

  @override
  String get ljAbout30 => 'About 30 minutes';

  @override
  String get ljLiveCanCall => 'Live: people can call you';

  @override
  String get ljNow => 'Now';

  @override
  String get ljWeWillTell => 'We will let you know';

  @override
  String get ljMyPosts => 'My posts';

  @override
  String get ljSeeInReview => 'See posts in review';

  @override
  String get ljSeeYourPost => 'See your post';

  @override
  String get ljPreviewPost => 'Preview your post';

  @override
  String get ljPostAnother => 'Post another job';

  @override
  String get ljEmptyActive => 'No live posts right now.';

  @override
  String get ljEmptyPending => 'Nothing waiting for review. New posts show here while our team checks them.';

  @override
  String get ljEmptyDraft => 'No drafts.';

  @override
  String get ljEmptyClosed => 'Posts you mark as filled show up here.';

  @override
  String get ljEmptyExpired => 'No expired posts.';

  @override
  String get ljEmptyRejected => 'Nothing was turned down.';

  @override
  String get ljEmptyRemoved => 'Nothing was removed.';

  @override
  String ljMyIntroCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts · workers and staff you are hiring nearby',
      one: '1 post · workers and staff you are hiring nearby',
    );
    return '$_temp0';
  }

  @override
  String get ljMyIntro => 'Daily work and staff you are hiring nearby';

  @override
  String ljInReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count posts in review', one: '1 post in review');
    return '$_temp0';
  }

  @override
  String get ljInReviewBody => 'Usually live within 30 minutes. We check the pay and details so workers stay safe.';

  @override
  String get ljMyLocalPosts => 'My local posts';

  @override
  String get ljNothingHere => 'Nothing here';

  @override
  String get ljNotPostedYet => 'You haven\'t posted a job yet';

  @override
  String get ljPickAnotherTab => 'Pick another tab.';

  @override
  String get ljPostFreePitch => 'Post a local job free. People nearby call or WhatsApp you directly.';

  @override
  String get ljShowAllPosts => 'Show all posts';

  @override
  String get ljActSubmit => 'Send for review';

  @override
  String get ljActSubmitDone => 'Sent. It goes live after a quick check.';

  @override
  String get ljActRenew => 'Renew free';

  @override
  String get ljActRenewDone => 'Renewed.';

  @override
  String get ljActClose => 'Mark as filled';

  @override
  String get ljActCloseDone => 'Closed. Workers see it is filled.';

  @override
  String get ljActDeleteDone => 'Deleted.';

  @override
  String get ljCloseQ => 'Mark this job as filled?';

  @override
  String get ljCloseBody =>
      'It stops showing in search and workers see it is filled. Your number is no longer shown. You can renew it later if you need someone again.';

  @override
  String get ljNotYet => 'Not yet';

  @override
  String get ljDeleteQ => 'Delete this post?';

  @override
  String get ljDeleteBody => 'It is removed for workers at once and can\'t be brought back. A deleted post still counts towards your free posts.';

  @override
  String get ljKeepIt => 'Keep it';

  @override
  String get ljDeletePost => 'Delete post';

  @override
  String get ljEditToFix => 'Edit the post to fix it.';

  @override
  String get ljNoCityYet => 'No city yet';

  @override
  String ljPlacePosted(String place, String ago) {
    return '$place · posted $ago';
  }

  @override
  String ljContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count calls and WhatsApps', one: '1 call or WhatsApp');
    return '$_temp0';
  }

  @override
  String ljInterestedCount(int count) {
    return '$count interested';
  }

  @override
  String ljSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count saves', one: '1 save');
    return '$_temp0';
  }

  @override
  String get ljExpiresToday => 'Expires today';

  @override
  String ljExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Expires in $count days', one: 'Expires in 1 day');
    return '$_temp0';
  }

  @override
  String ljLiveFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Live for $count more days', one: 'Live for 1 more day');
    return '$_temp0';
  }

  @override
  String get ljRemovedByTeam => 'Removed by our team.';

  @override
  String get ljFixAndSend => 'Fix it and send it again.';

  @override
  String get ljTeamChecksPay => 'Our team checks the pay and details, usually within 30 minutes.';

  @override
  String get ljEdit => 'Edit';

  @override
  String ljSeeInterested(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See $count interested people and their numbers',
      one: 'See 1 interested person and their numbers',
    );
    return '$_temp0';
  }

  @override
  String ljCouldNotOpen(String link) {
    return 'Could not open $link';
  }

  @override
  String get ljInterestedPeople => 'Interested people';

  @override
  String ljInterestSummary(int count, String contacts) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count people · $contacts so far', one: '1 person · $contacts so far');
    return '$_temp0';
  }

  @override
  String get ljSharedNumberNote => 'They shared their number by tapping \"I am interested\". Call them only about this work.';

  @override
  String get ljNoNumber => 'No number';

  @override
  String get ljCall => 'Call';

  @override
  String get ljNobodyYet => 'Nobody yet';

  @override
  String get ljNobodyActive =>
      'When someone taps \"I am interested\", their name and number show here. Share your post on WhatsApp to reach more people.';

  @override
  String get ljNobodyNotLive => 'People can show interest once the post is live.';

  @override
  String get chatToday => 'Today';

  @override
  String get chatYesterday => 'Yesterday';

  @override
  String get chatUpdate => 'Update';

  @override
  String get chatNoMessages => 'No messages yet';

  @override
  String get chatMessageDeleted => 'This message was deleted';

  @override
  String get chatOffer => 'Offer';

  @override
  String get chatPhoto => 'Photo';

  @override
  String get chatFile => 'File';

  @override
  String chatPreviewMine(String text) {
    return 'You: $text';
  }

  @override
  String get chatMute8h => 'Mute for 8 hours';

  @override
  String get chatMuteWeek => 'Mute for a week';

  @override
  String get chatMuteForever => 'Mute until I turn it back on';

  @override
  String get chatFilesOpenFailed => 'Could not open your files. Try again.';

  @override
  String chatFileTypes(String types) {
    return 'You can send $types files.';
  }

  @override
  String chatFileTooBig(int mb) {
    return 'Files can be at most $mb MB.';
  }

  @override
  String get chatFileEmpty => 'The file is empty.';

  @override
  String chatAcceptQ(String amount) {
    return 'Accept $amount?';
  }

  @override
  String chatAcceptBody(String name) {
    return '$name is told at once. Meet in a safe place and check everything before you pay or hand over.';
  }

  @override
  String get chatAcceptOffer => 'Accept offer';

  @override
  String get chatDeclineQ => 'Decline this offer?';

  @override
  String chatDeclineBody(String name) {
    return '$name can send a new offer while offers are left.';
  }

  @override
  String get chatDecline => 'Decline';

  @override
  String get chatWithdrawQ => 'Withdraw your offer?';

  @override
  String get chatWithdrawBody => 'You can make a new offer afterwards while offers are left.';

  @override
  String get chatWithdraw => 'Withdraw';

  @override
  String get chatUnmute => 'Unmute';

  @override
  String get chatArchive => 'Archive chat';

  @override
  String get chatUnarchive => 'Move back to inbox';

  @override
  String chatReportWho(String name) {
    return 'Report $name';
  }

  @override
  String chatUnblockWho(String name) {
    return 'Unblock $name';
  }

  @override
  String chatBlockWho(String name) {
    return 'Block $name';
  }

  @override
  String get chatReportThanks => 'Thanks. Our team reads reported chats and blocks people who break the rules.';

  @override
  String chatBlockQ(String name) {
    return 'Block $name?';
  }

  @override
  String chatBlockBody(String name) {
    return '$name can\'t message you or make offers in any chat. They are not told. You can unblock them here later.';
  }

  @override
  String get chatBlock => 'Block';

  @override
  String get chatLoadingChat => 'Loading chat';

  @override
  String get chatUnavailable => 'This chat is not available';

  @override
  String get chatUnavailableBody => 'It may have been removed, or it is not yours.';

  @override
  String get chatPhoneVerified => 'Phone verified';

  @override
  String chatMemberSince(int year) {
    return 'Member since $year';
  }

  @override
  String get chatMuted => 'Muted';

  @override
  String get chatArchived => 'Archived';

  @override
  String get chatOptions => 'Chat options';

  @override
  String get chatDismiss => 'Dismiss';

  @override
  String get chatBackToChats => 'Back to chats';

  @override
  String get chatShowOlder => 'Show older messages';

  @override
  String get chatSafetyTip => 'Stay safe: meet in public, check the item first, and never share an OTP or pay a token amount in advance.';

  @override
  String chatSayHi(String name) {
    return 'Say hi to $name. Ask about the price, condition or a good time to meet.';
  }

  @override
  String chatSubjectClosed(String type, String status) {
    return 'This $type is $status. You can still chat; offers are closed.';
  }

  @override
  String get chatQuickReplies => 'Quick replies';

  @override
  String get chatCaptionHint => 'Add a caption below, or just send.';

  @override
  String get chatRemoveAttachment => 'Remove attachment';

  @override
  String get chatAttach => 'Attach a photo or file';

  @override
  String get chatAddCaption => 'Add a caption';

  @override
  String get chatTypeMessage => 'Type a message';

  @override
  String get chatSend => 'Send';

  @override
  String chatYouBlocked(String name) {
    return 'You blocked $name. Unblock to send messages and offers again.';
  }

  @override
  String chatLocked(String name) {
    return 'You can\'t send messages in this chat right now. $name may have blocked you or closed their account, or your messaging may be paused. Contact support if this looks wrong.';
  }

  @override
  String get chatUnblock => 'Unblock';

  @override
  String get chatMakeOfferShort => 'Make offer';

  @override
  String get chatPriceAgreed => 'Price agreed';

  @override
  String get chatLoginTitle => 'Log in to see your chats';

  @override
  String get chatLoginBody => 'Chat with sellers, buyers and posters without sharing your number.';

  @override
  String get chatLoginOrSignUp => 'Log in or sign up';

  @override
  String get chatLoadingChats => 'Loading chats';

  @override
  String get chatNoMatches => 'No matches';

  @override
  String get chatNoChats => 'No chats here';

  @override
  String get chatNoMatchesBody => 'No chats match your search. Try a name or an ad title.';

  @override
  String get chatNoChatsBody => 'Tap \"Chat\" on any ad or local job to start. Your number stays private.';

  @override
  String chatNothingUnder(String filter) {
    return 'Nothing under $filter right now.';
  }

  @override
  String get chatBrowseAds => 'Browse ads';

  @override
  String get chatSearchHint => 'Search by name or ad';

  @override
  String get chatFilterShow => 'Show';

  @override
  String get chatFilterAbout => 'About';

  @override
  String get chatEverything => 'Everything';

  @override
  String chatUnreadCount(String count) {
    return '$count unread';
  }

  @override
  String get chatBlocked => 'Blocked';

  @override
  String get chatOfferWaiting => 'An offer is waiting';

  @override
  String get chatSignInEnded => 'Your sign-in has ended. Log in again to keep chatting.';

  @override
  String get chatNoLongerAvailable => 'This is no longer available. Pull down to see the latest.';

  @override
  String chatRiskWarning(String flags) {
    return 'Be careful: this message has $flags. Keep the chat here, never pay in advance and never share an OTP.';
  }

  @override
  String get chatAnd => ' and ';

  @override
  String get chatNotSent => 'Not sent · Tap to retry';

  @override
  String get chatEdited => 'Edited · ';

  @override
  String get chatSending => 'Sending';

  @override
  String get chatRead => 'Read';

  @override
  String get chatSent => 'Sent';

  @override
  String chatYourOfferSem(String amount, String status) {
    return 'Your offer: $amount, $status';
  }

  @override
  String chatOfferFromSem(String name, String amount, String status) {
    return 'Offer from $name: $amount, $status';
  }

  @override
  String get chatCounterFromYou => 'Counter offer from you';

  @override
  String chatCounterFrom(String name) {
    return 'Counter offer from $name';
  }

  @override
  String get chatOfferFromYou => 'Offer from you';

  @override
  String chatOfferFrom(String name) {
    return 'Offer from $name';
  }

  @override
  String chatOpenUntil(String time, String day) {
    return 'Open until $time, $day';
  }

  @override
  String chatPhotoSem(String name) {
    return 'Photo $name';
  }

  @override
  String get chatSavePhoto => 'Save photo';

  @override
  String get chatPhotoFailed => 'The photo could not be loaded';

  @override
  String chatSavedFile(String name) {
    return 'Saved $name';
  }

  @override
  String chatDownloadSem(String name, String size) {
    return 'Download $name, $size';
  }

  @override
  String chatOfferBounds(String min, String max) {
    return 'Between $min and $max.';
  }

  @override
  String get chatEnterAmount => 'Enter an amount.';

  @override
  String get chatCounterTitle => 'Send a counter offer';

  @override
  String get chatMakeOfferTitle => 'Make an offer';

  @override
  String chatTheyOffered(String amount) {
    return 'They offered $amount. What would you accept?';
  }

  @override
  String get chatOfferIntro => 'The seller can accept, decline or counter it.';

  @override
  String chatYourOfferLabel(String currency) {
    return 'Your offer ($currency)';
  }

  @override
  String chatOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offers left in this chat.',
      one: 'This is your last offer in this chat.',
    );
    return '$_temp0';
  }

  @override
  String get chatSendCounter => 'Send counter offer';

  @override
  String get chatSendOffer => 'Send offer';

  @override
  String get chatPickReason => 'Pick a reason.';

  @override
  String get chatTellWrong => 'Tell us what is wrong.';

  @override
  String get chatReportTitle => 'Report this chat';

  @override
  String chatReportIntro(String name) {
    return '$name is not told who reported. Our team reads reported chats.';
  }

  @override
  String get chatWhatWrong => 'What is wrong?';

  @override
  String get chatAnythingElse => 'Anything else (optional)';

  @override
  String get chatSendReport => 'Send report';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authCheckMessages => 'Check your messages';

  @override
  String get authResetOnWay => 'If an account matches, a reset link is on its way.';

  @override
  String get authOpenResetLink => 'Open the link to set a new password, then log in here.';

  @override
  String get authBackToLogin => 'Back to log in';

  @override
  String authSendAgainIn(int seconds) {
    return 'Send again in ${seconds}s';
  }

  @override
  String get authSendAgain => 'Send again';

  @override
  String get authForgotTitle => 'Forgot your password?';

  @override
  String get authForgotBody => 'Enter your email or mobile and we\'ll send you a reset link.';

  @override
  String get authForgotBodyEmail => 'Enter your email and we\'ll send you a reset link.';

  @override
  String get authIdentifierLabel => 'Email or mobile number';

  @override
  String authIdentifierHint(String phone) {
    return 'you@example.com or $phone';
  }

  @override
  String get authSendResetLink => 'Send reset link';

  @override
  String get authRestored => 'Welcome back. Your account is active again. The deletion was cancelled.';

  @override
  String get authWelcomeBack => 'Welcome back';

  @override
  String get authLoginPitch => 'Log in to apply for jobs, hire staff, chat with buyers and post free ads.';

  @override
  String get authSignInToContinue => 'Sign in to continue';

  @override
  String get authForgotLink => 'Forgot password?';

  @override
  String get authLoggingIn => 'Logging in';

  @override
  String get authLoginWithOtp => 'Log in with OTP instead';

  @override
  String get authNewHere => 'New here?';

  @override
  String get authCreateFreeAccount => 'Create a free account';

  @override
  String get authCodeTitle => 'Log in with a code';

  @override
  String authCodeBodyEmail(int digits) {
    return 'We\'ll send a $digits-digit code to your email. No password needed.';
  }

  @override
  String authCodeBody(int digits) {
    return 'We\'ll send a $digits-digit code to your email or mobile number. No password needed.';
  }

  @override
  String get authSendCode => 'Send code';

  @override
  String get authLoginWithPassword => 'Log in with password instead';

  @override
  String get authEnterCode => 'Enter the code';

  @override
  String authCodeSentTo(int digits, String to) {
    return 'We sent a $digits-digit code to $to.';
  }

  @override
  String authCodeSentToYou(int digits) {
    return 'We sent you a $digits-digit code.';
  }

  @override
  String get authCode => 'Code';

  @override
  String get authVerifyLogin => 'Verify and log in';

  @override
  String get authChecking => 'Checking';

  @override
  String authResendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get authResendCode => 'Resend code';

  @override
  String get authUseDifferent => 'Use a different email or number';

  @override
  String get authPhoneVerified => 'Mobile number verified';

  @override
  String get authEmailVerified => 'Email verified';

  @override
  String get authVerifyContinue => 'Verify and continue';

  @override
  String get authSendNewCode => 'Send a new code';

  @override
  String get authDoLater => 'Do this later';

  @override
  String get authSignupPaused => 'Sign-ups are paused';

  @override
  String get authSignupPausedBody => 'New accounts cannot be made right now. Please try again later.';

  @override
  String get authSignupTitle => 'Create your free account';

  @override
  String get authSignupBody => 'What do you want to do first? You can do the rest with the same account.';

  @override
  String get authHaveAccount => 'Already have an account?';

  @override
  String get authFewDetails => 'A few details';

  @override
  String authSigningUpAs(String type) {
    return 'Signing up as $type.';
  }

  @override
  String get authYourName => 'Your name';

  @override
  String get authMobileNumber => 'Mobile number';

  @override
  String get authEmail => 'Email';

  @override
  String get authCreatingAccount => 'Creating account';

  @override
  String authStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbGoHome => 'Go to my home';

  @override
  String get onbNext => 'Next';

  @override
  String get onbGetStarted => 'Get started';

  @override
  String get onbJobsTitle => 'Jobs near you, today';

  @override
  String get onbJobsBody => 'Full-time and part-time jobs in your city. Apply in one tap and chat with the employer.';

  @override
  String get onbLocalTitle => 'Daily work, close to home';

  @override
  String get onbLocalBody => 'Cook, driver, electrician, helper: find local work or a worker in minutes.';

  @override
  String get onbSellTitle => 'Buy and sell nearby';

  @override
  String get onbSellBody => 'Sell what you no longer need and find good deals from people in your area.';

  @override
  String get onbSafeTitle => 'Safe, and fun too';

  @override
  String get onbSafeBody => 'Look for the verified badge, chat inside the app, and play games to earn coins for premium.';

  @override
  String get onbWhereTitle => 'Where are you?';

  @override
  String get onbWhereBody => 'We show ads and jobs near you first. You can change this any time.';

  @override
  String get onbSearchCity => 'Search your city';

  @override
  String onbNoCity(String query) {
    return 'No city matches \"$query\".';
  }

  @override
  String get accMobileSaved => 'Mobile number saved';

  @override
  String get accEmailSaved => 'Email saved';

  @override
  String get accContactIntro => 'Buyers, employers and workers reach you on your number. You can log in with either.';

  @override
  String get accMobileSavedBody => 'It is verified and on your account now.';

  @override
  String get accEmailSavedBody => 'It is verified and on your account now. Log in with it next time.';

  @override
  String get accMobileNumber => 'Mobile number';

  @override
  String get accEmail => 'Email';

  @override
  String get accNotAddedYet => 'Not added yet';

  @override
  String accContactVerified(String value) {
    return '$value · verified';
  }

  @override
  String accContactNotVerified(String value) {
    return '$value · not verified';
  }

  @override
  String get accChange => 'Change';

  @override
  String get accAddNumber => 'Add number';

  @override
  String get accAddEmail => 'Add email';

  @override
  String get accNewMobileNumber => 'New mobile number';

  @override
  String get accNewEmail => 'New email';

  @override
  String accCodeNoteNumber(int n) {
    return 'We send a $n-digit code to it. Your current number stays until you enter the code.';
  }

  @override
  String accCodeNoteEmail(int n) {
    return 'We send a $n-digit code to it. Your current email stays until you enter the code.';
  }

  @override
  String get accSendCode => 'Send code';

  @override
  String get accSending => 'Sending';

  @override
  String get accCheckNewNumber => 'Check your new number';

  @override
  String get accCheckNewEmail => 'Check your new email';

  @override
  String accCodeSentTo(int n, String target) {
    return 'We sent a $n-digit code to $target.';
  }

  @override
  String get accCode => 'Code';

  @override
  String get accVerifyAndSave => 'Verify and save';

  @override
  String get accChecking => 'Checking';

  @override
  String get accUseDifferentNumber => 'Use a different number';

  @override
  String get accUseDifferentEmail => 'Use a different email';

  @override
  String accResendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get accSendNewCode => 'Send a new code';

  @override
  String accDeleteTypeToConfirmErr(String word) {
    return 'Type $word to confirm.';
  }

  @override
  String accDeleteTypeToConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get accDeleteForGoodQ => 'Delete your account for good?';

  @override
  String get accDeleteForGood => 'Delete your account for good';

  @override
  String accDeleteConfirmText(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return 'You are logged out on every device. Log in within $_temp0 to cancel. After that it can\'t be undone.';
  }

  @override
  String get accDeleteMyAccount => 'Delete my account';

  @override
  String get accDeleteScheduled => 'Your account is scheduled for deletion';

  @override
  String accDeleteScheduledBody(String when) {
    return 'You are logged out everywhere and your profile and posts are hidden. Changed your mind? Log in before $when and it is cancelled.';
  }

  @override
  String get accDeleteUndoWindowEnd => 'the end of the undo window';

  @override
  String get accGoToHomePage => 'Go to the home page';

  @override
  String get accDeleteReadWhat => 'Read what is deleted and what is kept';

  @override
  String get accDeleteBullet1 => 'Your profile, ads and local job posts are hidden at once, and you are logged out on every device.';

  @override
  String accDeleteBullet2(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return 'Log in within $_temp0 to cancel. After that it can\'t be undone.';
  }

  @override
  String get accDeleteBullet3 => 'Paid plans are not refunded.';

  @override
  String get accYourPassword => 'Your password';

  @override
  String get accPasswordAgainEmpty => 'Type the new password again.';

  @override
  String get accPasswordMismatch => 'Passwords don\'t match.';

  @override
  String get accCurrentPasswordEmpty => 'Enter your current password.';

  @override
  String get accCurrentPasswordWrong => 'That isn\'t your current password.';

  @override
  String get accSetPassword => 'Set a password';

  @override
  String get accChangePassword => 'Change password';

  @override
  String accPasswordLastChanged(String ago) {
    return 'Last changed $ago.';
  }

  @override
  String get accPasswordIntroChange => 'Use a password you don\'t use anywhere else. Other devices are logged out.';

  @override
  String get accPasswordIntroSet => 'Log in with your email or number and this password.';

  @override
  String get accCurrentPassword => 'Current password';

  @override
  String get accNewPassword => 'New password';

  @override
  String get accPasswordMustDiffer => 'Your new password must be different from the current one.';

  @override
  String get accTypeItAgain => 'Type it again';

  @override
  String get accForgotCurrentPassword => 'Forgot your current password?';

  @override
  String get accUpdatePassword => 'Update password';

  @override
  String get accSetPasswordButton => 'Set password';

  @override
  String get accStrongPasswordHas => 'A strong password has';

  @override
  String accRuleMinChars(int min) {
    return 'At least $min characters';
  }

  @override
  String get accRuleNumber => 'A number';

  @override
  String get accRuleSymbol => 'A symbol, like ! or -';

  @override
  String get accPasswordTip => 'Three random words with a number, like mango-river-42, are strong and easy to remember.';

  @override
  String get accPasswordChanged => 'Password changed';

  @override
  String get accPasswordChangedBody => 'Use your new password next time you log in.';

  @override
  String accLoggedOutOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count other devices', one: '1 other device');
    return 'We logged you out on $_temp0.';
  }

  @override
  String get accSeeWhereLoggedIn => 'See where you are logged in';

  @override
  String accRuleDone(String label) {
    return '$label: done';
  }

  @override
  String accRuleNotYet(String label) {
    return '$label: not yet';
  }

  @override
  String get accPrivacyHelpShowPhone => 'Off: buyers reach you by chat only';

  @override
  String get accPrivacyHelpShowOnline => 'Others see \"Online\" in chat';

  @override
  String get accPrivacyHelpPersonalisedAds => 'Use my activity to show relevant ads';

  @override
  String get accPrivacyHelpSearchable => 'Your resume appears in employer search';

  @override
  String get accPrivacyHelpWhatsapp => 'Codes and updates on WhatsApp, only after you turn this on';

  @override
  String accSavedAnnounce(String what) {
    return '$what. Saved.';
  }

  @override
  String get accNotifIntro => 'Choose what you hear about, and where. Changes save as you go.';

  @override
  String accTopicByChannel(String topic, String channel) {
    return '$topic by $channel';
  }

  @override
  String accTopicByChannelOn(String topic, String channel) {
    return '$topic by $channel on';
  }

  @override
  String accTopicByChannelOff(String topic, String channel) {
    return '$topic by $channel off';
  }

  @override
  String get accSafetyMessagesAlways => 'Messages about your account\'s safety, like login codes, are always sent.';

  @override
  String get accPrivacyIntro => 'Decide what others see. Changes save as you go.';

  @override
  String accOptionOn(String option) {
    return '$option on';
  }

  @override
  String accOptionOff(String option) {
    return '$option off';
  }

  @override
  String get accLabelHeadline => 'a headline';

  @override
  String get accLabelBio => 'a few lines about you';

  @override
  String get accPhotosOpenFailed => 'Could not open your photos. Try again.';

  @override
  String accPhotoType(String types) {
    return 'Use a $types photo.';
  }

  @override
  String accPhotoTooBig(int mb) {
    return 'The photo can be at most $mb MB.';
  }

  @override
  String get accFileEmpty => 'The file is empty.';

  @override
  String get accPhotoSaved => 'Photo saved';

  @override
  String get accAddPhoto => 'Add a photo';

  @override
  String get accChangePhoto => 'Change photo';

  @override
  String get accNoMobile => 'No mobile number';

  @override
  String get accMobileVerified => 'Mobile verified';

  @override
  String get accMobileNotVerified => 'Mobile not verified';

  @override
  String get accEmailVerified => 'Email verified';

  @override
  String get accEmailNotVerified => 'Email not verified';

  @override
  String get accProfileUpdated => 'Profile updated';

  @override
  String get accPersonalDetails => 'Personal details';

  @override
  String get accFullName => 'Full name';

  @override
  String get accCity => 'City';

  @override
  String get accTypeYourCity => 'Type your city';

  @override
  String get accHeadline => 'Headline';

  @override
  String get accHeadlineHint => 'e.g. Driver, 5 years · Sells used phones';

  @override
  String get accHeadlineHelp => 'What you do, in one line. Shown to people you chat with.';

  @override
  String get accAbout => 'About';

  @override
  String get accAboutHint => 'A few lines about you';

  @override
  String get accUnsavedChanges => 'Unsaved changes';

  @override
  String get accAllChangesSaved => 'All changes saved';

  @override
  String get accSaveChanges => 'Save changes';

  @override
  String get accSaving => 'Saving';

  @override
  String get accAddMobileHint => 'Add one so buyers, employers and workers can call you';

  @override
  String get accAddEmailHint => 'Add one to log in with it and get updates';

  @override
  String accDeviceOn(String browser, String system) {
    return '$browser on $system';
  }

  @override
  String get accLogOut => 'Log out';

  @override
  String get accLoggedOutHere => 'Logged out on this device';

  @override
  String get accLogOutThisDeviceQ => 'Log out on this device?';

  @override
  String accLogOutDeviceQ(String device) {
    return 'Log out $device?';
  }

  @override
  String get accLogOutOneBody => 'Anyone using it will need to log in again.';

  @override
  String get accDeviceLoggedOut => 'That device is logged out.';

  @override
  String accLogOutOthersQ(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count other devices', one: '1 other device');
    return 'Log out $_temp0?';
  }

  @override
  String get accLogOutOthersBody => 'Anyone using them will need to log in again. You stay logged in here.';

  @override
  String get accLoggedOutOthersDone => 'Logged out on every other device.';

  @override
  String get accLogOutEverywhereQ => 'Log out everywhere?';

  @override
  String get accLogOutEverywhereBody => 'Every device, this one too, will need to log in again.';

  @override
  String get accLoggedOutEverywhere => 'Logged out everywhere';

  @override
  String get accSessionsIntro => 'Don\'t recognise a device? Log it out and change your password.';

  @override
  String get accLogOutAllOthers => 'Log out all other devices';

  @override
  String get accLogOutEverywhere => 'Log out everywhere';

  @override
  String get accActiveNow => 'active now';

  @override
  String accLastUsed(String ago) {
    return 'last used $ago';
  }

  @override
  String get accThisDevice => 'This device';

  @override
  String accLogOutDevice(String device) {
    return 'Log out $device';
  }

  @override
  String accCheckinPaid(int coins) {
    return '+$coins coins';
  }

  @override
  String get accEarningPaused => 'Earning is paused on your account.';

  @override
  String get accCheckinDuplicate => 'Already checked in today.';

  @override
  String get accCheckinNothing => 'Check-in pays nothing right now.';

  @override
  String get accEarnCheckin => 'Check in every day. Keep a streak for a bonus.';

  @override
  String get accEarnGamePlay => 'Finish any game while logged in.';

  @override
  String get accEarnGameWin => 'Reach a new level in a game, or play the daily game.';

  @override
  String get accEarnGameBadge => 'Earn a game badge. Each badge pays once.';

  @override
  String get accEarnInvite => 'Paid when your friend joins with your link and verifies their number.';

  @override
  String get accPlay => 'Play';

  @override
  String get accSeeGames => 'See games';

  @override
  String get accInvite => 'Invite';

  @override
  String get accTabEarn => 'Earn';

  @override
  String get accTabHistory => 'History';

  @override
  String get accTabInvite => 'Invite friends';

  @override
  String get accRulesNote => 'Coins are not money. They can\'t be cashed out or sent to someone else. Each way to earn pays up to its daily limit.';

  @override
  String accRulesNoteExpiry(int days) {
    return 'Coins are not money. They can\'t be cashed out or sent to someone else, and they expire $days days after you earn them, oldest first. Each way to earn pays up to its daily limit.';
  }

  @override
  String get accPausedBody => 'You keep your coins. If you think this is a mistake, contact support.';

  @override
  String get accWaysToEarn => 'Ways to earn';

  @override
  String get accNoWaysToEarn => 'No ways to earn right now';

  @override
  String get accNoWaysToEarnBody => 'Check back soon: new ways to earn coins are on the way.';

  @override
  String accYourCoinsLabel(String amount) {
    return 'Your coins: $amount';
  }

  @override
  String get accYourCoins => 'Your coins';

  @override
  String accEarnedTotal(String amount) {
    return '$amount earned in total';
  }

  @override
  String accStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days in a row', one: '1 day in a row');
    return '$_temp0';
  }

  @override
  String get accStartStreak => 'Start a streak';

  @override
  String accStreakLabel(int days, int length) {
    return 'Streak: $days of $length days';
  }

  @override
  String get accCheckinOff => 'Daily check-in is off for now.';

  @override
  String get accCheckedInToday => 'Checked in today';

  @override
  String accCheckinButton(int coins) {
    return 'Check in · +$coins';
  }

  @override
  String accStreakBonus(int day, int coins) {
    return 'Day $day of a streak pays $coins coins.';
  }

  @override
  String get accPerBadge => 'Per badge';

  @override
  String accUsedToday(int used, int cap) {
    return '$used of $cap today';
  }

  @override
  String get accDoneToday => 'Done today';

  @override
  String get accNoCoinsYet => 'No coins yet';

  @override
  String get accNoCoinsYetBody => 'Check in today, play a game or invite a friend to earn your first coins.';

  @override
  String get accCoins => 'Coins';

  @override
  String accByTeam(String ago, String site) {
    return '$ago · by the $site team';
  }

  @override
  String accInviteOffer(int coins, int days) {
    return '$coins coins for each friend who joins with your link and verifies their mobile number within $days days.';
  }

  @override
  String get accInvitePaused => 'Invite rewards are paused right now. Friends can still join with your link.';

  @override
  String get accYourInvites => 'Your invites';

  @override
  String get accNoInvites => 'Nobody yet. Friends who join with your link show up here.';

  @override
  String accInviteJoined(String ago) {
    return 'Joined $ago';
  }

  @override
  String get accInviteWaiting => 'waiting for them to verify their number';

  @override
  String accInviteShareText(String site, String link) {
    return 'I find jobs, homes and good deals near me on $site. It\'s free. Join with my link: $link';
  }

  @override
  String get accLinkCopied => 'Link copied';

  @override
  String get accCouldNotOpen => 'Could not open it. Copy the link instead.';

  @override
  String accInviteCode(String code) {
    return 'code $code';
  }

  @override
  String get accCopied => 'Copied';

  @override
  String get accCopy => 'Copy';

  @override
  String accJoinMeOn(String site) {
    return 'Join me on $site';
  }

  @override
  String get jobsApplyTitle => 'Apply';

  @override
  String jobsOnlyRoleCanApply(String role) {
    return 'Only $role accounts can apply';
  }

  @override
  String jobsSignedInAs(String role) {
    return 'You are signed in as $role.';
  }

  @override
  String jobsResumeType(String types) {
    return 'Use a $types file.';
  }

  @override
  String jobsResumeTooBig(int mb) {
    return 'The file can be at most $mb MB.';
  }

  @override
  String get jobsResumeEmpty => 'The file is empty.';

  @override
  String get jobsApplicationSent => 'Application sent';

  @override
  String get jobsAnswerThis => 'Answer this question.';

  @override
  String get jobsResume => 'Resume';

  @override
  String jobsUploadingFile(String name) {
    return 'Uploading $name';
  }

  @override
  String get jobsUploadResume => 'Upload resume (optional)';

  @override
  String get jobsCoverNoteName => 'a cover note';

  @override
  String get jobsCoverNoteLabel => 'Cover note (optional)';

  @override
  String get jobsCoverNoteHint => 'Why are you a good fit?';

  @override
  String get jobsSendApplication => 'Send application';

  @override
  String get jobsSending => 'Sending';

  @override
  String get jobsYourAnswerName => 'your answer';

  @override
  String get jobsYes => 'Yes';

  @override
  String get jobsNo => 'No';

  @override
  String get jobsVerifiedCompany => 'Verified company';

  @override
  String get jobsClosed => 'Closed';

  @override
  String jobsAppliedCount(int count) {
    return '$count applied';
  }

  @override
  String get jobsLocation => 'Location';

  @override
  String get jobsJobType => 'Job type';

  @override
  String get jobsWorkMode => 'Work mode';

  @override
  String get jobsExperience => 'Experience';

  @override
  String get jobsEducation => 'Education';

  @override
  String get jobsOpenings => 'Openings';

  @override
  String get jobsHiring => 'Hiring';

  @override
  String get jobsNoLongerTaking => 'No longer taking applications';

  @override
  String get jobsSkills => 'Skills';

  @override
  String get jobsAboutJob => 'About the job';

  @override
  String get jobsRequirements => 'Requirements';

  @override
  String get jobsResponsibilities => 'Responsibilities';

  @override
  String get jobsPerks => 'What you get';

  @override
  String get jobsDocuments => 'Documents to bring';

  @override
  String get jobsDocumentsNote => 'Show them at the interview or on joining. Never send copies or pay money before that.';

  @override
  String get jobsInterviewSteps => 'How the interview goes';

  @override
  String get jobsBenefits => 'Benefits';

  @override
  String get jobsSimilarJobs => 'Similar jobs';

  @override
  String get jobsSaved => 'Job saved';

  @override
  String get jobsRemovedFromSaved => 'Removed from saved';

  @override
  String get jobsRemoveFromSaved => 'Remove from saved';

  @override
  String get jobsSaveJob => 'Save job';

  @override
  String get jobsApplyNow => 'Apply now';

  @override
  String get jobsApplicationsClosed => 'Applications closed';

  @override
  String get jobsFindNext => 'Find your next job';

  @override
  String get jobsSearchHint => 'Job title, skill or company';

  @override
  String get jobsClearSearch => 'Clear search';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count jobs', one: '1 job');
    return '$_temp0';
  }

  @override
  String get jobsNoMatch => 'No jobs match';

  @override
  String get jobsNoMatchBody => 'Try fewer filters or another search.';

  @override
  String get jobsAppsForSeekers => 'Applications are for job seekers';

  @override
  String get jobsAppsForSeekersBody => 'You are signed in with a business account. Log in with a job seeker account to see your applications.';

  @override
  String get jobsTrackEvery => 'Track every job you applied to';

  @override
  String get jobsAll => 'All';

  @override
  String get jobsNothingInList => 'Nothing in this list';

  @override
  String get jobsTryAnotherStage => 'Try another stage.';

  @override
  String get jobsNoApplications => 'No applications yet';

  @override
  String get jobsNoApplicationsBody => 'Apply to a job and follow every step here: viewed, shortlisted, interview, hired.';

  @override
  String get jobsFindJobs => 'Find jobs';

  @override
  String get jobsMyApplications => 'My applications';

  @override
  String get jobsWithdrawQ => 'Withdraw your application?';

  @override
  String jobsWithdrawBody(String title) {
    return 'You won\'t be considered for $title. This cannot be undone.';
  }

  @override
  String get jobsKeepIt => 'Keep it';

  @override
  String get jobsWithdraw => 'Withdraw';

  @override
  String get jobsWithdrawn => 'Application withdrawn';

  @override
  String get jobsRejectedNote => 'Not selected this time. The employer moved ahead with other candidates.';

  @override
  String get jobsWithdrewNote => 'You withdrew this application.';

  @override
  String jobsAppliedAgo(String ago) {
    return 'Applied $ago';
  }

  @override
  String jobsUpdatedAgo(String ago) {
    return 'updated $ago';
  }

  @override
  String jobsStageLabel(String stage) {
    return 'Stage: $stage';
  }

  @override
  String get companyCity => 'City';

  @override
  String get companyTypeCity => 'Type a city';

  @override
  String companyClearFilter(String label) {
    return 'Clear $label';
  }

  @override
  String get companyIntro => 'Profiles and open jobs. Apply directly, free.';

  @override
  String get companyNameHint => 'Company name';

  @override
  String get companyIndustry => 'Industry';

  @override
  String companiesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count companies found', one: '1 company found');
    return '$_temp0';
  }

  @override
  String get companiesTitle => 'Companies hiring now';

  @override
  String get companiesNoMatch => 'No companies match';

  @override
  String get companiesNoneYet => 'No companies yet';

  @override
  String get companiesNoMatchBody => 'Try a shorter name or fewer filters.';

  @override
  String get companiesNoneYetBody => 'Companies show here as they join.';

  @override
  String get companiesClearAll => 'Clear all filters';

  @override
  String companyOpenJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count open jobs', one: '1 open job');
    return '$_temp0';
  }

  @override
  String get companyTitle => 'Company';

  @override
  String companyCouldNotOpen(String url) {
    return 'Couldn\'t open $url';
  }

  @override
  String get companySize => 'Company size';

  @override
  String get companyFounded => 'Founded';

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
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count jobs posted', one: '1 job posted');
    return '$_temp0';
  }

  @override
  String companyAbout(String name) {
    return 'About $name';
  }

  @override
  String companyNoDescription(String name) {
    return '$name has not added a description yet.';
  }

  @override
  String get companyMission => 'Mission';

  @override
  String get companyBenefits => 'Benefits';

  @override
  String companyJobsAt(String name) {
    return 'Jobs at $name';
  }

  @override
  String get companyNoOpenJobs => 'No open jobs right now';

  @override
  String companyNoOpenJobsBody(String name) {
    return 'New jobs from $name show here and on the jobs page.';
  }

  @override
  String get companyBrowseAllJobs => 'Browse all jobs';

  @override
  String blogMinRead(int n) {
    return '$n min read';
  }

  @override
  String get blogAll => 'All';

  @override
  String get blogIntro => 'Tips for your job search, money and everyday work.';

  @override
  String get blogSearchHint => 'Search the blog';

  @override
  String blogPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count posts', one: '1 post');
    return '$_temp0';
  }

  @override
  String get blogTitle => 'Blog';

  @override
  String get blogEmptyTitle => 'No posts here yet';

  @override
  String blogEmptySearch(String q) {
    return 'Nothing for \"$q\". Try a shorter word, or browse a category.';
  }

  @override
  String get blogEmptyBody => 'Browse a category, or see every post.';

  @override
  String blogReads(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count reads', one: '1 read');
    return '$_temp0';
  }

  @override
  String get blogFaq => 'Frequently asked questions';

  @override
  String get blogWrittenBy => 'Written by';

  @override
  String get blogReadNext => 'Read next';

  @override
  String get gamesIntro => 'Free brain, word, memory and trivia games. Levels get harder as you climb.';

  @override
  String get gamesAll => 'All games';

  @override
  String get gamesTitle => 'Games';

  @override
  String get gamesEmptyTitle => 'No games here yet';

  @override
  String get gamesEmptyBody => 'Try another category.';

  @override
  String get gamesCoins => 'Coins';

  @override
  String get gamesDayStreak => 'Day streak';

  @override
  String get gamesPlayToday => 'Play today to keep it';

  @override
  String get gamesBestStreak => 'Best streak';

  @override
  String get gamesPlays => 'Plays';

  @override
  String get gamesGuestPitch => 'Log in to keep a streak, earn coins and join the leaderboards.';

  @override
  String gamesDaily(String date) {
    return 'Daily challenge · $date';
  }

  @override
  String gamesPlayCount(String count) {
    return '$count plays';
  }

  @override
  String gamesBest(String score) {
    return 'Best $score';
  }

  @override
  String get gamesGame => 'Game';

  @override
  String get gamesSeeAll => 'See all games';

  @override
  String gamesYourBest(String score) {
    return 'Your best $score';
  }

  @override
  String get gamesNotAvailable => 'This game is not available';

  @override
  String get gamesTryAnother => 'Try another game for now.';

  @override
  String get gamesPlay => 'Play';

  @override
  String get gamesOpensInTab => 'Opens in a browser tab inside the app.';

  @override
  String get toolsCouldNotOpenPage => 'Could not open this page. Try again.';

  @override
  String get toolsTool => 'Tool';

  @override
  String get toolsSeeAll => 'See all tools';

  @override
  String get toolsNotAvailable => 'This tool is not available';

  @override
  String get toolsNotAvailableBody => 'It is being updated. Try another tool for now.';

  @override
  String get toolsOpen => 'Open tool';

  @override
  String get toolsAllChip => 'All';

  @override
  String get toolsIntro => 'Calculators, converters, text, image and developer tools. No sign-up.';

  @override
  String get toolsSearchHint => 'Search tools, e.g. EMI or GST';

  @override
  String get toolsMostUsed => 'Most used';

  @override
  String toolsResultsFor(String term) {
    return 'Results for “$term”';
  }

  @override
  String toolsResultsForCount(String term, int count) {
    return 'Results for “$term” · $count';
  }

  @override
  String get toolsAll => 'All tools';

  @override
  String toolsAllCount(int count) {
    return 'All tools · $count';
  }

  @override
  String get toolsTitle => 'Free tools';

  @override
  String get toolsEmptyTitle => 'No tools here';

  @override
  String toolsEmptySearch(String term) {
    return 'No tool for \"$term\" yet. Try another word, or browse a category.';
  }

  @override
  String get toolsEmptyBody => 'Browse a category instead.';

  @override
  String toolsUseCount(String count) {
    return '$count uses';
  }

  @override
  String infoCouldNotOpen(String url) {
    return 'Could not open $url';
  }

  @override
  String get infoOfficialSource => 'Official source';

  @override
  String infoGovNotice(String site) {
    return '$site is a private platform and does not represent any government entity. This information is for general guidance; check the official source for the latest rules.';
  }

  @override
  String infoOfficialSourceLink(String name, String host) {
    return 'Official source: $name ($host)';
  }

  @override
  String get infoDisclaimerAllSources => 'Disclaimer and all official sources';

  @override
  String get homeSearch => 'Search';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String homeNotificationsUnread(int count) {
    return 'Notifications, $count unread';
  }

  @override
  String get homeGuestTitle => 'Jobs, homes and deals near you';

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
  String get homeWhatsNew => 'Here\'s what\'s new today.';

  @override
  String homeWhatsNewIn(String city) {
    return 'Here\'s what\'s new for you in $city today.';
  }

  @override
  String get homeLatestJobs => 'Latest jobs';

  @override
  String homeJobsIn(String city) {
    return 'Jobs in $city';
  }

  @override
  String get homeAllJobs => 'All jobs';

  @override
  String get homeFreshAds => 'Fresh ads';

  @override
  String get homeFreshAdsNear => 'Fresh ads near you';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homePickCity => 'Pick city';

  @override
  String get homeOneAccount => 'One free account';

  @override
  String get homeOneAccountBody => 'Apply for jobs, save ads and chat with sellers.';

  @override
  String get homeNothingYet => 'Nothing here yet';

  @override
  String get homeHeroLine1 => 'Kaam bhi.';

  @override
  String get homeHeroLine2 => 'Saamaan bhi.';

  @override
  String get homeHeroLine3 => 'Sab paas mein.';

  @override
  String get homeHeroSub => 'Jobs, daily work and great deals near you.';

  @override
  String get homeSearchHint => 'Search homes, jobs, cars, phones…';

  @override
  String get homeExplore => 'Explore by category';

  @override
  String get homeLocalWork => 'Aaj ka kaam: daily work';

  @override
  String get homeAllLocalWork => 'All local work';

  @override
  String get homeTrustTitle => 'India’s trusted local marketplace';

  @override
  String get homeTrust1Title => 'Verified people';

  @override
  String get homeTrust1 => 'Checked phone numbers and companies are marked on every post.';

  @override
  String get homeTrust2Title => 'Chat without sharing your number';

  @override
  String get homeTrust2 => 'Talk inside QuikJob first; share your number only when you want.';

  @override
  String get homeTrust3Title => 'Always free to post';

  @override
  String get homeTrust3 => 'Jobs, daily work and ads, posted in a minute at no cost.';

  @override
  String get tfTitle => 'Two-step verification';

  @override
  String get tfAppBody => 'Open your authenticator app and enter the 6-digit code it shows for this account.';

  @override
  String get tfBackupBody => 'Enter one of the backup codes you saved when you turned this on. Each code works once.';

  @override
  String get tfAppLabel => 'Code from the app';

  @override
  String get tfBackupLabel => 'Backup code';

  @override
  String get tfUseBackup => 'Lost your phone? Use a backup code';

  @override
  String get tfUseApp => 'Use the authenticator app instead';

  @override
  String get tfExpiredTitle => 'Sign in again';

  @override
  String get tfExpiredBody => 'This sign-in took too long or had too many wrong codes. Enter your details again to get a new chance.';

  @override
  String get tfBackToLogin => 'Back to log in';

  @override
  String get valSecondFactor => 'Enter the 6-digit code from your authenticator app, or a backup code.';

  @override
  String get valTotp => 'Enter the 6-digit code from the app.';

  @override
  String get tfPitch => 'A code from your phone at every login, so your password alone is not enough to get in.';

  @override
  String get tfOnTitle => 'Two-step verification is on';

  @override
  String get tfOffTitle => 'Two-step verification is off';

  @override
  String get tfOffBody => 'Turn it on with a free authenticator app. Even if someone learns your password, they can\'t log in without your phone.';

  @override
  String get tfUnavailable => 'Two-step verification is not available right now. Please check again later.';

  @override
  String get tfTurnOn => 'Turn on';

  @override
  String get tfTurnOff => 'Turn off';

  @override
  String get tfTurnedOff => 'Two-step verification is off.';

  @override
  String get tfAppRow => 'Authenticator app';

  @override
  String tfOnSince(String when) {
    return 'Turned on $when. Every login asks for its code.';
  }

  @override
  String get tfBackupRow => 'Backup codes';

  @override
  String tfCodesLeft(int n) {
    return '$n unused codes left.';
  }

  @override
  String get tfNoneLeft => 'None left. Get new ones now.';

  @override
  String get tfNewCodes => 'New backup codes';

  @override
  String get tfOffWarning => 'Your account will be protected by your password or login code only.';

  @override
  String get tfSetupTitle => 'Set up your authenticator app';

  @override
  String get tfStep1 => 'Install an authenticator app';

  @override
  String get tfStep1Body => 'Google Authenticator, Microsoft Authenticator or Authy, free on Play Store and App Store.';

  @override
  String tfStep2(String site) {
    return 'Add $site to the app';
  }

  @override
  String get tfStep2Body => 'Tap the button to open the app. If it doesn\'t open, copy the key and add it in the app by hand.';

  @override
  String get tfOpenApp => 'Open in authenticator app';

  @override
  String get tfNoApp => 'No authenticator app found. Install one from Play Store, then try again.';

  @override
  String get tfKeyLabel => 'Key';

  @override
  String get tfCopyKey => 'Copy key';

  @override
  String get tfKeyCopied => 'Key copied';

  @override
  String get tfStep3 => 'Enter the 6-digit code the app shows';

  @override
  String get tfSaveTitle => 'Save your backup codes';

  @override
  String get tfSaveBody =>
      'If you lose your phone, each of these codes lets you log in once. Keep them somewhere safe, like a password manager or a printed copy. We will not show them again.';

  @override
  String get tfCopyAll => 'Copy all';

  @override
  String get tfCodesCopied => 'Backup codes copied';

  @override
  String get tfSaved => 'I saved them';

  @override
  String get tfConfirmOffTitle => 'Turn off two-step verification';

  @override
  String get tfConfirmOffBody => 'To make sure it is you, enter a code from your authenticator app or a backup code.';

  @override
  String get tfConfirmNewTitle => 'Get new backup codes';

  @override
  String get tfConfirmNewBody => 'Your old backup codes will stop working. Enter a code from your authenticator app or one of your backup codes.';

  @override
  String get tfConfirmLabel => 'App code or backup code';

  @override
  String pnTitle(int percent) {
    return 'Your profile is $percent% done';
  }

  @override
  String pnNext(String step) {
    return 'Next: $step';
  }

  @override
  String get pnNotNow => 'Not now';

  @override
  String get pnFinish => 'Finish your profile';

  @override
  String get pnPhone => 'Verify your mobile number';

  @override
  String get pnPhoneHint => 'Buyers and employers trust a verified number.';

  @override
  String get pnPhoto => 'Add a profile photo';

  @override
  String get pnPhotoHint => 'A face makes chats feel safer.';

  @override
  String get pnCity => 'Choose your city';

  @override
  String get pnCityHint => 'We show jobs and ads near you first.';

  @override
  String get pnHeadline => 'Add a headline';

  @override
  String get pnHeadlineHint => 'One line, like \"Driver, 5 years\".';

  @override
  String get pnAbout => 'Write a few lines about you';

  @override
  String get pnAboutHint => 'Your work, skills or what you sell.';

  @override
  String get pnEmail => 'Verify your email';

  @override
  String get pnEmailHint => 'For updates and to get back into your account.';

  @override
  String get pnPassword => 'Set a password';

  @override
  String get pnPasswordHint => 'Log in without waiting for a code.';

  @override
  String get accTabShop => 'Spend';

  @override
  String get shopTitle => 'Spend your coins';

  @override
  String get shopIntro => 'Coins unlock extras in the app for a few days. They have no money value.';

  @override
  String shopBalance(String coins) {
    return 'You have $coins coins';
  }

  @override
  String shopDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return '$_temp0';
  }

  @override
  String shopPrice(String price) {
    return '$price coins';
  }

  @override
  String shopUse(String price) {
    return 'Use $price coins';
  }

  @override
  String shopShort(int coins) {
    String _temp0 = intl.Intl.pluralLogic(coins, locale: localeName, other: '$coins more coins', one: '1 more coin');
    return '$_temp0';
  }

  @override
  String get shopEmpty => 'Nothing in the shop right now';

  @override
  String get shopEmptyBody => 'Check back soon.';

  @override
  String get shopOnNow => 'On now';

  @override
  String shopAdFreeUntil(String date) {
    return 'No ads until $date';
  }

  @override
  String shopBoostedUntil(String title, String date) {
    return 'Boosted: $title until $date';
  }

  @override
  String shopConfirmTitle(String price) {
    return 'Spend $price coins?';
  }

  @override
  String shopConfirmBody(String name, String days) {
    return '$name for $days.';
  }

  @override
  String shopConfirmAd(String title) {
    return 'Ad: $title';
  }

  @override
  String get shopConfirmNote => 'Spent coins don\'t come back.';

  @override
  String get shopSpend => 'Spend coins';

  @override
  String shopDoneBoost(String date) {
    return 'Your ad is boosted until $date.';
  }

  @override
  String shopDoneAdFree(String date) {
    return 'No ads until $date.';
  }

  @override
  String get shopPickAd => 'Pick the ad to boost';

  @override
  String get shopNoLiveAds => 'No live ads';

  @override
  String get shopNoLiveAdsBody => 'Only a live ad can be boosted. Post one first.';

  @override
  String shopBoosting(String title) {
    return 'Boosting: $title';
  }

  @override
  String get shopPickAnother => 'Pick another';

  @override
  String get adsBoost => 'Boost';

  @override
  String adsBoostedUntil(String date) {
    return 'Boosted until $date';
  }

  @override
  String get adsFeatured => 'Featured';

  @override
  String accSpentAgo(String ago) {
    return 'Spent in the shop · $ago';
  }

  @override
  String get alertsJobTitle => 'Job alerts';

  @override
  String get alertsAdTitle => 'Saved searches';

  @override
  String get alertsCreate => 'Create alert';

  @override
  String get alertsSaveSearch => 'Save search';

  @override
  String get alertsCreateJobTitle => 'Create job alert';

  @override
  String get alertsSaveSearchTitle => 'Save this search';

  @override
  String get alertsJobHint => 'We tell you when new jobs match these filters.';

  @override
  String get alertsAdHint => 'We tell you when new ads match this search.';

  @override
  String get alertsNameLabel => 'Name';

  @override
  String get alertsNameField => 'a name';

  @override
  String get alertsHowOftenLabel => 'How often';

  @override
  String get alertsJobCreated => 'Job alert created';

  @override
  String get alertsSearchSaved => 'Search saved';

  @override
  String get alertsAllJobs => 'All jobs';

  @override
  String get alertsAllAds => 'All ads';

  @override
  String get alertsForSeekers => 'Job alerts are for job seekers';

  @override
  String get alertsForSeekersBody => 'You are signed in with a business account. Log in with a job seeker account to get job alerts.';

  @override
  String get alertsJobEmpty => 'No job alerts yet';

  @override
  String get alertsJobEmptyBody => 'Search for jobs, then tap “Create alert”. We tell you when new jobs match.';

  @override
  String get alertsAdEmpty => 'No saved searches';

  @override
  String get alertsAdEmptyBody => 'Search for ads, then tap “Save search”. We tell you when something new matches.';

  @override
  String get alertsSearchAds => 'Search ads';

  @override
  String alertsLastSent(String date) {
    return 'Last alert $date';
  }

  @override
  String alertsSavedOn(String date) {
    return 'Saved $date';
  }

  @override
  String alertsOnFor(String name) {
    return 'Alerts for $name';
  }

  @override
  String alertsDelete(String name) {
    return 'Delete $name';
  }

  @override
  String alertsDeleteQ(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get alertsDeleteBody => 'You will stop getting alerts for it.';

  @override
  String get alertsDeleted => 'Deleted';

  @override
  String get alertsJobMatches => 'Matching jobs';

  @override
  String get alertsAdMatches => 'Matching ads';

  @override
  String get alertsNoMatches => 'Nothing matches right now';

  @override
  String get alertsNoMatchesBody => 'We tell you when something new comes in.';

  @override
  String get jobsNeverPay => 'Never pay to get a job. Real employers don\'t ask for fees, deposits or uniform charges.';

  @override
  String get gamesEarnTitle => 'Play and earn coins';

  @override
  String gamesEarnPlay(String coins, String cap) {
    return '+$coins coins for each game you finish (up to $cap games a day)';
  }

  @override
  String gamesEarnWin(String coins) {
    return '+$coins coins for a new level or the daily challenge';
  }

  @override
  String get gamesEarnBadge => 'Extra coins when you win a badge';

  @override
  String get gamesEarnSpend => 'Coins are not money. Use them in the app for ad-free time and to boost your ads.';

  @override
  String get gamesEarnShop => 'What coins unlock';

  @override
  String gamesCoinChip(String coins) {
    return '+$coins coins';
  }

  @override
  String get toolsBreakTitle => 'Take a break: play a game';

  @override
  String get toolsBreakTitleEarn => 'Take a break: play a game and earn coins';

  @override
  String get toolsBreakBody => 'Quick word, memory and brain games.';

  @override
  String get bannerAdLabel => 'Advertisement';

  @override
  String get accountVerification => 'Verification';

  @override
  String get accountReviews => 'Reviews';

  @override
  String get accountFeedback => 'Send feedback';

  @override
  String get verifyIntro => 'Our team checks your document and then adds a Verified mark.';

  @override
  String get verifyNoneTitle => 'No checks for your account yet';

  @override
  String get verifyNoneText => 'Post an ad or a local job first. Then you can ask for an identity check here.';

  @override
  String get verifyCompanyFirst => 'Create your company first. Then you can send its papers here.';

  @override
  String get verifyCreateCompany => 'Create company';

  @override
  String get verifyIdentityHint => 'Shows a mark next to your name on your ads and local jobs.';

  @override
  String verifyCompanyHint(String name) {
    return 'Shows a Verified mark for $name.';
  }

  @override
  String get verifySend => 'Send documents';

  @override
  String get verifyAgain => 'Send again';

  @override
  String get verifyWithdraw => 'Take back';

  @override
  String get verifyWithdrawQ => 'Take back this request?';

  @override
  String get verifyWithdrawText => 'Your documents are deleted now. You can send them again later.';

  @override
  String verifyNumberEnd(String end) {
    return 'Number ends in $end';
  }

  @override
  String get verifyDocType => 'Which document?';

  @override
  String get verifyNumber => 'Number on the document';

  @override
  String get verifyFiles => 'Photo or PDF of the document';

  @override
  String verifyFileRules(String types, int mb) {
    return '$types, up to $mb MB each';
  }

  @override
  String get verifyAdd => 'Add a file';

  @override
  String get verifyUploading => 'Uploading';

  @override
  String verifyRemove(String name) {
    return 'Remove $name';
  }

  @override
  String get verifyNoAadhaar => 'Do not send your Aadhaar card. We do not accept it.';

  @override
  String get verifyPrivate => 'Only our checking team can open your documents, only for this check, and every opening is recorded.';

  @override
  String verifyKeepDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'We delete them $n days after our answer and keep only the last characters of the number.',
      one: 'We delete them $n day after our answer and keep only the last characters of the number.',
    );
    return '$_temp0';
  }

  @override
  String verifyConsent(String site) {
    return 'I agree that $site uses these documents to check my details.';
  }

  @override
  String get verifySubmit => 'Send for a check';

  @override
  String get verifySent => 'Sent. You get our answer in your notifications.';

  @override
  String get verifyBadge => 'Identity verified';

  @override
  String reviewScore(int n) {
    return '$n out of 5';
  }

  @override
  String reviewCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reviews', one: '$n review');
    return '$_temp0';
  }

  @override
  String get reviewLater => 'The average shows once there are more reviews.';

  @override
  String get reviewNone => 'No reviews yet';

  @override
  String get reviewWrite => 'Write a review';

  @override
  String get reviewEdit => 'Change your review';

  @override
  String get reviewDelete => 'Delete review';

  @override
  String get reviewDeleteQ => 'Delete this review?';

  @override
  String get reviewDeleteText => 'It also goes from the page where people read it.';

  @override
  String get reviewStars => 'Your rating';

  @override
  String get reviewHeading => 'Title';

  @override
  String get reviewText => 'Your review';

  @override
  String get reviewHintCompany => 'How was applying or working there? Leave out names and phone numbers.';

  @override
  String get reviewHintSeller => 'Was the item as described and the deal fair? Leave out phone numbers.';

  @override
  String get reviewRelation => 'How do you know this company?';

  @override
  String get reviewSend => 'Send review';

  @override
  String get reviewSentCheck => 'Thank you. Our team reads it before it is shown.';

  @override
  String get reviewSentLive => 'Thank you. Your review is shown now.';

  @override
  String reviewEditDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'You can change it for $n days.', one: 'You can change it for $n day.');
    return '$_temp0';
  }

  @override
  String get reviewNoName => 'Your name is not shown.';

  @override
  String get reviewShortName => 'Only your first name and one letter are shown.';

  @override
  String get reviewAnswerCompany => 'Answer from the company';

  @override
  String get reviewAnswerSeller => 'Answer from the seller';

  @override
  String get reviewAnswer => 'Answer';

  @override
  String get reviewYourAnswer => 'Your answer';

  @override
  String get reviewAnswerHint => 'You can answer once. Our team reads it before it is shown.';

  @override
  String get reviewReport => 'Report';

  @override
  String get reviewReportTitle => 'What is wrong with this review?';

  @override
  String get reviewNote => 'Tell us more';

  @override
  String get reviewReported => 'Thank you. Our team will look at it.';

  @override
  String get reviewWhoCompany => 'People who applied to this company can review it.';

  @override
  String get reviewWhoSeller => 'Buyers the seller confirmed can review the deal.';

  @override
  String get reviewIntro => 'Reviews you wrote, and reviews about you or your company.';

  @override
  String get reviewToWrite => 'How was the deal?';

  @override
  String reviewBought(String title) {
    return 'You bought $title';
  }

  @override
  String get reviewWritten => 'Reviews you wrote';

  @override
  String get reviewReceived => 'Reviews about you';

  @override
  String get reviewWrittenNone => 'You can review a company after you apply to one of its jobs, and a seller after a deal.';

  @override
  String get reviewReceivedNone => 'Approved reviews about you or your company show here.';

  @override
  String get reviewMore => 'More reviews';

  @override
  String get feedbackIntro => 'Tell us what works and what does not. Only our team reads it.';

  @override
  String feedbackStars(String site) {
    return 'How do you like $site?';
  }

  @override
  String get feedbackText => 'Your words';

  @override
  String get feedbackThanks => 'Thank you. Our team reads every message.';

  @override
  String get soldWho => 'Who bought it? They can then review the deal.';

  @override
  String get soldSkip => 'I do not want to say';

  @override
  String get valAadhaar => 'This looks like an Aadhaar number. We do not accept Aadhaar. Use another document.';

  @override
  String get valDocNumber => 'Enter the number as it is on the document.';

  @override
  String get valDocType => 'Pick the document you are sending.';

  @override
  String get valDocFiles => 'Add a photo or PDF of the document.';

  @override
  String get valDocConsent => 'Agree to the check first.';

  @override
  String get valStars => 'Pick 1 to 5 stars.';

  @override
  String get valRelation => 'Pick how you know this company.';

  @override
  String get valReviewReason => 'Pick a reason.';

  @override
  String get valReviewWrong => 'Tell us what is wrong.';

  @override
  String valTooShort(int n) {
    return 'Write at least $n characters.';
  }

  @override
  String get accountLimits => 'Account limits';

  @override
  String get limitsIntro => 'What our team has paused on your account, why, and until when.';

  @override
  String get limitsNone => 'No limits';

  @override
  String get limitsNoneText => 'You can post, send messages and apply as usual.';

  @override
  String get limitsPaused => 'Paused';

  @override
  String limitsUntil(String date) {
    return 'Until $date';
  }

  @override
  String get limitsUntilLifted => 'Until our team lifts it';

  @override
  String limitsEndedOn(String date) {
    return 'Ended $date';
  }

  @override
  String get limitsWhy => 'Reason';

  @override
  String get limitsTeam => 'From our team';

  @override
  String get limitsAppealTitle => 'Appeal this';

  @override
  String get limitsAppealHint => 'You can appeal each limit once. Tell us what happened, in your own words.';

  @override
  String get limitsAppealLabel => 'Your appeal';

  @override
  String get limitsSend => 'Send appeal';

  @override
  String get limitsSent => 'Appeal sent. Our team reads it and answers here.';

  @override
  String get limitsAnswer => 'Our answer';

  @override
  String get limitsBanner => 'Some things are paused on your account.';

  @override
  String get limitsBannerLink => 'See why, and appeal';

  @override
  String get coursesTitle => 'Learn these skills';

  @override
  String get coursesAll => 'All courses';

  @override
  String get coursesOpen => 'See course';

  @override
  String get coursesFree => 'Free';

  @override
  String get coursesPaidLink => 'Paid link: we may earn if you join';

  @override
  String gateMore(String count) {
    return '$count more';
  }

  @override
  String get festivalSee => 'See details';

  @override
  String festivalCoins(String times) {
    return 'Check-ins and games pay $times times the coins now.';
  }

  @override
  String moveTitle(String city) {
    return 'Moving to $city?';
  }

  @override
  String get moveBody => 'Live ads there that can help you settle in.';

  @override
  String get moveRooms => 'Rooms and homes';

  @override
  String get moveBikes => 'Bikes';

  @override
  String get moveFurniture => 'Furniture';

  @override
  String get ljWorkAgree => 'Agree on a day';

  @override
  String get ljWorkAgreeHint => 'Do this only after you both said yes. After that day each of you can say how it went.';

  @override
  String get ljWorkDay => 'Day of work';

  @override
  String get ljWorkSaveDay => 'Save the day';

  @override
  String ljWorkAgreed(String date) {
    return 'Agreed day: $date';
  }

  @override
  String get ljWorkHow => 'How did it go?';

  @override
  String get ljWorkCame => 'The work happened';

  @override
  String get ljWorkNoShow => 'The other person did not come';

  @override
  String get ljWorkNotPaid => 'I was not paid';

  @override
  String get ljWorkNote => 'What happened? (optional)';

  @override
  String get ljWorkSend => 'Send';

  @override
  String ljWorkYouSaid(String what) {
    return 'You said: $what';
  }

  @override
  String ljWorkTheySaid(String name, String what) {
    return '$name said: $what';
  }

  @override
  String get ljWorkAboutCame => 'the work happened';

  @override
  String get ljWorkAboutNoShow => 'you did not come';

  @override
  String get ljWorkAboutNotPaid => 'they were not paid';

  @override
  String get ljWorkWrong => 'This is not right';

  @override
  String get ljWorkWrongLabel => 'What really happened?';

  @override
  String ljWorkWrongHint(String date) {
    return 'You can object once, until $date. Our team reads what both of you wrote.';
  }

  @override
  String get ljWorkOpen => 'Nothing is decided yet.';

  @override
  String get ljWorkObjected => 'Our team is looking at it.';

  @override
  String get ljWorkUpheld => 'Our team agreed with this report.';

  @override
  String get ljWorkOverturned => 'Our team did not accept this report.';

  @override
  String ljWorkReason(String text) {
    return 'Reason: $text';
  }

  @override
  String get adsMayBeGone => 'May be gone';

  @override
  String get adsMayBeGoneNote => 'The owner has not answered for a while. Ask before you go.';

  @override
  String get adsStillAsk => 'Is it still available? People wrote to you and got no answer.';

  @override
  String get adsStillYes => 'Yes, still available';

  @override
  String get ljInterestedJobs => 'Jobs I am interested in';

  @override
  String get ljInterestedJobsNone => 'You have not shown interest yet';

  @override
  String get ljInterestedJobsHow => 'Tap \"I am interested\" on a job and the poster gets your number. Those jobs show up here.';

  @override
  String get bannerSponsored => 'Sponsored';

  @override
  String get plansTitle => 'Your plans';

  @override
  String plansUntil(String day) {
    return 'Until $day';
  }

  @override
  String plansFrom(String start, String end) {
    return '$start to $end';
  }

  @override
  String plansCompany(String name) {
    return 'For $name';
  }

  @override
  String plansAds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more free ads in each section',
      one: '1 more free ad in each section',
    );
    return '$_temp0';
  }

  @override
  String plansLocalJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count more free local jobs', one: '1 more free local job');
    return '$_temp0';
  }

  @override
  String plansJobsDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count more job posts a day', one: '1 more job post a day');
    return '$_temp0';
  }

  @override
  String get plansNoAds => 'No ads';

  @override
  String get cpTitle => 'Career profile';

  @override
  String get cpForSeekers => 'The career profile is for job seekers';

  @override
  String get cpForSeekersBody => 'You are signed in with a business account. Log in with a job seeker account to build your career profile.';

  @override
  String cpPercent(int percent) {
    return 'Your career profile is $percent% complete';
  }

  @override
  String get cpCompleteBody => 'Employers see everything they need.';

  @override
  String get cpIncompleteBody => 'Add the parts below so employers can judge you better.';

  @override
  String get cpCompleteProfile => 'Complete profile';

  @override
  String get cpEditProfile => 'Edit profile';

  @override
  String get cpFinish => 'Finish your career profile';

  @override
  String get cpStepResume => 'Resume';

  @override
  String get cpStepSkills => 'Skills';

  @override
  String get cpStepExperience => 'Work experience';

  @override
  String get cpStepEducation => 'Education';

  @override
  String get cpStepPreference => 'Job you want';

  @override
  String get cpStepSalary => 'Expected salary';

  @override
  String get cpStepNotice => 'Notice period';

  @override
  String get cpSaved => 'Saved';

  @override
  String get cpDeleted => 'Deleted';

  @override
  String cpDeleteQ(String name) {
    return 'Delete $name?';
  }

  @override
  String get cpDeleteBody => 'This removes it from your career profile.';

  @override
  String cpListFull(int max) {
    return 'Limit reached: you can keep $max here.';
  }

  @override
  String get cpResume => 'Saved resume';

  @override
  String get cpResumeNone => 'No resume saved yet. Save one here and use it for every application.';

  @override
  String cpResumeRules(String types, int mb) {
    return '$types file, up to $mb MB.';
  }

  @override
  String get cpUploadResume => 'Upload resume';

  @override
  String get cpResumeReplace => 'Replace resume';

  @override
  String get cpResumeSaved => 'Resume saved';

  @override
  String get cpResumeDeleted => 'Resume deleted';

  @override
  String get cpResumeDeleteQ => 'Delete your saved resume?';

  @override
  String get cpResumeDeleteBody => 'Employers you already applied to can still open the copy they got.';

  @override
  String get cpFilesOpenFailed => 'Could not open your files. Try again.';

  @override
  String get cpSkills => 'Skills';

  @override
  String cpSkillsCount(int count, int max) {
    return '$count of $max added';
  }

  @override
  String get cpAddSkill => 'Add a skill';

  @override
  String get cpSkillSearch => 'Type a skill, like Excel or driving';

  @override
  String get cpSkillsFull => 'Skill limit reached';

  @override
  String cpRemoveSkill(String name) {
    return 'Remove $name';
  }

  @override
  String get cpExperience => 'Work experience';

  @override
  String get cpFresher => 'I am a fresher';

  @override
  String get cpFresherHelp => 'No work experience yet. Turn this on and employers will know.';

  @override
  String get cpAddExperience => 'Add work experience';

  @override
  String get cpEditExperience => 'Edit work experience';

  @override
  String get cpJobTitle => 'Job title';

  @override
  String get cpJobTitleHint => 'Like Sales executive';

  @override
  String get cpValJobTitle => 'your job title';

  @override
  String get cpCompany => 'Company';

  @override
  String get cpValCompany => 'the company name';

  @override
  String get cpStarted => 'Started';

  @override
  String get cpLeft => 'Left';

  @override
  String get cpMonth => 'Month';

  @override
  String get cpYear => 'Year';

  @override
  String get cpWorkHereNow => 'I work here now';

  @override
  String get cpPresent => 'Now';

  @override
  String get cpWhatYouDid => 'What you did there';

  @override
  String get cpWhatYouDidHint => 'Your work, tools and results';

  @override
  String get cpValWhatYouDid => 'what you did there';

  @override
  String get cpPickMonth => 'Pick a month.';

  @override
  String get cpStartFuture => 'The start cannot be in the future.';

  @override
  String get cpEndMissing => 'Pick the month you left, or turn on \"I work here now\".';

  @override
  String get cpEndBeforeStart => 'The end cannot be before the start.';

  @override
  String get cpEndFuture => 'The end cannot be in the future.';

  @override
  String get cpEducation => 'Education';

  @override
  String get cpEducationNone => 'Add your highest education first.';

  @override
  String get cpAddEducation => 'Add education';

  @override
  String get cpEditEducation => 'Edit education';

  @override
  String get cpLevel => 'Level';

  @override
  String get cpPickLevel => 'Pick your level.';

  @override
  String get cpCourse => 'Course or degree';

  @override
  String get cpCourseHint => 'Like B.Com or ITI Electrician';

  @override
  String get cpValCourse => 'the course or degree';

  @override
  String get cpInstitution => 'School or college';

  @override
  String get cpValInstitution => 'the school or college';

  @override
  String get cpEndYear => 'Year finished';

  @override
  String get cpEndYearHelp => 'Leave empty if you are still studying.';

  @override
  String get cpYearBad => 'Enter a year.';

  @override
  String get cpYearTooOld => 'Enter a year after 1950.';

  @override
  String get cpYearTooFar => 'That year is too far ahead.';

  @override
  String get cpStudying => 'Still studying';

  @override
  String get cpPreferences => 'Jobs you want';

  @override
  String cpPreferencesIntro(int max) {
    return 'Add up to $max. Turn one off to pause it.';
  }

  @override
  String get cpAddPreference => 'Add a job you want';

  @override
  String get cpEditPreference => 'Edit job you want';

  @override
  String get cpWantedJob => 'Job you want';

  @override
  String get cpWantedJobHint => 'Like Delivery driver';

  @override
  String get cpValWantedJob => 'the job you want';

  @override
  String get cpAnyCity => 'Any city';

  @override
  String get cpPreferenceActive => 'Looking for this now';

  @override
  String get cpPayNotice => 'Salary and joining';

  @override
  String get cpExpectedSalary => 'Expected salary per month';

  @override
  String get cpExpectedSalaryHelp => 'Leave empty to keep it to yourself.';

  @override
  String get cpSalaryTooBig => 'That amount is too large.';

  @override
  String get cpNotice => 'Notice period';

  @override
  String get cpVisibility => 'Who can find you';

  @override
  String get cpVisibleSwitch => 'Show my profile to employers';

  @override
  String get cpVisibleHelp =>
      'When on, employers searching for candidates can see your career profile. Your phone number and email stay hidden. Off by default.';

  @override
  String get cpUseSavedResume => 'Use my saved resume';

  @override
  String get cpUploadNewResume => 'Upload a new one';

  @override
  String get dashTitle => 'My dashboard';

  @override
  String get dashLine => 'Your job search at a glance';

  @override
  String get dashApplications => 'Applications';

  @override
  String get dashInProgress => 'In progress';

  @override
  String get dashInterviews => 'Interviews';

  @override
  String get dashOffers => 'Offers';

  @override
  String get dashAlerts => 'Job alerts';

  @override
  String get dashRecentApplications => 'Recent applications';

  @override
  String get dashSeeAll => 'See all';

  @override
  String get dashNoSaved => 'Tap the bookmark on a job to keep it here.';

  @override
  String get dashVisible => 'Employers can find your profile';

  @override
  String get dashHidden => 'Your profile is hidden from employers';

  @override
  String get authOr => 'or';

  @override
  String get authContinueGoogle => 'Continue with Google';

  @override
  String get authContinueLinkedIn => 'Continue with LinkedIn';

  @override
  String get authEmailLink => 'Email me a sign-in link';

  @override
  String get authEmailLinkHint => 'We send a link that signs you in once. No password needed.';

  @override
  String get authSendLink => 'Send link';

  @override
  String get authLinkSent => 'Check your email';

  @override
  String authLinkSentBody(String email, int minutes) {
    return 'If an account uses $email, a sign-in link is on its way. It works once, for $minutes minutes.';
  }

  @override
  String get authProviderFinishing => 'Signing you in…';

  @override
  String get authProviderFailed => 'Sign-in did not finish';

  @override
  String get authProviderStartAgain => 'Back to sign in';

  @override
  String get authProviderNoAccount => 'No account uses this email yet. Create one on the sign-up page first, then link it.';

  @override
  String get authMagicTitle => 'Sign in with your link';

  @override
  String get authMagicText => 'Press the button to sign in on this phone. The link works once.';

  @override
  String get authMagicButton => 'Sign me in';

  @override
  String get sigTitle => 'Passkeys and Google';

  @override
  String get sigIntro => 'Passkeys and the Google or LinkedIn accounts that can sign you in.';

  @override
  String get sigPasskeys => 'Passkeys';

  @override
  String get sigPasskeysNote => 'Add a passkey on the website. Here you can rename or remove one.';

  @override
  String get sigNoPasskeys => 'No passkeys yet.';

  @override
  String get sigSynced => 'Synced to your devices';

  @override
  String get sigOneDevice => 'On one device';

  @override
  String get sigNeverUsed => 'not used yet';

  @override
  String get sigLinked => 'Google and LinkedIn';

  @override
  String get sigNoLinked => 'None linked. Use the Google or LinkedIn button when you sign in to link one.';

  @override
  String get sigRename => 'Rename';

  @override
  String get sigNewName => 'Passkey name';

  @override
  String get sigRemove => 'Remove';

  @override
  String sigRemoveQ(String name) {
    return 'Remove \"$name\"?';
  }

  @override
  String get sigRemoveBody => 'It will stop signing you in.';

  @override
  String get blogLike => 'Like';

  @override
  String blogLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count likes', one: '1 like');
    return '$_temp0';
  }

  @override
  String get blogSavePost => 'Save post';

  @override
  String get blogUnsavePost => 'Remove from saved';

  @override
  String get blogPostSaved => 'Post saved';

  @override
  String get blogPostUnsaved => 'Removed from saved';

  @override
  String get blogFollow => 'Follow';

  @override
  String get blogFollowing => 'Following';

  @override
  String get blogReportPost => 'Report post';

  @override
  String get blogReportComment => 'Report comment';

  @override
  String get blogReportAnonymous => 'The writer is not told who reported.';

  @override
  String get blogReportThanks => 'Thanks. Our team will check it.';

  @override
  String get blogComments => 'Comments';

  @override
  String blogCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count comments', one: '1 comment');
    return '$_temp0';
  }

  @override
  String get blogCommentHint => 'Write a comment';

  @override
  String get blogReplyHint => 'Write a reply';

  @override
  String get blogPostComment => 'Post comment';

  @override
  String get blogReply => 'Reply';

  @override
  String get blogCommentHeld => 'Your comment is waiting for review. Only you can see it until then.';

  @override
  String get blogCommentHeldTag => 'Waiting for review';

  @override
  String get blogCommentsEmpty => 'No comments yet. Be the first to write one.';

  @override
  String get blogSignInToComment => 'Log in to like, save and comment.';

  @override
  String blogCommentTooShort(int n) {
    return 'Write at least $n characters.';
  }

  @override
  String get blogDeleteCommentQ => 'Delete this comment?';

  @override
  String get blogDeleteCommentBody => 'It will be removed for everyone.';

  @override
  String get blogCommentDeleted => 'Comment deleted';

  @override
  String get blogMoreComments => 'Show more comments';

  @override
  String get blogMyPosts => 'My blog posts';

  @override
  String get blogSavedPosts => 'Saved posts';

  @override
  String get blogMyPostsIntro => 'Your posts and where each one is in review. You write and edit them on the website.';

  @override
  String get blogWriteOnWeb => 'Write on the website';

  @override
  String get blogMyPostsEmpty => 'You have not written a post yet';

  @override
  String get blogMyPostsEmptyBody => 'Share what you know about jobs and work. Every post is checked before it goes live.';

  @override
  String get blogSavedEmpty => 'No saved posts yet';

  @override
  String get blogSavedEmptyBody => 'Tap the bookmark on a post to read it later.';

  @override
  String get blogEditPending => 'Your latest edit is waiting for review. Readers see the old text until then.';

  @override
  String blogEditRejected(String reason) {
    return 'Your last edit was not approved: $reason';
  }

  @override
  String blogNotApproved(String reason) {
    return 'Not approved: $reason';
  }

  @override
  String get blogNewsletter => 'Weekly blog email';

  @override
  String blogNewsletterBody(String email) {
    return 'The best new posts, once a week, to $email.';
  }

  @override
  String get blogNewsletterNeedsEmail => 'Add and verify an email address to get it.';

  @override
  String get blogNewsletterOn => 'You will get the weekly blog email.';

  @override
  String get blogNewsletterOff => 'Weekly blog email turned off.';

  @override
  String get matchForYou => 'Jobs for you';

  @override
  String get matchForYouLine => 'Picked from your skills, the jobs you want and what you looked at lately.';

  @override
  String get matchThin => 'Add your skills and the job you want, and we will pick jobs for you.';

  @override
  String get matchThinAction => 'Fill in your profile';

  @override
  String get matchNone => 'No open job fits your profile right now. New jobs come in every day.';

  @override
  String get matchHide => 'Not interested';

  @override
  String get matchHidden => 'Hidden. You will not see it again.';

  @override
  String matchScore(int score) {
    return '$score% match';
  }

  @override
  String matchWhySkills(int count) {
    return 'Skills that match: $count';
  }

  @override
  String matchWhyTitle(String name) {
    return 'Fits \"$name\"';
  }

  @override
  String matchWhyCity(String name) {
    return 'In $name';
  }

  @override
  String get matchWhyRemote => 'Work from home';

  @override
  String get matchWhySalary => 'Pays what you asked for';

  @override
  String matchWhyType(String name) {
    return '$name, as you want';
  }

  @override
  String get matchWhyExperience => 'Fits your experience';

  @override
  String get matchWhyBehaviour => 'Like jobs you looked at';

  @override
  String get matchInvites => 'Invitations to apply';

  @override
  String get matchInvitesLine => 'Employers who found your profile and want you to apply.';

  @override
  String get matchNoInvites => 'No invitations yet';

  @override
  String get matchNoInvitesBody => 'Turn on \"Let employers find my profile\" and keep your skills up to date.';

  @override
  String get matchAccept => 'Accept';

  @override
  String get matchDecline => 'Decline';

  @override
  String get matchStatusPending => 'Waiting for you';

  @override
  String get matchStatusAccepted => 'Accepted';

  @override
  String get matchStatusDeclined => 'Declined';

  @override
  String matchProfileViews(int count, int days) {
    return 'Companies that opened your profile in the last $days days: $count';
  }

  @override
  String get matchPicked => 'Picked for you';

  @override
  String get matchPopular => 'Popular near you';

  @override
  String updateForceTitle(String siteName) {
    return 'Update $siteName to go on';
  }

  @override
  String get updateSoftTitle => 'A new version is ready';

  @override
  String get updateMessage => 'A new version is ready, with fixes and new features.';

  @override
  String get updateForceNote => 'This version no longer works. It takes a minute.';

  @override
  String get updateNow => 'Update now';

  @override
  String get updateLater => 'Later';

  @override
  String get updateStoreFailed => 'Could not open the app store. Update the app from there.';

  @override
  String get accEarnToolUse => 'Use any free tool while logged in. Each tool pays once a day.';

  @override
  String get accEarnShareVisit => 'Paid when someone opens a link you shared. Your own visits do not count.';

  @override
  String get accEarnProfile => 'Fill in every part of your profile. Pays once.';

  @override
  String get accEarnFirstPost => 'Put up your first ad or job. Pays once.';

  @override
  String get accUseTools => 'See tools';

  @override
  String get accEditProfile => 'Edit profile';

  @override
  String get accPostNow => 'Post now';

  @override
  String accUsedWeek(int used, int cap) {
    return '$used of $cap this week';
  }

  @override
  String accEarnFrom(String date) {
    return 'New accounts start earning coins on $date. This keeps fake accounts out.';
  }

  @override
  String get accFrozenSpend => 'Spending coins is on hold too.';

  @override
  String accRefundedAgo(String ago) {
    return 'Coins back for unused days · $ago';
  }

  @override
  String accReversedAgo(String ago) {
    return 'Taken back by the team · $ago';
  }

  @override
  String get accRefundNote => 'If a post goes down before its unlock ends, the unused coins come back.';

  @override
  String get shopPerkBoost => 'Boosted';

  @override
  String get shopPerkBump => 'Bumped';

  @override
  String get shopPerkHighlight => 'Highlighted';

  @override
  String get shopPerkJob => 'Featured job';

  @override
  String get shopPerkLocalJob => 'Featured local job';

  @override
  String get shopPerkExtraPost => 'Extra free post';

  @override
  String shopPerkUntil(String perk, String title, String date) {
    return '$perk: $title until $date';
  }

  @override
  String get shopPickPost => 'Which post?';

  @override
  String get shopNoPosts => 'Nothing to put this on yet';

  @override
  String get shopNoPostsBody => 'Post first, then come back here.';

  @override
  String get shopPickSection => 'Which section do you want one more free post in?';

  @override
  String shopSectionLeft(int left, int allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left of $allowed free left',
      one: '$left of $allowed free left',
      zero: 'All $allowed free posts used',
    );
    return '$_temp0';
  }

  @override
  String get shopFreeLeft => 'Free posts left';

  @override
  String shopDoneUntil(String date) {
    return 'Done. It runs until $date.';
  }

  @override
  String shopConfirmOn(String title) {
    return 'For: $title';
  }

  @override
  String perfHead(int days) {
    return 'Your numbers, last $days days';
  }

  @override
  String get perfLive => 'Live';

  @override
  String get perfViews => 'Views';

  @override
  String get perfChats => 'Chats';

  @override
  String get perfAnswered => 'Answered';

  @override
  String get perfReplyTime => 'Usual reply time';

  @override
  String get perfNumbers => 'Numbers shown';

  @override
  String get perfOffers => 'Offers';

  @override
  String get perfSold => 'Sold here';

  @override
  String get perfCalls => 'Calls and WhatsApp';

  @override
  String get perfInterested => 'Interested';

  @override
  String get perfFilled => 'Filled';

  @override
  String get perfMin => 'min';

  @override
  String get perfHours => 'h';

  @override
  String get perfTip => 'People talk to you more when you answer within an hour.';

  @override
  String get gamesShare => 'Share';

  @override
  String gamesShareText(String game, String site, String link) {
    return 'Play $game with me on $site: $link';
  }

  @override
  String get adsStepDetailsHeadProperty => 'Describe your property';

  @override
  String get adsTitleHintProperty => 'Type, size and area, like 2 BHK flat in Baner';

  @override
  String get adsDescriptionHintProperty => 'Size, floor, facing, parking, water and what is nearby';

  @override
  String get adsStepDetailsHeadService => 'Describe your service';

  @override
  String get adsTitleHintService => 'The service and the areas you cover';

  @override
  String get adsDescriptionHintService => 'What you do, your experience, timings and charges';

  @override
  String attrDateFrom(String label, String date) {
    return '$label can be $date or later.';
  }

  @override
  String attrDateUntil(String label, String date) {
    return '$label can be $date or earlier.';
  }

  @override
  String get adsShare => 'Share';

  @override
  String adsShareText(String title, String site, String link) {
    return '$title on $site: $link';
  }

  @override
  String get adsCopyLink => 'Copy link';

  @override
  String get adsFilters => 'Filters';

  @override
  String adsFiltersOn(int count) {
    return 'Filters ($count)';
  }

  @override
  String get adsFilterCategory => 'Category';

  @override
  String adsFilterAllIn(String vertical) {
    return 'All of $vertical';
  }

  @override
  String get adsFilterPrice => 'Price';

  @override
  String get adsFilterMin => 'Min';

  @override
  String get adsFilterMax => 'Max';

  @override
  String get adsFilterPostedBy => 'Posted by';

  @override
  String get adsFilterPosted => 'Posted';

  @override
  String get adsFilterAnyTime => 'Any time';

  @override
  String get adsFilterClear => 'Clear all';

  @override
  String get adsFilterShow => 'Show results';

  @override
  String get adsFilterRangeBad => 'The lowest cannot be more than the highest.';

  @override
  String get adsFilterPickSection => 'Pick a section above to filter by its details.';

  @override
  String adsMoreNear(String city) {
    return 'More ads near $city';
  }

  @override
  String get adsMoreNearBody => 'Nearby cities first, then the rest of India.';

  @override
  String get adsTakePhoto => 'Take photo';

  @override
  String adsSearchField(String field) {
    return 'Search $field';
  }

  @override
  String get adsPickerNoMatch => 'No match. Try another spelling.';

  @override
  String get adsSellFaster => 'Sell faster';

  @override
  String get adsSellFasterBody => 'Feature this ad with coins: it shows above the others for a few days.';

  @override
  String get adsBoostWithCoins => 'Boost with coins';

  @override
  String get adsYourAd => 'Your ad';

  @override
  String get adsPostJobsSub => 'For employers: hire staff';

  @override
  String get adsPostLocalSub => 'Daily, part-time or home work';

  @override
  String get adsNeedEmployer => 'Job posts need an employer account';

  @override
  String get adsNeedEmployerBody =>
      'Your account is not an employer account. Sign up with an employer account to post jobs and review applicants. For local work like drivers or helpers, post a local job instead.';

  @override
  String get adsEmployerOnWeb => 'Career jobs are posted on the website, where you also see applicants.';

  @override
  String get adsOpenWebsite => 'Open the website';
}
