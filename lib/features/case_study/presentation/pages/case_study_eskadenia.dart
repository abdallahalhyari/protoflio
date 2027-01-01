import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on ESKADENIA Software's E-Learning & Healthcare
/// Enterprise Suite.
/// Full-screen scrollable narrative matching the NatHealth case-study pattern.
class EskadeniaCaseStudy extends StatelessWidget {
  const EskadeniaCaseStudy({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'eskadenia',
      appBarTitle: l10n.studyCaseStudy('ESKADENIA'),
      shareTitle: l10n.projectNameEskadenia,
      sliversBuilder: (context, keys, isDesktop) {
        return [
          CaseStudyMasthead(
            chapter: '02',
            rolePeriod: '${l10n.studyRoleFlutterDev}, 2022–2024',
            title: l10n.projectNameEskadenia,
            slug: 'eskadenia',
            heroImagePath: 'assets/images/projects/eskadenia.webp',
            intro: l10n.studyEskIntro,
            summary: CaseStudyAtAGlance(
              slug: 'eskadenia',
              challenge: l10n.studyEskChallenge,
              built: l10n.studyEskBuilt,
              result: l10n.studyEskResult,
              outcomesKey: keys.outcomesKey,
              demoLabel: l10n.studyRecordDemo,
              demoKey: keys.archKey,
              isDesktop: isDesktop,
            ),
            techStack: const [
              'Flutter',
              'Dart',
              'MVVM Architecture',
              'REST APIs',
              'SQL Server',
              'DevTools Profiling',
              'Modular Packages',
              'Clean Repository',
            ],
            company: 'ESKADENIA Software',
            websiteUrl: 'https://www.eskadenia.com',
            linkedinUrl: 'https://www.linkedin.com/company/eskadenia-software',
            isDesktop: isDesktop,
          ),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(l10n.studyEskProblem1),
                const SizedBox(height: AppSpacing.md),
                Prose(l10n.studyEskProblem2),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: BulletList(items: [
              l10n.studyEskRole1,
              l10n.studyEskRole2,
              l10n.studyEskRole3,
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          const InteractivePipelineTrace(StudyExample.record),
          const SizedBox(height: AppSpacing.md),
          Prose(l10n.studyEskArchIntro),
          const SizedBox(height: AppSpacing.lg),
          TechnicalChapter(
            title: l10n.studyEskCh1Title,
            steps: [
              TechStep(
                layer: l10n.studyEskCh1S1Layer,
                title: l10n.studyEskCh1S1Title,
                body: l10n.studyEskCh1S1Body,
              ),
              TechStep(
                layer: l10n.studyEskCh1S2Layer,
                title: l10n.studyEskCh1S2Title,
                body: l10n.studyEskCh1S2Body,
              ),
              TechStep(
                layer: l10n.studyEskCh1S3Layer,
                title: l10n.studyEskCh1S3Title,
                body: l10n.studyEskCh1S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studyEskCh2Title,
            steps: [
              TechStep(
                layer: l10n.studyEskCh2S1Layer,
                title: l10n.studyEskCh2S1Title,
                body: l10n.studyEskCh2S1Body,
              ),
              TechStep(
                layer: l10n.studyEskCh2S2Layer,
                title: l10n.studyEskCh2S2Title,
                body: l10n.studyEskCh2S2Body,
              ),
              TechStep(
                layer: l10n.studyEskCh2S3Layer,
                title: l10n.studyEskCh2S3Title,
                body: l10n.studyEskCh2S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TechnicalChapter(
            title: l10n.studyEskCh3Title,
            steps: [
              TechStep(
                layer: l10n.studyEskCh3S1Layer,
                title: l10n.studyEskCh3S1Title,
                body: l10n.studyEskCh3S1Body,
              ),
              TechStep(
                layer: l10n.studyEskCh3S2Layer,
                title: l10n.studyEskCh3S2Title,
                body: l10n.studyEskCh3S2Body,
              ),
              TechStep(
                layer: l10n.studyEskCh3S3Layer,
                title: l10n.studyEskCh3S3Title,
                body: l10n.studyEskCh3S3Body,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                l10n.studyEskOutcome1,
                l10n.studyEskOutcome2,
                l10n.studyEskOutcome4,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.lessonsKey,
            title: l10n.studyLessons,
            child: Prose(
              l10n.studyEskLesson,
              emphasis: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const CaseStudyFooterCta(slug: 'eskadenia'),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'eskadenia',
            isDesktop: isDesktop,
          ),
        ];
      },
    );
  }
}
