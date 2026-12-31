import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/features/experience/domain/entities/experience.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';

import 'package:profile/shared/widgets/company_link_pill.dart';
import 'package:profile/features/experience/presentation/widgets/card/experience_card_highlight_bullet.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/viewport_ticker_gate.dart';

class CardContent extends StatelessWidget {
  const CardContent({
    super.key,
    required this.exp,
    required this.scheme,
    required this.isDesktop,
    required this.isCurrent,
    required this.isDark,
    this.period,
  });

  final Experience exp;
  final ColorScheme scheme;
  final bool isDesktop;
  final bool isCurrent;
  final bool isDark;

  /// The formatted period, shown above the company where there is no
  /// date gutter (mobile). Null on desktop, where the gutter carries it.
  final String? period;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final achievement = switch (exp.company) {
      'NatHealth' => l10n.roleNatHealth,
      'ESKADENIA Software' => l10n.roleEskadenia,
      'Solutions Now IT' => l10n.roleSolutions,
      'Future Advanced Internet Solutions' => l10n.roleFais,
      _ => exp.highlights.firstOrNull,
    };
    final extraHighlights = [
      for (final h in exp.highlights)
        if (h != achievement) h,
    ];
    final stack = _stackForCompany(exp.company);
    return ConstrainedBox(
      // Keeps highlight lines near 80 characters at body size.
      constraints: const BoxConstraints(maxWidth: 620),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (period != null) ...[
            Text(
              period!,
              style: TextStyle(
                color: isCurrent ? context.onSurface : context.mutedText,
                fontSize: AppTypography.label,
                fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 4),
          ],
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                exp.company,
                style: TextStyle(
                  fontFamily: AppTypography.headingFamily(
                    rtl: Directionality.of(context) == TextDirection.rtl,
                  ),
                  color: context.onSurface,
                  fontSize: isDesktop ? 28 : 24,
                  fontWeight: Directionality.of(context) == TextDirection.rtl
                      ? FontWeight.w500
                      : FontWeight.w400,
                  letterSpacing: 0,
                  height: 1.14,
                ),
              ),
              if (isCurrent)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: context.sequenceLine
                        .withValues(alpha: isDark ? 0.14 : 0.10),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(
                      color: context.sequenceLine
                          .withValues(alpha: isDark ? 0.36 : 0.28),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ViewportTickerGate(
                        child: PulsingDot(color: context.statusPositive),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.studyPresent,
                          style: TextStyle(
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: context.sequenceLine,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            exp.role,
            textDirection: textDirectionFor(context, exp.role),
            textAlign: rtlAlignedStart(context, exp.role),
            style: TextStyle(
              color: context.onSurface.withValues(alpha: isDark ? 0.86 : 0.82),
              fontSize: AppTypography.listTitle,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (achievement != null) ...[
            const SizedBox(height: AppSpacing.sm + 2),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 2.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.xxs),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          context.sequenceLine,
                          context.sequenceLine.withValues(alpha: 0.25),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      achievement,
                      textDirection: textDirectionFor(context, achievement),
                      textAlign: rtlAlignedStart(context, achievement),
                      style: TextStyle(
                        color: context.onSurface,
                        fontSize: AppTypography.lead,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (stack.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm + 2),
            WorkTechSpecStrip(tags: stack),
          ],
          if (resolveCaseStudyProofs(exp.company).isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm + 2),
            CaseStudyProofLinks(
              source: exp.company,
              origin: 'experience',
              readLabelOnly: true,
            ),
          ],
          const SizedBox(height: AppSpacing.xs),
          DetailDisclosure(
            label: l10n.roleDetails,
            subtitle: extraHighlights.length > 1 ? extraHighlights.first : null,
            subtitleMaxLines: 2,
            trailingBadge:
                extraHighlights.isNotEmpty ? '${extraHighlights.length}' : null,
            children: [
              if (exp.websiteUrl != null || exp.linkedinUrl != null) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (exp.websiteUrl != null)
                      CompanyLinkPill(
                        label: l10n.uiWebsite,
                        tooltip: l10n.studyVisitWebsite(exp.company),
                        icon: Icons.language_rounded,
                        url: exp.websiteUrl!,
                        company: exp.company,
                        type: 'website',
                        analyticsEvent: 'company_link_click',
                        isDark: isDark,
                      ),
                    if (exp.linkedinUrl != null)
                      CompanyLinkPill(
                        label: 'LinkedIn',
                        tooltip: l10n.studyViewOnLinkedIn(exp.company),
                        isLinkedIn: true,
                        url: exp.linkedinUrl!,
                        company: exp.company,
                        type: 'linkedin',
                        analyticsEvent: 'company_link_click',
                        isDark: isDark,
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 14),
              for (final h in extraHighlights) HighlightBullet(text: h),
            ],
          ),
        ],
      ),
    );
  }

  static List<String> _stackForCompany(String company) {
    return switch (company) {
      'NatHealth' => const [
          'Flutter',
          'Kotlin',
          'BLE & ECG',
          'NFC / ISO-7816',
          'SQLCipher',
          'BLoC',
        ],
      'ESKADENIA Software' => const ['Flutter', 'Dart', 'MVVM', 'DevTools'],
      'Solutions Now IT' => const ['Flutter', 'REST APIs', 'Design System'],
      'Future Advanced Internet Solutions' => const [
          'Flutter',
          'Android',
          'REST APIs',
        ],
      _ => const ['Flutter'],
    };
  }
}
