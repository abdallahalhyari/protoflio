import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/natring_telemetry_demo.dart';
import 'package:profile/features/projects/presentation/widgets/natring_telemetry_diagram.dart';
import 'package:profile/features/projects/presentation/widgets/nfc_architecture_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

/// Deep-dive case study on the NatHealth mobile ecosystem — ISO-7816
/// smart-card claims (E-Health Gate), NatRing BLE smart-ring biometric
/// telemetry (BLoC / TelemetryBloc), background sync, and JWT security.
/// Full-screen scrollable narrative with sticky reading progress, jump dock,
/// and responsive margins.
class NatHealthCaseStudy extends StatelessWidget {
  const NatHealthCaseStudy({super.key});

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
        return [
          _Masthead(isDesktop: isDesktop),
          const SizedBox(height: AppSpacing.xl),
          CaseStudyAtAGlance(
            slug: 'nathealth',
            challenge: l10n.studyNatChallenge,
            built: l10n.studyNatBuilt,
            result: l10n.studyNatResult,
            outcomesKey: keys.outcomesKey,
            isDesktop: isDesktop,
          ),
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.problemKey,
            child: ChapterHeading(l10n.studyProblem),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'NatHealth processes medical claims for beneficiaries across Jordan, '
            'Palestine and Iraq, through clinics, pharmacies and hospitals. '
            'Before the mobile suite, claim verification relied on manual paperwork, '
            'physical vouchers, or slow desktop portals. Verification delays stalled '
            'patient check-in, invited fraud, and forced providers into error-prone '
            'manual entry.',
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'The engineering problem had three parts: talk reliably to legacy ISO-7816 '
            'health smart cards across diverse Android and iOS handsets for E-Health Gate\'s '
            'clinical workflows; enforce hardware-bound JWT signing and encrypted '
            'local data-at-rest across regulated client modules; '
            'and stream continuous BLE smart-ring biometrics and live 30-second ECG waveforms '
            'in NatRing without main-isolate SQLite contention or frame drops.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.roleKey,
            child: ChapterHeading(l10n.studyRole),
          ),
          const SizedBox(height: AppSpacing.md),
          const BulletList(items: [
            'Lead Mobile Architect across NatHealth\'s cross-platform suite: NatRing (Ring App), E-Health Gate, and the Compliance System.',
            'Wrote native Kotlin / Swift platform channels for ISO-7816 APDU command sequences and built E-Health Gate\'s clinical provider modules (diagnosis, prescriptions, lab, radiology, pharmacy, claims inquiry).',
            'Architected NatRing\'s BLE smart-ring biometric pipeline (live ECG, HR, SpO2, HRV, sleep staging, workouts), TelemetryBloc unification (ADR-0004), single-writer batched SQLCipher ingestion (ADR-0001), and a modular ordered DI graph.',
            'Standardized feature screens onto CI-enforced AppScreen templates (ADR-0003) and partnered with clinical security officers on hardware-bound JWT and encrypted data-at-rest requirements.',
          ]),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture),
          ),
          const SizedBox(height: AppSpacing.md),
          EnglishContent(
            child: NfcArchitectureDiagram(
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Decoupled Clean Architecture with explicit directional dependencies and an '
            'ordered modular DI graph (Core -> Auth -> Connection -> Telemetry -> Vitals) '
            'verified on startup. In E-Health Gate, a native Kotlin / Swift platform channel '
            'handles raw ISO-7816 APDU streams, parses binary payloads into domain models, '
            'and signs claim hashes with hardware-backed Keystore / Keychain keys before '
            'dispatching over HTTPS and coordinating WorkManager background jobs. In NatRing, '
            'BLE sensor packets flow through typed metric processors into a single-writer '
            'batched SQLCipher ingestion service and unified TelemetryBloc so live vitals '
            'and ECG recordings never contend on SQLite.',
          ),
          const SizedBox(height: AppSpacing.xxl),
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
          const SizedBox(height: AppSpacing.xxl),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.card),
            child: Container(
              height: isDesktop ? 200 : 145,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.darkNight,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.card),
                border: Border.all(
                  color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: 0.3),
                ),
              ),
              child: const RetryingAssetImage(
                'assets/images/projects/natring.webp',
                fit: BoxFit.cover,
                alignment: Alignment(0, 0.12),
                cacheWidth: 1000,
                excludeFromSemantics: true,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          EnglishContent(
            child: NatRingTelemetryDiagram(
              isDesktop: isDesktop,
              isDark: isDark,
            ),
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
          const SizedBox(height: AppSpacing.xxl),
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
                    'Canonical AppScreen templates & CI guardrails (ADR-0003)',
                body:
                    'Unified NatRing feature screens onto AppScreen, AppImmersiveScreen, and AppFlowScreen with AppStateSliver, enforced by a CI guardrail test alongside an ordered DI graph and strict BLoC / Cubit state boundaries.',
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
          KeyedSubtree(
            key: keys.outcomesKey,
            child: ChapterHeading(l10n.studyOutcomes),
          ),
          const SizedBox(height: AppSpacing.md),
          OutcomeNotes(
            items: [
              l10n.studyNatOutcome1,
              l10n.studyNatOutcome2,
              l10n.studyNatOutcome3,
              l10n.studyNatOutcome4,
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const EnglishContent(child: NatRingTelemetryDemo()),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.lessonsKey,
            child: ChapterHeading(l10n.studyLessons),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Design healthcare apps for real hardware conditions at the counter and on '
            'the wrist: smart cards get pulled away early, BLE '
            'sensors burst packets faster than raw SQLite commits, and budget phones '
            'run tight on memory. Keeping hardware behind repository seams, persisting '
            'biometric streams cleanly in encrypted SQLCipher, and backing architectural '
            'decisions with written ADRs and CI guardrail tests is what keeps a '
            'multi-app suite reliable as it grows.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'nathealth',
            isDesktop: isDesktop,
          ),
          const SizedBox(height: AppSpacing.xxl),
          Center(
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              alignment: WrapAlignment.center,
              children: [
                PrimaryButton(
                  label: l10n.studyBackToPortfolio,
                  icon: Icons.arrow_back_rounded,
                  onPressed: () {
                    Analytics.event('case_study_cta',
                        params: {'study': 'nathealth', 'cta': 'back'});
                    Navigator.of(context).maybePop();
                  },
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Analytics.event('case_study_cta',
                        params: {'study': 'nathealth', 'cta': 'contact'});
                    UrlSyncService.instance.updateHash('contact');
                    Navigator.of(context).maybePop();
                  },
                  icon: const Icon(Icons.mail_outline_rounded, size: 18),
                  label: Text(l10n.studyDiscussProject),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.onSurface,
                    backgroundColor: context.tonalSurface,
                    minimumSize: const Size(0, 48),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm + 4,
                    ),
                    side: BorderSide(color: context.glassBorderStrong),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.control),
                    ),
                    textStyle: const TextStyle(
                      fontSize: AppTypography.body,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
        ];
      },
    );
  }
}

