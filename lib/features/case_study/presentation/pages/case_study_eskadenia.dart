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

  static const String routePath = '/work/eskadenia';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'eskadenia',
      appBarTitle: l10n.studyCaseStudy('ESKADENIA'),
      shareTitle: 'E-Learning & Healthcare Enterprise Suite',
      sliversBuilder: (context, keys, isDesktop) {
        return [
          CaseStudyMasthead(
            chapter: '02',
            rolePeriod: '${l10n.studyRoleFlutterDev}, 2022–2024',
            title: 'E-Learning & Healthcare Enterprise Suite',
            slug: 'eskadenia',
            heroImagePath: 'assets/images/projects/eskadenia.webp',
            intro: l10n.studyEskIntro,
            summary: CaseStudyAtAGlance(
              slug: 'eskadenia',
              challenge: l10n.studyEskChallenge,
              built: l10n.studyEskBuilt,
              result: l10n.studyEskResult,
              outcomesKey: keys.outcomesKey,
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
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(
                  'A clinician opening a lab result and a university '
                  'administrator checking a class list faced the same delay. '
                  'Long lists stuttered as they scrolled. On older ward '
                  'tablets, memory use could build up until the app crashed.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'In the existing Flutter apps, screens depended directly on '
                  'database models. A change to a shared data format could '
                  'break an unrelated screen. We needed to replace those '
                  'dependencies while the apps stayed in use.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I led the Flutter refactor across hospital, clinic, '
                  'laboratory, radiology and pharmacy screens, as well as '
                  'school, university and training centre apps.',
              'I used Flutter DevTools and Android Profiler to find memory '
                  'growth and unnecessary redraws on ward tablets.',
              'I moved one feature at a time into a separate package with a '
                  'view model, typed API responses and a cache. Teams could '
                  'keep releasing updates during the migration.',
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
          const Prose(
            'Views listen to their view models through streams and ValueNotifiers. A '
            'repository handles each request, reading from the local cache or calling a'
            ' REST service. A service locator lets tests swap in a fake repository '
            'without changing the screen.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const TechnicalChapter(
            title: 'Modular package extraction',
            steps: [
              TechStep(
                layer: 'Audit',
                title: 'Mapping the dependencies',
                body: 'I mapped circular dependencies and shared state before '
                    'separating clinical features such as pharmacy and '
                    'radiology from administrative screens.',
              ),
              TechStep(
                layer: 'Decoupling',
                title: 'One package per feature',
                body: 'Each feature became a Dart package with a small public '
                    'interface. A shared package handled authentication, '
                    'networking, styling and storage.',
              ),
              TechStep(
                layer: 'Injection',
                title: 'Service locator & repositories',
                body: 'I put the REST client behind a repository. Tests could '
                    'substitute a fake repository and run a single feature '
                    'without starting the entire app.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const TechnicalChapter(
            title: 'Rendering dense screens',
            steps: [
              TechStep(
                layer: 'Viewport',
                title: 'Custom slivers & lazy loading',
                body: 'I replaced nested lists with CustomScrollView and '
                    'SliverList. A long roster, a set of lab results or a '
                    'course catalogue builds rows as they enter the viewport.',
              ),
              TechStep(
                layer: 'Cache',
                title: 'Two-level cache & duplicate queries',
                body: 'The app checks a small in-memory cache first, then an '
                    'indexed SQLite store. Repeat lookups for doctors, '
                    'medicines and grades avoid an extra network request.',
              ),
              TechStep(
                layer: 'Raster',
                title: 'Cheaper painting & clipping',
                body: 'I removed unnecessary opacity and clipping layers. A '
                    'RepaintBoundary keeps static headers out of the work '
                    'needed for each scroll frame. Dense hospital tables '
                    'maintained 60 FPS.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const TechnicalChapter(
            title: 'Error handling',
            steps: [
              TechStep(
                layer: 'Network',
                title: 'Network interceptors',
                body: 'I added timeouts, token refresh and retries with '
                    'increasing delays to handle unreliable Wi-Fi on hospital '
                    'wards.',
              ),
              TechStep(
                layer: 'Validation',
                title: 'Typed API contracts',
                body:
                    'Generated Dart models validate responses before they reach '
                    'the screen. The repository can report an invalid field '
                    'without the view failing during rendering.',
              ),
              TechStep(
                layer: 'Diagnostics',
                title: 'Crash reporting & logging',
                body:
                    'Crash reports include the sequence of events leading up to '
                    'a failure. That gave us a way to investigate issues that '
                    'appeared only after hours of use.',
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
            child: const Prose(
              'When a hospital runs on your software, the release plan is part of the '
              'design. Moving one module at a time let us check performance and catch '
              'regressions while staff kept working.',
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
