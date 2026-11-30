import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

void main() {
  final calcul = CalculPriere();

  test('directionQibla retourne un bearing valide pour Abidjan', () {
    final bearing = calcul.directionQibla(
      latitude: 5.3600,
      longitude: -4.0083,
    );
    expect(bearing, greaterThan(40));
    expect(bearing, lessThan(80));
  });

  test('directionQibla retourne un bearing valide pour Paris', () {
    final bearing = calcul.directionQibla(
      latitude: 48.8566,
      longitude: 2.3522,
    );
    expect(bearing, greaterThan(100));
    expect(bearing, lessThan(140));
  });

  test('directionQibla retourne un bearing entre 0 et 360', () {
    final bearing = calcul.directionQibla(
      latitude: -33.8688,
      longitude: 151.2093,
    );
    expect(bearing, greaterThanOrEqualTo(0));
    expect(bearing, lessThan(360));
  });
}
