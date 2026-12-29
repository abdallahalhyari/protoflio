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

  static const String routePath = '/work/solutions';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'solutions',
      appBarTitle: l10n.studyCaseStudy('Solutions Now'),
      shareTitle: 'Loyalty Rewards & Ephemeral Social Media Apps',
      sliversBuilder: (context, keys, isDesktop) {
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
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(
                  'A shopper presents a voucher at the register. The cashier '
                  'needs to scan it and confirm it is valid, even when store '
                  'reception is poor. Different merchants also need their own '
                  'branding on phones and tablets.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'The second app had a different bottleneck. Capturing a story '
                  'could freeze the preview on a mid-range phone. Uploading '
                  'several high-resolution photos together could exhaust '
                  'memory. Both apps had to launch on schedule.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I built barcode and QR scanning for vouchers and cached '
                  'rewards in encrypted storage for use when coverage dropped.',
              'I built the camera preview and flash controls, moved '
                  'compression and metadata cleanup off the main thread, and '
                  'added resumable uploads to S3.',
              'I created shared Flutter controls and typed REST models. '
                  'Merchants could change their branding without rebuilding the '
                  'app.',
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
                    'I connected the preview to the camera controller and added '
                    'tap-to-focus, exposure lock and flash controls for '
                    'low-light recording.',
              ),
              TechStep(
                layer: 'Isolates',
                title: 'Encoding in a background isolate',
                body:
                    'A Dart isolate corrects orientation, resizes the image and '
                    'encodes it as JPEG. The camera screen stays responsive '
                    'while that work runs.',
              ),
              TechStep(
                layer: 'Upload',
                title: 'Direct S3 multipart uploads',
                body: 'The app uploads images directly to S3 in parts using '
                    'presigned URLs. A dropped connection only interrupts the '
                    'unfinished parts.',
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
                    'The merchant configuration supplies colors, type sizes and '
                    'corner radii at runtime. Only components affected by a '
                    'change need to rebuild.',
              ),
              TechStep(
                layer: 'Barcode',
                title: 'Barcode & QR scanning',
                body:
                    'The camera reads the voucher code and checks its checksum '
                    'locally. Cashiers could scan and redeem a voucher in under '
                    '300 milliseconds.',
              ),
              TechStep(
                layer: 'Cache',
                title: 'Offline coupon storage',
                body: 'The app stores earned rewards and barcode tokens in '
                    'encrypted local storage so redemption can continue when a '
                    'store loses coverage.',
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
                body: 'I limited how many images the feed keeps in memory and '
                    'built story cards as they entered the viewport.',
              ),
              TechStep(
                layer: 'Animation',
                title: 'Gesture feedback',
                body:
                    'Short animations and haptic feedback confirm when someone '
                    'redeems a voucher, likes a story or flips a reward card.',
              ),
              TechStep(
                layer: 'Governance',
                title: 'Shared component library',
                body: 'Both teams used the same buttons, inputs, sheets and '
                    'notifications. We could ship a fix once and use it in both '
                    'apps.',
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
