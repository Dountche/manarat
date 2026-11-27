import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/features/prayer/prayer_service.dart';

void main() {
  test('Prayer times for Abidjan are in correct order', () {
    final service = PrayerService();
    final result = service.calculate(
      latitude: 5.3600,
      longitude: -4.0083,
      date: DateTime(2026, 11, 26),
    );

    print('Fajr: ${result.fajr}');
    print('Sunrise: ${result.sunrise}');
    print('Dhuhr: ${result.dhuhr}');
    print('Asr: ${result.asr}');
    print('Maghrib: ${result.maghrib}');
    print('Isha: ${result.isha}');

    expect(result.fajr.isBefore(result.sunrise), true);
    expect(result.sunrise.isBefore(result.dhuhr), true);
    expect(result.dhuhr.isBefore(result.asr), true);
    expect(result.asr.isBefore(result.maghrib), true);
    expect(result.maghrib.isBefore(result.isha), true);
  });
}
