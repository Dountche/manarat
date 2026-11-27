import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/l10n/app_localizations.dart';
import 'package:manarat/core/ui/app_icon.dart';

class ShellPage extends StatelessWidget {
  const ShellPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: AppIcon(AppIcons.navHome, size: 24),
            selectedIcon: AppIcon(AppIcons.navHome, size: 24),
            label: s.navHome,
          ),
          NavigationDestination(
            icon: AppIcon(AppIcons.navQuran, size: 24),
            selectedIcon: AppIcon(AppIcons.navQuran, size: 24),
            label: s.navQuran,
          ),
          NavigationDestination(
            icon: AppIcon(AppIcons.navPrayer, size: 24),
            selectedIcon: AppIcon(AppIcons.navPrayer, size: 24),
            label: s.navPrayer,
          ),
          NavigationDestination(
            icon: AppIcon(AppIcons.navDua, size: 24),
            selectedIcon: AppIcon(AppIcons.navDua, size: 24),
            label: s.navDua,
          ),
          NavigationDestination(
            icon: AppIcon(AppIcons.navLearn, size: 24),
            selectedIcon: AppIcon(AppIcons.navLearn, size: 24),
            label: s.navLearn,
          ),
        ],
      ),
    );
  }
}
