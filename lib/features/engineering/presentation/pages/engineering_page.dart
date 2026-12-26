import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/domain/repositories/architecture_repository.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_bloc.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_event.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_state.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_details.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_tabs.dart';
import 'package:profile/features/engineering/presentation/widgets/engineering_header.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';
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

/// Engineering shows one architecture at a time. The topic strip picks one;
/// its layers run down an interactive blueprint stack beside what it is,
/// why it was chosen, what it costs, its safeguards, and where it ran.
class _EngineeringPageViewState extends State<_EngineeringPageView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  int _lastTopicIndex = 0;
  int _switchDirection = 1;
  bool _instantSwitch = false;
  bool _hasSwitched = false;

  @override
  void initState() {
    super.initState();
    engineeringTopicRequest.addListener(_consumePendingTopic);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _consumePendingTopic();
    });
  }

  @override
  void dispose() {
    engineeringTopicRequest.removeListener(_consumePendingTopic);
    super.dispose();
  }

  void _consumePendingTopic() {
    final requested = engineeringTopicRequest.value;
    if (requested == null || !mounted) return;
    engineeringTopicRequest.value = null;
    final clamped = requested.clamp(0, kArchitectureTopics.length - 1);
    setState(() {
      _instantSwitch = true;
      _lastTopicIndex = clamped;
    });
    context
        .read<ArchitectureSimulatorBloc>()
        .add(SimulatorTopicSelected(clamped));
  }

  void _selectTopic(
    BuildContext context,
    int nextIndex, {
    bool keyboard = false,
  }) {
    final total = kArchitectureTopics.length;
    if (total == 0) return;
    final clamped = nextIndex.clamp(0, total - 1);
    if (clamped == _lastTopicIndex) return;

    final isKeyboard =
        keyboard || HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
    final rawDelta = clamped - _lastTopicIndex;
    // Treat wrap-around (0 -> last, last -> 0) with natural spatial direction.
    final int direction;
    if (rawDelta == -(total - 1)) {
      direction = 1;
    } else if (rawDelta == total - 1) {
      direction = -1;
    } else {
      direction = rawDelta >= 0 ? 1 : -1;
    }

    setState(() {
      _switchDirection = direction;
      _instantSwitch = isKeyboard;
      _hasSwitched = true;
      _lastTopicIndex = clamped;
    });

    SoundService.instance.playClick();
    context
        .read<ArchitectureSimulatorBloc>()
        .add(SimulatorTopicSelected(clamped));
    final controller = HomeController.maybeOf(context);
    if (controller != null && controller.pageIndex.value == 4) {
      UrlSyncService.instance
          .updateHash(EngineeringDeepLink.hashForIndex(clamped));
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDesktop = AppBreakpoints.isDesktop(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final reduceMotion = AppMedia.reduceMotion(context);
    final useBlueprintStudio = isDesktop && !widget.isContinuousMobile;

    Widget buildTopicSelector({required bool horizontalStrip}) => BlocSelector<
            ArchitectureSimulatorBloc, ArchitectureSimulatorState, int>(
          selector: (state) => state.selectedTopicIndex,
          builder: (context, selectedTopicIndex) {
            _lastTopicIndex = selectedTopicIndex;
            return ArchitectureTopicTabs(
              topics: kArchitectureTopics,
              selectedIndex: selectedTopicIndex,
              horizontalStrip: horizontalStrip,
              onSelectTopic: (index) => _selectTopic(context, index),
              onKeyboardSelectTopic: (index) =>
                  _selectTopic(context, index, keyboard: true),
            );
          },
        );

    Widget buildBriefCard(ArchitectureTopic topic) => SpecularSpotlight(
          child: Container(
            padding: EdgeInsets.all(
              useBlueprintStudio ? AppSpacing.lg : AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: context.cardGlass,
              borderRadius: BorderRadius.circular(AppRadius.container),
              border: Border.all(color: context.glassBorder),
            ),
            child: ArchitectureDetails(topic: topic),
          ),
        );

    Widget buildStudioStage(ArchitectureTopic topic) {
      final animateLayers = _hasSwitched && !_instantSwitch && !reduceMotion;
      if (useBlueprintStudio) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 5, child: buildBriefCard(topic)),
            const SizedBox(width: AppSpacing.xl),
            Expanded(
              flex: 6,
              child: LayerStack(
                topic: topic,
                animateEntrance: animateLayers,
              ),
            ),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildBriefCard(topic),
          const SizedBox(height: AppSpacing.md),
          LayerStack(
            topic: topic,
            animateEntrance: animateLayers,
          ),
        ],
      );
    }

    // Spatial, asymmetric topic swap: keyboard switches cut immediately,
    // reduced-motion crossfades opacity only, and pointer switches glide in
    // the reading direction of navigation with faster exit than enter.
    final view = BlocSelector<ArchitectureSimulatorBloc,
        ArchitectureSimulatorState, ArchitectureTopic>(
      selector: (state) => state.currentTopic,
      builder: (context, topic) {
        final activeKey = ValueKey('arch_topic_${topic.id}');
        final enterDuration = _instantSwitch
            ? Duration.zero
            : (reduceMotion ? AppMotion.reducedFade : AppMotion.snap);
        final exitDuration = _instantSwitch
            ? Duration.zero
            : (reduceMotion ? AppMotion.reducedFade : AppMotion.xs);
        final dirSign = _switchDirection * (isRtl ? -1.0 : 1.0);

        return RepaintBoundary(
          child: AnimatedSwitcher(
            duration: enterDuration,
            reverseDuration: exitDuration,
            switchInCurve: AppMotion.easeOutSnappy,
            switchOutCurve: AppMotion.easeOutSnappy,
            transitionBuilder: (child, animation) {
              final isIncoming = child.key == activeKey;
              final guarded = isIncoming
                  ? child
                  : ExcludeSemantics(
                      child: ExcludeFocus(
                        child: IgnorePointer(child: child),
                      ),
                    );

              if (_instantSwitch) return guarded;
              if (reduceMotion) {
                return FadeTransition(opacity: animation, child: guarded);
              }

              if (!isIncoming) {
                return FadeTransition(opacity: animation, child: guarded);
              }

              final slide = Tween<Offset>(
                begin: Offset(dirSign * 0.018, 0),
                end: Offset.zero,
              ).animate(animation);
              final scale = Tween<double>(
                begin: 0.988,
                end: 1.0,
              ).animate(animation);
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: slide,
                  child: ScaleTransition(scale: scale, child: guarded),
                ),
              );
            },
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [...previous, if (current != null) current],
            ),
            child: KeyedSubtree(
              key: activeKey,
              child: buildStudioStage(topic),
            ),
          ),
        );
      },
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EngineeringHeader(isDesktop: isDesktop),
        const SizedBox(height: AppSpacing.sectionContent),
        buildTopicSelector(horizontalStrip: useBlueprintStudio),
        const SizedBox(height: AppSpacing.lg),
        view,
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
