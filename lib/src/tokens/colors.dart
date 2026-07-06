import 'package:flutter/widgets.dart';

/// Raw color tokens for the Real DS design system.
///
/// Values are mirrored 1:1 from the Figma "Real DS" variable collection so the
/// palette stays the single source of truth. Prefer reading colors through
/// [DsThemeExtension] inside widgets; use these constants only when a
/// [BuildContext] is not available.
abstract final class DsColors {
  /// `Real DS/color/BrokerageDemo_Primary/Primary` — brand green.
  static const Color primary = Color(0xFF0FB919);

  /// `Real DS/color/BrokerageDemo_Primary/Deep` — deep green (price text).
  static const Color primaryDeep = Color(0xFF429D46);

  /// `Real DS/color/semantic/warning`.
  static const Color warning = Color(0xFFF59E0B);

  /// `Real DS/color/accent/purple`.
  static const Color accentPurple = Color(0xFF895CF6);

  /// Foreground color rendered on top of [primary].
  static const Color onPrimary = Color(0xFFFFFFFF);

  /// `Real DS/color/neutral/text-primary`.
  static const Color textPrimary = Color(0xFF111827);

  /// `Real DS/color/neutral/text-secondary`.
  static const Color textSecondary = Color(0xFF6B7280);

  /// `Real DS/color/neutral/text-tertiary`.
  static const Color textTertiary = Color(0xFF9CA3AF);

  /// `Real DS/color/neutral/surface` — cards, dialogs, inputs.
  static const Color surface = Color(0xFFFFFFFF);

  /// `Real DS/color/neutral/background` — page / drop-zone background.
  static const Color background = Color(0xFFF6F7F5);

  /// `Real DS/color/neutral/border`.
  static const Color border = Color(0xFFE5E7EB);
}
