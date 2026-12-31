import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/career_facts.dart';

/// Scannable 2x2 recruiter readiness grid summarizing target role & tenure,
/// Czechia work eligibility, graduate study, and working languages directly inside
/// `CredentialHolderCard`. Takes [availableWidth] directly so it stays safe
/// inside `CredentialSheet`'s `IntrinsicHeight`.
class RoleFitReadinessGrid extends StatelessWidget {
  const RoleFitReadinessGrid({super.key, required this.availableWidth});

  final double availableWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final years = CareerFacts.yearsOfExperience();
    final facts = <(String, String)>[
      (
        l10n.quickProfileRole,
        '${l10n.introRoleLine} · ${l10n.quickProfileYears(years)}',
      ),
      (l10n.heroFactLanguagesLabel, l10n.heroFactLanguagesValue),
      (l10n.heroFactPermitLabel, l10n.cardFactPermitValue),
      (l10n.heroFactStudyLabel, l10n.cardFactStudyValue),
    ];

    final twoColumns = availableWidth >= 320 &&
        MediaQuery.textScalerOf(context).scale(16) <= 22;

    if (!twoColumns) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < facts.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.xs),
            _RoleFitTile(label: facts[i].$1, value: facts[i].$2),
          ],
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < facts.length; i += 2) ...[
          if (i > 0) const SizedBox(height: AppSpacing.xs),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _RoleFitTile(label: facts[i].$1, value: facts[i].$2),
                ),
                if (i + 1 < facts.length) ...[
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: _RoleFitTile(
                      label: facts[i + 1].$1,
                      value: facts[i + 1].$2,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _RoleFitTile extends StatelessWidget {
  const _RoleFitTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smd,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
        border: Border.all(color: context.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: AppTypography.label,
              fontWeight: FontWeight.w700,
              color: context.accentText,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: AppTypography.caption,
              color: context.onSurface,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
