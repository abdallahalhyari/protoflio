import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';
import 'package:profile/features/engineering/domain/repositories/architecture_repository.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_bloc.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_event.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_state.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_switcher.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_tabs.dart';
import 'package:profile/features/engineering/presentation/widgets/engineering_header.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/shared/widgets/screen_shell.dart' show kSectionMaxWidth;
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';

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

/// Desktop lists topics beside the example. Phones use the topic menu.
class _EngineeringPageViewState extends State<_EngineeringPageView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  int _lastTopicIndex = 0;
  int _switchDirection = 1;
  bool _instantSwitch = false;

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
    UrlSyncService.instance
        .updateHash(EngineeringDeepLink.hashForIndex(clamped));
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
    final split = isDesktop &&
        !widget.isContinuousMobile &&
        MediaQuery.textScalerOf(context).scale(16) <= 21;

    Widget buildTopicSelector() => BlocSelector<ArchitectureSimulatorBloc,
            ArchitectureSimulatorState, int>(
          selector: (state) => state.selectedTopicIndex,
          builder: (context, selectedTopicIndex) {
            _lastTopicIndex = selectedTopicIndex;
            return ArchitectureTopicTabs(
              topics: kArchitectureTopics,
              selectedIndex: selectedTopicIndex,
              vertical: split,
              onSelectTopic: (index) => _selectTopic(context, index),
              onKeyboardSelectTopic: (index) =>
                  _selectTopic(context, index, keyboard: true),
            );
          },
        );

    final view = ArchitectureTopicSwitcher(
      split: split,
      instantSwitch: _instantSwitch,
      switchDirection: _switchDirection,
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EngineeringHeader(isDesktop: isDesktop),
        const SizedBox(height: AppSpacing.sectionContent),
        if (split)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: FocusTraversalGroup(child: buildTopicSelector()),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                flex: 7,
                child: FocusTraversalGroup(child: view),
              ),
            ],
          )
        else ...[
          buildTopicSelector(),
          const SizedBox(height: AppSpacing.md),
          view,
        ],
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
