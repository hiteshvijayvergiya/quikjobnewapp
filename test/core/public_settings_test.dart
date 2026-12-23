import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/core/config/public_settings.dart';

void main() {
  test('every setting falls back to the shared default when the API leaves it out', () {
    const s = PublicSettings({});
    final read = <Object Function()>[
      () => s.siteName,
      () => s.supportEmail,
      () => s.maintenance,
      () => s.signupOpen,
      () => s.defaultCountry,
      () => s.passwordMin,
      () => s.passwordMax,
      () => s.phoneCountryCode,
      () => s.phonePattern,
      () => s.phoneExample,
      () => s.otpLength,
      () => s.otpResendSec,
      () => s.bioMax,
      () => s.deleteGraceDays,
      () => s.notificationsPageSize,
      () => s.jobsPageSize,
      () => s.listingsPageSize,
      () => s.localJobsPageSize,
      () => s.blogPageSize,
      () => s.toolsPageSize,
      () => s.gamesPageSize,
      () => s.localJobTitleMin,
      () => s.localJobTitleMax,
      () => s.localJobDescriptionMin,
      () => s.localJobDescriptionMax,
      () => s.localJobVacanciesMax,
      () => s.localJobFreePosts,
      () => s.localJobFreePostsDays,
      () => s.localJobAutoPublish,
      () => s.localJobExpiryDays,
      () => s.localJobRenewWindowDays,
      () => s.listingTitleMin,
      () => s.listingTitleMax,
      () => s.listingDescriptionMin,
      () => s.listingDescriptionMax,
      () => s.listingPhotosMin,
      () => s.listingPhotosMax,
      () => s.listingRenewWindowDays,
      () => s.listingAutoPublish,
      () => s.analyticsBatchMax,
      () => s.imageMaxMb,
      () => s.imageTypes,
      () => s.resumeMaxMb,
      () => s.resumeTypes,
      () => s.chatMaxMb,
      () => s.chatTypes,
      () => s.adsEnabled,
      () => s.admobBannerAndroid,
      () => s.adsFeedEvery,
      () => s.chatMessageMax,
      () => s.chatPageSize,
      () => s.chatPollSec,
    ];
    for (final r in read) {
      expect(r, returnsNormally);
    }
    expect(s.siteName, 'QuikJob');
    expect(RegExp(s.phonePattern).hasMatch('9876543210'), isTrue);
    expect(s.chatTypes, contains('pdf'));
  });

  test('a value from the API wins over the default, a wrong type falls back', () {
    const s = PublicSettings({'jobs.page_size': 7, 'general.site_name': 42});
    expect(s.jobsPageSize, 7);
    expect(s.siteName, 'QuikJob');
  });
}
