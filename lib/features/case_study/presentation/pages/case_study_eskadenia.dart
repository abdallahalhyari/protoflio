import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/projects/presentation/widgets/pipeline_topology_diagram.dart';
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
        final isDark = Theme.of(context).brightness == Brightness.dark;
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
                  'Staff in hospitals and clinics saw patient records stutter as they '
                  'scrolled. On older tablets, rising memory use could crash the app '
                  'during a long shift. University staff faced similar delays when '
                  'opening large rosters.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'Across ESKADENIA’s healthcare and education apps in the MENA region, '
                  'screens depended directly on SQL models. Widgets handled business '
                  'rules, and network responses lacked consistent schemas. A change to '
                  'shared logic could break unrelated features.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I led the Flutter refactor for healthcare and education, moving one '
                  'feature at a time so teams could keep shipping updates.',
              'I used Flutter DevTools and Android Profiler to trace memory growth, '
                  'widget rebuilds and slow GPU rendering.',
              'I split the app into feature packages with MVVM views, cached repositories'
                  ' and typed responses.',
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
          ),
          const SizedBox(height: AppSpacing.md),
          EnglishContent(
            child: PipelineTopologyDiagram(
              project: context.read<ProjectRepository>().getProjectByIndex(1)!,
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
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
                body:
                    'Profiled the legacy monolithic codebase to map circular dependencies, shared static singletons, and leaky UI state. Identified core domain boundaries between clinical operations (HIS, Pharmacy, Radiology) and administrative flows.',
              ),
              TechStep(
                layer: 'Decoupling',
                title: 'One package per feature',
                body:
                    'Extracted monolithic modules into standalone Dart/Flutter packages with explicitly defined public API boundaries. Common logic (networking, auth, theme tokens, storage) was abstracted into a shared enterprise foundation package.',
              ),
              TechStep(
                layer: 'Injection',
                title: 'Service locator & repositories',
                body:
                    'Implemented lightweight dependency injection isolating concrete REST consumers from business logic. Feature squads could develop, mock, and unit-test modules independently without running full application builds.',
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
                body:
                    'Replaced naive nested list builders with customized CustomScrollView and SliverList implementations. Roster items, laboratory test cards, and course catalogs allocate only visible elements, maintaining a fixed memory envelope regardless of roster size.',
              ),
              TechStep(
                layer: 'Cache',
                title: 'Two-level cache & duplicate queries',
                body:
                    'An in-memory LRU cache backed by indexed local SQLite storage. Repeated lookups for doctor rosters, medication formularies, and student grades come from the cache without redundant network roundtrips.',
              ),
              TechStep(
                layer: 'Raster',
                title: 'Cheaper painting & clipping',
                body:
                    'Eliminated expensive saveLayer triggers caused by unnecessary Opacity and ClipRRect wrappers on data tables. Cached static table headers with RepaintBoundary, locking continuous 60 FPS scrolling on data-dense hospital screens.',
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
                body:
                    'Standardized HTTP client pipelines with automated token refresh, transparent timeout envelopes, and exponential backoff retry policies for intermittent hospital Wi-Fi zones.',
              ),
              TechStep(
                layer: 'Validation',
                title: 'Typed API contracts',
                body:
                    'Eliminated dynamic type casting by generating immutable Dart models with runtime validation. Invalid API responses fail fast at the network boundary rather than causing unhandled null pointer exceptions in UI trees.',
              ),
              TechStep(
                layer: 'Diagnostics',
                title: 'Crash reporting & logging',
                body:
                    'Integrated structured error reporting with breadcrumb logging across clinical shifts, enabling the engineering squad to diagnose and resolve production anomalies before users encounter disruptions.',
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
