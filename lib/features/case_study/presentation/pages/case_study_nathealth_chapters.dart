part of 'case_study_nathealth.dart';

List<Widget> _buildEHealthGateChapter({
  required bool isDesktop,
  required bool isDark,
}) =>
    [
      EnglishContent(
        child: NfcArchitectureDiagram(
          isDesktop: isDesktop,
          isDark: isDark,
          showTitle: false,
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      const Prose(
        'Kotlin and Swift pass card data to Flutter through platform channels. '
        'Device keys sign each claim before it travels over HTTPS. '
        'WorkManager handles background jobs, and startup checks verify that each '
        'module loads after its dependencies.',
      ),
      const SizedBox(height: AppSpacing.lg),
      const TechnicalChapter(
        title: 'ISO-7816 APDU protocol',
        steps: [
          TechStep(
            layer: 'Hardware',
            title: 'Raw APDU & E-Health Gate workflows',
            body: 'I built NFCCardReader around three ISO-7816 commands. The '
                'reader selects the application, verifies the PIN and reads '
                'the data. Kotlin and Swift return the result to Flutter '
                'for prescriptions, lab tests, radiology, physiotherapy, '
                'pharmacy and claims.',
          ),
          TechStep(
            layer: 'Security',
            title: 'Hardware-backed signing',
            body: 'I kept private keys in Android Keystore or the iOS Secure '
                'Enclave. Each read produces a signed token tied to the '
                'device so the service can check where it came from.',
          ),
          TechStep(
            layer: 'Resilience',
            title: 'Recovering from a card pulled away early',
            body: 'If the card leaves the reader mid-command, the app times '
                'out, reconciles its state and retries the interrupted '
                'exchange.',
          ),
        ],
      ),
    ];

List<Widget> _buildNatRingChapter({
  required bool isDesktop,
  required bool isDark,
}) =>
    [
      EnglishContent(
        child: NatRingTelemetryDiagram(
          isDesktop: isDesktop,
          isDark: isDark,
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      const Prose(
        'NatRing sends Bluetooth readings to TelemetryBloc for the live '
        'display. A single writer saves encrypted batches every two seconds '
        'so the ECG can keep moving while the phone writes to storage.',
      ),
      const SizedBox(height: AppSpacing.md),
      const TechnicalChapter(
        title: 'NatRing BLE telemetry & TelemetryBloc',
        steps: [
          TechStep(
            layer: 'Ingestion',
            title: 'Single-writer batched SQLCipher (ADR-0001)',
            body: 'VitalsIngestionService collects readings for two seconds. '
                'TelemetryMapper converts packets into measurements and a '
                'single writer commits each batch to SQLCipher. A build '
                'flag lets the team roll back the change.',
          ),
          TechStep(
            layer: 'Biometrics',
            title: 'Live 30s ECG, workouts & FHIR medical export',
            body: 'The app checks signal quality during a 30-second ECG and '
                'handles sinus rhythm, AFib and unclassified results. It '
                'also tracks heart rate, oxygen saturation, HRV, sleep and '
                '12 workout modes. Users can export data as PDF, CSV or '
                'FHIR.',
          ),
          TechStep(
            layer: 'Consolidation',
            title: 'Phased telemetry unification (ADR-0004)',
            body: 'On-demand measurements and continuous Bluetooth updates '
                'used separate code paths. I moved them into TelemetryBloc '
                'in stages so we could test each change independently.',
          ),
        ],
      ),
    ];

const _backgroundSyncGovernanceChapter = TechnicalChapter(
  title: 'Background sync & architecture governance',
  steps: [
    TechStep(
      layer: 'Background Sync',
      title: 'Encrypted SQLCipher & WorkManager jobs',
      body: 'SQLCipher encrypts local data with AES-256. WorkManager '
          'and BGTaskScheduler handle status checks, token refresh '
          'and scheduled sync. Failed jobs wait progressively longer '
          'between retries.',
    ),
    TechStep(
      layer: 'Governance',
      title: 'Glass-dark UI & canonical AppScreen templates (ADR-0003)',
      body: 'I standardized screens on AppScreen templates and added CI '
          'checks. The dashboard uses the same components for '
          'readings, readiness and milestones. Startup checks enforce '
          'dependency order.',
    ),
    TechStep(
      layer: 'A11y & Tests',
      title: 'Reduce-motion ECG bloom & fake hardware tests (ADR-0002)',
      body: 'I used a mock NFC channel to test interrupted reads. The '
          'ECG view respects reduced motion and limits repaints to '
          'the changing trace. AppLogger excludes personal data.',
    ),
  ],
);
