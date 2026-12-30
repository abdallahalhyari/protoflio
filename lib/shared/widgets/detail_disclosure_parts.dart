part of 'detail_disclosure.dart';

class _DisclosureSubtitle extends StatelessWidget {
  const _DisclosureSubtitle({
    required this.subtitle,
    required this.maxLines,
    required this.preview,
  });

  final String subtitle;
  final int? maxLines;
  final Animation<double> preview;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizeTransition(
        sizeFactor: preview,
        alignment: AlignmentDirectional.topStart,
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              subtitle,
              textDirection: textDirectionFor(context, subtitle),
              textAlign: rtlAlignedStart(context, subtitle),
              maxLines: maxLines,
              overflow: maxLines != null ? TextOverflow.ellipsis : null,
              style: TextStyle(
                fontSize: AppTypography.caption,
                color: context.mutedText,
                height: 1.4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DisclosureCountBadge extends StatelessWidget {
  const _DisclosureCountBadge({
    required this.badge,
    required this.open,
  });

  final String badge;
  final bool open;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control - 2),
        border: Border.all(
          color: open
              ? context.accentText
                  .withValues(alpha: context.isDarkMode ? 0.34 : 0.26)
              : context.glassBorder,
        ),
      ),
      child: Text(
        badge,
        style: TextStyle(
          fontFamily: AppTypography.monoFont,
          fontSize: AppTypography.label,
          fontWeight: FontWeight.w600,
          color: open ? context.accentText : context.mutedText,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

class _DisclosureChevron extends StatelessWidget {
  const _DisclosureChevron({
    required this.open,
    required this.hovered,
    required this.instant,
    required this.idleColor,
  });

  final bool open;
  final bool hovered;
  final bool instant;
  final Color idleColor;

  @override
  Widget build(BuildContext context) {
    final active = open || hovered;
    return AnimatedContainer(
      duration: instant ? Duration.zero : AppMotion.snap,
      curve: AppMotion.easeOutSnappy,
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: open
            ? context.accentText
                .withValues(alpha: context.isDarkMode ? 0.14 : 0.10)
            : (hovered ? context.tonalSurfaceHover : Colors.transparent),
        border: Border.all(
          color: active
              ? context.accentText
                  .withValues(alpha: context.isDarkMode ? 0.38 : 0.28)
              : context.divider,
        ),
      ),
      alignment: Alignment.center,
      child: AnimatedRotation(
        turns: open ? .5 : 0,
        duration:
            instant ? Duration.zero : (open ? AppMotion.snap : AppMotion.xs),
        curve: AppMotion.easeOutSnappy,
        child: Icon(
          Icons.expand_more_rounded,
          size: 20,
          color: active ? context.accentText : idleColor,
        ),
      ),
    );
  }
}
