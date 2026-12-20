import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/app/routeur.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/main.dart';

import 'outils/source_position_factice.dart';

/// Aucun débordement (RenderFlex overflow) à la taille de texte maximale
/// (2,0), en français et en arabe, sur un téléphone de 360 dp de large.
/// L'écran est très haut pour que les listes construisent tout leur contenu.
void main() {
  const ecrans = [
    '/accueil',
    '/priere',
    '/qibla',
    '/profil',
    '/profil/reglages',
    '/profil/reglages/telechargements',
    '/dua',
    '/dua/tasbih',
    '/profil/faq',
    '/profil/reglages/a-propos',
    '/profil/reglages/a-propos/credits',
    '/profil/reglages/a-propos/confidentialite',
    '/profil/reglages/a-propos/signaler',
    '/profil/suivi',
    '/priere/reglages-adhan',
    '/priere/fiabilite-notifications',
  ];

  for (final langue in ['fr', 'ar']) {
    testWidgets('taille maximale, $langue', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(360, 4000);
      tester.platformDispatcher.textScaleFactorTestValue = 2.0;
      tester.binding.defaultBinaryMessenger.setMockStreamHandler(
        const EventChannel('hemanthraj/flutter_compass'),
        MockStreamHandler.inline(onListen: (_, sortie) => sortie.success([30.0, 30.0, 15.0])),
      );
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });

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
        langueSysteme: () => langue,
      );
      await tester.pumpWidget(const AppManarat());

      for (final route in ecrans) {
        routeur.go(route);
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 250));
        }
        expect(tester.takeException(), isNull, reason: '$route en $langue');
      }

      routeur.go('/priere');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.byType(Tab).last);
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
      expect(tester.takeException(), isNull, reason: 'onglet Suivi en $langue');

      await tester.pumpWidget(const SizedBox.shrink());
      serviceHoraires.dispose();
      localisation.dispose();
      await tester.pump(const Duration(seconds: 1));
    });
  }
}
