import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../api/api_error.dart';
import 'brand_loader.dart';
import 'motion.dart';
import 'qj_icon.dart';
import 'theme.dart';
import '../../l10n/l10n.dart';

/// The message for any error a screen catches: API errors carry their own, anything else is ours.
String errorText(Object error) => error is ApiException ? error.formMessage : appL10n.commonSomethingWrong;

/// Loading, error (with retry) and data for one AsyncValue, the same on every screen.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({super.key, required this.value, required this.data, required this.onRetry});

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncData(:final value) => Rise(child: data(value)),
    AsyncError(:final error) => ErrorState(error: error, onRetry: onRetry),
    _ => const LoadingState(),
  };
}

/// A wait: the brand loader, or a plain ring when [small] (the foot of a list).
class LoadingState extends StatelessWidget {
  const LoadingState({super.key, this.label, this.small = false});
  final String? label;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final words = label ?? context.l10n.commonLoading;
    return Center(
      child: small
          ? Semantics(
              label: words,
              child: const SizedBox.square(dimension: 28, child: CircularProgressIndicator(strokeWidth: 3)),
            )
          : BrandLoader(label: words, size: 76),
    );
  }
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.error, required this.onRetry});
  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (error case ApiException(code: ApiErrorCode.notFound)) {
      // a removed job or ad, or an old link: trying again never helps
      return EmptyState(
        icon: QjIcons.search,
        art: 'states/not-found',
        title: context.l10n.commonPageNotFound,
        message: context.l10n.commonPageNotFoundBody,
        action: FilledButton(onPressed: () => context.go('/'), child: Text(context.l10n.commonGoHome)),
      );
    }
    final offline = error is ApiException && (error as ApiException).isNetwork;
    return EmptyState(
      icon: offline ? QjIcons.wifiOff : QjIcons.alert,
      title: offline ? context.l10n.commonOffline : context.l10n.commonCouldNotLoad,
      message: errorText(error),
      action: OutlinedButton.icon(
        onPressed: onRetry,
        icon: const QjIcon(QjIcons.refresh, size: 16),
        label: Text(context.l10n.commonTryAgain),
      ),
    );
  }
}

/// The 3D picture an empty state shows for its icon; an icon without one stays a line icon in a circle.
const _stateArt = {
  QjIcons.search: 'states/no-results',
  QjIcons.wifiOff: 'states/offline',
  QjIcons.alert: 'states/offline',
  QjIcons.chat: 'states/no-chats',
  QjIcons.heart: 'states/no-saved',
  QjIcons.bookmark: 'states/no-saved',
  QjIcons.pin: 'states/location',
  QjIcons.user: 'states/welcome',
  QjIcons.file: 'categories/jobs',
  QjIcons.building: 'features/verified-employer',
  QjIcons.tag: 'features/free-post',
  QjIcons.hand: 'categories/local-work',
  QjIcons.tools: 'categories/services',
  QjIcons.coin: 'ui/coins',
  QjIcons.store: 'ui/gift',
  QjIcons.bell: 'ui/bell',
  QjIcons.lock: 'ui/shield',
};

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, this.message, this.action, this.art});
  final String icon;

  /// Another picture than the icon's own, as a path under assets/images without its ending.
  final String? art;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final picture = art ?? _stateArt[icon];
    // a short screen keeps the button in view
    final short = MediaQuery.sizeOf(context).height < 700;
    return Center(
      // scrolls only where it does not fit, such as a sheet with the keyboard open
      child: SingleChildScrollView(
        primary: false,
        padding: EdgeInsets.symmetric(horizontal: 28, vertical: short ? 12 : 28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (picture != null)
                Rise(child: Art(picture, size: short ? 88 : 148))
              else
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(color: context.qj.cobalt100, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: QjIcon(icon, size: 30, color: context.qj.cobalt),
                ),
              const SizedBox(height: 16),
              Text(title, style: context.text.headlineSmall, textAlign: TextAlign.center),
              if (message != null) ...[
                const SizedBox(height: 6),
                Text(message!, style: context.text.bodyMedium, textAlign: TextAlign.center),
              ],
              if (action != null) ...[const SizedBox(height: 20), action!],
            ],
          ),
        ),
      ),
    );
  }
}

