import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/theme/couleurs_coran.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranCoran extends StatelessWidget {
  const EcranCoran({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final coranCouleurs = theme.extension<CouleursCoran>()!;

    return Scaffold(
      appBar: AppBar(title: Text(s.navCoran)),
      body: Container(
        color: coranCouleurs.fondPageMushaf,
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icone(Icones.mushaf, size: 64, color: couleurs.gold),
                const SizedBox(height: 16),
                Text(
                  s.navCoran,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: coranCouleurs.encrePageMushaf,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  s.bientotDisponible,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: coranCouleurs.encrePageMushaf.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
