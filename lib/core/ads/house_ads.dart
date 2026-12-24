import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/locale.dart';
import '../../app/providers.dart';
import '../../features/auth/session.dart';
import '../../features/tools/site_page.dart';
import '../../l10n/l10n.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';

/// One of the site's own ads (HouseAd in shared/src/schemas/revenue.ts).
typedef HouseAd = ({int id, String title, String? body, String link, String pictureUrl});

HouseAd? _houseAd(Object? j) => switch (j) {
  {'id': final int id, 'title': final String title, 'link': final String link, 'pictureUrl': final String pictureUrl} => (
    id: id,
    title: title,
    body: switch (j) {
      {'body': final String body} => body,
      _ => null,
    },
    link: link,
    pictureUrl: pictureUrl,
  ),
  _ => null,
};

/// The own ads of this viewer by place (AD_PLACES in shared). Kept while the app is open, so a list never moves for them;
/// asked for again when the app comes back to the front (app.dart), and for another person or language.
// shortcut: an ad that ends or reaches its cap can still show until then (the server no longer counts it); ask on a timer if caps must be exact.
/// Empty when ads are off or the call fails: the places then show what they showed before.
final houseAdsProvider = FutureProvider<Map<String, List<HouseAd>>>((ref) async {
  try {
    if (!ref.watch(settingsProvider).adsEnabled) return const {};
    final api = ref.watch(apiProvider);
    final locale = ref.watch(screenLocaleProvider);
    // another person has another city, language or no-ads time
    await ref.watch(sessionProvider.selectAsync((me) => (me?.id, me?.adFreeUntil)));
    final res = await api.get('/v1/house-ads', query: {'lang': '$locale'});
    final data = res.data;
    if (data is! Map) return const {};
    return {
      for (final e in data.entries)
        if (e.value case final List<dynamic> ads) '${e.key}': [for (final a in ads) ?_houseAd(a)],
    };
  } on Object catch (_) {
    return const {};
  }
});

/// One own ad in the box a banner would take, so nothing moves whichever of the two comes. Counts one view, after half
/// of it was on the screen for a second, and its taps; nothing about the person goes along.
class HouseAdCard extends ConsumerStatefulWidget {
  const HouseAdCard(this.ad, {super.key, required this.place, required this.height});
  final HouseAd ad;
  final String place;
  final double height;

  @override
  ConsumerState<HouseAdCard> createState() => _HouseAdCardState();
}

class _HouseAdCardState extends ConsumerState<HouseAdCard> {
  Timer? _watch;
  var _seenBefore = false;

  @override
  void initState() {
    super.initState();
    _watch = Timer.periodic(const Duration(seconds: 1), (_) {
      final seen = _onScreen();
      if (seen && _seenBefore) {
        _watch?.cancel();
        _count('view');
      }
      _seenBefore = seen;
    });
  }

  @override
  void dispose() {
    _watch?.cancel();
    super.dispose();
  }

  bool _onScreen() {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !(ModalRoute.of(context)?.isCurrent ?? true)) return false;
    final middle = box.localToGlobal(box.size.center(Offset.zero)).dy;
    return middle > 0 && middle < MediaQuery.sizeOf(context).height;
  }

  void _count(String event) =>
      ref.read(apiProvider).post('/v1/house-ads/events', {'id': widget.ad.id, 'place': widget.place, 'event': event}).ignore();

  Future<void> _open() async {
    _count('click');
    final link = widget.ad.link;
    if (link.startsWith('/')) return openInternalLink(context, ref, link);
    final failed = context.l10n.toolsCouldNotOpenPage;
    final uri = Uri.tryParse(link);
    final opened =
        uri != null && uri.scheme == 'https' && await launchUrl(uri, mode: LaunchMode.externalApplication).catchError((Object _) => false);
    if (!opened && mounted) showMessage(context, failed);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    link: true,
    child: SizedBox(
      height: widget.height,
      child: TapCard(
        onTap: _open,
        // very large text would not fit the fixed box
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: Row(
            children: [
              SizedBox(
                width: 150,
                height: double.infinity,
                child: ColoredBox(
                  color: context.qj.surface2,
                  child: Image.network(
                    widget.ad.pictureUrl,
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  // scrolls nowhere: it only clips a script with tall lines instead of overflowing
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(widget.ad.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.text.titleSmall),
                        if (widget.ad.body case final body?)
                          Text(body, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.text.bodySmall),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
