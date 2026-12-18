import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/modules/profil/ecrans/profil.dart';
import 'package:manarat/modules/profil/services/export_donnees.dart';

import 'outils/source_position_factice.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BaseDonnees base;

  setUp(() async {
    base = BaseDonnees.pourTest(NativeDatabase.memory());
    for (final (cle, valeur) in [
      ('position_lat', '5.29213'),
      ('position_lon', '-3.94512'),
      ('position_mode', 'manuel'),
      ('position_lieu', "Koumassi|Abidjan|Côte d'Ivoire"),
      ('prenom', 'Awa'),
      ('theme', 'sombre'),
      ('date_premier_lancement', '2025-01-01T00:00:00.000'),
    ]) {
      await base.into(base.reglages).insert(ReglagesCompanion.insert(cle: cle, valeur: valeur));
    }
    await base.into(base.journalPrieres).insert(JournalPrieresCompanion.insert(
          date: DateTime(2026, 12, 15),
          clePriere: 'fajr',
          accomplie: const Value(true),
          valideeA: Value(DateTime(2026, 12, 15, 5, 10)),
        ));
    await base.into(base.journalTasbih).insert(
          JournalTasbihCompanion.insert(date: DateTime(2026, 12, 15), phraseId: 'istighfar', nombre: const Value(33)),
        );
    await base
        .into(base.journalJeunes)
        .insert(JournalJeunesCompanion.insert(date: DateTime(2026, 12, 14), type: 'surerogatoire'));
  });

  test('export : format, contenu et aucune position', () async {
    final export = await construireExport(
      bd: base,
      versionApp: '1.0.0+1',
      maintenant: DateTime(2026, 12, 16, 20, 30),
    );
    final json = exportEnJson(export);
    final relu = jsonDecode(json) as Map<String, Object?>;

    expect(relu['version_export'], versionExport);
    expect(relu['date_export'], '2026-12-16T20:30:00.000');
    expect(relu['version_app'], '1.0.0+1');
    expect(relu['journal_prieres'], [
      {'date': '2026-12-15', 'priere': 'fajr', 'accomplie': true, 'validee_a': '2026-12-15T05:10:00.000'},
    ]);
    expect(relu['journal_jeunes'], [
      {'date': '2026-12-14', 'type': 'surerogatoire'},
    ]);
    expect(relu['journal_tasbih'], [
      {'date': '2026-12-15', 'phrase': 'istighfar', 'nombre': 33},
    ]);
    final reglages = relu['reglages']! as Map<String, Object?>;
    expect(reglages['prenom'], 'Awa');
    expect(reglages['theme'], 'sombre');
    expect(reglages.keys.where((k) => k.startsWith('position_')), isEmpty);
    expect(json, isNot(contains('5.29')));
    expect(json, isNot(contains('Koumassi')));
    // JSON lisible : indenté.
    expect(json, contains('\n  "version_export": 1'));
    expect(nomFichierExport(DateTime(2026, 12, 16)), 'manarat-export-2026-12-16.json');
  });

  test('effacement : journaux, réglages, prénom, position ; premier lancement remis à aujourd\'hui', () async {
    await ouvrirServices(
      bdTest: base,
      sourcePosition: SourcePositionFactice(),
      langueSysteme: () => 'fr',
    );
    expect(reglages.prenom, 'Awa');
    expect(localisation.position, isNotNull);

    await effacerDonneesLocales();

    expect(await base.select(base.journalPrieres).get(), isEmpty);
    expect(await base.select(base.journalJeunes).get(), isEmpty);
    expect(await base.select(base.journalTasbih).get(), isEmpty);
    expect(serviceTasbih.total, 0);
    expect(reglages.prenom, '');
    expect(localisation.position, isNull);
    final n = DateTime.now();
    expect(reglages.datePremierLancement, DateTime(n.year, n.month, n.day));
    expect(serviceNotifications.planning, isEmpty);

    serviceWidgets.dispose();
    serviceHoraires.dispose();
    localisation.dispose();
  });

  tearDown(() => base.close());
}
