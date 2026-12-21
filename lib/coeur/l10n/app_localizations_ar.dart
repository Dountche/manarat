// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class SAr extends S {
  SAr([String locale = 'ar']) : super(locale);

  @override
  String get nomApp => 'منارات';

  @override
  String get navAccueil => 'الرئيسية';

  @override
  String get navCoran => 'القرآن';

  @override
  String get navPriere => 'الصلاة';

  @override
  String get navDua => 'الدعاء';

  @override
  String get navApprendre => 'التعلّم';

  @override
  String get accueilSalutation => 'السّلام عليكم';

  @override
  String get accueilProchainePriere => 'الصلاة القادمة';

  @override
  String get accueilHadithDuJour => 'حديث اليوم';

  @override
  String get accueilReprendre => 'متابعة';

  @override
  String get profil => 'الملف الشخصي';

  @override
  String get reglages => 'الإعدادات';

  @override
  String get themeClair => 'فاتح';

  @override
  String get themeSombre => 'داكن';

  @override
  String get themeLecture => 'قراءة';

  @override
  String get themeSysteme => 'النظام';

  @override
  String get themeLibelle => 'المظهر';

  @override
  String get langueLibelle => 'اللغة';

  @override
  String get rechercher => 'بحث';

  @override
  String get favoris => 'المفضلة';

  @override
  String get telecharger => 'تحميل';

  @override
  String get partager => 'مشاركة';

  @override
  String get annuler => 'إلغاء';

  @override
  String get confirmer => 'تأكيد';

  @override
  String get reessayer => 'إعادة المحاولة';

  @override
  String get fermer => 'إغلاق';

  @override
  String get suivant => 'التالي';

  @override
  String get precedent => 'السابق';

  @override
  String get voirTout => 'عرض الكل';

  @override
  String get bientotDisponible => 'قريبًا';

  @override
  String get bientot => 'قريبًا';

  @override
  String get oui => 'Yes';

  @override
  String get non => 'No';

  @override
  String get coranSourate => 'سورة';

  @override
  String get coranJuz => 'جزء';

  @override
  String get coranPage => 'صفحة';

  @override
  String get coranModeMushaf => 'مصحف';

  @override
  String get coranModeVerset => 'آية بآية';

  @override
  String get coranPointArret => 'علامة مرجعية';

  @override
  String get coranTafsir => 'تفسير';

  @override
  String get coranRecitateur => 'القارئ';

  @override
  String get coranTraduction => 'ترجمة';

  @override
  String get priereHoraires => 'مواقيت الصلاة';

  @override
  String get priereFajr => 'الفجر';

  @override
  String get priereChourouq => 'الشروق';

  @override
  String get priereDhuhr => 'الظهر';

  @override
  String get priereAsr => 'العصر';

  @override
  String get priereMaghrib => 'المغرب';

  @override
  String get priereIsha => 'العشاء';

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
  String get priereQibla => 'القبلة';

  @override
  String get priereCalendrier => 'التقويم الهجري';

  @override
  String get priereReglages => 'الإعدادات';

  @override
  String priereProchaineDans(String name) {
    return '$name بعد';
  }

  @override
  String priereCompteAReboursH(int h, String m) {
    return '$h سا $m د';
  }

  @override
  String priereCompteAReboursM(int m) {
    return '$m د';
  }

  @override
  String get priereLocalisationAuto => 'تحديد الموقع تلقائي أو يدوي';

  @override
  String get priereCalcul => 'Prayer time calculation';

  @override
  String get priereMethodeCalcul => 'طريقة الحساب';

  @override
  String get priereEcoleAsr => 'المذهب (العصر)';

  @override
  String get priereEcoleStandard => 'قياسي';

  @override
  String get priereEcoleStandardDetail =>
      'Standard (Shafi\'i, Maliki, Hanbali)';

  @override
  String get priereEcoleHanafi => 'حنفي';

  @override
  String get priereReglagesAdhan => 'إعدادات الأذان';

  @override
  String get priereRappelAvant => 'تذكير قبل';

  @override
  String priereDirectionQibla(String degrees, String direction) {
    return '$degrees° $direction';
  }

  @override
  String get priereInstructionQibla => 'ضع هاتفك بشكل مسطّح';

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
  String get moisHegirien1 => 'محرم';

  @override
  String get moisHegirien2 => 'صفر';

  @override
  String get moisHegirien3 => 'ربيع الاول';

  @override
  String get moisHegirien4 => 'ربيع الثاني';

  @override
  String get moisHegirien5 => 'جمادى الأول';

  @override
  String get moisHegirien6 => 'جمادى الثاني';

  @override
  String get moisHegirien7 => 'رجب';

  @override
  String get moisHegirien8 => 'شعبان';

  @override
  String get moisHegirien9 => 'رمضان';

  @override
  String get moisHegirien10 => 'شوال';

  @override
  String get moisHegirien11 => 'ذو القعدة';

  @override
  String get moisHegirien12 => 'ذو الحجة';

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
  String get suiviTitre => 'المتابعة';

  @override
  String get suiviJeune => 'الصيام';

  @override
  String get suiviJeuneEnregistre => 'يوم صيام مسجّل';

  @override
  String get suiviToucherPourMarquer => 'اضغط لتسجيل الصيام';

  @override
  String get suiviJourAVenir => 'Upcoming day';

  @override
  String get suiviAujourdhui => 'اليوم';

  @override
  String get suiviSerie => 'سلسلة';

  @override
  String suiviJours(int n) {
    return '$n ي';
  }

  @override
  String get suiviPositionRequise =>
      'Set your location to check off today\'s prayers.';

  @override
  String get suiviEvenementsMois => 'This month\'s events';

  @override
  String get contenuBrouillon => 'draft';

  @override
  String get duaThemes => 'أبواب الأدعية';

  @override
  String get duaMatinSoir => 'أذكار الصباح والمساء';

  @override
  String get duaTasbih => 'تسبيح';

  @override
  String get duaNomsDAllah => 'أسماء الله الحسنى';

  @override
  String get duaDhikr => 'ذكر';

  @override
  String get apprendreCours => 'الدروس';

  @override
  String get apprendreFiqh => 'فقه';

  @override
  String get apprendreAqida => 'عقيدة';

  @override
  String get apprendreHistoire => 'تاريخ';

  @override
  String get apprendreArabe => 'العربية';

  @override
  String get apprendreSunnah => 'سنّة';

  @override
  String get apprendreQuiz => 'تقييم';

  @override
  String get apprendreProgression => 'التقدّم';

  @override
  String get apprendreDecouvrir => 'اكتشاف';

  @override
  String get apprendreVerrouille => 'مقفل';

  @override
  String get apprendreValide => 'مُصادق عليه';

  @override
  String get apprendreEnCours => 'قيد التقدّم';

  @override
  String get profilTitre => 'ملفي الشخصي';

  @override
  String get profilInvite => 'زائر';

  @override
  String get profilCreerCompte => 'إنشاء حساب';

  @override
  String get profilExporterDonnees => 'تصدير بياناتي';

  @override
  String get profilSupprimerCompte => 'حذف حسابي';

  @override
  String get profilSuivi => 'متابعة الصيام والصلاة';

  @override
  String get profilPlanLecture => 'خطة القراءة';

  @override
  String get suiviPrieresDuJour => 'صلوات اليوم';

  @override
  String suiviPrieresSur(int fait, int total) {
    return '$fait / $total';
  }

  @override
  String get suiviJeuneRamadan => 'رمضان';

  @override
  String get suiviJeuneSurerogatoires => 'نوافل';

  @override
  String get suiviJeuneARattraper => 'قضاء';

  @override
  String get suiviCetteSemaine => 'Cette semaine';

  @override
  String get suiviPlanLectureTitre => 'خطة القراءة';

  @override
  String get reglagesLangue => 'اللغة';

  @override
  String get reglagesTheme => 'المظهر';

  @override
  String get reglagesTailleTexte => 'حجم الخط';

  @override
  String get reglagesNotifications => 'الإشعارات';

  @override
  String get reglagesContrasteEleve => 'تباين عالي';

  @override
  String get reglagesAPropos => 'حول التطبيق';

  @override
  String get reglagesAProposSousTitre =>
      'مفتوح المصدر · تراخيص · الإبلاغ عن خطأ';

  @override
  String get reglagesLecteurEcran => 'قارئ الشاشة';

  @override
  String get priereChangerLieu => 'تغيير الموقع';

  @override
  String get priereCalendrierNote =>
      'التواريخ الهجرية محسوبة وقد تختلف بيوم ±١ حسب رؤية الهلال المحلية.';

  @override
  String get priereEvenementNouvelAn => 'Islamic New Year';

  @override
  String get priereEvenementRamadan => 'رمضان';

  @override
  String get priereEvenementAidFitr => 'عيد الفطر';

  @override
  String get priereEvenementAidAdha => 'عيد الأضحى';

  @override
  String get priereEvenementAchoura => 'عاشوراء';

  @override
  String get priereEvenementMawlid => 'المولد النبوي';

  @override
  String get priereMoisPrecedent => 'الشهر السابق';

  @override
  String get priereMoisSuivant => 'الشهر التالي';

  @override
  String get priereNotificationsActives => 'تنبيهات الصلاة مفعّلة';

  @override
  String get priereNotificationsDesactivees => 'التنبيهات معطّلة';

  @override
  String get priereAucunRappel => 'بدون تذكير';

  @override
  String priereRappelMinutes(int m) {
    return '$m د قبل';
  }

  @override
  String get priereAdhanDefaut => 'افتراضي';

  @override
  String get priereNotifParPriere => 'تنبيه لكل صلاة';

  @override
  String get priereChourouqNote => 'الشروق';

  @override
  String get priereQiblaNonDisponible => 'البوصلة غير متوفّرة على هذا الجهاز';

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
  String get jeuneRamadan => 'رمضان';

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
  String get jeuneARattraper => 'قضاء';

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
    return '$n ي';
  }

  @override
  String get suiviPrieresEtJeune => 'متابعة الصيام والصلاة';

  @override
  String get suiviPriereFuture => 'Not yet time';

  @override
  String get profilEffacerDonnees => 'Erase my local data';

  @override
  String get profilEffacerConfirmation =>
      'Seront effacés de ce téléphone :\n• ton journal des prières\n• ton journal des jeûnes\n• tes compteurs de tasbih\n• tous tes réglages : prénom, thème, langue, taille du texte, position choisie, calcul des horaires, adhan et rappels\n• les notifications de prière programmées\n\nCette action est irréversible.';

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
  String get reglagesTailleGrand => 'Grand';

  @override
  String get reglagesTailleTresGrand => 'Très grand';

  @override
  String get reglagesApercuTexte =>
      'Aperçu : le texte de l\'appli s\'affiche à cette taille.';

  @override
  String get reglagesTelechargements => 'Téléchargements';

  @override
  String get telechargementsVide =>
      'Aucun téléchargement pour le moment. Le Coran et l\'audio apparaîtront ici.';

  @override
  String telechargementsEspace(int taille) {
    return 'Espace utilisé : $taille Mo';
  }

  @override
  String get reglagesLecteurDetecte => 'Détecté';

  @override
  String get reglagesLecteurNonDetecte => 'Non détecté';

  @override
  String get reglagesLecteurExplication =>
      'Manārat est compatible avec TalkBack (Android) et VoiceOver (iPhone) : boutons, horaires et compteurs sont annoncés. Le lecteur d\'écran s\'active dans les réglages d\'accessibilité du téléphone.';

  @override
  String get reglagesContrasteSysteme => 'Activé par le téléphone';

  @override
  String get notifAutorisees => 'Notifications autorisées';

  @override
  String get langueFrancais => 'Français';

  @override
  String get langueAnglais => 'English';

  @override
  String get langueArabe => 'العربية';

  @override
  String get widgetProchainePriere => 'Prochaine prière';

  @override
  String get widgetDans => 'dans %s';

  @override
  String get widgetSansPosition => 'Ouvre Manārat pour choisir ta position';

  @override
  String get widgetAOuvrir => 'Ouvre Manārat pour mettre à jour';

  @override
  String get widgetPrieres => 'Prières';

  @override
  String get widgetJeune => 'Jeûne';

  @override
  String get widgetPasDeJeune => 'Pas de jeûne noté';

  @override
  String widgetPriereFaite(String priere) {
    return '$priere : accomplie';
  }

  @override
  String widgetPriereNonFaite(String priere) {
    return '$priere : non notée';
  }

  @override
  String accueilSalutationPrenom(String prenom) {
    return 'السّلام عليكم، $prenom';
  }

  @override
  String get profilDonneesLocales => 'Tes données restent sur ce téléphone.';

  @override
  String profilSerie(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'série $n jours',
      one: 'série 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get profilSerieZero => 'Commence ta série aujourd\'hui';

  @override
  String get profilPrenomTitre => 'Ton prénom';

  @override
  String get profilPrenomAide =>
      'Facultatif. Il reste sur ce téléphone et n\'est jamais envoyé.';

  @override
  String get profilModifierPrenom => 'Modifier le prénom';

  @override
  String get enregistrer => 'Enregistrer';

  @override
  String get profilExportSujet => 'Mes données Manārat';

  @override
  String get profilExportErreur => 'L\'export n\'a pas pu être préparé.';

  @override
  String get profilEffacerFait => 'Données locales effacées';

  @override
  String get aProposTitre => 'À propos';

  @override
  String get aProposSlogan =>
      'Gratuite, sans publicité, sans pistage, open source';

  @override
  String aProposVersion(String version, String build) {
    return 'Version $version (build $build)';
  }

  @override
  String get aProposCredits => 'Crédits & licences';

  @override
  String get aProposConfidentialite => 'Politique de confidentialité';

  @override
  String get aProposSignaler => 'Signaler une erreur';

  @override
  String get aProposCodeSource => 'Code source';

  @override
  String get creditsPolices => 'Polices';

  @override
  String get creditsIcones => 'Icônes';

  @override
  String get creditsIconesPerso =>
      'Icônes personnalisées (Kaaba, mihrab, minaret, mushaf, tasbih…) dessinées pour Manārat dans le style de Lucide.';

  @override
  String get creditsCalcul => 'Calcul des horaires';

  @override
  String get creditsCalendrier => 'Calendrier hégirien';

  @override
  String get creditsLicencesPaquets => 'Licences des paquets';

  @override
  String get creditsLicencesPaquetsDetail =>
      'Licences complètes des bibliothèques et des polices';

  @override
  String get signalerCategorie => 'Catégorie';

  @override
  String get signalerBug => 'Bug';

  @override
  String get signalerContenu => 'Erreur de contenu';

  @override
  String get signalerSuggestion => 'Suggestion';

  @override
  String get signalerMessage => 'Ton message';

  @override
  String get signalerInclureInfos => 'Inclure la version et le système';

  @override
  String get signalerEcrire => 'Écrire l\'e-mail';

  @override
  String get signalerAide =>
      'Ton application e-mail s\'ouvre avec le message prêt ; rien n\'est envoyé sans toi.';

  @override
  String get signalerAucuneAppli => 'Aucune application e-mail trouvée.';

  @override
  String get texteNonCharge => 'Le texte n\'a pas pu être chargé.';

  @override
  String get lienNonOuvert => 'Le lien n\'a pas pu être ouvert.';

  @override
  String tasbihObjectif(int n) {
    return 'Objectif : $n';
  }

  @override
  String get tasbihSansObjectif => 'Sans objectif';

  @override
  String get tasbihLibre => 'Libre';

  @override
  String tasbihCompter(int n) {
    return 'Compter, $n';
  }

  @override
  String tasbihObjectifAtteint(int n) {
    return 'Objectif atteint : $n';
  }

  @override
  String get tasbihRemettreAZero => 'Remettre à zéro';

  @override
  String get tasbihRemettreConfirmation =>
      'Revenir au début de la série, compteur à zéro ? Les nombres d\'aujourd\'hui et le total sont conservés.';

  @override
  String get tasbihAnnuler => 'Annuler le dernier';

  @override
  String get tasbihAujourdhui => 'Aujourd\'hui';

  @override
  String get tasbihTotal => 'Total';

  @override
  String get tasbihPhraseLibre => 'Sans phrase (libre)';

  @override
  String get tasbihReglages => 'Réglages du tasbih';

  @override
  String get tasbihVibration => 'Vibration';

  @override
  String get tasbihEcranAllume => 'Garder l\'écran allumé';

  @override
  String get duaTasbihDetail => 'Compteur et objectif';

  @override
  String get duaInvocations => 'Invocations';

  @override
  String get tasbihSon => 'Bip à l\'objectif';

  @override
  String get tasbihChoisirSerie => 'Choisir les dhikr';

  @override
  String get tasbihChoisirSerieAide =>
      'Coche un ou plusieurs dhikr : ils s\'enchaînent dans cet ordre.';

  @override
  String get tasbihValider => 'Valider';

  @override
  String tasbihEtape(int n, int total) {
    return '$n / $total';
  }

  @override
  String get tasbihToucherSuivant =>
      'Touche le cercle pour passer au dhikr suivant';

  @override
  String get tasbihToucherRecommencer =>
      'Série terminée — touche le cercle pour recommencer';

  @override
  String tasbihSeriesTerminees(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n séries terminées',
      one: '1 série terminée',
    );
    return '$_temp0';
  }

  @override
  String tasbihCompterSuivant(int n) {
    return 'Objectif atteint, $n. Toucher pour le dhikr suivant';
  }

  @override
  String get tasbihDefilerAide =>
      'Fais glisser vers le haut ou le bas pour changer de dhikr';

  @override
  String get priereSoubh => 'Soubh';

  @override
  String get priereAbrevSoubh => 'S';

  @override
  String get profilNiveauArabe => 'Niveau d\'arabe';

  @override
  String get profilBadges => 'Badges';

  @override
  String get profilFavoris => 'Favoris';

  @override
  String suiviBarreJour(String jour, int fait) {
    return '$jour : $fait prières sur 5';
  }

  @override
  String get profilFaq => 'Questions fréquentes';

  @override
  String get lancementPromesse => 'Un phare pour chaque pas';

  @override
  String get lancementEngagements => 'Gratuit · Sans pub · Open source';
}
