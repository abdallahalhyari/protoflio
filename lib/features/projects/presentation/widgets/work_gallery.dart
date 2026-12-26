import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/pages/project_modal.dart';
import 'package:profile/features/projects/presentation/utils/project_copy.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_cta.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_figure_line.dart';
import 'package:profile/features/projects/presentation/widgets/card/hero/nathealth_hero_switcher.dart';
import 'package:profile/features/projects/presentation/widgets/card/project_card_hero.dart';
import 'package:profile/features/projects/presentation/widgets/featured_demo_card.dart';
import 'package:profile/features/projects/presentation/widgets/raqibjo_showcase_card.dart';
import 'package:profile/features/projects/presentation/widgets/work_section_band.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';

/// Desktop Editorial Gallery Showcase: renders all four production case studies
/// immediately in an equal-height 2×2 visual gallery grid, followed by a
/// paired independent & graduation showcase row (`Mizan ERP` + `RaqibJo`).
class WorkGallery extends StatelessWidget {
  const WorkGallery({
    super.key,
    required this.projects,
    this.revealVisible = true,
  });

  final List<Project> projects;
  final bool revealVisible;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final rows = <Widget>[];
    for (var i = 0; i < projects.length; i += 2) {
      if (i > 0) rows.add(const SizedBox(height: AppSpacing.lg));
      final hasSecond = i + 1 < projects.length;
      final rowIndex = i ~/ 2;
      rows.add(
        StaggeredEntrance(
          isVisible: revealVisible,
          delayMs: rowIndex * 45,
          slideOffset: 8.0,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _WorkGalleryCard(
                    key: ValueKey('work_gallery_card_$i'),
                    project: projects[i],
                    index: i,
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: hasSecond
                      ? _WorkGalleryCard(
                          key: ValueKey('work_gallery_card_${i + 1}'),
                          project: projects[i + 1],
                          index: i + 1,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      key: const Key('work_gallery'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WorkSectionBand(label: loc.workBandClientEyebrow),
        ...rows,
        const SizedBox(height: AppSpacing.xxl),
        WorkSectionBand(label: loc.workBandIndependentEyebrow),
        StaggeredEntrance(
          isVisible: revealVisible,
          delayMs: 90,
          slideOffset: 8.0,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Expanded(
                  child: FeaturedDemoCard(isDesktop: true),
                ),
                const SizedBox(width: AppSpacing.lg),
                const Expanded(
                  child: RaqibJoShowcaseCard(isDesktop: true),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _WorkGalleryCard extends StatefulWidget {
  const _WorkGalleryCard({
    super.key,
    required this.project,
    required this.index,
  });

  final Project project;
  final int index;

  @override
  State<_WorkGalleryCard> createState() => _WorkGalleryCardState();
}

class _WorkGalleryCardState extends State<_WorkGalleryCard> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;
  bool _showNatRing = false;

  static const _natRingStack = [
    'Flutter',
    'BLE & TelemetryBloc',
    'SQLCipher Batch',
    'Live ECG',
  ];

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
    final loc = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reduce = AppMedia.reduceMotion(context);
    final project = widget.project;
    final isNatHealth = project.company == 'NatHealth';
    final name = isNatHealth && _showNatRing
        ? loc.projectNameNatRing
        : localizedProjectName(loc, project);
    final outcome = isNatHealth && _showNatRing
        ? loc.projectOutcomeNatRing
        : localizedProjectOutcome(loc, project);
    final displayStack =
        isNatHealth && _showNatRing ? _natRingStack : project.stack;
    final figure = localizedProjectFigure(loc, project);
    final caseStudySlug = CaseStudyRouter.slugForCompany(project.company);
    final heroTag =
        'project_hero_${caseStudySlug ?? project.name.toLowerCase().replaceAll(' ', '_')}';
    final numLabel = (widget.index + 1).toString().padLeft(2, '0');
    final active = _hovered || _focused;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Focus(
        canRequestFocus: false,
        onFocusChange: (focused) => setState(() => _focused = focused),
        child: MouseRegion(
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _hovered = true);
            }
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: Listener(
            behavior: HitTestBehavior.translucent,
            onPointerDown: (e) {
              if (e.kind == PointerDeviceKind.mouse ||
                  e.kind == PointerDeviceKind.touch) {
                setState(() => _pressed = true);
              }
            },
            onPointerUp: (_) {
              if (_pressed) setState(() => _pressed = false);
            },
            onPointerCancel: (_) {
              if (_pressed) setState(() => _pressed = false);
            },
            child: AnimatedSlide(
              offset: !reduce && _hovered && !_pressed
                  ? const Offset(0, -0.008)
                  : Offset.zero,
              duration: reduce
                  ? Duration.zero
                  : (_hovered ? AppMotion.snap : AppMotion.xs),
              curve: AppMotion.easeOutSnappy,
              child: AnimatedScale(
                scale: !reduce && _pressed ? 0.985 : 1.0,
                duration: reduce
                    ? Duration.zero
                    : (_pressed ? AppMotion.micro : AppMotion.xs),
                curve: AppMotion.easeOutSnappy,
                child: RepaintBoundary(
                  child: SpecularSpotlight(
                    child: AnimatedContainer(
                      duration: reduce ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      decoration: BoxDecoration(
                        color: context.cardGlass,
                        gradient: isDark
                            ? const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.darkCardHover,
                                  AppColors.darkCard
                                ],
                                stops: [0.0, 0.5],
                              )
                            : null,
                        borderRadius:
                            BorderRadius.circular(AppRadius.container),
                        boxShadow: active
                            ? AppElevation.lifted(isDark)
                            : (isDark
                                ? AppElevation.floating(true)
                                : AppElevation.subtle(false)),
                      ),
                      foregroundDecoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(AppRadius.container),
                        border: Border.all(
                          color: active
                              ? context.accentText
                                  .withValues(alpha: isDark ? 0.52 : 0.42)
                              : context.glassBorder,
                          width: active ? 1.5 : 1.0,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Stack(
                            children: [
                              GestureDetector(
                                excludeFromSemantics: true,
                                onTap: _openStudy,
                                child: MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: ColoredBox(
                                    color: AppColors.darkNight,
                                    child: ClipRect(
                                      child: SizedBox(
                                        height: 196,
                                        width: double.infinity,
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            AnimatedScale(
                                              scale: !reduce && _hovered
                                                  ? 1.024
                                                  : 1.0,
                                              duration: reduce
                                                  ? Duration.zero
                                                  : (_hovered
                                                      ? AppMotion.chipHover
                                                      : AppMotion.micro),
                                              curve: AppMotion.easeOutSnappy,
                                              child: project.heroImagePath !=
                                                      null
                                                  ? Hero(
                                                      tag: heroTag,
                                                      child: Stack(
                                                        fit: StackFit.expand,
                                                        children: [
                                                          RetryingAssetImage(
                                                            project
                                                                .heroImagePath!,
                                                            fit: BoxFit.cover,
                                                            cacheWidth: 900,
                                                            filterQuality:
                                                                FilterQuality
                                                                    .high,
                                                            gaplessPlayback:
                                                                true,
                                                            excludeFromSemantics:
                                                                true,
                                                          ),
                                                          if (isNatHealth)
                                                            AnimatedOpacity(
                                                              key: const Key(
                                                                'nathealth_natring_hero_layer',
                                                              ),
                                                              opacity:
                                                                  _showNatRing
                                                                      ? 1.0
                                                                      : 0.0,
                                                              duration: reduce
                                                                  ? Duration
                                                                      .zero
                                                                  : AppMotion
                                                                      .chipHover,
                                                              curve: AppMotion
                                                                  .easeOutSnappy,
                                                              child:
                                                                  const RetryingAssetImage(
                                                                'assets/images/projects/natring.webp',
                                                                fit: BoxFit
                                                                    .cover,
                                                                cacheWidth: 900,
                                                                filterQuality:
                                                                    FilterQuality
                                                                        .high,
                                                                gaplessPlayback:
                                                                    true,
                                                                excludeFromSemantics:
                                                                    true,
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                    )
                                                  : CardFallbackPlaceholder(
                                                      project: project,
                                                      scheme: scheme,
                                                      isDesktop: true,
                                                      isDark: isDark,
                                                      caseStudySlug:
                                                          caseStudySlug,
                                                    ),
                                            ),
                                            if (isDark)
                                              Positioned(
                                                left: 0,
                                                right: 0,
                                                bottom: 0,
                                                height: 56,
                                                child: IgnorePointer(
                                                  child: DecoratedBox(
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin:
                                                            Alignment.topCenter,
                                                        end: Alignment
                                                            .bottomCenter,
                                                        colors: [
                                                          Colors.transparent,
                                                          context.cardGlass
                                                              .withValues(
                                                                  alpha: 0.72),
                                                          context.cardGlass,
                                                        ],
                                                        stops: const [
                                                          0.0,
                                                          0.65,
                                                          1.0,
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            else
                                              Positioned(
                                                left: 0,
                                                right: 0,
                                                bottom: 0,
                                                height: isNatHealth ? 44 : 1,
                                                child: isNatHealth
                                                    ? IgnorePointer(
                                                        child: DecoratedBox(
                                                          decoration:
                                                              BoxDecoration(
                                                            gradient:
                                                                LinearGradient(
                                                              begin: Alignment
                                                                  .topCenter,
                                                              end: Alignment
                                                                  .bottomCenter,
                                                              colors: [
                                                                Colors
                                                                    .transparent,
                                                                AppColors
                                                                    .darkNight
                                                                    .withValues(
                                                                        alpha:
                                                                            0.52),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    : ColoredBox(
                                                        color: context.divider,
                                                      ),
                                              ),
                                            PositionedDirectional(
                                              start: AppSpacing.md,
                                              top: AppSpacing.md,
                                              child: IgnorePointer(
                                                child: ExcludeSemantics(
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.darkNight
                                                          .withValues(
                                                              alpha: 0.76),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        AppRadius.control - 2,
                                                      ),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .goldSoft
                                                            .withValues(
                                                                alpha: 0.36),
                                                      ),
                                                    ),
                                                    child: Text(
                                                      numLabel,
                                                      style: const TextStyle(
                                                        fontFamily:
                                                            AppTypography
                                                                .monoFont,
                                                        fontSize:
                                                            AppTypography.label,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        letterSpacing: 0.8,
                                                        color:
                                                            AppColors.goldSoft,
                                                        fontFeatures: [
                                                          FontFeature
                                                              .tabularFigures(),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            PositionedDirectional(
                                              end: AppSpacing.md,
                                              top: AppSpacing.md,
                                              child: IgnorePointer(
                                                child: AnimatedOpacity(
                                                  opacity: active ? 1.0 : 0.0,
                                                  duration: reduce
                                                      ? Duration.zero
                                                      : AppMotion.snap,
                                                  curve:
                                                      AppMotion.easeOutSnappy,
                                                  child: Container(
                                                    width: 32,
                                                    height: 32,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.darkNight
                                                          .withValues(
                                                              alpha: 0.78),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: AppColors
                                                            .goldSoft
                                                            .withValues(
                                                                alpha: 0.45),
                                                      ),
                                                    ),
                                                    alignment: Alignment.center,
                                                    child: const Icon(
                                                      Icons.north_east_rounded,
                                                      size: 15,
                                                      color: AppColors.goldSoft,
                                                    ),
                                                  ),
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
                              if (isNatHealth)
                                PositionedDirectional(
                                  start: AppSpacing.md,
                                  bottom: AppSpacing.sm,
                                  child: NatHealthHeroSwitcher(
                                    showNatRing: _showNatRing,
                                    onChanged: (ring) =>
                                        setState(() => _showNatRing = ring),
                                  ),
                                ),
                            ],
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                AppSpacing.lg,
                                AppSpacing.md,
                                AppSpacing.lg,
                                AppSpacing.lg,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    excludeFromSemantics: true,
                                    onTap: _openStudy,
                                    child: MouseRegion(
                                      cursor: SystemMouseCursors.click,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Wrap(
                                            spacing: AppSpacing.sm,
                                            runSpacing: 4,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.center,
                                            children: [
                                              Text(
                                                project.company,
                                                style: TextStyle(
                                                  fontFamily:
                                                      AppTypography.monoFont,
                                                  fontSize: AppTypography.label,
                                                  fontWeight: FontWeight.w700,
                                                  letterSpacing: 0.4,
                                                  color: context.sequenceLine,
                                                ),
                                              ),
                                              Text(
                                                '·  ${project.domain}',
                                                style: TextStyle(
                                                  fontFamily:
                                                      AppTypography.monoFont,
                                                  fontSize: AppTypography.label,
                                                  color: context.mutedText,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: AppSpacing.xs),
                                          AnimatedSwitcher(
                                            duration: reduce
                                                ? AppMotion.reducedFade
                                                : AppMotion.snap,
                                            switchInCurve:
                                                AppMotion.easeOutSnappy,
                                            switchOutCurve:
                                                AppMotion.easeOutSnappy,
                                            child: Column(
                                              key: ValueKey(
                                                '${project.company}_$_showNatRing',
                                              ),
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                AnimatedDefaultTextStyle(
                                                  duration: reduce
                                                      ? Duration.zero
                                                      : AppMotion.snap,
                                                  curve:
                                                      AppMotion.easeOutSnappy,
                                                  style: TextStyle(
                                                    fontFamily: AppTypography
                                                        .headingFamily(
                                                      rtl: rtl,
                                                    ),
                                                    fontSize: rtl
                                                        ? AppTypography.title +
                                                            2
                                                        : AppTypography
                                                                .heading +
                                                            2,
                                                    fontWeight: rtl
                                                        ? FontWeight.w600
                                                        : FontWeight.w400,
                                                    letterSpacing: 0,
                                                    height: rtl ? 1.22 : 1.14,
                                                    color: active
                                                        ? context.accentText
                                                        : context.onSurface,
                                                  ),
                                                  child: Text(name),
                                                ),
                                                const SizedBox(
                                                  height: AppSpacing.smd,
                                                ),
                                                if (outcome != null)
                                                  CardFigureLine(
                                                    value: figure?.value,
                                                    label: figure?.label ??
                                                        outcome,
                                                    scheme: scheme,
                                                    isDark: isDark,
                                                    stacked:
                                                        MediaQuery.textScalerOf(
                                                                    context)
                                                                .scale(14) >
                                                            18,
                                                  )
                                                else
                                                  Text(
                                                    ltrContent(
                                                      context,
                                                      localizedProjectTagline(
                                                        loc,
                                                        project,
                                                      ),
                                                    ),
                                                    style: TextStyle(
                                                      fontSize:
                                                          AppTypography.lead,
                                                      height: 1.54,
                                                      color: context.onSurface
                                                          .withValues(
                                                              alpha: 0.90),
                                                    ),
                                                  ),
                                                if (displayStack
                                                    .isNotEmpty) ...[
                                                  const SizedBox(
                                                    height: AppSpacing.md,
                                                  ),
                                                  WorkTechSpecStrip(
                                                    tags: displayStack,
                                                    maxItems: 4,
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  const SizedBox(height: AppSpacing.md),
                                  Divider(height: 1, color: context.divider),
                                  const SizedBox(height: AppSpacing.md),
                                  SizedBox(
                                    width: double.infinity,
                                    child: Wrap(
                                      spacing: AppSpacing.sm,
                                      runSpacing: AppSpacing.sm,
                                      alignment: WrapAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        ReadCaseStudyCta(
                                          projectName: name,
                                          scheme: scheme,
                                          isHovered: active,
                                          isDesktop: true,
                                          isDark: isDark,
                                          solid: true,
                                          onTap: _openStudy,
                                        ),
                                        if (project.url != null ||
                                            project.linkedinUrl != null ||
                                            caseStudySlug != null)
                                          CompanyQuickLinks(
                                            project: project,
                                            scheme: scheme,
                                            caseStudySlug: caseStudySlug,
                                          ),
                                      ],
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
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
