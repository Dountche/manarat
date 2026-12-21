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
  String get bientot => 'Soon';

  @override
  String get oui => 'Yes';

  @override
  String get non => 'No';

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
  String get priereAbrevFajr => 'F';

  @override
  String get priereAbrevDhuhr => 'D';

  @override
  String get priereAbrevAsr => 'A';

  @override
  String get priereAbrevMaghrib => 'M';

  @override
  String get priereAbrevIsha => 'I';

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
  String get priereCalcul => 'Prayer time calculation';

  @override
  String get priereMethodeCalcul => 'Calculation method';

  @override
  String get priereEcoleAsr => 'School (Asr)';

  @override
  String get priereEcoleStandard => 'Standard';

  @override
  String get priereEcoleStandardDetail =>
      'Standard (Shafi\'i, Maliki, Hanbali)';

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
  String get methodeLigueIslamique => 'Muslim World League';

  @override
  String get methodeEgypte => 'Egyptian General Authority';

  @override
  String get methodeKarachi => 'University of Karachi';

  @override
  String get methodeUmmAlQura => 'Umm al-Qura (Makkah)';

  @override
  String get methodeDubai => 'Dubai';

  @override
  String get methodeQatar => 'Qatar';

  @override
  String get methodeKoweit => 'Kuwait';

  @override
  String get methodeMoonsighting => 'Moonsighting Committee';

  @override
  String get methodeSingapour => 'Singapore';

  @override
  String get methodeTurquie => 'Turkey (Diyanet)';

  @override
  String get methodeTeheran => 'Institute of Geophysics, Tehran';

  @override
  String get methodeAmeriqueNord => 'ISNA (North America)';

  @override
  String get moisHegirien1 => 'Muharram';

  @override
  String get moisHegirien2 => 'Safar';

  @override
  String get moisHegirien3 => 'Rabi\' al-Awwal';

  @override
  String get moisHegirien4 => 'Rabi\' al-Thani';

  @override
  String get moisHegirien5 => 'Jumada al-Ula';

  @override
  String get moisHegirien6 => 'Jumada al-Thani';

  @override
  String get moisHegirien7 => 'Rajab';

  @override
  String get moisHegirien8 => 'Sha\'ban';

  @override
  String get moisHegirien9 => 'Ramadan';

  @override
  String get moisHegirien10 => 'Shawwal';

  @override
  String get moisHegirien11 => 'Dhu al-Qi\'dah';

  @override
  String get moisHegirien12 => 'Dhu al-Hijjah';

  @override
  String get dirN => 'N';

  @override
  String get dirNE => 'NE';

  @override
  String get dirE => 'E';

  @override
  String get dirSE => 'SE';

  @override
  String get dirS => 'S';

  @override
  String get dirSO => 'SW';

  @override
  String get dirO => 'W';

  @override
  String get dirNO => 'NW';

  @override
  String get abrevNord => 'N';

  @override
  String get abrevSud => 'S';

  @override
  String get abrevEst => 'E';

  @override
  String get abrevOuest => 'W';

  @override
  String get localisationTitre => 'Your location';

  @override
  String get localisationExplication =>
      'Manārat needs your approximate location to calculate prayer times and the Qibla direction. It stays on your phone and is never sent.';

  @override
  String get localisationAutoriser => 'Allow location';

  @override
  String get localisationRecherche => 'Finding your location…';

  @override
  String get localisationRefusee =>
      'You denied location access. Allow it or choose a city.';

  @override
  String get localisationBloquee =>
      'Location access is blocked. Allow it in your phone settings or choose a city.';

  @override
  String get localisationOuvrirReglages => 'Open settings';

  @override
  String get localisationGpsCoupe =>
      'Location is turned off on your phone. Turn it on or choose a city.';

  @override
  String get localisationActiver => 'Turn on location';

  @override
  String get localisationEchec =>
      'Location not found for now. Try again or choose a city.';

  @override
  String get localisationChoisirVille => 'Choose a city';

  @override
  String get localisationDernierePosition => 'Using last known location.';

  @override
  String get localisationUtiliserMaPosition => 'Use my location';

  @override
  String get localisationRechercherVille => 'Search for a city';

  @override
  String get localisationAucuneVille => 'No city found.';

  @override
  String get localisationRequiseHoraires =>
      'Set your location to see prayer times';

  @override
  String get localisationRequiseQibla =>
      'Set your location to find the Qibla direction.';

  @override
  String get localisationNonDefinie => 'Location not set';

  @override
  String get localisationModeAuto => 'Automatic location';

  @override
  String get localisationModeManuel => 'Chosen city';

  @override
  String get localisationModeApproximatif => 'Approximate location';

  @override
  String get localisationPreciser =>
      'Approximate location: tap to allow precise location (exact district).';

  @override
  String get localisationChanger => 'Change';

  @override
  String lieuPresDe(String lieu) {
    return 'Near $lieu';
  }

  @override
  String lieuCoordonnees(String lat, String ns, String lon, String eo) {
    return '$lat° $ns · $lon° $eo';
  }

  @override
  String get qiblaDepuisNord => 'from true north';

  @override
  String get qiblaOuvrirBoussole => 'Open the compass';

  @override
  String get qiblaFaceA => 'You are facing the Qibla';

  @override
  String qiblaTournerDroite(int degres) {
    return 'Turn $degres° to the right';
  }

  @override
  String qiblaTournerGauche(int degres) {
    return 'Turn $degres° to the left';
  }

  @override
  String get qiblaCalibrer =>
      'Calibrate your compass: slowly draw a figure 8 with your phone, away from metal objects and electrical devices.';

  @override
  String get qiblaCommentCalibrer => 'How to calibrate the compass?';

  @override
  String qiblaDirectionStatique(String degres) {
    return 'The Qibla is $degres° from true north, clockwise.';
  }

  @override
  String get qiblaLectureBoussole => 'Reading the compass…';

  @override
  String qiblaFiabilite(String niveau) {
    return 'Reliability: $niveau';
  }

  @override
  String get qiblaFiabiliteHaute => 'high';

  @override
  String get qiblaFiabiliteMoyenne => 'medium';

  @override
  String get qiblaFiabiliteFaible => 'low';

  @override
  String get qiblaFiabiliteInconnue => 'unknown';

  @override
  String get suiviTitre => 'Tracking';

  @override
  String get suiviJeune => 'Fasting';

  @override
  String get suiviJeuneEnregistre => 'Fasting day recorded';

  @override
  String get suiviToucherPourMarquer => 'Tap to mark fasting';

  @override
  String get suiviJourAVenir => 'Upcoming day';

  @override
  String get suiviAujourdhui => 'Today';

  @override
  String get suiviSerie => 'Streak';

  @override
  String suiviJours(int n) {
    return '$n d';
  }

  @override
  String get suiviPositionRequise =>
      'Set your location to check off today\'s prayers.';

  @override
  String get suiviEvenementsMois => 'This month\'s events';

  @override
  String get contenuBrouillon => 'draft';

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
  String get priereEvenementNouvelAn => 'Islamic New Year';

  @override
  String get priereEvenementRamadan => 'Start of Ramadan';

  @override
  String get priereEvenementAidFitr => 'Eid al-Fitr';

  @override
  String get priereEvenementAidAdha => 'Eid al-Adha';

  @override
  String get priereEvenementAchoura => 'Ashura';

  @override
  String get priereEvenementMawlid => 'Mawlid';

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
  String priereAjustementValeur(String valeur) {
    return '$valeur min';
  }

  @override
  String get ajustementMoins => 'Decrease';

  @override
  String get ajustementPlus => 'Increase';

  @override
  String get notifSonAdhan => 'Adhan sound';

  @override
  String get sonAdhanSysteme => 'Phone\'s default sound';

  @override
  String get sonAdhanSilencieux => 'Silent (vibration)';

  @override
  String get notifAutresAdhans => 'More adhan voices will be added later.';

  @override
  String get notifTest => 'Send a test notification';

  @override
  String get notifTestTitre => 'Test notification';

  @override
  String get notifTestCorps => 'Adhan notifications work on this phone.';

  @override
  String notifTitreAdhan(String priere, String heure) {
    return '$priere · $heure';
  }

  @override
  String get notifCorpsAdhan => 'It is time for prayer.';

  @override
  String notifTitreRappel(String priere, int minutes) {
    return '$priere in $minutes min';
  }

  @override
  String notifCorpsRappel(String heure) {
    return 'At $heure';
  }

  @override
  String notifCanalAdhan(String son) {
    return 'Adhan — $son';
  }

  @override
  String get notifCanalAdhanDescription =>
      'Notification at the time of each prayer';

  @override
  String get notifCanalRappel => 'Reminders before prayer';

  @override
  String get notifCanalRappelDescription =>
      'Reminder a few minutes before each prayer';

  @override
  String get notifIndisponibles => 'Notifications not available on this device';

  @override
  String get notifNonAutorisees => 'Notifications not allowed';

  @override
  String get notifPermissionTitre => 'Adhan notifications';

  @override
  String get notifPermissionExplication =>
      'Allow notifications to be alerted at the time of each prayer, even when your phone is locked.';

  @override
  String get notifAutoriser => 'Allow notifications';

  @override
  String get notifRefusees =>
      'Notifications denied. You can allow them in your phone settings.';

  @override
  String get notifModeExact => 'Exact alarms: on the minute';

  @override
  String get notifModeInexact =>
      'Exact alarms not allowed: notifications may arrive a few minutes late';

  @override
  String get notifAlarmesExactesExplication =>
      'For notifications on the minute, allow \"Alarms & reminders\" for Manārat.';

  @override
  String get notifAutoriserAlarmes => 'Allow exact alarms';

  @override
  String get notifFiabiliteTitre => 'Notification reliability';

  @override
  String get notifFiabiliteSuggestion =>
      'On some phones, battery saving blocks scheduled notifications.';

  @override
  String get notifFiabiliteVoir => 'Tips';

  @override
  String get notifFiabiliteIntro =>
      'On some phones (Xiaomi, Redmi, POCO, Huawei, Oppo, Vivo…), battery saving removes scheduled notifications. To receive the adhan on time:';

  @override
  String get notifFiabiliteEtape1 =>
      'Allow Manārat to start automatically (autostart).';

  @override
  String get notifFiabiliteEtape2 =>
      'Battery: choose \"No restrictions\" for Manārat.';

  @override
  String get notifFiabiliteEtape3 =>
      'Lock Manārat in recent apps (padlock icon).';

  @override
  String get notifFiabiliteOuvrir => 'Open app settings';

  @override
  String get notifFiabiliteNote =>
      'The exact name of these settings varies by phone. Autostart is often found in the Security app.';

  @override
  String get notifDiagnostic => 'Notification diagnostics';

  @override
  String get notifDiagDisponible => 'Notifications available';

  @override
  String get notifDiagAutorisees => 'Notifications allowed';

  @override
  String get notifDiagExactes => 'Exact alarms';

  @override
  String notifDiagEnAttente(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pending notifications on the device',
      one: '1 pending notification on the device',
      zero: 'No pending notification on the device',
    );
    return '$_temp0';
  }

  @override
  String notifDiagDerniere(String date) {
    return 'Last scheduled: $date';
  }

  @override
  String notifPlanifieesNombre(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n scheduled notifications',
      one: '1 scheduled notification',
      zero: 'No scheduled notification',
    );
    return '$_temp0';
  }

  @override
  String get notifAucunePlanifiee => 'No scheduled notification.';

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
  String get jeuneOui => 'Fasted';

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
  String get suiviPriereFuture => 'Not yet time';

  @override
  String get profilEffacerDonnees => 'Erase my local data';

  @override
  String get profilEffacerConfirmation =>
      'The following will be deleted from this phone:\n• your prayer log\n• your fasting log\n• your tasbih counts\n• all your settings: first name, theme, language, text size, chosen location, prayer time calculation, adhan and reminders\n• scheduled prayer notifications\n\nThis cannot be undone.';

  @override
  String get profilEffacerBouton => 'Erase';

  @override
  String get hadithNiyyahIntro => 'The Prophet ﷺ said:';

  @override
  String get hadithNiyyahTexte =>
      '\"Actions are but by intentions, and every person will have only what they intended.\"';

  @override
  String get hadithNiyyahSource =>
      'Reported by Al-Bukhārī & Muslim — Book of Revelation, hadith no. 1';

  @override
  String get reglagesTailleNormal => 'Normal';

  @override
  String get reglagesTailleGrand => 'Large';

  @override
  String get reglagesTailleTresGrand => 'Extra large';

  @override
  String get reglagesApercuTexte =>
      'Preview: the app\'s text is shown at this size.';

  @override
  String get reglagesTelechargements => 'Downloads';

  @override
  String get telechargementsVide =>
      'No downloads yet. The Quran and audio will appear here.';

  @override
  String telechargementsEspace(int taille) {
    return 'Space used: $taille MB';
  }

  @override
  String get reglagesLecteurDetecte => 'Detected';

  @override
  String get reglagesLecteurNonDetecte => 'Not detected';

  @override
  String get reglagesLecteurExplication =>
      'Manārat works with TalkBack (Android) and VoiceOver (iPhone): buttons, prayer times and counters are announced. The screen reader is turned on in your phone\'s accessibility settings.';

  @override
  String get reglagesContrasteSysteme => 'Turned on by your phone';

  @override
  String get notifAutorisees => 'Notifications allowed';

  @override
  String get langueFrancais => 'Français';

  @override
  String get langueAnglais => 'English';

  @override
  String get langueArabe => 'العربية';

  @override
  String get widgetProchainePriere => 'Next prayer';

  @override
  String get widgetDans => 'in %s';

  @override
  String get widgetSansPosition => 'Open Manārat to set your location';

  @override
  String get widgetAOuvrir => 'Open Manārat to refresh';

  @override
  String get widgetPrieres => 'Prayers';

  @override
  String get widgetJeune => 'Fast';

  @override
  String get widgetPasDeJeune => 'No fast logged';

  @override
  String widgetPriereFaite(String priere) {
    return '$priere: done';
  }

  @override
  String widgetPriereNonFaite(String priere) {
    return '$priere: not logged';
  }

  @override
  String accueilSalutationPrenom(String prenom) {
    return 'As Salamou\'alaykoum, $prenom';
  }

  @override
  String get profilDonneesLocales => 'Your data stays on this phone.';

  @override
  String profilSerie(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n-day streak',
      one: '1-day streak',
    );
    return '$_temp0';
  }

  @override
  String get profilSerieZero => 'Start your streak today';

  @override
  String get profilPrenomTitre => 'Your first name';

  @override
  String get profilPrenomAide =>
      'Optional. It stays on this phone and is never sent.';

  @override
  String get profilModifierPrenom => 'Edit first name';

  @override
  String get enregistrer => 'Save';

  @override
  String get profilExportSujet => 'My Manārat data';

  @override
  String get profilExportErreur => 'The export could not be prepared.';

  @override
  String get profilEffacerFait => 'Local data deleted';

  @override
  String get aProposTitre => 'About';

  @override
  String get aProposSlogan => 'Free, no ads, no tracking, open source';

  @override
  String aProposVersion(String version, String build) {
    return 'Version $version (build $build)';
  }

  @override
  String get aProposCredits => 'Credits & licences';

  @override
  String get aProposConfidentialite => 'Privacy policy';

  @override
  String get aProposSignaler => 'Report a problem';

  @override
  String get aProposCodeSource => 'Source code';

  @override
  String get creditsPolices => 'Fonts';

  @override
  String get creditsIcones => 'Icons';

  @override
  String get creditsIconesPerso =>
      'Custom icons (Kaaba, mihrab, minaret, mushaf, tasbih…) drawn for Manārat in the Lucide style.';

  @override
  String get creditsCalcul => 'Prayer time calculation';

  @override
  String get creditsCalendrier => 'Hijri calendar';

  @override
  String get creditsLicencesPaquets => 'Package licences';

  @override
  String get creditsLicencesPaquetsDetail =>
      'Full licences of libraries and fonts';

  @override
  String get signalerCategorie => 'Category';

  @override
  String get signalerBug => 'Bug';

  @override
  String get signalerContenu => 'Content error';

  @override
  String get signalerSuggestion => 'Suggestion';

  @override
  String get signalerMessage => 'Your message';

  @override
  String get signalerInclureInfos => 'Include app version and system';

  @override
  String get signalerEcrire => 'Write the e-mail';

  @override
  String get signalerAide =>
      'Your e-mail app opens with the message ready; nothing is sent without you.';

  @override
  String get signalerAucuneAppli => 'No e-mail app found.';

  @override
  String get texteNonCharge => 'The text could not be loaded.';

  @override
  String get lienNonOuvert => 'The link could not be opened.';

  @override
  String tasbihObjectif(int n) {
    return 'Goal: $n';
  }

  @override
  String get tasbihSansObjectif => 'No goal';

  @override
  String get tasbihLibre => 'Free';

  @override
  String tasbihCompter(int n) {
    return 'Count, $n';
  }

  @override
  String tasbihObjectifAtteint(int n) {
    return 'Goal reached: $n';
  }

  @override
  String get tasbihRemettreAZero => 'Reset';

  @override
  String get tasbihRemettreConfirmation =>
      'Go back to the start of the series with the counter at zero? Today\'s count and the total are kept.';

  @override
  String get tasbihAnnuler => 'Undo last';

  @override
  String get tasbihAujourdhui => 'Today';

  @override
  String get tasbihTotal => 'Total';

  @override
  String get tasbihPhraseLibre => 'No phrase (free)';

  @override
  String get tasbihReglages => 'Tasbih settings';

  @override
  String get tasbihVibration => 'Vibration';

  @override
  String get tasbihEcranAllume => 'Keep screen on';

  @override
  String get duaTasbihDetail => 'Counter and goal';

  @override
  String get duaInvocations => 'Invocations';

  @override
  String get tasbihSon => 'Beep at goal';

  @override
  String get tasbihChoisirSerie => 'Choose the dhikr';

  @override
  String get tasbihChoisirSerieAide =>
      'Tick one or more dhikr: they follow in this order.';

  @override
  String get tasbihValider => 'Confirm';

  @override
  String tasbihEtape(int n, int total) {
    return '$n / $total';
  }

  @override
  String get tasbihToucherSuivant => 'Tap the circle for the next dhikr';

  @override
  String get tasbihToucherRecommencer =>
      'Series complete — tap the circle to start again';

  @override
  String tasbihSeriesTerminees(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n series complete',
      one: '1 series complete',
    );
    return '$_temp0';
  }

  @override
  String tasbihCompterSuivant(int n) {
    return 'Goal reached, $n. Tap for the next dhikr';
  }

  @override
  String get tasbihDefilerAide => 'Swipe up or down to change dhikr';

  @override
  String get priereSoubh => 'Subh';

  @override
  String get priereAbrevSoubh => 'S';

  @override
  String get profilNiveauArabe => 'Arabic level';

  @override
  String get profilBadges => 'Badges';

  @override
  String get profilFavoris => 'Favourites';

  @override
  String suiviBarreJour(String jour, int fait) {
    return '$jour: $fait of 5 prayers';
  }

  @override
  String get profilFaq => 'Frequently asked questions';

  @override
  String get lancementPromesse => 'A beacon for every step';

  @override
  String get lancementEngagements => 'Free · No ads · Open source';
}
