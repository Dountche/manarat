import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/modules/demarrage/ecrans/ecran_lancement.dart';

void main() {
  Widget appli({required String langue, double echelle = 1, bool actif = true}) => MediaQuery(
        data: MediaQueryData(size: const Size(360, 640), textScaler: TextScaler.linear(echelle)),
        child: MaterialApp(
          theme: ThemeManarat.clair,
          locale: Locale(langue),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.supportedLocales,
          builder: (context, enfant) => LancementAnime(actif: actif, child: enfant!),
          home: const Scaffold(body: Text('accueil')),
        ),
      );

  testWidgets('le lancement s’affiche puis laisse place à l’écran demandé', (tester) async {
    await tester.pumpWidget(appli(langue: 'fr'));
    await tester.pump();
    expect(find.byType(EcranLancement), findsOneWidget);
    expect(find.text('Manārat'), findsOneWidget);
    expect(find.text('Un phare pour chaque pas'), findsOneWidget);
    expect(find.text('Gratuit · Sans pub · Open source'), findsOneWidget);
    // L'écran demandé est déjà construit dessous.
    expect(find.text('accueil'), findsOneWidget);

    // Pas de 100 ms jusqu'à la fin de l'animation et du fondu.
    final fin = LancementAnime.dureeAnimation + LancementAnime.dureeSortie;
    for (var t = 0; t <= fin.inMilliseconds + 200; t += 100) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(EcranLancement), findsNothing);
    expect(find.text('accueil'), findsOneWidget);
  });

  testWidgets('durée totale bornée : animation et fondu, rien d’autre', (tester) async {
    expect(
      LancementAnime.dureeAnimation + LancementAnime.dureeSortie,
      lessThanOrEqualTo(const Duration(milliseconds: 1200)),
    );
  });

  testWidgets('inactif : aucun écran de lancement', (tester) async {
    await tester.pumpWidget(appli(langue: 'fr', actif: false));
    expect(find.byType(EcranLancement), findsNothing);
  });

  for (final langue in ['fr', 'en', 'ar']) {
    testWidgets('aucun débordement à la taille de texte 2,0 ($langue)', (tester) async {
      await tester.pumpWidget(appli(langue: langue, echelle: 2));
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 150));
        expect(tester.takeException(), isNull);
      }
    });
  }
}
