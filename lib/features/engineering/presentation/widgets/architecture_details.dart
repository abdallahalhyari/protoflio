import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:url_launcher/url_launcher.dart';

/// The written half of an architecture, beside its layer stack: what it
/// is, why it was chosen, what it costs, its safeguards and where it ran.
class ArchitectureDetails extends StatelessWidget {
  final ArchitectureTopic topic;

  const ArchitectureDetails({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isDesktop = AppBreakpoints.isDesktop(context);

    final body = TextStyle(
      color: context.onSurface.withValues(alpha: 0.90),
      fontSize: AppTypography.listTitle,
      height: 1.64,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          topic.category,
          style: TextStyle(
            fontFamily: AppTypography.monoFont,
            fontSize: AppTypography.label,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            color: context.sequenceLine,
            height: 1.25,
          ),
        ),
        const SizedBox(height: AppSpacing.xs + 2),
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
        _English(
          Text(
            topic.summary,
            style: TextStyle(
              fontSize: AppTypography.lead,
              height: 1.6,
              color: context.onSurface,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.smd,
            vertical: AppSpacing.sm + 2,
          ),
          decoration: BoxDecoration(
            color: context.tonalSurface,
            borderRadius: BorderRadius.circular(AppRadius.control),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Wraps cleanly at large text scales and compact widths.
              MergeSemantics(
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ExcludeSemantics(
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: context.sequenceLine,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Text(
                      l10n.archUsedAtLabel,
                      style: TextStyle(
                        fontSize: AppTypography.caption,
                        color: context.mutedText,
                      ),
                    ),
                    Text(
                      topic.usedAt,
                      style: TextStyle(
                        fontSize: AppTypography.caption,
                        fontWeight: FontWeight.w600,
                        color: context.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              if (resolveCaseStudyProofs(topic.usedAt).isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                CaseStudyProofLinks(
                  source: topic.usedAt,
                  origin: 'engineering',
                  useCaseStudyTitle: true,
                ),
              ],
            ],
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
                    color: context.sequenceLine,
                    borderRadius: BorderRadius.circular(AppRadius.hairline),
                  ),
                ),
                const SizedBox(width: AppSpacing.smd),
                Expanded(
                  child: _English(
                    Text(
                      topic.technicalHighlights.first,
                      style: TextStyle(
                        fontSize: AppTypography.body,
                        height: 1.55,
                        color: context.mutedText,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        DetailDisclosure(
          label: l10n.engineeringDetails,
          subtitle: topic.whyChosen,
          subtitleMaxLines: 2,
          trailingBadge: '${topic.technicalHighlights.length}',
          children: [
            const SizedBox(height: AppSpacing.xs),
            _Subhead(l10n.uiArchRationale),
            _English(Text(topic.whyChosen, style: body)),
            const SizedBox(height: AppSpacing.lg),
            _Subhead(l10n.archCostLabel),
            _English(Text(topic.cost, style: body)),
            const SizedBox(height: AppSpacing.lg),
            _Subhead(l10n.uiKeySafeguards),
            for (final item in topic.technicalHighlights)
              _English(_Safeguard(text: item, style: body)),
            if (topic.id == 'offline_first')
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: _SampleCodeButton(
                  label: l10n.currencyCacheSample,
                  onPressed: () {
                    SoundService.instance.playClick();
                    Analytics.event(
                      'cta_code_sample',
                      params: {'sample': 'currency_cache'},
                    );
                    launchUrl(
                      Uri.parse(ProfileLinks.currencyCache),
                      mode: LaunchMode.externalApplication,
                    );
                  },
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
class _SampleCodeButton extends StatefulWidget {
  const _SampleCodeButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  State<_SampleCodeButton> createState() => _SampleCodeButtonState();
}

class _SampleCodeButtonState extends State<_SampleCodeButton> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final nudge = isRtl ? -0.14 : 0.14;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() => _hovered = true);
        }
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: AnimatedScale(
        scale: !reduce && _pressed ? 0.97 : 1.0,
        duration: reduce
            ? Duration.zero
            : (_pressed ? AppMotion.micro : AppMotion.xs),
        curve: AppMotion.easeOutSnappy,
        child: Material(
          color: _hovered ? context.tonalSurfaceHover : context.tonalSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.control),
            side: BorderSide(
              color: _focused
                  ? scheme.primary
                  : (_hovered
                      ? context.accentText.withValues(alpha: 0.45)
                      : context.glassBorderStrong),
              width: _focused ? 1.5 : 1.0,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onPressed,
            onFocusChange: (f) => setState(() => _focused = f),
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            hoverColor: Colors.transparent,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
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
                        widget.label,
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
                        offset: _hovered && !reduce
                            ? Offset(nudge, 0)
                            : Offset.zero,
                        duration: reduce ? Duration.zero : AppMotion.chipHover,
                        curve: AppMotion.easeOutSnappy,
                        child: DirIcon(
                          Icons.arrow_forward_rounded,
                          size: 15,
                          color:
                              _hovered ? context.accentText : context.mutedText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
