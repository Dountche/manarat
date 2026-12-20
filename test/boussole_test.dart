import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/boussole.dart';

void main() {
  group('écart angulaire (positif = tourner à droite)', () {
    test('cas simples', () {
      expect(ecartAngulaire(10, 30), 20);
      expect(ecartAngulaire(30, 10), -20);
    });

    test('passage par le nord : 350° → 10° = +20°, pas -340°', () {
      expect(ecartAngulaire(350, 10), closeTo(20, 1e-9));
      expect(ecartAngulaire(10, 350), closeTo(-20, 1e-9));
    });

    test('demi-tour : 180°', () {
      expect(ecartAngulaire(0, 180), 180);
    });
  });

  test('normaliserDegres ramène dans [0, 360)', () {
    expect(normaliserDegres(-10), 350);
    expect(normaliserDegres(370), 10);
    expect(normaliserDegres(360), 0);
  });

  group('lissage circulaire', () {
    test('moyenne de 359° et 1° = 0°, jamais 180°', () {
      final lissage = LissageCirculaire(alpha: 0.5);
      lissage.ajouter(359);
      final valeur = lissage.ajouter(1);
      expect(ecartAngulaire(valeur, 0).abs(), lessThan(0.5));
    });

    test('converge vers une valeur stable', () {
      final lissage = LissageCirculaire();
      for (var i = 0; i < 60; i++) {
        lissage.ajouter(57);
      }
      expect(lissage.valeur, closeTo(57, 1e-6));
    });

    test('suit une rotation à travers le nord sans saut', () {
      final lissage = LissageCirculaire(alpha: 0.3);
      double? precedente;
      for (var cap = 340.0; cap < 380; cap += 2) {
        final valeur = lissage.ajouter(cap % 360);
        if (precedente != null) {
          expect(ecartAngulaire(precedente, valeur).abs(), lessThan(5));
        }
        precedente = valeur;
      }
    });

    test('réinitialiser repart de zéro', () {
      final lissage = LissageCirculaire()..ajouter(90);
      lissage.reinitialiser();
      expect(lissage.valeur, isNull);
    });
  });

  test('fiabilité depuis la précision du capteur', () {
    expect(fiabiliteBoussole(15), FiabiliteBoussole.haute);
    expect(fiabiliteBoussole(30), FiabiliteBoussole.moyenne);
    expect(fiabiliteBoussole(45), FiabiliteBoussole.faible);
    expect(fiabiliteBoussole(null), FiabiliteBoussole.inconnue);
    expect(fiabiliteBoussole(-1), FiabiliteBoussole.inconnue);
  });

  test('seuils d\'alignement avec hystérésis', () {
    expect(seuilAlignementDegres, 3);
    expect(seuilDesalignementDegres, greaterThan(seuilAlignementDegres));
  });

  test('détecteur d\'alignement : une seule vibration, pas de clignotement', () {
    final detecteur = DetecteurAlignement();
    expect(detecteur.mettreAJour(cap: 60, direction: 65), isFalse);
    expect(detecteur.aligne, isFalse);

    expect(detecteur.mettreAJour(cap: 63, direction: 65), isTrue);
    expect(detecteur.mettreAJour(cap: 61, direction: 65), isFalse);
    expect(detecteur.aligne, isTrue);

    expect(detecteur.mettreAJour(cap: 59, direction: 65), isFalse);
    expect(detecteur.aligne, isFalse);

    expect(detecteur.mettreAJour(cap: 66, direction: 65), isTrue);
  });

  test('alignement à travers le nord : cap 359°, Qibla 1°', () {
    final detecteur = DetecteurAlignement();
    expect(detecteur.mettreAJour(cap: 359, direction: 1), isTrue);
  });
}
