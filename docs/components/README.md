# Component library

Living documentation for high-frequency portfolio widgets and the design system. Each file follows the same shape: purpose → variants → props → states → tokens → a11y → do/don't → example.

## Design system & documented components

| Component | Description | Kind |
|---|---|---|
| [Design System](design_system.md) | `AppPalette` ThemeExtension, `AppElevation`, `SurfaceTone`, M3 component themes | Foundation |
| [PrimaryButton](primary_button.md) | Hero CTA with tactile press + magnetic pull + haptics | Action |
| [EditorialChip](editorial_chip.md) | Pill-shaped meta / stack / status label | Data |
| [PageBackground](page_background.md) | Ambient architectural stage — zenith glow + fading micro-dot grid | Layout |
| [SpecularSpotlight](specular_spotlight.md) | Pointer-tracked card sheen + top rim catch-light (replaces removed `HolographicCardPhysics`) | Motion / Surface |
| [PulsingDot](pulsing_dot.md) | 14×14 live availability status pip (reduced-motion aware) | Feedback |

## Tokens

See `lib/core/theme/tokens.dart` for:

- `AppSpacing` — 4pt scale (`xs`-`xxl`) + `sectionControls` / `sectionContent` rhythm
- `AppRadius` — tier + intent radius scale (`pill`, `card`, `container`, `chip`)
- `AppMotion` — durations + M3 easing
- `AppColors` — issuer-ink ramp, contact-plate gold, guilloche teal, signal red, WCAG helpers
- `AppElevation` — ink-tinted shadow scale (`none`, `subtle`, `floating`, `lifted`, `modal`, `sheet`)
- `AppTypography` — Readex Pro 7-step scale + Instrument Serif cover wordmark + Share Tech Mono MRZ

Prefer semantic getters on `SurfaceTone` (`context.tonalSurface`, `context.accentText`, `context.sequenceLine`, `context.guillocheRule`) and intent-named tokens (`AppMotion.cardHover`, `AppRadius.pill`) over inline `isDark ?` checks.

## When to add a new component doc

1. Widget is used 3+ places
2. Widget has variants or states (not a leaf visual)
3. Consumers reach for `Container + BoxDecoration` clones — replace with a documented primitive

Adding one is cheap. Skipping the doc is why 40+ chip clones existed before `EditorialChip` landed.
