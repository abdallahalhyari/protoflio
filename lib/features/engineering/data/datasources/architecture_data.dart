import 'package:flutter/material.dart';

import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';

/// Ordered as an architectural progression across every company and flagship
/// project in the portfolio:
/// 01 Clean foundation -> 02 Local cache & checkout recovery ->
/// 03 ISO-7816 NFC hardware -> 04 BLE smart-ring & ECG streaming ->
/// 05 Keystore JWT & role auth -> 06 Reactive BLoC & MVVM pipelines ->
/// 07 Design systems & CI guardrails -> 08 Camera isolates & adaptive streaming ->
/// 09 Foreground GPS, geofencing & WebRTC -> 10 Profiling, telemetry & testing.
final List<ArchitectureTopic> kArchitectureTopics = [
  const ArchitectureTopic(
    id: 'clean_arch',
    title: 'Clean Mobile Architecture',
    category: 'System design',
    summary:
        'Four dependency-inward layers across NatHealth and modular per-feature Dart packages extracted incrementally at ESKADENIA Software. Presentation and business rules remain pure, decoupled from NFC readers, BLE streams, and SQL drivers.',
    whyChosen:
        'At NatHealth, ISO-7816 smart-card channels, BLE wearables, Keystore signing, and WorkManager sync cannot run directly inside widget tests, so repository seams sit behind an ordered modular DI graph with deferred post-frame initialization. At ESKADENIA Software, breaking monolithic HIS/LMS apps into isolated feature packages behind a service locator let clinical and academic squads ship continuously without cross-screen regressions.',
    cost:
        'Explicit DI registration order, mapping boilerplate between transport DTOs and domain entities, and package-boundary maintenance.',
    usedAt: 'NatHealth & ESKADENIA Software',
    diagramSteps: [
      DiagramStep(
        layer: 'Presentation layer',
        title: 'Canonical AppScreen, BLoC & ViewModels',
        details:
            'At NatHealth, feature screens standardize on AppScreen templates (ADR-0003) with GoRouter StatefulShellRoute guards; at ESKADENIA, views bind reactively to decoupled MVVM ViewModels without direct model imports.',
        icon: Icons.layers_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Domain layer (core)',
        title: 'Use cases & business entities',
        details:
            'Clinical claims, wearable readiness rules, and hospital/university entities live in pure Dart behind narrow repository interfaces.',
        icon: Icons.account_tree_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Data & DI layer',
        title: 'Ordered DI graph & feature packages',
        details:
            'NatHealth orders startup initialization (Core -> Auth -> Connection -> Telemetry -> Vitals) after first frame; ESKADENIA isolates pharmacy, radiology, lab, and campus modules into standalone packages behind a service locator.',
        icon: Icons.storage_rounded,
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'Data sources / hardware',
        title: 'SQLCipher, BLE, NFC & REST bridges',
        details:
            'Native Kotlin/Swift ISO-7816 NFC channels, BLE smart-ring SDK seams, AES-256 SQLCipher / SQLite stores, and validated REST API clients.',
        icon: Icons.settings_ethernet_rounded,
        color: AppColors.gold,
      ),
    ],
    technicalHighlights: [
      'Screens never touch NFC hardware, BLE peripherals, or raw database rows directly: every driver sits behind a mockable repository contract.',
      'Modular per-feature package extraction at ESKADENIA Software eliminated circular dependencies across Hospital Information System and LMS modules.',
      'Startup-validated ordered DI graph defers heavy service initialization cleanly until after first frame renders (NatHealth).',
    ],
  ),
  const ArchitectureTopic(
    id: 'offline_first',
    title: 'Offline-First Synchronization',
    category: 'Data persistence',
    summary:
        'Local-first encrypted persistence and idempotent recovery across clinical wards, retail POS counters, and mobile checkout funnels so dropped cellular connections never drop records or duplicate payments.',
    whyChosen:
        'Doctors reviewing rounds on hospital Wi-Fi (ESKADENIA Software), store cashiers scanning loyalty vouchers under weak store reception (Solutions Now IT), and shoppers completing checkout (Future Advanced Internet Solutions / FuAIS) all hit mid-request drops. Writing to encrypted SQLite first and dispatching idempotent retries guarantees instant feedback without double charges.',
    cost:
        'Schema migrations, explicit checkout/sync state machines, and server-side idempotency key validation.',
    usedAt:
        'ESKADENIA Software, Solutions Now IT & Future Advanced Internet Solutions (FuAIS)',
    diagramSteps: [
      DiagramStep(
        layer: 'Step 1: optimistic staging',
        title: 'UUID key & optimistic UI dispatch',
        details:
            'FuAIS checkout generates a client UUID idempotency key per payment attempt; ESKADENIA clinical lists and Solutions Now vouchers serve memory cache while staging updates.',
        icon: Icons.touch_app_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Step 2: local atomic commit',
        title: 'Two-level cache & SQLite store',
        details:
            'ESKADENIA pairs a memory cache with indexed SQLite lookup tables; Solutions Now encrypts earned loyalty balances locally; FuAIS stages active carts and order state locally before hitting payment gateways.',
        icon: Icons.save_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Step 3: job scheduler',
        title: 'Android WorkManager pipeline',
        details:
            'Background jobs wait for network availability and retry pending mutations with exponential backoff cleanly across app closures and process restarts.',
        icon: Icons.schedule_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Step 4: idempotent reconciliation',
        title: 'Server ACK & order recovery',
        details:
            'Replaying the same UUID idempotency key lets the backend confirm the existing paid order without double-charging while marking local records synchronized.',
        icon: Icons.cloud_done_rounded,
        color: AppColors.tealLight,
      ),
    ],
    technicalHighlights: [
      'Client-generated UUID idempotency keys at FuAIS ensure network timeouts during payment confirmation never trigger a duplicate charge.',
      'Two-level in-memory + SQLite lookup cache at ESKADENIA eliminates redundant doctor, medicine, and grade queries on slow hospital links.',
      'Encrypted local voucher cache + <300 ms barcode checksum validation keep retail loyalty redemption working through spotty store reception (Solutions Now IT).',
    ],
  ),
  const ArchitectureTopic(
    id: 'nfc_apdu',
    title: 'ISO-7816 Smart-Card & NFC Pipeline',
    category: 'Hardware integration',
    summary:
        'E-Health Gate verifies member insurance cards in under a second by running thread-safe ISO-7816 APDU command chains in native Kotlin & Swift behind one typed Flutter contract.',
    whyChosen:
        'NatHealth replaced error-prone paper claim entry across Jordan, Palestine, and Iraq with instant smart-card validation spanning nine clinical workflows: diagnosis, prescriptions, lab, radiology, office procedures, physiotherapy, medical supplies, pharmacy dispensing, and claims inquiry. Isolating hardware specifics inside NFCCardReader kept domain claims workflows hardware-agnostic.',
    cost:
        'Extensive matrix testing across Android & iOS OEM NFC chipsets and defensive state recovery for mid-tap card pull-aways.',
    usedAt: 'NatHealth (E-Health Gate & Compliance)',
    diagramSteps: [
      DiagramStep(
        layer: 'Discovery',
        title: 'Foreground reader lock & IsoDep discovery',
        details:
            'While provider screens are open, active NFC dispatch claims card taps immediately and negotiates an IsoDep / ISO-7816 link.',
        icon: Icons.nfc_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Native channel',
        title: 'NFCCardReader Kotlin & Swift bridge',
        details:
            'Platform channels forward read requests into native Kotlin (Android) and Swift (iOS) card drivers implementing one shared NFCCardReader interface for multiple smart-card technologies.',
        icon: Icons.cable_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Command chain',
        title: 'ISO-7816 APDU handshake',
        details:
            'Executes deterministic SELECT AID, VERIFY PIN, and READ BINARY APDU sequences with timeout handling and pull-away recovery.',
        icon: Icons.security_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Clinical dispatch',
        title: 'Hardware-signed claim verification',
        details:
            'Parsed insurance records feed diagnosis, pharmacy, lab, radiology, and claims inquiry screens signed with a device-bound Keystore JWT.',
        icon: Icons.verified_user_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'One NFCCardReader interface abstracts multiple smart-card types across nine clinical and compliance workflows without altering Flutter screens.',
      'Sub-second APDU completion reliably handles mid-tap pull-aways across budget and flagship Android OEMs.',
      'Card verification runs against mock NFCCardReader channels in automated widget tests without needing physical readers in CI.',
    ],
  ),
  const ArchitectureTopic(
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
        color: AppColors.teal,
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
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'Live UI & export',
        title: 'ECG waveform, rings & FHIR/PDF export',
        details:
            'Draws live 30s EcgRingPainter waveforms with Sinus Rhythm / AFib / Unclassified detection, TripleHealthRing readiness, stepped sleep hypnograms, and medical PDF/CSV/FHIR export honoring Reduce Motion.',
        icon: Icons.monitor_heart_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'Single-writer 2s batched SQLCipher ingestion eliminates concurrent write contention and main-isolate frame drops (ADR-0001).',
      'Unified TelemetryBloc phased rollout shipped safely behind a compile-time rollback flag (ADR-0004).',
      'Custom ECG & sleep painters inspect MediaQuery.disableAnimations before animating waveforms or readiness blooms.',
    ],
  ),
  const ArchitectureTopic(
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
        color: AppColors.teal,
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
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Rotation & encryption',
        title: 'Silent refresh, revocation & AES-256 stores',
        details:
            'Network interceptors rotate expired tokens atomically under WorkManager / REST guards; revocation wipes local SQLCipher and secure stores cleanly.',
        icon: Icons.sync_lock_rounded,
        color: AppColors.tealLight,
      ),
    ],
    technicalHighlights: [
      'A refresh token copied onto another device fails verification against hardware-bound GUID identity (NatHealth).',
      'AES-256 SQLCipher encryption protects sensitive clinical and wearable stores on device alongside SHA-256 hashed logger telemetry.',
      'Firestore user policies and Firebase Auth verification restrict perimeter edits strictly to linked parent accounts in RaqibJo.',
    ],
  ),
  const ArchitectureTopic(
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
        color: AppColors.teal,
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
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Value equality',
        title: 'Equatable state & typed API payloads',
        details:
            'Immutable Equatable states and generated JSON API models filter duplicate emissions and catch malformed payloads before build runs.',
        icon: Icons.stream_rounded,
        color: AppColors.tealLight,
      ),
    ],
    technicalHighlights: [
      'Explicit BLoC-vs-Cubit guidelines verified with bloc_test across auth, ECG, BLE, and claims state machines (NatHealth).',
      'Scoped BlocSelector rebuilds sustain smooth live ECG rendering while heart, SpO2, and sleep metrics update in parallel.',
      'MVVM ViewModels with generated DTO validation kept dense ESKADENIA hospital schedules crash-free across unreliable ward Wi-Fi.',
    ],
  ),
  const ArchitectureTopic(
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
        color: AppColors.teal,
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
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'CI enforcement',
        title: 'Zero-drift CI lint tests',
        details:
            'Automated suites (screen_guardrails_test, token_lint_test) reject commits containing raw hex colors, hard-coded durations, non-rounded icons, or unapproved Scaffolds.',
        icon: Icons.verified_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'Zero raw Scaffolds across NatRing feature routes (ADR-0003) and strict token compliance verified on every commit.',
      'Shared Flutter component library at Solutions Now IT let two distinct consumer apps share fixes and multi-tenant branding.',
      'Portfolio test suite verifies RTL Arabic, Czech diacritics, 2.0x text scale, and screen-reader semantics on every release.',
    ],
  ),
  const ArchitectureTopic(
    id: 'media_isolates',
    title: 'Isolate Media, Camera & Streaming Pipelines',
    category: 'Media & concurrency',
    summary:
        'Off-main-thread Dart isolate image encoding, direct presigned AWS S3 multipart uploads, and adaptive Android foreground workout media streaming built for high-frequency consumer apps.',
    whyChosen:
        'Ephemeral social story creation stalls camera previews if EXIF rotation and JPEG encoding run on the UI isolate, and cellular drops fail large uploads (Solutions Now IT). Meanwhile, fitness streaming workouts pause when phones lock or throughput dips unless native playback services own audio focus and buffer sizing (FuAIS).',
    cost:
        'Explicit Isolate message marshalling overhead and defensive Android OEM camera/AudioFocus lifecycle management.',
    usedAt: 'Solutions Now IT & Future Advanced Internet Solutions (FuAIS)',
    diagramSteps: [
      DiagramStep(
        layer: 'Hardware capture',
        title: 'Camera controller & barcode validation',
        details:
            'Native preview channel exposes tap-to-focus, exposure lock, and flash toggles for stories, plus <300 ms camera barcode/QR checksum validation for retail vouchers.',
        icon: Icons.photo_camera_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Background compute',
        title: 'Dart Isolate resizing & EXIF pass',
        details:
            'Heavy bitmap decoding, EXIF orientation normalization, resizing, watermarking, and JPEG compression execute inside background isolates at 60 FPS UI parity.',
        icon: Icons.crop_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Resumable upload',
        title: 'Presigned S3 multipart chunks',
        details:
            'Encoded story payloads stream in parts directly to AWS S3 using presigned URLs, resuming only missing chunks if cellular connectivity drops.',
        icon: Icons.cloud_upload_rounded,
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'Foreground playback',
        title: 'AudioFocus & adaptive workout buffers',
        details:
            'At FuAIS, native Android foreground services, playback notifications, AudioFocus handling, and throughput-adaptive buffers keep guided workout streams continuous with the screen locked.',
        icon: Icons.play_circle_filled_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'Moving EXIF orientation and JPEG encoding to background Dart isolates eliminated viewfinder freezes on mid-range Android phones (Solutions Now IT).',
      'Presigned AWS S3 chunked uploads recover seamlessly after signal loss instead of restarting multi-megabyte uploads.',
      'Throughput-driven adaptive buffering and Android AudioFocus kept guided fitness workouts uninterrupted under variable cellular links (FuAIS).',
    ],
  ),
  const ArchitectureTopic(
    id: 'realtime_geo_safety',
    title: 'Foreground GPS, Geofencing & WebRTC',
    category: 'Real-time mobile',
    summary:
        'End-to-end native Android (Java) family safety architecture powering RaqibJo: persistent foreground GPS updates, live Google Maps safety-radius geofencing, instant SOS FCM fan-out, and PeerJS WebRTC calls.',
    whyChosen:
        'A family safety guardian system fails completely if background location halts when the screen turns off or if an emergency SOS alert requires juggling external apps to call back. Pairing a sticky Android Foreground Service with Realtime Database, high-priority FCM pushes, and an embedded WebRTC bridge kept tracking, alerting, and communication in one loop.',
    cost:
        'Careful battery-vs-accuracy tuning on FusedLocationProvider intervals and maintaining persistent Android foreground notification UX.',
    usedAt: 'RaqibJo (Al-Hussein Bin Talal University)',
    diagramSteps: [
      DiagramStep(
        layer: 'Foreground location',
        title: 'LocationServices & FusedLocationProvider',
        details:
            'Runs on a dedicated Android NotificationChannel so high-accuracy GPS coordinates stream reliably to Firebase Realtime Database under the linked family parentid even when locked.',
        icon: Icons.my_location_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Geofence perimeter',
        title: 'MapsActivity & great-circle radius check',
        details:
            'Displays hybrid satellite imagery, live member markers, and a parent-configured translucent safety Circle, computing surface meter distance against the perimeter.',
        icon: Icons.radar_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Emergency fan-out',
        title: 'Help_Press SOS & high-priority FCM',
        details:
            'Perimeter exits or one-tap Help_Press resolve linked guardian FCM device tokens (excluding the sender) to wake parent lock screens immediately.',
        icon: Icons.notifications_active_rounded,
        color: AppColors.signal,
      ),
      DiagramStep(
        layer: 'Chat & WebRTC',
        title: 'ChatRoom & PeerJS audio/video bridge',
        details:
            'Real-time Firebase group chat + FileProvider Firebase Storage photo sharing sit beside a WebView JavascriptInterface running PeerJS WebRTC calls with native mic/camera hardware mutes.',
        icon: Icons.video_call_rounded,
        color: AppColors.tealLight,
      ),
    ],
    technicalHighlights: [
      'Foreground LocationServices keeps FusedLocationProvider coordinates streaming reliably even when child devices lock screens.',
      'Dynamic role-gated perimeter circle overlay on Google Maps triggers immediate cross-device FCM notifications on boundary exits.',
      'Embedded PeerJS WebRTC WebView bridge integrates native Android camera and microphone toggles without leaving the safety app.',
    ],
  ),
  const ArchitectureTopic(
    id: 'profiling_testing',
    title: 'Performance Profiling, Telemetry & Testing',
    category: 'Quality & observability',
    summary:
        'Full-lifecycle performance engineering and automated verification practiced across all five teams: DevTools heap & frame profiling, HTTP latency interceptors, server-log crash correlation, and fake-hardware test suites.',
    whyChosen:
        'Hospital ward tablets run low on RAM under nested clinical tables (ESKADENIA), production APIs fail subtly at scale (FuAIS), and hardware channels like ISO-7816 NFC or BLE GATT streams (NatHealth) must still be verified on every commit without plugging physical rings into CI runners.',
    cost:
        'Discipline maintaining fake hardware channel harnesses, golden/layout test matrices, and structured telemetry instrumentation per feature.',
    usedAt:
        'NatHealth, ESKADENIA Software, Solutions Now IT, Future Advanced Internet Solutions (FuAIS) & RaqibJo',
    diagramSteps: [
      DiagramStep(
        layer: 'UI & memory profiling',
        title: 'DevTools frame budgets, slivers & cache caps',
        details:
            'Replaced nested clinical lists with CustomScrollView + SliverList + RepaintBoundary at ESKADENIA to hold 60 FPS on ward tablets, and capped social story image caches at Solutions Now IT.',
        icon: Icons.speed_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Network diagnostics',
        title: 'Interceptors & streaming telemetry',
        details:
            'At FuAIS, HTTP interceptors recorded response times, payload sizes, status codes, and player bitrate/buffer underruns, while lazy catalogue JSON decoding cut search memory.',
        icon: Icons.analytics_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Automated test seam',
        title: 'Fake hardware channels & bloc_test',
        details:
            'NatHealth mocks NFCCardReader and BLE packet feeds to verify APDU parsing and TelemetryBloc transitions in deterministic fast tests alongside ADR CI guardrails.',
        icon: Icons.bug_report_rounded,
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'Field & log triage',
        title: 'PII-safe logs & cross-device validation',
        details:
            'Correlated production crash breadcrumbs with backend logs at FuAIS & ESKADENIA, enforced SHA-256 hashed AppLogger output at NatHealth, and field-tested RaqibJo geofences across Android handsets.',
        icon: Icons.verified_user_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'Flutter DevTools + Android Profiler passes resolved tablet memory leaks and kept complex hospital EHR rosters at 60 FPS (ESKADENIA Software).',
      'Correlating client breadcrumbs, HTTP latency metrics, and backend logs caught silent checkout & playback failures at FuAIS before escalation.',
      'Fake-channel hardware harnesses, bloc_test suites, and PII-safe AppLogger audits verify NatHealth, Solutions Now IT, RaqibJo, and this 600+ test portfolio.',
    ],
  ),
];
