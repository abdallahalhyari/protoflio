part of 'architecture_data.dart';

const List<ArchitectureTopic> _coreArchitectureTopics = [
  ArchitectureTopic(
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
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Domain layer (core)',
        title: 'Use cases & business entities',
        details:
            'Clinical claims, wearable readiness rules, and hospital/university entities live in pure Dart behind narrow repository interfaces.',
        icon: Icons.account_tree_rounded,
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Data & DI layer',
        title: 'Ordered DI graph & feature packages',
        details:
            'NatHealth orders startup initialization (Core -> Auth -> Connection -> Telemetry -> Vitals) after first frame; ESKADENIA isolates pharmacy, radiology, lab, and campus modules into standalone packages behind a service locator.',
        icon: Icons.storage_rounded,
        color: AppColors.sapphireLight,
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
  ArchitectureTopic(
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
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Step 2: local atomic commit',
        title: 'Two-level cache & SQLite store',
        details:
            'ESKADENIA pairs a memory cache with indexed SQLite lookup tables; Solutions Now encrypts earned loyalty balances locally; FuAIS stages active carts and order state locally before hitting payment gateways.',
        icon: Icons.save_rounded,
        color: AppColors.sapphire,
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
        color: AppColors.sapphireLight,
      ),
    ],
    technicalHighlights: [
      'Client-generated UUID idempotency keys at FuAIS ensure network timeouts during payment confirmation never trigger a duplicate charge.',
      'Two-level in-memory + SQLite lookup cache at ESKADENIA eliminates redundant doctor, medicine, and grade queries on slow hospital links.',
      'Encrypted local voucher cache + <300 ms barcode checksum validation keep retail loyalty redemption working through spotty store reception (Solutions Now IT).',
    ],
  ),
  ArchitectureTopic(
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
        color: AppColors.sapphire,
      ),
      DiagramStep(
        layer: 'Native channel',
        title: 'NFCCardReader Kotlin & Swift bridge',
        details:
            'Platform channels forward read requests into native Kotlin (Android) and Swift (iOS) card drivers implementing one shared NFCCardReader interface for multiple smart-card technologies.',
        icon: Icons.cable_rounded,
        color: AppColors.sapphire,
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
        color: AppColors.sapphire,
      ),
    ],
    technicalHighlights: [
      'One NFCCardReader interface abstracts multiple smart-card types across nine clinical and compliance workflows without altering Flutter screens.',
      'Sub-second APDU completion reliably handles mid-tap pull-aways across budget and flagship Android OEMs.',
      'Card verification runs against mock NFCCardReader channels in automated widget tests without needing physical readers in CI.',
    ],
  ),
];
