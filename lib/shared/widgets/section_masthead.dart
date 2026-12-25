import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/shared/widgets/viewport_ticker_gate.dart';

/// A section title with an optional navigation hint.
class SectionMasthead extends StatefulWidget {
  const SectionMasthead({
    super.key,
    required this.title,
    this.subtitle,
    required this.isDesktop,
  });

  final String title;
  final String? subtitle;
  final bool isDesktop;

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
    _active = PageActivity.isActiveOf(context);
    // The desktop pager prebuilds pages outside the viewport. Their
    // activity changes without scrolling the inner section.
    if (widget.isDesktop) _inView = true;
    if (AppMedia.reduceMotion(context)) {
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
    final scheme = Theme.of(context).colorScheme;
    final titleSize = widget.isDesktop
        ? (MediaQuery.sizeOf(context).height >= 850 ? 52.0 : 44.0)
        : 32.0;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _line(
            0,
            Semantics(
              header: true,
              child: Text(
                widget.title,
                style: TextStyle(
                  color: scheme.onSurface,
                  fontSize: titleSize,
                  fontWeight: FontWeight.w600,
                  letterSpacing: Directionality.of(context) == TextDirection.rtl
                      ? 0
                      : -0.045 * titleSize,
                  height: 1.1,
                ),
              ),
            )),
        if (widget.subtitle case final subtitle?) ...[
          const SizedBox(height: AppSpacing.sm),
          _line(
              0.13,
              ConstrainedBox(
                // ~65 characters at lead size.
                constraints: const BoxConstraints(maxWidth: 560),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      color: context.mutedText,
                      fontSize: widget.isDesktop
                          ? AppTypography.lead
                          : AppTypography.body,
                      height: 1.5,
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
