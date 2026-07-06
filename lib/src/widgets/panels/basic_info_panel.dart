import 'package:flutter/material.dart';

import '../../tokens/spacing.dart';
import '../common/ds_dialog_scaffold.dart';
import '../common/ds_photo_upload.dart';
import '../common/ds_primary_button.dart';
import '../common/ds_secondary_button.dart';
import '../common/ds_text_field.dart';

/// Step 1 of 5 — "Property Basic Details".
///
/// Address + unit/floor inputs and a photo upload drop-zone.
class BasicInfoPanel extends StatelessWidget {
  const BasicInfoPanel({
    super.key,
    this.addressController,
    this.unitController,
    this.floorController,
    this.onUploadPhotos,
    this.onNext,
    this.onCancel,
    this.onClose,
  });

  final TextEditingController? addressController;
  final TextEditingController? unitController;
  final TextEditingController? floorController;
  final VoidCallback? onUploadPhotos;
  final VoidCallback? onNext;
  final VoidCallback? onCancel;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return DsDialogScaffold(
      title: 'Create your property profile',
      stepLabel: '1.Property Basic Details',
      onClose: onClose,
      fields: <Widget>[
        DsTextField(
          label: 'Property Address',
          leadingMarker: '📍',
          hintText: 'e.g. 12 Henry St, Brooklyn, NY / MLS#: 501388',
          controller: addressController,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: DsTextField(
                label: 'Unit / Apt #',
                hintText: 'e.g. 4b (Optional)',
                controller: unitController,
              ),
            ),
            const SizedBox(width: DsSpacing.lg),
            Expanded(
              child: DsTextField(
                label: 'Floor',
                hintText: 'e.g. 5 (Optional)',
                controller: floorController,
              ),
            ),
          ],
        ),
        DsPhotoUpload(onTap: onUploadPhotos),
      ],
      actions: <Widget>[
        DsPrimaryButton(label: 'Next (1/5)', onPressed: onNext),
        DsSecondaryButton(label: 'Cancel', onPressed: onCancel),
      ],
    );
  }
}
