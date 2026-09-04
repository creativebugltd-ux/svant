import 'package:flutter/material.dart';

/// A tonal paisley (buta) field for backgrounds. Always faint — it sits behind
/// content and must never compete with the mark. Fill a [Positioned.fill] or
/// [SizedBox.expand] with it.
class SvantPattern extends StatelessWidget {
  const SvantPattern({
    super.key,
    this.color,
    this.opacity = 0.05,
    this.tile = 60,
  });

  final Color? color;
  final double opacity;
  final double tile;

  @override
  Widget build(BuildContext context) {
    final base = color ?? Theme.of(context).colorScheme.onSurface;
    return CustomPaint(
      painter: _PaisleyPainter(base.withValues(alpha: opacity), tile),
      size: Size.infinite,
      isComplex: true,
      willChange: false,
    );
  }
}

class _PaisleyPainter extends CustomPainter {
  _PaisleyPainter(this.color, this.tile);

  final Color color;
  final double tile;

  // A buta: an outer teardrop curling into an inner hook. Authored ~44 units.
  static Path _motif() => Path()
    ..moveTo(22, 3)
    ..cubicTo(33, 5, 39, 18, 33, 29)
    ..cubicTo(29, 37, 16, 40, 10, 33)
    ..cubicTo(5, 28, 7, 19, 14, 17)
    ..cubicTo(20, 15, 25, 20, 22, 26)
    ..cubicTo(20, 29, 15, 29, 14, 25);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final dot = Paint()
      ..color = color
      ..isAntiAlias = true;

    final motif = _motif();
    final b = motif.getBounds();
    final s = tile / 52;

    var row = 0;
    for (double y = -tile; y < size.height + tile; y += tile) {
      final xShift = row.isOdd ? tile / 2 : 0.0;
      for (double x = -tile + xShift; x < size.width + tile; x += tile) {
        canvas.save();
        canvas.translate(x + tile / 2, y + tile / 2);
        canvas.rotate(row.isEven ? -0.32 : 2.82);
        canvas.scale(s);
        canvas.translate(-b.center.dx, -b.center.dy);
        canvas.drawPath(motif, stroke);
        canvas.drawCircle(const Offset(21, 26), 1.7, dot);
        canvas.restore();
      }
      row++;
    }
  }

  @override
  bool shouldRepaint(_PaisleyPainter old) =>
      old.color != color || old.tile != tile;
}