class _Masthead extends StatelessWidget {
  const _Masthead({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Expanded(
            child: Text(
              '${l10n.introSeniorEngineer}, 2024–${l10n.studyPresent}',
              // Two lines on phones rather than clipping the end date
              // ("2024 — PRES…").
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppTypography.label,
                fontWeight: FontWeight.w800,
                color: context.mutedText,
              ),
            ),
          ),
        ]),
        const SizedBox(height: AppSpacing.md),
        Text(
          'NatHealth Mobile Suite',
          style: TextStyle(
            fontFamily: AppTypography.displayFont,
            fontSize: isDesktop ? AppTypography.hero : AppTypography.display,
            fontWeight: FontWeight.w900,
            height: 1.0,
            color: scheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Container(
            height: isDesktop ? 180 : 130,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.darkNight,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: scheme.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Hero(
              tag: 'project_hero_nathealth',
              child: RetryingAssetImage(
                'assets/images/projects/nathealth.webp',
                fit: BoxFit.cover,
                cacheWidth: 1200,
                excludeFromSemantics: true,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.studyNatIntro,
          style: TextStyle(
            fontSize: AppTypography.lead,
            height: 1.55,
            color: scheme.onSurface.withValues(alpha: 0.85),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final tech in const [
              'Flutter',
              'Kotlin',
              'NatRing BLE & TelemetryBloc',
              'ISO-7816 APDU NFC',
              'SQLCipher & WorkManager',
              'JWT + Keystore',
              'BLoC & GoRouter',
            ])
              EditorialChip(
                label: tech,
                tone: ChipTone.neutral,
                variant: ChipVariant.outline,
              ),
          ],
        ),
        const CaseStudyCorporateHeader(
          company: 'NatHealth',
          websiteUrl: 'https://www.nathealth.net',
          linkedinUrl: 'https://www.linkedin.com/company/nathealth',
          slug: 'nathealth',
          title: 'NatHealth Mobile Suite',
        ),
      ],
    );
  }
}
