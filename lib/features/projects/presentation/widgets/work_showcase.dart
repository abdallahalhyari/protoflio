import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart'
    show Animate, FadeEffect, MoveEffect;
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/pages/project_modal.dart';
import 'package:profile/features/projects/presentation/utils/project_copy.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_body_content.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_cta.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_figure_line.dart';
import 'package:profile/features/projects/presentation/widgets/card/project_card_hero.dart';
import 'package:profile/features/projects/presentation/widgets/featured_demo_card.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Keep the project outcome, challenge and role visible. The system design
/// and stack are available on demand with a pointer, keyboard or touch.
class WorkShowcase extends StatefulWidget {
  const WorkShowcase({
    super.key,
    required this.projects,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<Project> projects;

  /// `0 .. projects.length - 1` selects an employer case study;
  /// `projects.length` selects the live Jordan ERP interactive demo.
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  State<WorkShowcase> createState() => _WorkShowcaseState();
}

class _WorkShowcaseState extends State<WorkShowcase> {
  final _nodes = <int, FocusNode>{};
  bool _animateSelection = false;
  bool _switching = false;

  int get _totalCount => widget.projects.length + 1;
  FocusNode _node(int i) => _nodes.putIfAbsent(
        i,
        () => FocusNode(debugLabel: 'Work item $i'),
      );

  @override
  void dispose() {
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _selectIndex(int index, {bool keyboard = false}) {
    if (widget.selectedIndex == index) return;
    // A rapid second selection should finish immediately, without flashing
    // through another transparent frame or retaining outgoing controls.
    _animateSelection = !_switching &&
        !keyboard &&
        HardwareKeyboard.instance.logicalKeysPressed.isEmpty;
    _switching = _animateSelection;
    SoundService.instance.playClick();
    widget.onSelect(index);
  }

  void _moveTo(int index) {
    final node = _node(index);
    node.requestFocus();
    _selectIndex(index, keyboard: true);
    final target = node.context;
    if (target != null) {
      Scrollable.ensureVisible(target,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd);
      Scrollable.ensureVisible(target,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final reduceMotion = AppMedia.reduceMotion(context);
    final projects = widget.projects;
    final safeIndex = widget.selectedIndex.clamp(0, _totalCount - 1);
    final isDemoSelected = safeIndex == projects.length;

    final stage = isDemoSelected
        ? const KeyedSubtree(
            key: ValueKey('stage_jordan_erp'),
            child: FeaturedDemoCard(
              isDesktop: true,
            ),
          )
        : _ProjectStageCard(
            key: ValueKey('stage_${projects[safeIndex].company}'),
            project: projects[safeIndex],
            index: safeIndex,
          );
    return Row(
      key: const Key('projects_showcase'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: kMasterRailWidth,
          child: CallbackShortcuts(
            bindings: <ShortcutActivator, VoidCallback>{
              const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                  _moveTo((safeIndex + 1) % _totalCount),
              const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                  _moveTo((safeIndex - 1 + _totalCount) % _totalCount),
              const SingleActivator(LogicalKeyboardKey.home): () => _moveTo(0),
              const SingleActivator(LogicalKeyboardKey.end): () =>
                  _moveTo(_totalCount - 1),
            },
            child: Column(
              key: const Key('work_index_rail'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < projects.length; i++) ...[
                  if (i > 0 && safeIndex != i && safeIndex != i - 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Divider(
                        height: 1,
                        thickness: 1,
                        color: context.divider,
                      ),
                    )
                  else if (i > 0)
                    const SizedBox(height: AppSpacing.xs),
                  _WorkIndexRow(
                    key: ValueKey('work_rail_item_$i'),
                    node: _node(i),
                    indexLabel: (i + 1).toString().padLeft(2, '0'),
                    eyebrow: projects[i].company,
                    title: localizedProjectName(loc, projects[i]),
                    metric: localizedProjectFigure(loc, projects[i])?.value,
                    selected: safeIndex == i,
                    onTap: () => _selectIndex(i),
                  ),
                ],
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: AppSpacing.sm + 2),
                  child:
                      Divider(height: 1, thickness: 1, color: context.divider),
                ),
                _WorkIndexRow(
                  key: const Key('work_rail_item_demo'),
                  node: _node(projects.length),
                  eyebrow: 'Flutter Web',
                  title: loc.demoJordanErpTitle,
                  badgeText: loc.workLiveDemoBadge,
                  isLiveDemo: true,
                  selected: isDemoSelected,
                  onTap: () => _selectIndex(projects.length),
                ),
                const SizedBox(height: AppSpacing.md),
                _WorkStepperBar(
                  currentIndex: safeIndex,
                  totalCount: _totalCount,
                  onPrevious: () =>
                      _selectIndex((safeIndex - 1 + _totalCount) % _totalCount),
                  onNext: () => _selectIndex((safeIndex + 1) % _totalCount),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xl),
        Expanded(
          child: RepaintBoundary(
            child: KeyedSubtree(
              key: const Key('work_showcase_stage'),
              // Keep only the selected project in the focus and semantics trees.
              child: _animateSelection
                  ? Animate(
                      key: ValueKey(safeIndex),
                      onComplete: (_) => _switching = false,
                      effects: [
                        FadeEffect(
                            begin: 0.4,
                            end: 1,
                            duration: reduceMotion
                                ? AppMotion.reducedFade
                                : AppMotion.snap,
                            curve: AppMotion.easeOutSnappy),
                        if (!reduceMotion)
                          MoveEffect(
                              begin: const Offset(0, 6),
                              end: Offset.zero,
                              duration: AppMotion.snap,
                              curve: AppMotion.easeOutSnappy),
                      ],
                      child: stage,
                    )
                  : stage,
            ),
          ),
        ),
      ],
    );
  }
}

class _WorkIndexRow extends StatefulWidget {
  const _WorkIndexRow({
    super.key,
    required this.node,
    this.indexLabel,
    required this.eyebrow,
    required this.title,
    this.metric,
    this.badgeText,
    this.isLiveDemo = false,
    required this.selected,
    required this.onTap,
  });

  final FocusNode node;
  final String? indexLabel;
  final String eyebrow;
  final String title;
  final String? metric;
  final String? badgeText;
  final bool isLiveDemo;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_WorkIndexRow> createState() => _WorkIndexRowState();
}

class _WorkIndexRowState extends State<_WorkIndexRow> {
  void _activate() {
    // Keep subsequent arrow, Home and End presses in the project list.
    widget.node.requestFocus();
    widget.onTap();
  }

  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = AppMedia.reduceMotion(context);
    final instant = reduceMotion ||
        _focused ||
        HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
    final active = widget.selected;

    final bgColor = active
        ? context.cardGlass
        : (_hovered ? context.tonalSurface : Colors.transparent);
    final borderColor = _focused
        ? scheme.primary
        : (active
            ? scheme.primary.withValues(alpha: context.isDarkMode ? 0.36 : 0.28)
            : Colors.transparent);
    final isDark = context.isDarkMode;

    return Semantics(
      button: true,
      selected: active,
      excludeSemantics: true,
      focusable: true,
      focused: _focused,
      onTap: _activate,
      label: widget.metric != null
          ? '${widget.eyebrow}, ${widget.title}, ${widget.metric}'
          : '${widget.eyebrow}, ${widget.title}',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (event) {
          if (event.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: !reduceMotion && _pressed ? 0.97 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.xs : AppMotion.micro),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              focusNode: widget.node,
              onTap: _activate,
              onFocusChange: (focused) => setState(() => _focused = focused),
              onTapDown: (details) {
                if (details.kind != null) setState(() => _pressed = true);
              },
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              child: AnimatedContainer(
                duration: instant ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                constraints: const BoxConstraints(minHeight: 64),
                decoration: BoxDecoration(
                  color: bgColor,
                  gradient: active && isDark
                      ? const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.darkCardHover, AppColors.darkCard],
                        )
                      : null,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  // Constant width avoids layout reflow during state swaps.
                  border: Border.all(
                    color: borderColor,
                    width: 1.5,
                  ),
                  boxShadow: active ? AppElevation.subtle(isDark) : null,
                ),
                clipBehavior: Clip.antiAlias,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AnimatedContainer(
                        duration: instant ? Duration.zero : AppMotion.snap,
                        width: 2.5,
                        color: active ? scheme.primary : Colors.transparent,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            12,
                            11,
                            12,
                            11,
                          ),
                          child: Row(
                            children: [
                              if (widget.isLiveDemo)
                                Padding(
                                  padding:
                                      const EdgeInsetsDirectional.only(end: 10),
                                  child: Icon(Icons.circle_rounded,
                                      size: 8, color: context.sequenceLine),
                                )
                              else if (widget.indexLabel != null)
                                SizedBox(
                                  width: 26,
                                  child: Text(
                                    widget.indexLabel!,
                                    style: TextStyle(
                                      fontFamily: AppTypography.monoFont,
                                      fontSize: AppTypography.caption,
                                      fontWeight: FontWeight.w700,
                                      color: active
                                          ? context.accentText
                                          : context.mutedText,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      widget.eyebrow,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: AppTypography.caption,
                                        fontWeight: FontWeight.w500,
                                        color: context.mutedText,
                                        height: 1.25,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      widget.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: AppTypography.listTitle,
                                        fontWeight: active
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                        color: active
                                            ? context.onSurface
                                            : context.onSurface
                                                .withValues(alpha: 0.86),
                                        height: 1.25,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (widget.metric != null) ...[
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  ltrContent(context, widget.metric!),
                                  style: TextStyle(
                                    fontSize: AppTypography.caption,
                                    fontWeight: FontWeight.w700,
                                    color: active
                                        ? context.accentText
                                        : context.mutedText,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ] else if (widget.badgeText != null) ...[
                                const SizedBox(width: AppSpacing.xs),
                                Text(
                                  widget.badgeText!,
                                  style: TextStyle(
                                    fontSize: AppTypography.caption,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                    color: context.sequenceLine,
                                  ),
                                ),
                              ] else if (active || _hovered) ...[
                                const SizedBox(width: AppSpacing.xs),
                                DirIcon(
                                  Icons.arrow_forward_rounded,
                                  size: 14,
                                  color: active
                                      ? context.accentText
                                      : context.mutedText,
                                ),
                              ],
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
    );
  }
}

class _WorkStepperBar extends StatelessWidget {
  const _WorkStepperBar({
    required this.currentIndex,
    required this.totalCount,
    required this.onPrevious,
    required this.onNext,
  });

  final int currentIndex;
  final int totalCount;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final pos = ltrAlways(
      context,
      '${(currentIndex + 1).toString().padLeft(2, '0')} / '
      '${totalCount.toString().padLeft(2, '0')}',
    );

    return Row(
      key: const Key('work_stepper'),
      children: [
        Expanded(
          child: Text(
            pos,
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.caption,
              fontWeight: FontWeight.w600,
              color: context.mutedText,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        _StepIconButton(
          key: const Key('work_prev_btn'),
          tooltip: loc.workPrevProject,
          icon: Icons.arrow_back_rounded,
          onPressed: onPrevious,
        ),
        const SizedBox(width: AppSpacing.xs + 2),
        _StepIconButton(
          key: const Key('work_next_btn'),
          tooltip: loc.workNextProject,
          icon: Icons.arrow_forward_rounded,
          onPressed: onNext,
        ),
      ],
    );
  }
}

class _StepIconButton extends StatefulWidget {
  const _StepIconButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  State<_StepIconButton> createState() => _StepIconButtonState();
}

class _StepIconButtonState extends State<_StepIconButton> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isForward = widget.icon == Icons.arrow_forward_rounded;
    final nudge = (isForward ? 0.14 : -0.14) * (isRtl ? -1 : 1);

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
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
          scale: !reduceMotion && _pressed ? 0.96 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.xs : AppMotion.micro),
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
                width: 1.5,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: widget.onPressed,
              onFocusChange: (focused) => setState(() => _focused = focused),
              onTapDown: (details) {
                if (details.kind != null) setState(() => _pressed = true);
              },
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              hoverColor: Colors.transparent,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: AnimatedSlide(
                    offset: _hovered && !reduceMotion
                        ? Offset(nudge, 0)
                        : Offset.zero,
                    duration: reduceMotion ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    child: DirIcon(
                      widget.icon,
                      size: 18,
                      color: _hovered ? context.accentText : context.onSurface,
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

class _ProjectStageCard extends StatefulWidget {
  const _ProjectStageCard({
    super.key,
    required this.project,
    required this.index,
  });

  final Project project;
  final int index;

  @override
  State<_ProjectStageCard> createState() => _ProjectStageCardState();
}

class _ProjectStageCardState extends State<_ProjectStageCard> {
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
    final reduceMotion = AppMedia.reduceMotion(context);
    final project = widget.project;
    final name = localizedProjectName(loc, project);
    final outcome = localizedProjectOutcome(loc, project);
    final figure = localizedProjectFigure(loc, project);
    final caseStudySlug = CaseStudyRouter.slugForCompany(project.company);
    final heroTag =
        'project_hero_${caseStudySlug ?? project.name.toLowerCase().replaceAll(' ', '_')}';

    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: RepaintBoundary(
        child: SpecularSpotlight(
          child: Container(
            decoration: BoxDecoration(
              color: context.cardGlass,
              gradient: isDark
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.darkCardHover, AppColors.darkCard],
                      stops: [0.0, 0.45],
                    )
                  : null,
              borderRadius: BorderRadius.circular(AppRadius.container),
              boxShadow: isDark
                  ? AppElevation.floating(true)
                  : AppElevation.subtle(false),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.container),
              border: Border.all(color: context.glassBorder),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Keep hover feedback local to the image.
                // Pointer shortcut to open the case study; ReadCaseStudyCta below
                // is the keyboard-focusable semantic control.
                _ArtworkHover(
                  enabled: !reduceMotion,
                  child: GestureDetector(
                    excludeFromSemantics: true,
                    onTap: _openStudy,
                    child: ColoredBox(
                      color: AppColors.darkNight,
                      child: ClipRect(
                        child: SizedBox(
                          height: (MediaQuery.sizeOf(context).height * .185)
                              .clamp(116.0, 204.0),
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              project.heroImagePath != null
                                  ? Hero(
                                      tag: heroTag,
                                      child: RetryingAssetImage(
                                        project.heroImagePath!,
                                        fit: BoxFit.cover,
                                        cacheWidth: 1000,
                                        gaplessPlayback: true,
                                        excludeFromSemantics: true,
                                      ),
                                    )
                                  : CardFallbackPlaceholder(
                                      project: project,
                                      scheme: scheme,
                                      isDesktop: true,
                                      isDark: isDark,
                                      caseStudySlug: caseStudySlug,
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
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            context.cardGlass
                                                .withValues(alpha: 0.72),
                                            context.cardGlass,
                                          ],
                                          stops: const [0.0, 0.65, 1.0],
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
                                  height: 1,
                                  child: ColoredBox(color: context.divider),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.md + 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ExcludeSemantics(
                                      child: Text(
                                        (widget.index + 1)
                                            .toString()
                                            .padLeft(2, '0'),
                                        style: TextStyle(
                                          fontFamily: AppTypography.monoFont,
                                          fontSize: AppTypography.label,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.6,
                                          color: context.accentText,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 12,
                                      height: 1,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      color: context.accentText
                                          .withValues(alpha: 0.45),
                                    ),
                                    Flexible(
                                      child: Text(
                                        project.company,
                                        style: TextStyle(
                                          fontSize: AppTypography.body,
                                          fontWeight: FontWeight.w600,
                                          color: context.mutedText,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  name,
                                  style: TextStyle(
                                    fontFamily: AppTypography.headingFamily(
                                      rtl: Directionality.of(context) ==
                                          TextDirection.rtl,
                                    ),
                                    fontSize: Directionality.of(context) ==
                                            TextDirection.rtl
                                        ? AppTypography.projectTitle
                                        : 38,
                                    fontWeight: Directionality.of(context) ==
                                            TextDirection.rtl
                                        ? FontWeight.w500
                                        : FontWeight.w400,
                                    letterSpacing: Directionality.of(context) ==
                                            TextDirection.rtl
                                        ? 0
                                        : -0.6,
                                    height: Directionality.of(context) ==
                                            TextDirection.rtl
                                        ? 1.2
                                        : 1.08,
                                    color: context.onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (project.url != null ||
                              project.linkedinUrl != null ||
                              caseStudySlug != null) ...[
                            const SizedBox(width: AppSpacing.md),
                            CompanyQuickLinks(
                              project: project,
                              scheme: scheme,
                              caseStudySlug: caseStudySlug,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (outcome != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: CardFigureLine(
                            value: figure?.value,
                            label: figure?.label ?? outcome,
                            scheme: scheme,
                            isDark: isDark,
                            stacked:
                                MediaQuery.textScalerOf(context).scale(14) > 18,
                          ),
                        )
                      else
                        Text(
                          ltrContent(
                              context, localizedProjectTagline(loc, project)),
                          style: TextStyle(
                            fontSize: AppTypography.lead,
                            height: 1.5,
                            color: context.onSurface.withValues(alpha: 0.88),
                          ),
                        ),
                      const SizedBox(height: AppSpacing.sm + 4),
                      ReadCaseStudyCta(
                        projectName: name,
                        scheme: scheme,
                        isHovered: false,
                        isDesktop: true,
                        isDark: isDark,
                        solid: true,
                        onTap: _openStudy,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Divider(height: 1, thickness: 1, color: context.divider),
                      const SizedBox(height: AppSpacing.md),
                      ProjectImplementation(
                        project: project,
                        inline: true,
                        collapseTechnicalDetails: true,
                      ),
                    ],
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

class _ArtworkHover extends StatefulWidget {
  const _ArtworkHover({required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  State<_ArtworkHover> createState() => _ArtworkHoverState();
}

class _ArtworkHoverState extends State<_ArtworkHover> {
  bool _inside = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (event) {
        if (event.kind == PointerDeviceKind.mouse && widget.enabled) {
          setState(() => _inside = true);
        }
      },
      onExit: (_) {
        if (_inside) setState(() => _inside = false);
      },
      child: ClipRect(
        child: Stack(
          children: [
            AnimatedScale(
              scale: widget.enabled && _inside ? 1.018 : 1,
              duration: !widget.enabled
                  ? Duration.zero
                  : (_inside ? AppMotion.chipHover : AppMotion.micro),
              curve: AppMotion.easeOutSnappy,
              child: widget.child,
            ),
            PositionedDirectional(
              end: AppSpacing.md,
              bottom: AppSpacing.md,
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: widget.enabled && _inside ? 1.0 : 0.0,
                  duration: !widget.enabled ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: AppColors.darkNight.withValues(alpha: 0.78),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.goldSoft.withValues(alpha: 0.45),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.north_east_rounded,
                      size: 16,
                      color: AppColors.goldSoft,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
