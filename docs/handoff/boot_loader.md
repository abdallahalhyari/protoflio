# Portfolio startup on the web

The HTML cover in `web/index.html` displays the name, role, summary, availability and primary links while Flutter starts. It uses the URL preferences, then saved preferences, then browser language and the default dark theme. Keep the English, Arabic and Czech strings in sync with the Flutter cover. The test in `test/boot_copy_test.dart` compares them with the localization files.

## Handoff

- The HTML cover uses Instrument Serif (`font-display: swap`) for Latin display headings and Readex Pro for body and Arabic text. The progress line and entrance animations respect reduced motion.
- The first Flutter frame can still show the loading screen. It stops the HTML progress animation and schedules a fallback dismissal six seconds later.
- The app calls `window.portfolioReady()` when the first real screen is ready. The HTML cover is removed immediately to avoid showing two copies of the text.
- After eight seconds of loading, the cover offers direct CV and email links. These work independently of Flutter.
- With JavaScript disabled, the semantic HTML portfolio is visible. This content also supplies the print view and the initial screen reader experience.

## Startup downloads

The page requests the deferred Flutter bootstrap script and warms the bundled font/manifest assets via `fetch()` while `ReadexPro.ttf` and `InstrumentSerif-Regular.ttf` load via `@font-face`. The bootstrap script activates the `skwasm-hints` template only for browsers that support the standard Skwasm build. Flutter selects the renderer. Fallback clients avoid speculative downloads of the app and renderer WASM files.

Flutter loads deferred JavaScript on demand. Release builds include only the Material icons the app uses. Use `make build` to build the release and check the engine's fallback font URL.

## Verification

Run `flutter test test/boot_copy_test.dart test/performance_audit_test.dart test/share_previews_test.dart`. Check the rendered build on a narrow viewport, in both themes and with Arabic selected. Confirm that the portrait appears, that both homepage links navigate, and that a direct case study URL such as `/work/nathealth/` opens its matching page.
