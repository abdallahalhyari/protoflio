import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart'
    show TopNav;

/// Prev/next pager for the mobile continuous
/// scroll layout. Reads page state from [HomeController].
class MobilePager extends StatelessWidget {
  const MobilePager({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.of(context);
    return ValueListenableBuilder<int>(
      valueListenable: controller.pageIndex,
      builder: (context, page, _) => _MobilePagerContent(
        controller: controller,
        page: page,
      ),
    );
  }
}

class _MobilePagerContent extends StatelessWidget {
  const _MobilePagerContent({required this.controller, required this.page});

  final HomeController controller;
  final int page;

  @override
  Widget build(BuildContext context) {
    final pageCount = controller.pageCount;
    final isDark = context.isDarkMode;
    final l10n = AppLocalizations.of(context)!;

    final sections = TopNav.getLabels(context);
    final canPrev = page > 0;
    final canNext = page < pageCount - 1;
    final reduce = AppMedia.reduceMotion(context);

    final radius = BorderRadius.circular(AppRadius.container);

    return Material(
      color: Colors.transparent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: AppElevation.floating(isDark),
        ),
        child: ConditionalBlur(
          sigma: 14,
          borderRadius: radius,
          child: Container(
            constraints: const BoxConstraints.tightFor(width: 240),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
            decoration: BoxDecoration(
              color: context.cardGlass.withValues(alpha: isDark ? 0.88 : 0.94),
              borderRadius: radius,
              border: Border.all(color: context.glassBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PagerArrowButton(
                  icon: Icons.chevron_left_rounded,
                  label: l10n.previousSection,
                  color:
                      !canPrev ? context.glassBorderStrong : context.onSurface,
                  onTap: canPrev
                      ? () {
                          SoundService.instance.playPageTurn();
                          controller.scrollToMobileSection(page - 1);
                        }
                      : null,
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: reduce ? Duration.zero : AppMotion.micro,
                    switchInCurve: AppMotion.easeOutSnappy,
                    switchOutCurve: AppMotion.easeOutSnappy,
                    layoutBuilder: (currentChild, _) =>
                        currentChild ?? const SizedBox.shrink(),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: reduce
                          ? child
                          : SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.14),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                    ),
                    child: Wrap(
                      key: ValueKey<int>(page),
                      spacing: AppSpacing.sm,
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (page < sections.length)
                          Text(
                            sections[page],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: AppTypography.body,
                              color: context.onSurface,
                            ),
                          ),
                        Text(
                          // Isolated: under RTL "06 / 07" otherwise renders "07 / 06".
                          ltrAlways(
                            context,
                            '${(page + 1).toString().padLeft(2, '0')} / '
                            '${pageCount.toString().padLeft(2, '0')}',
                          ),
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w600,
                            color: context.accentText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 2),
                _PagerArrowButton(
                  icon: Icons.chevron_right_rounded,
                  label: l10n.nextSection,
                  color:
                      !canNext ? context.glassBorderStrong : context.accentText,
                  onTap: canNext
                      ? () {
                          SoundService.instance.playPageTurn();
                          controller.scrollToMobileSection(page + 1);
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PagerArrowButton extends StatefulWidget {
  const _PagerArrowButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  State<_PagerArrowButton> createState() => _PagerArrowButtonState();
}

class _PagerArrowButtonState extends State<_PagerArrowButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final enabled = widget.onTap != null;

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: Tooltip(
        message: widget.label,
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (e) {
            if (enabled &&
                (e.kind == PointerDeviceKind.mouse ||
                    e.kind == PointerDeviceKind.touch)) {
              setState(() => _pressed = true);
            }
          },
          onPointerUp: (_) {
            if (_pressed) setState(() => _pressed = false);
          },
          onPointerCancel: (_) {
            if (_pressed) setState(() => _pressed = false);
          },
          child: AnimatedScale(
            scale: !reduce && enabled && _pressed ? 0.96 : 1.0,
            duration: reduce
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.snap),
            curve: AppMotion.easeOutSnappy,
            child: InkResponse(
              radius: 22,
              onTap: widget.onTap,
              child: SizedBox.square(
                dimension: 44,
                child: Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: enabled
                          ? widget.color.withValues(alpha: .09)
                          : Colors.transparent,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child:
                          DirIcon(widget.icon, size: 22, color: widget.color),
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
