// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class SAr extends S {
  SAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'منارة';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navQuran => 'القرآن';

  @override
  String get navPrayer => 'الصلاة';

  @override
  String get navDua => 'الدعاء';

  @override
  String get navLearn => 'التعلّم';

  @override
  String get homeGreeting => 'السّلام عليكم';

  @override
  String get homeNextPrayer => 'الصلاة القادمة';

  @override
  String get homeHadithOfDay => 'حديث اليوم';

  @override
  String get homeResume => 'متابعة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeReading => 'قراءة';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLabel => 'المظهر';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get search => 'بحث';

  @override
  String get favorites => 'المفضلة';

  @override
  String get download => 'تحميل';

  @override
  String get share => 'مشاركة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get close => 'إغلاق';

  @override
  String get next => 'التالي';

  @override
  String get previous => 'السابق';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get quranSurah => 'سورة';

  @override
  String get quranJuz => 'جزء';

  @override
  String get quranPage => 'صفحة';

  @override
  String get quranMushafMode => 'مصحف';

  @override
  String get quranVerseMode => 'آية بآية';

  @override
  String get quranBookmark => 'علامة مرجعية';

  @override
  String get quranTafsir => 'تفسير';

  @override
  String get quranReciter => 'القارئ';

  @override
  String get quranTranslation => 'ترجمة';

  @override
  String get prayerTimes => 'مواقيت الصلاة';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerChourouq => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerQibla => 'القبلة';

  @override
  String get prayerCalendar => 'التقويم الهجري';

  @override
  String get prayerSettings => 'الإعدادات';

  @override
  String prayerNextIn(String name) {
    return '$name بعد';
  }

  @override
  String prayerCountdownH(int h, String m) {
    return '$h سا $m د';
  }

  @override
  String prayerCountdownM(int m) {
    return '$m د';
  }

  @override
  String get prayerLocationAuto => 'تحديد الموقع تلقائي أو يدوي';

  @override
  String get prayerMethodLabel => 'طريقة الحساب';

  @override
  String get prayerSchoolLabel => 'المذهب (العصر)';

  @override
  String get prayerSchoolStandard => 'قياسي';

  @override
  String get prayerSchoolHanafi => 'حنفي';

  @override
  String get prayerAdhanSettings => 'إعدادات الأذان';

  @override
  String get prayerReminderBefore => 'تذكير قبل';

  @override
  String prayerQiblaDirection(String degrees, String direction) {
    return '$degrees° $direction';
  }

  @override
  String get prayerQiblaInstruction => 'ضع هاتفك بشكل مسطّح';

  @override
  String get prayerAllPassed => 'انتهت جميع الصلوات';

  @override
  String get trackingTitle => 'المتابعة';

  @override
  String get trackingFasting => 'الصيام';

  @override
  String get trackingFastRecorded => 'يوم صيام مسجّل';

  @override
  String get trackingFastTap => 'اضغط لتسجيل الصيام';

  @override
  String get trackingToday => 'اليوم';

  @override
  String get trackingStreak => 'سلسلة';

  @override
  String trackingDays(int n) {
    return '$n ي';
  }

  @override
  String get duaThemes => 'أبواب الأدعية';

  @override
  String get duaMornEvn => 'أذكار الصباح والمساء';

  @override
  String get duaTasbih => 'تسبيح';

  @override
  String get duaNamesOfAllah => 'أسماء الله الحسنى';

  @override
  String get duaDhikr => 'ذكر';

  @override
  String get learnCourses => 'الدروس';

  @override
  String get learnFiqh => 'فقه';

  @override
  String get learnAqida => 'عقيدة';

  @override
  String get learnHistory => 'تاريخ';

  @override
  String get learnArabic => 'العربية';

  @override
  String get learnSunnah => 'سنّة';

  @override
  String get learnQuiz => 'تقييم';

  @override
  String get learnProgress => 'التقدّم';

  @override
  String get learnDiscover => 'اكتشاف';

  @override
  String get learnLocked => 'مقفل';

  @override
  String get learnValidated => 'مُصادق عليه';

  @override
  String get learnInProgress => 'قيد التقدّم';
}
