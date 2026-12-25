import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/presentation/bloc/skills_filter_bloc.dart';
import 'package:profile/features/skills/presentation/bloc/skills_filter_event.dart';
import 'package:profile/features/skills/presentation/bloc/skills_filter_state.dart';
import 'package:profile/features/skills/domain/repositories/skill_repository.dart';
import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';
import 'package:profile/features/skills/presentation/widgets/skills_empty_state.dart';
import 'package:profile/features/skills/presentation/widgets/skills_header.dart';
import 'package:profile/features/skills/presentation/widgets/skills_spotlight_studio.dart';

class SkillsPage extends StatelessWidget {
  final bool isContinuousMobile;

  const SkillsPage({
    super.key,
    this.isContinuousMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    SkillsFilterBloc? bloc;
    try {
      bloc = context.read<SkillsFilterBloc>();
    } catch (_) {
      bloc = null;
    }

    if (bloc != null) {
      return _SkillsPageView(isContinuousMobile: isContinuousMobile);
    }

    return BlocProvider<SkillsFilterBloc>(
      create: (ctx) =>
          SkillsFilterBloc(repository: ctx.read<SkillRepository>()),
      child: _SkillsPageView(isContinuousMobile: isContinuousMobile),
    );
  }
}

class _SkillsPageView extends StatefulWidget {
  final bool isContinuousMobile;

  const _SkillsPageView({required this.isContinuousMobile});

  @override
  State<_SkillsPageView> createState() => _SkillsPageViewState();
}

class _SkillsPageViewState extends State<_SkillsPageView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // AutomaticKeepAliveClientMixin requirement
    final isDesktop = AppBreakpoints.isDesktop(context);

    return BlocBuilder<SkillsFilterBloc, SkillsFilterState>(
      builder: (context, state) {
        final displayedSkills = state.filteredSkills;

        final Widget studio = displayedSkills.isEmpty
            ? SkillsEmptyState(
                key: const ValueKey('skills_empty'),
                query: state.searchQuery,
                onShowAll: () {
                  context
                      .read<SkillsFilterBloc>()
                      .add(const SkillsFilterReset());
                },
              )
            : SkillsSpotlightStudio(
                skills: displayedSkills,
                selectedCategory: state.selectedCategory,
                categoryCounts: state.categoryCounts,
                totalCount: state.allSkills.length,
                isDesktop: isDesktop,
                isContinuousMobile: widget.isContinuousMobile,
                onSelectCategory: (category) {
                  context
                      .read<SkillsFilterBloc>()
                      .add(SkillCategorySelected(category));
                },
              );

        return AppScreenShell(
          maxWidth: kSectionMaxWidth,
          verticalPadding: AppSpacing.md,
          reserveBottomNav: !widget.isContinuousMobile,
          reserveMobileTop: !widget.isContinuousMobile,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SkillsHeader(isDesktop: isDesktop),
              const SizedBox(height: AppSpacing.sectionContent),
              if (widget.isContinuousMobile)
                studio
              else
                Expanded(
                  child: StaggeredEntrance(
                    isVisible: widget.isContinuousMobile ||
                        PageActivity.isActiveOf(context),
                    delayMs: 50,
                    child: studio,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
