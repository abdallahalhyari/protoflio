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

part 'case_study_nathealth_chapters.dart';

/// Deep-dive case study on the NatHealth mobile ecosystem — ISO-7816
/// smart-card claims (E-Health Gate), NatRing BLE smart-ring biometric
/// telemetry (BLoC / TelemetryBloc), background sync, and JWT security.
/// Full-screen scrollable narrative with sticky reading progress, jump dock,
/// and responsive margins.
class NatHealthCaseStudy extends StatelessWidget {
  const NatHealthCaseStudy({super.key, this.showNatRing = false});

  final bool showNatRing;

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
        final claims = _buildEHealthGateChapter(
            l10n: l10n, isDesktop: isDesktop, isDark: isDark);
        final ring = _buildNatRingChapter(
            l10n: l10n, isDesktop: isDesktop, isDark: isDark);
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
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(showNatRing
                    ? l10n.studyRingProblem1
                    : l10n.studyNatProblem1),
                const SizedBox(height: AppSpacing.md),
                Prose(showNatRing
                    ? l10n.studyRingProblem2
                    : l10n.studyNatProblem2),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: Prose(
              showNatRing ? l10n.studyRingRoleBrief : l10n.studyNatRoleBrief,
            ),
          ),
          if (!showNatRing) ...[
            const SizedBox(height: AppSpacing.md),
            DetailDisclosure(
              label: l10n.studyNatTicketsTitle,
              leading: const Icon(Icons.confirmation_number_rounded),
              children: [Prose(l10n.studyNatTickets)],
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
          _buildBackgroundSyncGovernanceChapter(l10n),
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
