import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

void main() {
  test('Les horaires de prière pour Abidjan sont dans le bon ordre', () {
    final resultat = CalculPriere().calculer(
      latitude: 5.3600,
      longitude: -4.0083,
      date: DateTime(2026, 11, 26),
    );

    final obligatoires = resultat.obligatoires;
    for (var i = 0; i < obligatoires.length - 1; i++) {
      expect(
        obligatoires[i].heure.isBefore(obligatoires[i + 1].heure),
        true,
        reason: '${obligatoires[i].cle} doit être avant ${obligatoires[i + 1].cle}',
      );
    }
  });
}
