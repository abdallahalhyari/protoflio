import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/experience/domain/entities/experience.dart';
import 'package:profile/features/experience/presentation/utils/experience_period.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/features/experience/presentation/widgets/card/experience_card_content.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// One role on the career timeline: the period in a date gutter (desktop),
/// a node on the guilloche teal spine, and the role itself on an unboxed
/// band. The spine is the same one the Engineering diagram uses, so a
/// sequence reads the same way everywhere on the site.
///
/// The current role's node is a filled teal plate; past roles are open
/// rings. The selected role (tap, or arrow keys) gets a flat ink band.
class ExperienceCard extends StatefulWidget {
  final Experience exp;
  final ColorScheme scheme;
  final bool isDesktop;
  final bool isSelected;
  final VoidCallback? onSelect;

  /// Whether the spine runs above / below this role.
  final bool isFirst;
  final bool isLast;

  const ExperienceCard({
    super.key,
    required this.exp,
    required this.scheme,
    required this.isDesktop,
    this.isSelected = false,
    this.onSelect,
    this.isFirst = true,
    this.isLast = true,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool _hover = false;
  bool _pressed = false;

  static const double _bandTop = 12;
  static const double _gutterWidth = 148;
  static const double _spineWidth = 20;
  static const double _nodeSize = 10;

  @override
  Widget build(BuildContext context) {
    final exp = widget.exp;
    final isDark = context.isDarkMode;
    final isDesktop = widget.isDesktop;
    final isCurrent = isCurrentExperience(exp.period);
    final period = formatExperiencePeriod(context, exp.period);

    final spine = context.sequenceLine.withValues(alpha: isDark ? 0.45 : 0.75);
    final plate = context.sequenceLine;
    final elevated = isCurrent || widget.isSelected || _hover;
    final cardFill = (widget.isSelected || _hover)
        ? context.cardGlassHover
        : (isCurrent ? context.cardGlass : Colors.transparent);

    Widget segment(bool visible) => Container(
          width: 1.5,
          color: visible ? spine : Colors.transparent,
        );

    // Level with the company name on desktop, the period line on mobile.
    final nodeTop = _bandTop + (isDesktop ? 9 : 3);

    final node = isCurrent
        ? Container(
            width: _nodeSize + 6,
            height: _nodeSize + 6,
            decoration: BoxDecoration(
              color: plate.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Container(
              width: _nodeSize - 1,
              height: _nodeSize - 1,
              decoration: BoxDecoration(
                color: plate,
                shape: BoxShape.circle,
              ),
            ),
          )
        : Container(
            width: _nodeSize,
            height: _nodeSize,
            decoration: BoxDecoration(
              color: context.cardGlass,
              shape: BoxShape.circle,
              border: Border.all(color: spine, width: 1.5),
            ),
          );

    final reduceMotion = AppMedia.reduceMotion(context);
    return Semantics(
      container: true,
      selected: widget.isSelected,
      label: AppLocalizations.of(context)!.expRoleAtCompany(
        exp.role,
        exp.company,
        exp.period,
      ),
      explicitChildNodes: true,
      child: GestureDetector(
        excludeFromSemantics: true,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: () {
          SoundService.instance.playClick();
          widget.onSelect?.call();
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _hover = true);
            }
          },
          onExit: (_) {
            if (_hover) setState(() => _hover = false);
          },
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isDesktop) ...[
                  SizedBox(
                    width: _gutterWidth,
                    child: Padding(
                      padding: const EdgeInsets.only(top: _bandTop + 5),
                      child: Text(
                        period,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color:
                              isCurrent ? context.onSurface : context.mutedText,
                          fontSize: AppTypography.body,
                          fontWeight:
                              isCurrent ? FontWeight.w600 : FontWeight.w400,
                          height: 1.4,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                SizedBox(
                  width: _spineWidth,
                  child: Column(
                    children: [
                      SizedBox(
                        height: nodeTop,
                        child: segment(!widget.isFirst),
                      ),
                      node,
                      Expanded(child: segment(!widget.isLast)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: widget.isLast ? 0 : AppSpacing.sm + 4,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedScale(
                          scale: _pressed && !reduceMotion ? 0.992 : 1.0,
                          duration: reduceMotion
                              ? Duration.zero
                              : (_pressed ? AppMotion.micro : AppMotion.xs),
                          curve: AppMotion.easeOutSnappy,
                          child: SpecularSpotlight(
                            showTopRim: isCurrent || widget.isSelected,
                            child: AnimatedContainer(
                              duration:
                                  reduceMotion ? Duration.zero : AppMotion.snap,
                              curve: AppMotion.easeOutSnappy,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                isDesktop ? 20 : 14,
                                _bandTop,
                                isDesktop ? 20 : 14,
                                isDesktop ? 16 : 12,
                              ),
                              decoration: BoxDecoration(
                                color: cardFill,
                                gradient: isDark && isCurrent
                                    ? const LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          AppColors.darkCardHover,
                                          AppColors.darkCard,
                                        ],
                                      )
                                    : null,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.container),
                                border: Border.all(
                                  color: widget.isSelected
                                      ? widget.scheme.primary
                                          .withValues(alpha: 0.55)
                                      : (isCurrent || _hover
                                          ? context.glassBorder
                                          : Colors.transparent),
                                ),
                                boxShadow: isCurrent
                                    ? (isDark
                                        ? AppElevation.floating(true)
                                        : AppElevation.subtle(false))
                                    : null,
                              ),
                              child: CardContent(
                                exp: exp,
                                scheme: widget.scheme,
                                isDesktop: isDesktop,
                                period: isDesktop ? null : period,
                                isCurrent: isCurrent,
                                isDark: isDark,
                              ),
                            ),
                          ),
                        ),
                        if (!widget.isLast && !elevated)
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.xs),
                            child: Divider(height: 1, color: context.divider),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
