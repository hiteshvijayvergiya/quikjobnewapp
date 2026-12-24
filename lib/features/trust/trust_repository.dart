import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/locale.dart';
import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';
import '../auth/session.dart';
import '../growth/growth_repository.dart';

/// MyVerification in shared: one request to be checked, without the document or its whole number.
class Verification {
  Verification.fromJson(Json j)
    : id = j.integer('id'),
      status = j.str('status'),
      documentType = j.strOr('documentType'),
      numberEnd = j.str('numberEnd'),
      reason = j.strOr('reason'),
      note = j.strOr('note'),
      at = j.time('decidedAt') ?? j.time('createdAt');

  final int id;
  final String status, numberEnd;
  final String? documentType, reason, note;

  /// The decision, else when it was sent.
  final DateTime? at;
}

/// GET /v1/me/verifications (MyVerifications in shared).
class Verifications {
  Verifications.fromJson(Json j)
    : kinds = [
        for (final k in j.objs('kinds'))
          (kind: k.str('kind'), latest: k.obj('latest') == null ? null : Verification.fromJson(k.obj('latest')!), canSend: k.flag('canSend')),
      ],
      company = j.nameOf('company'),
      needsCompany = j.flag('needsCompany');

  final List<({String kind, Verification? latest, bool canSend})> kinds;
  final String? company;
  final bool needsCompany;
}

/// PublicReview, with the fields a writer (MyReview) or the reviewed side (ReceivedReview) also gets.
class Review {
  Review.fromJson(Json j)
    : id = j.integer('id'),
      stars = j.integer('stars'),
      title = j.strOr('title'),
      text = j.str('text'),
      relation = j.strOr('relation'),
      author = j.strOr('author'),
      createdAt = j.time('createdAt'),
      reply = j.obj('reply')?.strOr('text') ?? j.strOr('replyText'),
      subject = j.strOr('subject') ?? '',
      subjectId = j.intOr('subjectId') ?? 0,
      subjectName = j.strOr('subjectName') ?? '',
      status = j.strOr('status'),
      hideReason = j.strOr('hideReason'),
      hideNote = j.strOr('hideNote'),
      canEdit = j.flag('canEdit'),
      canReply = j.flag('canReply'),
      replyStatus = j.strOr('replyStatus');

  final int id, stars, subjectId;
  final String text, subject, subjectName;
  final String? title, relation, author, reply, status, hideReason, hideNote, replyStatus;
  final DateTime? createdAt;
  final bool canEdit, canReply;
}

/// One page of approved reviews with ReviewSummary; [average] is null until there are enough.
class ReviewList {
  const ReviewList(this.rows, this.count, this.average, [this.gate]);
  final List<Review> rows;
  final int count;
  final num? average;

  /// The login wall after [rows]; null when this person gets all of them.
  final GateLock? gate;
}

typedef ToReview = ({int sellerId, String sellerName, String title});

/// GET /v1/me/reviews (MyReviews in shared).
class MyReviews {
  MyReviews.fromJson(Json j)
    : toWrite = [for (final d in j.objs('toWrite')) (sellerId: d.integer('sellerId'), sellerName: d.str('sellerName'), title: d.str('listingTitle'))],
      written = [for (final r in j.objs('written')) Review.fromJson(r)],
      received = [for (final r in j.objs('received')) Review.fromJson(r)];

  final List<ToReview> toWrite;
  final List<Review> written, received;
}

/// Whose reviews: a company or a seller (ReviewSubject), and their id.
typedef Subject = ({String kind, int id});

/// Verification requests, reviews and feedback (api routes/verify.ts).
class TrustRepository {
  TrustRepository(this._api);
  final ApiClient _api;

  Future<Verifications> verifications() async => Verifications.fromJson((await _api.get('/v1/me/verifications')).map);

  Future<void> sendDocuments(String kind, {String? documentType, required String number, required List<String> mediaIds}) =>
      _api.put('/v1/me/verifications/$kind', {'documentType': documentType, 'number': number, 'mediaIds': mediaIds, 'consent': true});

  Future<void> withdraw(int id) => _api.post('/v1/me/verifications/$id/withdraw');

  Future<ReviewList> reviews(Subject s, {int page = 1, String? lang}) async {
    final res = await _api.get('/v1/reviews/${s.kind}/${s.id}', query: {'page': page, 'lang': lang});
    final summary = res.meta!.obj('summary')!;
    final gate = res.meta!.obj('gate');
    return ReviewList(
      [for (final r in res.list) Review.fromJson(r as Json)],
      summary.integer('count'),
      summary.numOr('average'),
      gate == null ? null : GateLock.fromJson(gate),
    );
  }

  Future<({Review? mine, bool canWrite})> state(Subject s) async {
    final j = (await _api.get('/v1/me/reviews/${s.kind}/${s.id}')).map;
    return (mine: j.obj('mine') == null ? null : Review.fromJson(j.obj('mine')!), canWrite: j.flag('canWrite'));
  }

  Future<Review> save(Subject s, {required int stars, String? title, required String text, String? relation}) async =>
      Review.fromJson((await _api.put('/v1/me/reviews/${s.kind}/${s.id}', {'stars': stars, 'title': title, 'text': text, 'relation': relation})).map);

  Future<void> delete(int id) => _api.delete('/v1/me/reviews/$id');
  Future<void> reply(int id, String text) => _api.post('/v1/me/reviews/$id/reply', {'text': text});
  Future<void> report(int id, String reason, String note) =>
      _api.post('/v1/reviews/$id/report', {'reason': reason, if (note.trim().isNotEmpty) 'note': note.trim()});
  Future<MyReviews> mine() async => MyReviews.fromJson((await _api.get('/v1/me/reviews')).map);
  Future<void> feedback(int stars, String text) => _api.post('/v1/me/feedback', {'stars': stars, 'text': text});
}

final trustRepositoryProvider = Provider<TrustRepository>((ref) => TrustRepository(ref.watch(apiProvider)));

final verificationsProvider = FutureProvider.autoDispose<Verifications>((ref) => ref.watch(trustRepositoryProvider).verifications());
final myReviewsProvider = FutureProvider.autoDispose<MyReviews>((ref) => ref.watch(trustRepositoryProvider).mine());
final reviewsProvider = FutureProvider.autoDispose.family<ReviewList, Subject>((ref, s) {
  // signing in opens what a login wall kept back
  ref.watch(sessionProvider.select((v) => v.value?.id));
  return ref.watch(trustRepositoryProvider).reviews(s, lang: ref.watch(screenLocaleProvider).toString());
});

/// What the signed-in person may write here; null when signed out.
final reviewStateProvider = FutureProvider.autoDispose.family<({Review? mine, bool canWrite})?, Subject>((ref, s) async {
  if (ref.watch(sessionProvider).value == null) return null;
  return ref.watch(trustRepositoryProvider).state(s);
});
