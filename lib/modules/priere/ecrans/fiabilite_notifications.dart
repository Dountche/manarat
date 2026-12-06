import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';

/// Aide pour les surcouches (Xiaomi/HyperOS, etc.) qui suppriment les
/// notifications programmées.
class EcranFiabiliteNotifications extends StatelessWidget {
  const EcranFiabiliteNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final etapes = [
      s.notifFiabiliteEtape1,
      s.notifFiabiliteEtape2,
      s.notifFiabiliteEtape3,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(s.notifFiabiliteTitre)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(s.notifFiabiliteIntro, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
          const SizedBox(height: 16),
          for (var i = 0; i < etapes.length; i++)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  radius: 16,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  foregroundColor: theme.colorScheme.onPrimaryContainer,
                  child: Text('${i + 1}', style: theme.textTheme.labelLarge),
                ),
                title: Text(etapes[i], style: theme.textTheme.bodyMedium),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: localisation.ouvrirReglagesAppli,
            child: Text(s.notifFiabiliteOuvrir),
          ),
          const SizedBox(height: 12),
          Text(
            s.notifFiabiliteNote,
            style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
          ),
        ],
      ),
    );
  }
}
