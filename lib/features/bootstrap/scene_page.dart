import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/locale.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import '../account/account_screen.dart';

/// Landscape tablets and phones put the picture beside the content; everything else puts it on top.
bool sceneBeside(Size size) => size.width >= 600 && size.width > size.height;

/// The look of every page before the app itself: a picture with white pills over it, and the content on a sheet with round
/// top corners that overlaps it. The picture makes room when the keyboard opens. On a wide screen it stands beside the sheet.
class ScenePage extends StatelessWidget {
  const ScenePage({super.key, required this.scene, required this.top, required this.children, this.bottom, this.share = 0.36});

  final Widget scene;

  /// What sits on the picture's top edge, start to end.
  final List<Widget> top;

  /// The sheet's scrolling content.
  final List<Widget> children;

  /// Stays at the sheet's end while the content scrolls.
  final Widget? bottom;

  /// How much of the height the picture gets on a phone.
  final double share;

  static const corner = 32.0;

  /// The widest the content gets, so a tablet does not show a stretched phone.
  static const maxWidth = 520.0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final beside = sceneBeside(size);
    final still = MediaQuery.disableAnimationsOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    final bar = SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
        child: Row(spacing: 8, children: top),
      ),
    );
    final sheet = Material(
      color: context.qj.surface,
      borderRadius: beside ? null : const BorderRadius.vertical(top: Radius.circular(corner)),
      clipBehavior: Clip.antiAlias, // scrolled content stays inside the round corners
      child: SafeArea(
        top: beside,
        child: Column(
          children: [
            Expanded(
              child: Align(
                alignment: beside ? Alignment.center : Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: maxWidth),
                  child: ListView(
                    // centred beside the picture when it is short, scrolling when it is not
                    shrinkWrap: beside,
                    padding: EdgeInsets.fromLTRB(24, beside ? 24 : 28, 24, 24),
                    children: children,
                  ),
                ),
              ),
            ),
            if (bottom != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxWidth),
                child: Padding(padding: const EdgeInsets.fromLTRB(24, 8, 24, 16), child: bottom),
              ),
          ],
        ),
      ),
    );
    final picture = AnimatedSwitcher(
      duration: Duration(milliseconds: still ? 0 : 320),
      layoutBuilder: (current, previous) => Stack(fit: StackFit.expand, children: [...previous, ?current]),
      child: scene,
    );

    if (beside) {
      return StatusBarIcons(
        child: Scaffold(
          backgroundColor: context.qj.surface,
          body: Row(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    picture,
                    Align(alignment: Alignment.topCenter, child: bar),
                  ],
                ),
              ),
              Expanded(child: _Rise(child: sheet)),
            ],
          ),
        ),
      );
    }
    // with the keyboard open only the row of pills keeps its place
    // an upright tablet has room to spare: the picture gets it
    final full = math.min(size.height * share * (size.width >= 600 ? 1.4 : 1), size.width * 0.8);
    final height = keyboard ? MediaQuery.paddingOf(context).top + 66 : full;
    return StatusBarIcons(
      child: Scaffold(
        backgroundColor: context.qj.surface,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AnimatedContainer(
                duration: Duration(milliseconds: still ? 0 : 220),
                curve: Curves.easeOutCubic,
                height: height + corner,
                child: picture,
              ),
            ),
            Positioned.fill(
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: Duration(milliseconds: still ? 0 : 220),
                    curve: Curves.easeOutCubic,
                    height: height,
                    alignment: Alignment.topCenter,
                    child: bar,
                  ),
                  Expanded(child: _Rise(child: sheet)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The sheet comes up once, when its page opens.
class _Rise extends StatelessWidget {
  const _Rise({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder(
      tween: Tween(begin: 28.0, end: 0.0),
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      builder: (_, dy, child) => Transform.translate(offset: Offset(0, dy), child: child),
      child: child,
    );
  }
}

/// Clock and battery in the colour that reads on the picture: these pages have no app bar to set it.
class StatusBarIcons extends StatelessWidget {
  const StatusBarIcons({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => AnnotatedRegion(value: systemBars(Theme.of(context).brightness), child: child);
}

/// One of the town pictures, filling its box; in the dark theme it is evening there.
class Scene extends StatelessWidget {
  Scene(this.asset, {this.alignment = Alignment.center}) : super(key: ValueKey(asset));
  final String asset;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/$asset.webp',
    width: double.infinity,
    height: double.infinity,
    fit: BoxFit.cover,
    alignment: alignment,
    excludeFromSemantics: true,
    color: sceneTint(context),
    colorBlendMode: BlendMode.multiply,
  );
}

/// Multiplied over a daylight picture in the dark theme; null in the light one.
Color? sceneTint(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? const Color(0xFF7C8DB8) : null;

/// A cut-out picture on a plain sky, for pages without a town view.
class ObjectScene extends StatelessWidget {
  ObjectScene(this.asset) : super(key: ValueKey(asset));
  final String asset;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.qj.cobalt100,
    child: SafeArea(
      bottom: false,
      child: Padding(
        // below the pills, above the sheet's corners
        padding: const EdgeInsets.fromLTRB(24, 62, 24, ScenePage.corner + 12),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Image.asset('assets/images/$asset.webp', excludeFromSemantics: true),
          ),
        ),
      ),
    ),
  );
}

class ScenePill extends StatelessWidget {
  const ScenePill({super.key, required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;

  static const height = 44.0;

  @override
  Widget build(BuildContext context) => Material(
    color: context.qj.surface,
    shape: const StadiumBorder(),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: SizedBox(
        height: height,
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: child),
      ),
    ),
  );
}

/// The logo and the site's name in a white pill; takes the free room of the row, so what follows stands at its end.
class LogoPill extends StatelessWidget {
  const LogoPill(this.siteName, {super.key});
  final String siteName;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      heightFactor: 1,
      child: ScenePill(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: QjLogo(name: siteName, size: 26),
        ),
      ),
    ),
  );
}

