import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

void main() {
  final calcul = CalculPriere();

  // ── Abidjan (UTC+0) ──────────────────────────────────────────
  const latAbidjan = 5.3600;
  const lonAbidjan = -4.0083;

  ResultatHoraires horairesAbidjan(DateTime date) => calcul.calculer(
        latitude: latAbidjan,
        longitude: lonAbidjan,
        date: date,
      );

  group('prochainePriere — Abidjan', () {
    test('00h22 → prochaine = Fajr du MÊME jour', () {
      final h = horairesAbidjan(DateTime(2026, 11, 29));
      final maintenant = DateTime(2026, 11, 29, 0, 22);
      final prochaine = h.prochainePriere(maintenant);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 29);
    });

    test('22h00 après Isha → prochaine = Fajr de DEMAIN', () {
      final h = horairesAbidjan(DateTime(2026, 11, 29));
      final apresIsha = DateTime(2026, 11, 29, 22, 0);
      final prochaine = h.prochainePriere(apresIsha);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 30);
    });

    test('pile à l\'heure d\'une prière → prochaine = suivante', () {
      final h = horairesAbidjan(DateTime(2026, 11, 29));
      final pileDhuhr = h.dhuhr;
      final prochaine = h.prochainePriere(pileDhuhr);

      expect(prochaine.cle, isNot('fajr'));
      expect(prochaine.heure.isAfter(pileDhuhr), true);
    });

    test('1 seconde avant Fajr → prochaine = Fajr', () {
      final h = horairesAbidjan(DateTime(2026, 11, 29));
      final avantFajr = h.fajr.subtract(const Duration(seconds: 1));
      final prochaine = h.prochainePriere(avantFajr);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure, h.fajr);
    });

    test('1 seconde après Isha → prochaine = Fajr demain', () {
      final h = horairesAbidjan(DateTime(2026, 11, 29));
      final apresIsha = h.isha.add(const Duration(seconds: 1));
      final prochaine = h.prochainePriere(apresIsha);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 30);
    });
  });

  // ── Lagos (UTC+1) ────────────────────────────────────────────
  const latLagos = 6.5244;
  const lonLagos = 3.3792;

  group('prochainePriere — Lagos (UTC+1)', () {
    test('00h22 → prochaine = Fajr du même jour', () {
      final h = calcul.calculer(
        latitude: latLagos,
        longitude: lonLagos,
        date: DateTime(2026, 11, 29),
      );
      final maintenant = DateTime(2026, 11, 29, 0, 22);
      final prochaine = h.prochainePriere(maintenant);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 29);
    });

    test('après Isha → prochaine = Fajr demain', () {
      final h = calcul.calculer(
        latitude: latLagos,
        longitude: lonLagos,
        date: DateTime(2026, 11, 29),
      );
      final apresIsha = h.isha.add(const Duration(minutes: 30));
      final prochaine = h.prochainePriere(apresIsha);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 30);
    });
  });

  // ── Nairobi (UTC+3) ──────────────────────────────────────────
  const latNairobi = -1.2921;
  const lonNairobi = 36.8219;

  group('prochainePriere — Nairobi (UTC+3)', () {
    test('00h22 → prochaine = Fajr du même jour', () {
      final h = calcul.calculer(
        latitude: latNairobi,
        longitude: lonNairobi,
        date: DateTime(2026, 11, 29),
      );
      final maintenant = DateTime(2026, 11, 29, 0, 22);
      final prochaine = h.prochainePriere(maintenant);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 29);
    });

    test('après Isha → prochaine = Fajr demain', () {
      final h = calcul.calculer(
        latitude: latNairobi,
        longitude: lonNairobi,
        date: DateTime(2026, 11, 29),
      );
      final apresIsha = h.isha.add(const Duration(minutes: 30));
      final prochaine = h.prochainePriere(apresIsha);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.day, 30);
    });
  });

  // ── Changement de jour ────────────────────────────────────────
  group('changement de jour', () {
    test('23h59 le 31 décembre → prochaine = Fajr du 1er janvier', () {
      final h = calcul.calculer(
        latitude: latAbidjan,
        longitude: lonAbidjan,
        date: DateTime(2026, 12, 31),
      );
      final minuit = DateTime(2026, 12, 31, 23, 59);
      final prochaine = h.prochainePriere(minuit);

      expect(prochaine.cle, 'fajr');
      expect(prochaine.heure.year, 2027);
      expect(prochaine.heure.month, 1);
      expect(prochaine.heure.day, 1);
    });
  });

  // ── Ajustements manuels ───────────────────────────────────────
  group('ajustements manuels', () {
    test('ajustement +2 min sur Fajr décale l\'heure', () {
      final ajustements = {'fajr': 2};
      final h = calcul.calculer(
        latitude: latAbidjan,
        longitude: lonAbidjan,
        date: DateTime(2026, 11, 29),
        ajustements: ajustements,
      );
      final hSans = calcul.calculer(
        latitude: latAbidjan,
        longitude: lonAbidjan,
        date: DateTime(2026, 11, 29),
      );

      expect(
        h.fajr.difference(hSans.fajr).inMinutes,
        2,
      );
    });

    test('ajustement -5 min sur Isha recule l\'heure', () {
      final ajustements = {'isha': -5};
      final h = calcul.calculer(
        latitude: latAbidjan,
        longitude: lonAbidjan,
        date: DateTime(2026, 11, 29),
        ajustements: ajustements,
      );
      final hSans = calcul.calculer(
        latitude: latAbidjan,
        longitude: lonAbidjan,
        date: DateTime(2026, 11, 29),
      );

      expect(
        h.isha.difference(hSans.isha).inMinutes,
        -5,
      );
    });
  });
}
