part of 'architecture_data.dart';

const List<ArchitectureTopic> _systemsArchitectureTopics = [
  ArchitectureTopic(
    id: 'ble_telemetry',
    title: 'BLE Smart-Ring Telemetry & ECG Pipeline',
    category: 'Wearable streaming',
    summary:
        'NatRing streams continuous biometric packets over BLE GATT notifications through typed metric processors into a unified TelemetryBloc pipeline backed by single-writer 2-second SQLCipher batches.',
    whyChosen:
        'Live 30-second ECG waveforms alongside continuous HR, SpO2, HRV, sleep staging, temperature, and 12-mode workout sensors arrived faster than unbatched SQLite writes could safely persist, while split feature streams risked conflicting rows. Unifying streams in TelemetryBloc (ADR-0004) and adding a single-writer ingestion buffer (ADR-0001) stopped write contention and dropped frames.',
    cost:
        'A 2-second persistence buffer requiring explicit flush handling on app background/exit, guarded by a compile-time rollout flag.',
    usedAt: 'NatHealth (NatRing)',
    diagramSteps: [
      DiagramStep(
        layer: 'BLE peripheral',
        title: 'Discovery, pairing & connection gate',
        details:
            'DeviceDiscoveryBloc and ConnectionBloc orchestrate BLE scanning, smart-ring pairing, battery/signal telemetry, and automatic reconnect gating.',
        icon: Icons.bluetooth_connected_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Stream pipeline',
        title: 'TelemetryMapper & metric processors',
        details:
            'Validates checksums on incoming BleEventDto bursts and normalizes them into one typed TelemetryData stream inside TelemetryBloc (ADR-0004).',
        icon: Icons.sensors_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Single-writer buffer',
        title: 'VitalsIngestionService (ADR-0001)',
        details:
            'Collects samples across a 2-second window and flushes one atomic AES-256 SQLCipher batch off the critical UI path, eliminating dual-write locks.',
        icon: Icons.storage_rounded,
        color: AppColors.sapphireLight,
      ),
      DiagramStep(
        layer: 'Live UI & export',
        title: 'ECG waveform, rings & FHIR/PDF export',
        details:
            'Draws live 30s EcgRingPainter waveforms with Sinus Rhythm / AFib / Unclassified detection, TripleHealthRing readiness, stepped sleep hypnograms, and medical PDF/CSV/FHIR export honoring Reduce Motion.',
        icon: Icons.monitor_heart_rounded,
        color: AppColors.sapphire,
      ),
    ],
    technicalHighlights: [
      'Single-writer 2s batched SQLCipher ingestion eliminates concurrent write contention and main-isolate frame drops (ADR-0001).',
      'Unified TelemetryBloc phased rollout shipped safely behind a compile-time rollback flag (ADR-0004).',
      'Custom ECG & sleep painters inspect MediaQuery.disableAnimations before animating waveforms or readiness blooms.',
    ],
  ),
  ArchitectureTopic(
    id: 'security_jwt',
    title: 'Hardware-Backed Keystore & Auth Lifecycle',
    category: 'Application security',
    summary:
        'Layered authentication and transport security spanning device-bound two-tier JWTs in NatHealth, clinical permission scopes at ESKADENIA Software, and verified family access control in RaqibJo.',
    whyChosen:
        'Medical claims, biometric telemetry, hospital charts, and child geolocation all require strong caller proof: a stolen session token must fail off-device, expired tokens must rotate silently without interrupting ward rounds, and minors cannot modify guardian geofences.',
    cost:
        'Guided re-authentication flows whenever device binding resets and strict role enforcement across both client guards and backend rules.',
    usedAt: 'NatHealth, ESKADENIA Software & RaqibJo',
    diagramSteps: [
      DiagramStep(
        layer: 'Authentication & roles',
        title: 'Biometric gate & verified family/clinic roles',
        details:
            'NatHealth guards hardware keys behind biometrics; ESKADENIA isolates doctor, lab, pharmacy, and registrar permissions; RaqibJo splits email-verified Firebase Auth accounts into parent and child roles linked by parentid.',
        icon: Icons.fingerprint_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Hardware storage',
        title: 'Android Keystore / iOS Secure Enclave',
        details:
            'Asymmetric keys live inside Keystore / Secure Enclave and sign payloads on-device without ever exposing raw key material to Dart.',
        icon: Icons.lock_outline_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Token protocol',
        title: 'Two-tier device-bound JWT exchange',
        details:
            'Short-lived access tokens pair with GUID-device-bound refresh tokens issued in a two-step handshake, paired with PII-safe SHA-256 AppLogger redaction.',
        icon: Icons.vpn_key_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Rotation & encryption',
        title: 'Silent refresh, revocation & AES-256 stores',
        details:
            'Network interceptors rotate expired tokens atomically under WorkManager / REST guards; revocation wipes local SQLCipher and secure stores cleanly.',
        icon: Icons.sync_lock_rounded,
        color: AppColors.sapphireLight,
      ),
    ],
    technicalHighlights: [
      'A refresh token copied onto another device fails verification against hardware-bound GUID identity (NatHealth).',
      'AES-256 SQLCipher encryption protects sensitive clinical and wearable stores on device alongside SHA-256 hashed logger telemetry.',
      'Firestore user policies and Firebase Auth verification restrict perimeter edits strictly to linked parent accounts in RaqibJo.',
    ],
  ),
  ArchitectureTopic(
    id: 'state_management_bloc',
    title: 'Reactive State & MVVM Pipelines',
    category: 'State architecture',
    summary:
        'Disciplined unidirectional state ownership matching problem complexity: event-driven BLoCs & Cubits in NatHealth alongside decoupled MVVM Streams & ValueNotifiers in ESKADENIA Software.',
    whyChosen:
        'High-frequency BLE sensors, NFC state machines, and background sync require explicit event concurrency and replayable BLoC transitions (NatHealth), whereas enterprise HIS/LMS table screens benefit from light MVVM ViewModels wired directly to cached repositories (ESKADENIA).',
    cost:
        'Strict lint/review discipline so Cubits stay small UI toggles and MVVM ViewModels never leak network calls into widgets.',
    usedAt: 'NatHealth & ESKADENIA Software',
    diagramSteps: [
      DiagramStep(
        layer: 'UI bindings',
        title: 'BlocSelector & reactive ViewModel listeners',
        details:
            'BlocSelector isolates BLE heart-rate ticks to only the affected ring metric tile; ESKADENIA views subscribe to typed ViewModel streams and ValueNotifiers.',
        icon: Icons.view_quilt_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Ownership rules',
        title: 'Explicit BLoC, Cubit & MVVM policy',
        details:
            'Event-driven BLoCs govern hardware discovery, TelemetryBloc streams, ECG captures, and auth; Cubits hold lightweight sheet toggles; MVVM pairs cleanly with modular HIS packages.',
        icon: Icons.alt_route_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Transitions',
        title: 'Concurrency control & repository calls',
        details:
            'Handlers invoke pure domain use cases and explicitly configure restartable, sequential, or droppable concurrency for overlapping taps and tag scans.',
        icon: Icons.memory_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Value equality',
        title: 'Equatable state & typed API payloads',
        details:
            'Immutable Equatable states and generated JSON API models filter duplicate emissions and catch malformed payloads before build runs.',
        icon: Icons.stream_rounded,
        color: AppColors.sapphireLight,
      ),
    ],
    technicalHighlights: [
      'Explicit BLoC-vs-Cubit guidelines verified with bloc_test across auth, ECG, BLE, and claims state machines (NatHealth).',
      'Scoped BlocSelector rebuilds sustain smooth live ECG rendering while heart, SpO2, and sleep metrics update in parallel.',
      'MVVM ViewModels with generated DTO validation kept dense ESKADENIA hospital schedules crash-free across unreliable ward Wi-Fi.',
    ],
  ),
  ArchitectureTopic(
    id: 'design_system_guardrails',
    title: 'Design-System Governance & Guardrails',
    category: 'UI architecture',
    summary:
        '3-tier semantic design tokens, canonical screen wrappers, and automated CI guardrails built for NatRing and this portfolio, paired with multi-tenant white-label theme kits engineered at Solutions Now IT.',
    whyChosen:
        'Across dozens of biometric screens at NatRing and multiple merchant brands at Solutions Now IT, ad-hoc colors, raw Scaffolds, and inconsistent loading/error handling cause rapid UI drift. Encoding rules into ThemeExtension tokens, canonical templates, and failing CI tests keeps polish intact automatically.',
    cost:
        'Migrating legacy screens onto shared wrappers and maintaining intentional allow-lists for specialized flows like full-bleed camera views.',
    usedAt: 'NatHealth (NatRing), Solutions Now IT & Portfolio',
    diagramSteps: [
      DiagramStep(
        layer: 'Design tokens',
        title: 'Semantic & white-label token layers',
        details:
            'NatRing seals primitive swatches behind ThemeExtension semantic tokens; Solutions Now configures merchant palettes, typography, and radii dynamically per tenant without app rebuilds.',
        icon: Icons.design_services_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Screen shells',
        title: 'Canonical AppScreen & shared kit',
        details:
            'Feature routes compose AppScreen, AppImmersiveScreen, and AppFlowScreen with AppStateSliver handling loading skeletons, empty states, retries, and content uniformly.',
        icon: Icons.dashboard_customize_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Motion & a11y',
        title: 'WCAG AA, RTL symmetry & reduce-motion',
        details:
            'Enforces >=4.5:1 text contrast, directional mirror safety across Arabic RTL and Czech diacritics, 2.0x text scaling without clipping, and DisableAnimations guards.',
        icon: Icons.accessibility_new_rounded,
        color: AppColors.sapphireLight,
      ),
      DiagramStep(
        layer: 'CI enforcement',
        title: 'Zero-drift CI lint tests',
        details:
            'Automated suites (screen_guardrails_test, token_lint_test) reject commits containing raw hex colors, hard-coded durations, non-rounded icons, or unapproved Scaffolds.',
        icon: Icons.verified_rounded,
        color: AppColors.sapphire,
      ),
    ],
    technicalHighlights: [
      'Zero raw Scaffolds across NatRing feature routes (ADR-0003) and strict token compliance verified on every commit.',
      'Shared Flutter component library at Solutions Now IT let two distinct consumer apps share fixes and multi-tenant branding.',
      'Portfolio test suite verifies RTL Arabic, Czech diacritics, 2.0x text scale, and screen-reader semantics on every release.',
    ],
  ),
];
