import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../features/auth/session.dart';
import '../../l10n/l10n.dart';
import '../config/public_settings.dart';
import '../ui/theme.dart';
import 'house_ads.dart';

/*
 * In-app banner ads, by the same rules as shared/src/ads.ts: only inside lists and at the end of content screens,
 * never on sign-in, posting, payment, chat or account screens, never as popups, and not during no-ads time.
 */

final _admobUnit = RegExp(r'^ca-app-pub-\d{10,20}/\d{6,20}$');

/// Google's own test banner unit: every build but the live one shows only test ads, so nobody clicks a real one by
/// mistake (AdMob closes accounts for that).
const testBannerUnit = 'ca-app-pub-3940256099942544/9214589741';

/// What a banner needs: the unit to load, whether to ask for non-personalised ads, and the list spacing.
typedef AppBanner = ({String unit, bool nonPersonalised, int feedEvery});

/// The banner set-up, or null when no ad may load (off, unit missing or malformed, or no-ads time). appBannerUnit in shared.
AppBanner? appBanner(PublicSettings s, Me? me, {DateTime? now, bool debug = kDebugMode}) {
  final until = me?.adFreeUntil;
  final adFree = until != null && until.isAfter(now ?? DateTime.now());
  if (!s.adsEnabled || !s.appAdsOn || adFree || !_admobUnit.hasMatch(s.admobBannerAndroid)) return null;
  return (unit: debug ? testBannerUnit : s.admobBannerAndroid, nonPersonalised: !(me?.personalisedAds ?? false), feedEvery: s.adsFeedEvery);
}

/// Positions (0-based, after which item) of the in-list ads for [count] items; feedAdPositions in shared.
List<int> feedAdPositions(int count, int every) => [
  // never as the very last item: an ad closing a list reads like the end of the results
  for (var i = every - 1; i < count - 1; i += every) i,
];

/// The viewer's banner, or null. The unit setting is for Android only, so other platforms show none.
final appBannerProvider = Provider<AppBanner?>((ref) {
  if (!Platform.isAndroid) return null;
  return appBanner(ref.watch(settingsProvider), ref.watch(sessionProvider).value, debug: kDebugMode || ref.watch(configProvider).isDev);
});

/// How many items lie between two ads in the list of [place]: with an own ad there, or with a banner. Null for no ads.
final feedEveryProvider = Provider.family<int?, String>((ref, place) {
  final own = ref.watch(houseAdsProvider).value?[place] ?? const [];
  return own.isNotEmpty ? ref.watch(settingsProvider).adsFeedEvery : ref.watch(appBannerProvider)?.feedEvery;
});

/// Asks for consent where the law needs it (EEA, UK: Google's UMP form), then starts the ads SDK once.
/// True when ads may be requested. Runs only when the first banner is about to show, so ads switched off never ask.
final adsReadyProvider = FutureProvider<bool>((ref) async {
  final consent = Completer<void>();
  ConsentInformation.instance.requestConsentInfoUpdate(
    ConsentRequestParameters(),
    () => ConsentForm.loadAndShowConsentFormIfRequired((_) => consent.complete()),
    // no answer: the choice from an earlier session still counts (canRequestAds below)
    (_) => consent.complete(),
  );
  await consent.future;
  if (!await ConsentInformation.instance.canRequestAds()) return false;
  await MobileAds.instance.initialize();
  return true;
});

/// The box an ad takes: fixed, so the list does not jump when the ad arrives.
const _adHeight = 100.0;

/// The ad of one place in a list or at the end of a content screen: the site's own ad while one runs there, else a banner. Renders nothing when ads are off for this viewer;
/// keeps a fixed-height box while loading; a failed ad collapses quietly.
class BannerSlot extends ConsumerStatefulWidget {
  const BannerSlot(this.place, {super.key, this.nth = 0, this.top = 0});

  /// The place in the shared ad list (AD_PLACES).
  final String place;

  /// Which ad of its list this is: several own ads take turns.
  final int nth;

  /// Space above the ad, part of the slot so a slot that shows nothing leaves no gap.
  final double top;

  @override
  ConsumerState<BannerSlot> createState() => _BannerSlotState();
}

class _BannerSlotState extends ConsumerState<BannerSlot> {
  BannerAd? _ad;
  var _loaded = false;
  var _failed = false;

  void _load(AppBanner banner) {
    if (_ad != null) return;
    _ad = BannerAd(
      adUnitId: banner.unit,
      size: AdSize.largeBanner,
      request: AdRequest(nonPersonalizedAds: banner.nonPersonalised),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          _ad = null;
          if (mounted) setState(() => _failed = true);
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final houseAds = ref.watch(houseAdsProvider);
    if (houseAds.value?[widget.place] case final own? when own.isNotEmpty) {
      final ad = own[widget.nth % own.length];
      return _box(context.l10n.bannerSponsored, HouseAdCard(ad, key: ValueKey(ad.id), place: widget.place, height: _adHeight));
    }
    final banner = ref.watch(appBannerProvider);
    if (banner == null || _failed) return const SizedBox.shrink();
    final ready = ref.watch(adsReadyProvider);
    if (ready.hasError || ready.value == false) return const SizedBox.shrink();
    // no banner is asked for before it is known that no own ad takes its place
    if (ready.value == true && !houseAds.isLoading) _load(banner);
    final ad = _ad;
    return _box(
      context.l10n.bannerAdLabel,
      SizedBox(
        height: _adHeight,
        width: AdSize.largeBanner.width.toDouble(),
        child: ad != null && _loaded ? AdWidget(ad: ad) : null,
      ),
    );
  }

  Widget _box(String label, Widget child) => Padding(
    padding: EdgeInsets.only(top: widget.top),
    child: Semantics(
      container: true,
      label: label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(child: Text(label, style: context.text.labelSmall)),
          const SizedBox(height: 4),
          child,
        ],
      ),
    ),
  );
}
