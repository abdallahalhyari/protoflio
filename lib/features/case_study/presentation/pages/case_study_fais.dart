import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on FuAIS's M-Commerce & Media-Streaming Clients.
/// Full-screen scrollable narrative matching the NatHealth case-study pattern.
class FaisCaseStudy extends StatelessWidget {
  const FaisCaseStudy({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'fais',
      appBarTitle: l10n.studyCaseStudy('FuAIS'),
      shareTitle: l10n.projectNameFais,
      sliversBuilder: (context, keys, isDesktop) {
        return [
          CaseStudyMasthead(
            chapter: '04',
            rolePeriod: '${l10n.studyRoleMobileDev}, 2021',
            title: l10n.projectNameFais,
            slug: 'fais',
            heroImagePath: 'assets/images/projects/fais.webp',
            intro: l10n.studyFaisIntro,
            summary: CaseStudyAtAGlance(
              slug: 'fais',
              challenge: l10n.studyFaisChallenge,
              built: l10n.studyFaisBuilt,
              result: l10n.studyFaisResult,
              outcomesKey: keys.outcomesKey,
              demoLabel: l10n.studyOrderDemo,
              demoKey: keys.archKey,
              isDesktop: isDesktop,
            ),
            techStack: const [
              'Flutter',
              'Android (Kotlin/Java)',
              'REST APIs',
              'SQL Database',
              'Media Streaming',
              'Payment Gateways',
              'Idempotency',
            ],
            company: 'Future Advanced Internet Solutions',
            linkedinUrl: 'https://www.linkedin.com/company/futureadvnced',
            isDesktop: isDesktop,
          ),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(l10n.studyFaisProblem1),
                const SizedBox(height: AppSpacing.md),
                Prose(l10n.studyFaisProblem2),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: BulletList(items: [
              l10n.studyFaisRole1,
              l10n.studyFaisRole2,
              l10n.studyFaisRole3,
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          const InteractivePipelineTrace(StudyExample.order),
          const SizedBox(height: AppSpacing.md),
          Prose(l10n.studyFaisArchIntro),
          const SizedBox(height: AppSpacing.lg),
          TechnicalChapter(
            title: l10n.studyFaisCh1Title,
            steps: [
              TechStep(
                layer: l10n.studyFaisCh1S1Layer,
                title: l10n.studyFaisCh1S1Title,
                body: l10n.studyFaisCh1S1Body,
              ),
              TechStep(
                layer: l10n.studyFaisCh1S2Layer,
                title: l10n.studyFaisCh1S2Title,
                body: l10n.studyFaisCh1S2Body,
              ),
              TechStep(
                layer: l10n.studyFaisCh1S3Layer,
                title: l10n.studyFaisCh1S3Title,
                body: l10n.studyFaisCh1S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studyFaisCh2Title,
            steps: [
              TechStep(
                layer: l10n.studyFaisCh2S1Layer,
                title: l10n.studyFaisCh2S1Title,
                body: l10n.studyFaisCh2S1Body,
              ),
              TechStep(
                layer: l10n.studyFaisCh2S2Layer,
                title: l10n.studyFaisCh2S2Title,
                body: l10n.studyFaisCh2S2Body,
              ),
              TechStep(
                layer: l10n.studyFaisCh2S3Layer,
                title: l10n.studyFaisCh2S3Title,
                body: l10n.studyFaisCh2S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studyFaisCh3Title,
            steps: [
              TechStep(
                layer: l10n.studyFaisCh3S1Layer,
                title: l10n.studyFaisCh3S1Title,
                body: l10n.studyFaisCh3S1Body,
              ),
              TechStep(
                layer: l10n.studyFaisCh3S2Layer,
                title: l10n.studyFaisCh3S2Title,
                body: l10n.studyFaisCh3S2Body,
              ),
              TechStep(
                layer: l10n.studyFaisCh3S3Layer,
                title: l10n.studyFaisCh3S3Title,
                body: l10n.studyFaisCh3S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                l10n.studyFaisOutcome1,
                l10n.studyFaisOutcome2,
                l10n.studyFaisOutcome3,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.lessonsKey,
            title: l10n.studyLessons,
            child: Prose(
              l10n.studyFaisLesson,
              emphasis: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const CaseStudyFooterCta(slug: 'fais'),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'fais',
            isDesktop: isDesktop,
          ),
        ];
      },
    );
  }
}
