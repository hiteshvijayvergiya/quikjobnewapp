import 'package:material_ui/material_ui.dart';

/// Colours from the prototype's css/tokens.css (same names), light and dark.
@immutable
class QjColors extends ThemeExtension<QjColors> {
  const QjColors({
    required this.cobalt,
    required this.cobaltDeep,
    required this.cobalt50,
    required this.cobalt100,
    required this.sky,
    required this.marigold,
    required this.marigold50,
    required this.mint,
    required this.mint50,
    required this.rose,
    required this.rose50,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.surface3,
    required this.line,
    required this.lineStrong,
    required this.ink,
    required this.ink2,
    required this.ink3,
  });

  final Color cobalt, cobaltDeep, cobalt50, cobalt100, sky, marigold, marigold50, mint, mint50, rose, rose50;
  final Color bg, surface, surface2, surface3, line, lineStrong, ink, ink2, ink3;

  static const light = QjColors(
    cobalt: Color(0xFF2346E6),
    cobaltDeep: Color(0xFF1A34B0),
    cobalt50: Color(0xFFEEF2FF),
    cobalt100: Color(0xFFDCE4FF),
    sky: Color(0xFF38BDF8),
    marigold: Color(0xFFFFB020),
    marigold50: Color(0xFFFFF6E2),
    mint: Color(0xFF0FA977),
    mint50: Color(0xFFE5F7F0),
    rose: Color(0xFFE5484D),
    rose50: Color(0xFFFDECEC),
    bg: Color(0xFFF6F7FB),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFF1F3F9),
    surface3: Color(0xFFE8EBF4),
    line: Color(0xFFE4E7F0),
    lineStrong: Color(0xFFCDD2E1),
    ink: Color(0xFF151833),
    ink2: Color(0xFF474B6B),
    ink3: Color(0xFF7A7F9C),
  );

  static const dark = QjColors(
    cobalt: Color(0xFF4A6BFF),
    cobaltDeep: Color(0xFF3355F0),
    cobalt50: Color(0xFF1B2250),
    cobalt100: Color(0xFF243070),
    sky: Color(0xFF38BDF8),
    marigold: Color(0xFFFFB020),
    marigold50: Color(0xFF3A2C10),
    mint: Color(0xFF0FA977),
    mint50: Color(0xFF0F3329),
    rose: Color(0xFFE5484D),
    rose50: Color(0xFF3A1A22),
    bg: Color(0xFF0B0D1E),
    surface: Color(0xFF14172E),
    surface2: Color(0xFF1A1E3A),
    surface3: Color(0xFF232848),
    line: Color(0xFF262B4D),
    lineStrong: Color(0xFF363C66),
    ink: Color(0xFFF2F4FF),
    ink2: Color(0xFFB9BEDC),
    ink3: Color(0xFF8086AB),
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

ThemeData buildTheme(Brightness brightness) {
  final c = brightness == Brightness.dark ? QjColors.dark : QjColors.light;
  final scheme = ColorScheme(
    brightness: brightness,
    primary: c.cobalt,
    onPrimary: Colors.white,
    primaryContainer: c.cobalt50,
    onPrimaryContainer: c.cobalt,
    secondary: c.marigold,
    onSecondary: const Color(0xFF151833),
    tertiary: c.mint,
    onTertiary: Colors.white,
    error: c.rose,
    onError: Colors.white,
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
      TextStyle(fontFamily: 'Onest', fontSize: size, fontWeight: w, color: color, height: height, letterSpacing: spacing);
  final text = TextTheme(
    displaySmall: s(30, FontWeight.w800, c.ink, height: 1.15, spacing: -0.6),
    headlineMedium: s(24, FontWeight.w800, c.ink, height: 1.2, spacing: -0.4),
    headlineSmall: s(20, FontWeight.w700, c.ink, height: 1.25, spacing: -0.2),
    titleLarge: s(18, FontWeight.w700, c.ink, height: 1.3),
    titleMedium: s(16, FontWeight.w700, c.ink, height: 1.3),
    titleSmall: s(15, FontWeight.w600, c.ink, height: 1.3),
    bodyLarge: s(16, FontWeight.w400, c.ink, height: 1.5),
    bodyMedium: s(15, FontWeight.w400, c.ink2, height: 1.5),
    bodySmall: s(13, FontWeight.w400, c.ink3, height: 1.4),
    labelLarge: s(15, FontWeight.w600, c.ink),
    labelMedium: s(13, FontWeight.w600, c.ink2),
    labelSmall: s(11, FontWeight.w600, c.ink3, spacing: 0.2),
  );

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
        backgroundColor: c.cobalt,
        foregroundColor: Colors.white,
        disabledBackgroundColor: c.cobalt.withValues(alpha: 0.45),
        disabledForegroundColor: Colors.white,
        minimumSize: const Size(64, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        shape: pill,
        textStyle: s(16, FontWeight.w600, Colors.white),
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
      errorBorder: border(c.rose),
      focusedErrorBorder: border(c.rose),
      errorStyle: s(13, FontWeight.w500, c.rose),
      errorMaxLines: 3,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: c.surface,
      selectedColor: c.cobalt,
      side: BorderSide(color: c.line, width: 1.5),
      shape: pill,
      labelStyle: s(14, FontWeight.w600, c.ink2),
      secondaryLabelStyle: s(14, FontWeight.w600, Colors.white),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 6),
    ),
    cardTheme: CardThemeData(
      color: c.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(QjRadius.lg),
        side: BorderSide(color: c.line),
      ),
    ),
    dividerTheme: DividerThemeData(color: c.line, thickness: 1, space: 1),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: c.cobalt50,
      height: 64,
      labelTextStyle: WidgetStateProperty.resolveWith((states) => s(12, FontWeight.w600, states.contains(WidgetState.selected) ? c.cobalt : c.ink3)),
    ),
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
    progressIndicatorTheme: ProgressIndicatorThemeData(color: c.cobalt),
  );
}
