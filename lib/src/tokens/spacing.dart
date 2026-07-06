/// Spacing scale for the Real DS design system, in logical pixels.
///
/// Derived from the paddings and gaps used by the Figma upload dialog
/// (`4 / 8 / 12 / 14 / 16 / 20 / 24`).
abstract final class DsSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;

  /// Horizontal padding used inside input fields.
  static const double input = 14;

  /// Default gap between stacked elements and the dialog content padding.
  static const double lg = 16;

  static const double xl = 20;
  static const double xxl = 24;
}
