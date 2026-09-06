import 'package:flutter/material.dart';

/// A tonal field built from the Svānt mark itself — the drop with its bindu —
/// tiled in a soft diagonal lattice. Always faint: it sits behind content and
/// must never compete with the mark. Fill a [Positioned.fill] or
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
      painter: _DropFieldPainter(base.withValues(alpha: opacity), tile),
      size: Size.infinite,
      isComplex: true,
      willChange: false,
    );
  }
}

class _DropFieldPainter extends CustomPainter {
  _DropFieldPainter(this.color, this.tile);

  final Color color;
  final double tile;

  /// The Svānt drop outline in 0–100 space (matches SvantMark), without the
  /// bindu cut — here the bindu is drawn as a separate filled dot.
  static Path _drop() => Path()
    ..moveTo(50, 5)
    ..cubicTo(50, 5, 79, 39, 79, 58)
    ..arcToPoint(
      const Offset(21, 58),
      radius: const Radius.circular(29),
      largeArc: true,
    )
    ..cubicTo(21, 39, 50, 5, 50, 5)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final dot = Paint()
      ..color = color
      ..isAntiAlias = true;

    final drop = _drop();
    final b = drop.getBounds();
    // Each motif ~64% of the tile so drops breathe with space around them.
    final s = (tile * 0.64) / b.height;

    var row = 0;
    for (double y = -tile; y < size.height + tile; y += tile) {
      final xShift = row.isOdd ? tile / 2 : 0.0;
      for (double x = -tile + xShift; x < size.width + tile; x += tile) {
        canvas.save();
        canvas.translate(x + tile / 2, y + tile / 2);
        // Gentle alternation so the field reads as woven, not stamped.
        canvas.rotate(row.isEven ? -0.14 : 0.16);
        canvas.scale(s);
        canvas.translate(-b.center.dx, -b.center.dy);
        canvas.drawPath(drop, stroke);
        canvas.drawCircle(const Offset(50, 61), 7.5, dot);
        canvas.restore();
      }
      row++;
    }
  }

  @override
  bool shouldRepaint(_DropFieldPainter old) =>
      old.color != color || old.tile != tile;
}
