import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_pattern.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

/// The opening screen — "Dīpa": everything is darkness except one flame. A warm
/// ember kindles behind the mark, a bright wick glows beneath it, the wordmark
/// rises, then the whole scene dissolves into the landing page. Tap to skip.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scene; // ember + wick kindling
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
      curve: const Interval(0.0, 0.62, curve: Curves.easeOutCubic),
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
        systemNavigationBarColor: _ground,
      ),
      child: GestureDetector(
        onTap: _leave,
        child: Scaffold(
          backgroundColor: _ground,
          body: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              return Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _DipaPainter(_scene.value),
                    ),
                  ),
                  const Positioned.fill(
                    child: SvantPattern(
                      color: SvantColors.predawnGold,
                      opacity: 0.028,
                      tile: 82,
                    ),
                  ),
                  Align(
                    alignment: const Alignment(0, -0.20),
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
                              inkColor: _wordmarkInk,
                              goldColor: SvantColors.predawnGold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Opacity(
                          opacity: _tagIn.value * 0.88,
                          child: Text(
                            L.of(context).tagline,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _wordmarkInk.withValues(alpha: 0.62),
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

const _ground = Color(0xFF0A0806);
const _wordmarkInk = Color(0xFFEBDFC6);

/// The mark with a warm ember bloom behind it — the flame's core.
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
            color: const Color(0xFFF0B65C).withValues(alpha: 0.34 * glow),
            blurRadius: 66,
            spreadRadius: 10,
          ),
          BoxShadow(
            color: const Color(0xFFFFE0AE).withValues(alpha: 0.12 * glow),
            blurRadius: 26,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const SvantMark(size: 116, color: SvantColors.predawnGold),
    );
  }
}

/// "Dīpa" — a near-black room, a tall warm ember behind the mark, a bright wick
/// beneath it, and a soft vignette closing the corners. [t] runs 0→1 as the
/// flame kindles.
class _DipaPainter extends CustomPainter {
  _DipaPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;

    // The room.
    canvas.drawRect(rect, Paint()..color = _ground);

    // The ember — a tall bloom centred on the mark, kindling with t.
    final cx = w / 2;
    final cy = h * 0.40;
    canvas.save();
    canvas.translate(cx, cy);
    canvas.scale(1.0, 1.55);
    final emberR = w * 0.44;
    canvas.drawCircle(
      Offset.zero,
      emberR,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFE4BC).withValues(alpha: 0.42 * t),
            const Color(0xFFE7973B).withValues(alpha: 0.32 * t),
            const Color(0xFFB0742A).withValues(alpha: 0.09 * t),
            const Color(0x00B0742A),
          ],
          stops: const [0.0, 0.30, 0.62, 1.0],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: emberR))
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.restore();

    // The wick — a small bright glow just below the mark.
    canvas.save();
    canvas.translate(cx, cy + h * 0.055);
    canvas.scale(1.0, 1.9);
    canvas.drawCircle(
      Offset.zero,
      w * 0.05,
      Paint()
        ..color = const Color(0xFFFFF1D6).withValues(alpha: 0.68 * t)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
    canvas.restore();

    // Vignette — present from the first frame, deepening slightly as it settles.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0, -0.12),
          radius: 1.15,
          colors: [
            const Color(0x00000000),
            const Color(0x00000000),
            Color(0xFF000000).withValues(alpha: 0.42 + 0.20 * t),
          ],
          stops: const [0.0, 0.55, 1.0],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_DipaPainter old) => old.t != t;
}
