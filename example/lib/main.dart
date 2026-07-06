import 'package:flutter/material.dart';
import 'package:real_ds/real_ds.dart';

void main() => runApp(const RealDsGalleryApp());

/// Demo app that showcases every Real DS step panel and its variants.
class RealDsGalleryApp extends StatelessWidget {
  const RealDsGalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Real DS Gallery',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _GalleryPage(),
    );
  }
}

class _GalleryPage extends StatefulWidget {
  const _GalleryPage();

  @override
  State<_GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<_GalleryPage> {
  String? _propertyType;
  String? _timeline;
  String? _reason;
  String? _priority;

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Real DS — Create Property Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DsSpacing.xxl),
        child: Center(
          child: Wrap(
            spacing: DsSpacing.xxl,
            runSpacing: DsSpacing.xxl,
            alignment: WrapAlignment.center,
            children: <Widget>[
              _panel(
                'Step 1 · Basic Info',
                BasicInfoPanel(
                  onUploadPhotos: () => _snack('Upload photos'),
                  onNext: () => _snack('Next → step 2'),
                  onCancel: () => _snack('Cancel'),
                  onClose: () => _snack('Close'),
                ),
              ),
              _panel(
                'Step 2 · Key Features',
                KeyFeaturesPanel(
                  propertyType: _propertyType,
                  onPropertyTypeChanged: (String? v) =>
                      setState(() => _propertyType = v),
                  onNext: () => _snack('Next → step 3'),
                  onBack: () => _snack('Back → step 1'),
                ),
              ),
              _panel(
                'Step 3 · Timeline & Motivation',
                TimelineMotivationPanel(
                  timeline: _timeline,
                  reason: _reason,
                  onTimelineChanged: (String? v) =>
                      setState(() => _timeline = v),
                  onReasonChanged: (String? v) => setState(() => _reason = v),
                  onNext: () => _snack('Next → step 4'),
                  onBack: () => _snack('Back → step 2'),
                ),
              ),
              _panel(
                'Step 4 · Financial Goal',
                FinancialGoalPanel(
                  priority: _priority,
                  onPriorityChanged: (String? v) =>
                      setState(() => _priority = v),
                  onNext: () => _snack('Next → step 5'),
                  onBack: () => _snack('Back → step 3'),
                ),
              ),
              _panel(
                'Step 5 · Review & Save',
                ReviewSavePanel(
                  onEdit: () => _snack('Edit'),
                  onSave: () => _snack('Saved!'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _panel(String caption, Widget panel) {
    return SizedBox(
      width: 400,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: DsSpacing.md),
            child: Text(caption, style: DsTypography.label),
          ),
          panel,
        ],
      ),
    );
  }
}
