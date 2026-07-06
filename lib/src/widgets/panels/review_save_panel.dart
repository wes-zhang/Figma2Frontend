import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';
import '../common/ds_primary_button.dart';
import '../common/ds_secondary_button.dart';

/// A single bold-label / value row shown in the review summary card.
@immutable
class ReviewItem {
  const ReviewItem(this.label, this.value);

  final String label;
  final String value;
}

/// A coloured criteria tag rendered below the review card.
@immutable
class PropertyTag {
  const PropertyTag(this.label, this.background, this.foreground);

  final String label;
  final Color background;
  final Color foreground;
}

/// Step 5 of 5 — "Your Property Profile" review card.
///
/// Mirrors the Figma `panel-dialog-upload-save` design: a property listing card
/// (image, price + status, key facts, a bold-label summary and Edit / Save
/// actions) followed by a row of coloured criteria tags.
class ReviewSavePanel extends StatelessWidget {
  const ReviewSavePanel({
    super.key,
    this.propertyImage,
    this.title = 'Your Property Profile',
    this.price = r'$2,950,000',
    this.statusLabel = 'Private',
    this.facts = '3 bd · 2 ba · 2200 sqft',
    this.address = 'Unit 4, 412 Henry St, Carroll Gardens, New York',
    this.items = const <ReviewItem>[
      ReviewItem('Property Type', 'Condo'),
      ReviewItem('Must-have Facilities', 'Pool, Garage, Schools Nearby'),
      ReviewItem('Selling Timeline', '3 months'),
      ReviewItem('Selling Reasons', 'Relocation'),
      ReviewItem('Selling Priority', 'Highest Price'),
    ],
    this.tags = const <PropertyTag>[
      PropertyTag('Relocation', Color(0xFFFFE0B2), Color(0xFFA66C16)),
      PropertyTag('Est. \$3M', Color(0xFFCEEAAE), Color(0xFF659A26)),
      PropertyTag('New York', Color(0xFFB2EBF2), Color(0xFF229FAE)),
      PropertyTag('Condo', Color(0xFFB2EBF2), Color(0xFF229FAE)),
      PropertyTag('Highest Price', Color(0xFFFFF9C4), Color(0xFFA4950D)),
      PropertyTag('3-month', Color(0xFFC5CAE9), Color(0xFF4F60CB)),
    ],
    this.onEdit,
    this.onSave,
    this.maxWidth = 400,
  });

  final ImageProvider? propertyImage;
  final String title;
  final String price;
  final String statusLabel;
  final String facts;
  final String address;
  final List<ReviewItem> items;
  final List<PropertyTag> tags;
  final VoidCallback? onEdit;
  final VoidCallback? onSave;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _Card(
            ds: ds,
            propertyImage: propertyImage,
            title: title,
            price: price,
            statusLabel: statusLabel,
            facts: facts,
            address: address,
            items: items,
            onEdit: onEdit,
            onSave: onSave,
          ),
          const SizedBox(height: DsSpacing.sm),
          if (tags.isNotEmpty) _Tags(tags: tags),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.ds,
    required this.propertyImage,
    required this.title,
    required this.price,
    required this.statusLabel,
    required this.facts,
    required this.address,
    required this.items,
    required this.onEdit,
    required this.onSave,
  });

  final DsThemeExtension ds;
  final ImageProvider? propertyImage;
  final String title;
  final String price;
  final String statusLabel;
  final String facts;
  final String address;
  final List<ReviewItem> items;
  final VoidCallback? onEdit;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ds.surface,
        borderRadius: DsRadius.panelBorderRadius,
        border: Border.all(color: ds.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(
              DsSpacing.lg,
              DsSpacing.lg,
              DsSpacing.lg,
              DsSpacing.md,
            ),
            child: Text(
              title,
              style: DsTypography.title.copyWith(color: ds.textPrimary),
            ),
          ),
          _HeroImage(ds: ds, image: propertyImage),
          const SizedBox(height: DsSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: DsSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      price,
                      style:
                          DsTypography.title.copyWith(color: DsColors.primaryDeep),
                    ),
                    const SizedBox(width: DsSpacing.sm),
                    _StatusTag(label: statusLabel),
                  ],
                ),
                const SizedBox(height: DsSpacing.sm),
                Text(
                  facts,
                  style: DsTypography.caption.copyWith(color: ds.textPrimary),
                ),
                const SizedBox(height: DsSpacing.xs),
                Text(
                  address,
                  style: DsTypography.caption.copyWith(color: ds.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: DsSpacing.sm),
          for (final ReviewItem item in items) ...<Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DsSpacing.lg),
              child: _SummaryRow(item: item, ds: ds),
            ),
            const SizedBox(height: DsSpacing.sm),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(
              DsSpacing.lg,
              0,
              DsSpacing.lg,
              DsSpacing.lg,
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: DsSecondaryButton(label: 'Edit', onPressed: onEdit),
                ),
                const SizedBox(width: DsSpacing.sm),
                Expanded(
                  child: DsPrimaryButton(label: 'Save(5/5)', onPressed: onSave),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.ds, required this.image});

  final DsThemeExtension ds;
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: image == null
                ? Container(
                    color: ds.background,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.image_outlined,
                      size: 32,
                      color: ds.textTertiary,
                    ),
                  )
                : Image(image: image!, fit: BoxFit.cover),
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _Dot(active: true),
                    _Dot(active: false),
                    _Dot(active: false),
                    _Dot(active: false),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2.8),
      width: 8.4,
      height: 8.4,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Colors.white : Colors.black.withValues(alpha: 0.5),
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  const _StatusTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: DsSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: DsColors.accentPurple.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: DsTypography.fontFamily,
          fontWeight: FontWeight.w400,
          fontSize: 10,
          height: 16 / 10,
          color: DsColors.accentPurple,
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.item, required this.ds});

  final ReviewItem item;
  final DsThemeExtension ds;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: DsTypography.caption.copyWith(color: ds.textPrimary),
        children: <InlineSpan>[
          TextSpan(
            text: '${item.label}: ',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          TextSpan(
            text: item.value,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              color: ds.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tags extends StatelessWidget {
  const _Tags({required this.tags});

  final List<PropertyTag> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 2,
      runSpacing: 2,
      children: <Widget>[
        for (final PropertyTag tag in tags)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
            decoration: BoxDecoration(
              color: tag.background,
              borderRadius: BorderRadius.circular(DsRadius.button - 2),
            ),
            child: Text(
              tag.label,
              style: TextStyle(
                fontFamily: DsTypography.fontFamily,
                fontWeight: FontWeight.w600,
                fontSize: 11,
                height: 16 / 11,
                color: tag.foreground,
              ),
            ),
          ),
      ],
    );
  }
}
