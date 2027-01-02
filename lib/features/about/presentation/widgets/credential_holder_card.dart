import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/widgets/role_fit_readiness_grid.dart';
import 'package:profile/features/contact/presentation/widgets/contact_portrait_plate.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';
import 'package:profile/shared/widgets/viewport_ticker_gate.dart';

/// Candidate identity, location, availability, relocation readiness grid, and
/// peer recommendation card rendered on the holder side of `CredentialSheet`.
class CredentialHolderCard extends StatelessWidget {
  const CredentialHolderCard({
    super.key,
    required this.isDesktop,
    required this.availableWidth,
    required this.onOpenUrl,
  });

  final ValueChanged<String> onOpenUrl;
  final double availableWidth;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final cardPadding = isDesktop ? AppSpacing.lg : AppSpacing.md;
    final gridWidth =
        (availableWidth - cardPadding * 2).clamp(0.0, double.infinity);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.container),
      child: Container(
        padding: EdgeInsets.all(cardPadding),
        decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ContactPortraitPlate(
                  semanticLabel: l10n.semanticPortrait,
                  width: isDesktop ? 80 : 72,
                  height: isDesktop ? 96 : 86,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Semantics(
                      header: true,
                      headingLevel: 3,
                      child: Text(
                        '${l10n.cardGivenName} ${l10n.cardSurname}',
                        style: TextStyle(
                          fontFamily: AppTypography.headingFamily(rtl: rtl),
                          fontSize:
                              rtl ? AppTypography.title : AppTypography.heading,
                          fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                          letterSpacing: 0,
                          height: 1.15,
                          color: context.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.coverBrno,
                      style: TextStyle(
                        fontSize: AppTypography.caption,
                        color: context.mutedText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.smd,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: context.tonalSurface,
                borderRadius: BorderRadius.circular(AppRadius.control),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 3, end: 8),
                    child: ViewportTickerGate(
                      child: PulsingDot(color: context.statusPositive),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      l10n.introAvailability,
                      style: TextStyle(
                        fontSize: AppTypography.body,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                        color: context.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.aboutStoryShort,
              style: TextStyle(
                fontSize: AppTypography.lead,
                height: 1.62,
                color: context.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            RoleFitReadinessGrid(availableWidth: gridWidth),
            const SizedBox(height: AppSpacing.md),
            _RecommendationQuoteCard(l10n: l10n, onOpenUrl: onOpenUrl),
          ],
        ),
      ),
    );
  }
}

class _RecommendationQuoteCard extends StatelessWidget {
  const _RecommendationQuoteCard({
    required this.l10n,
    required this.onOpenUrl,
  });

  final AppLocalizations l10n;
  final ValueChanged<String> onOpenUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 2.5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.xxs),
                    color: context.accentText,
                  ),
                ),
                const SizedBox(width: AppSpacing.smd),
                Expanded(
                  child: Text(
                    l10n.aboutRecommendation,
                    style: TextStyle(
                      color: context.onSurface,
                      fontSize: AppTypography.lead,
                      height: 1.55,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          HoverNudgeIcon(
            builder: (context, wrapIcon) => TextButton(
              key: const Key('linkedin_recommendation'),
              style: TextButton.styleFrom(
                alignment: AlignmentDirectional.centerStart,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                minimumSize: const Size(0, 44),
                foregroundColor: context.accentText,
              ),
              onPressed: () {
                Analytics.ctaLinkedIn();
                onOpenUrl(ProfileLinks.linkedIn);
              },
              child: Wrap(
                spacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    'Dina Ibrahim, PMP®',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    l10n.aboutRecommendationSource,
                    style: TextStyle(color: context.mutedText),
                  ),
                  wrapIcon(
                    const Icon(Icons.open_in_new_rounded, size: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
