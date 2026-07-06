import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// A compact property header (thumbnail + text) shown at the top of the
/// key-features, timeline, financial and review steps.
///
/// [caption] renders above [title] in the secondary color (e.g.
/// `3bd / 2ba / 2200 sqft`); [title] renders in the primary color and may span
/// multiple lines (e.g. the address).
class DsPropertySummaryHeader extends StatelessWidget {
  const DsPropertySummaryHeader({
    super.key,
    required this.title,
    this.caption,
    this.image,
  });

  final String title;
  final String? caption;
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _Thumbnail(image: image, borderColor: ds.border, iconColor: ds.textTertiary),
        const SizedBox(width: DsSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (caption != null) ...<Widget>[
                Text(
                  caption!,
                  style: DsTypography.body.copyWith(color: ds.textSecondary),
                ),
                const SizedBox(height: DsSpacing.xs),
              ],
              Text(
                title,
                style: DsTypography.body.copyWith(color: ds.textPrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.image,
    required this.borderColor,
    required this.iconColor,
  });

  final ImageProvider? image;
  final Color borderColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: borderColor,
        borderRadius: DsRadius.inputBorderRadius,
        image: image == null
            ? null
            : DecorationImage(image: image!, fit: BoxFit.cover),
      ),
      alignment: Alignment.center,
      child: image == null
          ? Icon(Icons.image_outlined, color: iconColor, size: 24)
          : null,
    );
  }
}
