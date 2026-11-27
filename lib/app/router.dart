import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/app/shell_page.dart';
import 'package:manarat/features/home/home_page.dart';
import 'package:manarat/features/quran/quran_page.dart';
import 'package:manarat/features/prayer/prayer_page.dart';
import 'package:manarat/features/dua/dua_page.dart';
import 'package:manarat/features/learn/learn_page.dart';
import 'package:manarat/core/theme/theme_preview_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ShellPage(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/quran',
              builder: (context, state) => const QuranPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/prayer',
              builder: (context, state) => const PrayerPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dua',
              builder: (context, state) => const DuaPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/learn',
              builder: (context, state) => const LearnPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/theme-preview',
      builder: (context, state) => const ThemePreviewPage(),
    ),
  ],
);
