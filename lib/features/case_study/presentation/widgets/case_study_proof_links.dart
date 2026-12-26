import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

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
    shortLabel: 'FAIS',
  ),
];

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
      RegExp(r'\bfais\b').hasMatch(lower)) {
    matches.add(_allTargets[3]);
  }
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
          _ProofPill(
            key: ValueKey('proof_link_${origin}_${target.slug}'),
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

class _ProofPill extends StatefulWidget {
  const _ProofPill({
    super.key,
    required this.label,
    required this.semanticsLabel,
    required this.tooltip,
    required this.onPressed,
  });

  final String label;
  final String semanticsLabel;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  State<_ProofPill> createState() => _ProofPillState();
}

class _ProofPillState extends State<_ProofPill> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final accent = context.accentText;
    final active = _hovered || _focused;

    return Semantics(
      button: true,
      label: widget.semanticsLabel,
      child: Tooltip(
        message: widget.tooltip,
        excludeFromSemantics: true,
        waitDuration: AppMotion.tooltipWait,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _hovered = true);
            }
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: AnimatedScale(
            scale: !reduce && _pressed ? 0.97 : 1.0,
            duration: reduce
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.xs),
            curve: AppMotion.easeOutSnappy,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: widget.onPressed,
                onFocusChange: (f) => setState(() => _focused = f),
                onTapDown: (_) => setState(() => _pressed = true),
                onTapUp: (_) => setState(() => _pressed = false),
                onTapCancel: () => setState(() => _pressed = false),
                borderRadius: BorderRadius.circular(AppRadius.control),
                hoverColor: Colors.transparent,
                child: ExcludeSemantics(
                  child: AnimatedContainer(
                    duration: reduce ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    constraints: const BoxConstraints(minHeight: 36),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? accent.withValues(alpha: isDark ? 0.16 : 0.11)
                          : accent.withValues(alpha: isDark ? 0.08 : 0.06),
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(
                        color: _focused
                            ? Theme.of(context).colorScheme.primary
                            : accent.withValues(
                                alpha: active
                                    ? (isDark ? 0.62 : 0.52)
                                    : (isDark ? 0.30 : 0.24),
                              ),
                        width: _focused ? 1.5 : 1.0,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: 14,
                          color: accent,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            widget.label,
                            style: TextStyle(
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: active ? accent : context.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        AnimatedSlide(
                          offset: active && !reduce
                              ? Offset(isRtl ? -0.16 : 0.16, 0)
                              : Offset.zero,
                          duration: reduce ? Duration.zero : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          child: DirIcon(
                            Icons.chevron_right_rounded,
                            size: 15,
                            color: accent,
                          ),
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
    );
  }
}
