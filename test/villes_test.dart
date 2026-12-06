import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/accueil/services/villes.dart';

void main() {
  test('toutes les coordonnées sont valides', () {
    for (final ville in villes) {
      expect(ville.latitude, inInclusiveRange(-90, 90), reason: ville.nom);
      expect(ville.longitude, inInclusiveRange(-180, 180), reason: ville.nom);
    }
  });

  test('aucun doublon (nom, ville, pays)', () {
    final cles = lieuxAuChoix
        .map((v) => '${v.nom}|${v.agglomeration}|${v.pays}')
        .toList();
    expect(cles.toSet().length, cles.length);
  });

  group('commune exacte à Abidjan', () {
    String commune(double lat, double lon) => lieuLePlusProche(lat, lon).ville.libelle;

    test('Koumassi', () => expect(commune(5.292, -3.945), 'Koumassi, Abidjan'));
    test('Cocody (Riviera)', () => expect(commune(5.366, -3.958), 'Cocody, Abidjan'));
    test('Cocody (Angré)', () => expect(commune(5.400, -3.992), 'Cocody, Abidjan'));
    test('Port-Bouët (Gonzagueville)', () => expect(commune(5.257, -3.866), 'Port-Bouët, Abidjan'));
    test('Port-Bouët (aéroport)', () => expect(commune(5.255, -3.928), 'Port-Bouët, Abidjan'));
    test('Plateau', () => expect(commune(5.322, -4.018), 'Plateau, Abidjan'));
    test('Treichville', () => expect(commune(5.294, -4.010), 'Treichville, Abidjan'));
    test('Marcory', () => expect(commune(5.303, -3.984), 'Marcory, Abidjan'));
    test('Yopougon', () => expect(commune(5.335, -4.085), 'Yopougon, Abidjan'));
    test('Abobo', () => expect(commune(5.420, -4.020), 'Abobo, Abidjan'));
    test('Adjamé', () => expect(commune(5.356, -4.021), 'Adjamé, Abidjan'));

    test('Bingerville reste Bingerville, pas Cocody', () {
      expect(commune(5.355, -3.885), "Bingerville, Côte d'Ivoire");
    });

    test('Grand-Bassam reste Grand-Bassam', () {
      expect(commune(5.21, -3.74), "Grand-Bassam, Côte d'Ivoire");
    });

    test('« Abidjan » n\'est jamais choisi en bloc : ses communes le couvrent', () {
      for (final (lat, lon) in [(5.35, -4.01), (5.33, -4.02), (5.30, -3.99)]) {
        expect(lieuLePlusProche(lat, lon).ville.agglomeration, 'Abidjan');
      }
    });

    test('tous les points des communes sont dans Abidjan', () {
      for (final c in communes) {
        for (final (lat, lon) in c.points) {
          expect(lat, inInclusiveRange(5.2, 5.5), reason: c.nom);
          expect(lon, inInclusiveRange(-4.2, -3.8), reason: c.nom);
        }
      }
    });
  });

  test('Côte d\'Ivoire : chaque ville est bien en Côte d\'Ivoire', () {
    // Encadrement géographique du pays : 4,3°N–10,8°N, 8,7°O–2,4°O.
    for (final ville in villes.where((v) => v.pays == "Côte d'Ivoire")) {
      expect(ville.latitude, inInclusiveRange(4.3, 10.8), reason: ville.nom);
      expect(ville.longitude, inInclusiveRange(-8.7, -2.4), reason: ville.nom);
    }
  });

  test('distance Abidjan–Paris ≈ 4 900 km', () {
    expect(distanceKm(5.35, -4.01, 48.86, 2.35), closeTo(4880, 60));
  });

  group('recherche', () {
    test('sans accents ni casse : « san pedro » trouve San-Pédro', () {
      expect(rechercherVilles('san pedro').first.nom, 'San-Pédro');
    });

    test('« bou » : Bouaké avant les villes qui contiennent « bou »', () {
      final resultats = rechercherVilles('bou');
      expect(resultats.first.nom.toLowerCase(), startsWith('bou'));
    });

    test('recherche par pays', () {
      final resultats = rechercherVilles('senegal');
      expect(resultats.map((v) => v.nom), contains('Dakar'));
    });

    test('requête vide : toutes les villes et communes', () {
      final resultats = rechercherVilles('');
      expect(resultats.length, villes.length + communes.length);
    });

    test('« cocody » trouve la commune, avec sa ville', () {
      final premier = rechercherVilles('cocody').first;
      expect(premier.libelle, 'Cocody, Abidjan');
      expect(premier.contexte, "Abidjan, Côte d'Ivoire");
    });

    test('« abidjan » propose la ville et ses communes', () {
      final noms = rechercherVilles('abidjan').map((v) => v.nom).toList();
      expect(noms.first, 'Abidjan');
      expect(noms, containsAll(['Koumassi', 'Port-Bouët', 'Yopougon']));
    });

    test('rien trouvé : liste vide', () {
      expect(rechercherVilles('zzzzqqq'), isEmpty);
    });
  });
}
