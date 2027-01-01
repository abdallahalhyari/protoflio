import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/raqibjo_safety_demo.dart';
import 'package:profile/features/projects/presentation/widgets/raqibjo_safety_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on RaqibJo, Abdallah Alhyari's B.Sc. Software
/// Engineering graduation project built in native Android (Java).
class RaqibJoCaseStudy extends StatelessWidget {
  const RaqibJoCaseStudy({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'raqibjo',
      appBarTitle: l10n.studyCaseStudy('RaqibJo'),
      shareTitle: l10n.studyRaqibShareTitle,
      sliversBuilder: (context, keys, isDesktop) {
        final isDark = context.isDarkMode;
        return [
          CaseStudyMasthead(
            chapter: '05',
            rolePeriod: l10n.raqibUniversity,
            title: 'RaqibJo',
            slug: 'raqibjo',
            heroImagePath: 'assets/images/projects/raqibjo.webp',
            intro: l10n.studyRaqibIntro,
            summary: CaseStudyAtAGlance(
              slug: 'raqibjo',
              challenge: l10n.studyRaqibChallenge,
              built: l10n.studyRaqibBuilt,
              result: l10n.studyRaqibResult,
              outcomesKey: keys.outcomesKey,
              demoLabel: l10n.studySafetyDemo,
              demoKey: keys.demoKey,
              isDesktop: isDesktop,
            ),
            techStack: const [
              'Android (Java)',
              'FusedLocationProvider',
              'Google Maps SDK',
              'Firebase Auth',
              'Cloud Firestore',
              'Realtime Database',
              'FCM Push',
              'PeerJS / WebRTC',
            ],
            company: 'Al-Hussein Bin Talal University',
            isDesktop: isDesktop,
            heroFit: BoxFit.contain,
          ),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(l10n.studyRaqibProblem1),
                const SizedBox(height: AppSpacing.md),
                Prose(l10n.studyRaqibProblem2),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: BulletList(items: [
              l10n.studyRaqibRole1,
              l10n.studyRaqibRole2,
              l10n.studyRaqibRole3,
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          EnglishContent(
            child: RaqibJoSafetyDiagram(
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          RaqibJoSafetyDemo(key: keys.demoKey),
          const SizedBox(height: AppSpacing.md),
          Prose(l10n.studyRaqibArchIntro),
          const SizedBox(height: AppSpacing.lg),
          TechnicalChapter(
            title: l10n.studyRaqibCh1Title,
            steps: [
              TechStep(
                layer: l10n.studyRaqibCh1S1Layer,
                title: l10n.studyRaqibCh1S1Title,
                body: l10n.studyRaqibCh1S1Body,
              ),
              TechStep(
                layer: l10n.studyRaqibCh1S2Layer,
                title: l10n.studyRaqibCh1S2Title,
                body: l10n.studyRaqibCh1S2Body,
              ),
              TechStep(
                layer: l10n.studyRaqibCh1S3Layer,
                title: l10n.studyRaqibCh1S3Title,
                body: l10n.studyRaqibCh1S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studyRaqibCh2Title,
            steps: [
              TechStep(
                layer: l10n.studyRaqibCh2S1Layer,
                title: l10n.studyRaqibCh2S1Title,
                body: l10n.studyRaqibCh2S1Body,
              ),
              TechStep(
                layer: l10n.studyRaqibCh2S2Layer,
                title: l10n.studyRaqibCh2S2Title,
                body: l10n.studyRaqibCh2S2Body,
              ),
              TechStep(
                layer: l10n.studyRaqibCh2S3Layer,
                title: l10n.studyRaqibCh2S3Title,
                body: l10n.studyRaqibCh2S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studyRaqibCh3Title,
            steps: [
              TechStep(
                layer: l10n.studyRaqibCh3S1Layer,
                title: l10n.studyRaqibCh3S1Title,
                body: l10n.studyRaqibCh3S1Body,
              ),
              TechStep(
                layer: l10n.studyRaqibCh3S2Layer,
                title: l10n.studyRaqibCh3S2Title,
                body: l10n.studyRaqibCh3S2Body,
              ),
              TechStep(
                layer: l10n.studyRaqibCh3S3Layer,
                title: l10n.studyRaqibCh3S3Title,
                body: l10n.studyRaqibCh3S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                l10n.studyRaqibOutcome1,
                l10n.studyRaqibOutcome2,
                l10n.studyRaqibOutcome3,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.lessonsKey,
            title: l10n.studyLessons,
            child: Prose(
              l10n.studyRaqibLesson,
              emphasis: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const CaseStudyFooterCta(slug: 'raqibjo'),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'raqibjo',
            isDesktop: isDesktop,
          ),
        ];
      },
    );
  }
}
