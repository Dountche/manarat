import 'package:adhan/adhan.dart';

enum PrayerMethod {
  muslimWorldLeague,
  egyptian,
  karachi,
  ummAlQura,
  dubai,
  qatar,
  kuwait,
  moonsightingCommittee,
  singapore,
  turkey,
  tehran,
  northAmerica,
}

enum AsrSchool {
  standard, // Shafi'i, Maliki, Hanbali
  hanafi,
}

class PrayerTimeResult {
  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;

  const PrayerTimeResult({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });

  List<PrayerTimeEntry> get obligatory => [
        PrayerTimeEntry('fajr', fajr),
        PrayerTimeEntry('dhuhr', dhuhr),
        PrayerTimeEntry('asr', asr),
        PrayerTimeEntry('maghrib', maghrib),
        PrayerTimeEntry('isha', isha),
      ];

  PrayerTimeEntry? nextPrayer(DateTime now) {
    for (final entry in obligatory) {
      if (entry.time.isAfter(now)) return entry;
    }
    return null;
  }
}

class PrayerTimeEntry {
  final String key;
  final DateTime time;

  const PrayerTimeEntry(this.key, this.time);
}

class PrayerService {
  PrayerTimeResult calculate({
    required double latitude,
    required double longitude,
    required DateTime date,
    PrayerMethod method = PrayerMethod.muslimWorldLeague,
    AsrSchool asrSchool = AsrSchool.standard,
  }) {
    final coordinates = Coordinates(latitude, longitude);
    final params = _methodToParams(method);
    params.madhab =
        asrSchool == AsrSchool.hanafi ? Madhab.hanafi : Madhab.shafi;

    final dateComponents = DateComponents.from(date);
    final times = PrayerTimes(coordinates, dateComponents, params);

    return PrayerTimeResult(
      fajr: times.fajr,
      sunrise: times.sunrise,
      dhuhr: times.dhuhr,
      asr: times.asr,
      maghrib: times.maghrib,
      isha: times.isha,
    );
  }

  double qiblaDirection({
    required double latitude,
    required double longitude,
  }) {
    final coordinates = Coordinates(latitude, longitude);
    final qibla = Qibla(coordinates);
    return qibla.direction;
  }

  CalculationParameters _methodToParams(PrayerMethod method) {
    switch (method) {
      case PrayerMethod.muslimWorldLeague:
        return CalculationMethod.muslim_world_league.getParameters();
      case PrayerMethod.egyptian:
        return CalculationMethod.egyptian.getParameters();
      case PrayerMethod.karachi:
        return CalculationMethod.karachi.getParameters();
      case PrayerMethod.ummAlQura:
        return CalculationMethod.umm_al_qura.getParameters();
      case PrayerMethod.dubai:
        return CalculationMethod.dubai.getParameters();
      case PrayerMethod.qatar:
        return CalculationMethod.qatar.getParameters();
      case PrayerMethod.kuwait:
        return CalculationMethod.kuwait.getParameters();
      case PrayerMethod.moonsightingCommittee:
        return CalculationMethod.moon_sighting_committee.getParameters();
      case PrayerMethod.singapore:
        return CalculationMethod.singapore.getParameters();
      case PrayerMethod.turkey:
        return CalculationMethod.turkey.getParameters();
      case PrayerMethod.tehran:
        return CalculationMethod.tehran.getParameters();
      case PrayerMethod.northAmerica:
        return CalculationMethod.north_america.getParameters();
    }
  }
}
