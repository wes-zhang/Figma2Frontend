import 'package:flutter/widgets.dart';

import 'colors.dart';

/// Typography tokens for the Real DS design system (Inter typeface).
///
/// Mirrors the `Real DS/Mobile/*` text styles from Figma. `height` is expressed
/// as the Flutter line-height multiple (Figma lineHeight / fontSize).
abstract final class DsTypography {
  /// Font family shared by every text style. Bundle the Inter font (see
  /// `pubspec.yaml`) so this resolves; otherwise Flutter falls back gracefully.
  static const String fontFamily = 'Inter';

  /// `Real DS/Mobile/Title` — Inter SemiBold 16 / 22.
  static const TextStyle title = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 22 / 16,
    color: DsColors.textPrimary,
  );

  /// SemiBold field / step label — Inter SemiBold 14 / 20.
  static const TextStyle label = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    color: DsColors.textPrimary,
  );

  /// `Real DS/Mobile/Button` — Inter SemiBold 14 / 20.
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    color: DsColors.textPrimary,
  );

  /// `Real DS/Mobile/Body` — Inter Regular 14 / 20.
  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 20 / 14,
    color: DsColors.textPrimary,
  );

  /// Bolded Body — the `Body` token with a Bold (700) weight, matching the
  /// Figma field labels that apply the Body text style and then bold it
  /// (e.g. "Property Type", "Must-have Facilities").
  static const TextStyle bodyBold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 14,
    height: 20 / 14,
    color: DsColors.textPrimary,
  );

  /// `Real DS/Mobile/Caption` — Inter Regular 12 / 16.
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 16 / 12,
    color: DsColors.textSecondary,
  );
}
