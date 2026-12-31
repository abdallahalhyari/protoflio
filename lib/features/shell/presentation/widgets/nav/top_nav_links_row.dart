part of 'top_nav.dart';

/// Measured horizontal navigation links row with gliding active underline and
/// paired Resume CTA button.
class _TopNavCluster extends StatelessWidget {
  const _TopNavCluster({
    required this.rowKey,
    required this.itemKeys,
    required this.current,
    required this.denseLinks,
    required this.compactResume,
    required this.width,
    required this.activeRect,
    required this.onScheduleMeasure,
  });

  final GlobalKey rowKey;
  final List<GlobalKey> itemKeys;
  final int current;
  final bool denseLinks;
  final bool compactResume;
  final double width;
  final Rect? activeRect;
  final void Function(int current, String signature) onScheduleMeasure;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final resumeLabel = l10n.navResume;

    void onResume() {
      HapticFeedback.lightImpact();
      SoundService.instance.playClick();
      CvService.open(context);
    }

    final resumeStyle = OutlinedButton.styleFrom(
      minimumSize: Size(compactResume ? 50 : 56, 44),
      backgroundColor: context.tonalSurface,
      foregroundColor: context.accentText,
      side: BorderSide(color: context.glassBorderStrong),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      padding:
          EdgeInsets.symmetric(horizontal: compactResume ? 8 : 16, vertical: 8),
      visualDensity: VisualDensity.standard,
    );

    return RepaintBoundary(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: EdgeFadeScroller(
                child: Builder(
                  builder: (context) {
                    final labels = TopNav.getLabels(context);
                    final reduce = AppMedia.reduceMotion(context);
                    final rtl = Directionality.of(context);
                    onScheduleMeasure(
                      current,
                      '$current:${labels.length}:$denseLinks:$rtl:${width.round()}',
                    );
                    final indicatorInset = denseLinks ? 10.0 : 12.0;
                    final rect = activeRect;
                    return Stack(
                      key: rowKey,
                      clipBehavior: Clip.none,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (var i = 0; i < labels.length; i++)
                              KeyedSubtree(
                                key: itemKeys[i],
                                child: NavItem(
                                  label: labels[i],
                                  active: current == i,
                                  dense: denseLinks,
                                  showIndicator: rect == null,
                                  onTap: () {
                                    if (i == current) return;
                                    HapticFeedback.selectionClick();
                                    SoundService.instance.playSelection();
                                    HomeController.of(context).goTo(i);
                                  },
                                ),
                              ),
                          ],
                        ),
                        if (rect != null)
                          AnimatedPositioned(
                            left: rect.left + indicatorInset,
                            width: math.max(
                              12.0,
                              rect.width - (indicatorInset * 2),
                            ),
                            bottom: 4,
                            duration: reduce ? Duration.zero : AppMotion.snap,
                            curve: AppMotion.easeOutSnappy,
                            child: IgnorePointer(
                              child: ExcludeSemantics(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: context.accentText,
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.hairline,
                                    ),
                                  ),
                                  child: const SizedBox(height: 2),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm + 2),
          MergeSemantics(
            child: Semantics(
              button: true,
              label: l10n.downloadResumePdf,
              child: compactResume
                  ? Tooltip(
                      message: resumeLabel,
                      excludeFromSemantics: true,
                      child: OutlinedButton(
                        onPressed: onResume,
                        style: resumeStyle,
                        child: const Icon(Icons.download_rounded, size: 16),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: onResume,
                      icon: const Icon(Icons.download_rounded, size: 15),
                      label: Text(
                        resumeLabel,
                        semanticsLabel: '',
                        style: const TextStyle(
                          fontSize: AppTypography.body,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: resumeStyle,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
