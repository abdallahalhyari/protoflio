import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/experience/domain/entities/experience.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Mode toggle bar switching between Quick Summary and the structured CV view.
class QuickProfileModeTabs extends StatelessWidget {
  const QuickProfileModeTabs({
    super.key,
    required this.showCvPreview,
    required this.summaryLabel,
    required this.cvLabel,
    required this.accent,
    required this.onChanged,
  });

  final bool showCvPreview;
  final String summaryLabel;
  final String cvLabel;
  final Color accent;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
        border: Border.all(color: context.glassBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ProfileTabButton(
              key: const Key('quick_profile_tab_summary'),
              label: summaryLabel,
              icon: Icons.fact_check_rounded,
              selected: !showCvPreview,
              accent: accent,
              onTap: () => onChanged(false),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _ProfileTabButton(
              key: const Key('quick_profile_tab_cv'),
              label: cvLabel,
              icon: Icons.description_rounded,
              selected: showCvPreview,
              accent: accent,
              onTap: () => onChanged(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTabButton extends StatelessWidget {
  const _ProfileTabButton({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected
            ? accent.withValues(alpha: isDark ? 0.16 : 0.10)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      size: 15,
                      color: selected ? accent : context.mutedText,
                    ),
                    const SizedBox(width: AppSpacing.xs + 2),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: AppTypography.caption,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w600,
                          color:
                              selected ? context.onSurface : context.mutedText,
                        ),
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

/// Structured in-dialog CV dossier view listing experience, education, and
/// certifications inside [QuickProfileCard].
class QuickProfileCvDossier extends StatelessWidget {
  const QuickProfileCvDossier({
    super.key,
    required this.l10n,
    required this.accent,
    required this.experiences,
    required this.education,
    required this.certifications,
  });

  final AppLocalizations l10n;
  final Color accent;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> certifications;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.tonalSurface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: context.glassBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Abdallah Alhyari',
                style: TextStyle(
                  fontSize: AppTypography.lead,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${l10n.introRoleLine} · ${l10n.introLocation}',
                style: TextStyle(
                  fontSize: AppTypography.caption,
                  color: context.mutedText,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${ProfileLinks.email} · linkedin.com/in/abdallah-alhyari-95b915201',
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  fontSize: AppTypography.label,
                  color: accent,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        QuickProfileFact(
          l10n.quickProfileRecent,
          null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final e in experiences)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: '${e.role} · ${e.company}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: '  ${e.period}',
                            style: TextStyle(color: context.mutedText),
                          ),
                        ]),
                        style: const TextStyle(
                          fontSize: AppTypography.body,
                          height: 1.4,
                        ),
                      ),
                      if (e.highlights.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        for (final h in e.highlights.take(2))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text(
                              '• $h',
                              style: TextStyle(
                                fontSize: AppTypography.caption,
                                color: context.mutedText,
                                height: 1.4,
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
        QuickProfileFact(
          l10n.quickProfileEducation,
          null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final edu in education)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: edu.degree,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: ' · ${edu.institution} (${edu.period})',
                            style: TextStyle(color: context.mutedText),
                          ),
                        ]),
                        style: const TextStyle(
                          fontSize: AppTypography.body,
                          height: 1.4,
                        ),
                      ),
                      if (edu.note != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            edu.note!,
                            style: TextStyle(
                              fontSize: AppTypography.caption,
                              color: context.mutedText,
                              height: 1.35,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        QuickProfileFact(
          l10n.quickProfileCertifications,
          null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final cert in certifications)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '• $cert',
                    style: const TextStyle(
                      fontSize: AppTypography.caption,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Labeled key/value or custom-content divider row inside Quick Profile.
class QuickProfileFact extends StatelessWidget {
  const QuickProfileFact(this.label, this.value, {super.key, this.child});

  final String label;
  final String? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.label,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
              color: context.accentText,
            ),
          ),
          const SizedBox(height: 3),
          child ??
              Text(
                value!,
                style: const TextStyle(
                  fontSize: AppTypography.body,
                  fontWeight: FontWeight.w600,
                  height: 1.45,
                ),
              ),
        ],
      ),
    );
  }
}
