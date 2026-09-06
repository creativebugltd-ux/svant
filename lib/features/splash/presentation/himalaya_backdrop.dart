import 'package:flutter/material.dart';

/// The "Himalayā" splash backdrop — a layered alpine sunset, painted so it is
/// resolution-independent and ships no bitmap of its own.
///
/// It is rasterised once into `assets/images/splash_himalaya.png` by
/// `test/gen/generate_splash_backdrop.dart`; the splash screen shows that PNG.
/// Keep this painter and the asset in sync — regenerate after any change here.
class HimalayaBackdrop extends StatelessWidget {
  const HimalayaBackdrop({super.key});

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(painter: HimalayaPainter(), size: Size.infinite);
}

class HimalayaPainter extends CustomPainter {
  const HimalayaPainter();

  static const _skyMid = Color(0xFF33313E);
  static const _ridgeDark = Color(0xFF0A0C14);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;
    final horizon = h * 0.60;
    final sun = Offset(w * 0.58, horizon - h * 0.008);

    // ---- sky: deep night blue burning down to a gold horizon ----
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0E1018),
            Color(0xFF181723),
            Color(0xFF2E2230),
            Color(0xFF5A3220),
            Color(0xFF9E5A24),
            Color(0xFFDB9040),
            Color(0xFFF4CB84),
          ],
          stops: [0.0, 0.24, 0.40, 0.50, 0.56, 0.585, 0.605],
        ).createShader(rect),
    );

    // ---- sun bloom + a soft disc at the horizon ----
    canvas.drawCircle(
      sun,
      w * 1.15,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFE7BC).withValues(alpha: 0.92),
            const Color(0xFFF0A64A).withValues(alpha: 0.30),
            const Color(0x00F0A64A),
          ],
          stops: const [0.0, 0.20, 0.78],
        ).createShader(Rect.fromCircle(center: sun, radius: w * 1.15)),
    );
    canvas.drawCircle(
      sun,
      w * 0.13,
      Paint()
        ..color = const Color(0xFFFFF3DC).withValues(alpha: 0.9)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.055),
    );

    // ---- cloud strata drawn thin across the warm band ----
    for (final c in const [
      [0.30, 0.47, 0.62, 0.9],
      [0.66, 0.53, 0.54, 0.8],
      [0.46, 0.585, 0.70, 0.62],
      [0.80, 0.42, 0.40, 0.55],
      [0.14, 0.55, 0.36, 0.5],
    ]) {
      canvas.save();
      canvas.translate(w * c[0], c[1] * horizon);
      canvas.scale(1.0, 0.10);
      canvas.drawCircle(
        Offset.zero,
        w * c[2],
        Paint()
          ..color = const Color(0xFF1A0E06).withValues(alpha: 0.6 * c[3])
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.016),
      );
      canvas.restore();
    }

    // ---- mountain layers, far → near (atmospheric perspective) ----
    final layers = <_Ridge>[
      _Ridge(0.480, 0.048, 1103, Color.lerp(_skyMid, _ridgeDark, 0.26)!, 0.64),
      _Ridge(0.540, 0.066, 2917, Color.lerp(_skyMid, _ridgeDark, 0.52)!, 0.44),
      _Ridge(0.620, 0.090, 4703, const Color(0xFF191C29), 0.24),
      _Ridge(0.725, 0.122, 7211, const Color(0xFF0C0E18), 0.07, rim: true),
      _Ridge(0.880, 0.112, 9743, const Color(0xFF060709), 0.0),
    ];

    for (final layer in layers) {
      final pts = _fractalLine(layer.seed, 513, layer.amp * h);
      final y0 = layer.baseline * h;

      if (layer.haze > 0) {
        canvas.drawRect(
          Rect.fromLTRB(0, y0 - h * 0.04, w, y0 + h * 0.06),
          Paint()
            ..color = const Color(0xFFEEC79E).withValues(alpha: 0.14 * layer.haze)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.03),
        );
      }

      final path = Path()..moveTo(0, y0 + pts.first);
      for (var i = 1; i < pts.length; i++) {
        path.lineTo(w * i / (pts.length - 1), y0 + pts[i]);
      }
      path
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close();
      canvas.drawPath(path, Paint()..color = layer.fill);

      if (layer.rim) {
        final rim = Path()..moveTo(0, y0 + pts.first);
        for (var i = 1; i < pts.length; i++) {
          rim.lineTo(w * i / (pts.length - 1), y0 + pts[i]);
        }
        canvas.drawPath(
          rim,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.0022
            ..strokeJoin = StrokeJoin.round
            ..color = const Color(0xFFCF8F3E).withValues(alpha: 0.24),
        );
      }
    }

    // ---- grade the top for status-bar / wordmark legibility ----
    canvas.drawRect(
      Rect.fromLTRB(0, 0, w, h * 0.46),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF000000).withValues(alpha: 0.34),
            const Color(0x00000000),
          ],
        ).createShader(Rect.fromLTRB(0, 0, w, h * 0.46)),
    );

    // ---- vignette ----
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0, -0.12),
          radius: 1.25,
          colors: [
            const Color(0x00000000),
            const Color(0x00000000),
            const Color(0xFF000000).withValues(alpha: 0.44),
          ],
          stops: const [0.0, 0.52, 1.0],
        ).createShader(rect),
    );
  }

  /// 1-D midpoint-displacement fractal — a natural, craggy ridgeline.
  /// [n] must be 2^k + 1. Deterministic for a given [seed].
  static List<double> _fractalLine(int seed, int n, double roughness) {
    var s = seed & 0x7fffffff;
    double rnd() {
      s = (s * 1103515245 + 12345) & 0x7fffffff;
      return s / 0x7fffffff * 2 - 1;
    }

    final a = List<double>.filled(n, 0);
    a[0] = rnd() * roughness * 0.4;
    a[n - 1] = rnd() * roughness * 0.4;
    var step = n - 1;
    var scale = roughness;
    while (step > 1) {
      final half = step ~/ 2;
      for (var i = half; i < n; i += step) {
        a[i] = (a[i - half] + a[i + half]) / 2 + rnd() * scale;
      }
      step = half;
      scale *= 0.58;
    }
    // pull the line up so peaks sit above the baseline
    final lift = roughness * 0.5;
    for (var i = 0; i < n; i++) {
      a[i] -= lift;
    }
    return a;
  }

  @override
  bool shouldRepaint(HimalayaPainter oldDelegate) => false;
}

class _Ridge {
  const _Ridge(
    this.baseline,
    this.amp,
    this.seed,
    this.fill,
    this.haze, {
    this.rim = false,
  });

  final double baseline; // fraction of height for the ridge's mean line
  final double amp; // fraction of height for peak-to-valley roughness
  final int seed;
  final Color fill;
  final double haze; // 0 = crisp/near, 1 = fully atmospheric/far
  final bool rim;
}
