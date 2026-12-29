import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/bidi.dart';

/// State stays local to each row. It never shares a storage key with the
/// surrounding scroll view, including when switching between page layouts.
class DetailDisclosure extends StatefulWidget {
  const DetailDisclosure({
    super.key,
    required this.label,
    required this.children,
    this.primary = false,
    this.subtitle,
    this.subtitleMaxLines,
    this.leading,
    this.trailingBadge,
    this.expanded,
    this.initiallyExpanded = false,
    this.onExpandedChanged,
    this.onPressChanged,
    this.scaleOnPress = true,
  });

  final String label;
  final List<Widget> children;
  final bool primary;

  /// Optional muted preview line shown below [label] while collapsed.
  final String? subtitle;
  final int? subtitleMaxLines;

  /// Optional leading icon or badge beside [label].
  final Widget? leading;

  /// Optional compact trailing count or status badge before the chevron.
  final String? trailingBadge;

  /// Optional controlled expansion state; when non-null, syncs the row open/closed.
  final bool? expanded;

  /// Initial uncontrolled open state (checked once at mount).
  final bool initiallyExpanded;

  /// True on wide desktop viewports (`>= 1440px`) at standard text scale where
  /// progressive disclosures can stay open without crowding the viewport.
  static bool autoExpandWide(BuildContext context) =>
      AppBreakpoints.isWideDesktop(context) &&
      MediaQuery.textScalerOf(context).scale(AppTypography.body) <= 20;

  /// Notifies the parent when the disclosure opens or closes.
  final ValueChanged<bool>? onExpandedChanged;

  /// Notifies the parent when pointer press state changes, so an enclosing
  /// card can own the press feedback without nesting controls.
  final ValueChanged<bool>? onPressChanged;

  /// Whether this widget applies its own subtle press scale. Set to false
  /// when an enclosing container scales on press via [onPressChanged].
  final bool scaleOnPress;

  @override
  State<DetailDisclosure> createState() => _DetailDisclosureState();
}

