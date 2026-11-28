import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/coeur/theme/theme.dart';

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
}
