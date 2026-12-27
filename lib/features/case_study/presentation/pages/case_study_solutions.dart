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
            summary: CaseStudyAtAGlance(
              slug: 'solutions',
              challenge: l10n.studySolChallenge,
              built: l10n.studySolBuilt,
              result: l10n.studySolResult,
              outcomesKey: keys.outcomesKey,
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
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(
                  'At Solutions Now IT, we were preparing two apps for launch. On mid-'
                  'range phones, capturing high-resolution stories stalled the interface. '
                  'Uploading several images at once could exhaust the available memory '
                  'and crash the app.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'The loyalty app had to scan barcodes, validate coupons securely and '
                  'switch between merchant brands in real time. Those interactions needed '
                  'to work across a mix of tablets and phones.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I built the camera preview, flash controls and direct multipart uploads to'
                  ' S3.',
              'I moved compression and EXIF removal to background Dart isolates to keep '
                  'capture responsive.',
              'I built shared Flutter components that switch merchant branding and light '
                  'or dark themes at runtime.',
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
              project: context.read<ProjectRepository>().getProjectByIndex(2)!,
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'The camera sends raw frames through a platform channel. Background '
            'isolates resize, watermark and encode images while the interface stays '
            'responsive. In the loyalty app, only the widgets that use a changed brand '
            'token need to rebuild.',
          ),
          const SizedBox(height: AppSpacing.lg),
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
          const SizedBox(height: AppSpacing.sm),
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
          const SizedBox(height: AppSpacing.sm),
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
            child: const Prose(
              'A fast camera preview means little if saving a photo freezes the screen. '
              'Moving image processing off the main thread kept the next interaction '
              'responsive.',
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
