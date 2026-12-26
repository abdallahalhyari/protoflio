import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

enum _SafetyStage { tracking, geofence, sos, calls }

/// Interactive walkthrough of RaqibJo's real-time family safety loop:
/// foreground GPS service, map safety-radius check, FCM SOS fan-out, and
/// family chat / PeerJS WebRTC check-ins.
class RaqibJoSafetyDemo extends StatefulWidget {
  const RaqibJoSafetyDemo({super.key});

  @override
  State<RaqibJoSafetyDemo> createState() => _RaqibJoSafetyDemoState();
}

class _RaqibJoSafetyDemoState extends State<RaqibJoSafetyDemo> {
  _SafetyStage _stage = _SafetyStage.tracking;

  static const _stages = [
    (
      _SafetyStage.tracking,
      '01',
      'Foreground GPS',
      Icons.my_location_rounded,
      'LocationServices runs an Android foreground notification channel, collecting FusedLocationProvider coordinates and syncing child latitude and longitude under the linked parent node.',
      'Step 1: Check safety perimeter',
    ),
    (
      _SafetyStage.geofence,
      '02',
      'Safety Radius',
      Icons.radar_rounded,
      'MapsActivity plots family markers and a configurable Circle overlay, computing great-circle distance between parent and child coordinates whenever locations update.',
      'Step 2: Trigger SOS alert',
    ),
    (
      _SafetyStage.sos,
      '03',
      'SOS & Breach FCM',
      Icons.notifications_active_rounded,
      'Either leaving the configured radius or pressing SOS in Help_Press resolves linked parent device tokens from Firebase Realtime Database and pushes a high-priority alert.',
      'Step 3: Open chat & call',
    ),
    (
      _SafetyStage.calls,
      '04',
      'Chat & WebRTC',
      Icons.video_call_rounded,
      'Guardians respond immediately in ChatRoom (Realtime Database + Firebase Storage photos) or start an audio/video session via the embedded PeerJS WebRTC bridge.',
      'Replay safety loop',
    ),
  ];

  void _select(_SafetyStage target) {
    if (_stage == target) return;
    SoundService.instance.playClick();
    setState(() => _stage = target);
  }

  void _advance() {
    SoundService.instance.playClick();
    final nextIndex = (_stage.index + 1) % _stages.length;
    if (nextIndex == 1) {
      Analytics.event('case_study_demo_start', params: {'study': 'raqibjo'});
    } else if (nextIndex == _stages.length - 1) {
      Analytics.event('case_study_demo_complete', params: {'study': 'raqibjo'});
    }
    setState(() => _stage = _SafetyStage.values[nextIndex]);
  }

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final (_, indexLabel, title, icon, detail, nextAction) =
        _stages[_stage.index];
    final progress = (_stage.index + 1) / _stages.length;

    final header = Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: context.sequenceLine.withValues(alpha: isDark ? 0.14 : 0.10),
            shape: BoxShape.circle,
            border: Border.all(
              color:
                  context.sequenceLine.withValues(alpha: isDark ? 0.32 : 0.24),
            ),
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 16, color: context.sequenceLine),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            'Interactive safety flow · $indexLabel · $title',
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.caption,
              fontWeight: FontWeight.w700,
              color: context.onSurface,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );

    final actionButton = PrimaryButton(
      key: const Key('raqibjo_demo_step_btn'),
      size: PrimaryButtonSize.sm,
      onPressed: _advance,
      icon: _stage == _SafetyStage.calls
          ? Icons.replay_rounded
          : Icons.play_arrow_rounded,
      label: nextAction,
    );

    return SpecularSpotlight(
      borderRadius: AppRadius.card,
      tint: context.sequenceLine,
      child: Container(
        key: const Key('raqibjo_safety_demo'),
        padding: const EdgeInsets.all(AppSpacing.md + 2),
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.5],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: context.glassBorderStrong),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final inline = constraints.maxWidth >= 560 &&
                    MediaQuery.textScalerOf(context).scale(14) <= 18;
                if (inline) {
                  return Row(
                    children: [
                      Expanded(child: header),
                      const SizedBox(width: AppSpacing.sm),
                      actionButton,
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header,
                    const SizedBox(height: AppSpacing.sm),
                    actionButton,
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final (stage, num, label, _, _, _) in _stages)
                  InkWell(
                    onTap: () => _select(stage),
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    child: AnimatedContainer(
                      duration: reduce ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: stage == _stage
                            ? context.accentText.withValues(
                                alpha: isDark ? 0.16 : 0.10,
                              )
                            : context.tonalSurface,
                        borderRadius: BorderRadius.circular(AppRadius.control),
                        border: Border.all(
                          color: stage == _stage
                              ? context.accentText.withValues(alpha: 0.45)
                              : context.divider,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            num,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: stage == _stage
                                  ? context.accentText
                                  : context.mutedText,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: AppTypography.label,
                                fontWeight: stage == _stage
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: stage == _stage
                                    ? context.onSurface
                                    : context.mutedText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xs),
              child: ColoredBox(
                color: context.progressTrack,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: progress),
                  duration: reduce ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  builder: (_, factor, bar) => FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: factor,
                    child: bar,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.accentText,
                      gradient: isDark
                          ? const LinearGradient(
                              colors: [AppColors.gold, AppColors.goldSoft],
                            )
                          : null,
                    ),
                    child: const SizedBox(height: 2.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.smd),
            Semantics(
              liveRegion: true,
              child: AnimatedSwitcher(
                duration: reduce ? AppMotion.reducedFade : AppMotion.snap,
                switchInCurve: AppMotion.easeOutSnappy,
                switchOutCurve: AppMotion.easeOutSnappy,
                child: IntrinsicHeight(
                  key: ValueKey<_SafetyStage>(_stage),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 2.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              context.sequenceLine,
                              context.sequenceLine.withValues(alpha: 0.25),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          detail,
                          style: TextStyle(
                            fontSize: AppTypography.body,
                            height: 1.5,
                            color: context.mutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
