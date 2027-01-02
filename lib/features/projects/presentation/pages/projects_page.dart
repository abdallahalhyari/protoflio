import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/projects/presentation/widgets/featured_demo_card.dart';
import 'package:profile/features/projects/presentation/widgets/interactive_project_card.dart';
import 'package:profile/features/projects/presentation/widgets/raqibjo_showcase_card.dart';
import 'package:profile/features/projects/presentation/widgets/work_gallery.dart';
import 'package:profile/features/projects/presentation/widgets/work_section_band.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';
import 'package:profile/shared/widgets/section_masthead.dart';

/// Selected engineering work: four shipped production case studies plus the
/// live Mizan ERP Flutter Web prototype.
///
/// On desktop viewports this renders as an equal-height 2x2 editorial gallery
/// followed by the interactive Mizan ERP showcase. On mobile and compact
/// viewports it stacks cleanly into one breathable column.
class ProjectsPage extends StatefulWidget {
  final bool isContinuousMobile;

  const ProjectsPage({
    super.key,
    this.isContinuousMobile = false,
  });

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// Below this content width the gallery falls back to a stacked column.
  static const double _galleryMinWidth = 660;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final scheme = Theme.of(context).colorScheme;
    final isDesktop = AppBreakpoints.isDesktop(context);
    final usesGallery = isDesktop ||
        (MediaQuery.sizeOf(context).width >= 720 &&
            MediaQuery.textScalerOf(context).scale(14) <= 21);
    final loc = AppLocalizations.of(context)!;
    final projects = context.read<ProjectRepository>().getProjects();
    final total = projects.length + 2;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionMasthead(
          chapter: isDesktop ? '01' : '02',
          title: loc.navWork,
          subtitle: usesGallery
              ? loc.workHeaderSubtitle
              : (projects.length > 1 ? loc.workSwipe : null),
          isDesktop: isDesktop,
        ),
        SizedBox(
            height: isDesktop ? AppSpacing.sectionContent : AppSpacing.smd),
        LayoutBuilder(
          builder: (context, constraints) {
            final useGallery = constraints.maxWidth >= _galleryMinWidth &&
                MediaQuery.textScalerOf(context).scale(14) <= 21;

            if (useGallery) {
              return WorkGallery(
                projects: projects,
                compact: !isDesktop,
                revealVisible: widget.isContinuousMobile ||
                    ContinuousDesktopScope.of(context) ||
                    PageActivity.isActiveOf(context),
              );
            }

            return Column(
              key: const Key('projects_list'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < total; i++) ...[
                  if (i > 0)
                    SizedBox(
                      height:
                          i == projects.length ? AppSpacing.xl : AppSpacing.lg,
                    ),
                  if (isDesktop && (i == 0 || i == projects.length))
                    WorkSectionBand(
                        label: i == 0
                            ? loc.workBandClientEyebrow
                            : loc.workBandIndependentEyebrow),
                  if (!isDesktop) ...[
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        if (i == 0 || i == projects.length)
                          WorkBandLabel(
                              label: i == 0
                                  ? loc.workBandClientEyebrow
                                  : loc.workBandIndependentEyebrow),
                        Text(
                          loc.workPosition(i + 1, total),
                          style: TextStyle(
                            color: context.accentText,
                            fontSize: AppTypography.caption,
                            fontWeight: FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs + 2),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      child: LinearProgressIndicator(
                        value: (i + 1) / total,
                        minHeight: 2,
                        backgroundColor: context.divider,
                        semanticsLabel: loc.navWork,
                        semanticsValue: '${(((i + 1) / total) * 100).round()}%',
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                  if (i == projects.length)
                    FeaturedDemoCard(isDesktop: isDesktop)
                  else if (i == projects.length + 1)
                    RaqibJoShowcaseCard(isDesktop: isDesktop)
                  else
                    InteractiveProjectCard(
                      key: ValueKey('project_card_${projects[i].company}'),
                      project: projects[i],
                      index: i,
                      scheme: scheme,
                      isDesktop: false,
                    ),
                ],
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );

    return ScrollableAppScreenShell(
      maxWidth: kSectionMaxWidth,
      verticalPadding: AppSpacing.md,
      isContinuousMobile: widget.isContinuousMobile,
      child: content,
    );
  }
}
