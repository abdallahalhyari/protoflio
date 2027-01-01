import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_decision_digest.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack.dart';
import 'package:profile/shared/utils/external_url.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

part 'architecture_details_parts.dart';

/// A practical example first. Both deep dives are optional.
class ArchitectureDetails extends StatefulWidget {
  final ArchitectureTopic topic;

  const ArchitectureDetails({super.key, required this.topic});

  @override
  State<ArchitectureDetails> createState() => _ArchitectureDetailsState();
}

class _ArchitectureDetailsState extends State<ArchitectureDetails> {
  bool _diagramExpanded = false;

  @override
  void didUpdateWidget(ArchitectureDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.topic.id != oldWidget.topic.id) {
      _diagramExpanded = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;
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
        const SizedBox(height: AppSpacing.md),
        ArchitectureDecisionDigest(topic: topic),
        if (topic.diagramSteps.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          _TopicStageFlowPreview(
            topic: topic,
            expanded: _diagramExpanded,
            onToggle: () =>
                setState(() => _diagramExpanded = !_diagramExpanded),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        Divider(height: 1, color: context.divider),
        DetailDisclosure(
          label: l10n.engineeringDiagram,
          expanded: _diagramExpanded,
          onExpandedChanged: (open) => setState(() => _diagramExpanded = open),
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

class _TopicStageFlowPreview extends StatelessWidget {
  const _TopicStageFlowPreview({
    required this.topic,
    required this.expanded,
    required this.onToggle,
  });

  final ArchitectureTopic topic;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      button: true,
      toggled: expanded,
      label: l10n.engineeringDiagram,
      excludeSemantics: true,
      child: Material(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
        child: InkWell(
          onTap: onToggle,
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.smd),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.control),
              border: Border.all(
                color: expanded ? context.accentText : context.glassBorder,
              ),
            ),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        for (var i = 0; i < topic.diagramSteps.length; i++) ...[
                          if (i > 0)
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: context.mutedText,
                            ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: context.cardGlass,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              border: Border.all(color: context.glassBorder),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  topic.diagramSteps[i].icon,
                                  size: 14,
                                  color: context.accentText,
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    topic.diagramSteps[i].layer,
                                    softWrap: true,
                                    style: TextStyle(
                                      fontSize: AppTypography.label,
                                      fontWeight: FontWeight.w600,
                                      color: context.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Icon(
                    expanded
                        ? Icons.unfold_less_rounded
                        : Icons.unfold_more_rounded,
                    size: 18,
                    color: context.accentText,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
