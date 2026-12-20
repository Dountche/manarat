/// Son d'une notification d'adhan. Sur Android, le son d'un canal est figé à
/// sa création : chaque son a son propre canal, dont l'identifiant porte une
/// version à incrémenter si le réglage du son change.
class SonAdhan {
  const SonAdhan({
    required this.id,
    required this.version,
    this.nom,
    this.fichier,
    this.vibrationSeule = false,
  });

  final String id;
  final int version;

  /// Nom propre du récitant ; null pour les sons système (nom traduit).
  final String? nom;

  /// Nom du fichier sans extension : `android/app/src/main/res/raw/<fichier>.mp3`
  /// et `ios/Runner/<fichier>.caf` (30 s au plus sur iOS). Null = son du téléphone.
  final String? fichier;

  final bool vibrationSeule;

  String get idCanal => 'adhan_${id}_v$version';
}

const sonSysteme = SonAdhan(id: 'systeme', version: 1);

/// Ajouter un adhan : déposer les fichiers audio (licence vérifiée), puis une
/// ligne ici, par exemple
/// `SonAdhan(id: 'makkah', version: 1, nom: '…', fichier: 'adhan_makkah'),`.
const catalogueSonsAdhan = <SonAdhan>[
  sonSysteme,
  SonAdhan(id: 'silencieux', version: 1, vibrationSeule: true),
];

SonAdhan sonAdhanParId(String id) => catalogueSonsAdhan.firstWhere(
      (son) => son.id == id,
      orElse: () => sonSysteme,
    );
