import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/locale.dart';
import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../auth/session.dart';

/* What the automatic messages need to know from the app (web/src/lib/reminders.ts). Both fail quietly. */

/// Tells the API the language on screen, for the signed-in person: at start, after a sign-in and when it changes.
final languageSyncProvider = FutureProvider<void>((ref) async {
  final me = ref.watch(sessionProvider.select((s) => s.value?.id));
  final locale = ref.watch(localeProvider) ?? ref.watch(autoLocaleProvider);
  // toString gives the shared form, "hi_Latn"
  if (me != null) await _put(ref.watch(apiProvider), '/v1/me/language', {'language': locale.toString()});
});

/// The form that was started (StartedKind in shared/src/enums.ts).
enum Started {
  postAd('post_ad'),
  postLocalJob('post_local_job'),
  applyJob('apply_job');

  const Started(this.value);
  final String value;
}

/// Only which form, never what is in it. The API forgets it when the form is sent or saved. Guests are left out.
Future<void> tellStarted(WidgetRef ref, Started kind, {int? jobId}) async {
  if (ref.read(sessionProvider).value == null) return;
  await _put(ref.read(apiProvider), '/v1/me/started', {'kind': kind.value, 'jobId': ?jobId});
}

Future<void> _put(ApiClient api, String path, Map<String, Object> body) async {
  try {
    await api.put(path, body);
  } catch (e) {
    // offline: no reminder, nothing for the person to do
    debugPrint('[reminders] ${e.runtimeType}');
  }
}
