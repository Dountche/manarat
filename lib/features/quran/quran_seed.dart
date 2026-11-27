import 'package:drift/drift.dart';
import 'package:manarat/core/db/app_database.dart';
import 'package:manarat/features/quran/quran_repository.dart';

/// Seed temporaire Al-Fatiha pour le spike technique.
/// Sera remplacé par Content Sync (Quran Foundation) en production.
Future<void> seedAlFatiha(QuranRepository repo) async {
  if (await repo.hasSurahData(1)) return;

  await repo.insertSurah(
    SurahsCompanion.insert(
      id: const Value(1),
      nameArabic: 'الفاتحة',
      nameSimple: 'Al-Fatihah',
      nameTranslation: "L'Ouverture",
      revelationType: 'meccan',
      versesCount: 7,
      orderInQuran: 1,
    ),
  );

  const ayahs = [
    'بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
    'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَـٰلَمِينَ',
    'ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
    'مَـٰلِكِ يَوْمِ ٱلدِّينِ',
    'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
    'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ',
    'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ ٱلْمَغْضُوبِ عَلَيْهِمْ وَلَا ٱلضَّآلِّينَ',
  ];

  const translationsFr = [
    'Au nom d\'Allah, le Tout Miséricordieux, le Très Miséricordieux.',
    'Louange à Allah, Seigneur de l\'univers.',
    'Le Tout Miséricordieux, le Très Miséricordieux,',
    'Maître du Jour de la rétribution.',
    'C\'est Toi [Seul] que nous adorons, et c\'est Toi [Seul] dont nous implorons secours.',
    'Guide-nous dans le droit chemin,',
    'le chemin de ceux que Tu as comblés de faveurs, non pas de ceux qui ont encouru Ta colère, ni des égarés.',
  ];

  for (var i = 0; i < ayahs.length; i++) {
    final ayahId = i + 1;
    await repo.insertAyah(
      AyahsCompanion.insert(
        id: Value(ayahId),
        surahId: 1,
        numberInSurah: ayahId,
        textUthmani: ayahs[i],
        juzNumber: const Value(1),
        page: const Value(1),
      ),
    );
    await repo.insertTranslation(
      TranslationsCompanion.insert(
        ayahId: ayahId,
        languageCode: 'fr',
        content: translationsFr[i],
        resourceName: 'Seed temporaire',
      ),
    );
  }
}
