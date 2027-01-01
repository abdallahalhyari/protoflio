import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on Solutions Now IT's Loyalty Rewards & Ephemeral Social
/// Media Client Apps.
/// Full-screen scrollable narrative matching the NatHealth case-study pattern.
class SolutionsCaseStudy extends StatelessWidget {
  const SolutionsCaseStudy({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'solutions',
      appBarTitle: l10n.studyCaseStudy('Solutions Now'),
      shareTitle: l10n.projectNameSolutions,
      sliversBuilder: (context, keys, isDesktop) {
        return [
          CaseStudyMasthead(
            chapter: '03',
            rolePeriod: '${l10n.studyRoleMobileDev}, 2021–2022',
            title: l10n.projectNameSolutions,
            slug: 'solutions',
            heroImagePath: 'assets/images/projects/solutions.webp',
            intro: l10n.studySolIntro,
            summary: CaseStudyAtAGlance(
              slug: 'solutions',
              challenge: l10n.studySolChallenge,
              built: l10n.studySolBuilt,
              result: l10n.studySolResult,
              outcomesKey: keys.outcomesKey,
              demoLabel: l10n.studyPhotoDemo,
              demoKey: keys.archKey,
              isDesktop: isDesktop,
            ),
            techStack: const [
              'Flutter',
              'Camera Engine',
              'AWS S3',
              'REST APIs',
              'Design System',
              'Isolate Compression',
              'Real-Time Feeds',
            ],
            company: 'Solutions Now IT',
            websiteUrl: 'https://itsolutions-now.com',
            linkedinUrl: 'https://www.linkedin.com/company/solutionsnowit',
            isDesktop: isDesktop,
          ),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(l10n.studySolProblem1),
                const SizedBox(height: AppSpacing.md),
                Prose(l10n.studySolProblem2),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: BulletList(items: [
              l10n.studySolRole1,
              l10n.studySolRole2,
              l10n.studySolRole3,
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          const InteractivePipelineTrace(StudyExample.photo),
          const SizedBox(height: AppSpacing.md),
          Prose(l10n.studySolArchIntro),
          const SizedBox(height: AppSpacing.lg),
          TechnicalChapter(
            title: l10n.studySolCh1Title,
            steps: [
              TechStep(
                layer: l10n.studySolCh1S1Layer,
                title: l10n.studySolCh1S1Title,
                body: l10n.studySolCh1S1Body,
              ),
              TechStep(
                layer: l10n.studySolCh1S2Layer,
                title: l10n.studySolCh1S2Title,
                body: l10n.studySolCh1S2Body,
              ),
              TechStep(
                layer: l10n.studySolCh1S3Layer,
                title: l10n.studySolCh1S3Title,
                body: l10n.studySolCh1S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studySolCh2Title,
            steps: [
              TechStep(
                layer: l10n.studySolCh2S1Layer,
                title: l10n.studySolCh2S1Title,
                body: l10n.studySolCh2S1Body,
              ),
              TechStep(
                layer: l10n.studySolCh2S2Layer,
                title: l10n.studySolCh2S2Title,
                body: l10n.studySolCh2S2Body,
              ),
              TechStep(
                layer: l10n.studySolCh2S3Layer,
                title: l10n.studySolCh2S3Title,
                body: l10n.studySolCh2S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studySolCh3Title,
            steps: [
              TechStep(
                layer: l10n.studySolCh3S1Layer,
                title: l10n.studySolCh3S1Title,
                body: l10n.studySolCh3S1Body,
              ),
              TechStep(
                layer: l10n.studySolCh3S2Layer,
                title: l10n.studySolCh3S2Title,
                body: l10n.studySolCh3S2Body,
              ),
              TechStep(
                layer: l10n.studySolCh3S3Layer,
                title: l10n.studySolCh3S3Title,
                body: l10n.studySolCh3S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                l10n.studySolOutcome1,
                l10n.studySolOutcome2,
                l10n.studySolOutcome3,
                l10n.studySolOutcome4,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.lessonsKey,
            title: l10n.studyLessons,
            child: Prose(
              l10n.studySolLesson,
              emphasis: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const CaseStudyFooterCta(slug: 'solutions'),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'solutions',
            isDesktop: isDesktop,
          ),
        ];
      },
    );
  }
}
