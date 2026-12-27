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

  void _card(Canvas c) {
    _tile(c, const Rect.fromLTWH(194, 2, 105, 166), _muted, radius: 15);
    _tile(c, const Rect.fromLTWH(202, 12, 89, 143), _muted,
        fill: AppColors.darkNight);
    const center = Offset(247, 80);
    final icon = const [
      Icons.contactless_rounded,
      Icons.memory_rounded,
      Icons.vpn_key_rounded,
      Icons.verified_user_rounded
    ][stage.round()];
    _glyph(c, center, icon, _teal, 42);
    for (int i = 0; i < 4; i++) {
      final color = i <= stage.round() ? _teal : _muted;
      c.drawCircle(Offset(222.0 + 16 * i, 127), 4, _fill(color));
    }
    c.save();
    c.translate(97 + 44 * _at(1) - 76 * _at(3), 89);
    c.rotate(-.20 + .16 * _at(1));
    _tile(c, const Rect.fromLTWH(-72, -45, 144, 90), _gold,
        fill: AppColors.darkSurfaceElevated);
    _tile(c, const Rect.fromLTWH(-55, -14, 31, 23), _gold,
        fill: AppColors.gold, radius: 4);
    _glyph(c, const Offset(46, -6), Icons.contactless_rounded, _gold);
    c.drawLine(const Offset(-55, 26), const Offset(24, 26), _line(_muted, 4));
    c.restore();
  }

  void _signal(Canvas c) {
    final trace = Path()..moveTo(14, 88);
    for (double x = 14; x < 334; x += 80) {
      trace
        ..lineTo(x + 8, 88)
        ..quadraticBezierTo(x + 14, 76, x + 19, 88)
        ..lineTo(x + 25, 88)
        ..lineTo(x + 30, 99)
        ..lineTo(x + 36, 28)
        ..lineTo(x + 42, 125)
        ..lineTo(x + 48, 88)
        ..cubicTo(x + 58, 88, x + 60, 65, x + 71, 88)
        ..lineTo(x + 80, 88);
    }
    c.drawPath(trace, _line(_muted, 1.4));
    final end = 54 + 93 * stage;
    c.save();
    c.clipRect(Rect.fromLTRB(0, 0, end, 150));
    c.drawPath(trace, _line(_teal.withValues(alpha: .12), 9));
    c.drawPath(trace, _line(_teal, 2.8));
    c.restore();
    c.drawLine(Offset(end, 20), Offset(end, 136), _line(_gold));
    for (int i = 0; i < 16; i++) {
      final x = 24.0 + i * 20;
      _tile(c, Rect.fromLTWH(x, 147, 13, 7), x < end ? _teal : _muted,
          fill: x < end ? _teal.withValues(alpha: .45) : _ink, radius: 2);
    }
  }

  void _map(Canvas c) {
    const home = Offset(134, 92);
    final marker =
        Offset(172 + 23 * _at(1) + 62 * _at(2), 76 - 22 * _at(1) + 22 * _at(2));
    final road = _line(_muted.withValues(alpha: .36), 4);
    c.save();
    c.translate(173, 80);
    c.rotate(-.35);
    for (double y = -125; y < 180; y += 46) {
      c.drawLine(Offset(-300, y), Offset(300, y), road);
    }
    for (double x = -200; x < 230; x += 62) {
      c.drawLine(Offset(x, -200), Offset(x, 200), road);
    }
    c.restore();
    c.drawCircle(home, 75, _fill(_teal.withValues(alpha: .12)));
    c.drawCircle(home, 75, _line(_teal, 2));
    c.drawLine(home, marker, _line(_gold, 2.5));
    c.drawCircle(home, 20, _fill(_ink));
    _glyph(c, home, Icons.home_rounded, _teal);
    c.drawCircle(marker, 12, _fill(_gold.withValues(alpha: .28)));
    c.drawCircle(marker, 5, _fill(_gold));
    if (stage > 1) {
      final center = marker + const Offset(29, -28);
      final color = _gold.withValues(alpha: _at(2));
      c.drawCircle(center, 23, _fill(_ink));
      c.drawCircle(center, 23, _line(color));
      _glyph(
          c,
          center,
          stage > 2.5
              ? Icons.video_call_rounded
              : Icons.notifications_active_rounded,
          color);
    }
  }

  void _records(Canvas c) {
    final ready = _at(3);
    _tile(c, const Rect.fromLTWH(55, 13, 204, 150), _muted);
    _glyph(c, const Offset(80, 36), Icons.folder_open_rounded, _gold);
    c.drawLine(const Offset(104, 36), const Offset(190, 36),
        _line(AppColors.ivory, 5));
    for (int i = 0; i < 4; i++) {
      final y = 66.0 + i * 25;
      final color = Color.lerp(_muted, _teal, ready)!;
      c.drawCircle(Offset(79, y), 5, _fill(color));
      c.drawLine(Offset(96, y), Offset(148 + ready * (58 - i * 10), y),
          _line(color, 4));
    }
    final center = Offset(270 + 16 * _at(2), 113 - 52 * _at(2));
    c.drawCircle(center, 32, _fill(AppColors.darkNight));
    c.drawCircle(center, 32, _line(_teal, 2));
    _glyph(
        c,
        center,
        const [
          Icons.search_rounded,
          Icons.storage_rounded,
          Icons.cloud_download_rounded,
          Icons.check_rounded
        ][stage.round()],
        _teal,
        31);
  }

  void _photo(Canvas c) {
    final shrink = 15 * _at(1);
    final rect =
        Rect.fromLTRB(34 + shrink, 24 + shrink, 217 - shrink, 151 - shrink);
    _tile(c, rect, _teal);
    c.drawCircle(const Offset(157, 64), 14, _fill(_gold));
    final peaks = Path()
      ..moveTo(rect.left + 7, rect.bottom - 7)
      ..lineTo(99, 70)
      ..lineTo(128, 103)
      ..lineTo(143, 89)
      ..lineTo(rect.right - 7, rect.bottom - 7)
      ..close();
    c.drawPath(peaks, _fill(_teal.withValues(alpha: .48)));
    c.drawPath(peaks, _line(_teal, 2));
    _glyph(
        c,
        const Offset(278, 72),
        stage > 2.7 ? Icons.cloud_done_rounded : Icons.cloud_upload_rounded,
        stage > 2.7 ? _teal : _gold,
        56);
    for (int i = 0; i < 6; i++) {
      final x = 233.0 + i * 16;
      final uploaded = i < (3 * _at(2) + 3 * _at(3)).round();
      _tile(c, Rect.fromLTWH(x, 114, 10, 16), uploaded ? _teal : _muted,
          fill: uploaded ? _teal : _ink, radius: 2);
    }
  }

  void _order(Canvas c) {
    _tile(c, const Rect.fromLTWH(26, 39, 107, 103), _muted);
    _glyph(c, const Offset(79, 69), Icons.shopping_bag_rounded, _gold, 30);
    c.drawLine(const Offset(49, 101), const Offset(109, 101), _line(_muted, 4));
    c.drawLine(const Offset(49, 118), const Offset(90, 118), _line(_muted, 4));
    _tile(c, const Rect.fromLTWH(235, 39, 92, 103), _muted);
    _glyph(
        c,
        const Offset(281, 91),
        stage > 2.6
            ? Icons.check_circle_outline_rounded
            : Icons.account_balance_rounded,
        _teal,
        42);
    final lost = stage.round() == 1;
    for (double x = 140; x < 230; x += 14) {
      c.drawLine(
          Offset(x, 90), Offset(x + 6, 90), _line(lost ? _muted : _teal, 2));
    }
    final center = Offset(146 + 76 * _at(3), 90);
    c.drawCircle(center, 19, _fill(AppColors.darkNight));
    _glyph(c, center, Icons.key_rounded, _gold);
    if (lost) {
      _glyph(c, const Offset(186, 58), Icons.wifi_off_rounded,
          AppColors.signalLight, 26);
    }
    if (stage.round() == 2) {
      _glyph(c, const Offset(188, 56), Icons.sync_rounded, _teal, 28);
    }
  }

  @override
  bool shouldRepaint(_StudyIllustration old) =>
      old.stage != stage || old.example != example;
}
