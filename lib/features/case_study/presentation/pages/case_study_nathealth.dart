import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/natring_telemetry_demo.dart';
import 'package:profile/features/projects/presentation/utils/project_copy.dart';
import 'package:profile/features/projects/presentation/widgets/natring_telemetry_diagram.dart';
import 'package:profile/features/projects/presentation/widgets/nfc_architecture_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on the NatHealth mobile ecosystem — ISO-7816
/// smart-card claims (E-Health Gate), NatRing BLE smart-ring biometric
/// telemetry (BLoC / TelemetryBloc), background sync, and JWT security.
/// Full-screen scrollable narrative with sticky reading progress, jump dock,
/// and responsive margins.
class NatHealthCaseStudy extends StatelessWidget {
  const NatHealthCaseStudy({super.key, this.showNatRing = false});

  final bool showNatRing;

  static const String routePath = '/work/nathealth';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'nathealth',
      appBarTitle: l10n.studyCaseStudy('NatHealth'),
      shareTitle: 'NatHealth Mobile Suite',
      sliversBuilder: (context, keys, isDesktop) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final claims = <Widget>[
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
                body:
                    'Built thread-safe Kotlin/Swift platform channels behind NFCCardReader (SELECT AID, VERIFY PIN, READ BINARY), feeding card reads into diagnosis, prescriptions, lab, radiology, physiotherapy, pharmacy, and claims inquiry.',
              ),
              TechStep(
                layer: 'Security',
                title: 'Hardware-backed signing',
                body:
                    'Stored private keys inside Android Keystore / iOS Secure Enclave. Every card read generates a cryptographically signed JWT bound to the device GUID, preventing replay attacks.',
              ),
              TechStep(
                layer: 'Resilience',
                title: 'Recovering from a card pulled away early',
                body:
                    'Defensive timeout envelopes, retries, and state reconciliation recover cleanly when a card is pulled away mid-APDU exchange.',
              ),
            ],
          ),
        ];
        final ring = <Widget>[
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
                body:
                    'VitalsIngestionService buffers BLE packets (BleEventDto -> TelemetryMapper -> metric processors) over a 2-second window into atomic SQLCipher batches, eliminating write races behind a compile-time rollback flag.',
              ),
              TechStep(
                layer: 'Biometrics',
                title: 'Live 30s ECG, workouts & FHIR medical export',
                body:
                    'Live 30-second ECG recording with signal-quality checks and rhythm classification (Sinus Rhythm / AFib / Unclassified), HR, SpO2, HRV, stepped sleep hypnograms, TripleHealthRing readiness, 12-mode GPS/HR-zone workouts, and PDF/CSV/FHIR medical export.',
              ),
              TechStep(
                layer: 'Consolidation',
                title: 'Phased telemetry unification (ADR-0004)',
                body:
                    'Merged overlapping on-demand measurement flows and continuous BLE streams into one canonical TelemetryBloc pipeline incrementally without big-bang regressions.',
              ),
            ],
          ),
        ];
        return [
          CaseStudyMasthead(
            chapter: '01',
            rolePeriod:
                '${l10n.introSeniorEngineer}, 2024–${l10n.studyPresent}',
            title: showNatRing
                ? l10n.projectNameNatRing
                : 'NatHealth Mobile Suite',
            slug: 'nathealth',
            heroImagePath: showNatRing
                ? 'assets/images/projects/natring.webp'
                : 'assets/images/projects/nathealth.webp',
            intro: showNatRing ? l10n.studyRingIntro : l10n.studyNatIntro,
            summary: CaseStudyAtAGlance(
              slug: 'nathealth',
              challenge: showNatRing
                  ? l10n.studyRingChallenge
                  : l10n.studyNatChallenge,
              built: showNatRing ? l10n.studyRingBuilt : l10n.studyNatBuilt,
              result: showNatRing ? l10n.studyRingResult : l10n.studyNatResult,
              outcomesKey: keys.outcomesKey,
              demoKey: keys.demoKey,
              isDesktop: isDesktop,
            ),
            techStack: showNatRing
                ? natRingStack
                : const [
                    'Flutter',
                    'Kotlin',
                    'NatRing BLE & TelemetryBloc',
                    'ISO-7816 APDU NFC',
                    'SQLCipher & WorkManager',
                    'JWT + Keystore',
                    'BLoC & GoRouter',
                  ],
            company: 'NatHealth',
            websiteUrl: 'https://www.nathealth.net',
            linkedinUrl: 'https://www.linkedin.com/company/nathealth',
            isDesktop: isDesktop,
          ),
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showNatRing)
                  const Prose(
                    'NatRing had to draw a live 30-second ECG while saving '
                    'readings from a Bluetooth ring. Writing each packet '
                    'separately could interrupt the waveform.',
                  )
                else
                  const Prose(
                    'Clinics, pharmacies and hospitals in Jordan, Palestine and Iraq relied '
                    'on paper vouchers or slow desktop portals to verify NatHealth claims. '
                    'Patients waited at check-in while staff retyped information, '
                    'increasing the risk of mistakes and fraud.',
                  ),
                const SizedBox(height: AppSpacing.md),
                const Prose(
                  'E-Health Gate needed to verify smart cards on Android '
                  'and iOS. Both apps had to protect stored records and '
                  'sign tokens using device hardware.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I led mobile architecture for E-Health Gate, NatRing and the Compliance '
                  'System.',
              'I built the provider workflows and native Kotlin and Swift channels that '
                  'read ISO-7816 smart cards.',
              'I designed the NatRing Bluetooth pipeline and its encrypted storage, then '
                  'standardized screens and worked with security officers on device-bound '
                  'tokens.',
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          if (showNatRing) ...ring else ...claims,
          const SizedBox(height: AppSpacing.xl),
          if (showNatRing) ...claims else ...ring,
          const SizedBox(height: AppSpacing.sm),
          const TechnicalChapter(
            title: 'Background sync & architecture governance',
            steps: [
              TechStep(
                layer: 'Background Sync',
                title: 'Encrypted SQLCipher & WorkManager jobs',
                body:
                    'Encrypted local persistence in AES-256 SQLCipher paired with WorkManager / BGTaskScheduler background status polling, scheduled biometric sync, token refresh, and exponential-backoff retries.',
              ),
              TechStep(
                layer: 'Governance',
                title:
                    'Glass-dark UI & canonical AppScreen templates (ADR-0003)',
                body:
                    'Dark-glass dashboard with semantic vitals coding, TripleHealthRing readiness, streak/milestone badges, and CI-enforced AppScreen templates behind an ordered DI graph and BLoC/Cubit state boundaries.',
              ),
              TechStep(
                layer: 'A11y & Tests',
                title:
                    'Reduce-motion ECG bloom & fake hardware tests (ADR-0002)',
                body:
                    'Gated custom EcgRingPainter and biometric tickers on MediaQuery.disableAnimations, scoped rebuilds with BlocSelector and RepaintBoundary, enforced PII-safe AppLogger, and tested NFC flows via a mock channel.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                if (showNatRing) l10n.studyRingResult,
                l10n.studyNatOutcome1,
                l10n.studyNatOutcome2,
                l10n.studyNatOutcome3,
                l10n.studyNatOutcome4,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          NatRingTelemetryDemo(
              key: keys.demoKey, initialShowNatRing: showNatRing),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.lessonsKey,
            title: l10n.studyLessons,
            child: const Prose(
              'A card can leave the reader early, and a ring can send data faster than '
              'the phone can store it. Separating hardware access, storage and the '
              'display let me test those failures independently.',
              emphasis: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const CaseStudyFooterCta(slug: 'nathealth'),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'nathealth',
            isDesktop: isDesktop,
          ),
        ];
      },
    );
  }
}
