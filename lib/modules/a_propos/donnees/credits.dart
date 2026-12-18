/// Crédits affichés dans « Crédits & licences ». Chaque entrée doit figurer
/// dans LICENSES.md à la racine (vérifié par test/a_propos_test.dart).
class Credit {
  const Credit({
    required this.nom,
    required this.role,
    required this.licence,
    required this.auteurs,
  });

  final String nom;

  /// Clé du rôle : 'police', 'icones', 'calcul', 'calendrier'.
  final String role;
  final String licence;
  final String auteurs;
}

const credits = [
  Credit(
    nom: 'Fraunces',
    role: 'police',
    licence: 'SIL Open Font License 1.1',
    auteurs: 'The Fraunces Project Authors',
  ),
  Credit(
    nom: 'Plus Jakarta Sans',
    role: 'police',
    licence: 'SIL Open Font License 1.1',
    auteurs: 'The Plus Jakarta Sans Project Authors',
  ),
  Credit(
    nom: 'Noto Sans Arabic',
    role: 'police',
    licence: 'SIL Open Font License 1.1',
    auteurs: 'The Noto Project Authors',
  ),
  Credit(
    nom: 'Amiri',
    role: 'police',
    licence: 'SIL Open Font License 1.1',
    auteurs: 'The Amiri Project Authors',
  ),
  Credit(
    nom: 'Lucide',
    role: 'icones',
    licence: 'ISC',
    auteurs: 'Lucide Contributors',
  ),
  Credit(
    nom: 'adhan (Dart)',
    role: 'calcul',
    licence: 'MIT',
    auteurs: 'Riajul Islam',
  ),
  Credit(
    nom: 'hijri (Dart)',
    role: 'calendrier',
    licence: 'BSD-2-Clause',
    auteurs: 'Ahmed Aljoaid',
  ),
];
