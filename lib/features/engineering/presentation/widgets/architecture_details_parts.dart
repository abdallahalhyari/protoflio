part of 'architecture_details.dart';

/// The write-ups are English: left to right, full width, in every
/// language, while the headings around them follow the reader's.
class _English extends StatelessWidget {
  const _English(this.child);
  final Widget child;

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(width: double.infinity, child: child),
      );
}

class _Subhead extends StatelessWidget {
  const _Subhead(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Semantics(
        header: true,
        headingLevel: 3,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 8,
                height: 2,
                margin: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: context.accentText,
                  borderRadius: BorderRadius.circular(AppRadius.xxs),
                ),
              ),
            ),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  color: context.sequenceLine,
                  fontSize: AppTypography.caption,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One safeguard, marked with a flat tonal check badge.
class _Safeguard extends StatelessWidget {
  const _Safeguard({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final rule = context.sequenceLine;
    final isDark = context.isDarkMode;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Container(
              width: 20,
              height: 20,
              margin: const EdgeInsetsDirectional.only(top: 1, end: 10),
              decoration: BoxDecoration(
                color: rule.withValues(alpha: isDark ? 0.14 : 0.10),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(Icons.check_rounded, size: 12, color: rule),
            ),
          ),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}

/// Tactile secondary CTA for external reference code, with responsive press
/// compression, mouse-only hover response, and directional arrow nudge.
class _SampleCodeButton extends StatelessWidget {
  const _SampleCodeButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final nudge = isRtl ? -0.14 : 0.14;

    return TactileInkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadius.control),
      builder: (context, hovered, focused) {
        return Container(
          constraints: const BoxConstraints(minHeight: 48),
          decoration: BoxDecoration(
            color: hovered ? context.tonalSurfaceHover : context.tonalSurface,
            borderRadius: BorderRadius.circular(AppRadius.control),
            border: Border.all(
              color: focused
                  ? scheme.primary
                  : (hovered
                      ? context.accentText.withValues(alpha: 0.45)
                      : context.glassBorderStrong),
              width: focused ? 1.5 : 1.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.smd + 2,
              vertical: AppSpacing.sm + 2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.code_rounded,
                    size: 17,
                    color: context.accentText,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: AppTypography.body,
                      fontWeight: FontWeight.w600,
                      color: context.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                ExcludeSemantics(
                  child: AnimatedSlide(
                    offset: hovered && !reduce ? Offset(nudge, 0) : Offset.zero,
                    duration: reduce ? Duration.zero : AppMotion.chipHover,
                    curve: AppMotion.easeOutSnappy,
                    child: DirIcon(
                      Icons.arrow_forward_rounded,
                      size: 15,
                      color: hovered ? context.accentText : context.mutedText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
