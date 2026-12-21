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

  /// No description provided for @bientot.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt'**
  String get bientot;

  /// No description provided for @oui.
  ///
  /// In fr, this message translates to:
  /// **'Oui'**
  String get oui;

  /// No description provided for @non.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get non;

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

  /// No description provided for @priereAbrevFajr.
  ///
  /// In fr, this message translates to:
  /// **'F'**
  String get priereAbrevFajr;

  /// No description provided for @priereAbrevDhuhr.
  ///
  /// In fr, this message translates to:
  /// **'D'**
  String get priereAbrevDhuhr;

  /// No description provided for @priereAbrevAsr.
  ///
  /// In fr, this message translates to:
  /// **'A'**
  String get priereAbrevAsr;

  /// No description provided for @priereAbrevMaghrib.
  ///
  /// In fr, this message translates to:
  /// **'M'**
  String get priereAbrevMaghrib;

  /// No description provided for @priereAbrevIsha.
  ///
  /// In fr, this message translates to:
  /// **'I'**
  String get priereAbrevIsha;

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

  /// No description provided for @priereCalcul.
  ///
  /// In fr, this message translates to:
  /// **'Calcul des horaires'**
  String get priereCalcul;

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

  /// No description provided for @priereEcoleStandardDetail.
  ///
  /// In fr, this message translates to:
  /// **'Standard (chaféite, malikite, hanbalite)'**
  String get priereEcoleStandardDetail;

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

  /// No description provided for @methodeLigueIslamique.
  ///
  /// In fr, this message translates to:
  /// **'Ligue islamique mondiale'**
  String get methodeLigueIslamique;

  /// No description provided for @methodeEgypte.
  ///
  /// In fr, this message translates to:
  /// **'Autorité égyptienne'**
  String get methodeEgypte;

  /// No description provided for @methodeKarachi.
  ///
  /// In fr, this message translates to:
  /// **'Université de Karachi'**
  String get methodeKarachi;

  /// No description provided for @methodeUmmAlQura.
  ///
  /// In fr, this message translates to:
  /// **'Umm al-Qura (La Mecque)'**
  String get methodeUmmAlQura;

  /// No description provided for @methodeDubai.
  ///
  /// In fr, this message translates to:
  /// **'Dubaï'**
  String get methodeDubai;

  /// No description provided for @methodeQatar.
  ///
  /// In fr, this message translates to:
  /// **'Qatar'**
  String get methodeQatar;

  /// No description provided for @methodeKoweit.
  ///
  /// In fr, this message translates to:
  /// **'Koweït'**
  String get methodeKoweit;

  /// No description provided for @methodeMoonsighting.
  ///
  /// In fr, this message translates to:
  /// **'Moonsighting Committee'**
  String get methodeMoonsighting;

  /// No description provided for @methodeSingapour.
  ///
  /// In fr, this message translates to:
  /// **'Singapour'**
  String get methodeSingapour;

  /// No description provided for @methodeTurquie.
  ///
  /// In fr, this message translates to:
  /// **'Turquie (Diyanet)'**
  String get methodeTurquie;

  /// No description provided for @methodeTeheran.
  ///
  /// In fr, this message translates to:
  /// **'Institut de géophysique de Téhéran'**
  String get methodeTeheran;

  /// No description provided for @methodeAmeriqueNord.
  ///
  /// In fr, this message translates to:
  /// **'ISNA (Amérique du Nord)'**
  String get methodeAmeriqueNord;

  /// No description provided for @moisHegirien1.
  ///
  /// In fr, this message translates to:
  /// **'Mouharram'**
  String get moisHegirien1;

  /// No description provided for @moisHegirien2.
  ///
  /// In fr, this message translates to:
  /// **'Safar'**
  String get moisHegirien2;

  /// No description provided for @moisHegirien3.
  ///
  /// In fr, this message translates to:
  /// **'Rabiʿ al-Awwal'**
  String get moisHegirien3;

  /// No description provided for @moisHegirien4.
  ///
  /// In fr, this message translates to:
  /// **'Rabiʿ ath-Thani'**
  String get moisHegirien4;

  /// No description provided for @moisHegirien5.
  ///
  /// In fr, this message translates to:
  /// **'Joumada al-Oula'**
  String get moisHegirien5;

  /// No description provided for @moisHegirien6.
  ///
  /// In fr, this message translates to:
  /// **'Joumada ath-Thania'**
  String get moisHegirien6;

  /// No description provided for @moisHegirien7.
  ///
  /// In fr, this message translates to:
  /// **'Rajab'**
  String get moisHegirien7;

  /// No description provided for @moisHegirien8.
  ///
  /// In fr, this message translates to:
  /// **'Chaʿbane'**
  String get moisHegirien8;

  /// No description provided for @moisHegirien9.
  ///
  /// In fr, this message translates to:
  /// **'Ramadan'**
  String get moisHegirien9;

  /// No description provided for @moisHegirien10.
  ///
  /// In fr, this message translates to:
  /// **'Chawwal'**
  String get moisHegirien10;

  /// No description provided for @moisHegirien11.
  ///
  /// In fr, this message translates to:
  /// **'Dhoul Qiʿda'**
  String get moisHegirien11;

  /// No description provided for @moisHegirien12.
  ///
  /// In fr, this message translates to:
  /// **'Dhoul Hijja'**
  String get moisHegirien12;

  /// No description provided for @dirN.
  ///
  /// In fr, this message translates to:
  /// **'N'**
  String get dirN;

  /// No description provided for @dirNE.
  ///
  /// In fr, this message translates to:
  /// **'N-E'**
  String get dirNE;

  /// No description provided for @dirE.
  ///
  /// In fr, this message translates to:
  /// **'E'**
  String get dirE;

  /// No description provided for @dirSE.
  ///
  /// In fr, this message translates to:
  /// **'S-E'**
  String get dirSE;

  /// No description provided for @dirS.
  ///
  /// In fr, this message translates to:
  /// **'S'**
  String get dirS;

  /// No description provided for @dirSO.
  ///
  /// In fr, this message translates to:
  /// **'S-O'**
  String get dirSO;

  /// No description provided for @dirO.
  ///
  /// In fr, this message translates to:
  /// **'O'**
  String get dirO;

  /// No description provided for @dirNO.
  ///
  /// In fr, this message translates to:
  /// **'N-O'**
  String get dirNO;

  /// No description provided for @abrevNord.
  ///
  /// In fr, this message translates to:
  /// **'N'**
  String get abrevNord;

  /// No description provided for @abrevSud.
  ///
  /// In fr, this message translates to:
  /// **'S'**
  String get abrevSud;

  /// No description provided for @abrevEst.
  ///
  /// In fr, this message translates to:
  /// **'E'**
  String get abrevEst;

  /// No description provided for @abrevOuest.
  ///
  /// In fr, this message translates to:
  /// **'O'**
  String get abrevOuest;

  /// No description provided for @localisationTitre.
  ///
  /// In fr, this message translates to:
  /// **'Ta position'**
  String get localisationTitre;

  /// No description provided for @localisationExplication.
  ///
  /// In fr, this message translates to:
  /// **'Manārat a besoin de ta position approximative pour calculer les horaires de prière et la direction de la Qibla. Elle reste sur ton téléphone et n\'est jamais envoyée.'**
  String get localisationExplication;

  /// No description provided for @localisationAutoriser.
  ///
  /// In fr, this message translates to:
  /// **'Autoriser la localisation'**
  String get localisationAutoriser;

  /// No description provided for @localisationRecherche.
  ///
  /// In fr, this message translates to:
  /// **'Recherche de ta position…'**
  String get localisationRecherche;

  /// No description provided for @localisationRefusee.
  ///
  /// In fr, this message translates to:
  /// **'Tu as refusé l\'accès à ta position. Autorise-le ou choisis une ville.'**
  String get localisationRefusee;

  /// No description provided for @localisationBloquee.
  ///
  /// In fr, this message translates to:
  /// **'L\'accès à ta position est bloqué. Autorise-le dans les réglages du téléphone ou choisis une ville.'**
  String get localisationBloquee;

  /// No description provided for @localisationOuvrirReglages.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get localisationOuvrirReglages;

  /// No description provided for @localisationGpsCoupe.
  ///
  /// In fr, this message translates to:
  /// **'La localisation du téléphone est désactivée. Active-la ou choisis une ville.'**
  String get localisationGpsCoupe;

  /// No description provided for @localisationActiver.
  ///
  /// In fr, this message translates to:
  /// **'Activer la localisation'**
  String get localisationActiver;

  /// No description provided for @localisationEchec.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable pour le moment. Réessaie ou choisis une ville.'**
  String get localisationEchec;

  /// No description provided for @localisationChoisirVille.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une ville'**
  String get localisationChoisirVille;

  /// No description provided for @localisationDernierePosition.
  ///
  /// In fr, this message translates to:
  /// **'Dernière position connue utilisée.'**
  String get localisationDernierePosition;

  /// No description provided for @localisationUtiliserMaPosition.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser ma position'**
  String get localisationUtiliserMaPosition;

  /// No description provided for @localisationRechercherVille.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une ville'**
  String get localisationRechercherVille;

  /// No description provided for @localisationAucuneVille.
  ///
  /// In fr, this message translates to:
  /// **'Aucune ville trouvée.'**
  String get localisationAucuneVille;

  /// No description provided for @localisationRequiseHoraires.
  ///
  /// In fr, this message translates to:
  /// **'Définis ta position pour afficher les horaires'**
  String get localisationRequiseHoraires;

  /// No description provided for @localisationRequiseQibla.
  ///
  /// In fr, this message translates to:
  /// **'Définis ta position pour connaître la direction de la Qibla.'**
  String get localisationRequiseQibla;

  /// No description provided for @localisationNonDefinie.
  ///
  /// In fr, this message translates to:
  /// **'Position non définie'**
  String get localisationNonDefinie;

  /// No description provided for @localisationModeAuto.
  ///
  /// In fr, this message translates to:
  /// **'Position automatique'**
  String get localisationModeAuto;

  /// No description provided for @localisationModeManuel.
  ///
  /// In fr, this message translates to:
  /// **'Ville choisie'**
  String get localisationModeManuel;

  /// No description provided for @localisationModeApproximatif.
  ///
  /// In fr, this message translates to:
  /// **'Position approximative'**
  String get localisationModeApproximatif;

  /// No description provided for @localisationPreciser.
  ///
  /// In fr, this message translates to:
  /// **'Position approximative : touche pour autoriser la position précise (commune exacte).'**
  String get localisationPreciser;

  /// No description provided for @localisationChanger.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get localisationChanger;

  /// No description provided for @lieuPresDe.
  ///
  /// In fr, this message translates to:
  /// **'Près de {lieu}'**
  String lieuPresDe(String lieu);

  /// No description provided for @lieuCoordonnees.
  ///
  /// In fr, this message translates to:
  /// **'{lat}° {ns} · {lon}° {eo}'**
  String lieuCoordonnees(String lat, String ns, String lon, String eo);

  /// No description provided for @qiblaDepuisNord.
  ///
  /// In fr, this message translates to:
  /// **'depuis le nord géographique'**
  String get qiblaDepuisNord;

  /// No description provided for @qiblaOuvrirBoussole.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la boussole'**
  String get qiblaOuvrirBoussole;

  /// No description provided for @qiblaFaceA.
  ///
  /// In fr, this message translates to:
  /// **'Tu es face à la Qibla'**
  String get qiblaFaceA;

  /// No description provided for @qiblaTournerDroite.
  ///
  /// In fr, this message translates to:
  /// **'Tourne de {degres}° vers la droite'**
  String qiblaTournerDroite(int degres);

  /// No description provided for @qiblaTournerGauche.
  ///
  /// In fr, this message translates to:
  /// **'Tourne de {degres}° vers la gauche'**
  String qiblaTournerGauche(int degres);

  /// No description provided for @qiblaCalibrer.
  ///
  /// In fr, this message translates to:
  /// **'Calibre ta boussole : décris lentement un 8 avec le téléphone, loin des objets métalliques et des appareils électriques.'**
  String get qiblaCalibrer;

  /// No description provided for @qiblaCommentCalibrer.
  ///
  /// In fr, this message translates to:
  /// **'Comment calibrer la boussole ?'**
  String get qiblaCommentCalibrer;

  /// No description provided for @qiblaDirectionStatique.
  ///
  /// In fr, this message translates to:
  /// **'La Qibla est à {degres}° du nord géographique, dans le sens des aiguilles d\'une montre.'**
  String qiblaDirectionStatique(String degres);

  /// No description provided for @qiblaLectureBoussole.
  ///
  /// In fr, this message translates to:
  /// **'Lecture de la boussole…'**
  String get qiblaLectureBoussole;

  /// No description provided for @qiblaFiabilite.
  ///
  /// In fr, this message translates to:
  /// **'Fiabilité : {niveau}'**
  String qiblaFiabilite(String niveau);

  /// No description provided for @qiblaFiabiliteHaute.
  ///
  /// In fr, this message translates to:
  /// **'élevée'**
  String get qiblaFiabiliteHaute;

  /// No description provided for @qiblaFiabiliteMoyenne.
  ///
  /// In fr, this message translates to:
  /// **'moyenne'**
  String get qiblaFiabiliteMoyenne;

  /// No description provided for @qiblaFiabiliteFaible.
  ///
  /// In fr, this message translates to:
  /// **'faible'**
  String get qiblaFiabiliteFaible;

  /// No description provided for @qiblaFiabiliteInconnue.
  ///
  /// In fr, this message translates to:
  /// **'inconnue'**
  String get qiblaFiabiliteInconnue;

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

  /// No description provided for @suiviJourAVenir.
  ///
  /// In fr, this message translates to:
  /// **'Jour à venir'**
  String get suiviJourAVenir;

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

  /// No description provided for @suiviPositionRequise.
  ///
  /// In fr, this message translates to:
  /// **'Définis ta position pour cocher les prières d\'aujourd\'hui.'**
  String get suiviPositionRequise;

  /// No description provided for @suiviEvenementsMois.
  ///
  /// In fr, this message translates to:
  /// **'Événements du mois'**
  String get suiviEvenementsMois;

  /// No description provided for @contenuBrouillon.
  ///
  /// In fr, this message translates to:
  /// **'brouillon'**
  String get contenuBrouillon;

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

  /// No description provided for @priereEvenementNouvelAn.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel an hégirien'**
  String get priereEvenementNouvelAn;

  /// No description provided for @priereEvenementRamadan.
  ///
  /// In fr, this message translates to:
  /// **'Début du Ramadan'**
  String get priereEvenementRamadan;

  /// No description provided for @priereEvenementAidFitr.
  ///
  /// In fr, this message translates to:
  /// **'Aïd al-Fitr'**
  String get priereEvenementAidFitr;

  /// No description provided for @priereEvenementAidAdha.
  ///
  /// In fr, this message translates to:
  /// **'Aïd al-Adha'**
  String get priereEvenementAidAdha;

  /// No description provided for @priereEvenementAchoura.
  ///
  /// In fr, this message translates to:
  /// **'Achoura'**
  String get priereEvenementAchoura;

  /// No description provided for @priereEvenementMawlid.
  ///
  /// In fr, this message translates to:
  /// **'Mawlid'**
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

  /// No description provided for @priereAjustementValeur.
  ///
  /// In fr, this message translates to:
  /// **'{valeur} min'**
  String priereAjustementValeur(String valeur);

  /// No description provided for @ajustementMoins.
  ///
  /// In fr, this message translates to:
  /// **'Diminuer'**
  String get ajustementMoins;

  /// No description provided for @ajustementPlus.
  ///
  /// In fr, this message translates to:
  /// **'Augmenter'**
  String get ajustementPlus;

  /// No description provided for @notifSonAdhan.
  ///
  /// In fr, this message translates to:
  /// **'Son de l\'adhan'**
  String get notifSonAdhan;

  /// No description provided for @sonAdhanSysteme.
  ///
  /// In fr, this message translates to:
  /// **'Son par défaut du téléphone'**
  String get sonAdhanSysteme;

  /// No description provided for @sonAdhanSilencieux.
  ///
  /// In fr, this message translates to:
  /// **'Silencieux (vibration)'**
  String get sonAdhanSilencieux;

  /// No description provided for @notifAutresAdhans.
  ///
  /// In fr, this message translates to:
  /// **'D\'autres voix d\'adhan seront ajoutées plus tard.'**
  String get notifAutresAdhans;

  /// No description provided for @notifTest.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer une notification de test'**
  String get notifTest;

  /// No description provided for @notifTestTitre.
  ///
  /// In fr, this message translates to:
  /// **'Notification de test'**
  String get notifTestTitre;

  /// No description provided for @notifTestCorps.
  ///
  /// In fr, this message translates to:
  /// **'Les notifications d\'adhan fonctionnent sur ce téléphone.'**
  String get notifTestCorps;

  /// No description provided for @notifTitreAdhan.
  ///
  /// In fr, this message translates to:
  /// **'{priere} · {heure}'**
  String notifTitreAdhan(String priere, String heure);

  /// No description provided for @notifCorpsAdhan.
  ///
  /// In fr, this message translates to:
  /// **'C\'est l\'heure de la prière.'**
  String get notifCorpsAdhan;

  /// No description provided for @notifTitreRappel.
  ///
  /// In fr, this message translates to:
  /// **'{priere} dans {minutes} min'**
  String notifTitreRappel(String priere, int minutes);

  /// No description provided for @notifCorpsRappel.
  ///
  /// In fr, this message translates to:
  /// **'À {heure}'**
  String notifCorpsRappel(String heure);

  /// No description provided for @notifCanalAdhan.
  ///
  /// In fr, this message translates to:
  /// **'Adhan — {son}'**
  String notifCanalAdhan(String son);

  /// No description provided for @notifCanalAdhanDescription.
  ///
  /// In fr, this message translates to:
  /// **'Notification à l\'heure de chaque prière'**
  String get notifCanalAdhanDescription;

  /// No description provided for @notifCanalRappel.
  ///
  /// In fr, this message translates to:
  /// **'Rappels avant la prière'**
  String get notifCanalRappel;

  /// No description provided for @notifCanalRappelDescription.
  ///
  /// In fr, this message translates to:
  /// **'Rappel quelques minutes avant chaque prière'**
  String get notifCanalRappelDescription;

  /// No description provided for @notifIndisponibles.
  ///
  /// In fr, this message translates to:
  /// **'Notifications indisponibles sur cet appareil'**
  String get notifIndisponibles;

  /// No description provided for @notifNonAutorisees.
  ///
  /// In fr, this message translates to:
  /// **'Notifications non autorisées'**
  String get notifNonAutorisees;

  /// No description provided for @notifPermissionTitre.
  ///
  /// In fr, this message translates to:
  /// **'Notifications d\'adhan'**
  String get notifPermissionTitre;

  /// No description provided for @notifPermissionExplication.
  ///
  /// In fr, this message translates to:
  /// **'Autorise les notifications pour être prévenu à l\'heure de chaque prière, même téléphone verrouillé.'**
  String get notifPermissionExplication;

  /// No description provided for @notifAutoriser.
  ///
  /// In fr, this message translates to:
  /// **'Autoriser les notifications'**
  String get notifAutoriser;

  /// No description provided for @notifRefusees.
  ///
  /// In fr, this message translates to:
  /// **'Notifications refusées. Tu peux les autoriser dans les réglages du téléphone.'**
  String get notifRefusees;

  /// No description provided for @notifModeExact.
  ///
  /// In fr, this message translates to:
  /// **'Alarmes exactes : à la minute près'**
  String get notifModeExact;

  /// No description provided for @notifModeInexact.
  ///
  /// In fr, this message translates to:
  /// **'Alarmes exactes non autorisées : la notification peut arriver avec quelques minutes de retard'**
  String get notifModeInexact;

  /// No description provided for @notifAlarmesExactesExplication.
  ///
  /// In fr, this message translates to:
  /// **'Pour une notification à la minute près, autorise « Alarmes et rappels » pour Manārat.'**
  String get notifAlarmesExactesExplication;

  /// No description provided for @notifAutoriserAlarmes.
  ///
  /// In fr, this message translates to:
  /// **'Autoriser les alarmes exactes'**
  String get notifAutoriserAlarmes;

  /// No description provided for @notifFiabiliteTitre.
  ///
  /// In fr, this message translates to:
  /// **'Fiabilité des notifications'**
  String get notifFiabiliteTitre;

  /// No description provided for @notifFiabiliteSuggestion.
  ///
  /// In fr, this message translates to:
  /// **'Sur certains téléphones, l\'économie d\'énergie bloque les notifications programmées.'**
  String get notifFiabiliteSuggestion;

  /// No description provided for @notifFiabiliteVoir.
  ///
  /// In fr, this message translates to:
  /// **'Conseils'**
  String get notifFiabiliteVoir;

  /// No description provided for @notifFiabiliteIntro.
  ///
  /// In fr, this message translates to:
  /// **'Sur certains téléphones (Xiaomi, Redmi, POCO, Huawei, Oppo, Vivo…), l\'économie d\'énergie supprime les notifications programmées. Pour recevoir l\'adhan à l\'heure :'**
  String get notifFiabiliteIntro;

  /// No description provided for @notifFiabiliteEtape1.
  ///
  /// In fr, this message translates to:
  /// **'Autorise le démarrage automatique de Manārat.'**
  String get notifFiabiliteEtape1;

  /// No description provided for @notifFiabiliteEtape2.
  ///
  /// In fr, this message translates to:
  /// **'Batterie : choisis « Aucune restriction » pour Manārat.'**
  String get notifFiabiliteEtape2;

  /// No description provided for @notifFiabiliteEtape3.
  ///
  /// In fr, this message translates to:
  /// **'Verrouille Manārat dans les applis récentes (icône de cadenas).'**
  String get notifFiabiliteEtape3;

  /// No description provided for @notifFiabiliteOuvrir.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages de l\'appli'**
  String get notifFiabiliteOuvrir;

  /// No description provided for @notifFiabiliteNote.
  ///
  /// In fr, this message translates to:
  /// **'Le nom exact de ces réglages varie selon le téléphone. Le démarrage automatique se trouve souvent dans l\'appli Sécurité.'**
  String get notifFiabiliteNote;

  /// No description provided for @notifDiagnostic.
  ///
  /// In fr, this message translates to:
  /// **'Diagnostic des notifications'**
  String get notifDiagnostic;

  /// No description provided for @notifDiagDisponible.
  ///
  /// In fr, this message translates to:
  /// **'Notifications disponibles'**
  String get notifDiagDisponible;

  /// No description provided for @notifDiagAutorisees.
  ///
  /// In fr, this message translates to:
  /// **'Notifications autorisées'**
  String get notifDiagAutorisees;

  /// No description provided for @notifDiagExactes.
  ///
  /// In fr, this message translates to:
  /// **'Alarmes exactes'**
  String get notifDiagExactes;

  /// No description provided for @notifDiagEnAttente.
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, =0{Aucune notification en attente sur l\'appareil} =1{1 notification en attente sur l\'appareil} other{{n} notifications en attente sur l\'appareil}}'**
  String notifDiagEnAttente(int n);

  /// No description provided for @notifDiagDerniere.
  ///
  /// In fr, this message translates to:
  /// **'Dernière programmation : {date}'**
  String notifDiagDerniere(String date);

  /// No description provided for @notifPlanifieesNombre.
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, =0{Aucune notification programmée} =1{1 notification programmée} other{{n} notifications programmées}}'**
  String notifPlanifieesNombre(int n);

  /// No description provided for @notifAucunePlanifiee.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification programmée.'**
  String get notifAucunePlanifiee;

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

  /// No description provided for @jeuneOui.
  ///
  /// In fr, this message translates to:
  /// **'Jeûné'**
  String get jeuneOui;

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

  /// No description provided for @suiviPriereFuture.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore l\'heure'**
  String get suiviPriereFuture;

  /// No description provided for @profilEffacerDonnees.
  ///
  /// In fr, this message translates to:
  /// **'Effacer mes données locales'**
  String get profilEffacerDonnees;

  /// No description provided for @profilEffacerConfirmation.
  ///
  /// In fr, this message translates to:
  /// **'Seront effacés de ce téléphone :\n• ton journal des prières\n• ton journal des jeûnes\n• tes compteurs de tasbih\n• tous tes réglages : prénom, thème, langue, taille du texte, position choisie, calcul des horaires, adhan et rappels\n• les notifications de prière programmées\n\nCette action est irréversible.'**
  String get profilEffacerConfirmation;

  /// No description provided for @profilEffacerBouton.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get profilEffacerBouton;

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

  /// No description provided for @reglagesTailleNormal.
  ///
  /// In fr, this message translates to:
  /// **'Normal'**
  String get reglagesTailleNormal;

  /// No description provided for @reglagesTailleGrand.
  ///
  /// In fr, this message translates to:
  /// **'Grand'**
  String get reglagesTailleGrand;

  /// No description provided for @reglagesTailleTresGrand.
  ///
  /// In fr, this message translates to:
  /// **'Très grand'**
  String get reglagesTailleTresGrand;

  /// No description provided for @reglagesApercuTexte.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu : le texte de l\'appli s\'affiche à cette taille.'**
  String get reglagesApercuTexte;

  /// No description provided for @reglagesTelechargements.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargements'**
  String get reglagesTelechargements;

  /// No description provided for @telechargementsVide.
  ///
  /// In fr, this message translates to:
  /// **'Aucun téléchargement pour le moment. Le Coran et l\'audio apparaîtront ici.'**
  String get telechargementsVide;

  /// No description provided for @telechargementsEspace.
  ///
  /// In fr, this message translates to:
  /// **'Espace utilisé : {taille} Mo'**
  String telechargementsEspace(int taille);

  /// No description provided for @reglagesLecteurDetecte.
  ///
  /// In fr, this message translates to:
  /// **'Détecté'**
  String get reglagesLecteurDetecte;

  /// No description provided for @reglagesLecteurNonDetecte.
  ///
  /// In fr, this message translates to:
  /// **'Non détecté'**
  String get reglagesLecteurNonDetecte;

  /// No description provided for @reglagesLecteurExplication.
  ///
  /// In fr, this message translates to:
  /// **'Manārat est compatible avec TalkBack (Android) et VoiceOver (iPhone) : boutons, horaires et compteurs sont annoncés. Le lecteur d\'écran s\'active dans les réglages d\'accessibilité du téléphone.'**
  String get reglagesLecteurExplication;

  /// No description provided for @reglagesContrasteSysteme.
  ///
  /// In fr, this message translates to:
  /// **'Activé par le téléphone'**
  String get reglagesContrasteSysteme;

  /// No description provided for @notifAutorisees.
  ///
  /// In fr, this message translates to:
  /// **'Notifications autorisées'**
  String get notifAutorisees;

  /// No description provided for @langueFrancais.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get langueFrancais;

  /// No description provided for @langueAnglais.
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get langueAnglais;

  /// No description provided for @langueArabe.
  ///
  /// In fr, this message translates to:
  /// **'العربية'**
  String get langueArabe;

  /// No description provided for @widgetProchainePriere.
  ///
  /// In fr, this message translates to:
  /// **'Prochaine prière'**
  String get widgetProchainePriere;

  /// No description provided for @widgetDans.
  ///
  /// In fr, this message translates to:
  /// **'dans %s'**
  String get widgetDans;

  /// No description provided for @widgetSansPosition.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre Manārat pour choisir ta position'**
  String get widgetSansPosition;

  /// No description provided for @widgetAOuvrir.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre Manārat pour mettre à jour'**
  String get widgetAOuvrir;

  /// No description provided for @widgetPrieres.
  ///
  /// In fr, this message translates to:
  /// **'Prières'**
  String get widgetPrieres;

  /// No description provided for @widgetJeune.
  ///
  /// In fr, this message translates to:
  /// **'Jeûne'**
  String get widgetJeune;

  /// No description provided for @widgetPasDeJeune.
  ///
  /// In fr, this message translates to:
  /// **'Pas de jeûne noté'**
  String get widgetPasDeJeune;

  /// No description provided for @widgetPriereFaite.
  ///
  /// In fr, this message translates to:
  /// **'{priere} : accomplie'**
  String widgetPriereFaite(String priere);

  /// No description provided for @widgetPriereNonFaite.
  ///
  /// In fr, this message translates to:
  /// **'{priere} : non notée'**
  String widgetPriereNonFaite(String priere);

  /// No description provided for @accueilSalutationPrenom.
  ///
  /// In fr, this message translates to:
  /// **'Salam ʿalaykum, {prenom}'**
  String accueilSalutationPrenom(String prenom);

  /// No description provided for @profilDonneesLocales.
  ///
  /// In fr, this message translates to:
  /// **'Tes données restent sur ce téléphone.'**
  String get profilDonneesLocales;

  /// No description provided for @profilSerie.
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, =1{série 1 jour} other{série {n} jours}}'**
  String profilSerie(int n);

  /// No description provided for @profilSerieZero.
  ///
  /// In fr, this message translates to:
  /// **'Commence ta série aujourd\'hui'**
  String get profilSerieZero;

  /// No description provided for @profilPrenomTitre.
  ///
  /// In fr, this message translates to:
  /// **'Ton prénom'**
  String get profilPrenomTitre;

  /// No description provided for @profilPrenomAide.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif. Il reste sur ce téléphone et n\'est jamais envoyé.'**
  String get profilPrenomAide;

  /// No description provided for @profilModifierPrenom.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le prénom'**
  String get profilModifierPrenom;

  /// No description provided for @enregistrer.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get enregistrer;

  /// No description provided for @profilExportSujet.
  ///
  /// In fr, this message translates to:
  /// **'Mes données Manārat'**
  String get profilExportSujet;

  /// No description provided for @profilExportErreur.
  ///
  /// In fr, this message translates to:
  /// **'L\'export n\'a pas pu être préparé.'**
  String get profilExportErreur;

  /// No description provided for @profilEffacerFait.
  ///
  /// In fr, this message translates to:
  /// **'Données locales effacées'**
  String get profilEffacerFait;

  /// No description provided for @aProposTitre.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get aProposTitre;

  /// No description provided for @aProposSlogan.
  ///
  /// In fr, this message translates to:
  /// **'Gratuite, sans publicité, sans pistage, open source'**
  String get aProposSlogan;

  /// No description provided for @aProposVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version {version} (build {build})'**
  String aProposVersion(String version, String build);

  /// No description provided for @aProposCredits.
  ///
  /// In fr, this message translates to:
  /// **'Crédits & licences'**
  String get aProposCredits;

  /// No description provided for @aProposConfidentialite.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get aProposConfidentialite;

  /// No description provided for @aProposSignaler.
  ///
  /// In fr, this message translates to:
  /// **'Signaler une erreur'**
  String get aProposSignaler;

  /// No description provided for @aProposCodeSource.
  ///
  /// In fr, this message translates to:
  /// **'Code source'**
  String get aProposCodeSource;

  /// No description provided for @creditsPolices.
  ///
  /// In fr, this message translates to:
  /// **'Polices'**
  String get creditsPolices;

  /// No description provided for @creditsIcones.
  ///
  /// In fr, this message translates to:
  /// **'Icônes'**
  String get creditsIcones;

  /// No description provided for @creditsIconesPerso.
  ///
  /// In fr, this message translates to:
  /// **'Icônes personnalisées (Kaaba, mihrab, minaret, mushaf, tasbih…) dessinées pour Manārat dans le style de Lucide.'**
  String get creditsIconesPerso;

  /// No description provided for @creditsCalcul.
  ///
  /// In fr, this message translates to:
  /// **'Calcul des horaires'**
  String get creditsCalcul;

  /// No description provided for @creditsCalendrier.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier hégirien'**
  String get creditsCalendrier;

  /// No description provided for @creditsLicencesPaquets.
  ///
  /// In fr, this message translates to:
  /// **'Licences des paquets'**
  String get creditsLicencesPaquets;

  /// No description provided for @creditsLicencesPaquetsDetail.
  ///
  /// In fr, this message translates to:
  /// **'Licences complètes des bibliothèques et des polices'**
  String get creditsLicencesPaquetsDetail;

  /// No description provided for @signalerCategorie.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get signalerCategorie;

  /// No description provided for @signalerBug.
  ///
  /// In fr, this message translates to:
  /// **'Bug'**
  String get signalerBug;

  /// No description provided for @signalerContenu.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de contenu'**
  String get signalerContenu;

  /// No description provided for @signalerSuggestion.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion'**
  String get signalerSuggestion;

  /// No description provided for @signalerMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ton message'**
  String get signalerMessage;

  /// No description provided for @signalerInclureInfos.
  ///
  /// In fr, this message translates to:
  /// **'Inclure la version et le système'**
  String get signalerInclureInfos;

  /// No description provided for @signalerEcrire.
  ///
  /// In fr, this message translates to:
  /// **'Écrire l\'e-mail'**
  String get signalerEcrire;

  /// No description provided for @signalerAide.
  ///
  /// In fr, this message translates to:
  /// **'Ton application e-mail s\'ouvre avec le message prêt ; rien n\'est envoyé sans toi.'**
  String get signalerAide;

  /// No description provided for @signalerAucuneAppli.
  ///
  /// In fr, this message translates to:
  /// **'Aucune application e-mail trouvée.'**
  String get signalerAucuneAppli;

  /// No description provided for @texteNonCharge.
  ///
  /// In fr, this message translates to:
  /// **'Le texte n\'a pas pu être chargé.'**
  String get texteNonCharge;

  /// No description provided for @lienNonOuvert.
  ///
  /// In fr, this message translates to:
  /// **'Le lien n\'a pas pu être ouvert.'**
  String get lienNonOuvert;

  /// No description provided for @tasbihObjectif.
  ///
  /// In fr, this message translates to:
  /// **'Objectif : {n}'**
  String tasbihObjectif(int n);

  /// No description provided for @tasbihSansObjectif.
  ///
  /// In fr, this message translates to:
  /// **'Sans objectif'**
  String get tasbihSansObjectif;

  /// No description provided for @tasbihLibre.
  ///
  /// In fr, this message translates to:
  /// **'Libre'**
  String get tasbihLibre;

  /// No description provided for @tasbihCompter.
  ///
  /// In fr, this message translates to:
  /// **'Compter, {n}'**
  String tasbihCompter(int n);

  /// No description provided for @tasbihObjectifAtteint.
  ///
  /// In fr, this message translates to:
  /// **'Objectif atteint : {n}'**
  String tasbihObjectifAtteint(int n);

  /// No description provided for @tasbihRemettreAZero.
  ///
  /// In fr, this message translates to:
  /// **'Remettre à zéro'**
  String get tasbihRemettreAZero;

  /// No description provided for @tasbihRemettreConfirmation.
  ///
  /// In fr, this message translates to:
  /// **'Revenir au début de la série, compteur à zéro ? Les nombres d\'aujourd\'hui et le total sont conservés.'**
  String get tasbihRemettreConfirmation;

  /// No description provided for @tasbihAnnuler.
  ///
  /// In fr, this message translates to:
  /// **'Annuler le dernier'**
  String get tasbihAnnuler;

  /// No description provided for @tasbihAujourdhui.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get tasbihAujourdhui;

  /// No description provided for @tasbihTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get tasbihTotal;

  /// No description provided for @tasbihPhraseLibre.
  ///
  /// In fr, this message translates to:
  /// **'Sans phrase (libre)'**
  String get tasbihPhraseLibre;

  /// No description provided for @tasbihReglages.
  ///
  /// In fr, this message translates to:
  /// **'Réglages du tasbih'**
  String get tasbihReglages;

  /// No description provided for @tasbihVibration.
  ///
  /// In fr, this message translates to:
  /// **'Vibration'**
  String get tasbihVibration;

  /// No description provided for @tasbihEcranAllume.
  ///
  /// In fr, this message translates to:
  /// **'Garder l\'écran allumé'**
  String get tasbihEcranAllume;

  /// No description provided for @duaTasbihDetail.
  ///
  /// In fr, this message translates to:
  /// **'Compteur et objectif'**
  String get duaTasbihDetail;

  /// No description provided for @duaInvocations.
  ///
  /// In fr, this message translates to:
  /// **'Invocations'**
  String get duaInvocations;

  /// No description provided for @tasbihSon.
  ///
  /// In fr, this message translates to:
  /// **'Bip à l\'objectif'**
  String get tasbihSon;

  /// No description provided for @tasbihChoisirSerie.
  ///
  /// In fr, this message translates to:
  /// **'Choisir les dhikr'**
  String get tasbihChoisirSerie;

  /// No description provided for @tasbihChoisirSerieAide.
  ///
  /// In fr, this message translates to:
  /// **'Coche un ou plusieurs dhikr : ils s\'enchaînent dans cet ordre.'**
  String get tasbihChoisirSerieAide;

  /// No description provided for @tasbihValider.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get tasbihValider;

  /// No description provided for @tasbihEtape.
  ///
  /// In fr, this message translates to:
  /// **'{n} / {total}'**
  String tasbihEtape(int n, int total);

  /// No description provided for @tasbihToucherSuivant.
  ///
  /// In fr, this message translates to:
  /// **'Touche le cercle pour passer au dhikr suivant'**
  String get tasbihToucherSuivant;

  /// No description provided for @tasbihToucherRecommencer.
  ///
  /// In fr, this message translates to:
  /// **'Série terminée — touche le cercle pour recommencer'**
  String get tasbihToucherRecommencer;

  /// No description provided for @tasbihSeriesTerminees.
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, =1{1 série terminée} other{{n} séries terminées}}'**
  String tasbihSeriesTerminees(int n);

  /// No description provided for @tasbihCompterSuivant.
  ///
  /// In fr, this message translates to:
  /// **'Objectif atteint, {n}. Toucher pour le dhikr suivant'**
  String tasbihCompterSuivant(int n);

  /// No description provided for @tasbihDefilerAide.
  ///
  /// In fr, this message translates to:
  /// **'Fais glisser vers le haut ou le bas pour changer de dhikr'**
  String get tasbihDefilerAide;

  /// No description provided for @priereSoubh.
  ///
  /// In fr, this message translates to:
  /// **'Soubh'**
  String get priereSoubh;

  /// No description provided for @priereAbrevSoubh.
  ///
  /// In fr, this message translates to:
  /// **'S'**
  String get priereAbrevSoubh;

  /// No description provided for @profilNiveauArabe.
  ///
  /// In fr, this message translates to:
  /// **'Niveau d\'arabe'**
  String get profilNiveauArabe;

  /// No description provided for @profilBadges.
  ///
  /// In fr, this message translates to:
  /// **'Badges'**
  String get profilBadges;

  /// No description provided for @profilFavoris.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get profilFavoris;

  /// No description provided for @suiviBarreJour.
  ///
  /// In fr, this message translates to:
  /// **'{jour} : {fait} prières sur 5'**
  String suiviBarreJour(String jour, int fait);

  /// No description provided for @profilFaq.
  ///
  /// In fr, this message translates to:
  /// **'Questions fréquentes'**
  String get profilFaq;

  /// Promesse de l’écran de lancement
  ///
  /// In fr, this message translates to:
  /// **'Un phare pour chaque pas'**
  String get lancementPromesse;

  /// Ligne dorée de l’écran de lancement
  ///
  /// In fr, this message translates to:
  /// **'Gratuit · Sans pub · Open source'**
  String get lancementEngagements;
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
