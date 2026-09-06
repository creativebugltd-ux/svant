import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_pattern.dart';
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
                            style: TextStyle(
                              color:
                                  SvantColors.predawnInk.withValues(alpha: 0.72),
                              fontSize: 13,
                              letterSpacing: 0.7,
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

const _skyTop = Color(0xFF0A0705);
const _skyBottom = Color(0xFF1A1109);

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

/// A pre-dawn sky over three layered mountain ridges, warming at the horizon.
/// [t] runs 0→1: the glow rises and the ridges settle into place.
class _HorizonPainter extends CustomPainter {
  _HorizonPainter(this.t);

  final double t;

  // Ridge profiles as (x, y) fractions of the canvas. Angular, not curved.
  static const _back = <Offset>[
    Offset(0.00, 0.66), Offset(0.18, 0.62), Offset(0.34, 0.655),
    Offset(0.50, 0.60), Offset(0.66, 0.64), Offset(0.82, 0.61),
    Offset(1.00, 0.64),
  ];
  static const _mid = <Offset>[
    Offset(0.00, 0.745), Offset(0.14, 0.70), Offset(0.30, 0.735),
    Offset(0.46, 0.665), Offset(0.60, 0.72), Offset(0.78, 0.685),
    Offset(1.00, 0.73),
  ];
  static const _front = <Offset>[
    Offset(0.00, 0.83), Offset(0.12, 0.775), Offset(0.26, 0.84),
    Offset(0.40, 0.755), Offset(0.52, 0.815), Offset(0.64, 0.745),
    Offset(0.78, 0.805), Offset(0.90, 0.77), Offset(1.00, 0.81),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;

    // Sky.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _skyTop,
            Color(0xFF130D08),
            Color(0xFF2A1A0A),
            Color(0xFF4E2E11),
          ],
          stops: [0.0, 0.44, 0.72, 0.86],
        ).createShader(rect),
    );

    // Horizon ember — a warm bloom that rises with t.
    final glowCenter = Offset(w * 0.5, h * 0.78);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment(0, (glowCenter.dy / h) * 2 - 1),
          radius: 0.95,
          colors: [
            const Color(0xFFF0B662).withValues(alpha: 0.46 * t),
            const Color(0xFFC5772B).withValues(alpha: 0.16 * t),
            const Color(0x00000000),
          ],
          stops: const [0.0, 0.38, 0.8],
        ).createShader(rect),
    );

    // Ridges settle upward slightly as they appear.
    final lift = (1 - t) * h * 0.05;

    _ridge(canvas, size, _back, const Color(0xFF1C150D), lift,
        rim: const Color(0xFF7A4E22), rimAlpha: 0.22 * t);
    _ridge(canvas, size, _mid, const Color(0xFF130D07), lift * 0.7,
        rim: const Color(0xFF915E28), rimAlpha: 0.3 * t);
    _ridge(canvas, size, _front, const Color(0xFF080605), lift * 0.4,
        rim: const Color(0xFFB0742A), rimAlpha: 0.4 * t);
  }

  void _ridge(
    Canvas canvas,
    Size size,
    List<Offset> profile,
    Color fill,
    double lift, {
    required Color rim,
    required double rimAlpha,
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

    if (rimAlpha > 0.01) {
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
