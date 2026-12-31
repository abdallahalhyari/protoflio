# Design System — Issued Credential Tokens & ThemeExtension

Living specification for `lib/core/theme/`. The visual identity draws from a physical polycarbonate smart card: **polycarbonate card stock**, **issuer ink**, **contact-plate gold** (interactive accent), **guilloche platinum & graphite** (structure, sequence, live status), and **signal red** (errors only).

## Architecture

```
lib/core/theme/
├── tokens.dart                  # Barrel export for all scales
├── tokens/
│   ├── colors.dart              # Ink ramp, brand accents, WCAG contrast helpers
│   ├── elevation.dart           # Ink-tinted AppElevation shadow tiers
│   ├── typography.dart          # Readex Pro scale + Instrument Serif wordmark + Share Tech Mono MRZ
│   ├── spacing.dart             # 4pt AppSpacing scale + section rhythm tokens
│   ├── radius.dart              # Tier + intent AppRadius tokens
│   ├── motion.dart              # AppMotion durations + M3 easing curves
│   └── breakpoints.dart         # AppBreakpoints + AppMedia accessibility helpers
├── app_palette.dart             # ThemeExtension<AppPalette> (lerp-able semantic roles)
├── surface_tone.dart            # BuildContext ergonomic getters backed by AppPalette
├── app_theme.dart               # AppTheme.light() & AppTheme.dark() Material 3 themes
└── components/
    ├── button_theme.dart        # Filled, Outlined, Text, Elevated, IconButton defaults
    ├── surface_theme.dart       # Card, Dialog, BottomSheet, Menu, Chip, Tooltip defaults
    ├── input_theme.dart         # TextField decoration defaults
    └── text_theme.dart          # Material text roles with display negative tracking
```

## `AppPalette` (`ThemeExtension<AppPalette>`)

Registered directly on `AppTheme.light()` and `AppTheme.dark()` so theme transitions interpolate smoothly through `AnimatedTheme`. Access via `context.palette` or shorthand `SurfaceTone` getters:

| Role | `SurfaceTone` getter | Dark | Light | Purpose |
|---|---|---|---|---|
| `cardSurface` | `context.cardGlass` | `AppColors.darkCard` | `AppColors.cardStock` | Opaque polycarbonate card stock |
| `cardSurfaceHover` | `context.cardGlassHover` | `AppColors.darkCardHover` | Gold blended over card stock at 12% | Hover / active card surface |
| `modalSurface` | `context.modalSurface` | `AppColors.darkModal` | `AppColors.cardStock` | Dialogs, sheets, menus |
| `tonalSurface` | `context.tonalSurface` | `AppColors.darkCardHover` | `AppColors.ink100` | Borderless static tags, inactive pills, icon wells |
| `tonalSurfaceHover` | `context.tonalSurfaceHover` | `AppColors.darkSurfaceElevated` | `AppColors.ink200` | Interactive hover wells |
| `accentText` | `context.accentText` | `AppColors.goldSoft` | `AppColors.goldDeep` | Legible contact-gold text/icons (>5:1) |
| `sequenceLine` | `context.sequenceLine` | `AppColors.platinumLight` | `AppColors.graphiteDeep` | Timelines, architecture layers, masthead accent |
| `guillocheRule` | `context.guillocheRule` | `platinumLight @ 35%` | `platinum @ 35%` | Credential dividers & section rules |
| `statusPositive` | `context.statusPositive` | `AppColors.platinumLight` | `AppColors.graphiteDeep` | Live availability & positive status pips |

## `AppElevation`

Ink-tinted shadows only (never colored neon glows):

- `AppElevation.none` — resting flat elements & chips
- `AppElevation.subtle(isDark)` — subtle light-mode lift for floating pills/bars
- `AppElevation.floating(isDark)` — floating chrome & docks
- `AppElevation.lifted(isDark)` — hovered/selected cards
- `AppElevation.modal(isDark)` — dialogs & floating companion docks
- `AppElevation.sheet(isDark)` — anchored bottom sheets

## Guardrail Tests

- `test/design_system_test.dart` — verifies `AppPalette` registration, `lerp`, `copyWith`, WCAG AA/5:1+ contrast ratios in both modes, `AppElevation` tiers, and Material 3 component themes.
- `test/token_lint_test.dart` — blocks raw hex colors, raw `fontSize` literals, raw millisecond `Duration`s, and non-rounded Material icons outside `lib/core/theme/`.