/// A full-width primary button that shows a spinner and blocks taps while [busy].
class BusyButton extends StatelessWidget {
  const BusyButton({super.key, required this.label, required this.onPressed, this.busy = false, this.busyLabel});
  final String label;
  final String? busyLabel;
  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: QjTokensLight.onSky)),
                const SizedBox(width: 10),
                Text(busyLabel ?? label),
              ],
            )
          : Text(label),
    ),
  );
}

/// The red box at the top of a form for an error that is not about one field.
class FormErrorBanner extends StatelessWidget {
  const FormErrorBanner(this.message, {super.key});
  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: context.qj.rose50, borderRadius: BorderRadius.circular(QjRadius.md)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QjIcon(QjIcons.alert, size: 18, color: context.qj.rose),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message!, style: context.text.bodyMedium?.copyWith(color: context.qj.roseInk)),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small rounded label (Verified, Owner, Full time...).
class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, this.icon, this.tone = TagTone.neutral});
  final String label;
  final String? icon;
  final TagTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final (bg, fg) = switch (tone) {
      TagTone.neutral => (c.surface2, c.ink2),
      TagTone.brand => (c.cobalt50, c.cobalt),
      TagTone.good => (c.mint50, c.mintInk),
      TagTone.warn => (c.marigold50, c.marigoldInk),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(QjRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[QjIcon(icon!, size: 14, color: fg), const SizedBox(width: 4)],
          Flexible(
            child: Text(label, style: context.text.labelMedium?.copyWith(color: fg)),
          ),
        ],
      ),
    );
  }
}

enum TagTone { neutral, brand, good, warn }

/// Title row above a block, with an optional "See all" link and a [note] under the title (a real count).
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.actionLabel, this.onAction, this.note});
  final String title;
  final Widget? note;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(20, 28, 8, 12),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(header: true, child: Text(title, style: context.text.headlineSmall)),
              ?note,
            ],
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(actionLabel!),
                const SizedBox(width: 4),
                QjIcon(QjIcons.arrowR, size: 16, color: context.qj.cobalt),
              ],
            ),
          ),
      ],
    ),
  );
}

/// Shows a short message at the bottom of the screen.
void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// A search box's clear button that only shows while the box has text.
class ClearIfText extends StatelessWidget {
  const ClearIfText({super.key, required this.controller, required this.child});

  final TextEditingController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: controller, builder: (context, _) => controller.text.isEmpty ? const SizedBox.shrink() : child);
}

/// A card that opens something: ripple, press scale and rounded clipping in one. [side] draws an edge (a highlight).
class TapCard extends StatelessWidget {
  const TapCard({super.key, required this.onTap, required this.child, this.color, this.side});
  final VoidCallback? onTap;
  final Widget child;
  final Color? color;
  final BorderSide? side;

  @override
  Widget build(BuildContext context) => PressScale(
    child: Card(
      color: color,
      shape: side == null ? null : (Theme.of(context).cardTheme.shape as OutlinedBorder?)?.copyWith(side: side),
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: child),
    ),
  );
}

/// Cards side by side, as tall as the tallest one: long words and a big text size never cut a card.
/// For short lists: every card is built at once.
class CardRail extends StatelessWidget {
  const CardRail({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    // the cards' shadows reach past the row
    clipBehavior: Clip.none,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 12, children: children),
    ),
  );
}

/// The ink card for the one thing that matters on a page. Text on it is white, in both themes.
class InkCard extends StatelessWidget {
  const InkCard({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(20)});
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => PressScale(
    child: Material(
      color: Theme.of(context).brightness == Brightness.dark ? QjTokensDark.surface2 : QjTokensLight.ink,
      borderRadius: BorderRadius.circular(QjRadius.xl),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    ),
  );
}

/// A 3D picture by its path under assets/images, without the ending. Decorative.
class Art extends StatelessWidget {
  const Art(this.path, {super.key, this.size = 36});
  final String path;
  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/$path.webp',
    width: size,
    height: size,
    cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
    excludeFromSemantics: true,
    // a missing picture must never break a page
    errorBuilder: (_, _, _) => SizedBox.square(dimension: size),
  );
}

