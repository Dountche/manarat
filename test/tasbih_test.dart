import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/modules/dua/services/service_tasbih.dart';

void main() {
  late BaseDonnees bd;
  var maintenant = DateTime(2026, 12, 18, 10);

  Future<ServiceTasbih> ouvrir() async {
    final s = ServiceTasbih(bd, horloge: () => maintenant, delaiEcriture: const Duration(milliseconds: 10));
    await s.charger();
    return s;
  }

  setUp(() {
    bd = BaseDonnees.pourTest(NativeDatabase.memory());
    maintenant = DateTime(2026, 12, 18, 10);
  });
  tearDown(() => bd.close());

  test('incrément, objectif atteint et tours', () async {
    final s = await ouvrir();
    expect(s.objectif, 33);
    var atteint = false;
    for (var i = 0; i < 33; i++) {
      atteint = s.compter();
    }
    expect(atteint, isTrue);
    expect(s.compteur, 33);
    expect(s.tours, 1);
    expect(s.compter(), isFalse);
    expect(s.compteur, 34);
    for (var i = 0; i < 32; i++) {
      s.compter();
    }
    expect(s.objectifAtteint, isTrue);
    expect(s.tours, 2);
    expect(s.aujourdhui, 66);
  });

  test('sans objectif : pas de tours', () async {
    final s = await ouvrir();
    s.choisirObjectif(null);
    for (var i = 0; i < 40; i++) {
      s.compter();
    }
    expect(s.tours, 0);
    expect(s.objectifAtteint, isFalse);
  });

  test('annulation et remise à zéro', () async {
    final s = await ouvrir();
    s
      ..compter()
      ..compter()
      ..compter()
      ..annuler();
    expect(s.compteur, 2);
    expect(s.aujourdhui, 2);
    s.remettreAZero();
    expect(s.compteur, 0);
    // Le journal garde ce qui a été compté.
    expect(s.aujourdhui, 2);
    s.annuler();
    expect(s.compteur, 0);
  });

  test('persistance après redémarrage simulé', () async {
    final s = await ouvrir();
    s.choisirObjectif(99);
    for (var i = 0; i < 17; i++) {
      s.compter();
    }
    s.changerVibration(false);
    await s.enregistrer();
    s.dispose();

    final relu = await ouvrir();
    expect(relu.compteur, 17);
    expect(relu.objectif, 99);
    expect(relu.vibration, isFalse);
    expect(relu.aujourdhui, 17);
    expect(relu.total, 17);
  });

  test('écritures groupées : une ligne par jour et par phrase', () async {
    final s = await ouvrir();
    for (var i = 0; i < 50; i++) {
      s.compter();
    }
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final lignes = await bd.select(bd.journalTasbih).get();
    expect(lignes, hasLength(1));
    expect(lignes.single.nombre, 50);
  });

  test('changement de jour et agrégation journalière', () async {
    final s = await ouvrir();
    for (var i = 0; i < 10; i++) {
      s.compter();
    }
    maintenant = DateTime(2026, 12, 19, 0, 5);
    for (var i = 0; i < 4; i++) {
      s.compter();
    }
    expect(s.aujourdhui, 4);
    expect(s.total, 14);
    await s.choisirPhrase('alhamdulillah');
    for (var i = 0; i < 6; i++) {
      s.compter();
    }
    final parJour = await s.totauxParJour(DateTime(2026, 12, 18), DateTime(2026, 12, 20));
    expect(parJour, {DateTime(2026, 12, 18): 10, DateTime(2026, 12, 19): 10});
  });

  test('annuler après minuit retire le comptage du bon jour', () async {
    final s = await ouvrir();
    s
      ..compter()
      ..compter();
    maintenant = DateTime(2026, 12, 19, 0, 1);
    s.annuler();
    await s.enregistrer();
    final lignes = await bd.select(bd.journalTasbih).get();
    expect(lignes.single.date, DateTime(2026, 12, 18));
    expect(lignes.single.nombre, 1);
  });

  test('contenu : exactement les 5 phrases de la liste, en brouillon', () {
    final json = File('assets/content/tasbih.json').readAsStringSync();
    final phrases = lirePhrasesTasbih(json);
    expect(phrases.map((p) => p.id), [
      'subhanallah',
      'alhamdulillah',
      'allahu_akbar',
      'la_ilaha_illallah',
      'istighfar',
    ]);
    expect(phrases.first.arabe, 'سُبْحَانَ اللَّهِ');
    expect(phrases.first.francais, 'Gloire à Allah');
    expect(RegExp('"status": "brouillon"').allMatches(json), hasLength(5));
  });

  test('migration v2 → v3 : données gardées, table tasbih créée', () async {
    final dossier = Directory.systemTemp.createTempSync('manarat_migration');
    final fichier = File('${dossier.path}${Platform.pathSeparator}bd.sqlite');
    // Base v2 telle qu'installée sur le téléphone.
    final ancienne = BaseDonnees.pourTest(NativeDatabase(fichier));
    await ancienne.into(ancienne.journalJeunes).insert(
          JournalJeunesCompanion.insert(date: DateTime(2026, 12, 1), type: 'ramadan'),
        );
    await ancienne.into(ancienne.reglages).insert(ReglagesCompanion.insert(cle: 'prenom', valeur: 'Kader'));
    await ancienne.customStatement('DROP TABLE journal_tasbih');
    await ancienne.customStatement('PRAGMA user_version = 2');
    await ancienne.close();

    final nouvelle = BaseDonnees.pourTest(NativeDatabase(fichier));
    expect(await nouvelle.select(nouvelle.journalJeunes).get(), hasLength(1));
    expect((await nouvelle.select(nouvelle.reglages).get()).single.valeur, 'Kader');
    await nouvelle.into(nouvelle.journalTasbih).insert(
          JournalTasbihCompanion.insert(date: DateTime(2026, 12, 18), phraseId: 'istighfar', nombre: const Value(3)),
        );
    expect(await nouvelle.select(nouvelle.journalTasbih).get(), hasLength(1));
    await nouvelle.close();
    dossier.deleteSync(recursive: true);
  });
}
