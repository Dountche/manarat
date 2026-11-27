import 'package:drift/drift.dart';

import 'connection/connection.dart' as impl;

part 'app_database.g.dart';

class Surahs extends Table {
  IntColumn get id => integer()();
  TextColumn get nameArabic => text()();
  TextColumn get nameSimple => text()();
  TextColumn get nameTranslation => text()();
  TextColumn get revelationType => text()();
  IntColumn get versesCount => integer()();
  IntColumn get orderInQuran => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Ayahs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer().references(Surahs, #id)();
  IntColumn get numberInSurah => integer()();
  TextColumn get textUthmani => text()();
  TextColumn get textSimple => text().nullable()();
  IntColumn get juzNumber => integer().nullable()();
  IntColumn get hizbQuarter => integer().nullable()();
  IntColumn get page => integer().nullable()();
}

class Translations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ayahId => integer().references(Ayahs, #id)();
  TextColumn get languageCode => text()();
  TextColumn get content => text()();
  TextColumn get resourceName => text()();
}

class PrayerLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get prayerKey => text()();
  BoolColumn get completed =>
      boolean().withDefault(const Constant(false))();
}

class FastLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get type => text()();
}

@DriftDatabase(
    tables: [Surahs, Ayahs, Translations, PrayerLogs, FastLogs])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(impl.openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(prayerLogs);
            await m.createTable(fastLogs);
          }
        },
      );
}
