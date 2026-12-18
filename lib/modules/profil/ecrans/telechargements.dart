import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

/// État vide prévu par la maquette : se remplira avec le Coran et l'audio.
class EcranTelechargements extends StatelessWidget {
  const EcranTelechargements({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Scaffold(
      appBar: AppBar(title: Text(s.reglagesTelechargements)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icone(Icones.cloudDownload, size: 56, color: couleurs.gold),
              const SizedBox(height: 16),
              Text(
                s.telechargementsVide,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                s.telechargementsEspace(0),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
