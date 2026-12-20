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

  test('série par défaut : 3 phrases × 33, bip puis passage au suivant', () async {
    final s = await ouvrir();
    expect(s.serie, serieParDefaut);
    expect(s.phraseId, 'subhanallah');
    var r = ToucherTasbih.compte;
    for (var i = 0; i < 33; i++) {
      r = s.toucher();
    }
    expect(r, ToucherTasbih.objectifAtteint);
    expect(s.objectifAtteint, isTrue);
    expect(s.compteur, 33);
    // Le toucher suivant ne compte pas : il passe à la phrase suivante.
    expect(s.toucher(), ToucherTasbih.etapeSuivante);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(s.etape, 1);
    expect(s.phraseId, 'alhamdulillah');
    expect(s.compteur, 0);
    expect(s.objectifAtteint, isFalse);
    for (var i = 0; i < 33; i++) {
      s.toucher();
    }
    s.toucher();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    for (var i = 0; i < 33; i++) {
      s.toucher();
    }
    expect(s.toucher(), ToucherTasbih.serieTerminee);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(s.etape, 0);
    expect(s.seriesTerminees, 1);
    await s.enregistrer();
    final lignes = await bd.select(bd.journalTasbih).get();
    expect({for (final l in lignes) l.phraseId: l.nombre}, {
      'subhanallah': 33,
      'alhamdulillah': 33,
      'allahu_akbar': 33,
    });
  });

  test("objectif changé en cours de route : étape courante et suivantes", () async {
    final s = await ouvrir();
    for (var i = 0; i < 33; i++) {
      s.toucher();
    }
    s.toucher();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    s.choisirObjectif(99);
    expect(s.serie.map((e) => e.objectif), [33, 99, 99]);
  });

  test('33 atteint puis objectif passé à 99 : le 99e déclenche encore le signal', () async {
    final s = await ouvrir();
    for (var i = 0; i < 33; i++) {
      s.toucher();
    }
    expect(s.objectifAtteint, isTrue);
    expect(s.choisirObjectif(99), isFalse);
    expect(s.objectifAtteint, isFalse);
    var r = ToucherTasbih.compte;
    for (var i = 0; i < 66; i++) {
      r = s.toucher();
    }
    expect(s.compteur, 99);
    expect(r, ToucherTasbih.objectifAtteint);
    // Objectif abaissé sous le compteur : atteint aussitôt, signalé.
    await s.allerA(1);
    for (var i = 0; i < 40; i++) {
      s.toucher();
    }
    expect(s.choisirObjectif(33), isTrue);
    expect(s.objectifAtteint, isTrue);
  });

  test('libre : jamais doré ; défilement manuel', () async {
    final s = await ouvrir();
    s.choisirObjectif(null);
    for (var i = 0; i < 40; i++) {
      expect(s.toucher(), ToucherTasbih.compte);
    }
    expect(s.objectifAtteint, isFalse);
    await s.allerA(2);
    expect(s.phraseId, 'allahu_akbar');
    expect(s.compteur, 0);
    await s.allerA(0);
    expect(s.aujourdhui, 40);
  });

  test('nouvelle série choisie dans la feuille', () async {
    final s = await ouvrir();
    s.choisirObjectif(99);
    await s.definirSerie(['istighfar', 'subhanallah']);
    expect(s.serie, const [EtapeTasbih('istighfar', 99), EtapeTasbih('subhanallah', 99)]);
    expect(s.etape, 0);
  });

  test("ancien format (une phrase) : compteur et objectif gardés", () async {
    for (final (c, v) in [('tasbih_compteur', '12'), ('tasbih_objectif', '99'), ('tasbih_phrase', 'alhamdulillah')]) {
      await bd.into(bd.reglages).insert(ReglagesCompanion.insert(cle: c, valeur: v));
    }
    final s = await ouvrir();
    expect(s.compteur, 12);
    expect(s.phraseId, 'alhamdulillah');
    expect(s.etape, 1);
    expect(s.serie.map((e) => e.objectif), [99, 99, 99]);
  });

  test('annulation et remise à zéro', () async {
    final s = await ouvrir();
    s
      ..toucher()
      ..toucher()
      ..toucher()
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
      s.toucher();
    }
    await s.allerA(1);
    for (var i = 0; i < 17; i++) {
      s.toucher();
    }
    s.changerVibration(false);
    s.changerSon(false);
    await s.enregistrer();
    s.dispose();

    final relu = await ouvrir();
    expect(relu.compteur, 17);
    expect(relu.etape, 1);
    expect(relu.objectif, 99);
    expect(relu.vibration, isFalse);
    expect(relu.son, isFalse);
    expect(relu.aujourdhui, 17);
    expect(relu.total, 17);
  });

  test('écritures groupées : une ligne par jour et par phrase', () async {
    final s = await ouvrir();
    s.choisirObjectif(null);
    for (var i = 0; i < 50; i++) {
      s.toucher();
    }
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final lignes = await bd.select(bd.journalTasbih).get();
    expect(lignes, hasLength(1));
    expect(lignes.single.nombre, 50);
  });

  test('changement de jour et agrégation journalière', () async {
    final s = await ouvrir();
    s.choisirObjectif(null);
    for (var i = 0; i < 10; i++) {
      s.toucher();
    }
    maintenant = DateTime(2026, 12, 19, 0, 5);
    for (var i = 0; i < 4; i++) {
      s.toucher();
    }
    expect(s.aujourdhui, 4);
    expect(s.total, 14);
    await s.allerA(1);
    for (var i = 0; i < 6; i++) {
      s.toucher();
    }
    final parJour = await s.totauxParJour(DateTime(2026, 12, 18), DateTime(2026, 12, 20));
    expect(parJour, {DateTime(2026, 12, 18): 10, DateTime(2026, 12, 19): 10});
  });

  test('annuler après minuit retire le comptage du bon jour', () async {
    final s = await ouvrir();
    s
      ..toucher()
      ..toucher();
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
