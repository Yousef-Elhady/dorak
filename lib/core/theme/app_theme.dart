import 'package:material_ui/material_ui.dart';

import 'package:dorak/core/theme/app_colors.dart';
import 'package:dorak/core/theme/app_typography.dart';
import 'package:dorak/core/theme/status_colors.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(
        scheme: AppColors.lightColorScheme,
        statusColors: StatusColors.light,
      );

  static ThemeData dark() => _build(
        scheme: AppColors.darkColorScheme,
        statusColors: StatusColors.dark,
      );

  static ThemeData _build({
    required ColorScheme scheme,
    required StatusColors statusColors,
  }) {
    final textTheme = AppTypography.buildTextTheme(scheme);

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[statusColors],
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.brightness == Brightness.light
            ? scheme.surfaceContainerLowest
            : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
    );
  }
}
