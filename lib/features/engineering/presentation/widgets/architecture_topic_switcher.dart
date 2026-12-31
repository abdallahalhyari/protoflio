import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_bloc.dart';
import 'package:profile/features/engineering/presentation/bloc/architecture_simulator_state.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_details.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Spatial, asymmetric topic swap view for `EngineeringPage`: keyboard switches
/// cut immediately, reduced-motion crossfades opacity only, and pointer switches
/// glide in the reading direction of navigation with faster exit than enter.
class ArchitectureTopicSwitcher extends StatelessWidget {
  const ArchitectureTopicSwitcher({
    super.key,
    required this.split,
    required this.instantSwitch,
    required this.switchDirection,
  });

  final bool split;
  final bool instantSwitch;
  final int switchDirection;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final reduceMotion = AppMedia.reduceMotion(context);

    Widget buildBriefCard(ArchitectureTopic topic) => SpecularSpotlight(
          child: Container(
            padding: EdgeInsets.all(split ? AppSpacing.xl : AppSpacing.md),
            decoration: BoxDecoration(
              color: context.cardGlass,
              borderRadius: BorderRadius.circular(AppRadius.container),
              border: Border.all(color: context.glassBorder),
            ),
            child: ArchitectureDetails(topic: topic),
          ),
        );

    return BlocSelector<ArchitectureSimulatorBloc, ArchitectureSimulatorState,
        ArchitectureTopic>(
      selector: (state) => state.currentTopic,
      builder: (context, topic) {
        final activeKey = ValueKey('arch_topic_${topic.id}');
        final enterDuration = instantSwitch
            ? Duration.zero
            : (reduceMotion ? AppMotion.reducedFade : AppMotion.snap);
        final exitDuration = instantSwitch
            ? Duration.zero
            : (reduceMotion ? AppMotion.reducedFade : AppMotion.xs);
        final dirSign = switchDirection * (isRtl ? -1.0 : 1.0);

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

              if (instantSwitch) return guarded;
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
              child: buildBriefCard(topic),
            ),
          ),
        );
      },
    );
  }
}
