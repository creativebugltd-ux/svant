import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The Svānt icon set — simple single-weight line icons with rounded joins,
/// authored on a 24-unit grid. Spiritual, not decorative.
enum SvantIconData {
  book, // library / stotras
  heart, // favourite (outline) — a heart with a bindu at its centre
  heartFilled, // favourite (selected)
  search,
  mail,
  info,
  calendar, // festival calendar
  diya, // aartis — an oil lamp with a flame
  mala, // mantras / japa — a ring of beads
  textSmall,
  textLarge,
}

class SvantIcon extends StatelessWidget {
  const SvantIcon(this.icon, {super.key, this.size = 22, this.color});

  final SvantIconData icon;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _IconPainter(icon, c)),
    );
  }
}

class _IconPainter extends CustomPainter {
  _IconPainter(this.icon, this.color);

  final SvantIconData icon;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 24;
    canvas.save();
    canvas.scale(u);

    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final fill = Paint()
      ..color = color
      ..isAntiAlias = true;

    switch (icon) {
      case SvantIconData.book:
        canvas.drawPath(
          Path()
            ..moveTo(12, 6)
            ..cubicTo(9.6, 4.3, 6.6, 4.2, 4, 5)
            ..lineTo(4, 18)
            ..cubicTo(6.6, 17.2, 9.6, 17.3, 12, 19)
            ..cubicTo(14.4, 17.3, 17.4, 17.2, 20, 18)
            ..lineTo(20, 5)
            ..cubicTo(17.4, 4.2, 14.4, 4.3, 12, 6)
            ..close(),
          line,
        );
        canvas.drawLine(const Offset(12, 6), const Offset(12, 19), line);

      case SvantIconData.heart:
        canvas.drawPath(_heart(), line);
        canvas.drawCircle(const Offset(12, 12.4), 1.5, fill);

      case SvantIconData.heartFilled:
        final p = _heart()..fillType = PathFillType.evenOdd;
        p.addOval(Rect.fromCircle(center: const Offset(12, 12.4), radius: 1.7));
        canvas.drawPath(p, fill);

      case SvantIconData.search:
        canvas.drawCircle(const Offset(10.5, 10.5), 6.5, line);
        canvas.drawLine(const Offset(15.4, 15.4), const Offset(20, 20), line);

      case SvantIconData.mail:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(3, 5.5, 18, 13),
            const Radius.circular(2.4),
          ),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(4.2, 7.2)
            ..lineTo(12, 12.6)
            ..lineTo(19.8, 7.2),
          line,
        );

      case SvantIconData.info:
        canvas.drawCircle(const Offset(12, 12), 9.2, line);
        canvas.drawLine(const Offset(12, 11), const Offset(12, 16.4), line);
        canvas.drawCircle(const Offset(12, 7.7), 1.15, fill);

      case SvantIconData.calendar:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(4, 5.5, 16, 15),
            const Radius.circular(2.4),
          ),
          line,
        );
        canvas.drawLine(const Offset(4, 10), const Offset(20, 10), line);
        canvas.drawLine(const Offset(8.5, 3.6), const Offset(8.5, 7), line);
        canvas.drawLine(const Offset(15.5, 3.6), const Offset(15.5, 7), line);
        canvas.drawCircle(const Offset(12, 15), 1.6, fill);

      case SvantIconData.diya:
        // shallow bowl
        canvas.drawPath(
          Path()
            ..moveTo(4, 15)
            ..cubicTo(4, 19, 20, 19, 20, 15)
            ..cubicTo(20, 13.3, 16, 12.6, 12, 12.6)
            ..cubicTo(8, 12.6, 4, 13.3, 4, 15)
            ..close(),
          line,
        );
        // flame — a small drop
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..cubicTo(12, 3, 15, 7, 15, 9.4)
            ..arcToPoint(const Offset(9, 9.4),
                radius: const Radius.circular(3), largeArc: true)
            ..cubicTo(9, 7, 12, 3, 12, 3)
            ..close(),
          line,
        );

      case SvantIconData.mala:
        const n = 11;
        const centre = Offset(12, 12.5);
        const r = 7.0;
        for (var i = 0; i < n; i++) {
          final a = math.pi / 2 + i * 2 * math.pi / n; // i=0 at the bottom
          final o = centre + Offset(math.cos(a) * r, math.sin(a) * r);
          canvas.drawCircle(o, i == 0 ? 2.0 : 1.4, line);
        }

      case SvantIconData.textSmall:
        _letterA(canvas, 12, 17.5, 9, line);

      case SvantIconData.textLarge:
        _letterA(canvas, 12, 19.5, 15, line);
    }

    canvas.restore();
  }

  Path _heart() => Path()
    ..moveTo(12, 19.6)
    ..cubicTo(5, 14.6, 3.4, 10, 6, 7.5)
    ..cubicTo(8.1, 5.5, 10.8, 6.6, 12, 8.9)
    ..cubicTo(13.2, 6.6, 15.9, 5.5, 18, 7.5)
    ..cubicTo(20.6, 10, 19, 14.6, 12, 19.6)
    ..close();

  void _letterA(Canvas canvas, double cx, double bottom, double h, Paint p) {
    final w = h * 0.64;
    canvas.drawLine(Offset(cx, bottom - h), Offset(cx - w / 2, bottom), p);
    canvas.drawLine(Offset(cx, bottom - h), Offset(cx + w / 2, bottom), p);
    canvas.drawLine(
      Offset(cx - w * 0.27, bottom - h * 0.4),
      Offset(cx + w * 0.27, bottom - h * 0.4),
      p,
    );
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.icon != icon || old.color != color;
}
