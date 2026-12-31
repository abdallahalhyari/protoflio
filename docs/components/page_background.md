# PageBackground

The portfolio shell and case studies use the active theme’s solid scaffold color. An optional tint is blended into that color before painting.

## Import

```dart
import 'package:profile/features/shell/presentation/widgets/page_background.dart';
```

## Props

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | — | Foreground page content (required) |
| `overlay` | `Color?` | `null` | Optional flat tint alpha-blended over the scaffold surface (used by case studies) |

## Palette

| Theme | Canvas |
| --- | --- |
| Light | `AppColors.paper` |
| Dark | `AppColors.darkSurface` |

## Example

```dart
PageBackground(
  child: HomeContent(),
)
```
