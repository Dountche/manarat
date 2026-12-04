import 'package:manarat/coeur/l10n/app_localizations.dart';

/// Contenu en statut « brouillon », à valider : uniquement des noms et des
/// dates hégiriennes, aucune règle religieuse.
const statutEvenementsHegiriens = 'brouillon';

class EvenementHegirien {
  const EvenementHegirien(this.mois, this.jour, this.cle);

  final int mois;
  final int jour;
  final String cle;
}

const evenementsHegiriens = <EvenementHegirien>[
  EvenementHegirien(1, 1, 'nouvelAn'),
  EvenementHegirien(1, 10, 'achoura'),
  EvenementHegirien(3, 12, 'mawlid'),
  EvenementHegirien(9, 1, 'ramadan'),
  EvenementHegirien(10, 1, 'aidFitr'),
  EvenementHegirien(12, 10, 'aidAdha'),
];

List<EvenementHegirien> evenementsDuMois(int mois) =>
    evenementsHegiriens.where((e) => e.mois == mois).toList();

String nomEvenement(S s, String cle) => switch (cle) {
      'nouvelAn' => s.priereEvenementNouvelAn,
      'achoura' => s.priereEvenementAchoura,
      'mawlid' => s.priereEvenementMawlid,
      'ramadan' => s.priereEvenementRamadan,
      'aidFitr' => s.priereEvenementAidFitr,
      'aidAdha' => s.priereEvenementAidAdha,
      _ => cle,
    };
