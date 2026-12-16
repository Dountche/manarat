import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

void main() {
  late BaseDonnees bdTest;
  late DepotReglages depot;

  setUp(() async {
    bdTest = BaseDonnees.pourTest(NativeDatabase.memory());
    depot = DepotReglages(bdTest);
    await depot.charger();
  });

  tearDown(() async {
    await bdTest.close();
  });

  test('Le thème par défaut est système', () {
    expect(depot.theme, ChoixTheme.systeme);
  });

  group('Langue par défaut = langue du téléphone si prise en charge', () {
    Future<String> langueAuDemarrage(String telephone) async {
      final d = DepotReglages(bdTest, langueSysteme: () => telephone);
      await d.charger();
      return d.langue;
    }

    test('téléphone en anglais → en', () async => expect(await langueAuDemarrage('en'), 'en'));
    test('téléphone en arabe → ar', () async => expect(await langueAuDemarrage('ar'), 'ar'));
    test('téléphone en espagnol → fr', () async => expect(await langueAuDemarrage('es'), 'fr'));

    test('un choix enregistré l\'emporte sur le téléphone', () async {
      await depot.changerLangue('fr');
      expect(await langueAuDemarrage('en'), 'fr');
    });
  });

  test('Changer le thème persiste et se relit', () async {
    await depot.changerTheme(ChoixTheme.sombre);
    expect(depot.theme, ChoixTheme.sombre);

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.theme, ChoixTheme.sombre);
  });

  test('Changer la langue persiste et se relit', () async {
    await depot.changerLangue('ar');
    expect(depot.langue, 'ar');

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.langue, 'ar');
  });

  test('La taille du texte par défaut est normale (1,0)', () {
    expect(depot.echelleTexte, 1.0);
  });

  test('La taille du texte persiste', () async {
    await depot.changerEchelleTexte(1.3);
    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.echelleTexte, 1.3);
  });

  test('Une ancienne valeur du curseur revient au pas le plus proche, jamais sous 1,0', () async {
    expect(DepotReglages.echelleProche(0.8), 1.0);
    expect(DepotReglages.echelleProche(1.2), 1.15);
    expect(DepotReglages.echelleProche(1.4), 1.3);
    await depot.changerEchelleTexte(0.9);
    expect(depot.echelleTexte, 1.0);
  });

  test('Le contraste élevé persiste', () async {
    await depot.changerContrasteEleve(true);
    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.contrasteEleve, isTrue);
  });

  test('La méthode de calcul par défaut est ligue islamique', () {
    expect(depot.methodeCalcul, MethodeCalcul.ligueIslamiqueMondiale);
  });

  test('Changer la méthode de calcul persiste', () async {
    await depot.changerMethodeCalcul(MethodeCalcul.egypte);
    expect(depot.methodeCalcul, MethodeCalcul.egypte);

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.methodeCalcul, MethodeCalcul.egypte);
  });

  test('L\'école Asr par défaut est standard', () {
    expect(depot.ecoleAsr, EcoleAsr.standard);
  });

  test('Changer l\'école Asr persiste', () async {
    await depot.changerEcoleAsr(EcoleAsr.hanafi);
    expect(depot.ecoleAsr, EcoleAsr.hanafi);

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.ecoleAsr, EcoleAsr.hanafi);
  });

  test('Le rappel avant par défaut est 0', () {
    expect(depot.rappelAvantMinutes, 0);
  });

  test('Changer le rappel avant persiste', () async {
    await depot.changerRappelAvant(15);
    expect(depot.rappelAvantMinutes, 15);

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.rappelAvantMinutes, 15);
  });

  test('Notifications par prière activées par défaut', () {
    expect(depot.notifPriere('fajr'), true);
    expect(depot.notifPriere('isha'), true);
  });

  test('Désactiver une notification de prière persiste', () async {
    await depot.changerNotifPriere('fajr', false);
    expect(depot.notifPriere('fajr'), false);
    expect(depot.notifPriere('dhuhr'), true);

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.notifPriere('fajr'), false);
    expect(depot2.notifPriere('dhuhr'), true);
  });

  group('Prénom local', () {
    test('vide par défaut', () => expect(depot.prenom, ''));

    test('nettoyé, limité et mémorisé', () async {
      await depot.changerPrenom('  Awa   Marie ');
      expect(depot.prenom, 'Awa Marie');
      await depot.changerPrenom('x' * 60);
      expect(depot.prenom.length, DepotReglages.longueurMaxPrenom);
      await depot.changerPrenom('Kader');
      final relu = DepotReglages(bdTest);
      await relu.charger();
      expect(relu.prenom, 'Kader');
    });
  });
}
