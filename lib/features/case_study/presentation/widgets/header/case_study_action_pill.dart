import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

class CaseStudyActionPill extends StatefulWidget {
  final String label;
  final String tooltip;
  final IconData? icon;
  final bool isLinkedIn;
  final String url;
  final String company;
  final String type;
  final ColorScheme scheme;
  final bool isDark;

  const CaseStudyActionPill({
    super.key,
    required this.label,
    required this.tooltip,
    this.icon,
    this.isLinkedIn = false,
    required this.url,
    required this.company,
    required this.type,
    required this.scheme,
    required this.isDark,
  });

  @override
  State<CaseStudyActionPill> createState() => _CaseStudyActionPillState();
}

class _CaseStudyActionPillState extends State<CaseStudyActionPill> {
  bool _hovered = false;
  bool _pressed = false;

  Future<void> _handleTap() async {
    SoundService.instance.playClick();
    Analytics.event('case_study_company_link', params: {
      'company': widget.company,
      'type': widget.type,
      'url': widget.url,
    });
    final uri = Uri.parse(widget.url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final reduceMotion = AppMedia.reduceMotion(context);
    final primary = widget.isLinkedIn
        ? AppColors.linkedIn
        : (isDark ? AppColors.goldSoft : AppColors.goldDeep);

    return Semantics(
      link: true,
      linkUrl: Uri.tryParse(widget.url),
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
          child: AnimatedScale(
            scale: _pressed && !reduceMotion ? 0.96 : 1.0,
            duration: reduceMotion
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.xs),
            curve: AppMotion.easeOutSnappy,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTapDown: (_) => setState(() => _pressed = true),
                onTapUp: (_) => setState(() => _pressed = false),
                onTapCancel: () => setState(() => _pressed = false),
                onTap: _handleTap,
                borderRadius: BorderRadius.circular(AppRadius.control),
                onFocusChange: (focused) => setState(() => _hovered = focused),
                child: ExcludeSemantics(
                  child: AnimatedContainer(
                    duration: reduceMotion ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                    decoration: BoxDecoration(
                      color: _hovered
                          ? (isDark
                              ? primary.withValues(alpha: 0.16)
                              : primary.withValues(alpha: 0.10))
                          : (isDark
                              ? Colors.white.withValues(alpha: AppAlpha.whisper)
                              : AppColors.ink100),
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(
                        color: _hovered
                            ? primary.withValues(alpha: isDark ? 0.85 : 0.75)
                            : context.glassBorder,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.isLinkedIn) ...[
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
                        ] else if (widget.icon != null) ...[
                          Icon(
                            widget.icon,
                            size: 13,
                            color: _hovered ? primary : context.mutedText,
                          ),
                        ],
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            widget.label,
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: _hovered
                                  ? (isDark ? Colors.white : primary)
                                  : context.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        AnimatedSlide(
                          offset: !reduceMotion && _hovered
                              ? const Offset(0.15, -0.15)
                              : Offset.zero,
                          duration:
                              reduceMotion ? Duration.zero : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          child: Icon(
                            Icons.arrow_outward_rounded,
                            size: 11,
                            color: _hovered ? primary : context.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
