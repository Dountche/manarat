import 'package:manarat/modules/priere/services/calcul_priere.dart';

enum TypeNotification { adhan, rappel }

class NotificationPlanifiee {
  const NotificationPlanifiee({
    required this.id,
    required this.clePriere,
    required this.type,
    required this.instant,
    required this.heurePriere,
  });

  final int id;
  final String clePriere;
  final TypeNotification type;
  final DateTime instant;
  final DateTime heurePriere;
}

/// 6 jours × 5 prières × (adhan + rappel) = 60 notifications au maximum :
/// sous la limite de 64 notifications en attente imposée par iOS.
const joursPlanifies = 6;

/// Fenêtre glissante à partir d'aujourd'hui ; seules les notifications futures
/// sont gardées, triées par instant.
List<NotificationPlanifiee> genererPlanning({
  required DateTime maintenant,
  required ResultatHoraires Function(DateTime jour) horairesDuJour,
  required bool Function(String clePriere) notificationActive,
  required int rappelAvantMinutes,
  int nombreJours = joursPlanifies,
}) {
  final planning = <NotificationPlanifiee>[];
  for (var j = 0; j < nombreJours; j++) {
    final jour = DateTime(maintenant.year, maintenant.month, maintenant.day + j);
    final prieres = horairesDuJour(jour).obligatoires;
    for (var i = 0; i < prieres.length; i++) {
      final priere = prieres[i];
      if (!notificationActive(priere.cle)) continue;

      if (rappelAvantMinutes > 0) {
        final instantRappel =
            priere.heure.subtract(Duration(minutes: rappelAvantMinutes));
        if (instantRappel.isAfter(maintenant)) {
          planning.add(NotificationPlanifiee(
            id: _identifiant(j, i, TypeNotification.rappel),
            clePriere: priere.cle,
            type: TypeNotification.rappel,
            instant: instantRappel,
            heurePriere: priere.heure,
          ));
        }
      }
      if (priere.heure.isAfter(maintenant)) {
        planning.add(NotificationPlanifiee(
          id: _identifiant(j, i, TypeNotification.adhan),
          clePriere: priere.cle,
          type: TypeNotification.adhan,
          instant: priere.heure,
          heurePriere: priere.heure,
        ));
      }
    }
  }
  planning.sort((a, b) => a.instant.compareTo(b.instant));
  return planning;
}

int _identifiant(int jour, int indexPriere, TypeNotification type) =>
    jour * 10 + indexPriere * 2 + (type == TypeNotification.rappel ? 1 : 0);
