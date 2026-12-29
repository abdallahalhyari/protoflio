# Abdallah Alhyari — Portfolio

Editorial magazine-style portfolio built in Flutter. Runs on web, iOS, and Android from a single codebase. Highlights senior mobile engineering experience: offline-first architecture, NFC / ISO-7816 APDU, JWT security, and multi-year enterprise Flutter delivery.

Live: [alhyari.web.app](https://alhyari.web.app)

---

## Sections

| # | Section | Content |
|---|---------|---------|
| 01 | Intro | Wordmark cover, role kicker, CTAs |
| 02 | Selected Work | 4 enterprise case studies with architectural dossiers |
| 03 | Engineering | 4 production architecture flowcharts (Clean, Offline-First, NFC APDU, JWT/Keystore) |
| 04 | Experience | Career timeline + academic annex + certifications |
| 05 | Skills & Stack | 13 disciplines with mastery levels + flip-card details |
| 06 | Roles & Advisory | Six-hat perspective deck (draggable poker fan on desktop) |
| 07 | Contact | Live-ticking Amman clock, engagement matrix, one-tap presets, verified channels |

## Tech Stack

- **Flutter 3.6+ / Dart 3** — single codebase for web, iOS, Android, desktop (macOS runner included for local dev/testing).
- **flutter_bloc + equatable** — BLoC state management (`lib/core/bloc/{navigation,theme,locale}`, plus per-feature blocs under `lib/features/*/bloc/`).
- **Material 3** theming — `AppTheme` derived from a seed color with per-brightness `ColorScheme`.
- **Design tokens** (`lib/theme/tokens.dart`) — `AppSpacing`, `AppRadius`, `AppMotion`, `AppTypography`, `AppColors` (slate scale + editorial accents).
- **Firebase Hosting** — deploy target only; the Flutter app itself has no `firebase_core`/Firebase SDK dependency. Analytics ships via `web/index.html`'s `gtag` snippet, called from Dart through `dart:js_interop` (`lib/service/analytics_service_web.dart`) — no Dart-side Firebase init needed.
- **url_launcher** — email / phone / social channel deep links.
- **shared_preferences** — persisted theme mode + locale.
- **Bundled variable & editorial fonts** (`fonts/InstrumentSerif-Regular.ttf` editorial display serif, `fonts/ReadexPro.ttf` Latin/Arabic/Czech variable UI font, and `fonts/ShareTechMono-Regular.ttf` mono badges) — no `google_fonts` dependency.
- **flutter_localizations + intl** — `en`, `ar`, `cs` locales (see `lib/l10n/`).

## Architecture

Feature-first: each top-level section owns its `page/`, `widget/`, `bloc/`, `model/`, and `data/` — cross-cutting app shell and state live in `core/` and `features/shell/`.

```
lib/
├── main.dart                       # MaterialApp bootstrap + global scroll behavior
├── core/
│   ├── services/                    # Cross-cutting platform services (analytics, audio, linking)
│   ├── theme/                       # Design tokens + ThemeData (AppTheme, AppColors, AppSpacing, AppMotion...)
│   └── bloc/                        # Global state (theme, locale)
│       ├── theme/                   # ThemeBloc — light/dark mode, live section-accent seed color
│       └── locale/                  # LocaleBloc — en / ar / cs
├── shared/                          # Cross-feature utilities and UI components
│   ├── util/                        # Helpers, math, pure Dart utils
│   └── widget/                      # Cross-feature components (PrimaryButton, HolographicCardPhysics, AppToast...)
├── l10n/                            # ARB files + generated AppLocalizations (en, ar, cs)
└── features/
    ├── shell/                       # HomeScreen: desktop PageView + mobile continuous scroll,
    │                                 #   HomeController (real nav state), keyboard nav, scroll interceptor
    ├── intro/                       # Hero section (presentation/)
    ├── projects/                    # Selected Work grid, domain filters, case-study modal (presentation/domain/data)
    ├── case_study/                  # Dedicated full-page case studies (routed via CaseStudyRouter, not the modal)
    ├── engineering/                 # Architecture flowcharts + simulator (presentation/domain/data)
    ├── experience/                  # Career timeline (presentation/domain/data)
    ├── skills/                      # Skill tiles + category filters (presentation/domain/data)
    ├── hats/                        # Perspective card deck (presentation/domain/data)
    └── contact/                     # Contact channels + inquiry composer (presentation/)
```

Notable architectural detail: Global navigation state is managed by `HomeController`/`_HomeScreenState` instead of a BLoC. `HomeController` exposes `ValueListenable` properties (`pageIndex`, `showScrollToTop`) which are observed via `ValueListenableBuilder` to surgically rebuild UI elements like nav pills, dots, and the folio bar without prop-drilling or relying on heavier state management. Use `HomeController.of(context).goTo(...)` / `.scrollToMobileSection(...)` to drive navigation.

## Running

Prereqs: Flutter 3.6+, Dart 3, Xcode + CocoaPods (iOS/macOS), Android Studio (Android).

```bash
flutter pub get
flutter run -d chrome              # web
flutter run -d ios                 # simulator
flutter run -d android             # device / emulator
flutter run -d macos               # desktop
```

Or via the `Makefile` / npm scripts (both wrap the same commands):

```bash
make format         # dart format lib/ test/
make analyze         # flutter analyze
make test            # flutter test
make build            # flutter build web --wasm --release ...
make deploy           # format-check + analyze + test + build + firebase deploy
make deploy-fast      # build + firebase deploy (skips verification, for quick iteration)
make hooks            # enable the pre-push checks (once per clone; see CONTRIBUTING.md)
```

## Testing & Quality Assurance

```bash
flutter analyze     # 0 static analysis issues
flutter test        # ~280 passing tests across 44 files in test/
```

Test suites cover, per feature: widget rendering across light/dark theme (`theme_audit_test.dart`), responsive breakpoints (`responsive_audit_test.dart`), RTL layout (`rtl_smoke_test.dart`), keyboard navigation (`home_screen_keyboard_test.dart`), motion/reduced-motion behavior (`motion_audit_test.dart`), accessibility semantics (`accessibility_audit_test.dart`), scroll/repaint performance (`scroll_performance_test.dart`, `performance_audit_test.dart`), each BLoC (`test/bloc/*_test.dart`), and per-feature widget suites (`*_widgets_test.dart`). See `test/` for the full list.

## Deploying

Web (Firebase Hosting), via `make deploy` or manually:

```bash
flutter build web --wasm --release --tree-shake-icons --no-source-maps
node patch_flutter_js.js
firebase deploy --only hosting
```

Build-flag notes:
- `--wasm` compiles Dart to WebAssembly instead of JavaScript, delivering near-native performance and faster initial load times.
- `--tree-shake-icons` drops unused MaterialIcons glyphs from the icon font (usually cuts ~80–90% of the icon-font bytes).
- `--no-source-maps` keeps the release payload lean; drop it if you need to debug production stack traces.
- `patch_flutter_js.js` configures local CanvasKit and disables the legacy Flutter worker. The portfolio registers its own worker. Flutter loads deferred JavaScript only when needed.
- iOS release build should ship Impeller (default on stable). No extra flag needed.

Configuration lives in `firebase.json` (single hosting target: `alhyari`) and `.firebaserc` (default project `testfirestore-9b0b0` — the project's default Hosting site of the same name exists but is unused/undeletable; deploys don't target it).

CI/CD: `.github/workflows/flutter-ci.yml` runs format-check + analyze + test + build on every pull request and push to `main`. Pull requests get a 7-day preview channel; pushes to `main` deploy live, then run Lighthouse against the live URL. Deploys need the `DEPLOY_ENABLED` repo variable set to `true` and a `FIREBASE_SERVICE_ACCOUNT` secret. If any step before the deploy fails, nothing deploys, so keep `main` green (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## Contact

- Email: alhyariabdallh@gmail.com
- LinkedIn: [in/abdallah-alhyari](https://www.linkedin.com/in/abdallah-alhyari-95b915201/)
- GitHub: [@abdallahalhyari](https://github.com/abdallahalhyari)
