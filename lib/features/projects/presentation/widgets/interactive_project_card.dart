import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/pages/project_modal.dart';
import 'package:profile/features/projects/presentation/widgets/card/project_card_hero.dart';
import 'package:profile/features/projects/presentation/widgets/card/project_card_body.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

class InteractiveProjectCard extends StatefulWidget {
  final Project project;
  final int index;
  final ColorScheme scheme;
  final bool isDesktop;

  /// Stretch to the height the parent gives (a grid row), pinning the
  /// "Read case study" row to the bottom. Otherwise the card takes its
  /// natural height.
  final bool fillHeight;

  const InteractiveProjectCard({
    super.key,
    required this.project,
    required this.index,
    required this.scheme,
    required this.isDesktop,
    this.fillHeight = false,
  });

  @override
  State<InteractiveProjectCard> createState() => _InteractiveProjectCardState();
}

class _InteractiveProjectCardState extends State<InteractiveProjectCard> {
  bool _isHovered = false;
  bool _isFocused = false;
  bool _showNatRing = false;

  void _openStudy() {
    SoundService.instance.playClick();
    final slug = CaseStudyRouter.slugForCompany(widget.project.company);
    if (slug != null) {
      CaseStudyRouter.push(context, slug);
    } else {
      showProjectCaseStudy(
        context,
        project: widget.project,
        index: widget.index,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    // Pointer over the card or keyboard focus inside it: the border turns
    // gold, while the artwork gives way to the implementation notes.
    final isActive = _isHovered || _isFocused;
    final caseStudySlug =
        CaseStudyRouter.slugForCompany(widget.project.company);

    final art = widget.project.heroImagePath != null
        ? CardHeroImage(
            project: widget.project,
            scheme: widget.scheme,
            isDesktop: widget.isDesktop,
            isDark: isDark,
            caseStudySlug: caseStudySlug,
            showNatRing: _showNatRing,
            onToggleNatRing:
                !widget.isDesktop && widget.project.company == 'NatHealth'
                    ? (ring) => setState(() => _showNatRing = ring)
                    : null,
          )
        : CardFallbackPlaceholder(
            project: widget.project,
            scheme: widget.scheme,
            isDesktop: widget.isDesktop,
            isDark: isDark,
            caseStudySlug: caseStudySlug,
          );
    final pinFoot = widget.fillHeight;
    final body = CardBodyContent(
      project: widget.project,
      scheme: widget.scheme,
      isDesktop: widget.isDesktop,
      isHovered: isActive,
      isDark: isDark,
      pinFoot: pinFoot,
      showNatRing: _showNatRing,
      onOpenStudy: _openStudy,
    );

    return Focus(
        canRequestFocus: false,
        onFocusChange: (focused) => setState(() => _isFocused = focused),
        child: RepaintBoundary(
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            child: MouseRegion(
              onEnter: (e) {
                if (e.kind == PointerDeviceKind.mouse) {
                  setState(() => _isHovered = true);
                }
              },
              onExit: (_) {
                if (_isHovered) setState(() => _isHovered = false);
              },
              child: SpecularSpotlight(
                child: AnimatedContainer(
                  duration: AppMedia.reduceMotion(context)
                      ? Duration.zero
                      : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.container),
                    color: context.cardGlass,
                    gradient: isDark
                        ? const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.darkCardHover,
                              AppColors.darkCard,
                            ],
                            stops: [0.0, 0.45],
                          )
                        : null,
                    border: Border.all(
                      color: isActive
                          ? widget.scheme.primary.withValues(alpha: 0.65)
                          : context.glassBorder,
                      width: isActive ? 1.5 : 1.0,
                    ),
                    boxShadow: isActive
                        ? AppElevation.lifted(isDark)
                        : (isDark
                            ? AppElevation.floating(true)
                            : AppElevation.subtle(false)),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.container),
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        canRequestFocus: false,
                        excludeFromSemantics: true,
                        // The gold border and title mark hover; no tint over
                        // the whole card on top of them.
                        hoverColor: Colors.transparent,
                        onTap: _openStudy,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: widget.isDesktop ? 300 : 270,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (widget.isDesktop)
                                _ProjectPreview(
                                  active: isActive,
                                  artwork: art,
                                  details: Padding(
                                    padding:
                                        const EdgeInsets.all(AppSpacing.md),
                                    child: ProjectImplementation(
                                        project: widget.project),
                                  ),
                                )
                              else
                                art,
                              if (pinFoot) Expanded(child: body) else body,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}

/// The notes size the frame. The artwork fills it even with larger text,
/// so the case study action stays in place on hover and keyboard focus.
class _ProjectPreview extends StatelessWidget {
  const _ProjectPreview({
    required this.active,
    required this.artwork,
    required this.details,
  });

  final bool active;
  final Widget artwork;
  final Widget details;

  @override
  Widget build(BuildContext context) {
    final reduced = AppMedia.reduceMotion(context);
    final target = active ? 1.0 : 0.0;
    return ClipRect(
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: target),
        duration: reduced ? Duration.zero : AppMotion.switcher,
        curve: AppMotion.easeOutCubic,
        builder: (context, progress, _) {
          final t = reduced ? target : progress;
          Widget layer(Widget child, double opacity, bool visible, double dy,
              {StackFit fit = StackFit.loose}) {
            return IndexedStack(
              index: opacity == 0 ? null : 0,
              sizing: fit,
              children: [
                ExcludeSemantics(
                  excluding: !visible,
                  child: IgnorePointer(
                    ignoring: !visible,
                    child: Opacity(
                      opacity: opacity,
                      child: Transform.translate(
                          offset: Offset(0, dy), child: child),
                    ),
                  ),
                ),
              ],
            );
          }

          return Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                  child: layer(artwork, 1 - t, !active, -10 * t,
                      fit: StackFit.expand)),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 216),
                child: layer(details, t, active, 16 * (1 - t)),
              ),
            ],
          );
        },
      ),
    );
  }
}
