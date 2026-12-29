# SpecularSpotlight

Subtle pointer-tracked specular sheen across machined cards, paired with a top-edge chamfered rim catch-light. Replaced the earlier `HolographicCardPhysics` 3D tilt wrapper.

## Import

```dart
import 'package:profile/shared/widgets/specular_spotlight.dart';
```

## Props

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | — | Wrapped card subtree (required) |
| `borderRadius` | `double` | `AppRadius.container` | Clip radius around the card sheen |
| `tint` | `Color?` | Theme-adaptive champagne gold (`AppColors.goldSoft` dark, `AppColors.gold` light) | Spotlight tint |
| `radius` | `double` | `280` | Radial spotlight radius in logical pixels |
| `intensity` | `double?` | `0.085` (dark) / `0.11` (light) | Peak radial gradient alpha |
| `showTopRim` | `bool` | `true` | Draws the 1px chamfered catch-light along the top edge |

## Performance & Accessibility

- Strictly mouse-only (`PointerDeviceKind.mouse` via `MouseRegion.onHover`); touch interactions bypass pointer tracking.
- Drives repaint through a `ValueNotifier<Offset?>` passed to `_SpecularPainter(..., repaint: pointer)` so hover pointer motion repaints only the `CustomPaint` foreground layer without rebuilding `child`.
- Returns `widget.child` directly when `AppMedia.reduceMotion(context)` is enabled.
