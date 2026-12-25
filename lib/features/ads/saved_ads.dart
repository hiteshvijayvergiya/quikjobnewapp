import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import 'ads_repository.dart';

/// Saved or not per ad id, for the signed-in person (web adViewer). Hearts ask for their ad with [want]; the asks of
/// one frame go out as one listing-state call. Starts empty again when someone else signs in.
final savedAdsProvider = NotifierProvider<SavedAds, Map<int, bool>>(SavedAds.new);

class SavedAds extends Notifier<Map<int, bool>> {
  final _pending = <int>{};
  final _asked = <int>{};
  var _queued = false;

  @override
  Map<int, bool> build() {
    ref.watch(sessionProvider.select((s) => s.value?.id));
    _pending.clear();
    _asked.clear();
    return const {};
  }

  /// Safe to call from build: it only schedules the lookup.
  void want(int id) {
    if (_asked.contains(id) || ref.read(sessionProvider).value == null) return;
    _asked.add(id);
    _pending.add(id);
    // a microtask runs after the frame's builds, so all hearts of one frame share a call (and no timer outlives a test)
    if (!_queued) {
      _queued = true;
      scheduleMicrotask(_flush);
    }
  }

  Future<void> _flush() async {
    _queued = false;
    final ids = _pending.toList();
    _pending.clear();
    try {
      final got = await ref.read(adsRepositoryProvider).savedStates(ids);
      if (ref.mounted) state = {...state, ...got};
    } on Object {
      // the hearts are a nicety: they show unsaved, and a tap still saves
    }
  }

  /// Saves or unsaves at once on screen, and puts it back when the API refuses.
  Future<void> toggle(ListingCard card) async {
    final now = !(state[card.id] ?? false);
    state = {...state, card.id: now};
    try {
      await ref.read(adsRepositoryProvider).setSaved(card.id, now);
    } on Object {
      if (ref.mounted) state = {...state, card.id: !now};
      rethrow;
    }
    // EVENT_PROPS has `save` only; an unsave is not reported
    if (now) {
      ref.read(trackerProvider).track('save', {
        'subject': 'listing',
        'id': card.id,
        'vertical': card.vertical,
        'category': card.categorySlug,
        'city': card.citySlug,
      });
    }
  }
}

/// Saving needs an account: a guest goes to sign in and comes back to [from].
Future<void> toggleSavedAd(BuildContext context, WidgetRef ref, ListingCard card, {required String from}) async {
  if (ref.read(sessionProvider).value == null) {
    unawaited(context.push(Uri(path: '/auth/login', queryParameters: {'from': from}).toString()));
    return;
  }
  final wasSaved = ref.read(savedAdsProvider)[card.id] ?? false;
  try {
    await ref.read(savedAdsProvider.notifier).toggle(card);
    if (context.mounted) showMessage(context, wasSaved ? context.l10n.savedRemoved : context.l10n.adsSavedMsg);
  } on ApiException catch (e) {
    if (context.mounted) showMessage(context, e.formMessage);
  }
}

/// The heart on an ad card (SaveAdButton on the web).
class SaveHeart extends ConsumerWidget {
  const SaveHeart(this.card, {super.key, this.onPhoto = false});
  final ListingCard card;

  /// Drawn on a photo: a round light backdrop keeps it visible on any picture.
  final bool onPhoto;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.qj;
    ref.read(savedAdsProvider.notifier).want(card.id);
    final saved = ref.watch(savedAdsProvider.select((m) => m[card.id] ?? false));
    return IconButton(
      tooltip: saved ? context.l10n.adsRemoveFromSaved : context.l10n.commonSave,
      isSelected: saved,
      style: onPhoto ? IconButton.styleFrom(backgroundColor: c.surface.withValues(alpha: 0.9)) : null,
      onPressed: () => toggleSavedAd(context, ref, card, from: GoRouterState.of(context).uri.toString()),
      icon: QjIcon(QjIcons.heart, size: 18, color: saved ? c.rose : c.ink2),
    );
  }
}
