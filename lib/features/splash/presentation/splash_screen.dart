import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_pattern.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

/// The opening screen: a pre-dawn mountain horizon warms at the ridgeline, the
/// mark ignites above it, the wordmark rises, then the whole scene dissolves
/// into the landing page. Tap anywhere to skip.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scene; // horizon glow + ridges
  late final Animation<double> _markIn;
  late final Animation<double> _markScale;
  late final Animation<double> _wordIn;
  late final Animation<double> _tagIn;
  bool _left = false;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    _scene = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
    );
    _markIn = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.12, 0.46, curve: Curves.easeOut),
    );
    _markScale = Tween(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0.12, 0.62, curve: Curves.easeOutCubic),
      ),
    );
    _wordIn = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.42, 0.72, curve: Curves.easeOut),
    );
    _tagIn = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.6, 0.9, curve: Curves.easeOut),
    );

    final reduceMotion = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (reduceMotion) {
      _c.value = 1.0;
    } else {
      _c.forward();
    }

    Future.delayed(const Duration(milliseconds: 3200), _leave);
  }

  void _leave() {
    if (_left || !mounted) return;
    _left = true;
    context.go('/');
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: _skyBottom,
      ),
      child: GestureDetector(
        onTap: _leave,
        child: Scaffold(
          backgroundColor: _skyTop,
          body: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              return Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _HorizonPainter(_scene.value),
                    ),
                  ),
                  const Positioned.fill(
                    child: SvantPattern(
                      color: SvantColors.predawnGold,
                      opacity: 0.04,
                      tile: 74,
                    ),
                  ),
                  Align(
                    alignment: const Alignment(0, -0.22),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Opacity(
                          opacity: _markIn.value,
                          child: Transform.scale(
                            scale: _markScale.value,
                            child: _GlowMark(glow: _markIn.value),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Opacity(
                          opacity: _wordIn.value,
                          child: Transform.translate(
                            offset: Offset(0, (1 - _wordIn.value) * 12),
                            child: const SvantWordmark(
                              fontSize: 42,
                              inkColor: SvantColors.predawnInk,
                              goldColor: SvantColors.predawnGold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Opacity(
                          opacity: _tagIn.value * 0.9,
                          child: Text(
                            L.of(context).tagline,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color:
                                  SvantColors.predawnInk.withValues(alpha: 0.78),
                              fontSize: 13.5,
                              letterSpacing: 0.7,
                              height: 1.4,
                              fontFamilyFallback: devanagariFallback,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

const _skyTop = Color(0xFF090909);
const _skyBottom = Color(0xFF1B1109);

/// The mark with a soft radial ember behind it.
class _GlowMark extends StatelessWidget {
  const _GlowMark({required this.glow});

  final double glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE7A94E).withValues(alpha: 0.28 * glow),
            blurRadius: 54,
            spreadRadius: 8,
          ),
        ],
      ),
      child: const SvantMark(size: 116, color: SvantColors.predawnGold),
    );
  }
}

/// A Himalayan sunset — a dark sky, a low amber sun-band behind a range of
/// receding ridges (atmospheric haze lightens the far ones), a few dark cloud
/// streaks across the glow. Evokes the reference photo without a bitmap.
///
/// To use a real photograph instead: add the image at `assets/images/
/// splash_bg.jpg`, declare `assets/images/` in pubspec.yaml, and replace the
/// `CustomPaint(painter: _HorizonPainter(...))` in the build with
/// `Image.asset('assets/images/splash_bg.jpg', fit: BoxFit.cover)`.
///
/// [t] runs 0→1: the glow rises and the ridges settle into place.
class _HorizonPainter extends CustomPainter {
  _HorizonPainter(this.t);

  final double t;

  // Ridge profiles as (x, y) fractions of the canvas — angular, receding.
  static const _r4 = <Offset>[
    Offset(0.00, 0.610), Offset(0.20, 0.585), Offset(0.38, 0.605),
    Offset(0.55, 0.575), Offset(0.72, 0.600), Offset(0.88, 0.582),
    Offset(1.00, 0.598),
  ];
  static const _r3 = <Offset>[
    Offset(0.00, 0.672), Offset(0.16, 0.632), Offset(0.33, 0.665),
    Offset(0.48, 0.612), Offset(0.63, 0.652), Offset(0.80, 0.622),
    Offset(1.00, 0.658),
  ];
  static const _r2 = <Offset>[
    Offset(0.00, 0.742), Offset(0.13, 0.700), Offset(0.29, 0.735),
    Offset(0.45, 0.662), Offset(0.60, 0.720), Offset(0.78, 0.686),
    Offset(1.00, 0.730),
  ];
  static const _r1 = <Offset>[
    Offset(0.00, 0.838), Offset(0.12, 0.782), Offset(0.26, 0.850),
    Offset(0.40, 0.760), Offset(0.52, 0.822), Offset(0.64, 0.748),
    Offset(0.78, 0.812), Offset(0.90, 0.775), Offset(1.00, 0.818),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;

    // Night sky cooling to warm haze near the ridgeline.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _skyTop,
            Color(0xFF14110F),
            Color(0xFF23180F),
            Color(0xFF3E2611),
            Color(0xFF5A3414),
          ],
          stops: [0.0, 0.36, 0.58, 0.74, 0.9],
        ).createShader(rect),
    );

    // The sun-band: a wide low bloom, a touch right of centre, rising with t.
    final cx = w * 0.56;
    final cy = h * (0.80 - 0.03 * t);
    canvas.save();
    canvas.translate(cx, cy);
    canvas.scale(1.0, 0.42);
    canvas.drawCircle(
      Offset.zero,
      w * 0.95,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFF7CC86).withValues(alpha: 0.72 * t),
            const Color(0xFFDD8F3C).withValues(alpha: 0.30 * t),
            const Color(0x00DD8F3C),
          ],
          stops: const [0.0, 0.4, 1.0],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: w * 0.95)),
    );
    canvas.restore();

    // A brighter core just above the horizon.
    canvas.drawCircle(
      Offset(cx, h * 0.79),
      w * 0.26,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFE7BE).withValues(alpha: 0.55 * t),
            const Color(0x00FFE7BE),
          ],
        ).createShader(Rect.fromCircle(center: Offset(cx, h * 0.79), radius: w * 0.26))
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
    );

    // Dark cloud streaks drifting across the glow.
    final cloud = Paint()
      ..color = const Color(0xFF120C08).withValues(alpha: 0.5 * t)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
    for (final c in const [
      [0.30, 0.60, 0.42, 0.020],
      [0.66, 0.66, 0.36, 0.016],
      [0.48, 0.72, 0.30, 0.014],
    ]) {
      canvas.save();
      canvas.translate(w * c[0], h * c[1]);
      canvas.scale(1.0, c[3] / c[2] * 6);
      canvas.drawCircle(Offset.zero, w * c[2], cloud);
      canvas.restore();
    }

    // Ridges settle upward slightly as they appear. Far ridges are hazier —
    // tinted toward the warm sky and semi-transparent (atmospheric perspective).
    final lift = (1 - t) * h * 0.045;
    _ridge(canvas, size, _r4, const Color(0xFF3A2A1C).withValues(alpha: 0.72),
        lift);
    _ridge(canvas, size, _r3, const Color(0xFF281C12).withValues(alpha: 0.86),
        lift * 0.8);
    _ridge(canvas, size, _r2, const Color(0xFF160F0A), lift * 0.55,
        rim: const Color(0xFF9A6428), rimAlpha: 0.32 * t);
    _ridge(canvas, size, _r1, const Color(0xFF070505), lift * 0.3,
        rim: const Color(0xFFB0742A), rimAlpha: 0.42 * t);
  }

  void _ridge(
    Canvas canvas,
    Size size,
    List<Offset> profile,
    Color fill,
    double lift, {
    Color? rim,
    double rimAlpha = 0,
  }) {
    final w = size.width;
    final h = size.height;
    final path = Path()..moveTo(0, profile.first.dy * h - lift);
    for (final p in profile.skip(1)) {
      path.lineTo(p.dx * w, p.dy * h - lift);
    }
    path
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(path, Paint()..color = fill);

    if (rim != null && rimAlpha > 0.01) {
      final rimPath = Path()..moveTo(0, profile.first.dy * h - lift);
      for (final p in profile.skip(1)) {
        rimPath.lineTo(p.dx * w, p.dy * h - lift);
      }
      canvas.drawPath(
        rimPath,
        Paint()
          ..color = rim.withValues(alpha: rimAlpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(_HorizonPainter old) => old.t != t;
}
