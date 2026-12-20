import 'dart:convert';
import 'dart:ui' show Locale;

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/widgets/services/service_widgets.dart';

import 'outils/source_position_factice.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await initializeDateFormatting('fr');
    await initializeDateFormatting('ar');
  });

  final calcul = CalculPriere();
  final jour = DateTime(2026, 12, 16);
  ResultatHoraires horaires(DateTime d) =>
      calcul.calculer(latitude: 5.292, longitude: -3.945, date: d);

  group('construireDonneesWidgets', () {
    Map<String, Object?> construire({
      String langue = 'fr',
      bool maghrib = false,
      bool avecPosition = true,
    }) =>
        construireDonneesWidgets(
          s: lookupS(Locale(langue)),
          changeAuMaghrib: maghrib,
          lieu: avecPosition ? 'Koumassi' : null,
          jours: [
            JourWidget(
              date: jour,
              horaires: avecPosition ? horaires(jour) : null,
              prieresFaites: const {'fajr': true, 'asr': true},
              jeune: 'ramadan',
            ),
            JourWidget(date: DateTime(2026, 12, 17), prieresFaites: const {}),
          ],
        );

    test('5 prières traduites, avec état du suivi', () {
      final d = construire();
      final premier = (d['jours']! as List).first as Map<String, Object?>;
      final prieres = (premier['prieres']! as List).cast<Map<String, Object?>>();
      expect(prieres.map((p) => p['cle']), ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha']);
      expect(prieres.map((p) => p['faite']), [true, false, true, false, false]);
      expect(prieres.first['heure'], matches(RegExp(r'^\d\d:\d\d$')));
      expect(prieres.first['description'], 'Soubh : accomplie');
      expect(prieres.first['abrev'], 'F');
      expect(prieres.first['abrevSuivi'], 'S');
      expect(premier['date'], '2026-12-16');
      expect(premier['jeune'], 'Ramadan');
      expect(premier['hijriArabe'], isNotEmpty);
    });

    test('date hégirienne du soir seulement si elle change au Maghrib', () {
      Map<String, Object?> premier(bool maghrib) =>
          (construire(maghrib: maghrib)['jours']! as List).first as Map<String, Object?>;
      expect(premier(false)['hijriSoir'], isNull);
      expect(premier(false)['maghrib'], isNull);
      expect(premier(true)['hijriSoir'], isNot(premier(true)['hijri']));
      expect(premier(true)['maghrib'], horaires(jour).maghrib.millisecondsSinceEpoch);
    });

    test('arabe : sens RTL et pas de doublon du mois arabe', () {
      final d = construire(langue: 'ar');
      expect(d['rtl'], isTrue);
      expect(((d['jours']! as List).first as Map)['hijriArabe'], isNull);
    });

    test('sans position : aucun horaire, aucune coordonnée transmise', () {
      final d = construire(avecPosition: false);
      expect(((d['jours']! as List).first as Map)['prieres'], isEmpty);
      final json = jsonEncode(construire());
      // Seul le nom du lieu part vers le widget, jamais les coordonnées.
      expect(json, isNot(contains('5.292')));
      expect(json, isNot(contains('-3.945')));
    });
  });

  test('le service envoie aux widgets, puis à chaque changement du suivi', () async {
    final envois = <Map<String, Object?>>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('manarat/widgets'),
      (appel) async {
        if (appel.method == 'mettreAJour') {
          envois.add(jsonDecode(appel.arguments as String) as Map<String, Object?>);
        }
        return null;
      },
    );
    final base = BaseDonnees.pourTest(NativeDatabase.memory());
    for (final (cle, valeur) in [
      ('position_lat', '5.292'),
      ('position_lon', '-3.945'),
      ('position_mode', 'manuel'),
      ('position_lieu', "Koumassi|Abidjan|Côte d'Ivoire"),
    ]) {
      await base.into(base.reglages).insert(ReglagesCompanion.insert(cle: cle, valeur: valeur));
    }
    await ouvrirServices(
      bdTest: base,
      sourcePosition: SourcePositionFactice(),
      langueSysteme: () => 'fr',
    );
    await Future<void>.delayed(const Duration(milliseconds: 900));
    expect(envois, hasLength(1));
    final jours = envois.last['jours']! as List;
    expect(jours, hasLength(joursWidgets));
    expect(envois.last['lieu'], 'Koumassi, Abidjan');

    await depotSuivi.basculerPriere(DateTime.now(), 'fajr');
    await Future<void>.delayed(const Duration(milliseconds: 900));
    expect(envois, hasLength(2));
    final prieres = ((envois.last['jours']! as List).first as Map)['prieres'] as List;
    expect((prieres.first as Map)['faite'], isTrue);

    // Calendrier : mois en cours puis suivant, aujourd'hui avec 1 prière.
    final calendriers = (envois.last['calendriers']! as List).cast<Map<String, Object?>>();
    expect(calendriers, hasLength(7));
    final aujourdhui = DateTime.now();
    final iso =
        '${aujourdhui.year}-${aujourdhui.month.toString().padLeft(2, '0')}-${aujourdhui.day.toString().padLeft(2, '0')}';
    // Le mois en cours est au milieu : trois avant, trois après.
    final cases = (calendriers[3]['cases']! as List).cast<Map<String, Object?>>();
    final caseDuJour = cases.singleWhere((c) => c['date'] == iso);
    expect(caseDuJour['prieres'], 1);
    expect(caseDuJour['aujourdhui'], isTrue);
    expect(calendriers.first['entetes'], hasLength(7));
    expect(calendriers.first['debut'], inInclusiveRange(0, 6));
    expect(calendriers[3]['periode'], contains('–'));
    expect(caseDuJour['hijri'], contains('${caseDuJour['numero']} '));
    expect(caseDuJour['gregorien'], isNotEmpty);

    // Actions faites dans le widget, appli fermée : inscrites au retour.
    final hier = DateTime(aujourdhui.year, aujourdhui.month, aujourdhui.day - 1);
    final isoHier =
        '${hier.year}-${hier.month.toString().padLeft(2, '0')}-${hier.day.toString().padLeft(2, '0')}';
    await appliquerActionsWidget(jsonEncode([
      {'type': 'priere', 'date': isoHier, 'cle': 'asr', 'valeur': true},
      {'type': 'priere', 'date': isoHier, 'cle': 'asr', 'valeur': true},
      {'type': 'jeune', 'date': isoHier, 'valeur': 'surerogatoire'},
      {'type': 'priere', 'date': isoHier, 'cle': 'inconnue', 'valeur': true},
    ]));
    expect((await depotSuivi.prieresParJour(hier))['asr'], isTrue);
    expect((await depotSuivi.jeunesEntre(hier, aujourdhui)).values, ['surerogatoire']);
    await appliquerActionsWidget(jsonEncode([
      {'type': 'priere', 'date': isoHier, 'cle': 'asr', 'valeur': false},
      {'type': 'jeune', 'date': isoHier, 'valeur': null},
    ]));
    expect((await depotSuivi.prieresParJour(hier))['asr'] ?? false, isFalse);
    expect(await depotSuivi.jeunesEntre(hier, aujourdhui), isEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    final avant = envois.length;

    // Même contenu : rien n'est renvoyé.
    await reglages.changerLangue('fr');
    await Future<void>.delayed(const Duration(milliseconds: 900));
    expect(envois, hasLength(avant));

    serviceWidgets.dispose();
    serviceHoraires.dispose();
    localisation.dispose();
    await base.close();
  });
}
