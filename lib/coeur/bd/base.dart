import 'package:drift/drift.dart';

import 'connexion.dart';

part 'base.g.dart';

@DataClassName('JournalPriere')
class JournalPrieres extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get clePriere => text().named('prayer_key')();
  BoolColumn get accomplie =>
      boolean().named('completed').withDefault(const Constant(false))();
}

@DataClassName('JournalJeune')
class JournalJeunes extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get type => text()();
}

@DataClassName('Reglage')
class Reglages extends Table {
  TextColumn get cle => text().named('key')();
  TextColumn get valeur => text().named('value')();

  @override
  Set<Column> get primaryKey => {cle};
}

@DriftDatabase(tables: [JournalPrieres, JournalJeunes, Reglages])
class BaseDonnees extends _$BaseDonnees {
  BaseDonnees() : super(ouvrirConnexion());

  BaseDonnees.pourTest(super.e);

  @override
  int get schemaVersion => 1;
}
