import 'package:flutter/material.dart';

/// Colour and type foundations for Svānt.
///
/// Values are the locked brand-sheet tokens: warm parchment grounds, warm
/// near-black ink, the ghee-gold accent, and a "pre-dawn" dark palette.
class AppPalette {
  // Light — parchment.
  static const groundLight = Color(0xFFF4EEDF); // parchment
  static const surfaceLight = Color(0xFFFBF7EC); // raised
  static const surfaceAltLight = Color(0xFFEDE3CB);
  static const inkLight = Color(0xFF262019);
  static const inkSoftLight = Color(0xFF5B5244);
  static const ruleLight = Color(0xFFD8CBAC);
  static const accentLight = Color(0xFFB0742A); // ghee-gold

  // Dark — "pre-dawn".
  static const groundDark = Color(0xFF141009); // ground
  static const surfaceDark = Color(0xFF1E1810); // raised
  static const surfaceAltDark = Color(0xFF261F14);
  static const inkDark = Color(0xFFEFE4CC);
  static const inkSoftDark = Color(0xFFB7AB8F);
  static const ruleDark = Color(0xFF372E1F);
  static const accentDark = Color(0xFFD89A4C);
}

/// The bundled brand faces (see pubspec `flutter/fonts`).
const _display = 'Marcellus'; // wordmark / headings
const _body = 'Spectral'; // reading
const _ui = 'Commissioner'; // labels / data
const _devanagari = 'Tiro Devanagari Marathi'; // all Sanskrit / Marathi content

/// The single Devanagari face for the whole app. Every Latin text style falls
/// back to this for Devanagari codepoints, so Marathi UI text renders in one
/// hand everywhere (app bars, nav, hints, section headers, body, the closing
/// line) — matching aarti content.
const List<String> devanagariFallback = [_devanagari];

TextStyle? _dv(TextStyle? s) =>
    s?.copyWith(fontFamilyFallback: devanagariFallback);

/// Add the Devanagari fallback to every slot of a text theme.
TextTheme _withDevanagariFallback(TextTheme t) => TextTheme(
      displayLarge: _dv(t.displayLarge),
      displayMedium: _dv(t.displayMedium),
      displaySmall: _dv(t.displaySmall),
      headlineLarge: _dv(t.headlineLarge),
      headlineMedium: _dv(t.headlineMedium),
      headlineSmall: _dv(t.headlineSmall),
      titleLarge: _dv(t.titleLarge),
      titleMedium: _dv(t.titleMedium),
      titleSmall: _dv(t.titleSmall),
      bodyLarge: _dv(t.bodyLarge),
      bodyMedium: _dv(t.bodyMedium),
      bodySmall: _dv(t.bodySmall),
      labelLarge: _dv(t.labelLarge),
      labelMedium: _dv(t.labelMedium),
      labelSmall: _dv(t.labelSmall),
    );

class AppTheme {
  const AppTheme._();

  static ThemeData get light => _build(
        brightness: Brightness.light,
        ground: AppPalette.groundLight,
        surface: AppPalette.surfaceLight,
        surfaceAlt: AppPalette.surfaceAltLight,
        ink: AppPalette.inkLight,
        inkSoft: AppPalette.inkSoftLight,
        rule: AppPalette.ruleLight,
        accent: AppPalette.accentLight,
      );

  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        ground: AppPalette.groundDark,
        surface: AppPalette.surfaceDark,
        surfaceAlt: AppPalette.surfaceAltDark,
        ink: AppPalette.inkDark,
        inkSoft: AppPalette.inkSoftDark,
        rule: AppPalette.ruleDark,
        accent: AppPalette.accentDark,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color ground,
    required Color surface,
    required Color surfaceAlt,
    required Color ink,
    required Color inkSoft,
    required Color rule,
    required Color accent,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: brightness == Brightness.light ? Colors.white : AppPalette.groundDark,
      secondary: accent,
      onSecondary: brightness == Brightness.light ? Colors.white : AppPalette.groundDark,
      error: const Color(0xFF9E2B25),
      onError: Colors.white,
      surface: surface,
      onSurface: ink,
      surfaceContainerHighest: surfaceAlt,
      outline: rule,
    );

    // Latin display + body faces from the brief. Devanagari codepoints in any
    // of these fall back to Tiro Devanagari Marathi (see [devanagariFallback]).
    const display = TextStyle(
      fontFamily: _display,
      fontFamilyFallback: devanagariFallback,
    );
    final baseText = _withDevanagariFallback(
      ThemeData(brightness: brightness)
          .textTheme
          .apply(fontFamily: _body, bodyColor: ink, displayColor: ink),
    );

    final label = TextStyle(
      fontFamily: _ui,
      fontFamilyFallback: devanagariFallback,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.4,
      color: ink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: ground,
      canvasColor: ground,
      dividerColor: rule,
      textTheme: baseText.copyWith(
        headlineMedium: display.copyWith(fontSize: 26, color: ink, height: 1.2),
        headlineSmall: display.copyWith(fontSize: 21, color: ink, height: 1.2),
        titleLarge: display.copyWith(fontSize: 19, color: ink),
        labelLarge: label,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: ground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: display.copyWith(fontSize: 22, color: ink),
        iconTheme: IconThemeData(color: inkSoft),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: accent.withValues(alpha: 0.16),
        labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(
            fontFamily: _ui,
            fontFamilyFallback: devanagariFallback,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: rule),
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(
          color: inkSoft,
          fontFamily: _body,
          fontFamilyFallback: devanagariFallback,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: rule),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: rule),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: accent),
        ),
      ),
    );
  }
}

/// One Devanagari face for all Sanskrit / Marathi content — Tiro Devanagari
/// Marathi. Used for aarti bodies *and* every aarti title (library cards,
/// favourites, the detail app bar) so they read as one hand.
TextStyle devanagariStyle({
  required Color color,
  double fontSize = 20,
  FontWeight weight = FontWeight.w400,
  double height = 1.9,
}) {
  return TextStyle(
    fontFamily: _devanagari,
    color: color,
    fontSize: fontSize,
    fontWeight: weight,
    height: height,
  );
}

/// Title-weight variant of [devanagariStyle] for aarti headings.
TextStyle devanagariTitleStyle({
  required Color color,
  double fontSize = 19,
}) =>
    devanagariStyle(color: color, fontSize: fontSize, height: 1.35);
