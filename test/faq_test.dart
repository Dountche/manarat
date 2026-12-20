import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/modules/profil/ecrans/faq.dart';

Widget _appli(String langue) => MaterialApp(
      theme: ThemeManarat.clair,
      locale: Locale(langue),
      supportedLocales: S.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const EcranFaq(),
    );

void main() {
  setUp(rootBundle.clear);

  test('contenu : mêmes questions en français et en anglais', () {
    final json = File('assets/content/faq_appli.json').readAsStringSync();
    final fr = lireFaq(json, 'fr');
    final en = lireFaq(json, 'en');
    expect(fr, hasLength(10));
    expect(en, hasLength(fr.length));
    // L'arabe affiche le français (pas de traduction relue).
    expect(lireFaq(json, 'ar').first.question, fr.first.question);
  });

  for (final langue in ['fr', 'en', 'ar']) {
    testWidgets('FAQ en $langue : une question s\'ouvre', (tester) async {
      await tester.pumpWidget(_appli(langue));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle();
      final s = lookupS(Locale(langue));
      expect(find.text(s.profilFaq), findsOneWidget);
      final json = File('assets/content/faq_appli.json').readAsStringSync();
      final premiere = lireFaq(json, langue).first;
      expect(find.text(premiere.reponse), findsNothing);
      await tester.tap(find.text(premiere.question));
      await tester.pumpAndSettle();
      expect(find.text(premiere.reponse), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
