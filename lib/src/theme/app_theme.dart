import 'package:flutter/material.dart';

import '../tokens/colors.dart';
import '../tokens/typography.dart';
import 'ds_theme_extension.dart';

/// Builds the [ThemeData] for the Real DS design system.
///
/// Uses Material 3 as the base and layers the Real DS palette on top via
/// [DsThemeExtension] and a Material [ColorScheme] seeded from the brand green.
abstract final class AppTheme {
  /// The light theme — the only mode defined in the Figma "Real DS" system.
  static ThemeData get light {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: DsColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: DsColors.primary,
      onPrimary: DsColors.onPrimary,
      surface: DsColors.surface,
      onSurface: DsColors.textPrimary,
      outline: DsColors.border,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: DsTypography.fontFamily,
      scaffoldBackgroundColor: DsColors.background,
      textTheme: const TextTheme(
        titleMedium: DsTypography.title,
        labelLarge: DsTypography.button,
        bodyMedium: DsTypography.body,
        bodySmall: DsTypography.caption,
      ),
      extensions: const <ThemeExtension<dynamic>>[
        DsThemeExtension.light,
      ],
    );
  }
}
