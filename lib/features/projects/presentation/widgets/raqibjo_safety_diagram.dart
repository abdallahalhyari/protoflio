import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Architecture flow for the RaqibJo Android graduation project: foreground GPS
/// collection into Firebase Realtime Database, safety-radius distance evaluation
/// on Google Maps, one-tap SOS FCM fan-out, and family chat / PeerJS WebRTC calls.
class RaqibJoSafetyDiagram extends StatelessWidget {
  final bool isDesktop;
  final bool isDark;
  final bool showTitle;

  const RaqibJoSafetyDiagram({
    super.key,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
  });

  static const double _rowMinWidth = 640;

  static const _gps = (
    'FusedLocation\n(Foreground Service)',
    Icons.my_location_rounded,
  );
  static const _rtdb = (
    'Firebase RTDB\n(Live Coordinates)',
    Icons.sync_rounded,
  );
  static const _map = (
    'Maps Perimeter\n(Safety Radius)',
    Icons.radar_rounded,
  );
  static const _sos = (
    'FCM Broadcast\n(SOS & Boundary)',
    Icons.notifications_active_rounded,
  );
  static const _webrtc = (
    'PeerJS WebRTC\n(Chat & Video Call)',
    Icons.video_call_rounded,
  );

  @override
  Widget build(BuildContext context) {
    final line = isDark ? AppColors.tealLight : AppColors.tealDeep;

    return Semantics(
      container: true,
      label: 'RaqibJo architecture: foreground FusedLocation service to '
          'Firebase Realtime Database, to Google Maps safety perimeter, '
          'branching into FCM SOS boundary alerts and PeerJS WebRTC family calls',
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SpecularSpotlight(
          borderRadius: AppRadius.card,
          tint: line,
          child: Container(
            padding:
                EdgeInsets.all(isDesktop ? AppSpacing.md + 2 : AppSpacing.smd),
            decoration: BoxDecoration(
              color: context.cardGlass,
              gradient: isDark
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.darkCardHover, AppColors.darkCard],
                      stops: [0.0, 0.5],
                    )
                  : null,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: context.glassBorder),
              boxShadow: isDark
                  ? AppElevation.floating(true)
                  : AppElevation.subtle(false),
            ),
            child: ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showTitle) ...[
                    Row(
                      children: [
                        Container(
                          width: 3,
                          height: 13,
                          decoration: BoxDecoration(
                            color: context.accentText,
                            borderRadius: BorderRadius.circular(AppRadius.xxs),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'RaqibJo real-time safety & telemetry flow',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              color: context.accentText,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  LayoutBuilder(
                    builder: (context, c) => c.maxWidth >= _rowMinWidth
                        ? _row(context, line)
                        : _column(context, line),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Icon(Icons.arrow_forward_rounded, size: 16, color: line),
        );
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(child: _node(context, _gps, line)),
          arrow(),
          Expanded(child: _node(context, _rtdb, line)),
          arrow(),
          Expanded(child: _node(context, _map, line)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _ForkArrows(color: line),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _node(context, _sos, line),
                const SizedBox(height: 6),
                _node(context, _webrtc, line),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _column(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Icon(Icons.arrow_downward_rounded, size: 16, color: line),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _node(context, _gps, line, inline: true),
        arrow(),
        _node(context, _rtdb, line, inline: true),
        arrow(),
        _node(context, _map, line, inline: true),
        arrow(),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _node(context, _sos, line, inline: true)),
              const SizedBox(width: 6),
              Expanded(child: _node(context, _webrtc, line, inline: true)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _node(
    BuildContext context,
    (String, IconData) node,
    Color line, {
    bool inline = false,
  }) {
    final (label, icon) = node;
    final text = Text(
      label,
      textAlign: inline ? TextAlign.start : TextAlign.center,
      style: TextStyle(
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w600,
        color: context.onSurface.withValues(alpha: 0.85),
        height: 1.3,
      ),
    );
    final iconWell = Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: line.withValues(alpha: isDark ? 0.14 : 0.10),
        shape: BoxShape.circle,
        border: Border.all(
          color: line.withValues(alpha: isDark ? 0.28 : 0.22),
        ),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 15, color: line),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.035)
            : AppColors.paper.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(AppRadius.smd),
        border: Border.all(color: context.glassBorder),
      ),
      child: inline
          ? Row(
              children: [
                iconWell,
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: text),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                iconWell,
                const SizedBox(height: 6),
                text,
              ],
            ),
    );
  }
}

class _ForkArrows extends StatelessWidget {
  const _ForkArrows({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 82,
      child: CustomPaint(painter: _ForkPainter(color)),
    );
  }
}

class _ForkPainter extends CustomPainter {
  _ForkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final midY = size.height / 2;
    final stemX = size.width * 0.42;
    final topY = size.height * 0.24;
    final botY = size.height * 0.76;
    final endX = size.width - 2;

    final path = Path()
      ..moveTo(0, midY)
      ..lineTo(stemX, midY)
      ..moveTo(stemX, topY)
      ..lineTo(stemX, botY)
      ..moveTo(stemX, topY)
      ..lineTo(endX, topY)
      ..moveTo(stemX, botY)
      ..lineTo(endX, botY);
    canvas.drawPath(path, p);

    for (final y in [topY, botY]) {
      final tip = Path()
        ..moveTo(endX - 4, y - 3.5)
        ..lineTo(endX, y)
        ..lineTo(endX - 4, y + 3.5);
      canvas.drawPath(tip, p);
    }
  }

  @override
  bool shouldRepaint(_ForkPainter old) => old.color != color;
}
