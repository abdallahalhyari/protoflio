import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';

class ProjectCardLinkIcon extends StatefulWidget {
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

  @override
  State<ProjectCardLinkIcon> createState() => _ProjectCardLinkIconState();
}

class _ProjectCardLinkIconState extends State<ProjectCardLinkIcon> {
  bool _hovered = false;
  bool _pressed = false;

  Future<void> _handleTap() async {
    if (widget.onTap != null) {
      widget.onTap!();
      return;
    }
    SoundService.instance.playClick();
    Analytics.event('project_company_link_click', params: {
      'company': widget.company,
      'type': widget.type,
      'url': widget.url ?? '',
    });
    if (widget.url != null) {
      final uri = Uri.parse(widget.url!);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduce = AppMedia.reduceMotion(context);
    final activeColor =
        widget.isLinkedIn ? AppColors.linkedIn : widget.scheme.primary;
    final targetScale =
        reduce ? 1.0 : (_pressed ? 0.94 : (_hovered ? 1.05 : 1.0));

    return Semantics(
      link: widget.url != null,
      button: widget.url == null,
      linkUrl: widget.url == null ? null : Uri.tryParse(widget.url!),
      label: widget.tooltip,
      child: Tooltip(
        message: widget.tooltip,
        excludeFromSemantics: true,
        waitDuration: AppMotion.tooltipWait,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _hovered = true);
            }
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: Listener(
            behavior: HitTestBehavior.translucent,
            onPointerDown: (e) {
              if (e.kind == PointerDeviceKind.mouse ||
                  e.kind == PointerDeviceKind.touch) {
                setState(() => _pressed = true);
              }
            },
            onPointerUp: (_) {
              if (_pressed) setState(() => _pressed = false);
            },
            onPointerCancel: (_) {
              if (_pressed) setState(() => _pressed = false);
            },
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: _handleTap,
                customBorder: const CircleBorder(),
                onFocusChange: (focused) => setState(() => _hovered = focused),
                child: ExcludeSemantics(
                    child: AnimatedScale(
                  scale: targetScale,
                  duration: reduce
                      ? Duration.zero
                      : (_pressed ? AppMotion.micro : AppMotion.snap),
                  curve: AppMotion.easeOutSnappy,
                  child: AnimatedContainer(
                    duration: reduce ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: _hovered
                          ? activeColor
                          : (isDark
                              ? Colors.white.withValues(alpha: AppAlpha.whisper)
                              : AppColors.ink100),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _hovered
                            ? activeColor
                            : (isDark
                                ? Colors.white.withValues(alpha: 0.14)
                                : AppColors.ink200),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: widget.isLinkedIn
                        ? Container(
                            width: 15,
                            height: 15,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color:
                                  _hovered ? Colors.white : AppColors.linkedIn,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.hairline),
                            ),
                            child: Text(
                              'in',
                              style: TextStyle(
                                color: _hovered
                                    ? AppColors.linkedIn
                                    : Colors.white,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w900,
                                fontFamily: 'sans-serif',
                                height: 1.0,
                              ),
                            ),
                          )
                        : Icon(
                            widget.icon ?? Icons.language_rounded,
                            size: 16,
                            color: _hovered
                                ? widget.scheme.onPrimary
                                : (isDark
                                    ? Colors.white.withValues(alpha: 0.85)
                                    : AppColors.ink800),
                          ),
                  ),
                )),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
