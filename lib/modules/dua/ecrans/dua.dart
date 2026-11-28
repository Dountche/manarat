import 'package:flutter/material.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';

class EcranDua extends StatelessWidget {
  const EcranDua({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icone(Icones.dua, size: 64, color: couleurs.gold),
              const SizedBox(height: 16),
              Text(
                s.navDua,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
