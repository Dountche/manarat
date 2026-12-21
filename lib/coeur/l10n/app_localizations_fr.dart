// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class SFr extends S {
  SFr([String locale = 'fr']) : super(locale);

  @override
  String get nomApp => 'Manārat';

  @override
  String get navAccueil => 'Accueil';

  @override
  String get navCoran => 'Coran';

  @override
  String get navPriere => 'Prière';

  @override
  String get navDua => 'Du\'a';

  @override
  String get navApprendre => 'Apprendre';

  @override
  String get accueilSalutation => 'Salam ʿalaykum';

  @override
  String get accueilProchainePriere => 'Prochaine prière';

  @override
  String get accueilHadithDuJour => 'Hadith du jour';

  @override
  String get accueilReprendre => 'Reprendre';

  @override
  String get profil => 'Profil';

  @override
  String get reglages => 'Paramètres';

  @override
  String get themeClair => 'Clair';

  @override
  String get themeSombre => 'Sombre';

  @override
  String get themeLecture => 'Lecture';

  @override
  String get themeSysteme => 'Système';

  @override
  String get themeLibelle => 'Thème';

  @override
  String get langueLibelle => 'Langue';

  @override
  String get rechercher => 'Rechercher';

  @override
  String get favoris => 'Favoris';

  @override
  String get telecharger => 'Télécharger';

  @override
  String get partager => 'Partager';

  @override
  String get annuler => 'Annuler';

  @override
  String get confirmer => 'Confirmer';

  @override
  String get reessayer => 'Réessayer';

  @override
  String get fermer => 'Fermer';

  @override
  String get suivant => 'Suivant';

  @override
  String get precedent => 'Précédent';

  @override
  String get voirTout => 'Voir tout';

  @override
  String get bientotDisponible => 'Bientôt disponible';

  @override
  String get bientot => 'Bientôt';

  @override
  String get oui => 'Oui';

  @override
  String get non => 'Non';

  @override
  String get coranSourate => 'Sourate';

  @override
  String get coranJuz => 'Juz';

  @override
  String get coranPage => 'Page';

  @override
  String get coranModeMushaf => 'Mushaf';

  @override
  String get coranModeVerset => 'Verset par verset';

  @override
  String get coranPointArret => 'Point d\'arrêt';

  @override
  String get coranTafsir => 'Tafsir';

  @override
  String get coranRecitateur => 'Récitateur';

  @override
  String get coranTraduction => 'Traduction';

  @override
  String get priereHoraires => 'Horaires de prière';

  @override
  String get priereFajr => 'Fajr';

  @override
  String get priereChourouq => 'Chourouq';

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
  String get priereCalendrier => 'Calendrier hégirien';

  @override
  String get priereReglages => 'Réglages';

  @override
  String priereProchaineDans(String name) {
    return '$name dans';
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
  String get priereLocalisationAuto => 'Localisation auto ou manuelle';

  @override
  String get priereCalcul => 'Calcul des horaires';

  @override
  String get priereMethodeCalcul => 'Méthode de calcul';

  @override
  String get priereEcoleAsr => 'École (Asr)';

  @override
  String get priereEcoleStandard => 'Standard';

  @override
  String get priereEcoleStandardDetail =>
      'Standard (chaféite, malikite, hanbalite)';

  @override
  String get priereEcoleHanafi => 'Hanafi';

  @override
  String get priereReglagesAdhan => 'Réglages adhan';

  @override
  String get priereRappelAvant => 'Rappel avant';

  @override
  String priereDirectionQibla(String degrees, String direction) {
    return '$degrees° $direction';
  }

  @override
  String get priereInstructionQibla => 'Oriente ton téléphone à plat';

  @override
  String get methodeLigueIslamique => 'Ligue islamique mondiale';

  @override
  String get methodeEgypte => 'Autorité égyptienne';

  @override
  String get methodeKarachi => 'Université de Karachi';

  @override
  String get methodeUmmAlQura => 'Umm al-Qura (La Mecque)';

  @override
  String get methodeDubai => 'Dubaï';

  @override
  String get methodeQatar => 'Qatar';

  @override
  String get methodeKoweit => 'Koweït';

  @override
  String get methodeMoonsighting => 'Moonsighting Committee';

  @override
  String get methodeSingapour => 'Singapour';

  @override
  String get methodeTurquie => 'Turquie (Diyanet)';

  @override
  String get methodeTeheran => 'Institut de géophysique de Téhéran';

  @override
  String get methodeAmeriqueNord => 'ISNA (Amérique du Nord)';

  @override
  String get moisHegirien1 => 'Mouharram';

  @override
  String get moisHegirien2 => 'Safar';

  @override
  String get moisHegirien3 => 'Rabiʿ al-Awwal';

  @override
  String get moisHegirien4 => 'Rabiʿ ath-Thani';

  @override
  String get moisHegirien5 => 'Joumada al-Oula';

  @override
  String get moisHegirien6 => 'Joumada ath-Thania';

  @override
  String get moisHegirien7 => 'Rajab';

  @override
  String get moisHegirien8 => 'Chaʿbane';

  @override
  String get moisHegirien9 => 'Ramadan';

  @override
  String get moisHegirien10 => 'Chawwal';

  @override
  String get moisHegirien11 => 'Dhoul Qiʿda';

  @override
  String get moisHegirien12 => 'Dhoul Hijja';

  @override
  String get dirN => 'N';

  @override
  String get dirNE => 'N-E';

  @override
  String get dirE => 'E';

  @override
  String get dirSE => 'S-E';

  @override
  String get dirS => 'S';

  @override
  String get dirSO => 'S-O';

  @override
  String get dirO => 'O';

  @override
  String get dirNO => 'N-O';

  @override
  String get abrevNord => 'N';

  @override
  String get abrevSud => 'S';

  @override
  String get abrevEst => 'E';

  @override
  String get abrevOuest => 'O';

  @override
  String get localisationTitre => 'Ta position';

  @override
  String get localisationExplication =>
      'Manārat a besoin de ta position approximative pour calculer les horaires de prière et la direction de la Qibla. Elle reste sur ton téléphone et n\'est jamais envoyée.';

  @override
  String get localisationAutoriser => 'Autoriser la localisation';

  @override
  String get localisationRecherche => 'Recherche de ta position…';

  @override
  String get localisationRefusee =>
      'Tu as refusé l\'accès à ta position. Autorise-le ou choisis une ville.';

  @override
  String get localisationBloquee =>
      'L\'accès à ta position est bloqué. Autorise-le dans les réglages du téléphone ou choisis une ville.';

  @override
  String get localisationOuvrirReglages => 'Ouvrir les réglages';

  @override
  String get localisationGpsCoupe =>
      'La localisation du téléphone est désactivée. Active-la ou choisis une ville.';

  @override
  String get localisationActiver => 'Activer la localisation';

  @override
  String get localisationEchec =>
      'Position introuvable pour le moment. Réessaie ou choisis une ville.';

  @override
  String get localisationChoisirVille => 'Choisir une ville';

  @override
  String get localisationDernierePosition =>
      'Dernière position connue utilisée.';

  @override
  String get localisationUtiliserMaPosition => 'Utiliser ma position';

  @override
  String get localisationRechercherVille => 'Rechercher une ville';

  @override
  String get localisationAucuneVille => 'Aucune ville trouvée.';

  @override
  String get localisationRequiseHoraires =>
      'Définis ta position pour afficher les horaires';

  @override
  String get localisationRequiseQibla =>
      'Définis ta position pour connaître la direction de la Qibla.';

  @override
  String get localisationNonDefinie => 'Position non définie';

  @override
  String get localisationModeAuto => 'Position automatique';

  @override
  String get localisationModeManuel => 'Ville choisie';

  @override
  String get localisationModeApproximatif => 'Position approximative';

  @override
  String get localisationPreciser =>
      'Position approximative : touche pour autoriser la position précise (commune exacte).';

  @override
  String get localisationChanger => 'Changer';

  @override
  String lieuPresDe(String lieu) {
    return 'Près de $lieu';
  }

  @override
  String lieuCoordonnees(String lat, String ns, String lon, String eo) {
    return '$lat° $ns · $lon° $eo';
  }

  @override
  String get qiblaDepuisNord => 'depuis le nord géographique';

  @override
  String get qiblaOuvrirBoussole => 'Ouvrir la boussole';

  @override
  String get qiblaFaceA => 'Tu es face à la Qibla';

  @override
  String qiblaTournerDroite(int degres) {
    return 'Tourne de $degres° vers la droite';
  }

  @override
  String qiblaTournerGauche(int degres) {
    return 'Tourne de $degres° vers la gauche';
  }

  @override
  String get qiblaCalibrer =>
      'Calibre ta boussole : décris lentement un 8 avec le téléphone, loin des objets métalliques et des appareils électriques.';

  @override
  String get qiblaCommentCalibrer => 'Comment calibrer la boussole ?';

  @override
  String qiblaDirectionStatique(String degres) {
    return 'La Qibla est à $degres° du nord géographique, dans le sens des aiguilles d\'une montre.';
  }

  @override
  String get qiblaLectureBoussole => 'Lecture de la boussole…';

  @override
  String qiblaFiabilite(String niveau) {
    return 'Fiabilité : $niveau';
  }

  @override
  String get qiblaFiabiliteHaute => 'élevée';

  @override
  String get qiblaFiabiliteMoyenne => 'moyenne';

  @override
  String get qiblaFiabiliteFaible => 'faible';

  @override
  String get qiblaFiabiliteInconnue => 'inconnue';

  @override
  String get suiviTitre => 'Suivi';

  @override
  String get suiviJeune => 'Jeûne';

  @override
  String get suiviJeuneEnregistre => 'Journée de jeûne enregistrée';

  @override
  String get suiviToucherPourMarquer => 'Appuyer pour marquer le jeûne';

  @override
  String get suiviJourAVenir => 'Jour à venir';

  @override
  String get suiviAujourdhui => 'Aujourd\'hui';

  @override
  String get suiviSerie => 'Série';

  @override
  String suiviJours(int n) {
    return '$n j';
  }

  @override
  String get suiviPositionRequise =>
      'Définis ta position pour cocher les prières d\'aujourd\'hui.';

  @override
  String get suiviEvenementsMois => 'Événements du mois';

  @override
  String get contenuBrouillon => 'brouillon';

  @override
  String get duaThemes => 'Thèmes d\'invocations';

  @override
  String get duaMatinSoir => 'Matin & soir';

  @override
  String get duaTasbih => 'Tasbih';

  @override
  String get duaNomsDAllah => '99 noms d\'Allah';

  @override
  String get duaDhikr => 'Dhikr';

  @override
  String get apprendreCours => 'Cours';

  @override
  String get apprendreFiqh => 'Fiqh';

  @override
  String get apprendreAqida => 'Croyance';

  @override
  String get apprendreHistoire => 'Histoire';

  @override
  String get apprendreArabe => 'Arabe';

  @override
  String get apprendreSunnah => 'Sunnah';

  @override
  String get apprendreQuiz => 'Évaluation';

  @override
  String get apprendreProgression => 'Progression';

  @override
  String get apprendreDecouvrir => 'Découvrir';

  @override
  String get apprendreVerrouille => 'Verrouillé';

  @override
  String get apprendreValide => 'Validé';

  @override
  String get apprendreEnCours => 'En cours';

  @override
  String get profilTitre => 'Mon profil';

  @override
  String get profilInvite => 'Invité';

  @override
  String get profilCreerCompte => 'Créer un compte';

  @override
  String get profilExporterDonnees => 'Exporter mes données';

  @override
  String get profilSupprimerCompte => 'Supprimer mon compte';

  @override
  String get profilSuivi => 'Suivi du jeûne & des prières';

  @override
  String get profilPlanLecture => 'Plan de lecture';

  @override
  String get suiviPrieresDuJour => 'Prières du jour';

  @override
  String suiviPrieresSur(int fait, int total) {
    return '$fait / $total';
  }

  @override
  String get suiviJeuneRamadan => 'Ramadan';

  @override
  String get suiviJeuneSurerogatoires => 'Surérogatoires';

  @override
  String get suiviJeuneARattraper => 'À rattraper';

  @override
  String get suiviCetteSemaine => 'Cette semaine';

  @override
  String get suiviPlanLectureTitre => 'Plan de lecture';

  @override
  String get reglagesLangue => 'Langue';

  @override
  String get reglagesTheme => 'Thème';

  @override
  String get reglagesTailleTexte => 'Taille du texte';

  @override
  String get reglagesNotifications => 'Notifications';

  @override
  String get reglagesContrasteEleve => 'Contraste élevé';

  @override
  String get reglagesAPropos => 'À propos';

  @override
  String get reglagesAProposSousTitre =>
      'Open source · licences · signaler une erreur';

  @override
  String get reglagesLecteurEcran => 'Lecteur d\'écran';

  @override
  String get priereChangerLieu => 'Changer le lieu';

  @override
  String get priereCalendrierNote =>
      'Les dates hégiriennes sont calculées et peuvent varier de ±1 jour selon l\'observation locale de la lune.';

  @override
  String get priereEvenementNouvelAn => 'Nouvel an hégirien';

  @override
  String get priereEvenementRamadan => 'Début du Ramadan';

  @override
  String get priereEvenementAidFitr => 'Aïd al-Fitr';

  @override
  String get priereEvenementAidAdha => 'Aïd al-Adha';

  @override
  String get priereEvenementAchoura => 'Achoura';

  @override
  String get priereEvenementMawlid => 'Mawlid';

  @override
  String get priereMoisPrecedent => 'Mois précédent';

  @override
  String get priereMoisSuivant => 'Mois suivant';

  @override
  String get priereNotificationsActives => 'Notifications de prière activées';

  @override
  String get priereNotificationsDesactivees => 'Notifications désactivées';

  @override
  String get priereAucunRappel => 'Aucun rappel';

  @override
  String priereRappelMinutes(int m) {
    return '$m min avant';
  }

  @override
  String get priereAdhanDefaut => 'Par défaut';

  @override
  String get priereNotifParPriere => 'Notification par prière';

  @override
  String get priereChourouqNote => 'Chourouq (lever du soleil)';

  @override
  String get priereQiblaNonDisponible =>
      'Boussole non disponible sur cet appareil';

  @override
  String get priereAjustements => 'Ajustement ± minutes';

  @override
  String priereAjustementValeur(String valeur) {
    return '$valeur min';
  }

  @override
  String get ajustementMoins => 'Diminuer';

  @override
  String get ajustementPlus => 'Augmenter';

  @override
  String get notifSonAdhan => 'Son de l\'adhan';

  @override
  String get sonAdhanSysteme => 'Son par défaut du téléphone';

  @override
  String get sonAdhanSilencieux => 'Silencieux (vibration)';

  @override
  String get notifAutresAdhans =>
      'D\'autres voix d\'adhan seront ajoutées plus tard.';

  @override
  String get notifTest => 'Envoyer une notification de test';

  @override
  String get notifTestTitre => 'Notification de test';

  @override
  String get notifTestCorps =>
      'Les notifications d\'adhan fonctionnent sur ce téléphone.';

  @override
  String notifTitreAdhan(String priere, String heure) {
    return '$priere · $heure';
  }

  @override
  String get notifCorpsAdhan => 'C\'est l\'heure de la prière.';

  @override
  String notifTitreRappel(String priere, int minutes) {
    return '$priere dans $minutes min';
  }

  @override
  String notifCorpsRappel(String heure) {
    return 'À $heure';
  }

  @override
  String notifCanalAdhan(String son) {
    return 'Adhan — $son';
  }

  @override
  String get notifCanalAdhanDescription =>
      'Notification à l\'heure de chaque prière';

  @override
  String get notifCanalRappel => 'Rappels avant la prière';

  @override
  String get notifCanalRappelDescription =>
      'Rappel quelques minutes avant chaque prière';

  @override
  String get notifIndisponibles =>
      'Notifications indisponibles sur cet appareil';

  @override
  String get notifNonAutorisees => 'Notifications non autorisées';

  @override
  String get notifPermissionTitre => 'Notifications d\'adhan';

  @override
  String get notifPermissionExplication =>
      'Autorise les notifications pour être prévenu à l\'heure de chaque prière, même téléphone verrouillé.';

  @override
  String get notifAutoriser => 'Autoriser les notifications';

  @override
  String get notifRefusees =>
      'Notifications refusées. Tu peux les autoriser dans les réglages du téléphone.';

  @override
  String get notifModeExact => 'Alarmes exactes : à la minute près';

  @override
  String get notifModeInexact =>
      'Alarmes exactes non autorisées : la notification peut arriver avec quelques minutes de retard';

  @override
  String get notifAlarmesExactesExplication =>
      'Pour une notification à la minute près, autorise « Alarmes et rappels » pour Manārat.';

  @override
  String get notifAutoriserAlarmes => 'Autoriser les alarmes exactes';

  @override
  String get notifFiabiliteTitre => 'Fiabilité des notifications';

  @override
  String get notifFiabiliteSuggestion =>
      'Sur certains téléphones, l\'économie d\'énergie bloque les notifications programmées.';

  @override
  String get notifFiabiliteVoir => 'Conseils';

  @override
  String get notifFiabiliteIntro =>
      'Sur certains téléphones (Xiaomi, Redmi, POCO, Huawei, Oppo, Vivo…), l\'économie d\'énergie supprime les notifications programmées. Pour recevoir l\'adhan à l\'heure :';

  @override
  String get notifFiabiliteEtape1 =>
      'Autorise le démarrage automatique de Manārat.';

  @override
  String get notifFiabiliteEtape2 =>
      'Batterie : choisis « Aucune restriction » pour Manārat.';

  @override
  String get notifFiabiliteEtape3 =>
      'Verrouille Manārat dans les applis récentes (icône de cadenas).';

  @override
  String get notifFiabiliteOuvrir => 'Ouvrir les réglages de l\'appli';

  @override
  String get notifFiabiliteNote =>
      'Le nom exact de ces réglages varie selon le téléphone. Le démarrage automatique se trouve souvent dans l\'appli Sécurité.';

  @override
  String get notifDiagnostic => 'Diagnostic des notifications';

  @override
  String get notifDiagDisponible => 'Notifications disponibles';

  @override
  String get notifDiagAutorisees => 'Notifications autorisées';

  @override
  String get notifDiagExactes => 'Alarmes exactes';

  @override
  String notifDiagEnAttente(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notifications en attente sur l\'appareil',
      one: '1 notification en attente sur l\'appareil',
      zero: 'Aucune notification en attente sur l\'appareil',
    );
    return '$_temp0';
  }

  @override
  String notifDiagDerniere(String date) {
    return 'Dernière programmation : $date';
  }

  @override
  String notifPlanifieesNombre(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notifications programmées',
      one: '1 notification programmée',
      zero: 'Aucune notification programmée',
    );
    return '$_temp0';
  }

  @override
  String get notifAucunePlanifiee => 'Aucune notification programmée.';

  @override
  String get jeuneQuestion => 'As-tu jeûné ce jour ?';

  @override
  String get jeuneRamadan => 'Ramadan';

  @override
  String get jeuneSurerogatoire => 'Surérogatoire';

  @override
  String get jeuneRattrapage => 'Rattrapage';

  @override
  String get jeuneNon => 'Non jeûné';

  @override
  String get jeuneOui => 'Jeûné';

  @override
  String get jeuneSupprimer => 'Supprimer';

  @override
  String get jeuneARattraper => 'À rattraper';

  @override
  String get jeuneDecalageRamadan => 'Décalage début Ramadan';

  @override
  String jeuneDecalageJour(int n) {
    return '$n jour';
  }

  @override
  String get calendrierChangeDateMaghrib => 'Date hégirienne change au Maghrib';

  @override
  String get calendrierChangeDateMinuit => 'Date hégirienne change à minuit';

  @override
  String suiviSerieJours(int n) {
    return '$n j';
  }

  @override
  String get suiviPrieresEtJeune => 'Suivi du jeûne et des prières';

  @override
  String get suiviPriereFuture => 'Pas encore l\'heure';

  @override
  String get profilEffacerDonnees => 'Effacer mes données locales';

  @override
  String get profilEffacerConfirmation =>
      'Seront effacés de ce téléphone :\n• ton journal des prières\n• ton journal des jeûnes\n• tes compteurs de tasbih\n• tous tes réglages : prénom, thème, langue, taille du texte, position choisie, calcul des horaires, adhan et rappels\n• les notifications de prière programmées\n\nCette action est irréversible.';

  @override
  String get profilEffacerBouton => 'Effacer';

  @override
  String get hadithNiyyahIntro => 'Le Prophète ﷺ a dit :';

  @override
  String get hadithNiyyahTexte =>
      '« Les actes ne valent que par les intentions, et chaque homme n\'aura que ce qu\'il a eu réellement l\'intention de faire. »';

  @override
  String get hadithNiyyahSource =>
      'Rapporté par Al-Bukhârî & Muslim — Livre des Révélations, hadith n°1';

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
    return 'Salam ʿalaykum, $prenom';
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
