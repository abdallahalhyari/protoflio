part of 'skills_evidence_dossier.dart';

class _DossierHeaderRow extends StatelessWidget {
  const _DossierHeaderRow({
    required this.skill,
    required this.counter,
    this.onPrevious,
    this.onNext,
  });

  final Skill skill;
  final String counter;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tier = skillDepthTier(skill.level);
    final isPrimary = tier == SkillDepthTier.primary;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            EditorialChip(
              label: skillCategoryLabel(l10n, skill.category),
              icon: skillCategoryIcon(skill.category),
              tone: ChipTone.platinum,
              variant: ChipVariant.outline,
              dense: true,
            ),
            EditorialChip(
              label: skillDepthTierLabel(l10n, tier),
              tone: isPrimary ? ChipTone.amber : ChipTone.neutral,
              variant: isPrimary ? ChipVariant.filled : ChipVariant.outline,
              dense: true,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: Text(
                counter,
                textDirection: TextDirection.ltr,
                style: TextStyle(
                  color: context.sequenceLine,
                  fontFamily: AppTypography.monoFont,
                  fontSize: AppTypography.caption,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
        if (onPrevious != null && onNext != null)
          Wrap(spacing: AppSpacing.sm, children: [
            TactileStepButton(
                tooltip: l10n.skillPrevious,
                icon: Icons.arrow_back_rounded,
                onPressed: onPrevious),
            TactileStepButton(
                tooltip: l10n.skillNext,
                icon: Icons.arrow_forward_rounded,
                onPressed: onNext),
          ]),
      ],
    );
  }
}

class _SkillContractCallout extends StatelessWidget {
  const _SkillContractCallout({
    required this.label,
    required this.pattern,
  });

  final String label;
  final String pattern;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smd,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
        border: Border.all(color: context.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: context.mutedText,
              fontSize: AppTypography.label,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            pattern,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.caption,
              color: context.onSurface,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
