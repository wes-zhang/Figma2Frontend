import 'package:flutter/widgets.dart';

/// Corner-radius tokens for the Real DS design system, in logical pixels.
abstract final class DsRadius {
  /// Buttons (`button-primary`).
  static const double button = 6;

  /// Inputs and the dialog card.
  static const double input = 8;

  /// Same value as [input]; kept as a distinct semantic token for the panel.
  static const double panel = 8;

  /// Photo upload drop-zone.
  static const double upload = 12;

  static const Radius buttonRadius = Radius.circular(button);
  static const Radius inputRadius = Radius.circular(input);
  static const Radius panelRadius = Radius.circular(panel);
  static const Radius uploadRadius = Radius.circular(upload);

  static const BorderRadius buttonBorderRadius =
      BorderRadius.all(buttonRadius);
  static const BorderRadius inputBorderRadius = BorderRadius.all(inputRadius);
  static const BorderRadius panelBorderRadius = BorderRadius.all(panelRadius);
  static const BorderRadius uploadBorderRadius = BorderRadius.all(uploadRadius);
}
