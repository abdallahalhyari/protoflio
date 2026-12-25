import 'package:flutter/material.dart';

import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';

/// Ordered as an architectural progression:
/// 01 System foundation -> 02 Offline persistence -> 03 Contactless hardware ->
/// 04 Wearable telemetry -> 05 Security -> 06 State -> 07 UI & CI governance.
final List<ArchitectureTopic> kArchitectureTopics = [
  const ArchitectureTopic(
    id: 'clean_arch',
    title: 'Clean Mobile Architecture',
    category: 'System design',
    summary:
        'Four layers and one rule: code depends inward only. The screens know the business rules; the business rules know nothing about Flutter, NFC or the network.',
    whyChosen:
        'At NatHealth the NFC card reader, BLE smart ring, Keystore, and sync queue are hardware and OS code that a Flutter test cannot run. Behind repository interfaces and an ordered modular DI graph with startup validation, business rules test in plain Dart and widget tests run against fake hardware.',
    cost:
        'More files, DI registration ordering, and mapping code for every feature.',
    usedAt: 'NatHealth',
    diagramSteps: [
      DiagramStep(
        layer: 'Presentation layer',
        title: 'Canonical AppScreen & BLoC',
        details:
            'Feature screens unified on CI-enforced screen templates (ADR-0003) with BLoCs/Cubits and GoRouter guards. No hardware or network calls here.',
        icon: Icons.layers_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Domain layer (core)',
        title: 'Use cases & business entities',
        details:
            'Entities, business rules and the repository interfaces, in plain Dart with no Flutter imports.',
        icon: Icons.account_tree_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Data layer',
        title: 'Repositories, mappers & DI graph',
        details:
            'Ordered modular DI graph (Core -> Auth -> Connection -> Telemetry -> Vitals) choosing between encrypted local cache and remote APIs with typed failures.',
        icon: Icons.storage_rounded,
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'Data sources / hardware',
        title: 'SQLCipher, BLE & NFC channels',
        details:
            'Native Kotlin/Swift ISO-7816 NFC channels, BLE smart-ring SDK seam, encrypted SQLite on-device, and REST APIs over HTTPS.',
        icon: Icons.settings_ethernet_rounded,
        color: AppColors.gold,
      ),
    ],
    technicalHighlights: [
      'Screens never talk to NFC or BLE hardware directly: every driver sits behind a repository seam.',
      'CI guardrail tests enforce canonical AppScreen templates and block raw scaffolds or deprecated tokens (ADR-0003).',
      'Ordered modular DI graph runs startup validation and defers heavy initialization until after first frame.',
    ],
  ),
  const ArchitectureTopic(
    id: 'offline_first',
    title: 'Offline-First Synchronization',
    category: 'Data persistence',
    summary:
        'Records and rewards are cached locally in encrypted SQLite first and reconciled when the network allows. The screen never waits on slow mobile coverage, and nothing is lost if the app is closed.',
    whyChosen:
        'Enterprise rosters and retail loyalty clients regularly run on constrained cellular networks where dropped requests stall checkout or redemption. Caching locally and reconciling in the background keeps every interaction instant.',
    cost:
        'Conflicts and duplicates to resolve when cached mutations reconcile.',
    usedAt: 'ESKADENIA Software & Solutions Now IT',
    diagramSteps: [
      DiagramStep(
        layer: 'Step 1: user action',
        title: 'Optimistic UI dispatch',
        details:
            'The screen confirms at once and marks the mutation as waiting to reconcile.',
        icon: Icons.touch_app_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Step 2: local atomic commit',
        title: 'SQLite / encrypted database',
        details:
            'The record is written to an encrypted local SQLite store in one atomic transaction before dispatch.',
        icon: Icons.save_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Step 3: job scheduler',
        title: 'Android WorkManager pipeline',
        details:
            'A WorkManager job waits for connectivity and retries with exponential backoff, even after the app is closed.',
        icon: Icons.schedule_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Step 4: remote reconciliation',
        title: 'Server ACK & conflict resolution',
        details:
            "Each mutation carries an idempotency key, so a retry can't apply it twice. The server's reply marks it synced.",
        icon: Icons.cloud_done_rounded,
        color: AppColors.tealLight,
      ),
    ],
    technicalHighlights: [
      'Retries on a flaky connection never create a duplicate transaction.',
      'Queued updates still go out after the app is closed or the phone restarts.',
      'Failures follow one retry policy with exponential backoff, instead of each screen deciding.',
    ],
  ),
  const ArchitectureTopic(
    id: 'nfc_apdu',
    title: 'ISO-7816 Smart-Card & NFC Pipeline',
    category: 'Hardware integration',
    summary:
        'The app reads health smart cards over NFC by sending ISO 7816 APDU commands from native Kotlin, then passes the result to Flutter.',
    whyChosen:
        "NatHealth replaced paper claims with contactless card checks. Flutter can't talk to the card at this level, so the card work runs in Kotlin and Flutter only sees typed results.",
    cost:
        'Phone-by-phone testing: the same commands had to work on many different NFC controllers.',
    usedAt: 'NatHealth',
    diagramSteps: [
      DiagramStep(
        layer: 'Discovery',
        title: 'NFC adapter & tag dispatch',
        details:
            'While the screen is open, the app claims any card that is tapped and opens an IsoDep connection.',
        icon: Icons.nfc_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Native channel',
        title: 'Kotlin MethodChannel bridge',
        details:
            'A platform channel carries the request from Flutter to Kotlin and the response back, with typed errors.',
        icon: Icons.cable_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Command chain',
        title: 'ISO-7816 APDU handshake',
        details:
            'SELECT the card application, VERIFY the PIN, then READ BINARY to get the data.',
        icon: Icons.security_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Verification',
        title: 'Parse and sign the read',
        details:
            'The card data is parsed into a claim, and the read is signed with a hardware-backed key before it is sent.',
        icon: Icons.verified_user_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'An NFCCardReader interface supports several card technologies without changing the app logic.',
      'Pulling the card away mid-read is retried and reconciled instead of failing the claim.',
      'A card check takes under a second, on flagship and budget phones alike.',
    ],
  ),
  const ArchitectureTopic(
    id: 'ble_telemetry',
    title: 'BLE Smart-Ring Telemetry & ECG Pipeline',
    category: 'Wearable streaming',
    summary:
        'Continuous smart-ring sensor packets stream over BLE, pass through per-metric processors, and flush into encrypted SQLite in single-writer 2-second batches without blocking the UI.',
    whyChosen:
        'In Ring App, live 30-second ECG waveforms and continuous vitals (HR, SpO2, HRV, sleep, temperature) arrived faster than unbatched SQLite writes could safely commit, while two separate features wrote overlapping rows. Consolidating telemetry and adding a single-writer ingestion buffer eliminated write races and jank.',
    cost:
        'A 2-second persistence buffer that must flush cleanly on background/termination, plus a compile-time rollback flag during rollout.',
    usedAt: 'NatHealth (Ring App)',
    diagramSteps: [
      DiagramStep(
        layer: 'BLE peripheral',
        title: 'Discovery, pairing & connection gate',
        details:
            'DeviceDiscoveryBloc and ConnectionBloc manage BLE scanning, pairing, battery/signal telemetry, and automatic reconnection prompts.',
        icon: Icons.bluetooth_connected_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Stream pipeline',
        title: 'TelemetryMapper & metric processors',
        details:
            'BleEventDto packets normalize through typed processors into one canonical TelemetryData stream covering HR, SpO2, HRV, sleep staging, and live 30s ECG.',
        icon: Icons.sensors_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Single-writer buffer',
        title: 'VitalsIngestionService (ADR-0001)',
        details:
            'Buffers incoming sensor samples over a 2-second window and commits atomic SQLCipher batches, preventing dual-write races and main-isolate DB contention.',
        icon: Icons.storage_rounded,
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'Live UI & a11y',
        title: 'EcgBloc, CustomPainter & Reduce Motion',
        details:
            'Renders live 30s ECG waveforms with signal-quality checks and rhythm classification (Sinus Rhythm / AFib / Unclassified), honoring MediaQuery.disableAnimations.',
        icon: Icons.monitor_heart_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'Single-writer 2s batching eliminates dual-write races and main-isolate SQLite contention (ADR-0001).',
      'Phased consolidation unified on-demand measurements and continuous BLE streams into one TelemetryBloc pipeline (ADR-0004).',
      'Compile-time rollback flag and GoRouter StatefulShellRoute guards protect live sessions across reconnects.',
    ],
  ),
  const ArchitectureTopic(
    id: 'security_jwt',
    title: 'Hardware-Backed Keystore & JWT Lifecycle',
    category: 'Application security',
    summary:
        'Sign-in tokens are issued in two steps, bound to the device and stored with keys the phone keeps in secure hardware.',
    whyChosen:
        'The apps handle health claims, so a copied token must be useless on another phone. Keeping keys in the Keystore and binding tokens to the device does that.',
    cost: 'A re-login whenever the device binding changes.',
    usedAt: 'NatHealth',
    diagramSteps: [
      DiagramStep(
        layer: 'Authentication',
        title: 'Biometric + hardware challenge',
        details:
            'The user confirms with fingerprint or face before the stored key is used.',
        icon: Icons.fingerprint_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Storage',
        title: 'Android Keystore / iOS Keychain',
        details:
            "Keys are created inside the Android Keystore or iOS Keychain and never leave it; the app only asks it to sign.",
        icon: Icons.lock_outline_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Exchange',
        title: 'Two-tier JWT token protocol',
        details:
            'A short-lived access token, and a refresh token bound to the device ID, issued in two steps.',
        icon: Icons.vpn_key_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Rotation',
        title: 'Atomic silent refresh & revocation',
        details:
            'An expired token is refreshed in the background; a revoked one signs the user out and clears local data.',
        icon: Icons.sync_lock_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'A refresh token copied to another device is rejected: it is bound to the one it was issued to.',
      'Every card read is signed with a hardware-backed key, so a replayed read is detected.',
      'PII-safe AppLogger contract strips tokens and user data from logs; third-party avatar seeds are SHA-256 hashed.',
    ],
  ),
  const ArchitectureTopic(
    id: 'state_management_bloc',
    title: 'Reactive State Management (BLoC)',
    category: 'State architecture',
    summary:
        'Screens send events to a BLoC and redraw from the states it emits. State only changes in one place, in one direction.',
    whyChosen:
        'With NFC reads, continuous BLE streams, background jobs, and token refreshes all driving live screens, state needed explicit ownership. In NatRing we formalized dedicated BLoCs for complex hardware/stream lifecycles and Cubits for lightweight local toggles so every transition is traceable and unit-testable.',
    cost:
        'Boilerplate: events, states, and policy discipline to keep Cubits from growing into unlogged state bags.',
    usedAt: 'NatHealth',
    diagramSteps: [
      DiagramStep(
        layer: 'UI / presentation',
        title: 'BlocSelector & BlocListener',
        details:
            'Selectors scope widget rebuilds to the exact field needed; listeners handle one-off navigation, haptics, and dialogs.',
        icon: Icons.view_quilt_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Event dispatch',
        title: 'Explicit BLoC vs. Cubit policy',
        details:
            'Event-driven BLoCs own auth, BLE connection, telemetry, ECG, and workouts; Cubits stay strictly for simple local UI state.',
        icon: Icons.alt_route_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Business logic component',
        title: 'Event-to-state mapping',
        details:
            'Event handlers call domain use cases, manage stream subscriptions cleanly, and emit deterministic transitions.',
        icon: Icons.memory_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'State / emission',
        title: 'Immutable state classes',
        details:
            'States are immutable with Equatable value equality, preventing redundant repaints during high-frequency sensor updates.',
        icon: Icons.stream_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'Dedicated BLoCs and Cubits governed by a documented state-management policy and bloc_test coverage.',
      'BlocSelector prevents continuous BLE telemetry ticks from rebuilding unrelated dashboard cards.',
      'Overlapping hardware or network requests choose per event whether to restart, queue, or drop.',
    ],
  ),
  const ArchitectureTopic(
    id: 'design_system_guardrails',
    title: 'Design-System Governance & Guardrails',
    category: 'UI architecture',
    summary:
        'A 3-tier semantic token model paired with canonical screen templates and CI guardrail tests, so dozens of feature screens stay cohesive without manual policing.',
    whyChosen:
        'As NatRing grew across dozens of feature screens, competing palettes and raw Scaffolds risked drift in headers, pull-to-refresh haptics, and loading/error states. Consolidating onto semantic tokens, canonical screen wrappers, and automated CI checks kept consistency from decaying.',
    cost:
        'Upfront migration across existing screens and maintaining explicit allow-lists for permanent custom shells like splash animations.',
    usedAt: 'NatHealth (Ring App) & Portfolio',
    diagramSteps: [
      DiagramStep(
        layer: 'Design tokens',
        title: '3-tier semantic token architecture',
        details:
            'Private primitives stay sealed; features consume only semantic surface, typography, spacing, and vital-metric tokens via ThemeExtension.',
        icon: Icons.design_services_rounded,
        color: AppColors.teal,
      ),
      DiagramStep(
        layer: 'Screen shells',
        title: 'Canonical AppScreen & 4-state matrix',
        details:
            'Feature screens unified onto AppScreen, AppImmersiveScreen, and AppFlowScreen with AppStateSliver handling skeleton loading, empty, error-with-retry, and content.',
        icon: Icons.dashboard_customize_rounded,
        color: AppColors.gold,
      ),
      DiagramStep(
        layer: 'Motion & a11y',
        title: 'Reduce-motion, haptics & WCAG AA',
        details:
            'Custom painters (EcgRingPainter, stepped sleep hypnograms, TripleHealthRing) honor MediaQuery.disableAnimations, routed haptics, and 4.5:1 contrast.',
        icon: Icons.accessibility_new_rounded,
        color: AppColors.tealLight,
      ),
      DiagramStep(
        layer: 'CI enforcement',
        title: 'Automated guardrail tests',
        details:
            'Dependency-free CI tests fail builds if feature code introduces raw Scaffolds, deprecated palettes, raw hex colors, or un-tokenized durations and font sizes.',
        icon: Icons.verified_rounded,
        color: AppColors.teal,
      ),
    ],
    technicalHighlights: [
      'NatRing feature screens migrated to canonical wrappers with zero raw Scaffolds (ADR-0003).',
      'Every data screen explicitly models loading skeletons, empty states, recoverable errors, and content.',
      'CI guardrail tests (screen_guardrails_test, token_lint_test) enforce design-system rules on every commit.',
    ],
  ),
];
