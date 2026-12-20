import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

void main() {
  final calcul = CalculPriere();

  test('Les horaires de prière pour Abidjan sont dans le bon ordre', () {
    final resultat = calcul.calculer(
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

  test('Après Isha, prochainePriere renvoie Fajr de demain', () {
    final resultat = calcul.calculer(
      latitude: 5.3600,
      longitude: -4.0083,
      date: DateTime(2026, 11, 26),
    );

    final apresIsha = resultat.obligatoires.last.heure.add(const Duration(minutes: 30));
    final prochaine = resultat.prochainePriere(apresIsha);

    expect(prochaine.cle, 'fajr');
    expect(prochaine.heure.day, 27);
  });

  test('Avant Fajr, prochainePriere renvoie Fajr du jour', () {
    final resultat = calcul.calculer(
      latitude: 5.3600,
      longitude: -4.0083,
      date: DateTime(2026, 11, 26),
    );

    final avantFajr = DateTime(2026, 11, 26, 3, 0);
    final prochaine = resultat.prochainePriere(avantFajr);

    expect(prochaine.cle, 'fajr');
    expect(prochaine.heure.day, 26);
  });

  test('toutesAvecChourouq contient 6 éléments', () {
    final resultat = calcul.calculer(
      latitude: 5.3600,
      longitude: -4.0083,
      date: DateTime(2026, 11, 26),
    );

    expect(resultat.toutesAvecChourouq.length, 6);
    expect(resultat.toutesAvecChourouq[1].cle, 'chourouq');
  });

  test('Valeurs connues pour Abidjan (régression)', () {
    final resultat = calcul.calculer(
      latitude: 5.3600,
      longitude: -4.0083,
      date: DateTime(2026, 11, 26),
    );

    final fajr = resultat.obligatoires.first;
    expect(fajr.cle, 'fajr');
    expect(fajr.heure.hour, inInclusiveRange(4, 6));

    final isha = resultat.obligatoires.last;
    expect(isha.cle, 'isha');
    expect(isha.heure.hour, inInclusiveRange(18, 20));
  });
}
