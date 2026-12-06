import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/accueil/services/villes.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';

void main() {
  final s = lookupS(const Locale('fr'));

  setUpAll(() => initializeDateFormatting('fr'));

  DonneesPosition position(double lat, double lon) => DonneesPosition(
        latitude: lat,
        longitude: lon,
        mode: ModeLocalisation.auto,
        dateFix: DateTime(2026, 12, 1),
      );

  test('direction cardinale', () {
    expect(directionCardinale(s, 0), 'N');
    expect(directionCardinale(s, 359), 'N');
    expect(directionCardinale(s, 57), 'N-E');
    expect(directionCardinale(s, 120), 'S-E');
    expect(directionCardinale(s, 180), 'S');
    expect(directionCardinale(s, 225), 'S-O');
    expect(directionCardinale(s, 270), 'O');
  });

  test('compte à rebours', () {
    expect(formaterCompteARebours(s, const Duration(hours: 1, minutes: 5)), '1h 05min');
    expect(formaterCompteARebours(s, const Duration(minutes: 45, seconds: 30)), '45min');
    expect(formaterCompteARebours(s, const Duration(seconds: 20)), '1min');
  });

  test('heure sur 24 h', () {
    expect(formaterHeure(DateTime(2026, 12, 1, 5, 7)), '05:07');
    expect(formaterHeure(DateTime(2026, 12, 1, 19, 42)), '19:42');
  });

  group('nom du lieu, sans aucun accès réseau', () {
    test('dans la ville', () {
      final p = position(7.69, -5.03);
      expect(libelleLieu(s, p, lieuLePlusProche(p.latitude, p.longitude)),
          "Bouaké, Côte d'Ivoire");
    });

    test('commune d\'Abidjan', () {
      final p = position(5.292, -3.945);
      expect(libelleLieu(s, p, lieuLePlusProche(p.latitude, p.longitude)),
          'Koumassi, Abidjan');
    });

    test('à une vingtaine de km d\'une ville : « Près de »', () {
      final p = position(5.70, -4.20);
      expect(libelleLieu(s, p, lieuLePlusProche(p.latitude, p.longitude)),
          startsWith('Près de '));
    });

    test('loin de toute ville connue : coordonnées', () {
      final p = position(0, -30);
      expect(libelleLieu(s, p, lieuLePlusProche(p.latitude, p.longitude)),
          '0,00° N · 30,00° O');
    });
  });

  group('date hégirienne', () {
    test('passe au lendemain au Maghrib si le réglage l\'indique', () {
      final maghrib = DateTime(2026, 12, 1, 18, 10);
      final avant = dateHegirienne(DateTime(2026, 12, 1, 17), changeAuMaghrib: true, maghrib: maghrib);
      final apres = dateHegirienne(DateTime(2026, 12, 1, 18, 30), changeAuMaghrib: true, maghrib: maghrib);
      final minuit = dateHegirienne(DateTime(2026, 12, 1, 18, 30), maghrib: maghrib);
      expect(apres.hDay == avant.hDay + 1 || apres.hDay == 1, isTrue);
      expect(minuit.hDay, avant.hDay);
    });

    test('format', () {
      final h = dateHegirienne(DateTime(2026, 12, 1));
      expect(formaterDateHegirienne(s, h), '${h.hDay} ${nomMoisHegirien(s, h.hMonth)} ${h.hYear}');
    });
  });

  test('toutes les méthodes de calcul ont un nom traduit', () {
    for (final methode in MethodeCalcul.values) {
      expect(nomMethode(s, methode), isNotEmpty);
    }
  });

  test('12 mois hégiriens nommés', () {
    for (var mois = 1; mois <= 12; mois++) {
      expect(nomMoisHegirien(s, mois), isNotEmpty);
    }
  });
}
