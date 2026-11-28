import 'package:flutter/material.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';

class EcranCoran extends StatelessWidget {
  const EcranCoran({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return Scaffold(
      appBar: AppBar(title: Text(s.navCoran)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icone(Icones.mushaf, size: 64, color: couleurs.gold),
              const SizedBox(height: 16),
              Text(
                s.navCoran,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                s.bientotDisponible,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
