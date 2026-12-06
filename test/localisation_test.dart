import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/accueil/services/villes.dart';

import 'outils/source_position_factice.dart';

void main() {
  const abidjan = Coordonnees(5.35, -4.01);
  final maintenant = DateTime(2026, 12, 1, 10);

  late BaseDonnees bd;
  late DepotReglages reglages;

  setUp(() async {
    bd = BaseDonnees.pourTest(NativeDatabase.memory());
    reglages = DepotReglages(bd);
    await reglages.charger();
  });

  tearDown(() => bd.close());

  Localisation creer(SourcePositionFactice source, {DateTime? heure}) =>
      Localisation(
        source: source,
        reglages: reglages,
        horloge: () => heure ?? maintenant,
      );

  group('Premier lancement', () {
    test('jamais demandée : aucune boîte de dialogue au démarrage', () async {
      final source = SourcePositionFactice();
      final l = creer(source);
      await l.restaurer();
      await l.verifierSansDemander();

      expect(l.etat, EtatLocalisation.jamaisDemandee);
      expect(l.position, isNull);
      expect(source.demandes, 0);
      expect(source.recherches, 0);
    });

    test('« Autoriser » : demande du système, position, persistance', () async {
      final source = SourcePositionFactice(position: abidjan);
      final l = creer(source);
      await l.restaurer();
      await l.demanderEtLocaliser();

      expect(source.demandes, 1);
      expect(l.etat, EtatLocalisation.disponible);
      expect(l.mode, ModeLocalisation.auto);
      expect(l.position!.latitude, 5.35);
      expect(l.lieu!.ville.agglomeration, 'Abidjan');
      expect(await reglages.lireValeur('position_lat'), '5.35');
      expect(await reglages.lireValeur('position_lon'), '-4.01');
      expect(await reglages.lireValeur('localisation_demandee'), 'true');
    });

    test('accès déjà accordé : localisation silencieuse, sans demande', () async {
      final source = SourcePositionFactice(
        permission: PermissionPosition.accordee,
        position: abidjan,
      );
      final l = creer(source);
      await l.restaurer();
      await l.verifierSansDemander();

      expect(source.demandes, 0);
      expect(l.etat, EtatLocalisation.disponible);
      expect(l.position, isNotNull);
    });
  });

  group('Refus et erreurs : chaque état a son message et son action', () {
    test('refus → refusee ; au relancement, refusee (pas « jamais demandée »)', () async {
      final source = SourcePositionFactice(reponseDemande: PermissionPosition.refusee);
      final l = creer(source);
      await l.restaurer();
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.refusee);
      expect(l.position, isNull);

      final relance = creer(SourcePositionFactice());
      await relance.restaurer();
      await relance.verifierSansDemander();
      expect(relance.etat, EtatLocalisation.refusee);
    });

    test('refus définitif → refuseeDefinitivement, réglages ouvrables', () async {
      final source = SourcePositionFactice(
        reponseDemande: PermissionPosition.refuseeDefinitivement,
      );
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.refuseeDefinitivement);

      await l.ouvrirReglagesAppli();
      expect(source.ouverturesReglagesAppli, 1);
    });

    test('GPS coupé → gpsCoupe, aucune recherche lancée', () async {
      final source = SourcePositionFactice(serviceEstActif: false);
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.gpsCoupe);
      expect(source.recherches, 0);
    });

    test('délai dépassé → dernière position connue du téléphone', () async {
      final source = SourcePositionFactice(derniere: abidjan);
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.disponible);
      expect(l.position!.longitude, -4.01);
    });

    test('délai dépassé sans aucune position → echec', () async {
      final l = creer(SourcePositionFactice());
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.echec);
      expect(l.position, isNull);
    });

    test('erreur de la plateforme (permission non déclarée) → echec, sans exception', () async {
      final source = SourcePositionFactice(erreur: StateError('permission absente du manifeste'));
      final l = creer(source);
      await l.verifierSansDemander();
      expect(l.etat, EtatLocalisation.echec);
    });

    test('échec d\'actualisation : la position mémorisée reste utilisée', () async {
      final l = creer(SourcePositionFactice(position: abidjan));
      await l.demanderEtLocaliser();

      final relance = creer(SourcePositionFactice(
        permission: PermissionPosition.accordee,
        serviceEstActif: false,
      ));
      await relance.restaurer();
      await relance.verifierSansDemander();
      expect(relance.etat, EtatLocalisation.gpsCoupe);
      expect(relance.position!.latitude, 5.35);
    });
  });

  group('Ville choisie à la main', () {
    test('mode manuel persisté, restauré, sans demande ni GPS', () async {
      final l = creer(SourcePositionFactice());
      final bouake = villes.firstWhere((v) => v.nom == 'Bouaké');
      await l.choisirVille(bouake);
      expect(l.mode, ModeLocalisation.manuel);
      expect(l.lieu!.ville.nom, 'Bouaké');

      final source = SourcePositionFactice(permission: PermissionPosition.accordee);
      final relance = creer(source);
      await relance.restaurer();
      await relance.verifierSansDemander();
      expect(relance.mode, ModeLocalisation.manuel);
      expect(relance.position!.latitude, bouake.latitude);
      expect(relance.etat, EtatLocalisation.disponible);
      expect(source.recherches, 0);
      expect(source.demandes, 0);
    });

    test('une ville choisie pendant la recherche GPS l\'emporte', () async {
      final fin = Completer<void>();
      final source = SourcePositionFactice(position: abidjan, attente: fin.future);
      final l = creer(source);
      final recherche = l.demanderEtLocaliser();
      for (var i = 0; i < 200 && l.etat != EtatLocalisation.recherche; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 1));
      }
      expect(l.etat, EtatLocalisation.recherche);

      await l.choisirVille(villes.firstWhere((v) => v.nom == 'Korhogo'));
      fin.complete();
      await recherche;

      expect(l.mode, ModeLocalisation.manuel);
      expect(l.lieu!.ville.nom, 'Korhogo');
    });

    test('« Utiliser ma position » repasse en automatique', () async {
      final l = creer(SourcePositionFactice(position: abidjan));
      await l.choisirVille(villes.firstWhere((v) => v.nom == 'Man'));
      await l.demanderEtLocaliser();
      expect(l.mode, ModeLocalisation.auto);
      expect(l.lieu!.ville.agglomeration, 'Abidjan');
    });

    test('le lieu choisi est affiché tel quel, même après redémarrage', () async {
      final l = creer(SourcePositionFactice());
      final abidjanVille = villes.firstWhere((v) => v.nom == 'Abidjan');
      await l.choisirVille(abidjanVille);
      expect(l.lieu!.ville.libelle, "Abidjan, Côte d'Ivoire");

      final relance = creer(SourcePositionFactice());
      await relance.restaurer();
      expect(relance.lieu!.ville.libelle, "Abidjan, Côte d'Ivoire");
    });

    test('une commune choisie reste cette commune', () async {
      final l = creer(SourcePositionFactice());
      final cocody = lieuxAuChoix.firstWhere((v) => v.nom == 'Cocody');
      await l.choisirVille(cocody);

      final relance = creer(SourcePositionFactice());
      await relance.restaurer();
      expect(relance.lieu!.ville.libelle, 'Cocody, Abidjan');
    });
  });

  group('Position précise', () {
    const koumassi = Coordonnees(5.292, -3.945);

    test('démarrage avec accès approximatif : aucune demande, signalé comme approximatif', () async {
      final source = SourcePositionFactice(
        permission: PermissionPosition.accordee,
        reduite: true,
        position: koumassi,
      );
      final l = creer(source);
      await l.verifierSansDemander();
      expect(source.demandes, 0);
      expect(l.precisionReduite, isTrue);
    });

    test('« Utiliser ma position » propose de passer en précise', () async {
      final source = SourcePositionFactice(
        permission: PermissionPosition.accordee,
        reduite: true,
        position: koumassi,
      );
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(source.demandes, 1);
      expect(l.precisionReduite, isFalse);
      expect(l.lieu!.ville.libelle, 'Koumassi, Abidjan');
    });

    test('refus de la position précise : on garde l\'approximative, sans erreur', () async {
      final source = SourcePositionFactice(
        permission: PermissionPosition.accordee,
        reduite: true,
        passeEnPrecise: false,
        position: koumassi,
      );
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.disponible);
      expect(l.precisionReduite, isTrue);
    });

    test('accès déjà précis : aucune demande', () async {
      final source = SourcePositionFactice(
        permission: PermissionPosition.accordee,
        position: koumassi,
      );
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(source.demandes, 0);
    });
  });

  group('Retour au premier plan', () {
    test('position de plus de 30 min : actualisée sans demande', () async {
      final source = SourcePositionFactice(
        permission: PermissionPosition.accordee,
        position: abidjan,
      );
      final l = creer(source);
      await l.verifierSansDemander();
      expect(source.recherches, 1);

      final plusTard = creer(source, heure: maintenant.add(const Duration(hours: 1)));
      await plusTard.restaurer();
      await plusTard.verifierAuRetour();
      expect(source.recherches, 2);
      expect(source.demandes, 0);
    });

    test('après autorisation dans les réglages : la position arrive', () async {
      final source = SourcePositionFactice(reponseDemande: PermissionPosition.refuseeDefinitivement);
      final l = creer(source);
      await l.demanderEtLocaliser();
      expect(l.etat, EtatLocalisation.refuseeDefinitivement);

      source
        ..permission = PermissionPosition.accordee
        ..position = abidjan;
      await l.verifierAuRetour();
      expect(l.etat, EtatLocalisation.disponible);
    });
  });

  test('réinitialiser (données effacées) : retour à « jamais demandée »', () async {
    final l = creer(SourcePositionFactice(position: abidjan));
    await l.demanderEtLocaliser();
    l.reinitialiser();
    expect(l.position, isNull);
    expect(l.etat, EtatLocalisation.jamaisDemandee);
  });
}
