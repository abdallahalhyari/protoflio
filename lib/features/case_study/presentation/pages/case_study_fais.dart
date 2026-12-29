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

  static const String routePath = '/work/fais';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'fais',
      appBarTitle: l10n.studyCaseStudy('FuAIS'),
      shareTitle: 'M-Commerce & Media-Streaming Clients',
      sliversBuilder: (context, keys, isDesktop) {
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
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(
                  'At Future Advanced Internet Solutions (FuAIS), a shopper '
                  'could pay successfully and lose the connection before the '
                  'confirmation appeared. Retrying risked a second charge. '
                  'Leaving the app could mean starting over.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'For someone following a workout, locking the phone could '
                  'stop the audio. A sudden drop in network speed could also '
                  'stall the video mid-exercise.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I connected Flutter and native Android checkout screens to '
                  'the payment APIs. I saved each order locally and reused its '
                  'payment key on retries.',
              'I built WebRTC streaming features for the fitness app, '
                  'adapted buffering to network speed and used an Android '
                  'foreground service for playback.',
              'I matched crash reports with server logs and playback '
                  'timings to find failures that only appeared in production.',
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
                body: 'The app generates a UUID for each new payment. If the '
                    'response times out, the retry carries the original UUID so '
                    'the server can recognize the same payment.',
              ),
              TechStep(
                layer: 'State machine',
                title: 'Predictable checkout navigation',
                body: 'I modeled cart, delivery, payment and confirmation as '
                    'separate states. While a payment is pending, navigation '
                    'cannot accidentally start another payment.',
              ),
              TechStep(
                layer: 'Persistence',
                title: 'Orders staged locally first',
                body:
                    'The app saves the cart and order in SQLite before making a '
                    'request. If Android stops the process, checkout can resume '
                    'with the same order.',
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
                body: 'I used a foreground service, playback notification and '
                    'audio-focus listener to keep audio playing when someone '
                    'switched apps or locked the phone.',
              ),
              TechStep(
                layer: 'Buffering',
                title: 'Adaptive buffering',
                body: 'The player estimates connection speed from recent '
                    'transfers. It adjusts the audio and video buffers as '
                    'throughput changes to avoid pauses.',
              ),
              TechStep(
                layer: 'Telemetry',
                title: 'Playback quality telemetry',
                body: 'I tracked playback start time, bitrate and buffer '
                    'underruns. Those measurements helped isolate network '
                    'bottlenecks and tune content delivery.',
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
                    'I recorded response times, payload sizes and status codes '
                    'to find slow endpoints before customers reported them.',
              ),
              TechStep(
                layer: 'Triage',
                title: 'Root-cause diagnosis',
                body: 'I matched crash reports with server logs to find cases '
                    'where the app and older services interpreted the same '
                    'response differently.',
              ),
              TechStep(
                layer: 'Efficiency',
                title: 'Faster JSON parsing',
                body:
                    'I decoded catalogue fields only as the screen needed them. '
                    'Large search results used less memory.',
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
