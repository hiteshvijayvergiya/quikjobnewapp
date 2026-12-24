import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/json.dart';

/// MyRestriction in shared: one thing our team paused on this account, and the appeal against it.
class Limit {
  Limit.fromJson(Json j)
    : id = j.integer('id'),
      kind = j.str('kind'),
      reason = j.str('reason'),
      note = j.strOr('note'),
      until = j.time('until'),
      active = j.flag('active'),
      canAppeal = j.flag('canAppeal'),
      appeal = switch (j.obj('appeal')) {
        null => null,
        final a => (text: a.str('text'), status: a.str('status'), answer: a.strOr('answer')),
      };

  final int id;
  final String kind, reason;
  final String? note;

  /// When it ends or ended; null while active: until our team lifts it.
  final DateTime? until;
  final bool active, canAppeal;
  final ({String text, String status, String? answer})? appeal;
}

/// Newest first, with the ones that ended.
final limitsProvider = FutureProvider.autoDispose<List<Limit>>(
  (ref) async => [for (final j in (await ref.watch(apiProvider).get('/v1/me/restrictions')).list) Limit.fromJson(j as Json)],
);
