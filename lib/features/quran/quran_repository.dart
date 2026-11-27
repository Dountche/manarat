import 'package:drift/drift.dart';
import 'package:manarat/core/db/app_database.dart';

class QuranRepository {
  final AppDatabase _db;

  QuranRepository(this._db);

  Future<List<Surah>> getAllSurahs() {
    return (_db.select(_db.surahs)
          ..orderBy([(t) => OrderingTerm.asc(t.orderInQuran)]))
        .get();
  }

  Future<Surah?> getSurah(int id) {
    return (_db.select(_db.surahs)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<Ayah>> getAyahsForSurah(int surahId) {
    return (_db.select(_db.ayahs)
          ..where((t) => t.surahId.equals(surahId))
          ..orderBy([(t) => OrderingTerm.asc(t.numberInSurah)]))
        .get();
  }

  Future<List<Translation>> getTranslationsForAyah(
    int ayahId,
    String languageCode,
  ) {
    return (_db.select(_db.translations)
          ..where(
            (t) =>
                t.ayahId.equals(ayahId) &
                t.languageCode.equals(languageCode),
          ))
        .get();
  }

  Future<bool> hasSurahData(int surahId) async {
    final count = await (_db.select(_db.ayahs)
          ..where((t) => t.surahId.equals(surahId)))
        .get();
    return count.isNotEmpty;
  }

  Future<void> insertSurah(SurahsCompanion surah) {
    return _db.into(_db.surahs).insertOnConflictUpdate(surah);
  }

  Future<void> insertAyah(AyahsCompanion ayah) {
    return _db.into(_db.ayahs).insertOnConflictUpdate(ayah);
  }

  Future<void> insertTranslation(TranslationsCompanion translation) {
    return _db.into(_db.translations).insertOnConflictUpdate(translation);
  }
}