class _DetailDisclosureState extends State<DetailDisclosure>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  bool _focused = false;
  bool _hovered = false;
  bool _pressed = false;
  bool _keyboard = false;
  late final _reveal = AnimationController(
    vsync: this,
    duration: AppMotion.snap,
    reverseDuration: AppMotion.xs,
  )..addStatusListener((status) {
      if (status == AnimationStatus.dismissed && mounted) setState(() {});
    });
  late final _progress = CurvedAnimation(
    parent: _reveal,
    curve: AppMotion.easeOutSnappy,
    reverseCurve: AppMotion.easeOutSnappy,
  );
  late final _preview = ReverseAnimation(_progress);

  @override
  void initState() {
    super.initState();
    if (widget.expanded ?? widget.initiallyExpanded) {
      _open = true;
      _reveal.value = 1;
    }
  }

  @override
  void didUpdateWidget(DetailDisclosure oldWidget) {
    super.didUpdateWidget(oldWidget);
    final controlled = widget.expanded;
    if (controlled != null && controlled != _open) {
      _open = controlled;
      if (AppMedia.reduceMotion(context)) {
        _reveal.value = _open ? 1 : 0;
      } else if (_open) {
        _reveal.forward();
      } else {
        _reveal.reverse();
      }
    }
  }

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
    widget.onPressChanged?.call(value);
  }

  void _toggle() {
    _keyboard = HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
    setState(() => _open = !_open);
    widget.onExpandedChanged?.call(_open);
    if (_keyboard || AppMedia.reduceMotion(context)) {
      _reveal.value = _open ? 1 : 0;
    } else if (_open) {
      _reveal.forward();
    } else {
      _reveal.reverse();
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    _reveal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = widget.primary ? context.onSurface : context.accentText;
    final instant = _keyboard || AppMedia.reduceMotion(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          expanded: _open,
          child: AnimatedScale(
            scale: widget.scaleOnPress && !instant && _pressed ? 0.988 : 1.0,
            duration: instant
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.xs),
            curve: AppMotion.easeOutSnappy,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: _focused
                    ? Border.all(color: scheme.primary, width: 1.5)
                    : null,
              ),
              child: InkWell(
                onTapDown: (d) {
                  if (d.kind != PointerDeviceKind.unknown) {
                    _setPressed(true);
                  }
                },
                onTapUp: (_) => _setPressed(false),
                onTapCancel: () => _setPressed(false),
                onHover: (hovered) {
                  if (_hovered != hovered) setState(() => _hovered = hovered);
                },
                onTap: _toggle,
                onFocusChange: (focused) => setState(() => _focused = focused),
                borderRadius: BorderRadius.circular(AppRadius.sm),
                hoverColor: Colors.transparent,
                focusColor: context.accentText.withValues(alpha: 0.16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                    child: Row(
                      children: [
                        if (widget.leading != null) ...[
                          widget.leading!,
                          const SizedBox(width: AppSpacing.sm + 2),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                widget.label,
                                textDirection:
                                    textDirectionFor(context, widget.label),
                                textAlign:
                                    rtlAlignedStart(context, widget.label),
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: widget.primary
                                      ? AppTypography.lead
                                      : AppTypography.body,
                                  color: color,
                                ),
                              ),
                              if (widget.subtitle != null)
                                ExcludeSemantics(
                                  child: SizeTransition(
                                    sizeFactor: _preview,
                                    alignment: AlignmentDirectional.topStart,
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: Text(
                                          widget.subtitle!,
                                          textDirection: textDirectionFor(
                                            context,
                                            widget.subtitle!,
                                          ),
                                          textAlign: rtlAlignedStart(
                                            context,
                                            widget.subtitle!,
                                          ),
                                          maxLines: widget.subtitleMaxLines,
                                          overflow:
                                              widget.subtitleMaxLines != null
                                                  ? TextOverflow.ellipsis
                                                  : null,
                                          style: TextStyle(
                                            fontSize: AppTypography.caption,
                                            color: context.mutedText,
                                            height: 1.4,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (widget.trailingBadge != null) ...[
                          const SizedBox(width: AppSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: context.tonalSurface,
                              borderRadius: BorderRadius.circular(
                                AppRadius.control - 2,
                              ),
                              border: Border.all(
                                color: _open
                                    ? context.accentText.withValues(
                                        alpha: context.isDarkMode ? 0.34 : 0.26,
                                      )
                                    : context.glassBorder,
                              ),
                            ),
                            child: Text(
                              widget.trailingBadge!,
                              style: TextStyle(
                                fontFamily: AppTypography.monoFont,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w600,
                                color: _open
                                    ? context.accentText
                                    : context.mutedText,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(width: AppSpacing.sm),
                        AnimatedContainer(
                          duration: instant ? Duration.zero : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _open
                                ? context.accentText.withValues(
                                    alpha: context.isDarkMode ? 0.14 : 0.10,
                                  )
                                : (_hovered
                                    ? context.tonalSurfaceHover
                                    : Colors.transparent),
                            border: Border.all(
                              color: _open || _hovered
                                  ? context.accentText.withValues(
                                      alpha: context.isDarkMode ? 0.38 : 0.28,
                                    )
                                  : context.divider,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: AnimatedRotation(
                            turns: _open ? .5 : 0,
                            duration: instant
                                ? Duration.zero
                                : (_open ? AppMotion.snap : AppMotion.xs),
                            curve: AppMotion.easeOutSnappy,
                            child: Icon(
                              Icons.expand_more_rounded,
                              size: 20,
                              color: _open || _hovered
                                  ? context.accentText
                                  : color,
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
        // Only the height changes in layout. Keep a single body mounted
        // when reversing and remove its actions as soon as closing begins.
        if (_open || !_reveal.isDismissed)
          ExcludeSemantics(
            excluding: !_open,
            child: ExcludeFocus(
              excluding: !_open,
              child: IgnorePointer(
                ignoring: !_open,
                child: SizeTransition(
                  alignment: Alignment.topCenter,
                  sizeFactor: _progress,
                  child: FadeTransition(
                    opacity: _progress,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.children,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
