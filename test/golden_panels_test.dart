import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_ds/real_ds.dart';

/// Renders each Real DS step panel to a golden PNG for visual verification.
///
/// Generate / refresh the images with:
///   flutter test --update-goldens
Future<void> _loadFont(String family, String path) async {
  final File file = File(path);
  if (!file.existsSync()) return;
  final Uint8List bytes = file.readAsBytesSync();
  final FontLoader loader = FontLoader(family)
    ..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  await loader.load();
}

void main() {
  setUpAll(() async {
    await _loadFont('Inter', 'fonts/Inter.ttf');
    // Load the Material icon glyphs so icons don't render as tofu boxes.
    final String? flutterRoot = Platform.environment['FLUTTER_ROOT'];
    if (flutterRoot != null) {
      await _loadFont(
        'MaterialIcons',
        '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      );
    }
  });

  Future<void> capture(
    WidgetTester tester,
    Widget panel,
    String name,
  ) async {
    await tester.binding.setSurfaceSize(const Size(440, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: Scaffold(
          backgroundColor: DsColors.background,
          body: Center(
            child: SizedBox(width: 400, child: panel),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byWidget(panel),
      matchesGoldenFile('goldens/$name.png'),
    );
  }

  void noop() {}

  testWidgets('step 1 · basic info', (WidgetTester tester) async {
    await capture(
      tester,
      BasicInfoPanel(
        onUploadPhotos: noop,
        onNext: noop,
        onCancel: noop,
        onClose: noop,
      ),
      'step1_basic_info',
    );
  });

  testWidgets('step 2 · key features', (WidgetTester tester) async {
    await capture(
      tester,
      KeyFeaturesPanel(onNext: noop, onBack: noop),
      'step2_key_features',
    );
  });

  testWidgets('step 3 · timeline & motivation', (WidgetTester tester) async {
    await capture(
      tester,
      TimelineMotivationPanel(onNext: noop, onBack: noop),
      'step3_timeline_motivation',
    );
  });

  testWidgets('step 4 · financial goal', (WidgetTester tester) async {
    await capture(
      tester,
      FinancialGoalPanel(onNext: noop, onBack: noop),
      'step4_financial_goal',
    );
  });

  testWidgets('step 5 · review & save', (WidgetTester tester) async {
    await capture(
      tester,
      ReviewSavePanel(onEdit: noop, onSave: noop),
      'step5_review_save',
    );
  });
}
