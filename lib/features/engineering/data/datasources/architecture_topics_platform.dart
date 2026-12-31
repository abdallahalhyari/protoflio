part of 'architecture_data.dart';

const List<ArchitectureTopic> _platformArchitectureTopics = [
  ArchitectureTopic(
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
        color: AppColors.platinum,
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
        color: AppColors.platinumLight,
      ),
      DiagramStep(
        layer: 'Foreground playback',
        title: 'AudioFocus & adaptive workout buffers',
        details:
            'At FuAIS, native Android foreground services, playback notifications, AudioFocus handling, and throughput-adaptive buffers keep guided workout streams continuous with the screen locked.',
        icon: Icons.play_circle_filled_rounded,
        color: AppColors.platinum,
      ),
    ],
    technicalHighlights: [
      'Moving EXIF orientation and JPEG encoding to background Dart isolates eliminated viewfinder freezes on mid-range Android phones (Solutions Now IT).',
      'Presigned AWS S3 chunked uploads recover seamlessly after signal loss instead of restarting multi-megabyte uploads.',
      'Throughput-driven adaptive buffering and Android AudioFocus kept guided fitness workouts uninterrupted under variable cellular links (FuAIS).',
    ],
  ),
  ArchitectureTopic(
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
        color: AppColors.platinum,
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
        color: AppColors.platinumLight,
      ),
    ],
    technicalHighlights: [
      'Foreground LocationServices keeps FusedLocationProvider coordinates streaming reliably even when child devices lock screens.',
      'Dynamic role-gated perimeter circle overlay on Google Maps triggers immediate cross-device FCM notifications on boundary exits.',
      'Embedded PeerJS WebRTC WebView bridge integrates native Android camera and microphone toggles without leaving the safety app.',
    ],
  ),
  ArchitectureTopic(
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
        color: AppColors.platinum,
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
        color: AppColors.platinumLight,
      ),
      DiagramStep(
        layer: 'Field & log triage',
        title: 'PII-safe logs & cross-device validation',
        details:
            'Correlated production crash breadcrumbs with backend logs at FuAIS & ESKADENIA, enforced SHA-256 hashed AppLogger output at NatHealth, and field-tested RaqibJo geofences across Android handsets.',
        icon: Icons.verified_user_rounded,
        color: AppColors.platinum,
      ),
    ],
    technicalHighlights: [
      'Flutter DevTools + Android Profiler passes resolved tablet memory leaks and kept complex hospital EHR rosters at 60 FPS (ESKADENIA Software).',
      'Correlating client breadcrumbs, HTTP latency metrics, and backend logs caught silent checkout & playback failures at FuAIS before escalation.',
      'Fake-channel hardware harnesses, bloc_test suites, and PII-safe AppLogger audits verify NatHealth, Solutions Now IT, RaqibJo, and this 600+ test portfolio.',
    ],
  ),
];
