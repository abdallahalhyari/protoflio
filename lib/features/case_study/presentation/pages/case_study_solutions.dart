import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/projects/presentation/widgets/pipeline_topology_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on Solutions Now IT's Loyalty Rewards & Ephemeral Social
/// Media Client Apps.
/// Full-screen scrollable narrative matching the NatHealth case-study pattern.
class SolutionsCaseStudy extends StatelessWidget {
  const SolutionsCaseStudy({super.key});

  static const String routePath = '/work/solutions';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'solutions',
      appBarTitle: l10n.studyCaseStudy('Solutions Now'),
      shareTitle: 'Loyalty Rewards & Ephemeral Social Media Apps',
      sliversBuilder: (context, keys, isDesktop) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return [
          CaseStudyMasthead(
            chapter: '03',
            rolePeriod: '${l10n.studyRoleMobileDev}, 2021–2022',
            title: 'Loyalty Rewards & Ephemeral Social Media Apps',
            slug: 'solutions',
            heroImagePath: 'assets/images/projects/solutions.webp',
            intro: l10n.studySolIntro,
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
          const SizedBox(height: AppSpacing.xl),
          CaseStudyAtAGlance(
            slug: 'solutions',
            challenge: l10n.studySolChallenge,
            built: l10n.studySolBuilt,
            result: l10n.studySolResult,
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
            'At Solutions Now IT, our engineering team delivered consumer-facing '
            'commercial mobile applications across two distinct domains: a high-engagement '
            'ephemeral social media sharing client and a multi-merchant loyalty rewards '
            'platform. The primary engineering bottleneck in the social media app was camera '
            'pipeline memory overhead: capturing high-resolution photos and video stories '
            'on mid-range devices caused severe main-thread UI jank, elevated memory pressure, '
            'and out-of-memory crashes during multi-image uploads.',
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Simultaneously, the loyalty rewards platform required real-time barcode '
            'scanning, secure coupon validation, and multi-tenant UI theme switching that '
            'needed to operate smoothly across fragmented merchant tablet and phone hardware.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.roleKey,
            child: ChapterHeading(l10n.studyRole),
          ),
          const SizedBox(height: AppSpacing.md),
          const BulletList(items: [
            'Mobile developer responsible for client app engineering, camera pipeline optimization, and multi-tenant UI design system implementation.',
            'Offloaded high-resolution image compression and EXIF metadata stripping to background Dart Isolates, restoring smooth UI responsiveness.',
            'Architected a modular multi-merchant design system with dynamic brand tokens, dark/light theme switching, and reusable widget libraries.',
            'Built the camera capture flow: hardware-accelerated preview, flash control and direct S3 multipart uploads.',
          ]),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture),
          ),
          const SizedBox(height: AppSpacing.md),
          EnglishContent(
            child: PipelineTopologyDiagram(
              project: context.read<ProjectRepository>().getProjectByIndex(2)!,
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Layered Clean Architecture enforcing clear boundary separation. '
            'The Camera Subsystem communicates with native device camera hardware '
            'via platform channels, passing raw byte buffers to dedicated background '
            'Dart Isolates for non-blocking JPEG encoding, resizing, and watermark '
            'compositing. The Loyalty Engine utilizes a token-driven Design System '
            'backed by reactive state, so switching a tenant\'s theme does not '
            'rebuild the root widget tree.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          const TechnicalChapter(
            title: 'Background isolate compression & camera pipeline',
            steps: [
              TechStep(
                layer: 'Camera',
                title: 'Hardware-accelerated camera',
                body:
                    'Wired low-level camera preview controllers with custom exposure locks, tap-to-focus indicators, and flash triggers optimized for low-light social story captures.',
              ),
              TechStep(
                layer: 'Isolates',
                title: 'Encoding in a background isolate',
                body:
                    'Offloaded heavy JPEG byte manipulation, image downsampling, and EXIF orientation normalization to isolated worker threads, keeping the main UI thread completely jank-free.',
              ),
              TechStep(
                layer: 'Upload',
                title: 'Direct S3 multipart uploads',
                body:
                    'Chunked background uploads straight to AWS S3 with presigned URLs, resuming automatically after a dropped connection.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          const TechnicalChapter(
            title: 'Multi-tenant design system & loyalty engine',
            steps: [
              TechStep(
                layer: 'Tokens',
                title: 'Per-tenant theme tokens',
                body:
                    'Constructed a flexible design system with runtime brand token injection (primary accents, typography scales, card radii), allowing merchant brands to skin the white-label app instantly.',
              ),
              TechStep(
                layer: 'Barcode',
                title: 'Barcode & QR scanning',
                body:
                    'Integrated real-time optical camera scanning with client-side checksum validation, enabling merchant cashiers to scan and redeem loyalty vouchers in under 300 milliseconds.',
              ),
              TechStep(
                layer: 'Cache',
                title: 'Offline coupon storage',
                body:
                    'Cached earned loyalty rewards and barcode tokens in encrypted local storage, permitting offline redemptions when store cellular coverage was degraded.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          const TechnicalChapter(
            title: 'Performance profiling & UI polish',
            steps: [
              TechStep(
                layer: 'Raster',
                title: 'Social feed virtualization',
                body:
                    'Implemented custom sliver list views with image memory caching horizons, preventing high-resolution story feeds from exceeding device RAM thresholds.',
              ),
              TechStep(
                layer: 'Animation',
                title: 'Gesture feedback',
                body:
                    'Designed subtle spring animations and haptic feedback triggers for voucher redemptions, story likes, and reward card flips.',
              ),
              TechStep(
                layer: 'Governance',
                title: 'Shared component library',
                body:
                    'Package-ified core UI components (buttons, input fields, modal sheets, toast alerts), accelerating feature delivery across both project teams.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.outcomesKey,
            child: ChapterHeading(l10n.studyOutcomes),
          ),
          const SizedBox(height: AppSpacing.md),
          OutcomeNotes(
            items: [
              l10n.studySolOutcome1,
              l10n.studySolOutcome2,
              l10n.studySolOutcome3,
              l10n.studySolOutcome4,
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.lessonsKey,
            child: ChapterHeading(l10n.studyLessons),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Media apps are judged by how responsive they feel. Image re-encoding, '
            'filtering or serialization on Flutter\'s main thread drops frames, so that '
            'work belongs in background isolates. A shared, token-driven design system '
            'kept the two apps consistent without slowing either one down.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'solutions',
            isDesktop: isDesktop,
          ),
          const SizedBox(height: AppSpacing.xxl),
          const CaseStudyFooterCta(slug: 'solutions'),
          const SizedBox(height: AppSpacing.xl),
        ];
      },
    );
  }
}
