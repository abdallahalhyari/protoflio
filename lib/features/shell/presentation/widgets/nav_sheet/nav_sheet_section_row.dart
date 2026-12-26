import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_nav_sheet.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

/// One section in the menu: its number, title and what's in it. The
/// section on screen is marked in teal, the site's colour for position.
class NavSectionRow extends StatefulWidget {
  const NavSectionRow({
    super.key,
    required this.item,
    required this.isActive,
    required this.onSelect,
  });

  final NavSectionItem item;
  final bool isActive;
  final VoidCallback onSelect;

  @override
  State<NavSectionRow> createState() => _NavSectionRowState();
}

class _NavSectionRowState extends State<NavSectionRow> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final here = context.sequenceLine;
    final isActive = widget.isActive;
    final item = widget.item;
    final reduce = AppMedia.reduceMotion(context);

    return Semantics(
      selected: isActive,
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
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.985 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.snap),
          curve: AppMotion.easeOutSnappy,
          child: InkWell(
            onTap: widget.onSelect,
            borderRadius: BorderRadius.circular(AppRadius.control),
            child: Container(
              constraints: const BoxConstraints(minHeight: 56),
              decoration: isActive
                  ? BoxDecoration(
                      color: here.withValues(alpha: isDark ? 0.10 : 0.08),
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(
                        color: here.withValues(alpha: isDark ? 0.30 : 0.24),
                      ),
                    )
                  : null,
              clipBehavior: isActive ? Clip.antiAlias : Clip.none,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (isActive) Container(width: 2.5, color: here),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.smd,
                          vertical: AppSpacing.smd,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 32,
                              child: Text(
                                item.number,
                                style: TextStyle(
                                  fontFamily: AppTypography.monoFont,
                                  fontSize: AppTypography.body,
                                  fontWeight: isActive
                                      ? FontWeight.w700
                                      : FontWeight.w600,
                                  height: 1.45,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                  color: isActive ? here : context.mutedText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    item.title,
                                    style: TextStyle(
                                      fontSize: AppTypography.lead,
                                      fontWeight: FontWeight.w700,
                                      height: 1.3,
                                      color:
                                          isActive ? here : context.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.subtitle,
                                    style: TextStyle(
                                      fontSize: AppTypography.label + 1,
                                      height: 1.4,
                                      color: context.mutedText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            if (isActive)
                              Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: here.withValues(alpha: 0.18),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: here,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              )
                            else
                              DirIcon(
                                Icons.chevron_right_rounded,
                                size: 16,
                                color: context.mutedText.withValues(alpha: 0.5),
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
    );
  }
}
