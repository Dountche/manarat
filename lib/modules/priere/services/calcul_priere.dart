import 'package:adhan/adhan.dart';

enum MethodeCalcul {
  ligueIslamiqueMondiale,
  egypte,
  karachi,
  ummAlQura,
  dubai,
  qatar,
  koweit,
  moonsightingCommittee,
  singapour,
  turquie,
  teheran,
  ameriqueNord,
}

enum EcoleAsr {
  standard, // Shafi'i, Maliki, Hanbali
  hanafi,
}

class ResultatHoraires {
  final DateTime fajr;
  final DateTime chourouq;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;
  final List<HorairePriere> _hierObligatoires;
  final List<HorairePriere> _demainObligatoires;

  const ResultatHoraires({
    required this.fajr,
    required this.chourouq,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required List<HorairePriere> hierObligatoires,
    required List<HorairePriere> demainObligatoires,
  })  : _hierObligatoires = hierObligatoires, // ignore: prefer_initializing_formals
        _demainObligatoires = demainObligatoires; // ignore: prefer_initializing_formals

  List<HorairePriere> get obligatoires => [
        HorairePriere('fajr', fajr),
        HorairePriere('dhuhr', dhuhr),
        HorairePriere('asr', asr),
        HorairePriere('maghrib', maghrib),
        HorairePriere('isha', isha),
      ];

  List<HorairePriere> get toutesAvecChourouq => [
        HorairePriere('fajr', fajr),
        HorairePriere('chourouq', chourouq),
        HorairePriere('dhuhr', dhuhr),
        HorairePriere('asr', asr),
        HorairePriere('maghrib', maghrib),
        HorairePriere('isha', isha),
      ];

  HorairePriere prochainePriere(DateTime maintenant) {
    final toutes = [
      ..._hierObligatoires,
      ...obligatoires,
      ..._demainObligatoires,
    ];
    for (final entree in toutes) {
      if (entree.heure.isAfter(maintenant)) return entree;
    }
    return _demainObligatoires.isNotEmpty
        ? _demainObligatoires.first
        : HorairePriere('fajr', fajr.add(const Duration(days: 1)));
  }

  HorairePriere? precedentePriere(DateTime maintenant) {
    final toutes = [
      ..._hierObligatoires,
      ...obligatoires,
      ..._demainObligatoires,
    ];
    HorairePriere? derniere;
    for (final entree in toutes) {
      if (!entree.heure.isAfter(maintenant)) {
        derniere = entree;
      } else {
        break;
      }
    }
    return derniere;
  }
}

class HorairePriere {
  final String cle;
  final DateTime heure;

  const HorairePriere(this.cle, this.heure);
}

class CalculPriere {
  ResultatHoraires calculer({
    required double latitude,
    required double longitude,
    required DateTime date,
    MethodeCalcul methode = MethodeCalcul.ligueIslamiqueMondiale,
    EcoleAsr ecoleAsr = EcoleAsr.standard,
    Map<String, int> ajustements = const {},
  }) {
    final coordonnees = Coordinates(latitude, longitude);
    final params = _methodeVersParams(methode);
    params.madhab =
        ecoleAsr == EcoleAsr.hanafi ? Madhab.hanafi : Madhab.shafi;

    DateTime ajuster(DateTime dt, String cle) {
      final delta = ajustements[cle] ?? 0;
      return delta != 0 ? dt.add(Duration(minutes: delta)) : dt;
    }

    List<HorairePriere> construireObligatoires(PrayerTimes pt) => [
          HorairePriere('fajr', ajuster(pt.fajr, 'fajr')),
          HorairePriere('dhuhr', ajuster(pt.dhuhr, 'dhuhr')),
          HorairePriere('asr', ajuster(pt.asr, 'asr')),
          HorairePriere('maghrib', ajuster(pt.maghrib, 'maghrib')),
          HorairePriere('isha', ajuster(pt.isha, 'isha')),
        ];

    final hier = date.subtract(const Duration(days: 1));
    final demain = date.add(const Duration(days: 1));

    final horairesHier = PrayerTimes(coordonnees, DateComponents.from(hier), params);
    final horaires = PrayerTimes(coordonnees, DateComponents.from(date), params);
    final horairesDemain = PrayerTimes(coordonnees, DateComponents.from(demain), params);

    return ResultatHoraires(
      fajr: ajuster(horaires.fajr, 'fajr'),
      chourouq: ajuster(horaires.sunrise, 'chourouq'),
      dhuhr: ajuster(horaires.dhuhr, 'dhuhr'),
      asr: ajuster(horaires.asr, 'asr'),
      maghrib: ajuster(horaires.maghrib, 'maghrib'),
      isha: ajuster(horaires.isha, 'isha'),
      hierObligatoires: construireObligatoires(horairesHier),
      demainObligatoires: construireObligatoires(horairesDemain),
    );
  }

  double directionQibla({
    required double latitude,
    required double longitude,
  }) {
    final coordonnees = Coordinates(latitude, longitude);
    final qibla = Qibla(coordonnees);
    return qibla.direction;
  }

  CalculationParameters _methodeVersParams(MethodeCalcul methode) {
    switch (methode) {
      case MethodeCalcul.ligueIslamiqueMondiale:
        return CalculationMethod.muslim_world_league.getParameters();
      case MethodeCalcul.egypte:
        return CalculationMethod.egyptian.getParameters();
      case MethodeCalcul.karachi:
        return CalculationMethod.karachi.getParameters();
      case MethodeCalcul.ummAlQura:
        return CalculationMethod.umm_al_qura.getParameters();
      case MethodeCalcul.dubai:
        return CalculationMethod.dubai.getParameters();
      case MethodeCalcul.qatar:
        return CalculationMethod.qatar.getParameters();
      case MethodeCalcul.koweit:
        return CalculationMethod.kuwait.getParameters();
      case MethodeCalcul.moonsightingCommittee:
        return CalculationMethod.moon_sighting_committee.getParameters();
      case MethodeCalcul.singapour:
        return CalculationMethod.singapore.getParameters();
      case MethodeCalcul.turquie:
        return CalculationMethod.turkey.getParameters();
      case MethodeCalcul.teheran:
        return CalculationMethod.tehran.getParameters();
      case MethodeCalcul.ameriqueNord:
        return CalculationMethod.north_america.getParameters();
    }
  }
}
