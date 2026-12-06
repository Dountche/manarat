import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/priere/services/planning_notifications.dart';

/// Écran de débogage : ce qui est réellement programmé sur l'appareil.
class EcranDiagnosticNotifications extends StatelessWidget {
  const EcranDiagnosticNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final format = DateFormat('EEE d MMM · HH:mm', s.localeName);

    return Scaffold(
      appBar: AppBar(title: Text(s.notifDiagnostic)),
      body: ListenableBuilder(
        listenable: serviceNotifications,
        builder: (context, _) {
          final planning = serviceNotifications.planning;
          final derniere = serviceNotifications.dateProgrammation;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Ligne(s.notifDiagDisponible, serviceNotifications.disponible),
                      _Ligne(s.notifDiagAutorisees, serviceNotifications.autorisees),
                      _Ligne(s.notifDiagExactes, serviceNotifications.alarmesExactes),
                      const SizedBox(height: 8),
                      FutureBuilder<int>(
                        future: serviceNotifications.nombreEnAttente(),
                        builder: (context, instantane) => Text(
                          s.notifDiagEnAttente(instantane.data ?? 0),
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      if (derniere != null)
                        Text(
                          s.notifDiagDerniere(format.format(derniere)),
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: couleurs.texteSecondaire),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                s.notifPlanifieesNombre(planning.length),
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              if (planning.isEmpty)
                Text(s.notifAucunePlanifiee, style: theme.textTheme.bodyMedium)
              else
                Card(
                  child: Column(
                    children: [
                      for (final n in planning)
                        ListTile(
                          dense: true,
                          title: Text(
                            n.type == TypeNotification.rappel
                                ? s.notifTitreRappel(
                                    nomPriere(s, n.clePriere),
                                    n.heurePriere.difference(n.instant).inMinutes,
                                  )
                                : nomPriere(s, n.clePriere),
                          ),
                          trailing: Text(
                            format.format(n.instant),
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: couleurs.texteSecondaire),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Ligne extends StatelessWidget {
  const _Ligne(this.libelle, this.valeur);

  final String libelle;
  final bool valeur;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(libelle, style: theme.textTheme.bodyMedium)),
          Text(
            valeur ? s.oui : s.non,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: valeur ? theme.colorScheme.primary : couleurs.terracotta,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
