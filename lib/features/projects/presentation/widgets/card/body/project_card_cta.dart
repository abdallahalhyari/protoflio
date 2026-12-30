import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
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
  bool _selfHovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final goldText = context.accentText;
    final reduceMotion = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final hovered = widget.isHovered || _selfHovered;
    final filled = widget.solid || hovered;
    final fg = filled ? widget.scheme.onPrimary : goldText;
    final base = widget.scheme.primary;
    final activeBg =
        filled ? base : base.withValues(alpha: widget.isDark ? 0.14 : 0.10);

    final gradient = filled
        ? LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: widget.isDark
                ? [
                    Color.lerp(base, Colors.white, hovered ? 0.24 : 0.14)!,
                    base,
                    Color.lerp(base, Colors.black, 0.08)!,
                  ]
                : [
                    Color.lerp(base, Colors.white, hovered ? 0.16 : 0.08)!,
                    base,
                    Color.lerp(base, Colors.black, 0.12)!,
                  ],
            stops: const [0.0, 0.52, 1.0],
          )
        : null;

    return Semantics(
      button: true,
      label: AppLocalizations.of(context)!.readCaseStudyFor(widget.projectName),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: 1.0,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _selfHovered = true);
            }
          },
          onExit: (_) {
            if (_selfHovered) setState(() => _selfHovered = false);
          },
          child: InkWell(
            onTapDown: (_) => setState(() => _isPressed = true),
            onTapUp: (_) => setState(() => _isPressed = false),
            onTapCancel: () => setState(() => _isPressed = false),
            onTap: widget.onTap,
            onFocusChange: (value) {
              setState(() => _focused = value);
              widget.onFocusChange?.call(value);
            },
            borderRadius: BorderRadius.circular(AppRadius.control),
            child: AnimatedScale(
              scale: !reduceMotion && _isPressed ? 0.97 : 1.0,
              duration: reduceMotion
                  ? Duration.zero
                  : (_isPressed ? AppMotion.micro : AppMotion.snap),
              curve: AppMotion.easeOutSnappy,
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                constraints: const BoxConstraints(minHeight: 44),
                padding: EdgeInsets.symmetric(
                  vertical: 11,
                  horizontal: widget.isDesktop ? 18 : 14,
                ),
                decoration: BoxDecoration(
                  color: activeBg,
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                    width: 2,
                    color: _focused
                        ? widget.scheme.onSurface
                        : filled
                            ? (widget.isDark
                                ? Colors.white
                                    .withValues(alpha: hovered ? 0.34 : 0.22)
                                : Colors.black.withValues(alpha: 0.12))
                            : goldText.withValues(alpha: 0.28),
                  ),
                  boxShadow: filled && hovered
                      ? [
                          BoxShadow(
                            color: base.withValues(
                              alpha: widget.isDark ? 0.26 : 0.20,
                            ),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : null,
                ),
                child: ExcludeSemantics(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          AppLocalizations.of(context)!.uiReadCaseStudy,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: fg,
                            fontSize: AppTypography.body,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: widget.isDesktop ? 7 : 5),
                      AnimatedSlide(
                        offset: !reduceMotion && hovered
                            ? Offset(isRtl ? -0.22 : 0.22, 0)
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
      ),
    );
  }
}
