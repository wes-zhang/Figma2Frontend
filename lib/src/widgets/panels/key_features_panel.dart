import 'package:flutter/material.dart';

import '../../tokens/spacing.dart';
import '../common/ds_dialog_scaffold.dart';
import '../common/ds_dropdown_field.dart';
import '../common/ds_primary_button.dart';
import '../common/ds_property_summary_header.dart';
import '../common/ds_secondary_button.dart';
import '../common/ds_text_field.dart';

/// Step 2 of 5 — "Property Key Features".
///
/// Bedroom / bathroom counts, square footage, property type and facilities.
class KeyFeaturesPanel extends StatelessWidget {
  const KeyFeaturesPanel({
    super.key,
    this.propertyImage,
    this.propertyTitle = '111 Union St,\nCarroll Gardens, New York',
    this.propertyTypes = const <String>['Condo', 'Co-op', 'Townhouse', 'Single Family', 'Multi Family'],
    this.propertyType,
    this.bedroomController,
    this.bathroomController,
    this.squareFootageController,
    this.facilitiesController,
    this.onPropertyTypeChanged,
    this.onNext,
    this.onBack,
    this.onClose,
  });

  final ImageProvider? propertyImage;
  final String propertyTitle;
  final List<String> propertyTypes;
  final String? propertyType;
  final TextEditingController? bedroomController;
  final TextEditingController? bathroomController;
  final TextEditingController? squareFootageController;
  final TextEditingController? facilitiesController;
  final ValueChanged<String?>? onPropertyTypeChanged;
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return DsDialogScaffold(
      title: 'Create your property profile',
      onClose: onClose,
      propertyHeader: DsPropertySummaryHeader(
        title: propertyTitle,
        image: propertyImage,
      ),
      stepLabel: '2.Property Key Features',
      fields: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: DsTextField(
                label: 'Bedroom',
                keyboardType: TextInputType.number,
                controller: bedroomController,
              ),
            ),
            const SizedBox(width: DsSpacing.lg),
            Expanded(
              child: DsTextField(
                label: 'Bathroom',
                keyboardType: TextInputType.number,
                controller: bathroomController,
              ),
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: DsTextField(
                label: 'Total square footage',
                suffixText: 'sqft',
                keyboardType: TextInputType.number,
                controller: squareFootageController,
              ),
            ),
            const SizedBox(width: DsSpacing.lg),
            Expanded(
              child: DsDropdownField(
                label: 'Property Type',
                items: propertyTypes,
                value: propertyType,
                onChanged: onPropertyTypeChanged,
              ),
            ),
          ],
        ),
        DsTextField(
          label: 'Must-have Facilities',
          controller: facilitiesController,
        ),
      ],
      actions: <Widget>[
        DsPrimaryButton(label: 'Next (2/5)', onPressed: onNext),
        DsSecondaryButton(label: 'Back', onPressed: onBack),
      ],
    );
  }
}
