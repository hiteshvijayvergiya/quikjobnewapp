import 'dart:typed_data';

import '../../core/config/public_settings.dart';
import '../../core/json.dart';
import '../../core/validation/attributes.dart';
import '../../core/validation/validators.dart';
import '../local_jobs/local_job_form_rules.dart' show longText, parseAmount;

/// The post-ad form's steps, as on the web (lib/listings/post-steps.ts).
enum AdStep { category, details, photos, price, review }

const _fieldStep = {
  'categoryId': AdStep.category,
  'title': AdStep.details,
  'description': AdStep.details,
  'attributes': AdStep.details,
  'photoIds': AdStep.photos,
  'priceType': AdStep.price,
  'price': AdStep.price,
  'pricePer': AdStep.price,
  'sellerKind': AdStep.price,
  'cityId': AdStep.price,
  'localityId': AdStep.price,
  'lat': AdStep.price,
  'lng': AdStep.price,
};

/// The step that shows a field ("attributes.brand" is on details); errors of no field belong to the review step.
AdStep stepOfAdField(String key) => _fieldStep[key.split('.').first] ?? AdStep.review;

/// PRICED_TYPES in shared: price types that carry an amount.
const pricedTypes = {'fixed', 'negotiable'};

/// The amount rule for ads in shared (z.coerce.number().int().min(0).max(1_000_000_000_000)).
const _adAmountMax = 1000000000000;

/// Limits for the form, from public settings (listingWriteLimits in shared, plus listings.photos_min).
class AdLimits {
  AdLimits.of(PublicSettings s)
    : titleMin = s.listingTitleMin,
      titleMax = s.listingTitleMax,
      descriptionMin = s.listingDescriptionMin,
      descriptionMax = s.listingDescriptionMax,
      photosMin = s.listingPhotosMin,
      photosMax = s.listingPhotosMax;

  final int titleMin, titleMax, descriptionMin, descriptionMax, photosMin, photosMax;
}

/// One photo on the form. Each uploads as soon as it is picked; [mediaId] is set once it is ready.
class AdPhotoItem {
  AdPhotoItem({required this.key, this.mediaId, this.url, this.bytes, this.state = PhotoState.done, this.progress = 1, this.error});

  final String key;
  String? mediaId;

  /// The stored photo's URL (edit), or null for a new pick, which shows from [bytes].
  final String? url;
  Uint8List? bytes;
  PhotoState state;

  /// 0..1 through the three upload steps.
  double progress;
  String? error;
}

enum PhotoState { uploading, done, error }

/// What the seller typed, as typed. [validateAd] turns it into the API body.
class AdFormValues {
  int? categoryId;
  String title = '';
  String description = '';
  Map<String, Object?> attributes = {};
  List<AdPhotoItem> photos = [];
  String priceType = 'negotiable';
  String price = '';
  String pricePer = 'total';

  /// ListingSellerKind, or null to let the API work it out from the account type.
  String? sellerKind;
  int? cityId;
  int? localityId;

  List<String> get readyPhotoIds => [
    for (final p in photos)
      if (p.state == PhotoState.done && p.mediaId != null) p.mediaId!,
  ];
}

/// listingCreateSchema and listingProblems in shared, for the app, plus the checks only the device can make
/// (photos still uploading or failed). [publish] false checks a draft, which may leave the category's required
/// fields and the photo minimum for later. Returns the API body (without `submit`) and the errors keyed by field
/// path, as the API's fieldErrors are.
({Json body, Map<String, String> errors}) validateAd(AdFormValues v, List<CategoryField> fields, AdLimits l, {required bool publish, DateTime? now}) {
  final errors = <String, String>{};
  void add(String key, String? message) {
    if (message != null) errors.putIfAbsent(key, () => message);
  }

  if (v.categoryId == null) add('categoryId', 'Pick a category.');
  add('title', Validators.text(v.title, 'the ad title', min: l.titleMin, max: l.titleMax));
  add('description', longText(v.description, 'the description', min: l.descriptionMin, max: l.descriptionMax));

  final attrs = checkAttributes(publish ? fields : [for (final f in fields) f.optional], v.attributes, now: now);
  attrs.errors.forEach(add);

  final ready = v.readyPhotoIds;
  if (v.photos.any((p) => p.state == PhotoState.uploading)) {
    add('photoIds', 'Wait for the photos to finish uploading.');
  } else if (v.photos.any((p) => p.state == PhotoState.error)) {
    add('photoIds', 'Remove the photos that failed to upload, or add them again.');
  } else if (ready.length > l.photosMax) {
    add('photoIds', 'Add at most ${l.photosMax} photos.');
  } else if (publish && ready.length < l.photosMin) {
    add('photoIds', 'Add at least ${l.photosMin} photo${l.photosMin == 1 ? '' : 's'}.');
  }

  final priced = pricedTypes.contains(v.priceType);
  final (amount, amountError) = priced ? parseAmount(v.price, max: _adAmountMax) : (null, null);
  add('price', amountError);
  if (priced && amountError == null && amount == null) add('price', 'Enter the price.');

  if (v.cityId == null) add('cityId', 'Pick a city from the list.');

  return (
    body: {
      'categoryId': v.categoryId,
      'title': Validators.collapse(v.title),
      'description': v.description.trim(),
      'attributes': attrs.values,
      'photoIds': ready,
      'priceType': v.priceType,
      'price': amount,
      'pricePer': priced ? v.pricePer : 'total',
      'sellerKind': ?v.sellerKind,
      'cityId': v.cityId,
      'localityId': v.localityId,
    },
    errors: errors,
  );
}
