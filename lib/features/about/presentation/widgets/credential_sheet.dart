import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart' show Animate, ScaleEffect;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/contact/domain/entities/inquiry_track.dart';
import 'package:profile/features/contact/domain/repositories/contact_repository.dart';
import 'package:profile/features/contact/presentation/widgets/contact_dispatch_art.dart';
import 'package:profile/features/contact/presentation/widgets/vcard_qr_dialog.dart';
import 'package:profile/features/intro/presentation/widgets/quick_profile_sheet.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/utils/mailto.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';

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
    final reach = _Reach(
      isDesktop: isDesktop,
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

    return LayoutBuilder(builder: (context, constraints) {
      if (isDesktop &&
          constraints.maxWidth >= 760 &&
          MediaQuery.textScalerOf(context).scale(16) <= 22) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: reach),
            const SizedBox(width: AppSpacing.xl),
            Expanded(flex: 2, child: holder),
          ],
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

Color _tapGold(BuildContext context) =>
    context.isDarkMode ? AppColors.goldSoft : AppColors.goldDeep;

class _Reach extends StatelessWidget {
  const _Reach({
    required this.copied,
    required this.animateCheck,
    required this.isDesktop,
    required this.onSendEmail,
    required this.onCopyEmail,
    required this.onOpenUrl,
    required this.onOpenCv,
    required this.entranceVisible,
  });

  final bool isDesktop;
  final VoidCallback onSendEmail;
  final VoidCallback onCopyEmail;
  final bool copied;
  final bool animateCheck;
  final ValueChanged<String> onOpenUrl;
  final VoidCallback onOpenCv;
  final bool entranceVisible;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reduceMotion = AppMedia.reduceMotion(context);
    final tracks = context.read<ContactRepository?>()?.getInquiryTracks() ??
        const <InquiryTrack>[];
    String draftName(InquiryTrack track) => switch (track.title) {
          'Role Opportunity' => l10n.contactRoleDraft,
          'Architecture Audit' => l10n.contactAuditDraft,
          'Production App' => l10n.contactAppDraft,
          'Tech Advisory' => l10n.contactAdviceDraft,
          _ => track.title,
        };
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final headingSize = isDesktop
        ? (rtl ? AppTypography.heading : AppTypography.display)
        : (rtl ? AppTypography.title : AppTypography.heading);
    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control),
    );
    final utilityBtnStyle = OutlinedButton.styleFrom(
      minimumSize: const Size(0, 44),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      backgroundColor: context.tonalSurface,
      foregroundColor: context.onSurface,
      side: BorderSide(color: context.glassBorder),
      shape: controlShape,
      textStyle: const TextStyle(
        fontSize: AppTypography.body,
        fontWeight: FontWeight.w600,
      ),
    );

    return ContactDispatchCard(
      copied: copied,
      padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaggeredEntrance(
            isVisible: entranceVisible,
            delayMs: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final showSeal = constraints.maxWidth >= 280 &&
                        MediaQuery.textScalerOf(context).scale(16) <= 22;
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Semantics(
                                header: true,
                                child: Text(
                                  l10n.contactHeaderTitle,
                                  style: TextStyle(
                                    fontFamily:
                                        AppTypography.headingFamily(rtl: rtl),
                                    fontSize: headingSize,
                                    fontWeight:
                                        rtl ? FontWeight.w500 : FontWeight.w400,
                                    letterSpacing:
                                        rtl ? 0 : -0.018 * headingSize,
                                    height: rtl ? 1.2 : 1.06,
                                    color: context.onSurface,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                l10n.contactHeaderSubtitle,
                                style: TextStyle(
                                  fontSize: isDesktop
                                      ? AppTypography.lead
                                      : AppTypography.body,
                                  height: 1.5,
                                  color: context.mutedText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (showSeal) ...[
                          const SizedBox(width: AppSpacing.md),
                          ContactlessChipEmblem(
                            copied: copied,
                            size: isDesktop ? 46 : 40,
                          ),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                _EmailAddress(
                  isDesktop: isDesktop,
                  copied: copied,
                  animateCheck: animateCheck,
                  onCopy: onCopyEmail,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          StaggeredEntrance(
            isVisible: entranceVisible,
            delayMs: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    PrimaryButton(
                      label: l10n.contactSendEmailBtn,
                      icon: Icons.send_rounded,
                      onPressed: onSendEmail,
                    ),
                    if (tracks.isNotEmpty)
                      MenuAnchor(
                        style: MenuStyle(
                          backgroundColor:
                              WidgetStatePropertyAll(context.modalSurface),
                          surfaceTintColor:
                              const WidgetStatePropertyAll(Colors.transparent),
                          elevation: const WidgetStatePropertyAll(12),
                          padding: const WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 6),
                          ),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppRadius.control),
                              side: BorderSide(color: context.glassBorder),
                            ),
                          ),
                        ),
                        menuChildren: [
                          for (final track in tracks)
                            MenuItemButton(
                              style: MenuItemButton.styleFrom(
                                foregroundColor: context.onSurface,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                              ),
                              leadingIcon: Icon(
                                track.icon,
                                size: 17,
                                color: context.accentText,
                              ),
                              onPressed: () {
                                Analytics.ctaContactPreset(track.title);
                                onOpenUrl(mailtoUri(
                                  ProfileLinks.email,
                                  subject: track.subject,
                                  body: track.defaultBody,
                                ).toString());
                              },
                              child: Text(
                                draftName(track),
                                style: const TextStyle(
                                  fontSize: AppTypography.body,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                        ],
                        builder: (context, controller, child) =>
                            TactilePressWrapper(
                          child: OutlinedButton.icon(
                            onPressed: controller.isOpen
                                ? controller.close
                                : () => controller.open(),
                            style: OutlinedButton.styleFrom(
                              visualDensity: VisualDensity.standard,
                              minimumSize: const Size(0, 48),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 18),
                              backgroundColor: context.tonalSurface,
                              foregroundColor: context.onSurface,
                              side:
                                  BorderSide(color: context.glassBorderStrong),
                              shape: controlShape,
                              textStyle: const TextStyle(
                                fontSize: AppTypography.body,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            icon: AnimatedRotation(
                              turns: controller.isOpen ? 0.5 : 0,
                              duration: reduceMotion
                                  ? Duration.zero
                                  : (controller.isOpen
                                      ? AppMotion.snap
                                      : AppMotion.xs),
                              curve: AppMotion.easeOutSnappy,
                              child: Icon(
                                Icons.expand_more_rounded,
                                size: 19,
                                color: context.accentText,
                              ),
                            ),
                            label: Text(l10n.contactTemplates),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.contactReplyWindow,
                  style: TextStyle(
                    fontSize: AppTypography.body,
                    height: 1.45,
                    color: context.mutedText,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    HoverNudgeIcon(
                      hoverOffset: const Offset(0, 0.10),
                      builder: (context, wrapIcon) => OutlinedButton.icon(
                        onPressed: onOpenCv,
                        icon: wrapIcon(
                          Icon(
                            Icons.download_rounded,
                            size: 17,
                            color: context.accentText,
                          ),
                        ),
                        label: Text(l10n.navResume),
                        style: utilityBtnStyle.copyWith(
                          side: WidgetStatePropertyAll(
                            BorderSide(
                              color:
                                  context.accentText.withValues(alpha: 0.42),
                            ),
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
                        style: utilityBtnStyle,
                      ),
                    ),
                    HoverNudgeIcon(
                      hoverOffset: const Offset(0.10, 0),
                      builder: (context, wrapIcon) => OutlinedButton.icon(
                        onPressed: () => onOpenUrl(ProfileLinks.github),
                        icon: wrapIcon(
                          Icon(
                            Icons.code_rounded,
                            size: 17,
                            color: context.mutedText,
                          ),
                        ),
                        label: Text(l10n.contactGithub),
                        style: utilityBtnStyle,
                      ),
                    ),
                    TactilePressWrapper(
                      child: OutlinedButton.icon(
                        onPressed: () => showQuickProfile(
                          context,
                          onDownloadResume: onOpenCv,
                        ),
                        icon: Icon(
                          Icons.badge_rounded,
                          size: 17,
                          color: context.accentText,
                        ),
                        label: Text(l10n.quickProfileTitle),
                        style: utilityBtnStyle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                DetailDisclosure(
                  label: l10n.contactMore,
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
                            style: utilityBtnStyle,
                          ),
                        ),
                        TactilePressWrapper(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                onOpenUrl('tel:${ProfileLinks.phoneRaw}'),
                            icon: Icon(
                              Icons.call_rounded,
                              size: 16,
                              color: context.mutedText,
                            ),
                            label: Text(l10n.contactCall),
                            style: utilityBtnStyle,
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
                            style: utilityBtnStyle,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Keep the copy control beside the address. When text is enlarged,
/// wrap the labelled action onto the next line instead of shrinking text.
class _EmailAddress extends StatelessWidget {
  const _EmailAddress({
    required this.isDesktop,
    required this.copied,
    required this.animateCheck,
    required this.onCopy,
  });

  final bool isDesktop;
  final bool copied;
  final bool animateCheck;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final color = copied
        ? context.adaptiveAccentText(context.statusPositive)
        : _tapGold(context);
    final icon = Icon(
      copied ? Icons.check_rounded : Icons.content_copy_rounded,
      size: 19,
    );
    final feedback = copied && animateCheck && !AppMedia.reduceMotion(context)
        ? Animate(
            effects: [
              ScaleEffect(
                begin: const Offset(0.88, 0.88),
                end: const Offset(1, 1),
                duration: AppMotion.xs,
                curve: AppMotion.easeOutSnappy,
              ),
            ],
            child: icon,
          )
        : icon;
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final largeText = MediaQuery.textScalerOf(context).scale(16) > 18;
      final compact = width < 600 && !largeText;
      final fontSize = isDesktop && width >= 540
          ? AppTypography.projectTitle
          : width < 330
              ? AppTypography.lead
              : AppTypography.title;
      final address = SelectableText(
        ltrAlways(context, ProfileLinks.email),
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.4,
          color: context.onSurface,
        ),
      );
      if (compact) {
        return Row(children: [
          Flexible(child: address),
          const SizedBox(width: AppSpacing.sm),
          TactilePressWrapper(
            child: IconButton(
              tooltip: copied ? l.contactCopied : l.contactCopyAddressBtn,
              onPressed: onCopy,
              style: IconButton.styleFrom(
                minimumSize: const Size.square(48),
                visualDensity: VisualDensity.standard,
                foregroundColor: color,
                backgroundColor: context.tonalSurface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.control),
                ),
                side: BorderSide(
                  color: copied
                      ? context.statusPositive.withValues(alpha: 0.50)
                      : context.glassBorder,
                ),
              ),
              icon: feedback,
            ),
          ),
        ]);
      }
      return Wrap(
        spacing: AppSpacing.smd,
        runSpacing: AppSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          address,
          TactilePressWrapper(
            child: OutlinedButton.icon(
              onPressed: onCopy,
              icon: feedback,
              label: IndexedStack(
                alignment: AlignmentDirectional.centerStart,
                index: copied ? 1 : 0,
                children: [
                  Text(l.contactCopyAddressBtn),
                  Text(l.contactCopied),
                ],
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: color,
                backgroundColor: context.tonalSurface,
                minimumSize: const Size(0, 44),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                visualDensity: VisualDensity.standard,
                side: BorderSide(
                  color: copied
                      ? context.statusPositive.withValues(alpha: 0.50)
                      : context.glassBorder,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.control),
                ),
                textStyle: const TextStyle(
                  fontSize: AppTypography.body,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      );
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
      borderRadius: AppRadius.container,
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
                        letterSpacing: rtl ? 0 : -0.4,
                        height: 1.1,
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
                height: 1.58,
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
