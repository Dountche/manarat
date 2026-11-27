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

  /// No description provided for @appName.
  ///
  /// In fr, this message translates to:
  /// **'Manâra'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navQuran.
  ///
  /// In fr, this message translates to:
  /// **'Coran'**
  String get navQuran;

  /// No description provided for @navPrayer.
  ///
  /// In fr, this message translates to:
  /// **'Prière'**
  String get navPrayer;

  /// No description provided for @navDua.
  ///
  /// In fr, this message translates to:
  /// **'Du\'a'**
  String get navDua;

  /// No description provided for @navLearn.
  ///
  /// In fr, this message translates to:
  /// **'Apprendre'**
  String get navLearn;

  /// No description provided for @homeGreeting.
  ///
  /// In fr, this message translates to:
  /// **'As Salamou\'alaykoum'**
  String get homeGreeting;

  /// No description provided for @homeNextPrayer.
  ///
  /// In fr, this message translates to:
  /// **'Prochaine prière'**
  String get homeNextPrayer;

  /// No description provided for @homeHadithOfDay.
  ///
  /// In fr, this message translates to:
  /// **'Hadith du jour'**
  String get homeHadithOfDay;

  /// No description provided for @homeResume.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get homeResume;

  /// No description provided for @profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @themeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeDark;

  /// No description provided for @themeReading.
  ///
  /// In fr, this message translates to:
  /// **'Lecture'**
  String get themeReading;

  /// No description provided for @themeSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get themeSystem;

  /// No description provided for @themeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get themeLabel;

  /// No description provided for @languageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get languageLabel;

  /// No description provided for @search.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get search;

  /// No description provided for @favorites.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get favorites;

  /// No description provided for @download.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger'**
  String get download;

  /// No description provided for @share.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get share;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @next.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get previous;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @quranSurah.
  ///
  /// In fr, this message translates to:
  /// **'Sourate'**
  String get quranSurah;

  /// No description provided for @quranJuz.
  ///
  /// In fr, this message translates to:
  /// **'Juz'**
  String get quranJuz;

  /// No description provided for @quranPage.
  ///
  /// In fr, this message translates to:
  /// **'Page'**
  String get quranPage;

  /// No description provided for @quranMushafMode.
  ///
  /// In fr, this message translates to:
  /// **'Mushaf'**
  String get quranMushafMode;

  /// No description provided for @quranVerseMode.
  ///
  /// In fr, this message translates to:
  /// **'Verset par verset'**
  String get quranVerseMode;

  /// No description provided for @quranBookmark.
  ///
  /// In fr, this message translates to:
  /// **'Point d\'arrêt'**
  String get quranBookmark;

  /// No description provided for @quranTafsir.
  ///
  /// In fr, this message translates to:
  /// **'Tafsir'**
  String get quranTafsir;

  /// No description provided for @quranReciter.
  ///
  /// In fr, this message translates to:
  /// **'Récitateur'**
  String get quranReciter;

  /// No description provided for @quranTranslation.
  ///
  /// In fr, this message translates to:
  /// **'Traduction'**
  String get quranTranslation;

  /// No description provided for @prayerTimes.
  ///
  /// In fr, this message translates to:
  /// **'Horaires de prière'**
  String get prayerTimes;

  /// No description provided for @prayerFajr.
  ///
  /// In fr, this message translates to:
  /// **'Fajr'**
  String get prayerFajr;

  /// No description provided for @prayerChourouq.
  ///
  /// In fr, this message translates to:
  /// **'Chourouq'**
  String get prayerChourouq;

  /// No description provided for @prayerDhuhr.
  ///
  /// In fr, this message translates to:
  /// **'Dhuhr'**
  String get prayerDhuhr;

  /// No description provided for @prayerAsr.
  ///
  /// In fr, this message translates to:
  /// **'Asr'**
  String get prayerAsr;

  /// No description provided for @prayerMaghrib.
  ///
  /// In fr, this message translates to:
  /// **'Maghrib'**
  String get prayerMaghrib;

  /// No description provided for @prayerIsha.
  ///
  /// In fr, this message translates to:
  /// **'Isha'**
  String get prayerIsha;

  /// No description provided for @prayerQibla.
  ///
  /// In fr, this message translates to:
  /// **'Qibla'**
  String get prayerQibla;

  /// No description provided for @prayerCalendar.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier hégirien'**
  String get prayerCalendar;

  /// No description provided for @prayerSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get prayerSettings;

  /// No description provided for @prayerNextIn.
  ///
  /// In fr, this message translates to:
  /// **'{name} dans'**
  String prayerNextIn(String name);

  /// No description provided for @prayerCountdownH.
  ///
  /// In fr, this message translates to:
  /// **'{h}h {m}min'**
  String prayerCountdownH(int h, String m);

  /// No description provided for @prayerCountdownM.
  ///
  /// In fr, this message translates to:
  /// **'{m}min'**
  String prayerCountdownM(int m);

  /// No description provided for @prayerLocationAuto.
  ///
  /// In fr, this message translates to:
  /// **'Localisation auto ou manuelle'**
  String get prayerLocationAuto;

  /// No description provided for @prayerMethodLabel.
  ///
  /// In fr, this message translates to:
  /// **'Méthode de calcul'**
  String get prayerMethodLabel;

  /// No description provided for @prayerSchoolLabel.
  ///
  /// In fr, this message translates to:
  /// **'École (Asr)'**
  String get prayerSchoolLabel;

  /// No description provided for @prayerSchoolStandard.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get prayerSchoolStandard;

  /// No description provided for @prayerSchoolHanafi.
  ///
  /// In fr, this message translates to:
  /// **'Hanafi'**
  String get prayerSchoolHanafi;

  /// No description provided for @prayerAdhanSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages adhan'**
  String get prayerAdhanSettings;

  /// No description provided for @prayerReminderBefore.
  ///
  /// In fr, this message translates to:
  /// **'Rappel avant'**
  String get prayerReminderBefore;

  /// No description provided for @prayerQiblaDirection.
  ///
  /// In fr, this message translates to:
  /// **'{degrees}° {direction}'**
  String prayerQiblaDirection(String degrees, String direction);

  /// No description provided for @prayerQiblaInstruction.
  ///
  /// In fr, this message translates to:
  /// **'Oriente ton téléphone à plat'**
  String get prayerQiblaInstruction;

  /// No description provided for @prayerAllPassed.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les prières sont passées'**
  String get prayerAllPassed;

  /// No description provided for @trackingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Suivi'**
  String get trackingTitle;

  /// No description provided for @trackingFasting.
  ///
  /// In fr, this message translates to:
  /// **'Jeûne'**
  String get trackingFasting;

  /// No description provided for @trackingFastRecorded.
  ///
  /// In fr, this message translates to:
  /// **'Journée de jeûne enregistrée'**
  String get trackingFastRecorded;

  /// No description provided for @trackingFastTap.
  ///
  /// In fr, this message translates to:
  /// **'Appuyer pour marquer le jeûne'**
  String get trackingFastTap;

  /// No description provided for @trackingToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get trackingToday;

  /// No description provided for @trackingStreak.
  ///
  /// In fr, this message translates to:
  /// **'Série'**
  String get trackingStreak;

  /// No description provided for @trackingDays.
  ///
  /// In fr, this message translates to:
  /// **'{n} j'**
  String trackingDays(int n);

  /// No description provided for @duaThemes.
  ///
  /// In fr, this message translates to:
  /// **'Thèmes d\'invocations'**
  String get duaThemes;

  /// No description provided for @duaMornEvn.
  ///
  /// In fr, this message translates to:
  /// **'Matin & soir'**
  String get duaMornEvn;

  /// No description provided for @duaTasbih.
  ///
  /// In fr, this message translates to:
  /// **'Tasbih'**
  String get duaTasbih;

  /// No description provided for @duaNamesOfAllah.
  ///
  /// In fr, this message translates to:
  /// **'99 noms d\'Allah'**
  String get duaNamesOfAllah;

  /// No description provided for @duaDhikr.
  ///
  /// In fr, this message translates to:
  /// **'Dhikr'**
  String get duaDhikr;

  /// No description provided for @learnCourses.
  ///
  /// In fr, this message translates to:
  /// **'Cours'**
  String get learnCourses;

  /// No description provided for @learnFiqh.
  ///
  /// In fr, this message translates to:
  /// **'Fiqh'**
  String get learnFiqh;

  /// No description provided for @learnAqida.
  ///
  /// In fr, this message translates to:
  /// **'Croyance'**
  String get learnAqida;

  /// No description provided for @learnHistory.
  ///
  /// In fr, this message translates to:
  /// **'Histoire'**
  String get learnHistory;

  /// No description provided for @learnArabic.
  ///
  /// In fr, this message translates to:
  /// **'Arabe'**
  String get learnArabic;

  /// No description provided for @learnSunnah.
  ///
  /// In fr, this message translates to:
  /// **'Sunnah'**
  String get learnSunnah;

  /// No description provided for @learnQuiz.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation'**
  String get learnQuiz;

  /// No description provided for @learnProgress.
  ///
  /// In fr, this message translates to:
  /// **'Progression'**
  String get learnProgress;

  /// No description provided for @learnDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Espace découverte'**
  String get learnDiscover;

  /// No description provided for @learnLocked.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillé'**
  String get learnLocked;

  /// No description provided for @learnValidated.
  ///
  /// In fr, this message translates to:
  /// **'Validé'**
  String get learnValidated;

  /// No description provided for @learnInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get learnInProgress;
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
