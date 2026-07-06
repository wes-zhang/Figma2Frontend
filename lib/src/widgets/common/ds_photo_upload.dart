import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// The dashed photo upload drop-zone used in the "Basic Details" step.
///
/// 145px tall, subtle background, 1.5px dashed border with a 12px radius, and a
/// centered upload icon + prompt + hint.
class DsPhotoUpload extends StatelessWidget {
  const DsPhotoUpload({
    super.key,
    this.title = 'Tap to upload photos',
    this.hint = 'JPG, PNG up to 10MB',
    this.onTap,
  });

  final String title;
  final String hint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);

    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: ds.border,
          radius: DsRadius.upload,
          strokeWidth: 1.5,
        ),
        child: Container(
          height: 145,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: DsSpacing.xl),
          decoration: BoxDecoration(
            color: ds.background,
            borderRadius: DsRadius.uploadBorderRadius,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(Icons.file_upload_outlined, size: 32, color: ds.textPrimary),
              const SizedBox(height: DsSpacing.sm),
              Text(
                title,
                style: DsTypography.body.copyWith(color: ds.textPrimary),
              ),
              const SizedBox(height: DsSpacing.sm),
              Text(
                hint,
                style: DsTypography.caption.copyWith(color: ds.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Paints a dashed rounded-rectangle border around the child.
class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final double strokeWidth;

  static const double _dashLength = 6;
  static const double _gapLength = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final Path path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(distance, distance + _dashLength),
          paint,
        );
        distance += _dashLength + _gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        radius != oldDelegate.radius ||
        strokeWidth != oldDelegate.strokeWidth;
  }
}
