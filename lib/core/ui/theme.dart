import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:material_ui/material_ui.dart';

import 'tokens.g.dart';

export 'tokens.g.dart';

/// Colours from shared/styles/tokens.css (tokens.g.dart, made by tool/gen_shared.mjs), light and dark. v2 is one colour, sky:
/// the cobalt* names are kept so existing widgets keep working and now hold deep sky shades (AA on white).
@immutable
class QjColors extends ThemeExtension<QjColors> {
  const QjColors({
    required this.cobalt,
    required this.onCobalt,
    required this.cobaltDeep,
    required this.cobalt50,
    required this.cobalt100,
    required this.sky,
    required this.marigold,
    required this.marigold50,
    required this.marigoldInk,
    required this.mint,
    required this.mint50,
    required this.mintInk,
    required this.rose,
    required this.rose50,
    required this.roseInk,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.surface3,
    required this.line,
    required this.lineStrong,
    required this.ink,
    required this.ink2,
    required this.ink3,
    required this.chosen,
    required this.onChosen,
  });

  final Color cobalt, onCobalt, cobaltDeep, cobalt50, cobalt100, sky, marigold, marigold50, mint, mint50, rose, rose50;

  /// The status tones as small text (AA on the page, cards and the 50 tints); the plain ones are for icons and fills.
  final Color mintInk, roseInk, marigoldInk;
  final Color bg, surface, surface2, surface3, line, lineStrong, ink, ink2, ink3;

  /// The picked chip, tab or segment: ink with white text by day, sky with ink text by night.
  final Color chosen, onChosen;

  static const light = QjColors(
    cobalt: QjTokensLight.cobalt,
    onCobalt: QjTokensLight.onCobalt,
    cobaltDeep: QjTokensLight.cobaltDeep,
    cobalt50: QjTokensLight.cobalt50,
    cobalt100: QjTokensLight.cobalt100,
    sky: QjTokensLight.sky,
    marigold: QjTokensLight.marigold,
    marigold50: QjTokensLight.marigold50,
    marigoldInk: QjTokensLight.marigoldInk,
    mint: QjTokensLight.mint,
    mint50: QjTokensLight.mint50,
    mintInk: QjTokensLight.mintInk,
    rose: QjTokensLight.rose,
    rose50: QjTokensLight.rose50,
    roseInk: QjTokensLight.roseInk,
    bg: QjTokensLight.bg,
    surface: QjTokensLight.surface,
    surface2: QjTokensLight.surface2,
    surface3: QjTokensLight.surface3,
    line: QjTokensLight.line,
    lineStrong: QjTokensLight.lineStrong,
    ink: QjTokensLight.ink,
    ink2: QjTokensLight.ink2,
    ink3: QjTokensLight.ink3,
    chosen: QjTokensLight.ink,
    onChosen: QjTokensLight.white,
  );

  static const dark = QjColors(
    cobalt: QjTokensDark.cobalt,
    onCobalt: QjTokensDark.onCobalt,
    cobaltDeep: QjTokensDark.cobaltDeep,
    cobalt50: QjTokensDark.cobalt50,
    cobalt100: QjTokensDark.cobalt100,
    sky: QjTokensDark.sky,
    marigold: QjTokensDark.marigold,
    marigold50: QjTokensDark.marigold50,
    marigoldInk: QjTokensDark.marigoldInk,
    mint: QjTokensDark.mint,
    mint50: QjTokensDark.mint50,
    mintInk: QjTokensDark.mintInk,
    rose: QjTokensDark.rose,
    rose50: QjTokensDark.rose50,
    roseInk: QjTokensDark.roseInk,
    bg: QjTokensDark.bg,
    surface: QjTokensDark.surface,
    surface2: QjTokensDark.surface2,
    surface3: QjTokensDark.surface3,
    line: QjTokensDark.line,
    lineStrong: QjTokensDark.lineStrong,
    ink: QjTokensDark.ink,
    ink2: QjTokensDark.ink2,
    ink3: QjTokensDark.ink3,
    chosen: QjTokensDark.sky,
    onChosen: QjTokensDark.onSky,
  );

  @override
  QjColors copyWith() => this;

