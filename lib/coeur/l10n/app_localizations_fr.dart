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
  String get priereMethodeCalcul => 'Méthode de calcul';

  @override
  String get priereEcoleAsr => 'École (Asr)';

  @override
  String get priereEcoleStandard => 'Standard';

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
  String get priereToutesPassees => 'Toutes les prières sont passées';

  @override
  String get suiviTitre => 'Suivi';

  @override
  String get suiviJeune => 'Jeûne';

  @override
  String get suiviJeuneEnregistre => 'Journée de jeûne enregistrée';

  @override
  String get suiviToucherPourMarquer => 'Appuyer pour marquer le jeûne';

  @override
  String get suiviAujourdhui => 'Aujourd\'hui';

  @override
  String get suiviSerie => 'Série';

  @override
  String suiviJours(int n) {
    return '$n j';
  }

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
  String get priereEvenementRamadan => 'Ramadan (brouillon)';

  @override
  String get priereEvenementAidFitr => 'Aïd al-Fitr (brouillon)';

  @override
  String get priereEvenementAidAdha => 'Aïd al-Adha (brouillon)';

  @override
  String get priereEvenementAchoura => 'Achoura (brouillon)';

  @override
  String get priereEvenementMawlid => 'Mawlid (brouillon)';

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
  String get profilEffacerDonnees => 'Effacer mes données locales';

  @override
  String get profilEffacerConfirmation =>
      'Toutes les données locales (prières, jeûnes, réglages) seront supprimées. Cette action est irréversible.';

  @override
  String get profilEffacerBouton => 'Effacer';

  @override
  String get suiviPriereFuture => 'Pas encore l\'heure';

  @override
  String get jeuneOui => 'Jeûné';

  @override
  String get hadithNiyyahIntro => 'Le Prophète ﷺ a dit :';

  @override
  String get hadithNiyyahTexte =>
      '« Les actes ne valent que par les intentions, et chaque homme n\'aura que ce qu\'il a eu réellement l\'intention de faire. »';

  @override
  String get hadithNiyyahSource =>
      'Rapporté par Al-Bukhârî & Muslim — Livre des Révélations, hadith n°1';
}
