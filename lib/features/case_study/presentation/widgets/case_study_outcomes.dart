import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// A single outcome figure: the number, its caption under it, a rule
/// above. Not a card: nothing here is tappable.
class OutcomeCard extends StatelessWidget {
  const OutcomeCard({super.key, required this.headline, required this.body});

  final String headline;
  final String body;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      container: true,
      label:
          AppLocalizations.of(context)!.studyOutcomeSemantics(headline, body),
      child: SpecularSpotlight(
        borderRadius: AppRadius.card,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.cardGlass,
            gradient: isDark
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.darkCardHover, AppColors.darkCard],
                    stops: [0.0, 0.55],
                  )
                : null,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: context.glassBorder),
            boxShadow: isDark
                ? AppElevation.floating(true)
                : AppElevation.subtle(false),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 2,
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      context.accentText,
                      context.accentText.withValues(alpha: 0.25),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.hairline),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  headline,
                  // Metrics ("< 1s", "-35%") are left-to-right tokens; inside
                  // an Arabic line the sign would jump to the wrong end.
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontFamily: AppTypography.editorialFont,
                    fontSize: AppTypography.studyTitle - 2,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.8,
                    color: context.onSurface,
                    height: 1.05,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                body,
                style: TextStyle(
                  fontSize: AppTypography.body,
                  height: 1.45,
                  color: context.mutedText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Outcome figures in a row of four on desktop, two by two on mobile.
class OutcomeGrid extends StatelessWidget {
  const OutcomeGrid({
    super.key,
    required this.isDesktop,
    required this.items,
  });

  final bool isDesktop;
  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) {
    // As many columns as figures on desktop, up to four.
    final cols = isDesktop ? items.length.clamp(1, 4) : 2;
    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += cols) {
      final row = items.skip(i).take(cols).toList();
      if (rows.isNotEmpty) rows.add(const SizedBox(height: AppSpacing.lg));
      rows.add(IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var j = 0; j < cols; j++) ...[
              if (j > 0) const SizedBox(width: AppSpacing.md),
              Expanded(
                child: j < row.length
                    ? OutcomeCard(headline: row[j].$1, body: row[j].$2)
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      ));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}

/// Use the same reading column as the role and problem sections.
class OutcomeNotes extends StatelessWidget {
  const OutcomeNotes({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) Divider(height: AppSpacing.xl, color: context.divider),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                      top: 2, end: AppSpacing.smd),
                  child: Icon(Icons.check_circle_outline_rounded,
                      size: 21, color: context.sequenceLine),
                ),
                Expanded(
                  child: Text(items[i],
                      style: TextStyle(
                        fontSize: AppTypography.lead,
                        height: 1.5,
                        color: context.onSurface,
                      )),
                ),
              ],
            ),
          ],
        ],
      );
}
