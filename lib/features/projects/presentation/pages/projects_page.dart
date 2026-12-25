import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/projects/presentation/widgets/featured_demo_card.dart';
import 'package:profile/features/projects/presentation/widgets/interactive_project_card.dart';
import 'package:profile/features/projects/presentation/widgets/work_showcase.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/section_masthead.dart';

/// Selected engineering work: four shipped production case studies plus the
/// live Jordan ERP Flutter Web prototype.
///
/// On desktop viewports this renders as a calm master-detail split showcase
/// (numbered index rail on the left, full always-readable reading stage on
/// the right) so visitors can read Problem / My role / System, stack chips,
/// and impact figures without hover traps or long vertical scrolling.
/// On mobile and compact viewports it stacks into one breathable column.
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

  /// Below this content width the showcase falls back to a stacked column.
  static const double _showcaseMinWidth = 820;

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final scheme = Theme.of(context).colorScheme;
    final isDesktop = AppBreakpoints.isDesktop(context);
    final loc = AppLocalizations.of(context)!;
    final projects = context.read<ProjectRepository>().getProjects();
    final total = projects.length + 1;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionMasthead(
          chapter: isDesktop ? '01' : '02',
          title: loc.navWork,
          subtitle: isDesktop
              ? loc.workHeaderSubtitle
              : (projects.length > 1 ? loc.workSwipe : null),
          isDesktop: isDesktop,
        ),
        const SizedBox(height: AppSpacing.sectionContent),
        LayoutBuilder(
          builder: (context, constraints) {
            final useShowcase = isDesktop &&
                !widget.isContinuousMobile &&
                constraints.maxWidth >= _showcaseMinWidth &&
                MediaQuery.textScalerOf(context).scale(14) <= 21;

            if (useShowcase) {
              return WorkShowcase(
                projects: projects,
                selectedIndex: _selectedIndex,
                onSelect: (index) => setState(() => _selectedIndex = index),
              );
            }

            return Column(
              key: const Key('projects_list'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < total; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.lg),
                  if (!isDesktop) ...[
                    Text(
                      loc.workPosition(i + 1, total),
                      style: TextStyle(
                        color: context.accentText,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs + 2),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      child: LinearProgressIndicator(
                        value: (i + 1) / total,
                        minHeight: 2,
                        backgroundColor: context.divider,
                        semanticsLabel: loc.navWork,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                  if (i == projects.length)
                    FeaturedDemoCard(isDesktop: isDesktop)
                  else
                    InteractiveProjectCard(
                      key: ValueKey('project_card_${projects[i].company}'),
                      project: projects[i],
                      index: i,
                      scheme: scheme,
                      isDesktop: isDesktop,
                    ),
                ],
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );

    return AppScreenShell(
      maxWidth: kSectionMaxWidth,
      verticalPadding: AppSpacing.md,
      reserveBottomNav: !widget.isContinuousMobile,
      reserveMobileTop: !widget.isContinuousMobile,
      child: widget.isContinuousMobile
          ? content
          : SingleChildScrollView(
              primary: false,
              physics: const ClampingScrollPhysics(),
              child: content,
            ),
    );
  }
}
