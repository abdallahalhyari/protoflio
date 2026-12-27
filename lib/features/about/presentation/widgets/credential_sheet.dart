import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/widgets/credential_reach_card.dart';
import 'package:profile/features/contact/presentation/widgets/contact_portrait_plate.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Which half of the sheet to show. Phones list About and Contact as two
/// sections, so each gets its own half instead of the whole sheet twice.
enum CredentialSheetPart { full, holder, reach }

/// Keep the email and essential actions in view, with a short bio alongside.
class CredentialSheet extends StatelessWidget {
  const CredentialSheet({
    super.key,
    required this.isDesktop,
    required this.onSendEmail,
    required this.onCopyEmail,
    required this.onOpenUrl,
    required this.onOpenCv,
    this.part = CredentialSheetPart.full,
    this.copied = false,
    this.animateCheck = false,
    this.entranceVisible = true,
  });

  final bool isDesktop;
  final VoidCallback onSendEmail;
  final VoidCallback onCopyEmail;
  final bool copied;
  final bool animateCheck;
  final ValueChanged<String> onOpenUrl;
  final VoidCallback onOpenCv;
  final CredentialSheetPart part;
  final bool entranceVisible;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final wideDesktop = isDesktop &&
          constraints.maxWidth >= 760 &&
          MediaQuery.textScalerOf(context).scale(16) <= 22;
      final reachWidth = wideDesktop
          ? (constraints.maxWidth - AppSpacing.xl) * (3 / 5)
          : constraints.maxWidth;
      final reach = CredentialReachCard(
        isDesktop: isDesktop,
        availableWidth: reachWidth,
        stretchToColumn: wideDesktop && part == CredentialSheetPart.full,
        onSendEmail: onSendEmail,
        onCopyEmail: onCopyEmail,
        copied: copied,
        animateCheck: animateCheck,
        onOpenUrl: onOpenUrl,
        onOpenCv: onOpenCv,
        entranceVisible: entranceVisible,
      );
      final holder = StaggeredEntrance(
        isVisible: entranceVisible,
        delayMs: part == CredentialSheetPart.holder ? 0 : 90,
        child: _Holder(isDesktop: isDesktop, onOpenUrl: onOpenUrl),
      );
      if (part == CredentialSheetPart.holder) return holder;
      if (part == CredentialSheetPart.reach) return reach;

      if (wideDesktop) {
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 3, child: reach),
              const SizedBox(width: AppSpacing.xl),
              Expanded(flex: 2, child: holder),
            ],
          ),
        );
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        reach,
        const SizedBox(height: AppSpacing.xl),
        holder,
      ]);
    });
  }
}

class _Holder extends StatelessWidget {
  const _Holder({required this.isDesktop, required this.onOpenUrl});
  final ValueChanged<String> onOpenUrl;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return SpecularSpotlight(
      child: Container(
        padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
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
                    Text(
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
                    child: PulsingDot(color: context.statusPositive),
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
            const SizedBox(height: AppSpacing.lg),
            Container(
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
                        padding:
                            const EdgeInsets.symmetric(vertical: AppSpacing.sm),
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
            ),
          ],
        ),
      ),
    );
  }
}
