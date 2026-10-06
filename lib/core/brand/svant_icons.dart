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
  share, // three linked nodes — refer the app onward
  // brand values
  rooted,
  authentic,
  crafted,
  calm,
  forAll,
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

      case SvantIconData.share:
        const a = Offset(18, 6);
        const b = Offset(7, 12.5);
        const c = Offset(18, 19);
        canvas.drawLine(a, b, line);
        canvas.drawLine(b, c, line);
        canvas.drawCircle(a, 2.3, fill);
        canvas.drawCircle(b, 2.3, fill);
        canvas.drawCircle(c, 2.3, fill);

      case SvantIconData.rooted:
        // a bud on a stem, with roots
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..cubicTo(12, 3, 14.4, 6, 14.4, 8.2)
            ..arcToPoint(const Offset(9.6, 8.2),
                radius: const Radius.circular(2.4), largeArc: true)
            ..cubicTo(9.6, 6, 12, 3, 12, 3)
            ..close(),
          line,
        );
        canvas.drawLine(const Offset(12, 8.2), const Offset(12, 15), line);
        canvas.drawPath(
          Path()
            ..moveTo(12, 15)
            ..cubicTo(12, 18, 8.5, 18.5, 7, 21)
            ..moveTo(12, 15)
            ..cubicTo(12, 18, 15.5, 18.5, 17, 21)
            ..moveTo(12, 15)
            ..lineTo(12, 21),
          line,
        );

      case SvantIconData.authentic:
        // an open palm — abhaya
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(8, 10, 8.5, 10),
            const Radius.circular(3),
          ),
          line,
        );
        canvas.drawLine(const Offset(9.7, 10), const Offset(9.7, 7), line);
        canvas.drawLine(const Offset(12.2, 10), const Offset(12.2, 6.4), line);
        canvas.drawLine(const Offset(14.7, 10), const Offset(14.7, 7.2), line);
        canvas.drawLine(const Offset(8, 13), const Offset(5.6, 15.2), line);

      case SvantIconData.crafted:
        // a flame with two leaves at its base
        canvas.drawPath(
          Path()
            ..moveTo(12, 3.5)
            ..cubicTo(12, 3.5, 15, 7.2, 15, 9.6)
            ..arcToPoint(const Offset(9, 9.6),
                radius: const Radius.circular(3), largeArc: true)
            ..cubicTo(9, 7.2, 12, 3.5, 12, 3.5)
            ..close(),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(12, 14)
            ..cubicTo(9.5, 13, 7.5, 14.6, 6.4, 18)
            ..moveTo(12, 14)
            ..cubicTo(14.5, 13, 16.5, 14.6, 17.6, 18),
          line,
        );
        canvas.drawLine(const Offset(12, 12), const Offset(12, 19), line);

      case SvantIconData.calm:
        for (final j in const [8.5, 12.0, 15.5]) {
          canvas.drawPath(
            Path()
              ..moveTo(4, j)
              ..cubicTo(6.7, j - 2.4, 9.3, j + 2.4, 12, j)
              ..cubicTo(14.7, j - 2.4, 17.3, j + 2.4, 20, j),
            line,
          );
        }

      case SvantIconData.forAll:
        canvas.drawCircle(const Offset(12, 12), 9, line);
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(12, 12), width: 18, height: 9),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..cubicTo(6.5, 7, 6.5, 17, 12, 21)
            ..cubicTo(17.5, 17, 17.5, 7, 12, 3)
            ..close(),
          line,
        );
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
