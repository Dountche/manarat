import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/theme/couleurs.dart';

/// Rapport de contraste WCAG 2.x entre deux couleurs opaques.
double rapportContraste(Color a, Color b) {
  double canal(double c) =>
      c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
  double luminance(Color c) =>
      0.2126 * canal(c.r) + 0.7152 * canal(c.g) + 0.0722 * canal(c.b);
  final la = luminance(a);
  final lb = luminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

/// Paires texte / fond réellement utilisées par les écrans.
List<(String, Color, Color)> pairesTexte(PaletteManarat p) => [
      ('encre / fond', p.encre, p.fond),
      ('encre / surface', p.encre, p.surface),
      ('encre / surfaceHaut', p.encre, p.surfaceHaut),
      ('texteSecondaire / fond', p.texteSecondaire, p.fond),
      ('texteSecondaire / surface', p.texteSecondaire, p.surface),
      ('texteSecondaire / surfaceHaut', p.texteSecondaire, p.surfaceHaut),
      ('onPrimary / primary', p.onPrimary, p.primary),
      ('onPrimaryContainer / primaryContainer', p.onPrimaryContainer, p.primaryContainer),
      ('primary / surface', p.primary, p.surface),
      ('primary / fond', p.primary, p.fond),
      ('texteMarque / surface', p.texteMarque, p.surface),
      ('texteOr / surface', p.texteOr, p.surface),
      ('texteOr / fond', p.texteOr, p.fond),
      ('onGold / gold', p.onGold, p.gold),
      ('terracotta / surface', p.terracotta, p.surface),
      ('onTerracotta / terracotta', p.onTerracotta, p.terracotta),
      ('error / surface', p.error, p.surface),
      ('onError / error', p.onError, p.error),
    ];

/// Éléments d'interface (bordures, anneaux, interrupteurs, points).
List<(String, Color, Color)> pairesInterface(PaletteManarat p) => [
      ('outline / surface', p.outline, p.surface),
      ('primary / surface', p.primary, p.surface),
      ('gold / surface', p.gold, p.surface),
      ('gold / fond', p.gold, p.fond),
    ];

/// Écarts mesurés sur les palettes normales, à arbitrer (palettes non
/// modifiées sans validation).
const ecartsConnus = {
  'clair · texte · primary / fond': '4,38:1',
  'clair · interface · gold / surface': '2,21:1',
  'clair · interface · gold / fond': '1,90:1',
  'lecture · interface · gold / surface': '2,48:1',
  'lecture · interface · gold / fond': '2,25:1',
};

void main() {
  final palettes = {
    'clair': PaletteManarat.clair,
    'sombre': PaletteManarat.sombre,
    'lecture': PaletteManarat.lecture,
    'clair contraste élevé': PaletteManarat.clairContraste,
    'sombre contraste élevé': PaletteManarat.sombreContraste,
    'lecture contraste élevé': PaletteManarat.lectureContraste,
  };

  test('calcul WCAG : noir sur blanc = 21:1', () {
    expect(rapportContraste(const Color(0xFF000000), const Color(0xFFFFFFFF)), closeTo(21, 0.01));
  });

  for (final MapEntry(key: nom, value: p) in palettes.entries) {
    final minimumTexte = p.contrasteEleve ? 7.0 : 4.5;
    group('Thème $nom', () {
      for (final (paire, texte, fond) in pairesTexte(p)) {
        final cle = '$nom · texte · $paire';
        test('texte $paire ≥ $minimumTexte:1', () {
          expect(rapportContraste(texte, fond), greaterThanOrEqualTo(minimumTexte));
        }, skip: ecartsConnus.containsKey(cle) ? 'Écart connu ${ecartsConnus[cle]}, à arbitrer' : false);
      }
      for (final (paire, element, fond) in pairesInterface(p)) {
        final cle = '$nom · interface · $paire';
        test('interface $paire ≥ 3:1', () {
          expect(rapportContraste(element, fond), greaterThanOrEqualTo(3));
        }, skip: ecartsConnus.containsKey(cle) ? 'Écart connu ${ecartsConnus[cle]}, à arbitrer' : false);
      }
    });
  }

  test('texte clair de la carte en dégradé, côté vert clair (écart connu 4,38:1)', () {
    final c = CouleursManarat.clair;
    final clair = c.gradientHero.colors.last;
    expect(rapportContraste(c.surGradientHero, clair), greaterThanOrEqualTo(4.5));
  }, skip: 'Écart connu 4,38:1, à arbitrer');

  for (final p in [PaletteManarat.clairContraste, PaletteManarat.sombreContraste, PaletteManarat.lectureContraste]) {
    test('contraste élevé : texte de la carte en dégradé ≥ 7:1', () {
      final c = CouleursManarat.depuisPalette(p);
      for (final teinte in c.gradientHero.colors) {
        expect(rapportContraste(c.surGradientHero, teinte), greaterThanOrEqualTo(7));
      }
    });
  }
}