/// A slim page-top banner: a scene (assets/images/scenes) at the reading end, its empty side under [child].
/// By night, or always when [ink], it is an ink card and the scene fades into it.
class SceneBanner extends StatelessWidget {
  const SceneBanner(this.scene, {super.key, required this.child, this.ink = false, this.minHeight = 132, this.onTap});
  final String scene;
  final Widget child;
  final bool ink;
  final double minHeight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final night = Theme.of(context).brightness == Brightness.dark;
    final ground = night ? QjTokensDark.surface2 : (ink ? QjTokensLight.ink : QjTokensLight.sky100);
    final picture = Image.asset(
      'assets/images/scenes/$scene.webp',
      fit: BoxFit.cover,
      alignment: Alignment.centerRight,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
    return PressScale(
      child: Material(
        color: ground,
        borderRadius: BorderRadius.circular(QjRadius.xl),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              PositionedDirectional(
                top: 0,
                bottom: 0,
                end: 0,
                width: minHeight * 16 / 9,
                // the picture melts into the card where the text ends
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (rect) => const LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    stops: [0.26, 0.66],
                    colors: [Colors.transparent, Colors.black],
                  ).createShader(rect, textDirection: Directionality.of(context)),
                  child: Directionality.of(context) == TextDirection.rtl ? Transform.flip(flipX: true, child: picture) : picture,
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: Align(
                  heightFactor: 1,
                  alignment: AlignmentDirectional.centerStart,
                  child: FractionallySizedBox(
                    widthFactor: 0.6,
                    child: Padding(padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 0, 16), child: child),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The top of a list page: the big title and one true line under it (a count), which keeps its height while it loads.
/// Pages after sign-in add their 3D [icon], the main ones a [scene] banner.
class PageTitle extends StatelessWidget {
  const PageTitle(this.title, {super.key, this.line, this.icon, this.scene});
  final String title;
  final String? line, icon, scene;

  @override
  Widget build(BuildContext context) {
    final words = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.text.displaySmall?.copyWith(fontSize: scene == null ? 28 : 24)),
        ),
        if (line != null) ...[
          const SizedBox(height: 2),
          Text(
            line!.isEmpty ? ' ' : line!,
            style: context.text.bodyMedium?.copyWith(color: scene == null ? context.qj.ink3 : context.qj.ink2),
          ),
        ],
      ],
    );
    if (scene != null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: SceneBanner(scene!, child: words),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
      child: icon == null
          ? words
          : Row(
              children: [
                Expanded(child: words),
                const SizedBox(width: 12),
                Art(icon!, size: 64),
              ],
            ),
    );
  }
}

/// The frame of a list page: back button and actions in the bar; the page's [PageTitle] moves into the bar on scroll.
class ListPage extends StatefulWidget {
  const ListPage({super.key, required this.title, required this.back, required this.body, this.actions});
  final String title;

  /// Where back goes when a deep link left nothing to pop.
  final String back;
  final Widget body;
  final List<Widget>? actions;

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  var _inBar = false;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: BackTo(widget.back),
      title: AnimatedSwitcher(
        duration: Duration(milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 180),
        child: _inBar ? Text(widget.title) : const SizedBox.shrink(),
      ),
      actions: widget.actions,
    ),
    body: NotificationListener<ScrollUpdateNotification>(
      onNotification: (n) {
        final inBar = n.metrics.pixels > 40;
        if (n.metrics.axis == Axis.vertical && n.depth == 0 && inBar != _inBar) setState(() => _inBar = inBar);
        return false;
      },
      child: widget.body,
    ),
  );
}

/// The app bar's back button; [path] is where it goes when there is nothing to pop.
class BackTo extends StatelessWidget {
  const BackTo(this.path, {super.key});
  final String path;

  @override
  Widget build(BuildContext context) => PopScope(
    // A page opened with go() (e.g. My ads after posting) is alone on the stack: the phone's back key would close
    // the app, so it goes to [path] like the button.
    canPop: GoRouter.maybeOf(context)?.canPop() ?? true,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) context.go(path);
    },
    child: IconButton(
      tooltip: context.l10n.commonBack,
      onPressed: () => context.canPop() ? context.pop() : context.go(path),
      icon: const QjIcon(QjIcons.arrowL, size: 22),
    ),
  );
}

/// The pill search box of the list pages.
class SearchBox extends StatelessWidget {
  const SearchBox({
    super.key,
    required this.controller,
    required this.hint,
    this.onSubmitted,
    this.onChanged,
    this.onClear,
    this.clearTooltip,
    this.maxLength,
  });
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onSubmitted, onChanged;

