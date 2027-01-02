import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Copyable primary email row that keeps the copy action aligned alongside the
/// address on standard text scales and wraps gracefully under large text.
class CredentialEmailRow extends StatelessWidget {
  const CredentialEmailRow({
    super.key,
    required this.isDesktop,
    required this.availableWidth,
    required this.copied,
    required this.animateCheck,
    required this.onCopy,
  });

  final bool isDesktop;
  final double availableWidth;
  final bool copied;
  final bool animateCheck;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final color = copied ? scheme.onSecondaryContainer : context.mutedText;
    final fill = copied ? scheme.secondaryContainer : context.tonalSurface;
    final icon = Icon(
      copied ? Icons.check_rounded : Icons.content_copy_rounded,
      size: 19,
    );
    final feedback = copied && animateCheck && !AppMedia.reduceMotion(context)
        ? TweenAnimationBuilder<double>(
            key: const Key('copy_check_pulse'),
            tween: Tween<double>(begin: 0.88, end: 1.0),
            duration: AppMotion.xs,
            curve: AppMotion.easeOutSnappy,
            builder: (_, scale, child) =>
                Transform.scale(scale: scale, child: child),
            child: icon,
          )
        : icon;
    final largeText = MediaQuery.textScalerOf(context).scale(16) > 18;
    final compact = availableWidth < 600 && !largeText;
    final fontSize = isDesktop && availableWidth >= 540
        ? AppTypography.heading
        : availableWidth < 330
            ? AppTypography.lead
            : AppTypography.title;
    final address = Semantics(
      label: '${l.contactCopyAddressBtn}: ${ProfileLinks.email}',
      child: SelectableText(
        ltrAlways(context, ProfileLinks.email),
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
          color: context.onSurface,
        ),
      ),
    );
    final borderSide = BorderSide(
      color: copied
          ? context.statusPositive.withValues(alpha: 0.50)
          : context.glassBorder,
    );
    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control),
    );

    if (compact) {
      return Row(children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: address,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        TactilePressWrapper(
          child: IconButton(
            tooltip: copied ? l.contactCopied : l.contactCopyAddressBtn,
            onPressed: onCopy,
            style: IconButton.styleFrom(
              minimumSize: const Size.square(48),
              visualDensity: VisualDensity.standard,
              foregroundColor: color,
              backgroundColor: fill,
              shape: controlShape,
              side: borderSide,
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
              backgroundColor: fill,
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              visualDensity: VisualDensity.standard,
              side: borderSide,
              shape: controlShape,
              textStyle: const TextStyle(
                fontSize: AppTypography.body,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
