import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack.dart';
import 'package:profile/shared/utils/external_url.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// A practical example first. Both deep dives are optional.
class ArchitectureDetails extends StatelessWidget {
  final ArchitectureTopic topic;

  const ArchitectureDetails({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isDesktop = AppBreakpoints.isDesktop(context);

    final (brief, implementation) = switch (topic.id) {
      'clean_arch' => (l10n.archBriefClean, l10n.archPlainClean),
      'offline_first' => (l10n.archBriefOffline, l10n.archPlainOffline),
      'nfc_apdu' => (l10n.archPlainNfc, null),
      'ble_telemetry' => (l10n.archPlainRing, null),
      'security_jwt' => (l10n.archBriefAuth, l10n.archPlainAuth),
      'state_management_bloc' => (l10n.archBriefState, l10n.archPlainState),
      'design_system_guardrails' => (
          l10n.archBriefDesign,
          l10n.archPlainDesign
        ),
      'media_isolates' => (l10n.archBriefMedia, l10n.archPlainMedia),
      'realtime_geo_safety' => (
          l10n.archBriefGeoSafety,
          l10n.archPlainGeoSafety
        ),
      'profiling_testing' => (l10n.archBriefPerf, l10n.archPlainPerf),
      _ => (topic.summary, null),
    };

    final body = TextStyle(
      color: context.onSurface.withValues(alpha: 0.90),
      fontSize: AppTypography.listTitle,
      height: 1.64,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            architectureTopicLabel(l10n, topic.title),
            style: TextStyle(
              fontFamily: AppTypography.headingFamily(rtl: isRtl),
              fontSize: isRtl
                  ? AppTypography.heading
                  : (isDesktop
                      ? AppTypography.display
                      : AppTypography.projectTitle),
              fontWeight: isRtl ? FontWeight.w500 : FontWeight.w400,
              letterSpacing: 0,
              height: isRtl ? 1.22 : 1.10,
              color: context.onSurface,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          brief,
          style: TextStyle(
              fontSize: AppTypography.lead,
              height: 1.55,
              color: context.onSurface),
        ),
        if (resolveCaseStudyProofs(topic.usedAt).isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          CaseStudyProofLinks(
            source: topic.usedAt,
            origin: 'engineering',
            useCaseStudyTitle: true,
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        Divider(height: 1, color: context.divider),
        DetailDisclosure(
          label: l10n.engineeringDiagram,
          initiallyExpanded: DetailDisclosure.autoExpandWide(context),
          leading: Icon(Icons.account_tree_rounded,
              size: 18, color: context.sequenceLine),
          children: [LayerStack(topic: topic, embedded: true)],
        ),
        Divider(height: 1, color: context.divider),
        DetailDisclosure(
          label: l10n.engineeringDetails,
          leading:
              Icon(Icons.code_rounded, size: 18, color: context.sequenceLine),
          children: [
            if (implementation != null) ...[
              Text(implementation, style: body),
              const SizedBox(height: AppSpacing.md),
            ],
            _English(Text(topic.summary, style: body)),
            const SizedBox(height: AppSpacing.lg),
            _Subhead(l10n.uiArchRationale),
            _English(Text(topic.whyChosen, style: body)),
            const SizedBox(height: AppSpacing.lg),
            _Subhead(l10n.archCostLabel),
            _English(Text(topic.cost, style: body)),
            const SizedBox(height: AppSpacing.lg),
            _Subhead(l10n.uiKeySafeguards),
            for (final item in topic.technicalHighlights)
              _English(_Safeguard(text: item, style: body)),
            const SizedBox(height: AppSpacing.lg),
            _Subhead(l10n.archUsedAtLabel),
            _English(Text(topic.usedAt, style: body)),
            if (topic.id == 'offline_first')
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: _SampleCodeButton(
                  label: l10n.currencyCacheSample,
                  onPressed: () => openExternalUrl(
                    context,
                    ProfileLinks.currencyCache,
                    analyticsEvent: 'cta_code_sample',
                    analyticsParams: const {'sample': 'currency_cache'},
                  ),
                ),
              ),
          ],
        ),
      ],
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
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Semantics(
        header: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 8,
                height: 2,
                margin: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: context.accentText,
                  borderRadius: BorderRadius.circular(AppRadius.xxs),
                ),
              ),
            ),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  color: context.sequenceLine,
                  fontSize: AppTypography.caption,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One safeguard, marked with a flat tonal check badge.
class _Safeguard extends StatelessWidget {
  const _Safeguard({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final rule = context.sequenceLine;
    final isDark = context.isDarkMode;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Container(
              width: 20,
              height: 20,
              margin: const EdgeInsetsDirectional.only(top: 1, end: 10),
              decoration: BoxDecoration(
                color: rule.withValues(alpha: isDark ? 0.14 : 0.10),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(Icons.check_rounded, size: 12, color: rule),
            ),
          ),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}

/// Tactile secondary CTA for external reference code, with responsive press
/// compression, mouse-only hover response, and directional arrow nudge.
class _SampleCodeButton extends StatelessWidget {
  const _SampleCodeButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final nudge = isRtl ? -0.14 : 0.14;

    return TactileInkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadius.control),
      builder: (context, hovered, focused) {
        return Container(
          constraints: const BoxConstraints(minHeight: 44),
          decoration: BoxDecoration(
            color: hovered ? context.tonalSurfaceHover : context.tonalSurface,
            borderRadius: BorderRadius.circular(AppRadius.control),
            border: Border.all(
              color: focused
                  ? scheme.primary
                  : (hovered
                      ? context.accentText.withValues(alpha: 0.45)
                      : context.glassBorderStrong),
              width: focused ? 1.5 : 1.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.smd + 2,
              vertical: AppSpacing.sm + 2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.code_rounded,
                    size: 17,
                    color: context.accentText,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: AppTypography.body,
                      fontWeight: FontWeight.w600,
                      color: context.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                ExcludeSemantics(
                  child: AnimatedSlide(
                    offset: hovered && !reduce ? Offset(nudge, 0) : Offset.zero,
                    duration: reduce ? Duration.zero : AppMotion.chipHover,
                    curve: AppMotion.easeOutSnappy,
                    child: DirIcon(
                      Icons.arrow_forward_rounded,
                      size: 15,
                      color: hovered ? context.accentText : context.mutedText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
