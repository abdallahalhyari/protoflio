import 'package:flutter/material.dart';

import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

class ReadCaseStudyCta extends StatefulWidget {
  const ReadCaseStudyCta({
    super.key,
    required this.projectName,
    required this.scheme,
    required this.isHovered,
    required this.isDesktop,
    required this.isDark,
    required this.onTap,
    this.onFocusChange,
    this.solid = false,
  });

  final String projectName;
  final ColorScheme scheme;
  final bool isHovered;
  final bool isDesktop;
  final bool isDark;
  final VoidCallback onTap;
  final ValueChanged<bool>? onFocusChange;

  /// Render with a filled primary surface at rest (used on the desktop
  /// Work stage where the CTA is the single focal action).
  final bool solid;

  @override
  State<ReadCaseStudyCta> createState() => _ReadCaseStudyCtaState();
}

class _ReadCaseStudyCtaState extends State<ReadCaseStudyCta> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final goldText = widget.isDark ? AppColors.goldSoft : AppColors.goldDeep;
    final reduceMotion = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final filled = widget.solid || widget.isHovered;
    final fg = filled ? widget.scheme.onPrimary : goldText;
    final activeBg = filled
        ? widget.scheme.primary
        : widget.scheme.primary.withValues(alpha: widget.isDark ? 0.14 : 0.10);

    return Semantics(
      button: true,
      label: AppLocalizations.of(context)!.readCaseStudyFor(widget.projectName),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: InkWell(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          onTap: widget.onTap,
          onFocusChange: widget.onFocusChange,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: AnimatedContainer(
            duration: reduceMotion ? Duration.zero : AppMotion.snap,
            curve: AppMotion.easeOutSnappy,
            constraints: const BoxConstraints(minHeight: 44),
            padding: EdgeInsets.symmetric(
              vertical: 11,
              horizontal: widget.isDesktop ? 16 : 12,
            ),
            decoration: BoxDecoration(
              color: activeBg,
              gradient: filled
                  ? LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.lerp(
                          widget.scheme.primary,
                          Colors.white,
                          widget.isDark ? 0.18 : 0.08,
                        )!,
                        Color.lerp(
                          widget.scheme.primary,
                          Colors.black,
                          0.06,
                        )!,
                      ],
                    )
                  : null,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: filled && widget.isDark
                  ? Border.all(color: Colors.white.withValues(alpha: 0.22))
                  : null,
              boxShadow: filled
                  ? [
                      BoxShadow(
                        color: (widget.isDark
                                ? widget.scheme.primary
                                : AppColors.ink950)
                            .withValues(alpha: 0.18),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: ExcludeSemantics(
              child: AnimatedScale(
                scale: !reduceMotion && _isPressed ? 0.96 : 1.0,
                duration: reduceMotion
                    ? Duration.zero
                    : (_isPressed ? AppMotion.micro : AppMotion.snap),
                curve: AppMotion.easeOutSnappy,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        AppLocalizations.of(context)!.uiReadCaseStudy,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: fg,
                          fontSize: AppTypography.body,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: widget.isDesktop ? 6 : 4),
                    AnimatedSlide(
                      offset: !reduceMotion && widget.isHovered
                          ? Offset(isRtl ? -0.18 : 0.18, 0)
                          : Offset.zero,
                      duration: reduceMotion ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      child: DirIcon(
                        Icons.arrow_forward_rounded,
                        size: widget.isDesktop ? 15 : 14,
                        color: fg,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
