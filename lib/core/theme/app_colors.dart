import 'package:material_ui/material_ui.dart';

/// Canonical color tokens translated from Stitch `DESIGN.md`.
abstract final class AppColors {
  static const Color brandTeal = Color(0xFF0E6B73);
  static const Color brandCoral = Color(0xFFE8583A);

  // Light scheme
  static const Color lightPrimary = Color(0xFF0E6B73);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFCDEFF2);
  static const Color lightOnPrimaryContainer = Color(0xFF00363B);
  static const Color lightSecondary = Color(0xFFB3381E);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFE8583A);
  static const Color lightOnSecondaryContainer = Color(0xFF122427);
  static const Color lightTertiary = Color(0xFF3A5F66);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightTertiaryContainer = Color(0xFFD8ECEF);
  static const Color lightOnTertiaryContainer = Color(0xFF13262A);
  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightErrorContainer = Color(0xFFFFDAD5);
  static const Color lightOnErrorContainer = Color(0xFF930009);
  static const Color lightSurface = Color(0xFFF7FAFA);
  static const Color lightSurfaceDim = Color(0xFFD3E0E2);
  static const Color lightSurfaceBright = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFF0F6F7);
  static const Color lightSurfaceContainer = Color(0xFFE9F1F2);
  static const Color lightSurfaceContainerHigh = Color(0xFFE0EBEC);
  static const Color lightSurfaceContainerHighest = Color(0xFFD3E0E2);
  static const Color lightOnSurface = Color(0xFF13262A);
  static const Color lightOnSurfaceVariant = Color(0xFF587076);
  static const Color lightOutline = Color(0xFF587076);
  static const Color lightOutlineVariant = Color(0xFFD3E0E2);
  static const Color lightInverseSurface = Color(0xFF13262A);
  static const Color lightOnInverseSurface = Color(0xFFF7FAFA);
  static const Color lightInversePrimary = Color(0xFF5CCFD9);

  // Dark scheme
  static const Color darkPrimary = Color(0xFF5CCFD9);
  static const Color darkOnPrimary = Color(0xFF00363B);
  static const Color darkPrimaryContainer = Color(0xFF0C4F55);
  static const Color darkOnPrimaryContainer = Color(0xFFCDEFF2);
  static const Color darkSecondary = Color(0xFFFF9A82);
  static const Color darkOnSecondary = Color(0xFF3B0E04);
  static const Color darkSecondaryContainer = Color(0xFFFF9A82);
  static const Color darkOnSecondaryContainer = Color(0xFF2B0800);
  static const Color darkTertiary = Color(0xFF97B0B5);
  static const Color darkOnTertiary = Color(0xFF0C1416);
  static const Color darkTertiaryContainer = Color(0xFF1C2D31);
  static const Color darkOnTertiaryContainer = Color(0xFFE1EEF0);
  static const Color darkError = Color(0xFFFFB4AB);
  static const Color darkOnError = Color(0xFF690004);
  static const Color darkErrorContainer = Color(0xFF930009);
  static const Color darkOnErrorContainer = Color(0xFFFFDAD5);
  static const Color darkSurface = Color(0xFF0C1416);
  static const Color darkSurfaceDim = Color(0xFF0C1416);
  static const Color darkSurfaceBright = Color(0xFF1C2D31);
  static const Color darkSurfaceContainerLowest = Color(0xFF091012);
  static const Color darkSurfaceContainerLow = Color(0xFF142023);
  static const Color darkSurfaceContainer = Color(0xFF182629);
  static const Color darkSurfaceContainerHigh = Color(0xFF1C2D31);
  static const Color darkSurfaceContainerHighest = Color(0xFF2F4348);
  static const Color darkOnSurface = Color(0xFFE1EEF0);
  static const Color darkOnSurfaceVariant = Color(0xFF97B0B5);
  static const Color darkOutline = Color(0xFF97B0B5);
  static const Color darkOutlineVariant = Color(0xFF2F4348);
  static const Color darkInverseSurface = Color(0xFFE1EEF0);
  static const Color darkOnInverseSurface = Color(0xFF13262A);
  static const Color darkInversePrimary = Color(0xFF0E6B73);

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: lightPrimary,
    onPrimary: lightOnPrimary,
    primaryContainer: lightPrimaryContainer,
    onPrimaryContainer: lightOnPrimaryContainer,
    secondary: lightSecondary,
    onSecondary: lightOnSecondary,
    secondaryContainer: lightSecondaryContainer,
    onSecondaryContainer: lightOnSecondaryContainer,
    tertiary: lightTertiary,
    onTertiary: lightOnTertiary,
    tertiaryContainer: lightTertiaryContainer,
    onTertiaryContainer: lightOnTertiaryContainer,
    error: lightError,
    onError: lightOnError,
    errorContainer: lightErrorContainer,
    onErrorContainer: lightOnErrorContainer,
    surface: lightSurface,
    onSurface: lightOnSurface,
    surfaceDim: lightSurfaceDim,
    surfaceBright: lightSurfaceBright,
    surfaceContainerLowest: lightSurfaceContainerLowest,
    surfaceContainerLow: lightSurfaceContainerLow,
    surfaceContainer: lightSurfaceContainer,
    surfaceContainerHigh: lightSurfaceContainerHigh,
    surfaceContainerHighest: lightSurfaceContainerHighest,
    onSurfaceVariant: lightOnSurfaceVariant,
    outline: lightOutline,
    outlineVariant: lightOutlineVariant,
    inverseSurface: lightInverseSurface,
    onInverseSurface: lightOnInverseSurface,
    inversePrimary: lightInversePrimary,
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: darkPrimary,
    onPrimary: darkOnPrimary,
    primaryContainer: darkPrimaryContainer,
    onPrimaryContainer: darkOnPrimaryContainer,
    secondary: darkSecondary,
    onSecondary: darkOnSecondary,
    secondaryContainer: darkSecondaryContainer,
    onSecondaryContainer: darkOnSecondaryContainer,
    tertiary: darkTertiary,
    onTertiary: darkOnTertiary,
    tertiaryContainer: darkTertiaryContainer,
    onTertiaryContainer: darkOnTertiaryContainer,
    error: darkError,
    onError: darkOnError,
    errorContainer: darkErrorContainer,
    onErrorContainer: darkOnErrorContainer,
    surface: darkSurface,
    onSurface: darkOnSurface,
    surfaceDim: darkSurfaceDim,
    surfaceBright: darkSurfaceBright,
    surfaceContainerLowest: darkSurfaceContainerLowest,
    surfaceContainerLow: darkSurfaceContainerLow,
    surfaceContainer: darkSurfaceContainer,
    surfaceContainerHigh: darkSurfaceContainerHigh,
    surfaceContainerHighest: darkSurfaceContainerHighest,
    onSurfaceVariant: darkOnSurfaceVariant,
    outline: darkOutline,
    outlineVariant: darkOutlineVariant,
    inverseSurface: darkInverseSurface,
    onInverseSurface: darkOnInverseSurface,
    inversePrimary: darkInversePrimary,
  );
}
