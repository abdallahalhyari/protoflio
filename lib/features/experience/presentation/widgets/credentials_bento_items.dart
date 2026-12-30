part of 'credentials_bento_card.dart';

class _BentoSectionSubhead extends StatelessWidget {
  const _BentoSectionSubhead({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Semantics(
        header: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 2.5,
              height: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    context.accentText,
                    context.accentText.withValues(alpha: 0.25),
                  ],
                ),
                borderRadius: BorderRadius.circular(AppRadius.xxs),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: AppTypography.headingFamily(rtl: rtl),
                  color: context.onSurface,
                  fontSize: rtl ? AppTypography.title : 26,
                  fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
                  letterSpacing: 0,
                  height: 1.15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BentoCredentialRow extends StatelessWidget {
  const _BentoCredentialRow({
    required this.title,
    required this.lines,
    required this.icon,
    required this.iconColor,
    this.isLast = false,
    this.footer,
  });

  final String title;
  final List<String> lines;
  final IconData icon;
  final Color iconColor;
  final bool isLast;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final muted = TextStyle(
      color: context.mutedText,
      fontSize: AppTypography.body,
      height: 1.50,
    );
    return Container(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      margin: EdgeInsets.only(bottom: isLast ? 0 : 12),
      decoration: isLast
          ? null
          : BoxDecoration(
              border: Border(bottom: BorderSide(color: context.divider)),
            ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            margin: const EdgeInsetsDirectional.only(top: 1, end: 12),
            decoration: BoxDecoration(
              color: iconColor.withValues(
                alpha: context.isDarkMode ? 0.14 : 0.10,
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: iconColor.withValues(
                  alpha: context.isDarkMode ? 0.28 : 0.22,
                ),
              ),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 15, color: iconColor),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  textDirection: textDirectionFor(context, title),
                  textAlign: rtlAlignedStart(context, title),
                  style: TextStyle(
                    color: context.onSurface,
                    fontSize: AppTypography.body,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
                if (lines.isNotEmpty) const SizedBox(height: 2),
                for (final line in lines)
                  Text(
                    line,
                    textDirection: textDirectionFor(context, line),
                    textAlign: rtlAlignedStart(context, line),
                    style: muted,
                  ),
                if (footer != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  footer!,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RaqibJoEducationLink extends StatelessWidget {
  const _RaqibJoEducationLink({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = context.adaptiveAccentText(context.accentText);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: const Key('edu_raqibjo_link'),
          onTap: () {
            SoundService.instance.playClick();
            Analytics.event('education_capstone_click', params: {
              'study': 'raqibjo',
            });
            CaseStudyRouter.push(context, 'raqibjo');
          },
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: isDark ? 0.12 : 0.08),
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: accent.withValues(alpha: isDark ? 0.34 : 0.26),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.menu_book_rounded, size: 14, color: accent),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: accent,
                        fontSize: AppTypography.caption,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  DirIcon(Icons.arrow_forward_rounded, size: 14, color: accent),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
