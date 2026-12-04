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

  group('Série : la journée en cours ne casse pas la série', () {
    Future<void> jourComplet(DateTime jour) async {
      for (final cle in ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha']) {
        await depot.basculerPriere(jour, cle);
      }
    }

    test('hier 5/5, aujourd\'hui 2/5 en cours → série 1', () async {
      final aujourdhui = DateTime(2026, 12, 10);
      await jourComplet(DateTime(2026, 12, 9));
      await depot.basculerPriere(aujourdhui, 'fajr');
      await depot.basculerPriere(aujourdhui, 'dhuhr');
      expect(await depot.serieActuelle(aujourdhui: aujourdhui), 1);
    });

    test('3 jours complets d\'affilée, aujourd\'hui inclus → 3', () async {
      final aujourdhui = DateTime(2026, 12, 10);
      for (var j = 8; j <= 10; j++) {
        await jourComplet(DateTime(2026, 12, j));
      }
      expect(await depot.serieActuelle(aujourdhui: aujourdhui), 3);
    });

    test('un trou casse la série', () async {
      final aujourdhui = DateTime(2026, 12, 10);
      await jourComplet(DateTime(2026, 12, 7));
      await jourComplet(DateTime(2026, 12, 9));
      expect(await depot.serieActuelle(aujourdhui: aujourdhui), 1);
    });

    test('à cheval sur deux mois', () async {
      await jourComplet(DateTime(2026, 11, 30));
      await jourComplet(DateTime(2026, 12, 1));
      expect(await depot.serieActuelle(aujourdhui: DateTime(2026, 12, 1)), 2);
    });
  });

  test('l\'instant de validation est enregistré', () async {
    final instant = DateTime(2026, 11, 29, 13, 5);
    final depotHorloge = DepotSuivi(bd, horloge: () => instant);
    await depotHorloge.basculerPriere(DateTime(2026, 11, 29), 'dhuhr');
    final ligne = await bd.select(bd.journalPrieres).getSingle();
    expect(ligne.valideeA, instant);
  });

  test('comptage des prières sur une période qui chevauche deux mois', () async {
    await depot.basculerPriere(DateTime(2026, 11, 30), 'fajr');
    await depot.basculerPriere(DateTime(2026, 12, 1), 'fajr');
    await depot.basculerPriere(DateTime(2026, 12, 1), 'asr');
    final comptes = await depot.compteurPrieresEntre(
      DateTime(2026, 11, 25),
      DateTime(2026, 12, 5),
    );
    expect(comptes[DateTime(2026, 11, 30)], 1);
    expect(comptes[DateTime(2026, 12, 1)], 2);
  });

  group('Jeûne : un seul type par jour', () {
    test('definirJeune remplace le type, null supprime', () async {
      final jour = DateTime(2026, 12, 3);
      await depot.definirJeune(jour, 'surerogatoire');
      await depot.definirJeune(jour, 'rattrapage');
      var jeunes = await depot.jeunesEntre(jour, DateTime(2026, 12, 4));
      expect(jeunes, {jour: 'rattrapage'});

      await depot.definirJeune(jour, null);
      jeunes = await depot.jeunesEntre(jour, DateTime(2026, 12, 4));
      expect(jeunes, isEmpty);
    });
  });

  group('Jours de Ramadan avec décalage', () {
    final ramadan = DepotSuivi.infoRamadanAnnee(1448, 0);

    test('1er jour calculé : Ramadan sans décalage, pas avec +1', () {
      expect(DepotSuivi.estJourRamadan(ramadan.debut, 0), isTrue);
      expect(DepotSuivi.estJourRamadan(ramadan.debut, 1), isFalse);
    });

    test('veille du 1er jour calculé : Ramadan avec -1 seulement', () {
      final veille = DateTime(ramadan.debut.year, ramadan.debut.month, ramadan.debut.day - 1);
      expect(DepotSuivi.estJourRamadan(veille, 0), isFalse);
      expect(DepotSuivi.estJourRamadan(veille, -1), isTrue);
    });

    test('lendemain du dernier jour calculé : Ramadan avec +1 seulement', () {
      final apres = ramadan.fin;
      expect(DepotSuivi.estJourRamadan(apres, 0), isFalse);
      expect(DepotSuivi.estJourRamadan(apres, 1), isTrue);
    });

    test('décalage -1 : le premier jour réel donne le Ramadan de l\'année, pas le précédent', () {
      final veille = DateTime(ramadan.debut.year, ramadan.debut.month, ramadan.debut.day - 1);
      final info = DepotSuivi.infoRamadan(veille, -1);
      expect(info.debut, veille);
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
