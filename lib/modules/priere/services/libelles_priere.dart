import 'package:hijri/hijri_array.dart' show arMonthNames;
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/accueil/services/villes.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/sons_adhan.dart';

const clesPrieres = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];

String nomPriere(S s, String cle) => switch (cle) {
      'fajr' => s.priereFajr,
      'chourouq' => s.priereChourouq,
      'dhuhr' => s.priereDhuhr,
      'asr' => s.priereAsr,
      'maghrib' => s.priereMaghrib,
      'isha' => s.priereIsha,
      _ => cle,
    };

String abreviationPriere(S s, String cle) => switch (cle) {
      'fajr' => s.priereAbrevFajr,
      'dhuhr' => s.priereAbrevDhuhr,
      'asr' => s.priereAbrevAsr,
      'maghrib' => s.priereAbrevMaghrib,
      'isha' => s.priereAbrevIsha,
      _ => cle,
    };

/// Suivi : on note la prière accomplie, pas le temps. Le temps de l'aube
/// s'appelle Fajr, la prière obligatoire qu'on y fait Soubh ; « Fajr » peut
/// aussi désigner les deux rakʿa qui la précèdent. Les autres noms désignent
/// à la fois le temps et la prière : inchangés.
String nomPriereSuivi(S s, String cle) =>
    cle == 'fajr' ? s.priereSoubh : nomPriere(s, cle);

String abreviationPriereSuivi(S s, String cle) =>
    cle == 'fajr' ? s.priereAbrevSoubh : abreviationPriere(s, cle);

String nomMethode(S s, MethodeCalcul methode) => switch (methode) {
      MethodeCalcul.ligueIslamiqueMondiale => s.methodeLigueIslamique,
      MethodeCalcul.egypte => s.methodeEgypte,
      MethodeCalcul.karachi => s.methodeKarachi,
      MethodeCalcul.ummAlQura => s.methodeUmmAlQura,
      MethodeCalcul.dubai => s.methodeDubai,
      MethodeCalcul.qatar => s.methodeQatar,
      MethodeCalcul.koweit => s.methodeKoweit,
      MethodeCalcul.moonsightingCommittee => s.methodeMoonsighting,
      MethodeCalcul.singapour => s.methodeSingapour,
      MethodeCalcul.turquie => s.methodeTurquie,
      MethodeCalcul.teheran => s.methodeTeheran,
      MethodeCalcul.ameriqueNord => s.methodeAmeriqueNord,
    };

String nomEcoleAsr(S s, EcoleAsr ecole) => switch (ecole) {
      EcoleAsr.standard => s.priereEcoleStandard,
      EcoleAsr.hanafi => s.priereEcoleHanafi,
    };

String nomMoisHegirien(S s, int mois) => switch (mois) {
      1 => s.moisHegirien1,
      2 => s.moisHegirien2,
      3 => s.moisHegirien3,
      4 => s.moisHegirien4,
      5 => s.moisHegirien5,
      6 => s.moisHegirien6,
      7 => s.moisHegirien7,
      8 => s.moisHegirien8,
      9 => s.moisHegirien9,
      10 => s.moisHegirien10,
      11 => s.moisHegirien11,
      12 => s.moisHegirien12,
      _ => '',
    };

/// Nom arabe du mois, repris tel quel du paquet hijri (à relire, voir
/// docs/cles_arabe_a_relire.md).
String nomMoisHegirienArabe(int mois) => arMonthNames[mois] ?? '';

String nomSonAdhan(S s, SonAdhan son) =>
    son.nom ??
    switch (son.id) {
      'silencieux' => s.sonAdhanSilencieux,
      _ => s.sonAdhanSysteme,
    };

String directionCardinale(S s, double degres) {
  final directions = [
    s.dirN, s.dirNE, s.dirE, s.dirSE, s.dirS, s.dirSO, s.dirO, s.dirNO, //
  ];
  final index = (((degres % 360) + 360 + 22.5) % 360 / 45).floor();
  return directions[index];
}

String formaterHeure(DateTime heure) =>
    '${heure.hour.toString().padLeft(2, '0')}:${heure.minute.toString().padLeft(2, '0')}';

String formaterCompteARebours(S s, Duration duree) {
  final heures = duree.inHours;
  final minutes = duree.inMinutes.remainder(60);
  if (heures > 0) {
    return s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'));
  }
  return s.priereCompteAReboursM(minutes < 1 ? 1 : minutes);
}

/// Nom de la ville la plus proche ; au-delà de 60 km, les coordonnées.
String libelleLieu(S s, DonneesPosition position, LieuProche? lieu) {
  if (lieu != null && lieu.distanceKm <= 15) return lieu.ville.libelle;
  if (lieu != null && lieu.distanceKm <= 60) {
    return s.lieuPresDe(lieu.ville.libelle);
  }
  final format = NumberFormat('0.00', s.localeName);
  return s.lieuCoordonnees(
    format.format(position.latitude.abs()),
    position.latitude >= 0 ? s.abrevNord : s.abrevSud,
    format.format(position.longitude.abs()),
    position.longitude >= 0 ? s.abrevEst : s.abrevOuest,
  );
}

/// Date hégirienne affichée ; si le réglage l'indique, elle passe au
/// lendemain dès le Maghrib.
HijriCalendar dateHegirienne(
  DateTime maintenant, {
  bool changeAuMaghrib = false,
  DateTime? maghrib,
}) {
  final apresMaghrib =
      changeAuMaghrib && maghrib != null && !maintenant.isBefore(maghrib);
  final jour = apresMaghrib
      ? DateTime(maintenant.year, maintenant.month, maintenant.day + 1)
      : maintenant;
  return HijriCalendar.fromDate(jour);
}

String formaterDateHegirienne(S s, HijriCalendar date) =>
    '${date.hDay} ${nomMoisHegirien(s, date.hMonth)} ${date.hYear}';

String formaterDateGregorienne(S s, DateTime date) =>
    DateFormat.yMMMMEEEEd(s.localeName).format(date);