/// These pages already speak the country's language ([autoLocale]); this lets anyone switch before reading on.
class LanguagePill extends ConsumerWidget {
  const LanguagePill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Locale current = ref.watch(localeProvider) ?? ref.watch(autoLocaleProvider);
    return Semantics(
      button: true,
      child: ScenePill(
        onTap: () => showLanguageSheet(context, ref),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            QjIcon(QjIcons.globe, size: 18, color: context.qj.ink),
            Text(languageName(current), style: context.text.labelLarge?.copyWith(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

/// A round white button for the start of the pill row.
class BackPill extends StatelessWidget {
  const BackPill({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: context.l10n.commonBack,
    onPressed: onTap,
    style: IconButton.styleFrom(backgroundColor: context.qj.surface, minimumSize: const Size.square(ScenePill.height)),
    icon: QjIcon(QjIcons.arrowL, size: 20, color: context.qj.ink),
  );
}

/// The whole app has only this to say: it is being updated, or it could not start.
class StatusPage extends StatelessWidget {
  const StatusPage({super.key, required this.image, required this.title, required this.message, required this.onRetry, this.siteName});

  /// A picture from assets/images/states.
  final String image;
  final String title, message;
  final VoidCallback onRetry;
  final String? siteName;

  @override
  Widget build(BuildContext context) => ScenePage(
    scene: ObjectScene('states/$image'),
    top: [if (siteName case final name?) LogoPill(name)],
    share: 0.5,
    children: [
      Semantics(header: true, child: Text(title, style: context.text.headlineMedium)),
      const SizedBox(height: 8),
      Text(message, style: context.text.bodyLarge?.copyWith(color: context.qj.ink2)),
      const SizedBox(height: 28),
      FilledButton(onPressed: onRetry, child: Text(context.l10n.commonTryAgain)),
    ],
  );
}
