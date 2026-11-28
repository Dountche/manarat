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
  final HorairePriere? _fajrDemain;

  const ResultatHoraires({
    required this.fajr,
    required this.chourouq,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    HorairePriere? fajrDemain,
  }) : _fajrDemain = fajrDemain;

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
    for (final entree in obligatoires) {
      if (entree.heure.isAfter(maintenant)) return entree;
    }
    return _fajrDemain ?? HorairePriere('fajr', fajr.add(const Duration(days: 1)));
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
  }) {
    final coordonnees = Coordinates(latitude, longitude);
    final params = _methodeVersParams(methode);
    params.madhab =
        ecoleAsr == EcoleAsr.hanafi ? Madhab.hanafi : Madhab.shafi;

    final composantsDate = DateComponents.from(date);
    final horaires = PrayerTimes(coordonnees, composantsDate, params);

    final demain = date.add(const Duration(days: 1));
    final composantsDemain = DateComponents.from(demain);
    final horairesDemain = PrayerTimes(coordonnees, composantsDemain, params);

    return ResultatHoraires(
      fajr: horaires.fajr,
      chourouq: horaires.sunrise,
      dhuhr: horaires.dhuhr,
      asr: horaires.asr,
      maghrib: horaires.maghrib,
      isha: horaires.isha,
      fajrDemain: HorairePriere('fajr', horairesDemain.fajr),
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
