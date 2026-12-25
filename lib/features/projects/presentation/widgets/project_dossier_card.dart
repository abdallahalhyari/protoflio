import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';

import 'package:profile/core/theme/tokens.dart';

/// A card displaying a specific architectural dossier aspect (e.g. Core Problem,
/// Architecture, Engineering Solution, Decision, Lesson Learned).
class ProjectDossierCard extends StatelessWidget {
  final String label;
  final String value;
  final Color accentColor;
  final bool isDesktop;
  final bool isDark;

  const ProjectDossierCard({
    super.key,
    required this.label,
    required this.value,
    required this.accentColor,
    required this.isDesktop,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveAccent = context.adaptiveAccentText(accentColor);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.control),
          border: Border.all(color: context.glassBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 2.5, color: effectiveAccent),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(isDesktop ? 14 : 11),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontFamily: AppTypography.monoFont,
                          color: effectiveAccent,
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        value,
                        style: TextStyle(
                          color: context.onSurface,
                          fontSize: AppTypography.body,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A bullet highlight row formatted with an editorial gold dash and prefix.
class ProjectHighlightRow extends StatelessWidget {
  final String highlight;
  final bool isDesktop;
  final bool isDark;

  const ProjectHighlightRow({
    super.key,
    required this.highlight,
    required this.isDesktop,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final colonIndex = highlight.indexOf(':');
    final hasColon = colonIndex != -1;
    final prefix = hasColon ? highlight.substring(0, colonIndex + 1) : '';
    final rest = hasColon ? highlight.substring(colonIndex + 1) : highlight;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 1.5,
            margin: const EdgeInsetsDirectional.only(top: 7, end: 8),
            color: context.accentText.withValues(alpha: 0.75),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  if (hasColon)
                    TextSpan(
                      text: '$prefix ',
                      style: TextStyle(
                        color: context.accentText,
                        fontWeight: FontWeight.w700,
                        fontSize: AppTypography.label,
                      ),
                    ),
                  TextSpan(
                    text: rest.trim(),
                    style: TextStyle(
                      color: context.onSurface,
                      fontSize: AppTypography.label,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
