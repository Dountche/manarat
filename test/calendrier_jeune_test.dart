import 'package:flutter_test/flutter_test.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:drift/native.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

void main() {
  group('HijriCalendar — getDaysInMonth robuste', () {
    test('Muharram 1446 a 29 ou 30 jours', () {
      final hijri = HijriCalendar();
      final jours = hijri.getDaysInMonth(1446, 1);
      expect(jours, inInclusiveRange(29, 30));
    });

    test('Ramadan 1446 a 29 ou 30 jours', () {
      final hijri = HijriCalendar();
      final jours = hijri.getDaysInMonth(1446, 9);
      expect(jours, inInclusiveRange(29, 30));
    });

    test('Dhul Hijjah 1445 a 29 ou 30 jours', () {
      final hijri = HijriCalendar();
      final jours = hijri.getDaysInMonth(1445, 12);
      expect(jours, inInclusiveRange(29, 30));
    });

    test('passage année : mois 12 → mois 1 année suivante', () {
      final hijri = HijriCalendar();
      final joursDhulHijjah = hijri.getDaysInMonth(1445, 12);
      final joursMuharram = hijri.getDaysInMonth(1446, 1);
      expect(joursDhulHijjah, inInclusiveRange(29, 30));
      expect(joursMuharram, inInclusiveRange(29, 30));
    });

    test('fromDate ne lève pas LateInitializationError', () {
      final hijri = HijriCalendar.fromDate(DateTime(2024, 7, 15));
      expect(hijri.hYear, greaterThan(1440));
      expect(hijri.hMonth, inInclusiveRange(1, 12));
      expect(hijri.lengthOfMonth, inInclusiveRange(29, 30));
    });
  });

  group('DepotSuivi — journal jeûne', () {
    late BaseDonnees bd;
    late DepotSuivi depot;

    setUp(() {
      bd = BaseDonnees.pourTest(NativeDatabase.memory());
      depot = DepotSuivi(bd);
    });

    tearDown(() async {
      await bd.close();
    });

    test('basculerJeune ajoute puis supprime', () async {
      final jour = DateTime(2024, 3, 15);
      await depot.basculerJeune(jour, 'ramadan');
      var jours = await depot.joursJeuneParMois(2024, 3);
      expect(jours, contains(DateTime(2024, 3, 15)));

      await depot.basculerJeune(jour, 'ramadan');
      jours = await depot.joursJeuneParMois(2024, 3);
      expect(jours, isEmpty);
    });

    test('joursJeuneParMois retourne les bons jours', () async {
      await depot.basculerJeune(DateTime(2024, 3, 1), 'ramadan');
      await depot.basculerJeune(DateTime(2024, 3, 10), 'ramadan');
      await depot.basculerJeune(DateTime(2024, 3, 20), 'surerogatoire');
      await depot.basculerJeune(DateTime(2024, 4, 1), 'rattrapage');

      final mars = await depot.joursJeuneParMois(2024, 3);
      expect(mars.length, 3);
      expect(mars, contains(DateTime(2024, 3, 1)));
      expect(mars, contains(DateTime(2024, 3, 10)));
      expect(mars, contains(DateTime(2024, 3, 20)));

      final avril = await depot.joursJeuneParMois(2024, 4);
      expect(avril.length, 1);
    });

    test('compteurJeuneParType compte correctement', () async {
      await depot.basculerJeune(DateTime(2024, 3, 1), 'ramadan');
      await depot.basculerJeune(DateTime(2024, 3, 2), 'ramadan');
      await depot.basculerJeune(DateTime(2024, 3, 3), 'ramadan');
      await depot.basculerJeune(DateTime(2024, 3, 15), 'surerogatoire');
      await depot.basculerJeune(DateTime(2024, 4, 5), 'rattrapage');

      final ramadan = await depot.compteurJeuneParType('ramadan');
      expect(ramadan, 3);

      final surerogatoire = await depot.compteurJeuneParType('surerogatoire');
      expect(surerogatoire, 1);

      final rattrapage = await depot.compteurJeuneParType('rattrapage');
      expect(rattrapage, 1);
    });

    test('joursJeuneParMoisAvecType distingue les types', () async {
      await depot.basculerJeune(DateTime(2024, 3, 1), 'ramadan');
      await depot.basculerJeune(DateTime(2024, 3, 15), 'surerogatoire');

      final jours = await depot.joursJeuneParMoisAvecType(2024, 3);
      expect(jours[DateTime(2024, 3, 1)], 'ramadan');
      expect(jours[DateTime(2024, 3, 15)], 'surerogatoire');
    });

    test('rattrapage = jours Ramadan non jeûnés - jours rattrapage', () async {
      // Ramadan 30 jours, 25 jeûnés
      for (var i = 1; i <= 25; i++) {
        await depot.basculerJeune(DateTime(2024, 3, i), 'ramadan');
      }
      // 2 jours rattrapés
      await depot.basculerJeune(DateTime(2024, 5, 1), 'rattrapage');
      await depot.basculerJeune(DateTime(2024, 5, 2), 'rattrapage');

      final ramadanFait = await depot.compteurJeuneParType('ramadan');
      final rattrapageFait = await depot.compteurJeuneParType('rattrapage');
      // À rattraper = 30 - ramadanFait - rattrapageFait = 30 - 25 - 2 = 3
      final aRattraper = 30 - ramadanFait - rattrapageFait;
      expect(aRattraper, 3);
    });
  });
}
