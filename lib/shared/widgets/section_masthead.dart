import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart'
    show ContinuousDesktopScope;
import 'package:profile/shared/widgets/viewport_ticker_gate.dart';

/// A section title with an optional editorial chapter index and subtitle.
class SectionMasthead extends StatefulWidget {
  const SectionMasthead({
    super.key,
    required this.title,
    this.subtitle,
    this.chapter,
    required this.isDesktop,
    this.headingLevel = 2,
  });

  final String title;
  final String? subtitle;
  final String? chapter;
  final bool isDesktop;
  final int headingLevel;

  @override
  State<SectionMasthead> createState() => _SectionMastheadState();
}

class _SectionMastheadState extends State<SectionMasthead>
    with SingleTickerProviderStateMixin {
  late final _entrance = AnimationController(
    vsync: this,
    duration: AppMotion.scrollReveal,
  );
  bool _inView = false;
  bool _active = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _active =
        PageActivity.isActiveOf(context) || ContinuousDesktopScope.of(context);
    // The desktop pager prebuilds pages outside the viewport. Their
    // activity changes without scrolling the inner section.
    if (widget.isDesktop || ContinuousDesktopScope.of(context)) _inView = true;
    if (AppMedia.reduceMotion(context) || ContinuousDesktopScope.of(context)) {
      _entrance.value = 1;
    } else if (_inView && _active && _entrance.isDismissed) {
      _entrance.forward();
    }
  }

  void _enter() {
    _inView = true;
    if (_active && _entrance.isDismissed) _entrance.forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  Widget _line(double start, Widget child) {
    final curved = _entrance.drive(CurveTween(
      curve: Interval(
        start,
        (start + 0.78).clamp(0.0, 1.0),
        curve: AppMotion.easeOutSnappy,
      ),
    ));
    return FadeTransition(
      opacity: Tween<double>(begin: 0.72, end: 1.0).animate(curved),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.14),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final titleSize = widget.isDesktop
        ? (MediaQuery.sizeOf(context).height >= 850 ? 68.0 : 56.0)
        : 42.0;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.chapter case final chapter?) ...[
          _line(
            0,
            ExcludeSemantics(
              child: Row(
                children: [
                  Text(
                    chapter,
                    style: TextStyle(
                      fontFamily: AppTypography.monoFont,
                      fontSize: AppTypography.label,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                      color: context.accentText,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 52,
                    height: 1,
                    decoration: BoxDecoration(
                      color: context.accentText,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
        ],
        _line(
            0.04,
            Semantics(
              header: true,
              headingLevel: widget.headingLevel,
              child: Text(
                widget.title,
                style: TextStyle(
                  color: context.onSurface,
                  fontFamily: AppTypography.headingFamily(rtl: rtl),
                  fontSize: rtl ? titleSize * .85 : titleSize,
                  fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
                  letterSpacing: rtl ? 0 : 0.2,
                  height: rtl ? 1.24 : 1.08,
                ),
              ),
            )),
        if (widget.subtitle case final subtitle?) ...[
          const SizedBox(height: AppSpacing.sm),
          _line(
              0.14,
              ConstrainedBox(
                // ~68 characters at lead size.
                constraints: const BoxConstraints(maxWidth: 620),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      color: context.mutedText,
                      fontSize: widget.isDesktop
                          ? AppTypography.lead
                          : AppTypography.listTitle,
                      height: 1.55,
                    ),
                  ),
                ),
              )),
        ],
      ],
    );
    if (widget.isDesktop || AppMedia.reduceMotion(context)) return content;
    return ViewportTickerGate(
      margin: -12,
      sampleThreshold: 12,
      onFirstVisible: _enter,
      child: content,
    );
  }
}
