import 'package:flutter/material.dart';

import '../common/ds_dialog_scaffold.dart';
import '../common/ds_dropdown_field.dart';
import '../common/ds_primary_button.dart';
import '../common/ds_property_summary_header.dart';
import '../common/ds_secondary_button.dart';
import '../common/ds_text_field.dart';

/// Step 4 of 5 — "Financial Profile & Goal".
///
/// Expected selling price and selling priority.
class FinancialGoalPanel extends StatelessWidget {
  const FinancialGoalPanel({
    super.key,
    this.propertyImage,
    this.propertyCaption = '3bd / 2ba / 2200 sqft',
    this.propertyTitle = '111 Union St, Carroll Gardens, New York',
    this.priorityOptions = const <String>[
      'Highest Price',
      'Fastest Sale',
      'Balanced',
    ],
    this.priority,
    this.priceController,
    this.onPriorityChanged,
    this.onNext,
    this.onBack,
    this.onClose,
  });

  final ImageProvider? propertyImage;
  final String propertyCaption;
  final String propertyTitle;
  final List<String> priorityOptions;
  final String? priority;
  final TextEditingController? priceController;
  final ValueChanged<String?>? onPriorityChanged;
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
        caption: propertyCaption,
        image: propertyImage,
      ),
      stepLabel: '4.Financial Profile & Goal',
      fields: <Widget>[
        DsTextField(
          label: 'Expected Selling Price',
          suffixText: r'$',
          keyboardType: TextInputType.number,
          controller: priceController,
        ),
        DsDropdownField(
          label: 'Selling Priority',
          items: priorityOptions,
          value: priority,
          onChanged: onPriorityChanged,
        ),
      ],
      actions: <Widget>[
        DsPrimaryButton(label: 'Next (4/5)', onPressed: onNext),
        DsSecondaryButton(label: 'Back', onPressed: onBack),
      ],
    );
  }
}
