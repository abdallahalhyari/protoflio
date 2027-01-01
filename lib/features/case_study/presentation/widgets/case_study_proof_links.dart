import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/proof_action_pill.dart';

/// Resolved case study destination derived from an employer or proof mention.
@immutable
class CaseStudyProofTarget {
  const CaseStudyProofTarget({
    required this.slug,
    required this.company,
    required this.shortLabel,
  });

  final String slug;
  final String company;
  final String shortLabel;
}

const _allTargets = <CaseStudyProofTarget>[
  CaseStudyProofTarget(
    slug: 'nathealth',
    company: 'NatHealth',
    shortLabel: 'NatHealth',
  ),
  CaseStudyProofTarget(
    slug: 'eskadenia',
    company: 'ESKADENIA Software',
    shortLabel: 'ESKADENIA Software',
  ),
  CaseStudyProofTarget(
    slug: 'solutions',
    company: 'Solutions Now IT',
    shortLabel: 'Solutions Now IT',
  ),
  CaseStudyProofTarget(
    slug: 'fais',
    company: 'Future Advanced Internet Solutions',
    shortLabel: 'FuAIS',
  ),
];

const _raqibJoTarget = CaseStudyProofTarget(
  slug: 'raqibjo',
  company: 'RaqibJo',
  shortLabel: 'RaqibJo',
);

/// Resolves matching production case studies from a free-text employer or
/// proof string (e.g. `"NatHealth, ESKADENIA Software"` or `"All four employers"`).
List<CaseStudyProofTarget> resolveCaseStudyProofs(String source) {
  final lower = source.toLowerCase();
  if (lower.contains('all four employers')) {
    return _allTargets;
  }
  final matches = <CaseStudyProofTarget>[];
  if (lower.contains('nathealth')) matches.add(_allTargets[0]);
  if (lower.contains('eskadenia')) matches.add(_allTargets[1]);
  if (lower.contains('solutions now')) matches.add(_allTargets[2]);
  if (lower.contains('future advanced internet solutions') ||
      RegExp(r'\bfu?ais\b').hasMatch(lower)) {
    matches.add(_allTargets[3]);
  }
  if (lower.contains('raqibjo')) matches.add(_raqibJoTarget);
  return matches;
}

/// Interactive horizontal strip of case-study links derived from a proof
/// or employer string (used inside Skills `Proven in`, Engineering `Used at`,
/// and Experience timeline cards).
class CaseStudyProofLinks extends StatelessWidget {
  const CaseStudyProofLinks({
    super.key,
    required this.source,
    required this.origin,
    this.useCaseStudyTitle = false,
    this.readLabelOnly = false,
  });

  /// Company name, comma list, or `"All four employers"` string.
  final String source;

  /// Analytics surface origin (`'experience'`, `'skills'`, `'engineering'`).
  final String origin;

  /// When true, renders `"<Company> case study"` instead of concise company names.
  final bool useCaseStudyTitle;

  /// When true (for a single employer card like Experience), renders localized
  /// `"Read case study"` on the pill while speaking the full company label.
  final bool readLabelOnly;

  @override
  Widget build(BuildContext context) {
    final targets = resolveCaseStudyProofs(source);
    if (targets.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final multi = targets.length > 1;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs + 2,
      children: [
        for (final target in targets)
          ProofActionPill(
            key: ValueKey('proof_link_${origin}_${target.slug}'),
            icon: Icons.menu_book_rounded,
            label: readLabelOnly && !multi
                ? l10n.uiReadCaseStudy
                : (useCaseStudyTitle
                    ? l10n.studyCaseStudy(target.shortLabel)
                    : target.shortLabel),
            semanticsLabel: l10n.readCaseStudyFor(target.company),
            tooltip: l10n.readCaseStudyFor(target.company),
            onPressed: () {
              SoundService.instance.playClick();
              Analytics.event('proof_case_study_open', params: {
                'origin': origin,
                'study': target.slug,
              });
              CaseStudyRouter.push(context, target.slug);
            },
          ),
      ],
    );
  }
}
