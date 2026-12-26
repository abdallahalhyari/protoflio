import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/intro/presentation/widgets/hero_motion.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';

class HeroStatement extends StatelessWidget {
  const HeroStatement({
    super.key,
    required this.size,
    required this.isWide,
    required this.reveal,
    this.portrait,
  });

  final Size size;
  final bool isWide;
  final Animation<double> reveal;
  final Widget? portrait;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final short = size.height < 800;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final nameSize = isWide
        ? (size.width * .096).clamp(84.0, short ? 108.0 : 136.0)
        : (size.width * .152).clamp(42.0, 100.0);
    final nameStyle = TextStyle(
      fontFamily: AppTypography.headingFamily(rtl: rtl),
      fontSize: rtl ? nameSize * 0.80 : nameSize,
      fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
      letterSpacing: rtl ? 0 : -0.008 * nameSize,
      height: rtl ? 1.22 : 1.02,
      color: context.onSurface,
    );
    final nameColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        HeroStep(
            animation: reveal,
            begin: 0.08,
            end: 0.5,
            mask: true,
            child: Text(l.cardGivenName, style: nameStyle)),
        HeroStep(
            animation: reveal,
            begin: 0.2,
            end: 0.62,
            mask: true,
            child: Text(l.cardSurname, style: nameStyle)),
      ],
    );
    final name = Semantics(
      header: true,
      headingLevel: 1,
      label: l.semanticTitle,
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: nameColumn,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (portrait == null)
          name
        else
          Row(children: [
            Expanded(flex: 62, child: name),
            const SizedBox(width: AppSpacing.smd),
            Expanded(flex: 38, child: portrait!),
          ]),
        SizedBox(height: short ? AppSpacing.md : AppSpacing.lg),
        HeroStep(
          animation: reveal,
          begin: 0.42,
          end: 0.80,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.introRoleLine,
                    style: TextStyle(
                      fontSize: isWide
                          ? 26
                          : size.width < 420
                              ? 20
                              : 24,
                      letterSpacing: rtl ? 0 : -0.25,
                      height: 1.28,
                      fontWeight: FontWeight.w500,
                      color: context.accentText,
                    )),
                const SizedBox(height: AppSpacing.smd),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 448 : 460),
                  child: Text(l.introSummary,
                      style: TextStyle(
                        fontSize: isWide ? 18 : AppTypography.lead,
                        height: 1.56,
                        color: context.onSurface,
                      )),
                ),
                SizedBox(height: short ? AppSpacing.sm + 2 : AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: PulsingDot(color: context.statusPositive),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(l.introAvailability,
                          style: TextStyle(
                            fontSize: isWide
                                ? AppTypography.listTitle
                                : AppTypography.body,
                            height: 1.5,
                            color: context.onSurface.withValues(alpha: 0.84),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
