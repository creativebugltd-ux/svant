import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_pattern.dart';
import '../../../l10n/app_localizations.dart';

/// The opening screen: pre-dawn ground, the mark ignites, the wordmark rises,
/// then it dissolves into the landing page. Tap anywhere to skip.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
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
      duration: const Duration(milliseconds: 2200),
    );

    _markIn = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );
    _markScale = Tween(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
      ),
    );
    _wordIn = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.32, 0.62, curve: Curves.easeOut),
    );
    _tagIn = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.5, 0.8, curve: Curves.easeOut),
    );

    final reduceMotion =
        WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (reduceMotion) {
      _c.value = 1.0;
    } else {
      _c.forward();
    }

    // Hold on the final frame, then hand off to the landing page.
    Future.delayed(const Duration(milliseconds: 2900), _leave);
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
        systemNavigationBarColor: SvantColors.predawnGround,
      ),
      child: GestureDetector(
        onTap: _leave,
        child: Scaffold(
          backgroundColor: SvantColors.predawnGround,
          body: Stack(
            children: [
              const Positioned.fill(
                child: SvantPattern(
                  color: SvantColors.predawnGold,
                  opacity: 0.055,
                ),
              ),
              Center(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Opacity(
                      opacity: _markIn.value,
                      child: Transform.scale(
                        scale: _markScale.value,
                        child: const SvantMark(
                          size: 108,
                          color: SvantColors.predawnGold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    Opacity(
                      opacity: _wordIn.value,
                      child: Transform.translate(
                        offset: Offset(0, (1 - _wordIn.value) * 10),
                        child: const SvantWordmark(
                          fontSize: 40,
                          inkColor: SvantColors.predawnInk,
                          goldColor: SvantColors.predawnGold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Opacity(
                      opacity: _tagIn.value * 0.85,
                      child: Text(
                        L.of(context).tagline,
                        style: TextStyle(
                          color: SvantColors.predawnInk.withValues(alpha: 0.7),
                          fontSize: 12.5,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
