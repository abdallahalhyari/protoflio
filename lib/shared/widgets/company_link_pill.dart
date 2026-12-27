import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shared pill linking out to a company homepage or LinkedIn profile with
/// consistent hover highlight, press scale, analytics tracking, and arrow
/// nudge used across Experience cards and Case Study corporate headers.
class CompanyLinkPill extends StatelessWidget {
  const CompanyLinkPill({
    super.key,
    required this.label,
    required this.tooltip,
    this.icon,
    this.isLinkedIn = false,
    required this.url,
    required this.company,
    required this.type,
    required this.analyticsEvent,
    required this.isDark,
    this.singleLine = false,
  });

  final String label;
  final String tooltip;
  final IconData? icon;
  final bool isLinkedIn;
  final String url;
  final String company;
  final String type;
  final String analyticsEvent;
  final bool isDark;
  final bool singleLine;

  Future<void> _handleTap() async {
    SoundService.instance.playClick();
    Analytics.event(analyticsEvent, params: {
      'company': company,
      'type': type,
      'url': url,
    });
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    final primary = isLinkedIn
        ? AppColors.linkedIn
        : (isDark ? AppColors.goldSoft : AppColors.goldDeep);

    return Semantics(
      link: true,
      linkUrl: Uri.tryParse(url),
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        excludeFromSemantics: true,
        waitDuration: AppMotion.tooltipWait,
        child: TactileInkWell(
          onTap: _handleTap,
          pressedScale: 0.96,
          borderRadius: BorderRadius.circular(AppRadius.control),
          builder: (context, hovered, focused) {
            final active = hovered || focused;
            return ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                padding:
                    const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                decoration: BoxDecoration(
                  color: active
                      ? (isDark
                          ? primary.withValues(alpha: 0.16)
                          : primary.withValues(alpha: 0.10))
                      : (isDark
                          ? Colors.white.withValues(alpha: AppAlpha.whisper)
                          : AppColors.ink100),
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                    color: active
                        ? primary.withValues(alpha: isDark ? 0.85 : 0.75)
                        : context.glassBorder,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isLinkedIn) ...[
                      Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: AppColors.linkedIn,
                          borderRadius:
                              BorderRadius.circular(AppRadius.hairline),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'in',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w900,
                            fontFamily: 'sans-serif',
                            height: 1.0,
                          ),
                        ),
                      ),
                    ] else if (icon != null) ...[
                      Icon(
                        icon,
                        size: 13,
                        color: active ? primary : context.mutedText,
                      ),
                    ],
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: singleLine ? 1 : null,
                        softWrap: !singleLine,
                        overflow: singleLine ? TextOverflow.ellipsis : null,
                        style: TextStyle(
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                          color: active
                              ? (isDark ? Colors.white : primary)
                              : context.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    AnimatedSlide(
                      offset: !reduceMotion && active
                          ? const Offset(0.15, -0.15)
                          : Offset.zero,
                      duration: reduceMotion ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      child: Icon(
                        Icons.arrow_outward_rounded,
                        size: 11,
                        color: active ? primary : context.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
