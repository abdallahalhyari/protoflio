# PageBackground

Ambient architectural stage for all portfolio pages. Renders the base dark/light canvas gradient, a subtle top zenith studio wash, and a fading micro-dot engineering grid inside an isolated `RepaintBoundary`.

## Import

```dart
import 'package:profile/features/shell/presentation/widgets/page_background.dart';
```

## Props

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | — | Foreground page content (required) |
| `overlay` | `Color?` | `null` | Optional flat tint alpha-blended over the scaffold surface (used by case studies) |

## Variants (auto)

| Variant | Trigger | Base | Zenith Wash | Grid |
|---|---|---|---|---|
| Dark | `brightness == Brightness.dark` | `stageDarkStart` → `stageDarkMid` → `stageDarkEnd` | `AppColors.gold @ 6.5%` | `white @ 5.5%` fading radially |
| Light | `brightness == Brightness.light` | `stageLightStart` → `stageLightMid` → `stageLightEnd` | `AppColors.gold @ 4.5%` | `AppColors.ink900 @ 4.5%` fading radially |

## Tokens Used

- **Colors**: `AppColors.stageDark*`, `AppColors.stageLight*`, `AppColors.gold`, `AppColors.ink900`

## Accessibility & Performance

- Purely decorative — `CustomPaint` wrapped in `IgnorePointer` + `RepaintBoundary`
- Static zero-tick paint (no mouse-move orb churn or shader blur overhead)
- Foreground `child` receives all pointer and keyboard events

## Example

```dart
PageBackground(
  child: HomeContent(),
)
```
