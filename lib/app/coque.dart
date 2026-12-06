import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/ui/icone.dart';

class Coque extends StatelessWidget {
  const Coque({super.key, required this.coquille});

  final StatefulNavigationShell coquille;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      body: coquille,
      bottomNavigationBar: NavigationBar(
        selectedIndex: coquille.currentIndex,
        onDestinationSelected: (index) {
          coquille.goBranch(
            index,
            initialLocation: index == coquille.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: Icone(Icones.navHome, size: 24),
            selectedIcon: Icone(Icones.navHome, size: 24),
            label: s.navAccueil,
          ),
          NavigationDestination(
            icon: Icone(Icones.navQuran, size: 24),
            selectedIcon: Icone(Icones.navQuran, size: 24),
            label: s.navCoran,
          ),
          NavigationDestination(
            icon: Icone(Icones.navPrayer, size: 24),
            selectedIcon: Icone(Icones.navPrayer, size: 24),
            label: s.navPriere,
          ),
          NavigationDestination(
            icon: Icone(Icones.navDua, size: 24),
            selectedIcon: Icone(Icones.navDua, size: 24),
            label: s.navDua,
          ),
          NavigationDestination(
            icon: Icone(Icones.navLearn, size: 24),
            selectedIcon: Icone(Icones.navLearn, size: 24),
            label: s.navApprendre,
          ),
        ],
      ),
    );
  }
}
