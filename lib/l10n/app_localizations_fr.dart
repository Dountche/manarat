// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class SFr extends S {
  SFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Manâra';

  @override
  String get navHome => 'Accueil';

  @override
  String get navQuran => 'Coran';

  @override
  String get navPrayer => 'Prière';

  @override
  String get navDua => 'Du\'a';

  @override
  String get navLearn => 'Apprendre';

  @override
  String get homeGreeting => 'As Salamou\'alaykoum';

  @override
  String get homeNextPrayer => 'Prochaine prière';

  @override
  String get homeHadithOfDay => 'Hadith du jour';

  @override
  String get homeResume => 'Reprendre';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Paramètres';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeReading => 'Lecture';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLabel => 'Thème';

  @override
  String get languageLabel => 'Langue';

  @override
  String get search => 'Rechercher';

  @override
  String get favorites => 'Favoris';

  @override
  String get download => 'Télécharger';

  @override
  String get share => 'Partager';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get retry => 'Réessayer';

  @override
  String get close => 'Fermer';

  @override
  String get next => 'Suivant';

  @override
  String get previous => 'Précédent';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get quranSurah => 'Sourate';

  @override
  String get quranJuz => 'Juz';

  @override
  String get quranPage => 'Page';

  @override
  String get quranMushafMode => 'Mushaf';

  @override
  String get quranVerseMode => 'Verset par verset';

  @override
  String get quranBookmark => 'Point d\'arrêt';

  @override
  String get quranTafsir => 'Tafsir';

  @override
  String get quranReciter => 'Récitateur';

  @override
  String get quranTranslation => 'Traduction';

  @override
  String get prayerTimes => 'Horaires de prière';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerChourouq => 'Chourouq';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerQibla => 'Qibla';

  @override
  String get prayerCalendar => 'Calendrier hégirien';

  @override
  String get prayerSettings => 'Réglages';

  @override
  String prayerNextIn(String name) {
    return '$name dans';
  }

  @override
  String prayerCountdownH(int h, String m) {
    return '${h}h ${m}min';
  }

  @override
  String prayerCountdownM(int m) {
    return '${m}min';
  }

  @override
  String get prayerLocationAuto => 'Localisation auto ou manuelle';

  @override
  String get prayerMethodLabel => 'Méthode de calcul';

  @override
  String get prayerSchoolLabel => 'École (Asr)';

  @override
  String get prayerSchoolStandard => 'Standard';

  @override
  String get prayerSchoolHanafi => 'Hanafi';

  @override
  String get prayerAdhanSettings => 'Réglages adhan';

  @override
  String get prayerReminderBefore => 'Rappel avant';

  @override
  String prayerQiblaDirection(String degrees, String direction) {
    return '$degrees° $direction';
  }

  @override
  String get prayerQiblaInstruction => 'Oriente ton téléphone à plat';

  @override
  String get prayerAllPassed => 'Toutes les prières sont passées';

  @override
  String get trackingTitle => 'Suivi';

  @override
  String get trackingFasting => 'Jeûne';

  @override
  String get trackingFastRecorded => 'Journée de jeûne enregistrée';

  @override
  String get trackingFastTap => 'Appuyer pour marquer le jeûne';

  @override
  String get trackingToday => 'Aujourd\'hui';

  @override
  String get trackingStreak => 'Série';

  @override
  String trackingDays(int n) {
    return '$n j';
  }

  @override
  String get duaThemes => 'Thèmes d\'invocations';

  @override
  String get duaMornEvn => 'Matin & soir';

  @override
  String get duaTasbih => 'Tasbih';

  @override
  String get duaNamesOfAllah => '99 noms d\'Allah';

  @override
  String get duaDhikr => 'Dhikr';

  @override
  String get learnCourses => 'Cours';

  @override
  String get learnFiqh => 'Fiqh';

  @override
  String get learnAqida => 'Croyance';

  @override
  String get learnHistory => 'Histoire';

  @override
  String get learnArabic => 'Arabe';

  @override
  String get learnSunnah => 'Sunnah';

  @override
  String get learnQuiz => 'Évaluation';

  @override
  String get learnProgress => 'Progression';

  @override
  String get learnDiscover => 'Espace découverte';

  @override
  String get learnLocked => 'Verrouillé';

  @override
  String get learnValidated => 'Validé';

  @override
  String get learnInProgress => 'En cours';
}
