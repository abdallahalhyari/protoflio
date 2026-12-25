import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/core/services/sound_service.dart';

import 'package:profile/features/engineering/domain/repositories/architecture_repository.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_bloc.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_event.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_state.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_details.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_tabs.dart';
import 'package:profile/features/engineering/presentation/widgets/engineering_header.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

class EngineeringPage extends StatelessWidget {
  final bool isContinuousMobile;

  const EngineeringPage({
    super.key,
    this.isContinuousMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    ArchitectureSimulatorBloc? bloc;
    try {
      bloc = context.read<ArchitectureSimulatorBloc>();
    } catch (_) {
      bloc = null;
    }

    if (bloc != null) {
      return _EngineeringPageView(isContinuousMobile: isContinuousMobile);
    }

    ArchitectureRepository? repo;
    try {
      repo = context.read<ArchitectureRepository>();
    } catch (_) {
      repo = null;
    }

    return BlocProvider<ArchitectureSimulatorBloc>(
      create: (_) => ArchitectureSimulatorBloc(repository: repo),
      child: _EngineeringPageView(isContinuousMobile: isContinuousMobile),
    );
  }
}

class _EngineeringPageView extends StatefulWidget {
  final bool isContinuousMobile;

  const _EngineeringPageView({required this.isContinuousMobile});

  @override
  State<_EngineeringPageView> createState() => _EngineeringPageViewState();
}

/// Engineering shows one architecture at a time. The chips pick one; its
/// layers run down a teal line beside what it is, why, what it costs, its
/// safeguards and where it ran.
class _EngineeringPageViewState extends State<_EngineeringPageView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDesktop = AppBreakpoints.isDesktop(context);
    final isDark = context.isDarkMode;
    final reduceMotion = AppMedia.reduceMotion(context);
    final useMasterDetail = isDesktop && !widget.isContinuousMobile;

    Widget buildTopicSelector({required bool vertical}) => BlocSelector<
            ArchitectureSimulatorBloc, ArchitectureSimulatorState, int>(
          selector: (state) => state.selectedTopicIndex,
          builder: (context, selectedTopicIndex) => ArchitectureTopicTabs(
            topics: kArchitectureTopics,
            selectedIndex: selectedTopicIndex,
            vertical: vertical,
            onSelectTopic: (index) {
              SoundService.instance.playClick();
              context
                  .read<ArchitectureSimulatorBloc>()
                  .add(SimulatorTopicSelected(index));
            },
          ),
        );

    Widget buildStageCard(ArchitectureTopic topic) => SpecularSpotlight(
          tint: context.sequenceLine,
          child: Container(
            padding:
                EdgeInsets.all(useMasterDetail ? AppSpacing.lg : AppSpacing.md),
            decoration: BoxDecoration(
              color: context.cardGlass,
              gradient: isDark
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.darkCardHover, AppColors.darkCard],
                      stops: [0.0, 0.45],
                    )
                  : null,
              borderRadius: BorderRadius.circular(AppRadius.container),
              border: Border.all(color: context.glassBorder),
              boxShadow: isDark
                  ? AppElevation.floating(true)
                  : AppElevation.subtle(false),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ArchitectureDetails(topic: topic),
                const SizedBox(height: AppSpacing.md),
                Divider(height: 1, color: context.divider),
                const SizedBox(height: AppSpacing.md),
                LayerStack(topic: topic, embedded: true),
              ],
            ),
          ),
        );

    // Picking a topic swaps the view with a snappy composite fade + micro-lift;
    // reduced-motion keeps a gentle opacity crossfade with zero movement.
    final view = BlocSelector<ArchitectureSimulatorBloc,
        ArchitectureSimulatorState, ArchitectureTopic>(
      selector: (state) => state.currentTopic,
      builder: (context, topic) => RepaintBoundary(
        child: AnimatedSwitcher(
          duration: reduceMotion ? AppMotion.reducedFade : AppMotion.snap,
          switchInCurve: AppMotion.easeOutSnappy,
          switchOutCurve: AppMotion.easeOutSnappy,
          transitionBuilder: (child, animation) {
            if (reduceMotion) {
              return FadeTransition(opacity: animation, child: child);
            }
            final fade =
                Tween<double>(begin: 0.35, end: 1.0).animate(animation);
            final slide = Tween<Offset>(
              begin: const Offset(0, 0.012),
              end: Offset.zero,
            ).animate(animation);
            return FadeTransition(
              opacity: fade,
              child: SlideTransition(position: slide, child: child),
            );
          },
          layoutBuilder: (current, previous) => Stack(
            alignment: Alignment.topCenter,
            children: [...previous, if (current != null) current],
          ),
          child: KeyedSubtree(
            key: ValueKey('arch_topic_${topic.id}'),
            child: buildStageCard(topic),
          ),
        ),
      ),
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EngineeringHeader(isDesktop: isDesktop),
        const SizedBox(height: AppSpacing.sectionContent),
        if (useMasterDetail)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: kMasterRailWidth,
                child: buildTopicSelector(vertical: true),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(child: view),
            ],
          )
        else ...[
          buildTopicSelector(vertical: false),
          const SizedBox(height: AppSpacing.lg),
          view,
        ],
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
