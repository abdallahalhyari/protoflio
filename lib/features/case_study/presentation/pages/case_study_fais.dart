import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/projects/presentation/widgets/pipeline_topology_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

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
          _Masthead(isDesktop: isDesktop),
          const SizedBox(height: AppSpacing.xl),
          CaseStudyAtAGlance(
            slug: 'fais',
            challenge: l10n.studyFaisChallenge,
            built: l10n.studyFaisBuilt,
            result: l10n.studyFaisResult,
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
            'At Future Advanced Internet Solutions (FAIS), our engineering '
            'squads built high-concurrency commercial m-commerce platforms and '
            'on-demand media-streaming fitness applications for regional clients. '
            'The primary vulnerability in the m-commerce platform was payment-funnel '
            'fragility: users on volatile cellular connections frequently experienced '
            'drops during checkout handshakes, leading to duplicate transaction attempts, '
            'unconfirmed authorizations, and elevated cart abandonment.',
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Simultaneously, the media-streaming client required continuous audio playback '
            'and video workout streaming that resisted background termination by aggressive '
            'Android OEM battery savers, while dynamically adapting buffer sizes to '
            'prevent playback stutter across erratic cellular networks.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.roleKey,
            child: ChapterHeading(l10n.studyRole),
          ),
          const SizedBox(height: AppSpacing.md),
          const BulletList(items: [
            'Mobile developer across Flutter and native Android (Kotlin/Java), coordinating end-to-end frontend-to-backend API integrations and checkout reliability.',
            'Built the checkout flow around client-side idempotency keys and state reconciliation, so a retried payment cannot charge a customer twice.',
            'Architected the media streaming buffer manager and native Android foreground service lifecycle for uninterrupted playback.',
            'Analyzed production telemetry, error crash logs, and network latency metrics to diagnose and resolve critical live runtime bottlenecks.',
          ]),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture),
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
            'Service-oriented client architecture prioritizing transactional '
            'atomicity and defensive I/O. The checkout engine operates as an explicit '
            'finite state machine with local SQL persistence, guaranteeing that '
            'in-flight cart operations can resume safely after unexpected terminations. '
            'The streaming subsystem interfaces with native Android audio/video framework '
            'APIs via platform channels, wrapped in adaptive buffer controllers that '
            'respond to network throughput shifts.',
          ),
          const SizedBox(height: AppSpacing.xxl),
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
          const SizedBox(height: AppSpacing.xxl),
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
          const SizedBox(height: AppSpacing.xxl),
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
          KeyedSubtree(
            key: keys.outcomesKey,
            child: ChapterHeading(l10n.studyOutcomes),
          ),
          const SizedBox(height: AppSpacing.md),
          // No measured figures for this role, so the outcomes are stated
          // plainly rather than led by numbers.
          OutcomeNotes(
            items: [
              l10n.studyFaisOutcome1,
              l10n.studyFaisOutcome2,
              l10n.studyFaisOutcome3,
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.lessonsKey,
            child: ChapterHeading(l10n.studyLessons),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'In commerce and streaming apps an unreliable network is the normal case, '
            'not the exception. Treat every request as one that may fail or arrive '
            'twice: idempotency keys, explicit checkout states and orders saved on the '
            'phone first turn a flaky connection into a retry instead of a lost sale.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'fais',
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
                  isPill: true,
                  onPressed: () {
                    Analytics.event('case_study_cta',
                        params: {'study': 'fais', 'cta': 'back'});
                    Navigator.of(context).maybePop();
                  },
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Analytics.event('case_study_cta',
                        params: {'study': 'fais', 'cta': 'contact'});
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
                    shape: const StadiumBorder(),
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
              '${l10n.studyRoleMobileDev}, 2021',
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
          'M-Commerce & Media-Streaming Clients',
          style: TextStyle(
            fontFamily: AppTypography.displayFont,
            fontSize: isDesktop ? AppTypography.hero : AppTypography.display,
            fontWeight: FontWeight.w900,
            height: 1.05,
            color: scheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          height: isDesktop ? 180 : 130,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.darkNight,
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: AppElevation.floating(context.isDarkMode),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: context.glassBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Hero(
            tag: 'project_hero_fais',
            child: RetryingAssetImage(
              'assets/images/projects/fais.webp',
              fit: BoxFit.cover,
              cacheWidth: 1200,
              excludeFromSemantics: true,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.studyFaisIntro,
          style: TextStyle(
            fontSize: AppTypography.lead,
            height: 1.55,
            color: scheme.onSurface.withValues(alpha: 0.85),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final tech in const [
              'Flutter',
              'Android (Kotlin/Java)',
              'REST APIs',
              'SQL Database',
              'Media Streaming',
              'Payment Gateways',
              'Idempotency',
            ])
              EditorialChip(
                label: tech,
                tone: ChipTone.neutral,
                variant: ChipVariant.outline,
              ),
          ],
        ),
        const CaseStudyCorporateHeader(
          company: 'Future Advanced Internet Solutions',
          websiteUrl: 'http://www.fuais.com/',
          linkedinUrl: 'https://www.linkedin.com/company/futureadvnced',
          slug: 'fais',
          title: 'M-Commerce & Media-Streaming Clients',
        ),
      ],
    );
  }
}
