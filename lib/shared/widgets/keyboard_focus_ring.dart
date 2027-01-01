import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:profile/core/theme/tokens.dart';

/// Draws one clear outline around whatever currently holds keyboard focus.
///
/// Flutter's default focus feedback is a faint overlay tint that most of
/// this site's custom controls (nav links, pills, cards, chips) either
/// don't show or show at near-invisible strength, so tabbing through the
/// page gave no visible position (WCAG 2.4.7). Rather than patching every
/// widget, this sits above the whole app and follows the primary focus.
///
/// It only draws while the focus highlight mode is traditional (the user
/// is on a keyboard), never for mouse or touch focus, and skips page-level
/// focus scopes whose bounds cover most of the screen.
class KeyboardFocusRing extends StatefulWidget {
  const KeyboardFocusRing({super.key, required this.child});

  final Widget child;

  @override
  State<KeyboardFocusRing> createState() => _KeyboardFocusRingState();
}

class _KeyboardFocusRingState extends State<KeyboardFocusRing>
    with SingleTickerProviderStateMixin {
  final GlobalKey _hostKey = GlobalKey();
  final ValueNotifier<({Rect rect, Rect? clip})?> _target =
      ValueNotifier<({Rect rect, Rect? clip})?>(null);
  late final Ticker _ticker = createTicker((_) => _measure());
  bool _postFrameScheduled = false;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_sync);
    FocusManager.instance.addHighlightModeListener(_onModeChanged);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_sync);
    FocusManager.instance.removeHighlightModeListener(_onModeChanged);
    _ticker.dispose();
    _target.dispose();
    super.dispose();
  }

  void _onModeChanged(FocusHighlightMode _) => _sync();

  bool get _keyboardMode =>
      FocusManager.instance.highlightMode == FocusHighlightMode.traditional;

  void _schedulePostFrameMeasure() {
    if (_postFrameScheduled || !mounted) return;
    _postFrameScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _postFrameScheduled = false;
      _measure();
    });
  }

  /// Sync ring visibility with focus changes and only tick every frame while a
  /// non-page control actually holds keyboard focus, so page-level focus
  /// scopes (`DesktopKeyboardNav`) stay completely idle at startup and rest.
  void _sync() {
    if (!_keyboardMode || FocusManager.instance.primaryFocus?.context == null) {
      if (_ticker.isActive) _ticker.stop();
      _target.value = null;
      return;
    }
    _measure(scheduleIfUnlaidOut: true);
  }

  Rect? _enclosingScrollClip(BuildContext focusedContext, RenderBox host) {
    Rect? clip;
    var current = Scrollable.maybeOf(focusedContext);
    while (current != null) {
      final box = current.context.findRenderObject();
      if (box is RenderBox && box.attached && box.hasSize) {
        final bounds =
            box.localToGlobal(Offset.zero, ancestor: host) & box.size;
        clip = clip == null ? bounds : clip.intersect(bounds);
      }
      current =
          current.context.mounted ? Scrollable.maybeOf(current.context) : null;
    }
    return clip;
  }

  void _measure({bool scheduleIfUnlaidOut = false}) {
    if (!mounted) return;
    final host = _hostKey.currentContext?.findRenderObject();
    final focusedContext = FocusManager.instance.primaryFocus?.context;
    final focused = focusedContext?.findRenderObject();
    ({Rect rect, Rect? clip})? next;
    var trackFocusedControl = false;

    if (_keyboardMode &&
        host is RenderBox &&
        host.hasSize &&
        focusedContext != null &&
        focused is RenderBox &&
        focused.attached &&
        focused.hasSize) {
      final topLeft = focused.localToGlobal(Offset.zero, ancestor: host);
      final r = topLeft & focused.size;
      final screen = Offset.zero & host.size;
      // Page-level focus scopes (keyboard navigation, the Hats deck)
      // cover most of the viewport; outlining them just frames the page.
      final coversPage =
          r.width * r.height > screen.width * screen.height * 0.5;
      if (!coversPage && !r.isEmpty) {
        trackFocusedControl = true;
        final scrollClip = _enclosingScrollClip(focusedContext, host);
        final clip = scrollClip == null ? screen : screen.intersect(scrollClip);
        final visible = r.intersect(clip);
        if (!visible.isEmpty && visible.width >= 4 && visible.height >= 4) {
          next = (rect: r, clip: clip);
        }
      }
    } else if (scheduleIfUnlaidOut && _keyboardMode && focusedContext != null) {
      _schedulePostFrameMeasure();
    }

    if (trackFocusedControl && !_ticker.isActive) {
      _ticker.start();
    } else if (!trackFocusedControl && _ticker.isActive) {
      _ticker.stop();
    }
    if (next != _target.value) _target.value = next;
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Stack(
      key: _hostKey,
      textDirection: TextDirection.ltr,
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: ValueListenableBuilder<({Rect rect, Rect? clip})?>(
              valueListenable: _target,
              builder: (context, target, _) => RepaintBoundary(
                child: CustomPaint(
                  painter: FocusRingPainter(
                    rect: target?.rect,
                    clip: target?.clip,
                    color: accent,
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

/// Paints the ring: a dark halo under a bright accent stroke with a soft glow,
/// so it reads on both the dark canvas and light cards.
class FocusRingPainter extends CustomPainter {
  const FocusRingPainter({
    required this.rect,
    this.clip,
    required this.color,
  });

  final Rect? rect;
  final Rect? clip;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final r = rect;
    if (r == null) return;
    if (clip != null) {
      canvas.save();
      canvas.clipRect(clip!);
    }
    final ring =
        RRect.fromRectAndRadius(r.inflate(4), const Radius.circular(10));
    canvas.drawRRect(
      ring,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = Colors.black.withValues(alpha: 0.55),
    );
    canvas.drawRRect(
      ring.inflate(2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..color = color.withValues(alpha: AppAlpha.fill)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawRRect(
      ring,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = Color.lerp(color, Colors.white, 0.35)!,
    );
    if (clip != null) {
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(FocusRingPainter old) =>
      old.rect != rect || old.clip != clip || old.color != color;
}
