/// One choice of an enum, as /v1/meta/enums serves it.
class EnumOption {
  const EnumOption(this.value, this.label);
  final String value;
  final String label;
}

/// Every label the app shows for a stored value comes from here (served by the API from shared/src/enums.ts),
/// so an English label changed in shared shows in the app without a new build. Other languages: enum_labels.g.dart.
class EnumRegistry {
  EnumRegistry(this._enums);

  factory EnumRegistry.fromJson(Map<String, dynamic> json) => EnumRegistry({
    for (final e in json.entries)
      if (e.value is List)
        e.key: [
          for (final o in e.value as List)
            if (o is Map && o['value'] is String && o['label'] is String) EnumOption(o['value'] as String, o['label'] as String),
        ],
  });

  final Map<String, List<EnumOption>> _enums;

  /// The same choices with the labels of one language; a value it does not have keeps the API's English label.
  EnumRegistry translated(Map<String, Map<String, String>>? labels) => labels == null
      ? this
      : EnumRegistry({
          for (final MapEntry(key: name, value: byValue) in labels.entries)
            if (!_enums.containsKey(name)) name: [for (final l in byValue.entries) EnumOption(l.key, l.value)],
          for (final MapEntry(key: name, value: options) in _enums.entries)
            name: [for (final o in options) EnumOption(o.value, labels[name]?[o.value] ?? o.label)],
        });

  /// All choices of one enum in their order, empty for an unknown enum.
  List<EnumOption> options(String enumName) => _enums[enumName] ?? const [];

  /// The label for a value. An unknown value (a newer API than this build) shows readably instead of failing.
  String label(String enumName, String? value) {
    if (value == null) return '';
    for (final o in options(enumName)) {
      if (o.value == value) return o.label;
    }
    return _readable(value);
  }

  static String _readable(String value) {
    final s = value.replaceAll('_', ' ');
    return s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
  }
}

/// Enum names used by screens, so a typo is a compile error rather than a blank label.
abstract final class Enums {
  static const accountType = 'AccountType';
  static const errorCode = 'ErrorCode';
  static const vertical = 'Vertical';
  static const workMode = 'WorkMode';
  static const employmentType = 'EmploymentType';
  static const hiringType = 'HiringType';
  static const salaryPeriod = 'SalaryPeriod';
  static const education = 'Education';
  static const noticePeriod = 'NoticePeriod';
  static const jobPerk = 'JobPerk';
  static const jobDocument = 'JobDocument';
  static const interviewStep = 'InterviewStep';
  static const questionType = 'QuestionType';

  /// Not an API enum: the walk-in, campus and job fair fields (HIRING_DETAIL_FIELDS keys).
  static const hiringDetail = 'HiringDetail';
  static const jobSort = 'JobSort';
  static const listingSort = 'ListingSort';
  static const alertFrequency = 'AlertFrequency';
  static const listingPriceType = 'ListingPriceType';
  static const listingPricePer = 'ListingPricePer';
  static const listingSellerKind = 'ListingSellerKind';
  static const postedWithin = 'PostedWithin';
  static const otpPurpose = 'OtpPurpose';
  static const accountStatus = 'AccountStatus';
  static const localJobPostType = 'LocalJobPostType';
  static const localJobStatus = 'LocalJobStatus';
  static const localJobPayPeriod = 'LocalJobPayPeriod';
  static const localJobShift = 'LocalJobShift';
  static const localJobSort = 'LocalJobSort';
  static const localJobReportReason = 'LocalJobReportReason';
  static const localJobRejectReason = 'LocalJobRejectReason';
  static const localJobContactVia = 'LocalJobContactVia';
  static const blogSort = 'BlogSort';
  static const blogPostStatus = 'BlogPostStatus';
  static const blogRejectReason = 'BlogRejectReason';
  static const blogReportReason = 'BlogReportReason';
  static const toolBadge = 'ToolBadge';
  static const gameDifficulty = 'GameDifficulty';
  static const chatInboxFilter = 'ChatInboxFilter';
  static const chatSubjectType = 'ChatSubjectType';
  static const chatOfferStatus = 'ChatOfferStatus';
  static const chatOfferAction = 'ChatOfferAction';
  static const chatSystemEvent = 'ChatSystemEvent';
  static const chatReportReason = 'ChatReportReason';
  static const chatRiskFlag = 'ChatRiskFlag';
  static const listingStatus = 'ListingStatus';
  static const listingRejectReason = 'ListingRejectReason';
  static const listingSoldWhere = 'ListingSoldWhere';
  static const jobStatus = 'JobStatus';
  static const applicationStage = 'ApplicationStage';
  static const companyKind = 'CompanyKind';
  static const companySize = 'CompanySize';
  static const projectStatus = 'ProjectStatus';
  static const clientKind = 'ClientKind';
  static const notificationTopic = 'NotificationTopic';
  static const notificationChannel = 'NotificationChannel';
  static const privacyOption = 'PrivacyOption';
  static const coinEarnType = 'CoinEarnType';
  static const inviteStatus = 'InviteStatus';
  static const inviteRejectReason = 'InviteRejectReason';
  static const verificationKind = 'VerificationKind';
  static const verificationStatus = 'VerificationStatus';
  static const verificationReason = 'VerificationReason';
  static const identityDocument = 'IdentityDocument';
  static const reviewRelation = 'ReviewRelation';
  static const reviewStatus = 'ReviewStatus';
  static const reviewHideReason = 'ReviewHideReason';
  static const reviewReportReason = 'ReviewReportReason';
  static const restrictionKind = 'RestrictionKind';
  static const restrictionReason = 'RestrictionReason';
  static const appealStatus = 'AppealStatus';
  static const courseLevel = 'CourseLevel';
}
