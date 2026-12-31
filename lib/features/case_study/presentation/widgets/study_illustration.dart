part of 'interactive_pipeline_trace.dart';

/// Illustrative sample data only. Paint changes are confined to the diagram.
class _StudyIllustration extends CustomPainter {
  const _StudyIllustration(this.example, this.stage);
  final StudyExample example;
  final double stage;

  static const _teal = AppColors.tealLight;
  static const _gold = AppColors.goldSoft;
  static const _ink = AppColors.darkCardHover;
  static const _muted = AppColors.ink500;

  double _at(int i) => (stage - i + 1).clamp(0, 1).toDouble();
  Paint _fill(Color color) => Paint()..color = color;
  Paint _line(Color color, [double width = 1.5]) => _fill(color)
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = width;

  void _tile(Canvas c, Rect rect, Color border,
      {Color fill = _ink, double radius = 8}) {
    final shape = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    c.drawRRect(shape, _fill(fill));
    c.drawRRect(shape, _line(border));
  }

  void _glyph(Canvas c, Offset center, IconData icon, Color color,
      [double size = 24]) {
    final text = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
            fontFamily: icon.fontFamily,
            fontSize: size,
            color: color,
            height: 1),
      ),
    )..layout();
    text.paint(c, center - Offset(text.width / 2, text.height / 2));
    text.dispose();
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final bounds = Offset.zero & size;
    canvas.drawRect(
        bounds,
        Paint()
          ..shader = RadialGradient(
            colors: [
              Color.lerp(AppColors.darkNight, AppColors.teal, 0.18)!,
              AppColors.darkNight,
            ],
            radius: .73,
          ).createShader(bounds));
    final grid = _line(_teal.withValues(alpha: .075), .8);
    for (double x = 0; x < size.width; x += 20) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 20) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final scale = (size.width / 360).clamp(0.0, size.height / 208).toDouble();
    canvas.save();
    canvas.translate(
        size.width / 2 - 180 * scale, size.height / 2 - 78 * scale);
    canvas.scale(scale);
    switch (example) {
      case StudyExample.nfc:
        _card(canvas);
      case StudyExample.ring:
        _signal(canvas);
      case StudyExample.safety:
        _map(canvas);
      case StudyExample.record:
        _records(canvas);
      case StudyExample.photo:
        _photo(canvas);
      case StudyExample.order:
        _order(canvas);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_StudyIllustration old) =>
      old.stage != stage || old.example != example;
}
