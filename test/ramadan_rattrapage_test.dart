import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

void main() {
  late BaseDonnees bd;
  late DepotSuivi depot;

  /// Info du Ramadan le plus récent par rapport à une date de référence
  /// post-Ramadan, avec décalage 0.
  late ({DateTime debut, DateTime fin, int longueur}) info;

  setUp(() {
    bd = BaseDonnees.pourTest(NativeDatabase.memory());
    depot = DepotSuivi(bd);
    info = DepotSuivi.infoRamadan(DateTime(2026, 6, 1), 0);
  });

  tearDown(() => bd.close());

  group('A. Installé 3 j avant Ramadan', () {
    test('0 avant le début', () async {
      final lancement = info.debut.subtract(const Duration(days: 3));
      final avantDebut = info.debut.subtract(const Duration(days: 1));
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: avantDebut,
          datePremierLancement: lancement,
          decalageRamadan: 0,
        ),
        0,
      );
    });

    test('7 j sans rien cocher → 7', () async {
      final lancement = info.debut.subtract(const Duration(days: 3));
      final jour7 = info.debut.add(const Duration(days: 7));
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: jour7,
          datePremierLancement: lancement,
          decalageRamadan: 0,
        ),
        7,
      );
    });

    test('2 jours jeûnés → 5', () async {
      final lancement = info.debut.subtract(const Duration(days: 3));
      final jour7 = info.debut.add(const Duration(days: 7));
      await depot.basculerJeune(info.debut, 'ramadan');
      await depot.basculerJeune(info.debut.add(const Duration(days: 1)), 'ramadan');
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: jour7,
          datePremierLancement: lancement,
          decalageRamadan: 0,
        ),
        5,
      );
    });

    test('1 rattrapage → à rattraper = 4', () async {
      final lancement = info.debut.subtract(const Duration(days: 3));
      final jour7 = info.debut.add(const Duration(days: 7));
      await depot.basculerJeune(info.debut, 'ramadan');
      await depot.basculerJeune(info.debut.add(const Duration(days: 1)), 'ramadan');
      await depot.basculerJeune(DateTime(2026, 7, 1), 'rattrapage');
      expect(
        await depot.aRattraper(
          aujourdhui: jour7,
          datePremierLancement: lancement,
          decalageRamadan: 0,
        ),
        4,
      );
    });
  });

  test('B. Installé 2 j après fin → 0', () async {
    final lancement = info.fin.add(const Duration(days: 1));
    expect(
      await depot.joursManquesRamadan(
        aujourdhui: lancement.add(const Duration(days: 10)),
        datePremierLancement: lancement,
        decalageRamadan: 0,
      ),
      0,
    );
  });

  test('C. Installé jour 10 de Ramadan : jours 1–9 ignorés', () async {
    final lancement = info.debut.add(const Duration(days: 9));
    final jour15 = info.debut.add(const Duration(days: 14));
    expect(
      await depot.joursManquesRamadan(
        aujourdhui: jour15,
        datePremierLancement: lancement,
        decalageRamadan: 0,
      ),
      5,
    );
  });

  group('D. Longueur du mois', () {
    test('longueur est 29 ou 30', () {
      expect(info.longueur, inInclusiveRange(29, 30));
    });

    test('le nombre de jours entre debut et fin correspond à longueur', () {
      final diff = info.fin.difference(info.debut).inDays;
      expect(diff, info.longueur);
    });
  });

  group('E. Jour courant non compté', () {
    test('jour courant exclu, compté le lendemain', () async {
      final lancement = info.debut;
      final jour3 = info.debut.add(const Duration(days: 2));
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: jour3,
          datePremierLancement: lancement,
          decalageRamadan: 0,
        ),
        2,
      );
      final jour4 = info.debut.add(const Duration(days: 3));
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: jour4,
          datePremierLancement: lancement,
          decalageRamadan: 0,
        ),
        3,
      );
    });
  });

  group('F. Décalage Ramadan', () {
    test('+1 décale le début d\'un jour', () async {
      final infoPlus1 = DepotSuivi.infoRamadan(DateTime(2026, 6, 1), 1);
      expect(infoPlus1.debut, info.debut.add(const Duration(days: 1)));

      final lancement = infoPlus1.debut.subtract(const Duration(days: 5));
      final jour5 = infoPlus1.debut.add(const Duration(days: 5));
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: jour5,
          datePremierLancement: lancement,
          decalageRamadan: 1,
        ),
        5,
      );
    });

    test('-1 recule le début d\'un jour', () async {
      final infoMoins1 = DepotSuivi.infoRamadan(DateTime(2026, 6, 1), -1);
      expect(infoMoins1.debut, info.debut.subtract(const Duration(days: 1)));

      final lancement = infoMoins1.debut.subtract(const Duration(days: 5));
      final jour5 = infoMoins1.debut.add(const Duration(days: 5));
      expect(
        await depot.joursManquesRamadan(
          aujourdhui: jour5,
          datePremierLancement: lancement,
          decalageRamadan: -1,
        ),
        5,
      );
    });
  });

  test('G. Plancher à 0 (plus de rattrapages que de manqués)', () async {
    final lancement = info.debut;
    final jour5 = info.debut.add(const Duration(days: 5));
    for (var i = 0; i < 10; i++) {
      await depot.basculerJeune(DateTime(2026, 7, 1 + i), 'rattrapage');
    }
    expect(
      await depot.aRattraper(
        aujourdhui: jour5,
        datePremierLancement: lancement,
        decalageRamadan: 0,
      ),
      0,
    );
  });

  test('compteurRamadanFait : 0 avant le début, correct pendant', () async {
    final avantDebut = info.debut.subtract(const Duration(days: 1));
    expect(
      await depot.compteurRamadanFait(
        aujourdhui: avantDebut,
        decalageRamadan: 0,
      ),
      0,
    );

    await depot.basculerJeune(info.debut, 'ramadan');
    await depot.basculerJeune(info.debut.add(const Duration(days: 1)), 'ramadan');
    final jour5 = info.debut.add(const Duration(days: 5));
    expect(
      await depot.compteurRamadanFait(
        aujourdhui: jour5,
        decalageRamadan: 0,
      ),
      2,
    );
  });
}
