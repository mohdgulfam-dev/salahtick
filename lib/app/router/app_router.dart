import 'package:go_router/go_router.dart';
import 'package:salahtick/app/features/history/presentation/screens/history/history_screen.dart';
import 'package:salahtick/app/features/home/home_screen.dart';
import 'package:salahtick/app/features/qibla/presentation/screens/qibla/qibla_screen.dart';
import 'package:salahtick/app/router/main_shell/main_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/', redirect: (context, state) => '/home'),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'Home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              name: 'history',
              builder: (context, state) => const HistoryScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/qibla',
              name: 'qibla',
              builder: (context, state) => const QiblaScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
