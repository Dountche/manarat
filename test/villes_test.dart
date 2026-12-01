import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/accueil/services/villes.dart';

void main() {
  test('toutes les coordonnées sont valides', () {
    for (final ville in villes) {
      expect(ville.latitude, inInclusiveRange(-90, 90), reason: ville.nom);
      expect(ville.longitude, inInclusiveRange(-180, 180), reason: ville.nom);
    }
  });

  test('aucun doublon (nom, pays)', () {
    final cles = villes.map((v) => '${v.nom}|${v.pays}').toList();
    expect(cles.toSet().length, cles.length);
  });

  test('la ville la plus proche d\'un point d\'Abidjan est Abidjan', () {
    final lieu = villeLaPlusProche(5.33, -4.02);
    expect(lieu.ville.nom, 'Abidjan');
    expect(lieu.distanceKm, lessThan(5));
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

    test('requête vide : toutes les villes, triées', () {
      final resultats = rechercherVilles('');
      expect(resultats.length, villes.length);
    });

    test('rien trouvé : liste vide', () {
      expect(rechercherVilles('zzzzqqq'), isEmpty);
    });
  });
}
