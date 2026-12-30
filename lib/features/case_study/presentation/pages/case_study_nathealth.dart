import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/natring_telemetry_demo.dart';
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
      shareTitle:
          showNatRing ? l10n.projectNameNatRing : l10n.projectNameNatHealth,
      sliversBuilder: (context, keys, isDesktop) {
        final isDark = context.isDarkMode;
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
                    'I built NFCCardReader around three ISO-7816 commands. The '
                    'reader selects the application, verifies the PIN and reads '
                    'the data. Kotlin and Swift return the result to Flutter '
                    'for prescriptions, lab tests, radiology, physiotherapy, '
                    'pharmacy and claims.',
              ),
              TechStep(
                layer: 'Security',
                title: 'Hardware-backed signing',
                body:
                    'I kept private keys in Android Keystore or the iOS Secure '
                    'Enclave. Each read produces a signed token tied to the '
                    'device so the service can check where it came from.',
              ),
              TechStep(
                layer: 'Resilience',
                title: 'Recovering from a card pulled away early',
                body:
                    'If the card leaves the reader mid-command, the app times '
                    'out, reconciles its state and retries the interrupted '
                    'exchange.',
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
                    'VitalsIngestionService collects readings for two seconds. '
                    'TelemetryMapper converts packets into measurements and a '
                    'single writer commits each batch to SQLCipher. A build '
                    'flag lets the team roll back the change.',
              ),
              TechStep(
                layer: 'Biometrics',
                title: 'Live 30s ECG, workouts & FHIR medical export',
                body:
                    'The app checks signal quality during a 30-second ECG and '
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
        return [
          CaseStudyMasthead(
            chapter: '01',
            rolePeriod:
                '${l10n.introSeniorEngineer}, 2024–${l10n.studyPresent}',
            title: showNatRing
                ? l10n.projectNameNatRing
                : l10n.projectNameNatHealth,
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
              demoLabel: showNatRing ? l10n.studyRingDemo : l10n.studyNfcDemo,
              demoKey: keys.demoKey,
              isDesktop: isDesktop,
            ),
            techStack: showNatRing
                ? const [
                    'Flutter',
                    'BLE',
                    'TelemetryBloc',
                    'SQLCipher',
                    'Live ECG'
                  ]
                : const ['Flutter', 'Kotlin', 'Swift', 'NFC'],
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
                    'Before E-Health Gate, clinic and pharmacy staff retyped '
                    'insurance details from paper vouchers. A patient could be '
                    'waiting while the provider checked a prescription or '
                    'requested approval for a test.',
                  ),
                const SizedBox(height: AppSpacing.md),
                if (showNatRing)
                  const Prose(
                    'A Bluetooth connection can drop halfway through a reading. '
                    'I needed to handle reconnection and encrypted storage '
                    'without blocking the live display.',
                  )
                else
                  const Prose(
                    'The same card check had to work across diagnosis, lab, '
                    'radiology and pharmacy screens on Android and iOS. Pulling '
                    'a card away early could interrupt any of those checks.',
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: Prose(
              showNatRing ? l10n.studyRingRoleBrief : l10n.studyNatRoleBrief,
              localized: true,
            ),
          ),
          if (!showNatRing) ...[
            const SizedBox(height: AppSpacing.md),
            DetailDisclosure(
              label: l10n.studyNatTicketsTitle,
              leading: const Icon(Icons.confirmation_number_rounded),
              children: [Prose(l10n.studyNatTickets, localized: true)],
            ),
          ],
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          if (showNatRing) ...ring else ...claims,
          const SizedBox(height: AppSpacing.xl),
          DetailDisclosure(
            label:
                showNatRing ? l10n.studyNatOtherClaims : l10n.studyNatOtherRing,
            leading: Icon(showNatRing
                ? Icons.contactless_rounded
                : Icons.monitor_heart_rounded),
            children: showNatRing ? claims : ring,
          ),
          const SizedBox(height: AppSpacing.sm),
          const TechnicalChapter(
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
                title:
                    'Glass-dark UI & canonical AppScreen templates (ADR-0003)',
                body:
                    'I standardized screens on AppScreen templates and added CI '
                    'checks. The dashboard uses the same components for '
                    'readings, readiness and milestones. Startup checks enforce '
                    'dependency order.',
              ),
              TechStep(
                layer: 'A11y & Tests',
                title:
                    'Reduce-motion ECG bloom & fake hardware tests (ADR-0002)',
                body:
                    'I used a mock NFC channel to test interrupted reads. The '
                    'ECG view respects reduced motion and limits repaints to '
                    'the changing trace. AppLogger excludes personal data.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                if (showNatRing) ...[
                  l10n.studyRingOutcome,
                  l10n.studyNatOutcome1,
                ] else ...[
                  l10n.studyNatOutcome1,
                  l10n.studyRingOutcome,
                ],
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
            child: Prose(
              showNatRing ? l10n.studyRingLesson : l10n.studyNatLesson,
              localized: true,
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
