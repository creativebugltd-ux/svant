import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colour and type foundations for Svanta.
///
/// Palette is drawn from the founding brief: warm parchment grounds, warm
/// near-black ink, a single ghee-flame gold accent, and a "pre-dawn" dark mode.
class AppPalette {
  // Light — warm parchment / sandstone.
  static const groundLight = Color(0xFFF3EDDF);
  static const surfaceLight = Color(0xFFFBF7EC);
  static const surfaceAltLight = Color(0xFFECE2CC);
  static const inkLight = Color(0xFF2A2620);
  static const inkSoftLight = Color(0xFF5B5346);
  static const ruleLight = Color(0xFFD9CDAD);
  static const accentLight = Color(0xFFB0742A);

  // Dark — "pre-dawn": deep warm black, parchment text, the same gold.
  static const groundDark = Color(0xFF17140E);
  static const surfaceDark = Color(0xFF201C15);
  static const surfaceAltDark = Color(0xFF2B251A);
  static const inkDark = Color(0xFFEEE3CC);
  static const inkSoftDark = Color(0xFFB8AC90);
  static const ruleDark = Color(0xFF3A3327);
  static const accentDark = Color(0xFFD69A4C);
}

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

    // Latin display + body faces from the brief. Devanagari content uses its
    // own face, applied at the widget level (see AartiText).
    final display = GoogleFonts.marcellus();
    final baseText = GoogleFonts.spectralTextTheme(
      ThemeData(brightness: brightness).textTheme,
    ).apply(bodyColor: ink, displayColor: ink);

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
        labelLarge: GoogleFonts.commissioner(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
          color: ink,
        ),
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
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.commissioner(fontSize: 12, fontWeight: FontWeight.w600),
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
        hintStyle: TextStyle(color: inkSoft),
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

/// Devanagari text style for aarti / stotra bodies.
TextStyle devanagariStyle({
  required Color color,
  double fontSize = 20,
  FontWeight weight = FontWeight.w400,
}) {
  return GoogleFonts.tiroDevanagariMarathi(
    color: color,
    fontSize: fontSize,
    fontWeight: weight,
    height: 1.9,
  );
}
