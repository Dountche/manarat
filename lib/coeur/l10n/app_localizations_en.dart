// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get nomApp => 'Manārat';

  @override
  String get navAccueil => 'Home';

  @override
  String get navCoran => 'Quran';

  @override
  String get navPriere => 'Prayer';

  @override
  String get navDua => 'Du\'a';

  @override
  String get navApprendre => 'Learn';

  @override
  String get accueilSalutation => 'As Salamou\'alaykoum';

  @override
  String get accueilProchainePriere => 'Next prayer';

  @override
  String get accueilHadithDuJour => 'Hadith of the day';

  @override
  String get accueilReprendre => 'Resume';

  @override
  String get profil => 'Profile';

  @override
  String get reglages => 'Settings';

  @override
  String get themeClair => 'Light';

  @override
  String get themeSombre => 'Dark';

  @override
  String get themeLecture => 'Reading';

  @override
  String get themeSysteme => 'System';

  @override
  String get themeLibelle => 'Theme';

  @override
  String get langueLibelle => 'Language';

  @override
  String get rechercher => 'Search';

  @override
  String get favoris => 'Favorites';

  @override
  String get telecharger => 'Download';

  @override
  String get partager => 'Share';

  @override
  String get annuler => 'Cancel';

  @override
  String get confirmer => 'Confirm';

  @override
  String get reessayer => 'Retry';

  @override
  String get fermer => 'Close';

  @override
  String get suivant => 'Next';

  @override
  String get precedent => 'Previous';

  @override
  String get voirTout => 'See all';

  @override
  String get bientotDisponible => 'Coming soon';

  @override
  String get coranSourate => 'Surah';

  @override
  String get coranJuz => 'Juz';

  @override
  String get coranPage => 'Page';

  @override
  String get coranModeMushaf => 'Mushaf';

  @override
  String get coranModeVerset => 'Verse by verse';

  @override
  String get coranPointArret => 'Bookmark';

  @override
  String get coranTafsir => 'Tafsir';

  @override
  String get coranRecitateur => 'Reciter';

  @override
  String get coranTraduction => 'Translation';

  @override
  String get priereHoraires => 'Prayer times';

  @override
  String get priereFajr => 'Fajr';

  @override
  String get priereChourouq => 'Sunrise';

  @override
  String get priereDhuhr => 'Dhuhr';

  @override
  String get priereAsr => 'Asr';

  @override
  String get priereMaghrib => 'Maghrib';

  @override
  String get priereIsha => 'Isha';

  @override
  String get priereQibla => 'Qibla';

  @override
  String get priereCalendrier => 'Hijri calendar';

  @override
  String get priereReglages => 'Settings';

  @override
  String priereProchaineDans(String name) {
    return '$name in';
  }

  @override
  String priereCompteAReboursH(int h, String m) {
    return '${h}h ${m}min';
  }

  @override
  String priereCompteAReboursM(int m) {
    return '${m}min';
  }

  @override
  String get priereLocalisationAuto => 'Auto or manual location';

  @override
  String get priereMethodeCalcul => 'Calculation method';

  @override
  String get priereEcoleAsr => 'School (Asr)';

  @override
  String get priereEcoleStandard => 'Standard';

  @override
  String get priereEcoleHanafi => 'Hanafi';

  @override
  String get priereReglagesAdhan => 'Adhan settings';

  @override
  String get priereRappelAvant => 'Remind before';

  @override
  String priereDirectionQibla(String degrees, String direction) {
    return '$degrees° $direction';
  }

  @override
  String get priereInstructionQibla => 'Hold your phone flat';

  @override
  String get priereToutesPassees => 'All prayers have passed';

  @override
  String get suiviTitre => 'Tracking';

  @override
  String get suiviJeune => 'Fasting';

  @override
  String get suiviJeuneEnregistre => 'Fasting day recorded';

  @override
  String get suiviToucherPourMarquer => 'Tap to mark fasting';

  @override
  String get suiviAujourdhui => 'Today';

  @override
  String get suiviSerie => 'Streak';

  @override
  String suiviJours(int n) {
    return '$n d';
  }

  @override
  String get duaThemes => 'Supplication themes';

  @override
  String get duaMatinSoir => 'Morning & evening';

  @override
  String get duaTasbih => 'Tasbih';

  @override
  String get duaNomsDAllah => '99 names of Allah';

  @override
  String get duaDhikr => 'Dhikr';

  @override
  String get apprendreCours => 'Courses';

  @override
  String get apprendreFiqh => 'Fiqh';

  @override
  String get apprendreAqida => 'Creed';

  @override
  String get apprendreHistoire => 'History';

  @override
  String get apprendreArabe => 'Arabic';

  @override
  String get apprendreSunnah => 'Sunnah';

  @override
  String get apprendreQuiz => 'Assessment';

  @override
  String get apprendreProgression => 'Progress';

  @override
  String get apprendreDecouvrir => 'Discover';

  @override
  String get apprendreVerrouille => 'Locked';

  @override
  String get apprendreValide => 'Validated';

  @override
  String get apprendreEnCours => 'In progress';

  @override
  String get profilTitre => 'My profile';

  @override
  String get profilInvite => 'Guest';

  @override
  String get profilCreerCompte => 'Create an account';

  @override
  String get profilExporterDonnees => 'Export my data';

  @override
  String get profilSupprimerCompte => 'Delete my account';

  @override
  String get profilSuivi => 'Fasting & prayer tracking';

  @override
  String get profilPlanLecture => 'Reading plan';

  @override
  String get suiviPrieresDuJour => 'Today\'s prayers';

  @override
  String suiviPrieresSur(int fait, int total) {
    return '$fait / $total';
  }

  @override
  String get suiviJeuneRamadan => 'Ramadan';

  @override
  String get suiviJeuneSurerogatoires => 'Supererogatory';

  @override
  String get suiviJeuneARattraper => 'To make up';

  @override
  String get suiviCetteSemaine => 'This week';

  @override
  String get suiviPlanLectureTitre => 'Reading plan';

  @override
  String get reglagesLangue => 'Language';

  @override
  String get reglagesTheme => 'Theme';

  @override
  String get reglagesTailleTexte => 'Text size';

  @override
  String get reglagesNotifications => 'Notifications';

  @override
  String get reglagesContrasteEleve => 'High contrast';

  @override
  String get reglagesAPropos => 'About';

  @override
  String get reglagesAProposSousTitre =>
      'Open source · licences · report a bug';

  @override
  String get reglagesLecteurEcran => 'Screen reader';

  @override
  String get priereChangerLieu => 'Change location';

  @override
  String get priereCalendrierNote =>
      'Hijri dates are calculated and may differ by ±1 day from local moon sighting.';

  @override
  String get priereEvenementRamadan => 'Ramadan (draft)';

  @override
  String get priereEvenementAidFitr => 'Eid al-Fitr (draft)';

  @override
  String get priereEvenementAidAdha => 'Eid al-Adha (draft)';

  @override
  String get priereEvenementAchoura => 'Ashura (draft)';

  @override
  String get priereEvenementMawlid => 'Mawlid (draft)';

  @override
  String get priereMoisPrecedent => 'Previous month';

  @override
  String get priereMoisSuivant => 'Next month';

  @override
  String get priereNotificationsActives => 'Prayer notifications enabled';

  @override
  String get priereNotificationsDesactivees => 'Notifications disabled';

  @override
  String get priereAucunRappel => 'No reminder';

  @override
  String priereRappelMinutes(int m) {
    return '$m min before';
  }

  @override
  String get priereAdhanDefaut => 'Default';

  @override
  String get priereNotifParPriere => 'Per-prayer notification';

  @override
  String get priereChourouqNote => 'Sunrise';

  @override
  String get priereQiblaNonDisponible => 'Compass not available on this device';

  @override
  String get priereAjustements => 'Manual adjustment ± minutes';

  @override
  String get jeuneQuestion => 'Did you fast this day?';

  @override
  String get jeuneRamadan => 'Ramadan';

  @override
  String get jeuneSurerogatoire => 'Supererogatory';

  @override
  String get jeuneRattrapage => 'Make-up';

  @override
  String get jeuneNon => 'Not fasted';

  @override
  String get jeuneSupprimer => 'Remove';

  @override
  String get jeuneARattraper => 'To make up';

  @override
  String get jeuneDecalageRamadan => 'Ramadan start offset';

  @override
  String jeuneDecalageJour(int n) {
    return '$n day';
  }

  @override
  String get calendrierChangeDateMaghrib => 'Hijri date changes at Maghrib';

  @override
  String get calendrierChangeDateMinuit => 'Hijri date changes at midnight';

  @override
  String suiviSerieJours(int n) {
    return '$n d';
  }

  @override
  String get suiviPrieresEtJeune => 'Fasting & prayer tracking';

  @override
  String get profilEffacerDonnees => 'Erase my local data';

  @override
  String get profilEffacerConfirmation =>
      'All local data (prayers, fasting, settings) will be deleted. This action cannot be undone.';

  @override
  String get profilEffacerBouton => 'Erase';

  @override
  String get suiviPriereFuture => 'Not yet time';

  @override
  String get jeuneOui => 'Fasted';

  @override
  String get hadithNiyyahIntro => 'The Prophet ﷺ said:';

  @override
  String get hadithNiyyahTexte =>
      '\"Actions are but by intentions, and every person will have only what they intended.\"';

  @override
  String get hadithNiyyahSource =>
      'Reported by Al-Bukhārī & Muslim — Book of Revelation, hadith no. 1';
}