  /// Runs after the text is cleared; null for no clear button.
  final VoidCallback? onClear;
  final String? clearTooltip;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    OutlineInputBorder pill(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(QjRadius.pill),
      borderSide: BorderSide(color: color, width: 1.5),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      child: TextField(
        controller: controller,
        textInputAction: TextInputAction.search,
        maxLength: maxLength,
        onSubmitted: onSubmitted,
        onChanged: onChanged,
        decoration: InputDecoration(
          counterText: '',
          hintText: hint,
          enabledBorder: pill(c.line),
          focusedBorder: pill(c.cobalt),
          prefixIcon: const Padding(padding: EdgeInsetsDirectional.fromSTEB(18, 14, 10, 14), child: QjIcon(QjIcons.search, size: 20)),
          suffixIcon: onClear == null
              ? null
              : ClearIfText(
                  controller: controller,
                  child: IconButton(
                    tooltip: clearTooltip,
                    onPressed: () {
                      controller.clear();
                      onClear!();
                    },
                    icon: const QjIcon(QjIcons.x, size: 16),
                  ),
                ),
        ),
      ),
    );
  }
}

/// A chip that filters: ink when chosen (sky at night), from the chip theme.
class PickChip extends StatelessWidget {
  const PickChip(this.label, {super.key, required this.on, required this.onTap, this.icon});
  final String label;
  final bool on;
  final VoidCallback onTap;
  final String? icon;

  @override
  Widget build(BuildContext context) => FilterChip(
    label: ChipLabel(label, icon: icon),
    selected: on,
    onSelected: (_) => onTap(),
  );
}

/// A chip's words with an icon close before them, in the chip's own text colour.
class ChipLabel extends StatelessWidget {
  const ChipLabel(this.label, {super.key, this.icon});
  final String label;
  final String? icon;

  @override
  Widget build(BuildContext context) => icon == null
      ? Text(label)
      : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            QjIcon(icon!, size: 16, color: DefaultTextStyle.of(context).style.color),
            const SizedBox(width: 6),
            Flexible(child: Text(label)),
          ],
        );
}

/// One row of chips that scrolls sideways.
class ChipRow extends StatelessWidget {
  const ChipRow({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: children.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (_, i) => Center(child: children[i]),
    ),
  );
}

/// The bar with a detail page's actions, fixed at the bottom; its buttons do not stretch over a whole tablet.
class ActionBar extends StatelessWidget {
  const ActionBar({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: QjTokensLight.ink.withValues(alpha: 0.10), blurRadius: 24, offset: const Offset(0, -6))],
      ),
      child: SafeArea(
        top: false,
        child: Align(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 12), child: child),
          ),
        ),
      ),
    );
  }
}

/// Facts of a job, a work post or a company, two across: icon with its label, the value under it.
class FactGrid extends StatelessWidget {
  const FactGrid(this.facts, {super.key});
  final List<(String icon, String label, String value)> facts;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    Widget fact((String, String, String) f) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              QjIcon(f.$1, size: 16, color: c.cobalt),
              const SizedBox(width: 6),
              Expanded(child: Text(f.$2, style: context.text.bodySmall)),
            ],
          ),
          const SizedBox(height: 3),
          Text(f.$3, style: context.text.titleSmall),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 2),
        child: Column(
          children: [
            for (var i = 0; i < facts.length; i += 2)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [fact(facts[i]), const SizedBox(width: 16), i + 1 < facts.length ? fact(facts[i + 1]) : const Spacer()],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// [side] above [main] on a phone, [gap] apart; beside it where there is room (at the end, or first with [sideFirst]).
class TwoPane extends StatelessWidget {
  const TwoPane({super.key, required this.side, required this.main, this.gap = 0, this.sideFirst = false});
  final List<Widget> side, main;
  final double gap;
  final bool sideFirst;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      if (box.maxWidth < 680) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...side,
            SizedBox(height: gap),
            ...main,
          ],
        );
      }
      Widget pane(List<Widget> children, int flex) => Expanded(
        flex: flex,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      );
      final panes = [pane(main, 11), const SizedBox(width: 24), pane(side, 9)];
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: sideFirst ? panes.reversed.toList() : panes);
    },
  );
}

/// An app bar title with the page's 3D icon before it (every page after sign-in has one).
class IconTitle extends StatelessWidget {
  const IconTitle(this.title, {super.key, required this.icon});
  final String title, icon;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Art(icon, size: 32),
      const SizedBox(width: 10),
      Flexible(child: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis)),
    ],
  );
}
