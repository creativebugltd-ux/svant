import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Svānt identity system — the mark, the wordmark, the lockups.
///
/// Follows the brand sheet: a gold teardrop with a knocked-out bindu, the
/// lowercase Marcellus wordmark with the accented "ā" set in gold. The core
/// mark is one flat shape — never a gradient, shadow, or 3D effect.
class SvantColors {
  const SvantColors._();

  static const gheeGold = Color(0xFFB0742A);
  static const goldDeep = Color(0xFF7C4A16);
  static const goldHi = Color(0xFFF1C883);
  static const kumkum = Color(0xFF8C2B22);

  static const predawnGround = Color(0xFF141009);
  static const predawnRaise = Color(0xFF1E1810);
  static const predawnInk = Color(0xFFEFE4CC);
  static const predawnGold = Color(0xFFD89A4C);

  // Pancha Mahabhuta — one accent per collection / drop.
  static const agni = Color(0xFFB0742A);
  static const jal = Color(0xFF366B8A);
  static const prithvi = Color(0xFF9C5A3C);
  static const vayu = Color(0xFF7C8A5C);
  static const akasha = Color(0xFF6A5A86);
}

/// The Svānt mark: a teardrop with a bindu cut from its heart.
class SvantMark extends StatelessWidget {
  const SvantMark({
    super.key,
    this.size = 64,
    this.color,
    this.withBindu = true,
  });

  final double size;
  final Color? color;

  /// Below ~16 px the bindu closes up — use the solid silhouette instead.
  final bool withBindu;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _MarkPainter(c, withBindu),
        isComplex: false,
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter(this.color, this.withBindu);

  final Color color;
  final bool withBindu;

  @override
  void paint(Canvas canvas, Size size) {
    // Drop + bindu as one even-odd path: the enclosed circle reads as a hole
    // on every backend (Path.combine is not reliable). Authored in 0–100 space.
    final path = Path()..fillType = PathFillType.evenOdd;
    path
      ..moveTo(50, 5)
      ..cubicTo(50, 5, 79, 39, 79, 58)
      ..arcToPoint(
        const Offset(21, 58),
        radius: const Radius.circular(29),
        largeArc: true,
      )
      ..cubicTo(21, 39, 50, 5, 50, 5)
      ..close();
    if (withBindu) {
      path.addOval(Rect.fromCircle(center: const Offset(50, 61), radius: 8));
    }

    final b = path.getBounds();
    final scale =
        math.min(size.width / b.width, size.height / b.height) * 0.94;

    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.translate(-b.center.dx, -b.center.dy);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..isAntiAlias = true,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.color != color || old.withBindu != withBindu;
}

/// "i in a circle", drawn in the Svānt icon style — single-weight line,
/// rounded caps, warm. Used for the About entry.
class SvantInfoIcon extends StatelessWidget {
  const SvantInfoIcon({super.key, this.size = 22, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ??
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.62);
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _InfoPainter(c)),
    );
  }
}

class _InfoPainter extends CustomPainter {
  _InfoPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final fill = Paint()
      ..color = color
      ..isAntiAlias = true;

    canvas.drawCircle(Offset(12 * s, 12 * s), 9.2 * s, stroke);
    canvas.drawLine(Offset(12 * s, 11 * s), Offset(12 * s, 16.4 * s), stroke);
    canvas.drawCircle(Offset(12 * s, 7.7 * s), 1.15 * s, fill);
  }

  @override
  bool shouldRepaint(_InfoPainter old) => old.color != color;
}

/// The wordmark: lowercase "svānt" in Marcellus, the "ā" in gold.
class SvantWordmark extends StatelessWidget {
  const SvantWordmark({
    super.key,
    this.fontSize = 26,
    this.inkColor,
    this.goldColor = SvantColors.gheeGold,
  });

  final double fontSize;
  final Color? inkColor;
  final Color goldColor;

  @override
  Widget build(BuildContext context) {
    final ink = inkColor ?? Theme.of(context).colorScheme.onSurface;
    final base = GoogleFonts.marcellus(
      fontSize: fontSize,
      letterSpacing: fontSize * 0.03,
      height: 1.0,
    );
    return Semantics(
      label: 'Svānt',
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: 'sv', style: base.copyWith(color: ink)),
            TextSpan(text: 'ā', style: base.copyWith(color: goldColor)),
            TextSpan(text: 'nt', style: base.copyWith(color: ink)),
          ],
        ),
      ),
    );
  }
}

/// Mark + wordmark, horizontal or stacked.
class SvantLockup extends StatelessWidget {
  const SvantLockup({
    super.key,
    this.axis = Axis.horizontal,
    this.markSize = 40,
    this.fontSize = 30,
    this.markColor,
    this.inkColor,
  });

  final Axis axis;
  final double markSize;
  final double fontSize;
  final Color? markColor;
  final Color? inkColor;

  @override
  Widget build(BuildContext context) {
    final mark = SvantMark(size: markSize, color: markColor);
    final word = SvantWordmark(
      fontSize: fontSize,
      inkColor: inkColor,
      goldColor: markColor ?? SvantColors.gheeGold,
    );

    if (axis == Axis.horizontal) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [mark, SizedBox(width: markSize * 0.4), word],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [mark, SizedBox(height: markSize * 0.5), word],
    );
  }
}
