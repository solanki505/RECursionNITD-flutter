import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../pages/coming_soon_page.dart';
import '../pages/contests_page.dart';
import '../pages/error_page.dart';
import '../pages/events_page.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/resources_page.dart';
import '../shell/main_shell.dart';

class AppRouter {
  AppRouter();

  late final GoRouter router = GoRouter(
    initialLocation: '/home',
    errorPageBuilder: (context, state) => MaterialPage<void>(
      key: state.pageKey,
      child: ErrorPage(message: state.error?.toString() ?? 'Unknown error'),
    ),
    routes: <RouteBase>[
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: <RouteBase>[
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) =>
                const MaterialPage<void>(child: HomePage()),
          ),
          GoRoute(
            path: '/contests',
            name: 'contests',
            pageBuilder: (context, state) =>
                const MaterialPage<void>(child: ContestsPage()),
          ),
          GoRoute(
            path: '/events',
            name: 'events',
            pageBuilder: (context, state) =>
                const MaterialPage<void>(child: EventsPage()),
          ),
          GoRoute(
            path: '/resources',
            name: 'resources',
            pageBuilder: (context, state) =>
                const MaterialPage<void>(child: ResourcesPage()),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) =>
                const MaterialPage<void>(child: ProfilePage()),
          ),
        ],
      ),
      GoRoute(
        path: '/coming-soon',
        name: 'coming-soon',
        pageBuilder: (context, state) =>
            const MaterialPage<void>(child: ComingSoonPage()),
      ),
    ],
  );
}
