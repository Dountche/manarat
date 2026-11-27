// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Manâra';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navPrayer => 'Prayer';

  @override
  String get navDua => 'Du\'a';

  @override
  String get navLearn => 'Learn';

  @override
  String get homeGreeting => 'As Salamou\'alaykoum';

  @override
  String get homeNextPrayer => 'Next prayer';

  @override
  String get homeHadithOfDay => 'Hadith of the day';

  @override
  String get homeResume => 'Resume';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeReading => 'Reading';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLabel => 'Theme';

  @override
  String get languageLabel => 'Language';

  @override
  String get search => 'Search';

  @override
  String get favorites => 'Favorites';

  @override
  String get download => 'Download';

  @override
  String get share => 'Share';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get retry => 'Retry';

  @override
  String get close => 'Close';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get seeAll => 'See all';

  @override
  String get quranSurah => 'Surah';

  @override
  String get quranJuz => 'Juz';

  @override
  String get quranPage => 'Page';

  @override
  String get quranMushafMode => 'Mushaf';

  @override
  String get quranVerseMode => 'Verse by verse';

  @override
  String get quranBookmark => 'Bookmark';

  @override
  String get quranTafsir => 'Tafsir';

  @override
  String get quranReciter => 'Reciter';

  @override
  String get quranTranslation => 'Translation';

  @override
  String get prayerTimes => 'Prayer times';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerChourouq => 'Sunrise';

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
  String get prayerCalendar => 'Hijri calendar';

  @override
  String get prayerSettings => 'Settings';

  @override
  String prayerNextIn(String name) {
    return '$name in';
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
  String get prayerLocationAuto => 'Auto or manual location';

  @override
  String get prayerMethodLabel => 'Calculation method';

  @override
  String get prayerSchoolLabel => 'School (Asr)';

  @override
  String get prayerSchoolStandard => 'Standard';

  @override
  String get prayerSchoolHanafi => 'Hanafi';

  @override
  String get prayerAdhanSettings => 'Adhan settings';

  @override
  String get prayerReminderBefore => 'Remind before';

  @override
  String prayerQiblaDirection(String degrees, String direction) {
    return '$degrees° $direction';
  }

  @override
  String get prayerQiblaInstruction => 'Hold your phone flat';

  @override
  String get prayerAllPassed => 'All prayers have passed';

  @override
  String get trackingTitle => 'Tracking';

  @override
  String get trackingFasting => 'Fasting';

  @override
  String get trackingFastRecorded => 'Fasting day recorded';

  @override
  String get trackingFastTap => 'Tap to mark fasting';

  @override
  String get trackingToday => 'Today';

  @override
  String get trackingStreak => 'Streak';

  @override
  String trackingDays(int n) {
    return '$n d';
  }

  @override
  String get duaThemes => 'Supplication themes';

  @override
  String get duaMornEvn => 'Morning & evening';

  @override
  String get duaTasbih => 'Tasbih';

  @override
  String get duaNamesOfAllah => '99 names of Allah';

  @override
  String get duaDhikr => 'Dhikr';

  @override
  String get learnCourses => 'Courses';

  @override
  String get learnFiqh => 'Fiqh';

  @override
  String get learnAqida => 'Creed';

  @override
  String get learnHistory => 'History';

  @override
  String get learnArabic => 'Arabic';

  @override
  String get learnSunnah => 'Sunnah';

  @override
  String get learnQuiz => 'Assessment';

  @override
  String get learnProgress => 'Progress';

  @override
  String get learnDiscover => 'Discover';

  @override
  String get learnLocked => 'Locked';

  @override
  String get learnValidated => 'Validated';

  @override
  String get learnInProgress => 'In progress';
}
