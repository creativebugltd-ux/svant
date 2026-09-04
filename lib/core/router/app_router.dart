import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/aarti/presentation/aarti_detail_screen.dart';
import '../../features/about/presentation/about_screen.dart';
import '../../features/home/presentation/home_shell.dart';
import '../../features/splash/presentation/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const HomeShell(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (context, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
      routes: [
        GoRoute(
          path: 'about',
          builder: (context, state) => const AboutScreen(),
        ),
        GoRoute(
          path: 'aarti/:id',
          builder: (context, state) =>
              AartiDetailScreen(id: state.pathParameters['id']!),
        ),
      ],
    ),
  ],
);
