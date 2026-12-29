import 'package:material_ui/material_ui.dart';

/// Typography scale translated from `DESIGN.md` (Cairo for display/headlines,
/// Tajawal for titles/body/labels, with tabular figures support).
abstract final class AppTypography {
  static const String displayFontFamily = 'Cairo';
  static const String bodyFontFamily = 'Tajawal';
  static const List<String> fontFallback = <String>[
    'Segoe UI',
    'Roboto',
    'Arial',
    'sans-serif',
  ];

  static TextTheme buildTextTheme(ColorScheme scheme) {
    final onSurface = scheme.onSurface;
    final onSurfaceVariant = scheme.onSurfaceVariant;

    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: displayFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 44 / 36,
        letterSpacing: 0,
        color: onSurface,
      ),
      // Maps to `display-lg-mobile` (28px / 36px) in DESIGN.md
      displayMedium: TextStyle(
        fontFamily: displayFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 36 / 28,
        letterSpacing: 0,
        color: onSurface,
      ),
      headlineLarge: TextStyle(
        fontFamily: displayFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 32 / 24,
        letterSpacing: 0,
        color: onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: displayFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 28 / 20,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: bodyFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 26 / 18,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleMedium: TextStyle(
        fontFamily: bodyFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 24 / 16,
        letterSpacing: 0,
        color: onSurface,
      ),
      bodyLarge: TextStyle(
        fontFamily: bodyFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 26 / 16,
        letterSpacing: 0,
        color: onSurfaceVariant,
      ),
      bodyMedium: TextStyle(
        fontFamily: bodyFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 24 / 15,
        letterSpacing: 0,
        color: onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontFamily: bodyFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 15,
        fontWeight: FontWeight.w700,
        height: 20 / 15,
        letterSpacing: 0,
        color: onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: bodyFontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 13,
        fontWeight: FontWeight.w700,
        height: 18 / 13,
        letterSpacing: 0,
        color: onSurfaceVariant,
      ),
    );
  }
}
