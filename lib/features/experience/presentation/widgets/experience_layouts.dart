import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/experience/presentation/bloc/experience_timeline_bloc.dart';
import 'package:profile/features/experience/presentation/widgets/animated_experience_node.dart';
import 'package:profile/features/experience/presentation/widgets/credentials_bento_card.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';

/// The roles in order, newest first, on one continuous spine. A career is
/// a sequence, so it reads as one column at natural height rather than a
/// grid of fixed-size tiles that clip their own text.
class _Timeline extends StatelessWidget {
  const _Timeline({
    super.key,
    required this.state,
    required this.onSelect,
    required this.isDesktop,
  });

  final ExperienceTimelineState state;
  final Function(int) onSelect;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final experiences = state.experiences;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < experiences.length; i++) ...[
          AnimatedExperienceNode(
            exp: experiences[i],
            isVisible: state.isVisible,
            isSelected: state.selectedIndex == i,
            onSelect: () => onSelect(i),
            isDesktop: isDesktop,
            isFirst: i == 0,
            isLast: i == experiences.length - 1,
          ),
          if (i == experiences.length - 1)
            const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}

class ExperienceContinuousMobileList extends StatelessWidget {
  final ExperienceTimelineState state;
  final Function(int) onSelect;

  const ExperienceContinuousMobileList({
    super.key,
    required this.state,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Timeline(state: state, onSelect: onSelect, isDesktop: false),
        CredentialsBentoCard(
          isVisible: state.isVisible,
          isDesktop: false,
        ),
      ],
    );
  }
}

/// Desktop: the timeline beside the sticky academic and certification card.
/// As the outer viewport scrolls past long experience timelines, the right
/// card follows smoothly down to the bottom of the timeline spine so the
/// right half of the desktop grid never sits empty.
class ExperienceDesktopGrid extends StatefulWidget {
  final ExperienceTimelineState state;
  final Function(int) onSelect;

  const ExperienceDesktopGrid({
    super.key,
    required this.state,
    required this.onSelect,
  });

  @override
  State<ExperienceDesktopGrid> createState() => _ExperienceDesktopGridState();
}

class _ExperienceDesktopGridState extends State<ExperienceDesktopGrid> {
  final GlobalKey _timelineColKey = GlobalKey();
  final GlobalKey _sideCardKey = GlobalKey();
  final ValueNotifier<double> _stickyOffset = ValueNotifier<double>(0.0);
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nextPos = Scrollable.maybeOf(context)?.position;
    if (nextPos != _position) {
      _position?.removeListener(_updateSticky);
      _position = nextPos;
      _position?.addListener(_updateSticky);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _updateSticky();
    });
  }

  @override
  void didUpdateWidget(covariant ExperienceDesktopGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _updateSticky();
    });
  }

  void _updateSticky() {
    final pos = _position;
    if (pos == null || !pos.hasPixels || !mounted) {
      if (_stickyOffset.value != 0.0) _stickyOffset.value = 0.0;
      return;
    }
    final timelineBox =
        _timelineColKey.currentContext?.findRenderObject() as RenderBox?;
    final cardBox =
        _sideCardKey.currentContext?.findRenderObject() as RenderBox?;
    if (timelineBox == null ||
        cardBox == null ||
        !timelineBox.hasSize ||
        !cardBox.hasSize ||
        !timelineBox.attached) {
      return;
    }
    final maxTravel =
        math.max(0.0, timelineBox.size.height - cardBox.size.height);
    if (maxTravel <= 0.0) {
      if (_stickyOffset.value != 0.0) _stickyOffset.value = 0.0;
      return;
    }
    // Pin below TopNav (~88px from viewport top) using the timeline's live
    // screen coordinate so the card top-aligns when Experience enters and
    // clamps cleanly at maxTravel without ever overlapping 03 Skills.
    final timelineTopInViewport = timelineBox.localToGlobal(Offset.zero).dy;
    final desired = 88.0 - timelineTopInViewport;
    final nextOffset = desired.clamp(0.0, maxTravel);
    if ((nextOffset - _stickyOffset.value).abs() >= 0.5) {
      _stickyOffset.value = nextOffset;
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_updateSticky);
    _stickyOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 7,
          child: KeyedSubtree(
            key: _timelineColKey,
            child: StaggeredEntrance(
              isVisible: widget.state.isVisible,
              child: _Timeline(
                key: const Key('experience_chronology'),
                state: widget.state,
                onSelect: widget.onSelect,
                isDesktop: true,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xl),
        Expanded(
          flex: 4,
          child: NotificationListener<SizeChangedLayoutNotification>(
            onNotification: (_) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) _updateSticky();
              });
              return false;
            },
            child: ValueListenableBuilder<double>(
              valueListenable: _stickyOffset,
              builder: (context, dy, child) => Padding(
                padding: EdgeInsets.only(top: dy),
                child: child,
              ),
              child: SizeChangedLayoutNotifier(
                child: KeyedSubtree(
                  key: _sideCardKey,
                  child: StaggeredEntrance(
                    isVisible: widget.state.isVisible,
                    delayMs: 60,
                    child: CredentialsBentoCard(
                      isVisible: widget.state.isVisible,
                      isDesktop: true,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
