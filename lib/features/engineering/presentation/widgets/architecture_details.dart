import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';

/// The written half of an architecture, beside its layer stack: what it
/// is, why it was chosen, what it costs, its safeguards and where it ran.
class ArchitectureDetails extends StatelessWidget {
  final ArchitectureTopic topic;

  const ArchitectureDetails({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final body = TextStyle(
      color: context.onSurface,
      fontSize: AppTypography.body,
      height: 1.6,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            topic.category,
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.label,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: context.sequenceLine,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Semantics(
            header: true,
            child: Text(
              architectureTopicLabel(l10n, topic.title),
              style: TextStyle(
                fontFamily: AppTypography.headingFamily(
                  rtl: Directionality.of(context) == TextDirection.rtl,
                ),
                fontSize: Directionality.of(context) == TextDirection.rtl
                    ? AppTypography.heading
                    : 36,
                fontWeight: Directionality.of(context) == TextDirection.rtl
                    ? FontWeight.w500
                    : FontWeight.w400,
                letterSpacing:
                    Directionality.of(context) == TextDirection.rtl ? 0 : -0.5,
                height: 1.1,
                color: context.onSurface,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _English(Text(
            topic.summary,
            style: TextStyle(
              fontSize: AppTypography.lead,
              height: 1.55,
              color: context.mutedText,
            ),
          )),
          const SizedBox(height: AppSpacing.md),
          MergeSemantics(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: AppSpacing.smd),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: context.divider)),
              ),
              // Wraps rather than overflows at large text sizes.
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.archUsedAtLabel,
                    style: TextStyle(
                      fontSize: AppTypography.body,
                      color: context.mutedText,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: context.tonalSurface,
                      borderRadius: BorderRadius.circular(
                        AppRadius.control - 2,
                      ),
                      border: Border.all(color: context.glassBorder),
                    ),
                    child: Text(
                      topic.usedAt,
                      style: TextStyle(
                        fontSize: AppTypography.caption,
                        fontWeight: FontWeight.w600,
                        color: context.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (topic.technicalHighlights.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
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
                    child: _English(
                      Text(
                        topic.technicalHighlights.first,
                        style: TextStyle(
                          fontSize: AppTypography.body,
                          height: 1.5,
                          color: context.onSurface.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          DetailDisclosure(
              label: l10n.engineeringDetails,
              trailingBadge: '${topic.technicalHighlights.length}',
              children: [
                _Subhead(l10n.uiArchRationale),
                _English(Text(topic.whyChosen, style: body)),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Divider(height: 1, color: context.divider),
                ),
                _Subhead(l10n.archCostLabel),
                _English(Text(topic.cost, style: body)),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Divider(height: 1, color: context.divider),
                ),
                _Subhead(l10n.uiKeySafeguards),
                for (final item in topic.technicalHighlights)
                  _English(_Safeguard(text: item, style: body)),
                if (topic.id == 'offline_first')
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Analytics.event('cta_code_sample',
                            params: {'sample': 'currency_cache'});
                        launchUrl(Uri.parse(ProfileLinks.currencyCache),
                            mode: LaunchMode.externalApplication);
                      },
                      icon: Icon(
                        Icons.code_rounded,
                        size: 17,
                        color: context.accentText,
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.onSurface,
                        backgroundColor: context.tonalSurface,
                        side: BorderSide(color: context.glassBorder),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppRadius.control),
                        ),
                        minimumSize: const Size(0, 44),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                      ),
                      label: Text(l10n.currencyCacheSample),
                    ),
                  ),
              ]),
        ],
      ),
    );
  }
}

/// The write-ups are English: left to right, full width, in every
/// language, while the headings around them follow the reader's.
class _English extends StatelessWidget {
  const _English(this.child);
  final Widget child;

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(width: double.infinity, child: child),
      );
}

class _Subhead extends StatelessWidget {
  const _Subhead(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        header: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 1.5,
              margin: const EdgeInsetsDirectional.only(end: 8),
              decoration: BoxDecoration(
                color: context.accentText,
                borderRadius: BorderRadius.circular(AppRadius.xxs),
              ),
            ),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  color: context.sequenceLine,
                  fontSize: AppTypography.label,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One safeguard, marked with a machined tonal check badge.
class _Safeguard extends StatelessWidget {
  const _Safeguard({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final rule = context.sequenceLine;
    final isDark = context.isDarkMode;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            margin: const EdgeInsetsDirectional.only(top: 1, end: 10),
            decoration: BoxDecoration(
              color: rule.withValues(alpha: isDark ? 0.14 : 0.10),
              shape: BoxShape.circle,
              border: Border.all(
                color: rule.withValues(alpha: isDark ? 0.30 : 0.24),
              ),
            ),
            alignment: Alignment.center,
            child: Icon(Icons.check_rounded, size: 12, color: rule),
          ),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
