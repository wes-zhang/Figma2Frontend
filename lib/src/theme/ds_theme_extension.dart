import 'package:flutter/material.dart';

import '../tokens/colors.dart';

/// Carries the Real DS semantic color tokens on top of Flutter's [ThemeData].
///
/// Widgets read colors via [DsThemeExtension.of], which keeps them themeable
/// and safe to use even when no [DsThemeExtension] has been registered (it
/// falls back to [DsThemeExtension.light]).
@immutable
class DsThemeExtension extends ThemeExtension<DsThemeExtension> {
  const DsThemeExtension({
    required this.primary,
    required this.onPrimary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.surface,
    required this.background,
    required this.border,
  });

  final Color primary;
  final Color onPrimary;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color surface;
  final Color background;
  final Color border;

  /// Light theme tokens (the only mode defined in the Figma "Real DS" system).
  static const DsThemeExtension light = DsThemeExtension(
    primary: DsColors.primary,
    onPrimary: DsColors.onPrimary,
    textPrimary: DsColors.textPrimary,
    textSecondary: DsColors.textSecondary,
    textTertiary: DsColors.textTertiary,
    surface: DsColors.surface,
    background: DsColors.background,
    border: DsColors.border,
  );

  /// Resolves the Real DS tokens from [context], falling back to [light].
  static DsThemeExtension of(BuildContext context) {
    return Theme.of(context).extension<DsThemeExtension>() ?? light;
  }

  @override
  DsThemeExtension copyWith({
    Color? primary,
    Color? onPrimary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? surface,
    Color? background,
    Color? border,
  }) {
    return DsThemeExtension(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      surface: surface ?? this.surface,
      background: background ?? this.background,
      border: border ?? this.border,
    );
  }

  @override
  DsThemeExtension lerp(covariant DsThemeExtension? other, double t) {
    if (other == null) return this;
    return DsThemeExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      background: Color.lerp(background, other.background, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }
}
