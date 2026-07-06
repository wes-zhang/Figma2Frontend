# Real DS (Flutter)

A Flutter design-system package generated from the Figma **"Create your property profile"** upload dialog flow (`panel-dialog-upload`). It ships the design tokens, theming, reusable primitives, and the five step panels of the wizard.

- **Source design:** [RM Wireframe – Figma](https://www.figma.com/design/Mh73qeJdxsDOTNQcePh06r/RM-Wireframe-Test-with-cursor?node-id=3373-7296)
- **Design token collection:** `Real DS`

## Toolchain / versions

- **Flutter:** `>= 3.27.0` (stable)
- **Dart:** `>= 3.6.0`
- Base: **Material 3** + a `ThemeExtension` (`DsThemeExtension`) carrying the Real DS palette.

> Note: the Flutter SDK was not available in the generation environment, so `flutter analyze` / `flutter test` were not executed here. Run them locally (see below). The code targets the versions above; if you use an older Flutter, adjust the color API (`Color.withValues`, added in 3.27) accordingly.

## Install

This is a path/local package. From an app:

```yaml
dependencies:
  real_ds:
    path: ../Figma2Frontend   # or your relative path
```

Then:

```bash
flutter pub get
flutter analyze
```

### Fonts (Inter)

The typography uses **Inter**. Bundle the font (uncomment the `flutter/fonts` block in `pubspec.yaml` and add the `.ttf` files) or add the [`google_fonts`](https://pub.dev/packages/google_fonts) package. Without it, Flutter falls back to the platform default — layout still works.

## Apply the theme

```dart
import 'package:flutter/material.dart';
import 'package:real_ds/real_ds.dart';

MaterialApp(
  theme: AppTheme.light,
  home: const MyPage(),
);
```

Read tokens anywhere via the extension:

```dart
final ds = DsThemeExtension.of(context);
final green = ds.primary; // #0FB919
```

## Use the panels

```dart
BasicInfoPanel(
  onNext: () => controller.goToStep(2),
  onCancel: Navigator.of(context).pop,
  onClose: Navigator.of(context).pop,
);

KeyFeaturesPanel(
  propertyType: selectedType,
  onPropertyTypeChanged: (v) => setState(() => selectedType = v),
  onNext: () => controller.goToStep(3),
  onBack: () => controller.goToStep(1),
);

ReviewSavePanel(
  items: const [
    ReviewItem('Property Type', 'Condo'),
    ReviewItem('Selling Timeline', '3 months'),
  ],
  onSave: submit,
  onBack: () => controller.goToStep(4),
);
```

Run the gallery to see all five panels and their variants:

```bash
cd example
flutter run
```

## Figma → Flutter mapping

| Step | Figma frame / title | Figma node | Flutter widget |
| --- | --- | --- | --- |
| 1 (basicinfo) | `1.Property Basic Details` | `6314:74379` | `BasicInfoPanel` |
| 2 (keyfeature) | `2.Property Key Features` | `6314:74633` | `KeyFeaturesPanel` |
| 3 (plan) | `3.Timeline & Motivation` | `6314:74764` | `TimelineMotivationPanel` |
| 4 (goal) | `4.Financial Profile & Goal` | `6314:74955` | `FinancialGoalPanel` |
| 5 (save) | `5.Final Review` *(rendered as a summary in Figma; re-created here in the shared dialog style)* | — | `ReviewSavePanel` |

Shared primitives: `DsDialogScaffold`, `DsTextField`, `DsDropdownField`, `DsPrimaryButton`, `DsSecondaryButton`, `DsPhotoUpload`, `DsPropertySummaryHeader`.

## Design tokens

### Colors (`DsColors` / `DsThemeExtension`)

| Token | Value |
| --- | --- |
| `primary` | `#0FB919` |
| `textPrimary` | `#111827` |
| `textSecondary` | `#6B7280` |
| `textTertiary` | `#9CA3AF` |
| `surface` | `#FFFFFF` |
| `background` | `#F6F7F5` |
| `border` | `#E5E7EB` |

### Typography (`DsTypography`, Inter)

| Token | Weight | Size / line-height |
| --- | --- | --- |
| `title` | SemiBold | 16 / 22 |
| `label` | SemiBold | 14 / 20 |
| `button` | SemiBold | 14 / 20 |
| `body` | Regular | 14 / 20 |
| `bodyBold` | Bold (700) | 14 / 20 |
| `caption` | Regular | 12 / 16 |

> `bodyBold` is the `Body` token bolded — used for field labels (e.g. "Property Type", "Must-have Facilities") that apply the Body style and then bold it in Figma.

### Spacing (`DsSpacing`)

`4 · 8 · 12 · 14 (input) · 16 · 20 · 24`

### Radius (`DsRadius`)

`button 6 · input/panel 8 · upload 12`

## Project structure

```text
lib/
  real_ds.dart                 # barrel export
  src/
    tokens/                    # colors, typography, spacing, radius
    theme/                     # app_theme + ds_theme_extension
    widgets/
      common/                  # dialog scaffold, fields, buttons, upload, header
      panels/                  # the 5 step panels
example/                       # gallery app
```
