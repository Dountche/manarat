import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @nomApp.
  ///
  /// In fr, this message translates to:
  /// **'Manārat'**
  String get nomApp;

  /// No description provided for @navAccueil.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navAccueil;

  /// No description provided for @navCoran.
  ///
  /// In fr, this message translates to:
  /// **'Coran'**
  String get navCoran;

  /// No description provided for @navPriere.
  ///
  /// In fr, this message translates to:
  /// **'Prière'**
  String get navPriere;

  /// No description provided for @navDua.
  ///
  /// In fr, this message translates to:
  /// **'Du\'a'**
  String get navDua;

  /// No description provided for @navApprendre.
  ///
  /// In fr, this message translates to:
  /// **'Apprendre'**
  String get navApprendre;

  /// No description provided for @accueilSalutation.
  ///
  /// In fr, this message translates to:
  /// **'Salam ʿalaykum'**
  String get accueilSalutation;

  /// No description provided for @accueilProchainePriere.
  ///
  /// In fr, this message translates to:
  /// **'Prochaine prière'**
  String get accueilProchainePriere;

  /// No description provided for @accueilHadithDuJour.
  ///
  /// In fr, this message translates to:
  /// **'Hadith du jour'**
  String get accueilHadithDuJour;

  /// No description provided for @accueilReprendre.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get accueilReprendre;

  /// No description provided for @profil.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profil;

  /// No description provided for @reglages.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get reglages;

  /// No description provided for @themeClair.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeClair;

  /// No description provided for @themeSombre.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeSombre;

  /// No description provided for @themeLecture.
  ///
  /// In fr, this message translates to:
  /// **'Lecture'**
  String get themeLecture;

  /// No description provided for @themeSysteme.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get themeSysteme;

  /// No description provided for @themeLibelle.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get themeLibelle;

  /// No description provided for @langueLibelle.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get langueLibelle;

  /// No description provided for @rechercher.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get rechercher;

  /// No description provided for @favoris.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get favoris;

  /// No description provided for @telecharger.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger'**
  String get telecharger;

  /// No description provided for @partager.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get partager;

  /// No description provided for @annuler.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get annuler;

  /// No description provided for @confirmer.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmer;

  /// No description provided for @reessayer.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get reessayer;

  /// No description provided for @fermer.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get fermer;

  /// No description provided for @suivant.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get suivant;

  /// No description provided for @precedent.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get precedent;

  /// No description provided for @voirTout.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get voirTout;

  /// No description provided for @bientotDisponible.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt disponible'**
  String get bientotDisponible;

  /// No description provided for @coranSourate.
  ///
  /// In fr, this message translates to:
  /// **'Sourate'**
  String get coranSourate;

  /// No description provided for @coranJuz.
  ///
  /// In fr, this message translates to:
  /// **'Juz'**
  String get coranJuz;

  /// No description provided for @coranPage.
  ///
  /// In fr, this message translates to:
  /// **'Page'**
  String get coranPage;

  /// No description provided for @coranModeMushaf.
  ///
  /// In fr, this message translates to:
  /// **'Mushaf'**
  String get coranModeMushaf;

  /// No description provided for @coranModeVerset.
  ///
  /// In fr, this message translates to:
  /// **'Verset par verset'**
  String get coranModeVerset;

  /// No description provided for @coranPointArret.
  ///
  /// In fr, this message translates to:
  /// **'Point d\'arrêt'**
  String get coranPointArret;

  /// No description provided for @coranTafsir.
  ///
  /// In fr, this message translates to:
  /// **'Tafsir'**
  String get coranTafsir;

  /// No description provided for @coranRecitateur.
  ///
  /// In fr, this message translates to:
  /// **'Récitateur'**
  String get coranRecitateur;

  /// No description provided for @coranTraduction.
  ///
  /// In fr, this message translates to:
  /// **'Traduction'**
  String get coranTraduction;

  /// No description provided for @priereHoraires.
  ///
  /// In fr, this message translates to:
  /// **'Horaires de prière'**
  String get priereHoraires;

  /// No description provided for @priereFajr.
  ///
  /// In fr, this message translates to:
  /// **'Fajr'**
  String get priereFajr;

  /// No description provided for @priereChourouq.
  ///
  /// In fr, this message translates to:
  /// **'Chourouq'**
  String get priereChourouq;

  /// No description provided for @priereDhuhr.
  ///
  /// In fr, this message translates to:
  /// **'Dhuhr'**
  String get priereDhuhr;

  /// No description provided for @priereAsr.
  ///
  /// In fr, this message translates to:
  /// **'Asr'**
  String get priereAsr;

  /// No description provided for @priereMaghrib.
  ///
  /// In fr, this message translates to:
  /// **'Maghrib'**
  String get priereMaghrib;

  /// No description provided for @priereIsha.
  ///
  /// In fr, this message translates to:
  /// **'Isha'**
  String get priereIsha;

  /// No description provided for @priereQibla.
  ///
  /// In fr, this message translates to:
  /// **'Qibla'**
  String get priereQibla;

  /// No description provided for @priereCalendrier.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier hégirien'**
  String get priereCalendrier;

  /// No description provided for @priereReglages.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get priereReglages;

  /// No description provided for @priereProchaineDans.
  ///
  /// In fr, this message translates to:
  /// **'{name} dans'**
  String priereProchaineDans(String name);

  /// No description provided for @priereCompteAReboursH.
  ///
  /// In fr, this message translates to:
  /// **'{h}h {m}min'**
  String priereCompteAReboursH(int h, String m);

  /// No description provided for @priereCompteAReboursM.
  ///
  /// In fr, this message translates to:
  /// **'{m}min'**
  String priereCompteAReboursM(int m);

  /// No description provided for @priereLocalisationAuto.
  ///
  /// In fr, this message translates to:
  /// **'Localisation auto ou manuelle'**
  String get priereLocalisationAuto;

  /// No description provided for @priereMethodeCalcul.
  ///
  /// In fr, this message translates to:
  /// **'Méthode de calcul'**
  String get priereMethodeCalcul;

  /// No description provided for @priereEcoleAsr.
  ///
  /// In fr, this message translates to:
  /// **'École (Asr)'**
  String get priereEcoleAsr;

  /// No description provided for @priereEcoleStandard.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get priereEcoleStandard;

  /// No description provided for @priereEcoleHanafi.
  ///
  /// In fr, this message translates to:
  /// **'Hanafi'**
  String get priereEcoleHanafi;

  /// No description provided for @priereReglagesAdhan.
  ///
  /// In fr, this message translates to:
  /// **'Réglages adhan'**
  String get priereReglagesAdhan;

  /// No description provided for @priereRappelAvant.
  ///
  /// In fr, this message translates to:
  /// **'Rappel avant'**
  String get priereRappelAvant;

  /// No description provided for @priereDirectionQibla.
  ///
  /// In fr, this message translates to:
  /// **'{degrees}° {direction}'**
  String priereDirectionQibla(String degrees, String direction);

  /// No description provided for @priereInstructionQibla.
  ///
  /// In fr, this message translates to:
  /// **'Oriente ton téléphone à plat'**
  String get priereInstructionQibla;

  /// No description provided for @priereToutesPassees.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les prières sont passées'**
  String get priereToutesPassees;

  /// No description provided for @suiviTitre.
  ///
  /// In fr, this message translates to:
  /// **'Suivi'**
  String get suiviTitre;

  /// No description provided for @suiviJeune.
  ///
  /// In fr, this message translates to:
  /// **'Jeûne'**
  String get suiviJeune;

  /// No description provided for @suiviJeuneEnregistre.
  ///
  /// In fr, this message translates to:
  /// **'Journée de jeûne enregistrée'**
  String get suiviJeuneEnregistre;

  /// No description provided for @suiviToucherPourMarquer.
  ///
  /// In fr, this message translates to:
  /// **'Appuyer pour marquer le jeûne'**
  String get suiviToucherPourMarquer;

  /// No description provided for @suiviAujourdhui.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get suiviAujourdhui;

  /// No description provided for @suiviSerie.
  ///
  /// In fr, this message translates to:
  /// **'Série'**
  String get suiviSerie;

  /// No description provided for @suiviJours.
  ///
  /// In fr, this message translates to:
  /// **'{n} j'**
  String suiviJours(int n);

  /// No description provided for @duaThemes.
  ///
  /// In fr, this message translates to:
  /// **'Thèmes d\'invocations'**
  String get duaThemes;

  /// No description provided for @duaMatinSoir.
  ///
  /// In fr, this message translates to:
  /// **'Matin & soir'**
  String get duaMatinSoir;

  /// No description provided for @duaTasbih.
  ///
  /// In fr, this message translates to:
  /// **'Tasbih'**
  String get duaTasbih;

  /// No description provided for @duaNomsDAllah.
  ///
  /// In fr, this message translates to:
  /// **'99 noms d\'Allah'**
  String get duaNomsDAllah;

  /// No description provided for @duaDhikr.
  ///
  /// In fr, this message translates to:
  /// **'Dhikr'**
  String get duaDhikr;

  /// No description provided for @apprendreCours.
  ///
  /// In fr, this message translates to:
  /// **'Cours'**
  String get apprendreCours;

  /// No description provided for @apprendreFiqh.
  ///
  /// In fr, this message translates to:
  /// **'Fiqh'**
  String get apprendreFiqh;

  /// No description provided for @apprendreAqida.
  ///
  /// In fr, this message translates to:
  /// **'Croyance'**
  String get apprendreAqida;

  /// No description provided for @apprendreHistoire.
  ///
  /// In fr, this message translates to:
  /// **'Histoire'**
  String get apprendreHistoire;

  /// No description provided for @apprendreArabe.
  ///
  /// In fr, this message translates to:
  /// **'Arabe'**
  String get apprendreArabe;

  /// No description provided for @apprendreSunnah.
  ///
  /// In fr, this message translates to:
  /// **'Sunnah'**
  String get apprendreSunnah;

  /// No description provided for @apprendreQuiz.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation'**
  String get apprendreQuiz;

  /// No description provided for @apprendreProgression.
  ///
  /// In fr, this message translates to:
  /// **'Progression'**
  String get apprendreProgression;

  /// No description provided for @apprendreDecouvrir.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get apprendreDecouvrir;

  /// No description provided for @apprendreVerrouille.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillé'**
  String get apprendreVerrouille;

  /// No description provided for @apprendreValide.
  ///
  /// In fr, this message translates to:
  /// **'Validé'**
  String get apprendreValide;

  /// No description provided for @apprendreEnCours.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get apprendreEnCours;

  /// No description provided for @profilTitre.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get profilTitre;

  /// No description provided for @profilInvite.
  ///
  /// In fr, this message translates to:
  /// **'Invité'**
  String get profilInvite;

  /// No description provided for @profilCreerCompte.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get profilCreerCompte;

  /// No description provided for @profilExporterDonnees.
  ///
  /// In fr, this message translates to:
  /// **'Exporter mes données'**
  String get profilExporterDonnees;

  /// No description provided for @profilSupprimerCompte.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get profilSupprimerCompte;

  /// No description provided for @profilSuivi.
  ///
  /// In fr, this message translates to:
  /// **'Suivi du jeûne & des prières'**
  String get profilSuivi;

  /// No description provided for @profilPlanLecture.
  ///
  /// In fr, this message translates to:
  /// **'Plan de lecture'**
  String get profilPlanLecture;

  /// No description provided for @suiviPrieresDuJour.
  ///
  /// In fr, this message translates to:
  /// **'Prières du jour'**
  String get suiviPrieresDuJour;

  /// No description provided for @suiviPrieresSur.
  ///
  /// In fr, this message translates to:
  /// **'{fait} / {total}'**
  String suiviPrieresSur(int fait, int total);

  /// No description provided for @suiviJeuneRamadan.
  ///
  /// In fr, this message translates to:
  /// **'Ramadan'**
  String get suiviJeuneRamadan;

  /// No description provided for @suiviJeuneSurerogatoires.
  ///
  /// In fr, this message translates to:
  /// **'Surérogatoires'**
  String get suiviJeuneSurerogatoires;

  /// No description provided for @suiviJeuneARattraper.
  ///
  /// In fr, this message translates to:
  /// **'À rattraper'**
  String get suiviJeuneARattraper;

  /// No description provided for @suiviCetteSemaine.
  ///
  /// In fr, this message translates to:
  /// **'Cette semaine'**
  String get suiviCetteSemaine;

  /// No description provided for @suiviPlanLectureTitre.
  ///
  /// In fr, this message translates to:
  /// **'Plan de lecture'**
  String get suiviPlanLectureTitre;

  /// No description provided for @reglagesLangue.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get reglagesLangue;

  /// No description provided for @reglagesTheme.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get reglagesTheme;

  /// No description provided for @reglagesTailleTexte.
  ///
  /// In fr, this message translates to:
  /// **'Taille du texte'**
  String get reglagesTailleTexte;

  /// No description provided for @reglagesNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get reglagesNotifications;

  /// No description provided for @reglagesContrasteEleve.
  ///
  /// In fr, this message translates to:
  /// **'Contraste élevé'**
  String get reglagesContrasteEleve;

  /// No description provided for @reglagesAPropos.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get reglagesAPropos;

  /// No description provided for @reglagesAProposSousTitre.
  ///
  /// In fr, this message translates to:
  /// **'Open source · licences · signaler une erreur'**
  String get reglagesAProposSousTitre;

  /// No description provided for @reglagesLecteurEcran.
  ///
  /// In fr, this message translates to:
  /// **'Lecteur d\'écran'**
  String get reglagesLecteurEcran;

  /// No description provided for @priereChangerLieu.
  ///
  /// In fr, this message translates to:
  /// **'Changer le lieu'**
  String get priereChangerLieu;

  /// No description provided for @priereCalendrierNote.
  ///
  /// In fr, this message translates to:
  /// **'Les dates hégiriennes sont calculées et peuvent varier de ±1 jour selon l\'observation locale de la lune.'**
  String get priereCalendrierNote;

  /// No description provided for @priereEvenementRamadan.
  ///
  /// In fr, this message translates to:
  /// **'Ramadan (brouillon)'**
  String get priereEvenementRamadan;

  /// No description provided for @priereEvenementAidFitr.
  ///
  /// In fr, this message translates to:
  /// **'Aïd al-Fitr (brouillon)'**
  String get priereEvenementAidFitr;

  /// No description provided for @priereEvenementAidAdha.
  ///
  /// In fr, this message translates to:
  /// **'Aïd al-Adha (brouillon)'**
  String get priereEvenementAidAdha;

  /// No description provided for @priereEvenementAchoura.
  ///
  /// In fr, this message translates to:
  /// **'Achoura (brouillon)'**
  String get priereEvenementAchoura;

  /// No description provided for @priereEvenementMawlid.
  ///
  /// In fr, this message translates to:
  /// **'Mawlid (brouillon)'**
  String get priereEvenementMawlid;

  /// No description provided for @priereMoisPrecedent.
  ///
  /// In fr, this message translates to:
  /// **'Mois précédent'**
  String get priereMoisPrecedent;

  /// No description provided for @priereMoisSuivant.
  ///
  /// In fr, this message translates to:
  /// **'Mois suivant'**
  String get priereMoisSuivant;

  /// No description provided for @priereNotificationsActives.
  ///
  /// In fr, this message translates to:
  /// **'Notifications de prière activées'**
  String get priereNotificationsActives;

  /// No description provided for @priereNotificationsDesactivees.
  ///
  /// In fr, this message translates to:
  /// **'Notifications désactivées'**
  String get priereNotificationsDesactivees;

  /// No description provided for @priereAucunRappel.
  ///
  /// In fr, this message translates to:
  /// **'Aucun rappel'**
  String get priereAucunRappel;

  /// No description provided for @priereRappelMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{m} min avant'**
  String priereRappelMinutes(int m);

  /// No description provided for @priereAdhanDefaut.
  ///
  /// In fr, this message translates to:
  /// **'Par défaut'**
  String get priereAdhanDefaut;

  /// No description provided for @priereNotifParPriere.
  ///
  /// In fr, this message translates to:
  /// **'Notification par prière'**
  String get priereNotifParPriere;

  /// No description provided for @priereChourouqNote.
  ///
  /// In fr, this message translates to:
  /// **'Chourouq (lever du soleil)'**
  String get priereChourouqNote;

  /// No description provided for @priereQiblaNonDisponible.
  ///
  /// In fr, this message translates to:
  /// **'Boussole non disponible sur cet appareil'**
  String get priereQiblaNonDisponible;

  /// No description provided for @priereAjustements.
  ///
  /// In fr, this message translates to:
  /// **'Ajustement ± minutes'**
  String get priereAjustements;

  /// No description provided for @jeuneQuestion.
  ///
  /// In fr, this message translates to:
  /// **'As-tu jeûné ce jour ?'**
  String get jeuneQuestion;

  /// No description provided for @jeuneRamadan.
  ///
  /// In fr, this message translates to:
  /// **'Ramadan'**
  String get jeuneRamadan;

  /// No description provided for @jeuneSurerogatoire.
  ///
  /// In fr, this message translates to:
  /// **'Surérogatoire'**
  String get jeuneSurerogatoire;

  /// No description provided for @jeuneRattrapage.
  ///
  /// In fr, this message translates to:
  /// **'Rattrapage'**
  String get jeuneRattrapage;

  /// No description provided for @jeuneNon.
  ///
  /// In fr, this message translates to:
  /// **'Non jeûné'**
  String get jeuneNon;

  /// No description provided for @jeuneSupprimer.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get jeuneSupprimer;

  /// No description provided for @jeuneARattraper.
  ///
  /// In fr, this message translates to:
  /// **'À rattraper'**
  String get jeuneARattraper;

  /// No description provided for @jeuneDecalageRamadan.
  ///
  /// In fr, this message translates to:
  /// **'Décalage début Ramadan'**
  String get jeuneDecalageRamadan;

  /// No description provided for @jeuneDecalageJour.
  ///
  /// In fr, this message translates to:
  /// **'{n} jour'**
  String jeuneDecalageJour(int n);

  /// No description provided for @calendrierChangeDateMaghrib.
  ///
  /// In fr, this message translates to:
  /// **'Date hégirienne change au Maghrib'**
  String get calendrierChangeDateMaghrib;

  /// No description provided for @calendrierChangeDateMinuit.
  ///
  /// In fr, this message translates to:
  /// **'Date hégirienne change à minuit'**
  String get calendrierChangeDateMinuit;

  /// No description provided for @suiviSerieJours.
  ///
  /// In fr, this message translates to:
  /// **'{n} j'**
  String suiviSerieJours(int n);

  /// No description provided for @suiviPrieresEtJeune.
  ///
  /// In fr, this message translates to:
  /// **'Suivi du jeûne et des prières'**
  String get suiviPrieresEtJeune;

  /// No description provided for @profilEffacerDonnees.
  ///
  /// In fr, this message translates to:
  /// **'Effacer mes données locales'**
  String get profilEffacerDonnees;

  /// No description provided for @profilEffacerConfirmation.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les données locales (prières, jeûnes, réglages) seront supprimées. Cette action est irréversible.'**
  String get profilEffacerConfirmation;

  /// No description provided for @profilEffacerBouton.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get profilEffacerBouton;

  /// No description provided for @suiviPriereFuture.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore l\'heure'**
  String get suiviPriereFuture;

  /// No description provided for @jeuneOui.
  ///
  /// In fr, this message translates to:
  /// **'Jeûné'**
  String get jeuneOui;

  /// No description provided for @hadithNiyyahIntro.
  ///
  /// In fr, this message translates to:
  /// **'Le Prophète ﷺ a dit :'**
  String get hadithNiyyahIntro;

  /// No description provided for @hadithNiyyahTexte.
  ///
  /// In fr, this message translates to:
  /// **'« Les actes ne valent que par les intentions, et chaque homme n\'aura que ce qu\'il a eu réellement l\'intention de faire. »'**
  String get hadithNiyyahTexte;

  /// No description provided for @hadithNiyyahSource.
  ///
  /// In fr, this message translates to:
  /// **'Rapporté par Al-Bukhârî & Muslim — Livre des Révélations, hadith n°1'**
  String get hadithNiyyahSource;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return SAr();
    case 'en':
      return SEn();
    case 'fr':
      return SFr();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
