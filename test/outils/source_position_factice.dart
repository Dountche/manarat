import 'package:manarat/modules/accueil/services/localisation.dart';

/// Position simulée : on règle la permission, le GPS et la réponse du
/// système, puis on compte les appels.
class SourcePositionFactice implements SourcePosition {
  SourcePositionFactice({
    this.permission = PermissionPosition.refusee,
    this.reponseDemande = PermissionPosition.accordee,
    this.serviceEstActif = true,
    this.position,
    this.derniere,
    this.attente,
    this.erreur,
    this.reduite = false,
    this.passeEnPrecise = true,
  });

  PermissionPosition permission;
  PermissionPosition reponseDemande;
  bool serviceEstActif;

  /// Accès « Approximative » seulement.
  bool reduite;

  /// Réponse de l'utilisateur à la proposition de passer en « Précise ».
  bool passeEnPrecise;
  Coordonnees? position;
  Coordonnees? derniere;
  Future<void>? attente;
  Object? erreur;

  int demandes = 0;
  int recherches = 0;
  int ouverturesReglagesAppli = 0;
  int ouverturesReglagesLocalisation = 0;

  @override
  Future<bool> serviceActif() async => serviceEstActif;

  @override
  Future<PermissionPosition> verifierPermission() async {
    final e = erreur;
    if (e != null) throw e;
    return permission;
  }

  @override
  Future<PermissionPosition> demanderPermission() async {
    demandes++;
    permission = reponseDemande;
    if (passeEnPrecise) reduite = false;
    return reponseDemande;
  }

  @override
  Future<bool> precisionReduite() async => reduite;

  @override
  Future<Coordonnees?> positionActuelle(Duration delai) async {
    recherches++;
    final a = attente;
    if (a != null) await a;
    return position;
  }

  @override
  Future<Coordonnees?> dernierePositionConnue() async => derniere;

  @override
  Future<void> ouvrirReglagesAppli() async => ouverturesReglagesAppli++;

  @override
  Future<void> ouvrirReglagesLocalisation() async =>
      ouverturesReglagesLocalisation++;
}
