import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Solid primary action button (Figma `button-primary`, Solid style).
///
/// Full-width, 40px tall, brand-green background. Supports Default / Hover /
/// Pressed / Inactive states. Passing `null` to [onPressed] renders the
/// inactive (disabled) state.
class DsPrimaryButton extends StatefulWidget {
  const DsPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.iconLeft,
    this.iconRight,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? iconLeft;
  final IconData? iconRight;

  bool get _enabled => onPressed != null;

  @override
  State<DsPrimaryButton> createState() => _DsPrimaryButtonState();
}

class _DsPrimaryButtonState extends State<DsPrimaryButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);

    Color background = ds.primary;
    if (!widget._enabled) {
      background = ds.primary.withValues(alpha: 0.4);
    } else if (_pressed) {
      background = _shade(ds.primary, 0.16);
    } else if (_hovered) {
      background = _shade(ds.primary, 0.08);
    }

    return MouseRegion(
      cursor: widget._enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: GestureDetector(
        onTapDown: widget._enabled ? (_) => _setPressed(true) : null,
        onTapUp: widget._enabled ? (_) => _setPressed(false) : null,
        onTapCancel: widget._enabled ? () => _setPressed(false) : null,
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          height: 40,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: DsSpacing.lg,
            vertical: DsSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: background,
            borderRadius: DsRadius.buttonBorderRadius,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (widget.iconLeft != null) ...<Widget>[
                Icon(widget.iconLeft, size: 18, color: ds.onPrimary),
                const SizedBox(width: DsSpacing.xs),
              ],
              Text(
                widget.label,
                style: DsTypography.button.copyWith(color: ds.onPrimary),
              ),
              if (widget.iconRight != null) ...<Widget>[
                const SizedBox(width: DsSpacing.xs),
                Icon(widget.iconRight, size: 18, color: ds.onPrimary),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _setHovered(bool value) {
    if (_hovered != value) setState(() => _hovered = value);
  }

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }
}

/// Darkens [color] by [amount] (0..1) by blending towards black.
Color _shade(Color color, double amount) {
  return Color.alphaBlend(
    Colors.black.withValues(alpha: amount),
    color,
  );
}
