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
  });

  final bool visible;
  final List<CaseStudyChapter> chapters;
  final String? activeChapterId;
  final ValueChanged<CaseStudyChapter> onChapterTap;
  final VoidCallback onBackToTop;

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
    if (activeId == null ||
        MediaQuery.sizeOf(context).width < AppBreakpoints.tablet) {
      return;
    }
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
      bottom: (isCompact ? 10 : 16) + MediaQuery.paddingOf(context).bottom,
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
              child: ExcludeSemantics(
                excluding: !widget.visible,
                child: ExcludeFocus(
                  excluding: !widget.visible,
                  child: IgnorePointer(
                    ignoring: !widget.visible,
                    child: Container(
                      key: const Key('case_study_chapter_dock'),
                      constraints: BoxConstraints(
                          maxWidth: math.max(0.0, screenWidth - 24)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.control),
                        boxShadow: context.dockShadows,
                      ),
                      child: ConditionalBlur(
                        sigma: 20,
                        borderRadius: BorderRadius.circular(AppRadius.control),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: context.dockSurface,
                            borderRadius:
                                BorderRadius.circular(AppRadius.control),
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
                                  child: CompanionChapterMenu(
                                    chapters: widget.chapters,
                                    activeChapterId: widget.activeChapterId,
                                    onChapterTap: widget.onChapterTap,
                                  ),
                                )
                              else
                                Flexible(
                                  child: EdgeFadeScroller(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: _buildChapters(),
                                    ),
                                  ),
                                ),
                              SizedBox(width: isCompact ? 4 : 8),
                              const CompanionDockDivider(),
                              SizedBox(width: isCompact ? 4 : 8),
                              CompanionBackToTopPill(
                                onTap: widget.onBackToTop,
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
        ),
      ),
    );
  }

  List<Widget> _buildChapters() {
    final list = <Widget>[];
    for (int i = 0; i < widget.chapters.length; i++) {
      final ch = widget.chapters[i];
      if (i > 0) list.add(const SizedBox(width: 4));
      list.add(KeyedSubtree(
        key: _keyFor(ch.id),
        child: CompanionChapterPill(
          chapter: ch,
          isActive: ch.id == widget.activeChapterId,
          onTap: () => widget.onChapterTap(ch),
        ),
      ));
    }
    return list;
  }
}
