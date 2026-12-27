import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/projects/presentation/widgets/pipeline_topology_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on FAIS's M-Commerce & Media-Streaming Clients.
/// Full-screen scrollable narrative matching the NatHealth case-study pattern.
class FaisCaseStudy extends StatelessWidget {
  const FaisCaseStudy({super.key});

  static const String routePath = '/work/fais';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'fais',
      appBarTitle: l10n.studyCaseStudy('FAIS'),
      shareTitle: 'M-Commerce & Media-Streaming Clients',
      sliversBuilder: (context, keys, isDesktop) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return [
          CaseStudyMasthead(
            chapter: '04',
            rolePeriod: '${l10n.studyRoleMobileDev}, 2021',
            title: 'M-Commerce & Media-Streaming Clients',
            slug: 'fais',
            heroImagePath: 'assets/images/projects/fais.webp',
            intro: l10n.studyFaisIntro,
            summary: CaseStudyAtAGlance(
              slug: 'fais',
              challenge: l10n.studyFaisChallenge,
              built: l10n.studyFaisBuilt,
              result: l10n.studyFaisResult,
              outcomesKey: keys.outcomesKey,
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
            websiteUrl: 'http://www.fuais.com/',
            linkedinUrl: 'https://www.linkedin.com/company/futureadvnced',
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
                  'At Future Advanced Internet Solutions (FAIS), a connection drop during '
                  'checkout could leave shoppers unsure whether payment had gone through. '
                  'Some tried again and risked a duplicate charge. Others abandoned their '
                  'carts.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'The fitness app had a different interruption problem. Android battery '
                  'savers could stop audio in the background, and changing mobile '
                  'bandwidth made workout videos stutter. Playback needed to survive '
                  'both.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I connected Flutter and native Android screens to the checkout APIs and '
                  'made payment retries safe with idempotency keys.',
              'I built the adaptive media buffer and managed playback through an Android '
                  'foreground service.',
              'I traced production failures using crash reports, network timings and '
                  'playback data.',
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
              project: context.read<ProjectRepository>().getProjectByIndex(3)!,
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Checkout saves each state change in local SQL so an interrupted order can '
            'resume. For playback, Flutter talks to native Android audio and video APIs'
            ' over platform channels. The buffer adapts as network speed changes.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const TechnicalChapter(
            title: 'Transactional checkout funnel & idempotency',
            steps: [
              TechStep(
                layer: 'Integrity',
                title: 'Client-generated idempotency keys',
                body:
                    'Assigned unique cryptographically secure UUID transaction tokens to every payment submission. Retried requests following network timeouts carried identical tokens, allowing backend gateways to recognize replays and prevent double-charging.',
              ),
              TechStep(
                layer: 'State machine',
                title: 'Predictable checkout navigation',
                body:
                    'Structured checkout steps (Cart › Delivery › Payment Gateway › Order Confirmation) as a strict finite state machine. Impossible state transitions and accidental back-navigation during payment processing were blocked defensively.',
              ),
              TechStep(
                layer: 'Persistence',
                title: 'Orders staged locally first',
                body:
                    'Staged cart and order payloads in local SQLite storage before initiating network requests. If the app process was interrupted mid-funnel, the checkout session recovered without losing the order.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const TechnicalChapter(
            title: 'Media streaming that keeps playing',
            steps: [
              TechStep(
                layer: 'Lifecycle',
                title: 'Foreground service & audio focus',
                body:
                    'Implemented native Android foreground services with persistent playback notifications and system audio-focus listeners. Media streaming continued uninterrupted when users locked their screens or switched apps.',
              ),
              TechStep(
                layer: 'Buffering',
                title: 'Adaptive buffering',
                body:
                    'Constructed a predictive buffer controller that adjusted audio and video cache horizons dynamically based on moving-average network throughput, eliminating stutter on intermittent connections.',
              ),
              TechStep(
                layer: 'Telemetry',
                title: 'Playback quality telemetry',
                body:
                    'Monitored buffer underrun occurrences, playback start latencies, and stream bitrates to identify ISP peering bottlenecks and optimize CDN distribution rules.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const TechnicalChapter(
            title: 'Data-driven triage & resolution',
            steps: [
              TechStep(
                layer: 'Monitoring',
                title: 'Network interceptors',
                body:
                    'Wired network interceptors logging response latencies, payload sizes, and HTTP status codes, flagging degrading endpoints before user reports arrived.',
              ),
              TechStep(
                layer: 'Triage',
                title: 'Root-cause diagnosis',
                body:
                    'Correlated client crash reports with server access logs to pinpoint edge-case serialization anomalies in legacy backend microservices.',
              ),
              TechStep(
                layer: 'Efficiency',
                title: 'Faster JSON parsing',
                body:
                    'Refactored catalog models to use lazy JSON decoding and selective deserialization, slashing memory footprint during large search result page loads.',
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
            child: const Prose(
              'A lost response can look like a failed payment even after the order goes '
              'through. Saving the order locally and reusing its key lets a shopper retry'
              ' safely.',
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
