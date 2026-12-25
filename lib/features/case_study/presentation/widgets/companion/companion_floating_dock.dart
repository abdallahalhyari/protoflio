import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reading_companion.dart';
import 'package:profile/features/case_study/presentation/widgets/companion/companion_dock_components.dart';

class CompanionFloatingChapterDock extends StatefulWidget {
  const CompanionFloatingChapterDock({
    super.key,
    required this.visible,
    required this.chapters,
    required this.activeChapterId,
    required this.onChapterTap,
    required this.onBackToTop,
    required this.isDark,
  });

  final bool visible;
  final List<CaseStudyChapter> chapters;
  final String? activeChapterId;
  final ValueChanged<CaseStudyChapter> onChapterTap;
  final VoidCallback onBackToTop;
  final bool isDark;

  @override
  State<CompanionFloatingChapterDock> createState() =>
      _CompanionFloatingChapterDockState();
}

class _CompanionFloatingChapterDockState
    extends State<CompanionFloatingChapterDock> {
  final Map<String, GlobalKey> _chapterKeys = {};

  GlobalKey _keyFor(String id) =>
      _chapterKeys.putIfAbsent(id, () => GlobalKey(debugLabel: 'dock_$id'));

  @override
  void didUpdateWidget(CompanionFloatingChapterDock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.activeChapterId != oldWidget.activeChapterId ||
        (widget.visible && !oldWidget.visible)) {
      _scrollActiveIntoView();
    }
  }

  void _scrollActiveIntoView() {
    final activeId = widget.activeChapterId;
    if (activeId == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ctx = _chapterKeys[activeId]?.currentContext;
      if (ctx == null || !ctx.mounted) return;
      final reduce = AppMedia.reduceMotion(context);
      Scrollable.ensureVisible(
        ctx,
        alignment: 0.5,
        duration: reduce ? Duration.zero : AppMotion.snap,
        curve: AppMotion.easeOutSnappy,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < AppBreakpoints.tablet;
    final reduce = AppMedia.reduceMotion(context);

    return Positioned(
      bottom: isCompact ? 16 : 24,
      left: 12,
      right: 12,
      child: Center(
        child: RepaintBoundary(
          child: AnimatedSlide(
            offset:
                (reduce || widget.visible) ? Offset.zero : const Offset(0, 1.4),
            duration: reduce ? Duration.zero : AppMotion.entry,
            curve: AppMotion.easeOutSnappy,
            child: AnimatedOpacity(
              opacity: widget.visible ? 1.0 : 0.0,
              duration: reduce ? AppMotion.reducedFade : AppMotion.snap,
              curve: AppMotion.easeOutSnappy,
              child: IgnorePointer(
                ignoring: !widget.visible,
                child: Container(
                  key: const Key('case_study_chapter_dock'),
                  constraints:
                      BoxConstraints(maxWidth: math.max(0.0, screenWidth - 24)),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    boxShadow: context.dockShadows,
                  ),
                  child: ConditionalBlur(
                    sigma: 20,
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: context.dockSurface,
                        borderRadius: BorderRadius.circular(AppRadius.control),
                        border: Border.all(
                          color: context.dockBorder,
                        ),
                      ),
                      child: Row(
                        mainAxisSize:
                            isCompact ? MainAxisSize.max : MainAxisSize.min,
                        children: [
                          if (isCompact)
                            Expanded(
                              child: EdgeFadeScroller(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: _buildChapters(isCompact: true),
                                ),
                              ),
                            )
                          else
                            Flexible(
                              child: EdgeFadeScroller(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: _buildChapters(isCompact: false),
                                ),
                              ),
                            ),
                          const SizedBox(width: 8),
                          CompanionDockDivider(isDark: widget.isDark),
                          const SizedBox(width: 8),
                          CompanionBackToTopPill(
                            onTap: widget.onBackToTop,
                            isDark: widget.isDark,
                            isCompact: isCompact,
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
      ),
    );
  }

  List<Widget> _buildChapters({required bool isCompact}) {
    final list = <Widget>[];
    for (int i = 0; i < widget.chapters.length; i++) {
      final ch = widget.chapters[i];
      if (i > 0) list.add(const SizedBox(width: 4));
      list.add(KeyedSubtree(
        key: _keyFor(ch.id),
        child: CompanionChapterPill(
          chapter: ch,
          isActive: ch.id == widget.activeChapterId,
          isCompact: isCompact,
          isDark: widget.isDark,
          onTap: () => widget.onChapterTap(ch),
        ),
      ));
    }
    return list;
  }
}
