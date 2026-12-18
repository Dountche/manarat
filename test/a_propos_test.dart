import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/configuration.dart' as config;
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/modules/a_propos/donnees/credits.dart';
import 'package:manarat/modules/a_propos/ecrans/a_propos.dart';
import 'package:manarat/modules/a_propos/ecrans/confidentialite.dart';
import 'package:manarat/modules/a_propos/ecrans/credits.dart';
import 'package:manarat/modules/a_propos/ecrans/signaler.dart';
import 'package:package_info_plus/package_info_plus.dart';

Widget _appli(Widget ecran, String langue) => MaterialApp(
      theme: ThemeManarat.clair,
      locale: Locale(langue),
      supportedLocales: S.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: ecran,
    );

void main() {
  setUp(() {
    // Le cache d'assets survit d'un test à l'autre avec des Future d'une autre zone.
    rootBundle.clear();
    PackageInfo.setMockInitialValues(
      appName: 'Manārat',
      packageName: 'com.dountche.manarat',
      version: '1.0.0',
      buildNumber: '7',
      buildSignature: '',
    );
  });

  for (final langue in ['fr', 'en', 'ar']) {
    testWidgets('À propos se construit en $langue', (tester) async {
      await tester.pumpWidget(_appli(const EcranAPropos(), langue));
      await tester.pumpAndSettle();
      final s = lookupS(Locale(langue));
      expect(find.text(s.nomApp), findsOneWidget);
      expect(find.text(s.aProposVersion('1.0.0', '7')), findsOneWidget);
      expect(find.text(s.aProposSlogan), findsOneWidget);
      expect(find.text(s.aProposCredits), findsOneWidget);
      expect(find.text(s.aProposConfidentialite), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Crédits et confidentialité se construisent en $langue', (tester) async {
      tester.view.physicalSize = const Size(1080, 4000);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_appli(const EcranCredits(), langue));
      await tester.pumpAndSettle();
      for (final c in credits) {
        expect(find.text(c.nom), findsOneWidget);
      }
      await tester.pumpWidget(_appli(const EcranConfidentialite(), langue));
      final marque = find.textContaining(langue == 'en' ? 'DRAFT' : 'BROUILLON');
      for (var i = 0; i < 50 && marque.evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }
      expect(marque, findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('constantes vides : « Signaler » et « Code source » cachés', (tester) async {
    expect(config.adresseContact, isEmpty, reason: 'adresse à fournir par le responsable du projet');
    await tester.pumpWidget(_appli(const EcranAPropos(adresseContact: '', urlCodeSource: ''), 'fr'));
    await tester.pumpAndSettle();
    expect(find.text('Signaler une erreur'), findsNothing);
    expect(find.text('Code source'), findsNothing);

    await tester.pumpWidget(_appli(
      const EcranAPropos(adresseContact: 'contact@exemple.org', urlCodeSource: 'https://exemple.org/depot'),
      'fr',
    ));
    await tester.pumpAndSettle();
    expect(find.text('Signaler une erreur'), findsOneWidget);
    expect(find.text('Code source'), findsOneWidget);
  });

  testWidgets('Signaler une erreur se construit', (tester) async {
    await tester.pumpWidget(_appli(const EcranSignaler(adresseContact: 'contact@exemple.org'), 'fr'));
    await tester.pumpAndSettle();
    expect(find.text('Erreur de contenu'), findsOneWidget);
    expect(find.text('Inclure la version et le système'), findsOneWidget);
  });

  test('lien e-mail : espaces en %20, infos système après le message', () {
    final lien = lienSignalement(
      adresse: 'contact@exemple.org',
      sujet: '[Manārat] Bug',
      message: 'Horaire faux',
      infosSysteme: 'Manārat 1.0.0 (7)',
    );
    expect(lien.scheme, 'mailto');
    expect(lien.path, 'contact@exemple.org');
    expect(lien.toString(), isNot(contains('+')));
    expect(lien.toString(), contains('Horaire%20faux'));
    expect(Uri.decodeComponent(lien.query), contains('Horaire faux\n\n---\nManārat 1.0.0 (7)'));
  });

  test('chaque crédit de l\'écran figure dans LICENSES.md', () {
    final licences = File('LICENSES.md').readAsStringSync();
    for (final c in credits) {
      expect(licences, contains(c.nom.replaceAll(' (Dart)', '')), reason: c.nom);
      expect(licences, contains(c.licence.replaceAll(' 1.1', '')), reason: c.licence);
    }
    expect(licences, isNot(contains('Quran Foundation')));
  });

  test('politique : anglais en anglais, français sinon', () {
    expect(fichierConfidentialite('en'), 'docs/confidentialite.en.md');
    expect(fichierConfidentialite('ar'), 'docs/confidentialite.fr.md');
    for (final f in ['docs/confidentialite.fr.md', 'docs/confidentialite.en.md']) {
      expect(File(f).existsSync(), isTrue);
    }
  });
}
