import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

/// The opening screen — "Himalayā": an alpine sunset photograph
/// (`assets/images/splash_himalaya.png`) drifts in slowly, the mark kindles
/// over it, the wordmark rises, then the scene dissolves into the landing page.
/// Tap anywhere to skip.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scene; // backdrop settle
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
      curve: const Interval(0.0, 1.0, curve: Curves.easeOutSine),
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
                fit: StackFit.expand,
                children: [
                  // Alpine sunset, drifting in.
                  Transform.scale(
                    scale: 1.06 - 0.06 * _scene.value,
                    child: Image.asset(
                      'assets/images/splash_himalaya.png',
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                    ),
                  ),
                  // A light scrim so the wordmark reads on any device crop.
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [Color(0x33000000), Color(0x00000000)],
                      ),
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
                              fontSize: 44,
                              inkColor: _wordmarkInk,
                              goldColor: _wordmarkGold,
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
                              color: _wordmarkInk.withValues(alpha: 0.82),
                              fontSize: 13.5,
                              letterSpacing: 0.7,
                              height: 1.4,
                              shadows: const [
                                Shadow(color: Color(0x99000000), blurRadius: 12),
                              ],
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

const _ground = Color(0xFF0E1018);
const _wordmarkInk = Color(0xFFF4ECDC);
const _wordmarkGold = Color(0xFFEBB765);

/// The mark with a warm bloom behind it, so the gold lifts off the photo.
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
            color: const Color(0xFFF0B65C).withValues(alpha: 0.30 * glow),
            blurRadius: 60,
            spreadRadius: 8,
          ),
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.28 * glow),
            blurRadius: 34,
            spreadRadius: 0,
          ),
        ],
      ),
      child: const SvantMark(size: 118, color: _wordmarkGold),
    );
  }
}
