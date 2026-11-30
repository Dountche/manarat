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
  String get priereMethodeCalcul => 'طريقة الحساب';

  @override
  String get priereEcoleAsr => 'المذهب (العصر)';

  @override
  String get priereEcoleStandard => 'قياسي';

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
  String get priereToutesPassees => 'انتهت جميع الصلوات';

  @override
  String get suiviTitre => 'المتابعة';

  @override
  String get suiviJeune => 'الصيام';

  @override
  String get suiviJeuneEnregistre => 'يوم صيام مسجّل';

  @override
  String get suiviToucherPourMarquer => 'اضغط لتسجيل الصيام';

  @override
  String get suiviAujourdhui => 'اليوم';

  @override
  String get suiviSerie => 'suiviSerie';

  @override
  String suiviJours(int n) {
    return '$n ي';
  }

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
  String get suiviCetteSemaine => 'هذا الأسبوع';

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
  String get priereEvenementRamadan => 'رمضان (مسوّدة)';

  @override
  String get priereEvenementAidFitr => 'عيد الفطر (مسوّدة)';

  @override
  String get priereEvenementAidAdha => 'عيد الأضحى (مسوّدة)';

  @override
  String get priereEvenementAchoura => 'عاشوراء (مسوّدة)';

  @override
  String get priereEvenementMawlid => 'المولد النبوي (مسوّدة)';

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
  String get priereAjustements => 'priereAjustements';

  @override
  String get jeuneQuestion => 'jeuneQuestion';

  @override
  String get jeuneRamadan => 'jeuneRamadan';

  @override
  String get jeuneSurerogatoire => 'jeuneSurerogatoire';

  @override
  String get jeuneRattrapage => 'jeuneRattrapage';

  @override
  String get jeuneNon => 'jeuneNon';

  @override
  String get jeuneSupprimer => 'jeuneSupprimer';

  @override
  String get jeuneARattraper => 'jeuneARattraper';

  @override
  String get jeuneDecalageRamadan => 'jeuneDecalageRamadan';

  @override
  String jeuneDecalageJour(int n) {
    return '$n jeuneDecalageJour';
  }

  @override
  String get calendrierChangeDateMaghrib => 'calendrierChangeDateMaghrib';

  @override
  String get calendrierChangeDateMinuit => 'calendrierChangeDateMinuit';

  @override
  String suiviSerieJours(int n) {
    return '$n suiviSerieJours';
  }

  @override
  String get suiviPrieresEtJeune => 'suiviPrieresEtJeune';

  @override
  String get profilEffacerDonnees => 'profilEffacerDonnees';

  @override
  String get profilEffacerConfirmation => 'profilEffacerConfirmation';

  @override
  String get profilEffacerBouton => 'profilEffacerBouton';

  @override
  String get suiviPriereFuture => 'suiviPriereFuture';

  @override
  String get jeuneOui => 'jeuneOui';

  @override
  String get hadithNiyyahIntro => 'hadithNiyyahIntro';

  @override
  String get hadithNiyyahTexte => 'hadithNiyyahTexte';

  @override
  String get hadithNiyyahSource => 'hadithNiyyahSource';
}
