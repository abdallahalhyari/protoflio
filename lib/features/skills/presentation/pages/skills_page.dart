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
import 'package:profile/features/skills/presentation/widgets/skill_list.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/features/skills/presentation/widgets/skills_empty_state.dart';
import 'package:profile/features/skills/presentation/widgets/skills_header.dart';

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

  final Map<String, GlobalKey> _groupKeys = {
    for (final c in kSkillStackOrder) c: GlobalKey(debugLabel: 'skills_$c'),
  };
  final GlobalKey _listViewport = GlobalKey(debugLabel: 'skills_list');
  String? _active;

  final ScrollController _listController = ScrollController();

  void _jumpTo(String group) {
    final ctx = _groupKeys[group]?.currentContext;
    final reduced = AppMedia.reduceMotion(context);
    setState(() => _active = group);
    if (ctx == null) return;
    // Paged layouts scroll only the list: ensureVisible would also move the
    // page pager and start a page turn. The continuous phone layout has no
    // list of its own, so there the outer scroll is the right one.
    if (!_listController.hasClients) {
      Scrollable.ensureVisible(
        ctx,
        // A little below the top, clear of the phone app bar.
        alignment: 0.1,
        duration: reduced ? Duration.zero : AppMotion.sm,
        curve: AppMotion.easeOutSnappy,
      );
      return;
    }
    final viewport = _listViewport.currentContext?.findRenderObject();
    final box = ctx.findRenderObject();
    if (viewport is! RenderBox || box is! RenderBox) return;
    final delta = box.localToGlobal(Offset.zero).dy -
        viewport.localToGlobal(Offset.zero).dy;
    final target = (_listController.offset + delta).clamp(
      0.0,
      _listController.position.maxScrollExtent,
    );
    if (reduced) {
      _listController.jumpTo(target);
      return;
    }
    _listController.animateTo(
      target,
      duration: AppMotion.sm,
      curve: AppMotion.easeOutSnappy,
    );
  }

  /// The lit group follows the list: the last heading that has reached the
  /// top of the list viewport.
  void _trackActive(List<String> present) {
    final viewport = _listViewport.currentContext?.findRenderObject();
    if (viewport is! RenderBox || !viewport.hasSize) return;
    final top = viewport.localToGlobal(Offset.zero).dy;
    String? current = present.isEmpty ? null : present.first;
    for (final g in present) {
      final box = _groupKeys[g]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) continue;
      if (box.localToGlobal(Offset.zero).dy - top <= 32) current = g;
    }
    if (current != _active) setState(() => _active = current);
  }

  @override
  void dispose() {
    _listController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // AutomaticKeepAliveClientMixin requirement
    final isDesktop = AppBreakpoints.isDesktop(context);

    return BlocBuilder<SkillsFilterBloc, SkillsFilterState>(
      builder: (context, state) {
        final displayedSkills = state.filteredSkills;
        final selectedCategory = state.selectedCategory;

        final Widget content = displayedSkills.isEmpty
            ? SkillsEmptyState(
                key: const ValueKey('skills_empty'),
                query: state.searchQuery,
                onShowAll: () {
                  context
                      .read<SkillsFilterBloc>()
                      .add(const SkillsFilterReset());
                },
              )
            : SkillList(
                key: ValueKey('skills_list_$selectedCategory'),
                skills: displayedSkills,
                isDesktop: isDesktop,
                order: kSkillStackOrder,
                groupKeys: _groupKeys,
              );

        final counts = <String, int>{};
        for (final s in displayedSkills) {
          counts[s.category] = (counts[s.category] ?? 0) + 1;
        }
        final present = [
          for (final c in kSkillStackOrder)
            if (counts.containsKey(c)) c,
        ];
        final active = present.contains(_active)
            ? _active
            : (present.isEmpty ? null : present.first);
        // The rail needs room beside the list; below that it becomes a row.
        final railBeside = isDesktop && !widget.isContinuousMobile;
        final index = SkillStackIndex(
          groups: present,
          counts: counts,
          active: active,
          onSelect: _jumpTo,
          horizontal: !railBeside,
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
              if (widget.isContinuousMobile) ...[
                index,
                const SizedBox(height: AppSpacing.lg),
                content,
              ] else if (!railBeside) ...[
                index,
                const SizedBox(height: AppSpacing.lg),
                Expanded(
                  child: SingleChildScrollView(
                    key: _listViewport,
                    controller: _listController,
                    child: content,
                  ),
                ),
              ] else
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: kMasterRailWidth,
                        child: SingleChildScrollView(
                          primary: false,
                          child: StaggeredEntrance(
                            isVisible: widget.isContinuousMobile ||
                                PageActivity.isActiveOf(context),
                            child: index,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xl),
                      Expanded(
                        child: NotificationListener<ScrollNotification>(
                          onNotification: (_) {
                            _trackActive(present);
                            return false;
                          },
                          child: SingleChildScrollView(
                            key: _listViewport,
                            controller: _listController,
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(bottom: AppSpacing.lg),
                              child: StaggeredEntrance(
                                isVisible: widget.isContinuousMobile ||
                                    PageActivity.isActiveOf(context),
                                delayMs: 50,
                                child: content,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
