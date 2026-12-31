# Abdallah Alhyari — Portfolio

Editorial magazine-style portfolio built in Flutter. Runs on web, iOS, and Android from a single codebase. Highlights senior mobile engineering experience: offline-first architecture, NFC / ISO-7816 APDU, JWT security, and multi-year enterprise Flutter delivery.

Live: [alhyari.web.app](https://alhyari.web.app)

---

## Sections

Desktop displays **6 horizontal/keyboard-navigated chapters** (combining About & Contact together on one sheet); compact mobile viewports expand into **7 continuous vertical sections**:

| Desktop | Mobile | Section | Content |
|---|---|---|---|
| 01 | 01 | Intro | Editorial cover, live availability status, CTAs, credential card |
| 02 | 02 | Work | 4 enterprise case studies + Mizan ERP Flutter Web demo + RaqibJo capstone |
| 03 | 03 | Experience | Career timeline + academic annex + certifications |
| 04 | 04 | Skills | 20 skills across 6 categories with evidence dossier & filter bar |
| 05 | 05 | Engineering | 10 interactive 4-tier architecture topics + live pipeline trace simulator |
| 06 | 06 / 07 | About & Contact | Profile summary, role-fit highlights, & CV preview sheet (`Quick Profile`); verified contact channels & vCard QR |

Supports `Cmd+K` / `Ctrl+K` Command Palette (`Quick jump`), `?` Keyboard Shortcuts modal, and `#<section>` / `#work/<slug>` URL deep linking.

## Tech Stack

- **Flutter 3.6+ / Dart 3** — single codebase targeting web (WASM), iOS, Android, and desktop (`macOS` runner included for local dev/testing).
- **flutter_bloc + equatable** — BLoC state management (`lib/core/bloc/{theme,locale}`, plus per-feature BLoCs under `lib/features/*/presentation/bloc/`).
- **Material 3** theming — `AppTheme.light()` / `AppTheme.dark()` paired with a custom `AppPalette` `ThemeExtension` and `SurfaceTone` context helpers.
- **Design tokens** (`lib/core/theme/tokens.dart`) — `AppSpacing`, `AppRadius`, `AppMotion`, `AppTypography`, `AppColors`, `AppElevation`, `AppBreakpoints` (`lib/core/theme/tokens/`).
- **Firebase Hosting** — deploy target only; the Flutter app itself has no `firebase_core`/Firebase SDK dependency. Consent-gated analytics ships via `web/index.html`'s `gtag` snippet, called from Dart through `dart:js_interop` (`lib/core/services/analytics_service_web.dart`) — no Dart-side Firebase init needed.
- **url_launcher / shared_preferences / qr_flutter** — external channel links, persisted theme + locale preferences, and scannable vCard QR contact sheet.
- **Bundled variable & editorial fonts** (`fonts/InstrumentSerif-Regular.ttf` editorial display serif, `fonts/ReadexPro.ttf` Latin/Arabic/Czech variable UI font, and `fonts/ShareTechMono-Regular.ttf` monospace badges) — no `google_fonts` dependency.
- **flutter_localizations + intl** — `en`, `cs`, `ar` (RTL) locales (see `lib/l10n/`).

## Architecture

Feature-first Clean Architecture: each feature separates `presentation/`, `domain/`, and `data/` layers where applicable, while cross-cutting app startup, state, services, and tokens live in `app/`, `core/`, and `shared/`.

```
lib/
├── main.dart                       # PortfolioApp bootstrap, smooth scroll & focus ring
├── app/
│   ├── boot_screens.dart           # Branded startup handoff overlay matching HTML cover
│   └── bootstrap.dart              # AppBootstrapper (prefs, URL params, local repos)
├── core/
│   ├── bloc/                       # Global state (theme, locale)
│   ├── config/                     # Canonical public URLs and coordinates (ProfileLinks)
│   ├── di/                         # Service / repository locator wiring
│   ├── services/                   # Analytics, boot handoff, CV, sound, URL hash sync
│   └── theme/                      # AppTheme, AppPalette, SurfaceTone & tokens/
├── shared/
│   ├── utils/                      # Bidi helpers, CareerFacts, bundled JSON, mailto/URL
│   └── widgets/                    # Shared UI (PrimaryButton, SpecularSpotlight, EditorialChip, AppToast...)
├── l10n/                           # ARB files + generated AppLocalizations (en, ar, cs)
└── features/
    ├── intro/                      # Editorial cover, hero statement, credential card (presentation/)
    ├── projects/                   # Work gallery, interactive diagrams, Mizan ERP & RaqibJo showcase
    ├── case_study/                 # Full-page `#work/<slug>` deep-dive case studies (CaseStudyRouter)
    ├── experience/                 # Career timeline, education & certifications
    ├── skills/                     # Category filters, Bento skill grid & evidence dossier
    ├── engineering/                # 10 architecture flowcharts + request/recovery simulator
    ├── about/                      # About / profile summary, CV preview & credential sheet
    ├── contact/                    # Verified contact channels & quick-copy actions
    └── shell/                      # HomeScreen, HomeController, TopNav, Command Palette & keyboard nav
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
flutter test        # 86 *_test.dart suites in test/
```

Test suites cover: widget rendering across light/dark theme (`theme_audit_test.dart`), design-token linting (`token_lint_test.dart`), WCAG contrast ratios (`color_contrast_audit_test.dart`), responsive breakpoints (`responsive_audit_test.dart`), zero-width/text-scale layouts (`zero_width_layout_test.dart`, `text_scale_layout_test.dart`), i18n & RTL layout (`i18n_rtl_audit_test.dart`, `rtl_smoke_test.dart`), keyboard navigation & Command Palette (`desktop_keyboard_nav_test.dart`, `home_screen_keyboard_test.dart`, `command_palette_dialog_test.dart`), motion/reduced-motion (`motion_audit_test.dart`, `reduced_motion_test.dart`), accessibility semantics (`accessibility_audit_test.dart`, `semantics_audit_test.dart`), SEO/boot copy (`seo_audit_test.dart`, `boot_copy_test.dart`), scroll/repaint budgets (`scroll_performance_test.dart`, `performance_audit_test.dart`), each BLoC (`test/bloc/*_test.dart`), and per-feature widget suites. See `test/` for the full list.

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
