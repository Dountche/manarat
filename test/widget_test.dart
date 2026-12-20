import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/main.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/ecrans/cadran_qibla.dart';
import 'package:manarat/modules/priere/ecrans/horaires.dart';
import 'package:manarat/modules/suivi/ecrans/suivi.dart';

import 'outils/source_position_factice.dart';

void main() {
  Future<void> demarrer(
    WidgetTester tester, {
    required SourcePositionFactice source,
    Map<String, String> reglagesInitiaux = const {},
  }) async {
    final base = BaseDonnees.pourTest(NativeDatabase.memory());
    for (final entree in reglagesInitiaux.entries) {
      await base.into(base.reglages).insert(
            ReglagesCompanion.insert(cle: entree.key, valeur: entree.value),
          );
    }
    await ouvrirServices(
      bdTest: base,
      sourcePosition: source,
      langueSysteme: () => 'fr',
    );
    await tester.pumpWidget(const AppManarat());
    await tester.pump();
  }

  Future<void> patienter(WidgetTester tester, [int fois = 6]) async {
    for (var i = 0; i < fois; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> arreter(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    serviceHoraires.dispose();
    localisation.dispose();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('Premier lancement : explication puis demande d\'autorisation', (tester) async {
    final source = SourcePositionFactice(
      position: const Coordonnees(5.35, -4.01),
    );
    await demarrer(tester, source: source);
    await patienter(tester);

    expect(find.text('Accueil'), findsWidgets);
    expect(source.demandes, 0, reason: 'aucune demande système sans explication');
    expect(find.text('Autoriser la localisation'), findsOneWidget);
    expect(find.text('Choisir une ville'), findsOneWidget);

    await tester.tap(find.text('Autoriser la localisation'));
    await patienter(tester);

    expect(source.demandes, 1);
    expect(localisation.etat, EtatLocalisation.disponible);
    expect(find.text('Autoriser la localisation'), findsNothing);
    expect(find.textContaining(' · '), findsWidgets);

    await arreter(tester);
  });

  testWidgets('Onglet Prière : horaires, Qibla, réglages ; onglet Suivi : calendrier', (tester) async {
    // Boussole simulée : téléphone orienté à 30°.
    tester.binding.defaultBinaryMessenger.setMockStreamHandler(
      const EventChannel('hemanthraj/flutter_compass'),
      MockStreamHandler.inline(onListen: (arguments, sortie) {
        sortie.success([30.0, 30.0, 15.0]);
      }),
    );
    await demarrer(
      tester,
      source: SourcePositionFactice(),
      reglagesInitiaux: {
        'position_lat': '5.35',
        'position_lon': '-4.01',
        'position_mode': 'manuel',
        'position_lieu': "Abidjan||Côte d'Ivoire",
      },
    );
    await patienter(tester);

    await tester.tap(find.text('Prière').last);
    await patienter(tester);

    expect(find.text('Horaires de prière'), findsWidgets);
    for (final priere in ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha']) {
      expect(find.text(priere), findsWidgets);
    }
    expect(find.text('--:--'), findsNothing);
    expect(find.textContaining(' dans'), findsOneWidget);

    final listeHoraires = find
        .descendant(of: find.byType(VueHoraires), matching: find.byType(Scrollable))
        .first;
    await tester.scrollUntilVisible(find.textContaining("Abidjan, Côte d'Ivoire"), 200,
        scrollable: listeHoraires);
    expect(find.textContaining("Abidjan, Côte d'Ivoire"), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Ouvrir la boussole'), 300,
        scrollable: listeHoraires);
    expect(find.text('Ouvrir la boussole'), findsOneWidget);
    await patienter(tester, 2);
    final cadran = tester.widget<CadranQibla>(find.byType(CadranQibla));
    expect(cadran.cap, closeTo(30, 0.01), reason: 'le cadran de la carte suit le téléphone');
    expect(cadran.repereFixe, isTrue);
    expect(cadran.directionQibla, closeTo(65, 1));
    await tester.scrollUntilVisible(find.text('Méthode de calcul'), 300,
        scrollable: listeHoraires);
    expect(find.text('Ligue islamique mondiale'), findsOneWidget);

    await tester.tap(find.text('Suivi'));
    await patienter(tester, 10);

    expect(find.text("Aujourd'hui"), findsWidgets);
    expect(find.text('Série'), findsOneWidget);
    expect(find.textContaining('1448'), findsWidgets);

    final listeSuivi = find
        .descendant(of: find.byType(VueSuivi), matching: find.byType(Scrollable))
        .first;
    await tester.scrollUntilVisible(find.textContaining('— Horaires de prière'), 200,
        scrollable: listeSuivi);
    // A, I : boutons de prière ; S, D et M existent aussi comme jours de la semaine.
    for (final lettre in ['A', 'I']) {
      expect(find.text(lettre), findsOneWidget);
    }
    // Le suivi note la prière Soubh, pas le temps Fajr.
    expect(find.text('F'), findsNothing);
    await tester.scrollUntilVisible(find.text('Appuyer pour marquer le jeûne'), 200,
        scrollable: listeSuivi);
    expect(find.text('Appuyer pour marquer le jeûne'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Cette semaine'), 200,
        scrollable: listeSuivi);
    expect(
      find.byWidgetPredicate((w) => w is Semantics && (w.properties.label ?? '').endsWith('prières sur 5')),
      findsNWidgets(7),
    );

    await arreter(tester);
  });
}
