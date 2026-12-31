import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/external_url.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

class ProjectCardLinkIcon extends StatelessWidget {
  final String tooltip;
  final String? url;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isLinkedIn;
  final String company;
  final String type;
  final ColorScheme scheme;

  const ProjectCardLinkIcon({
    super.key,
    required this.tooltip,
    this.url,
    this.onTap,
    this.icon,
    this.isLinkedIn = false,
    required this.company,
    required this.type,
    required this.scheme,
  });

  Future<void> _handleTap(BuildContext context) async {
    if (onTap != null) {
      onTap!();
      return;
    }
    final target = url;
    if (target == null) return;
    await openExternalUrl(
      context,
      target,
      analyticsEvent: 'project_company_link_click',
      analyticsParams: {
        'company': company,
        'type': type,
        'url': target,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final activeColor = scheme.primary;

    return Semantics(
      link: url != null,
      button: url == null,
      linkUrl: url == null ? null : Uri.tryParse(url!),
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        excludeFromSemantics: true,
        waitDuration: AppMotion.tooltipWait,
        child: TactileInkWell(
          onTap: () => _handleTap(context),
          pressedScale: 0.94,
          hoveredScale: 1.05,
          customBorder: const CircleBorder(),
          builder: (context, hovered, focused) {
            final active = hovered || focused;
            return ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduce ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: active
                      ? activeColor
                      : (isDark
                          ? Colors.white.withValues(alpha: AppAlpha.whisper)
                          : AppColors.ink100),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: active
                        ? activeColor
                        : (isDark
                            ? Colors.white.withValues(alpha: 0.14)
                            : AppColors.ink200),
                  ),
                ),
                alignment: Alignment.center,
                child: isLinkedIn
                    ? Container(
                        width: 16,
                        height: 16,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active
                              ? scheme.onPrimary
                              : context.tonalSurfaceHover,
                          borderRadius:
                              BorderRadius.circular(AppRadius.hairline),
                          border: Border.all(
                            color: active ? activeColor : context.glassBorder,
                          ),
                        ),
                        child: Text(
                          'in',
                          style: TextStyle(
                            color: active ? activeColor : context.onSurface,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w800,
                            fontFamily: 'sans-serif',
                            height: 1.0,
                          ),
                        ),
                      )
                    : Icon(
                        icon ?? Icons.language_rounded,
                        size: 16,
                        color: active
                            ? scheme.onPrimary
                            : (isDark
                                ? Colors.white.withValues(alpha: 0.85)
                                : AppColors.ink800),
                      ),
              ),
            );
          },
        ),
      ),
    );
  }
}
