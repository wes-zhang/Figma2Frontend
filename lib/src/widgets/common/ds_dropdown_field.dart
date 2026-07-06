import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// A labelled dropdown/select matching the Real DS field style.
///
/// Renders a SemiBold label above a 44px-tall select with an 8px radius, a
/// neutral border and a trailing chevron.
class DsDropdownField extends StatelessWidget {
  const DsDropdownField({
    super.key,
    required this.label,
    required this.items,
    this.value,
    this.hintText,
    this.onChanged,
  });

  final String label;
  final List<String> items;
  final String? value;
  final String? hintText;
  final ValueChanged<String?>? onChanged;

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
          child: Text(
            label,
            style: DsTypography.bodyBold.copyWith(color: ds.textPrimary),
          ),
        ),
        const SizedBox(height: DsSpacing.sm),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: ds.textSecondary),
          hint: hintText == null
              ? null
              : Text(
                  hintText!,
                  style: DsTypography.body.copyWith(color: ds.textTertiary),
                ),
          style: DsTypography.body.copyWith(color: ds.textPrimary),
          dropdownColor: ds.surface,
          items: items
              .map(
                (String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                ),
              )
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: ds.surface,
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
