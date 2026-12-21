import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/app/routeur.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/main.dart';

import 'outils/source_position_factice.dart';

Future<void> attendre(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets('Tasbih : compter, annoncer, annuler, remettre à zéro', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final appels = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (appel) async {
      appels.add(appel);
      return null;
    });
    final ecran = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('manarat/ecran'), (appel) async {
      ecran.add(appel.arguments);
      return null;
    });

    final base = BaseDonnees.pourTest(NativeDatabase.memory());
    await ouvrirServices(
      bdTest: base,
      sourcePosition: SourcePositionFactice(),
      langueSysteme: () => 'fr',
    );
    final poignee = tester.ensureSemantics();
    await tester.pumpWidget(const AppManarat(animerLancement: false));
    routeur.go('/dua/tasbih');
    await attendre(tester);

    expect(find.text('سُبْحَانَ اللَّهِ'), findsOneWidget);
    expect(find.text('Gloire à Allah'), findsOneWidget);
    expect(find.text('Objectif : 33'), findsOneWidget);
    expect(find.text('1 / 3'), findsOneWidget);

    final bouton = find.bySemanticsLabel('Compter, 0');
    expect(bouton, findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await tester.tap(bouton.evaluate().isEmpty ? find.bySemanticsLabel(RegExp(r'^Compter')) : bouton);
      await tester.pump();
    }
    expect(find.bySemanticsLabel('Compter, 3'), findsOneWidget);
    expect(appels.where((a) => a.method == 'HapticFeedback.vibrate'), hasLength(3));

    await tester.tap(find.text('Annuler le dernier'));
    await tester.pump();
    expect(find.bySemanticsLabel('Compter, 2'), findsOneWidget);

    await tester.tap(find.text('Remettre à zéro'));
    await attendre(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Remettre à zéro'));
    await attendre(tester);
    expect(find.bySemanticsLabel('Compter, 0'), findsOneWidget);
    // Le journal du jour est gardé.
    expect(find.text('2'), findsWidgets);

    // 33 comptages : cercle doré, bip demandé, puis passage au dhikr suivant.
    for (var i = 0; i < 33; i++) {
      serviceTasbih.toucher();
    }
    await tester.pump();
    final cercle = find.bySemanticsLabel(RegExp('^Objectif atteint, 33'));
    expect(cercle, findsOneWidget);
    expect(find.text('Touche le cercle pour passer au dhikr suivant'), findsOneWidget);
    await tester.tap(cercle);
    await attendre(tester);
    expect(serviceTasbih.phraseId, 'alhamdulillah');
    expect(find.bySemanticsLabel('Compter, 0'), findsOneWidget);
    expect(find.text('2 / 3'), findsOneWidget);
    await attendre(tester);
    expect(find.text('Louange à Allah'), findsOneWidget);

    poignee.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
    serviceWidgets.dispose();
    serviceHoraires.dispose();
    localisation.dispose();
    await tester.pump(const Duration(seconds: 1));
  });
}
