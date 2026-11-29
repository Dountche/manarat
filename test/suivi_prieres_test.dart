import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

void main() {
  late BaseDonnees bd;
  late DepotSuivi depot;

  setUp(() {
    bd = BaseDonnees.pourTest(NativeDatabase.memory());
    depot = DepotSuivi(bd);
  });

  tearDown(() => bd.close());

  group('Suivi prières — navigation jour', () {
    test('basculerPriere enregistre une prière pour un jour donné', () async {
      final jour = DateTime(2026, 11, 29);
      await depot.basculerPriere(jour, 'fajr');
      final prieres = await depot.prieresParJour(jour);
      expect(prieres['fajr'], isTrue);
    });

    test('basculerPriere désenregistre une prière cochée', () async {
      final jour = DateTime(2026, 11, 29);
      await depot.basculerPriere(jour, 'fajr');
      await depot.basculerPriere(jour, 'fajr');
      final prieres = await depot.prieresParJour(jour);
      expect(prieres['fajr'], isNull);
    });

    test('prières de jours différents sont indépendantes', () async {
      final hier = DateTime(2026, 11, 28);
      final aujourdhui = DateTime(2026, 11, 29);
      await depot.basculerPriere(hier, 'fajr');
      await depot.basculerPriere(aujourdhui, 'dhuhr');

      final prieresHier = await depot.prieresParJour(hier);
      final prieresAuj = await depot.prieresParJour(aujourdhui);

      expect(prieresHier['fajr'], isTrue);
      expect(prieresHier['dhuhr'], isNull);
      expect(prieresAuj['dhuhr'], isTrue);
      expect(prieresAuj['fajr'], isNull);
    });
  });

  group('Série de prières', () {
    test('série = 0 si aucune prière', () async {
      final serie = await depot.serieActuelle();
      expect(serie, 0);
    });

    test('série = 1 si 5/5 prières aujourd\'hui', () async {
      final aujourdhui = DateTime.now();
      final jour = DateTime(aujourdhui.year, aujourdhui.month, aujourdhui.day);
      for (final cle in ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha']) {
        await depot.basculerPriere(jour, cle);
      }
      final serie = await depot.serieActuelle();
      expect(serie, 1);
    });
  });

  group('Effacement des données', () {
    test('effacerToutesDonnees supprime prières, jeûnes et réglages', () async {
      final jour = DateTime(2026, 11, 29);
      await depot.basculerPriere(jour, 'fajr');
      await depot.basculerPriere(jour, 'dhuhr');
      await depot.basculerJeune(jour, 'ramadan');

      await bd.into(bd.reglages).insert(
        ReglagesCompanion.insert(cle: 'test_cle', valeur: 'test_valeur'),
      );

      await depot.effacerToutesDonnees();

      final prieres = await depot.prieresParJour(jour);
      expect(prieres, isEmpty);

      final jeunes = await depot.joursJeuneParMois(2026, 11);
      expect(jeunes, isEmpty);

      final reglagesResult = await bd.select(bd.reglages).get();
      expect(reglagesResult, isEmpty);
    });
  });
}
