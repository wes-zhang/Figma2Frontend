import 'package:flutter/material.dart';

import '../../theme/ds_theme_extension.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// The outer card that frames the "Create your property profile" steps.
///
/// Layout mirrors the Figma `panel-dialog-upload` structure:
/// - Title section — `padding: 16 16 16 0`. When [onClose] is provided the
///   title is left-aligned with a trailing close button (space-between);
///   otherwise the title is centered (steps 2–4).
/// - Optional [propertyHeader] section — `padding: 16 16 16 0`.
/// - Content section — `padding: 16`, `gap: 16`, containing the [stepLabel],
///   the [fields], and the [actions].
class DsDialogScaffold extends StatelessWidget {
  const DsDialogScaffold({
    super.key,
    required this.title,
    required this.fields,
    required this.actions,
    this.stepLabel,
    this.propertyHeader,
    this.onClose,
    this.maxWidth = 400,
  });

  /// Dialog title, e.g. `Create your property profile`.
  final String title;

  /// Optional property summary shown between the title and the content.
  final Widget? propertyHeader;

  /// Optional step caption, e.g. `1.Property Basic Details`.
  final String? stepLabel;

  /// The step's field widgets.
  final List<Widget> fields;

  /// The footer action buttons (primary first, secondary below).
  final List<Widget> actions;

  /// When provided, a close button is shown and the title is left-aligned.
  final VoidCallback? onClose;

  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final DsThemeExtension ds = DsThemeExtension.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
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
                0,
              ),
              child: _TitleBar(title: title, onClose: onClose, ds: ds),
            ),
            if (propertyHeader != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  DsSpacing.lg,
                  DsSpacing.lg,
                  DsSpacing.lg,
                  0,
                ),
                child: propertyHeader,
              ),
            Padding(
              padding: const EdgeInsets.all(DsSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _withGaps(<Widget>[
                  if (stepLabel != null)
                    Text(
                      stepLabel!,
                      style:
                          DsTypography.label.copyWith(color: ds.textTertiary),
                    ),
                  ...fields,
                  ...actions,
                ], DsSpacing.lg),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static List<Widget> _withGaps(List<Widget> items, double gap) {
    if (items.isEmpty) return items;
    final List<Widget> spaced = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      spaced.add(items[i]);
      if (i != items.length - 1) {
        spaced.add(SizedBox(height: gap));
      }
    }
    return spaced;
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar({required this.title, required this.onClose, required this.ds});

  final String title;
  final VoidCallback? onClose;
  final DsThemeExtension ds;

  @override
  Widget build(BuildContext context) {
    final Text titleText = Text(
      title,
      style: DsTypography.title.copyWith(color: ds.textPrimary),
    );

    if (onClose == null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[Flexible(child: titleText)],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(child: titleText),
        const SizedBox(width: DsSpacing.sm),
        Opacity(
          opacity: 0.7,
          child: GestureDetector(
            onTap: onClose,
            behavior: HitTestBehavior.opaque,
            child: Icon(Icons.close, size: 16, color: ds.textPrimary),
          ),
        ),
      ],
    );
  }
}
