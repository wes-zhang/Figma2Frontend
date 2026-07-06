import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// A labelled text input matching the Real DS field style.
///
/// Renders a SemiBold label (with an optional leading emoji/marker) above a
/// 44px-tall input with an 8px radius and a neutral border. An optional
/// [suffixText] renders inside the field on the trailing edge (e.g. `sqft`,
/// `$`).
class DsTextField extends StatelessWidget {
  const DsTextField({
    super.key,
    required this.label,
    this.hintText,
    this.leadingMarker,
    this.suffixText,
    this.controller,
    this.keyboardType,
    this.onChanged,
  });

  final String label;
  final String? hintText;

  /// Optional leading glyph rendered before the label (e.g. the `📍` marker).
  final String? leadingMarker;

  /// Optional trailing text rendered inside the field.
  final String? suffixText;

  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);

    final OutlineInputBorder baseBorder = OutlineInputBorder(
      borderRadius: DsRadius.inputBorderRadius,
      borderSide: BorderSide(color: ds.border),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: DsSpacing.xs),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (leadingMarker != null) ...<Widget>[
                Text(
                  leadingMarker!,
                  style: DsTypography.title.copyWith(color: ds.textSecondary),
                ),
                const SizedBox(width: DsSpacing.xs),
              ],
              Flexible(
                child: Text(
                  label,
                  style: DsTypography.bodyBold.copyWith(color: ds.textPrimary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: DsSpacing.sm),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          onChanged: onChanged,
          style: DsTypography.body.copyWith(color: ds.textPrimary),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: ds.surface,
            hintText: hintText,
            hintStyle: DsTypography.body.copyWith(color: ds.textTertiary),
            suffixIcon: suffixText == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(right: DsSpacing.input),
                    child: Text(
                      suffixText!,
                      style:
                          DsTypography.label.copyWith(color: ds.textSecondary),
                    ),
                  ),
            suffixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: DsSpacing.input,
              vertical: DsSpacing.md,
            ),
            constraints: const BoxConstraints(minHeight: 44),
            border: baseBorder,
            enabledBorder: baseBorder,
            focusedBorder: baseBorder.copyWith(
              borderSide: BorderSide(color: ds.primary),
            ),
          ),
        ),
      ],
    );
  }
}