  @override
  QjColors lerp(QjColors? other, double t) => t < 0.5 || other == null ? this : other;
}

/// Radius scale from the tokens: a hierarchy, not one value for everything.
abstract final class QjRadius {
  static const xs = 6.0, sm = 10.0, md = 14.0, lg = 20.0, xl = 28.0, pill = 999.0;
}

extension QjTheme on BuildContext {
  QjColors get qj => Theme.of(this).extension<QjColors>()!;
  TextTheme get text => Theme.of(this).textTheme;
}

/// Android's own page change (with the back-gesture preview), shorter, and none at all with reduced motion.
class _QuickPages extends PredictiveBackPageTransitionsBuilder {
  const _QuickPages();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 280);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => MediaQuery.disableAnimationsOf(context) ? child : super.buildTransitions(route, context, animation, secondaryAnimation, child);
}

ThemeData buildTheme(Brightness brightness) {
  final c = brightness == Brightness.dark ? QjColors.dark : QjColors.light;
  final scheme = ColorScheme(
    brightness: brightness,
    primary: c.cobalt,
    onPrimary: c.onCobalt,
    primaryContainer: c.cobalt50,
    onPrimaryContainer: c.cobalt,
    secondary: c.marigold,
    onSecondary: QjTokensLight.onSky,
    // the soft buttons (filledTonal); marigold is for small accents only
    secondaryContainer: c.surface2,
    onSecondaryContainer: c.ink,
    tertiary: c.mint,
    onTertiary: QjTokensLight.onSky,
    error: c.rose,
    onError: QjTokensLight.white,
    errorContainer: c.rose50,
    surface: c.surface,
    onSurface: c.ink,
    onSurfaceVariant: c.ink2,
    surfaceContainerLowest: c.bg,
    surfaceContainerLow: c.surface2,
    surfaceContainer: c.surface2,
    surfaceContainerHigh: c.surface3,
    outline: c.lineStrong,
    outlineVariant: c.line,
  );

  // Sizes follow the --fs-* tokens (rem x 16).
  TextStyle s(double size, FontWeight w, Color color, {double? height, double? spacing}) =>
      TextStyle(fontFamily: 'Onest', fontSize: size, fontWeight: w, color: color, height: height, letterSpacing: spacing ?? 0);
  // titles and numbers; it has Latin only, so other scripts fall back to the phone's own face
  TextStyle h(double size, FontWeight w, {double? height, double? spacing}) =>
      s(size, w, c.ink, height: height, spacing: spacing).copyWith(fontFamily: 'Bricolage');
  final text = TextTheme(
    displaySmall: h(32, FontWeight.w800, height: 1.1, spacing: -0.8),
    headlineMedium: h(26, FontWeight.w800, height: 1.15, spacing: -0.6),
    headlineSmall: h(21, FontWeight.w700, height: 1.2, spacing: -0.3),
    titleLarge: h(19, FontWeight.w700, height: 1.25, spacing: -0.2),
    titleMedium: s(16, FontWeight.w700, c.ink, height: 1.3),
    titleSmall: s(15, FontWeight.w600, c.ink, height: 1.3),
    bodyLarge: s(16, FontWeight.w400, c.ink, height: 1.5),
    bodyMedium: s(15, FontWeight.w400, c.ink2, height: 1.5),
    bodySmall: s(13, FontWeight.w400, c.ink3, height: 1.4),
    labelLarge: s(15, FontWeight.w600, c.ink),
    labelMedium: s(13, FontWeight.w600, c.ink2),
    labelSmall: s(11, FontWeight.w600, c.ink3, spacing: 0.2),
  );

  // text and icons drawn on sky surfaces: always ink, in both themes
  const onSky = QjTokensLight.onSky;
  final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(QjRadius.pill));
  OutlineInputBorder border(Color color, [double width = 1.5]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(QjRadius.sm),
    borderSide: BorderSide(color: color, width: width),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: c.bg,
    fontFamily: 'Onest',
    textTheme: text,
    extensions: [c],
    splashFactory: InkSparkle.splashFactory,
    // the other platforms keep their own default
    pageTransitionsTheme: const PageTransitionsTheme(builders: {TargetPlatform.android: _QuickPages()}),
    appBarTheme: AppBarTheme(
      backgroundColor: c.bg,
      foregroundColor: c.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: false,
      titleTextStyle: text.titleLarge,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        // primary actions are sky with ink text (DESIGN-v2: never white on sky)
        backgroundColor: c.sky,
        foregroundColor: onSky,
        disabledBackgroundColor: c.sky.withValues(alpha: 0.45),
        disabledForegroundColor: onSky.withValues(alpha: 0.6),
        minimumSize: const Size(64, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        shape: pill,
        textStyle: s(16, FontWeight.w700, onSky),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.ink,
        backgroundColor: c.surface,
        minimumSize: const Size(64, 48),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        side: BorderSide(color: c.lineStrong, width: 1.5),
        shape: pill,
        textStyle: s(15, FontWeight.w600, c.ink),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: c.cobalt, shape: pill, textStyle: s(15, FontWeight.w600, c.cobalt)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      hintStyle: s(15, FontWeight.w400, c.ink3),
      labelStyle: s(14, FontWeight.w600, c.ink2),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      prefixIconColor: c.ink3,
      suffixIconColor: c.ink3,
      border: border(c.line),
      enabledBorder: border(c.line),
      focusedBorder: border(c.cobalt),
      // the ink shade: plain rose is too dim on a dark sheet
      errorBorder: border(c.roseInk),
      focusedErrorBorder: border(c.roseInk),
      errorStyle: s(13, FontWeight.w500, c.roseInk),
      errorMaxLines: 3,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: c.surface,
      selectedColor: c.chosen,
      deleteIconColor: c.onChosen,
      // chips that show a tick (form choices) draw it on the dark chosen fill, where the default ink is invisible
      checkmarkColor: c.onChosen,
      side: WidgetStateBorderSide.resolveWith((st) => BorderSide(color: st.contains(WidgetState.selected) ? c.chosen : c.line)),
      shape: pill,
      labelStyle: s(14, FontWeight.w600, WidgetStateColor.resolveWith((st) => st.contains(WidgetState.selected) ? c.onChosen : c.ink2)),
      secondaryLabelStyle: s(14, FontWeight.w600, c.onChosen),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 6),
    ),
    cardTheme: CardThemeData(
      color: c.surface,
      surfaceTintColor: Colors.transparent,
      // a soft shadow by day; it does not show on the night page, so there a hairline
      elevation: brightness == Brightness.dark ? 0 : 5,
      shadowColor: c.ink.withValues(alpha: 0.3),
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(QjRadius.lg),
        side: brightness == Brightness.dark ? BorderSide(color: c.line) : BorderSide.none,
      ),
    ),
    dividerTheme: DividerThemeData(color: c.line, thickness: 1, space: 1),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: c.ink,
      contentTextStyle: s(14, FontWeight.w500, c.bg),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(QjRadius.md)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(QjRadius.xl))),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: c.cobalt, linearTrackColor: c.surface3),
    // the chosen segment looks like a chosen chip
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? c.chosen : c.surface),
        foregroundColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? c.onChosen : c.ink),
        iconColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? c.onChosen : c.ink2),
        side: WidgetStatePropertyAll(BorderSide(color: c.line)),
      ),
    ),
  );
}

/// The phone's own bars over our pages: icons that read on the theme. [ButtonsShade] draws the shade behind the bottom
/// buttons; Android's own keeps the old theme's colour when the theme changes while the app is open.
SystemUiOverlayStyle systemBars(Brightness theme) => (theme == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
  statusBarColor: Colors.transparent,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarContrastEnforced: false,
  systemNavigationBarIconBrightness: theme == Brightness.dark ? Brightness.light : Brightness.dark,
);

/// The page colour behind Android's three buttons, so scrolled content stays readable under them.
/// The thin gesture line needs none.
class ButtonsShade extends StatelessWidget {
  const ButtonsShade({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.viewPaddingOf(context).bottom;
    return Stack(
      children: [
        Positioned.fill(child: child),
        if (height >= 40)
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 0,
            height: height,
            child: IgnorePointer(child: ColoredBox(color: context.qj.bg.withValues(alpha: .88))),
          ),
      ],
    );
  }
}
