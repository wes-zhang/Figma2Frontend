import 'package:flutter/material.dart';

import '../common/ds_dialog_scaffold.dart';
import '../common/ds_dropdown_field.dart';
import '../common/ds_primary_button.dart';
import '../common/ds_property_summary_header.dart';
import '../common/ds_secondary_button.dart';

/// Step 3 of 5 — "Timeline & Motivation".
///
/// Selling timeline and reason for selling.
class TimelineMotivationPanel extends StatelessWidget {
  const TimelineMotivationPanel({
    super.key,
    this.propertyImage,
    this.propertyCaption = '3bd / 2ba / 2200 sqft',
    this.propertyTitle = '111 Union St, Carroll Gardens, New York',
    this.timelineOptions = const <String>[
      'Within 1 month',
      '1-3 months',
      '3-6 months',
      '6+ months',
    ],
    this.reasonOptions = const <String>[
      'Relocation',
      'Upsizing',
      'Downsizing',
      'Investment',
      'Other',
    ],
    this.timeline,
    this.reason,
    this.onTimelineChanged,
    this.onReasonChanged,
    this.onNext,
    this.onBack,
    this.onClose,
  });

  final ImageProvider? propertyImage;
  final String propertyCaption;
  final String propertyTitle;
  final List<String> timelineOptions;
  final List<String> reasonOptions;
  final String? timeline;
  final String? reason;
  final ValueChanged<String?>? onTimelineChanged;
  final ValueChanged<String?>? onReasonChanged;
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
      stepLabel: '3.Timeline & Motivation',
      fields: <Widget>[
        DsDropdownField(
          label: 'Selling Timeline',
          items: timelineOptions,
          value: timeline,
          onChanged: onTimelineChanged,
        ),
        DsDropdownField(
          label: 'Reason for selling',
          items: reasonOptions,
          value: reason,
          onChanged: onReasonChanged,
        ),
      ],
      actions: <Widget>[
        DsPrimaryButton(label: 'Next (3/5)', onPressed: onNext),
        DsSecondaryButton(label: 'Back', onPressed: onBack),
      ],
    );
  }
}
