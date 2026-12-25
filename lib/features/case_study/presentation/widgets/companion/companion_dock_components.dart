import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reading_companion.dart';

class CompanionDockDivider extends StatelessWidget {
  const CompanionDockDivider({super.key, required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 18,
      color: context.glassBorderStrong,
    );
  }
}

class CompanionChapterPill extends StatefulWidget {
  const CompanionChapterPill({
    super.key,
    required this.chapter,
    required this.isActive,
    required this.isCompact,
    required this.isDark,
    required this.onTap,
  });

  final CaseStudyChapter chapter;
  final bool isActive;
  final bool isCompact;
  final bool isDark;
  final VoidCallback onTap;

  @override
  State<CompanionChapterPill> createState() => _CompanionChapterPillState();
}

class _CompanionChapterPillState extends State<CompanionChapterPill> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final isActive = widget.isActive;
    final reduceMotion = AppMedia.reduceMotion(context);
    final activeTone = context.accentText;

    final label =
        widget.isCompact ? widget.chapter.shortLabel : widget.chapter.label;

    return Semantics(
      button: true,
      selected: isActive,
      label: AppLocalizations.of(context)!.studyChapter(widget.chapter.label),
      child: Tooltip(
        message:
            AppLocalizations.of(context)!.studyJumpTo(widget.chapter.label),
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
          child: GestureDetector(
            key: Key('case_study_chapter_${widget.chapter.id}'),
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            onTap: widget.onTap,
            behavior: HitTestBehavior.opaque,
            child: AnimatedScale(
              scale: !reduceMotion && _pressed ? 0.96 : 1.0,
              duration: reduceMotion
                  ? Duration.zero
                  : (_pressed ? AppMotion.micro : AppMotion.snap),
              curve: AppMotion.easeOutSnappy,
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                padding: EdgeInsets.symmetric(
                  horizontal: widget.isCompact ? 9 : 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? activeTone.withValues(alpha: isDark ? 0.16 : 0.10)
                      : (_hovered
                          ? context.tonalSurfaceHover
                          : Colors.transparent),
                  borderRadius: BorderRadius.circular(AppRadius.control - 2),
                  border: Border.all(
                    color: isActive
                        ? activeTone.withValues(alpha: isDark ? 0.36 : 0.28)
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isActive) ...[
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: activeTone,
                        ),
                      ),
                      const SizedBox(width: 5),
                    ],
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: AppTypography.label,
                        fontWeight:
                            isActive ? FontWeight.w700 : FontWeight.w600,
                        color: isActive
                            ? activeTone
                            : (_hovered
                                ? context.onSurface
                                : context.mutedText),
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

class CompanionBackToTopPill extends StatefulWidget {
  const CompanionBackToTopPill({
    super.key,
    required this.onTap,
    required this.isDark,
    required this.isCompact,
  });

  final VoidCallback onTap;
  final bool isDark;
  final bool isCompact;

  @override
  State<CompanionBackToTopPill> createState() => _CompanionBackToTopPillState();
}

class _CompanionBackToTopPillState extends State<CompanionBackToTopPill> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final reduceMotion = AppMedia.reduceMotion(context);
    final accent = isDark ? AppColors.goldSoft : AppColors.goldDeep;

    return Semantics(
      button: true,
      label: AppLocalizations.of(context)!.studyBackToTop,
      child: Tooltip(
        message: AppLocalizations.of(context)!.studyBackToTop,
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
          child: GestureDetector(
            key: const Key('case_study_back_to_top'),
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            onTap: widget.onTap,
            behavior: HitTestBehavior.opaque,
            child: AnimatedScale(
              scale: !reduceMotion && _pressed ? 0.95 : 1.0,
              duration: reduceMotion
                  ? Duration.zero
                  : (_pressed ? AppMotion.micro : AppMotion.snap),
              curve: AppMotion.easeOutSnappy,
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                padding: EdgeInsets.symmetric(
                  horizontal: widget.isCompact ? 8 : 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _hovered
                      ? accent.withValues(alpha: isDark ? 0.16 : 0.10)
                      : context.tonalSurface,
                  borderRadius: BorderRadius.circular(AppRadius.control - 2),
                  border: Border.all(
                    color: _hovered
                        ? accent.withValues(alpha: 0.35)
                        : context.divider,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSlide(
                      offset: !reduceMotion && _hovered
                          ? const Offset(0, -0.15)
                          : Offset.zero,
                      duration: reduceMotion ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      child: Icon(
                        Icons.arrow_upward_rounded,
                        size: 13,
                        color: _hovered ? accent : context.mutedText,
                      ),
                    ),
                    if (!widget.isCompact) ...[
                      const SizedBox(width: 4),
                      Text(
                        AppLocalizations.of(context)!.studyTop,
                        style: TextStyle(
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                          color: _hovered ? accent : context.mutedText,
                        ),
                      ),
                    ],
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
