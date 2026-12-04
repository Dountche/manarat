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

  test('La langue par défaut est fr', () {
    expect(depot.langue, 'fr');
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

  test('L\'échelle de texte persiste', () async {
    await depot.changerEchelleTexte(1.2);
    expect(depot.echelleTexte, 1.2);

    final depot2 = DepotReglages(bdTest);
    await depot2.charger();
    expect(depot2.echelleTexte, 1.2);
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
}
