part of 'credential_reach_card.dart';

class _ReachUtilityButtons extends StatelessWidget {
  const _ReachUtilityButtons({
    required this.l10n,
    required this.btnStyle,
    required this.onOpenCv,
    required this.onOpenUrl,
  });

  final AppLocalizations l10n;
  final ButtonStyle btnStyle;
  final VoidCallback onOpenCv;
  final ValueChanged<String> onOpenUrl;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        HoverNudgeIcon(
          hoverOffset: const Offset(0, 0.10),
          builder: (context, wrapIcon) => OutlinedButton.icon(
            onPressed: onOpenCv,
            icon: wrapIcon(
              Icon(Icons.download_rounded, size: 17, color: context.accentText),
            ),
            label: Text(l10n.navResume),
            style: btnStyle.copyWith(
              side: WidgetStatePropertyAll(
                BorderSide(color: context.accentText.withValues(alpha: 0.42)),
              ),
            ),
          ),
        ),
        HoverNudgeIcon(
          builder: (context, wrapIcon) => OutlinedButton.icon(
            onPressed: () => onOpenUrl(ProfileLinks.linkedIn),
            icon: wrapIcon(
              Icon(
                Icons.open_in_new_rounded,
                size: 16,
                color: context.mutedText,
              ),
            ),
            label: Text(l10n.contactLinkedin),
            style: btnStyle,
          ),
        ),
        HoverNudgeIcon(
          hoverOffset: const Offset(0.10, 0),
          builder: (context, wrapIcon) => OutlinedButton.icon(
            onPressed: () => onOpenUrl(ProfileLinks.github),
            icon: wrapIcon(
              Icon(Icons.code_rounded, size: 17, color: context.mutedText),
            ),
            label: Text(l10n.contactGithub),
            style: btnStyle,
          ),
        ),
        TactilePressWrapper(
          child: OutlinedButton.icon(
            onPressed: () =>
                showQuickProfile(context, onDownloadResume: onOpenCv),
            icon: Icon(
              Icons.badge_rounded,
              size: 17,
              color: context.accentText,
            ),
            label: Text(l10n.quickProfileTitle),
            style: btnStyle,
          ),
        ),
      ],
    );
  }
}

class _ReachDirectChannels extends StatelessWidget {
  const _ReachDirectChannels({
    required this.l10n,
    required this.btnStyle,
    required this.onOpenUrl,
  });

  final AppLocalizations l10n;
  final ButtonStyle btnStyle;
  final ValueChanged<String> onOpenUrl;

  @override
  Widget build(BuildContext context) {
    return DetailDisclosure(
      label: l10n.contactMore,
      subtitle:
          '${l10n.contactWhatsapp} · ${l10n.contactCall} · ${l10n.contactVcard}',
      trailingBadge: '3',
      children: [
        const SizedBox(height: AppSpacing.xs),
        SelectableText(
          ltrAlways(context, ProfileLinks.phoneDisplay),
          style: TextStyle(
            fontFamily: AppTypography.bodyFont,
            fontSize: AppTypography.lead,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
            color: context.onSurface,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            TactilePressWrapper(
              child: OutlinedButton.icon(
                onPressed: () => onOpenUrl(ProfileLinks.whatsApp),
                icon: Icon(
                  Icons.chat_rounded,
                  size: 16,
                  color: context.sequenceLine,
                ),
                label: Text(l10n.contactWhatsapp),
                style: btnStyle,
              ),
            ),
            TactilePressWrapper(
              child: OutlinedButton.icon(
                onPressed: () => onOpenUrl('tel:${ProfileLinks.phoneRaw}'),
                icon: Icon(
                  Icons.call_rounded,
                  size: 16,
                  color: context.mutedText,
                ),
                label: Text(l10n.contactCall),
                style: btnStyle,
              ),
            ),
            TactilePressWrapper(
              child: OutlinedButton.icon(
                onPressed: () => VCardQrDialog.show(context),
                icon: Icon(
                  Icons.qr_code_2_rounded,
                  size: 17,
                  color: context.accentText,
                ),
                label: Text(l10n.contactVcard),
                style: btnStyle,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
