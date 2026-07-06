import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Secondary action button (Figma `button-primary`, Outline style).
///
/// Full-width, 40px tall, white background with a brand-green border and label.
/// Used for the dialog's `Cancel` / `Back` actions. Supports Default / Hover /
/// Pressed / Inactive states; passing `null` to [onPressed] disables it.
class DsSecondaryButton extends StatefulWidget {
  const DsSecondaryButton({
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
  State<DsSecondaryButton> createState() => _DsSecondaryButtonState();
}

class _DsSecondaryButtonState extends State<DsSecondaryButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);
    final double opacity = widget._enabled ? 1 : 0.4;

    Color fill = ds.surface;
    if (widget._enabled && _pressed) {
      fill = ds.primary.withValues(alpha: 0.12);
    } else if (widget._enabled && _hovered) {
      fill = ds.primary.withValues(alpha: 0.06);
    }

    final Color foreground = ds.primary.withValues(alpha: opacity);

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
            color: fill,
            borderRadius: DsRadius.buttonBorderRadius,
            border: Border.all(color: foreground),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (widget.iconLeft != null) ...<Widget>[
                Icon(widget.iconLeft, size: 18, color: foreground),
                const SizedBox(width: DsSpacing.xs),
              ],
              Text(
                widget.label,
                style: DsTypography.button.copyWith(color: foreground),
              ),
              if (widget.iconRight != null) ...<Widget>[
                const SizedBox(width: DsSpacing.xs),
                Icon(widget.iconRight, size: 18, color: foreground),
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
