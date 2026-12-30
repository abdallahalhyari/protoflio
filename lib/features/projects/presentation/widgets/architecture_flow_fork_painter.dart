part of 'architecture_flow_diagram.dart';

class _ForkArrows extends StatelessWidget {
  const _ForkArrows({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final paint = SizedBox(
      width: 24,
      height: 82,
      child: CustomPaint(painter: _ForkPainter(color)),
    );
    return rtl
        ? Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()..scaleByDouble(-1.0, 1.0, 1.0, 1.0),
            child: paint,
          )
        : paint;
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
