import 'package:go_router/go_router.dart';

import '../../features/aarti/presentation/aarti_detail_screen.dart';
import '../../features/home/presentation/home_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeShell(),
      routes: [
        GoRoute(
          path: 'aarti/:id',
          builder: (context, state) =>
              AartiDetailScreen(id: state.pathParameters['id']!),
        ),
      ],
    ),
  ],
);
