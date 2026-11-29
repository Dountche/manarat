import 'package:drift/drift.dart';
import 'package:manarat/coeur/bd/base.dart';

class DepotSuivi {
  final BaseDonnees _bd;

  DepotSuivi(this._bd);

  // ---------- journal des prières

  Future<void> basculerPriere(DateTime date, String clePriere) async {
    final jour = _jourDe(date);
    final existant = await (_bd.select(_bd.journalPrieres)
          ..where((t) =>
              t.date.equals(jour) & t.clePriere.equals(clePriere)))
        .getSingleOrNull();

    if (existant != null) {
      if (existant.accomplie) {
        await (_bd.delete(_bd.journalPrieres)
              ..where((t) => t.id.equals(existant.id)))
            .go();
      } else {
        await (_bd.update(_bd.journalPrieres)
              ..where((t) => t.id.equals(existant.id)))
            .write(const JournalPrieresCompanion(accomplie: Value(true)));
      }
    } else {
      await _bd.into(_bd.journalPrieres).insert(JournalPrieresCompanion.insert(
            date: jour,
            clePriere: clePriere,
            accomplie: const Value(true),
          ));
    }
  }

  Future<Map<String, bool>> prieresParJour(DateTime date) async {
    final jour = _jourDe(date);
    final logs = await (_bd.select(_bd.journalPrieres)
          ..where((t) => t.date.equals(jour)))
        .get();

    final resultat = <String, bool>{};
    for (final log in logs) {
      resultat[log.clePriere] = log.accomplie;
    }
    return resultat;
  }

  Future<Map<DateTime, int>> compteurPrieresParMois(
      int annee, int mois) async {
    final debut = DateTime(annee, mois);
    final fin = DateTime(annee, mois + 1);

    final logs = await (_bd.select(_bd.journalPrieres)
          ..where(
              (t) => t.date.isBiggerOrEqualValue(debut) & t.date.isSmallerThanValue(fin) & t.accomplie.equals(true)))
        .get();

    final compteur = <DateTime, int>{};
    for (final log in logs) {
      final jour = _jourDe(log.date);
      compteur[jour] = (compteur[jour] ?? 0) + 1;
    }
    return compteur;
  }

  // ---------- journal des jeûnes

  Future<void> basculerJeune(DateTime date, String type) async {
    final jour = _jourDe(date);
    final existant = await (_bd.select(_bd.journalJeunes)
          ..where(
              (t) => t.date.equals(jour) & t.type.equals(type)))
        .getSingleOrNull();

    if (existant != null) {
      await (_bd.delete(_bd.journalJeunes)
            ..where((t) => t.id.equals(existant.id)))
          .go();
    } else {
      await _bd.into(_bd.journalJeunes).insert(JournalJeunesCompanion.insert(
            date: jour,
            type: type,
          ));
    }
  }

  Future<Set<DateTime>> joursJeuneParMois(int annee, int mois) async {
    final debut = DateTime(annee, mois);
    final fin = DateTime(annee, mois + 1);

    final logs = await (_bd.select(_bd.journalJeunes)
          ..where(
              (t) => t.date.isBiggerOrEqualValue(debut) & t.date.isSmallerThanValue(fin)))
        .get();

    return logs.map((l) => _jourDe(l.date)).toSet();
  }

  Future<int> compteurJeuneParType(String type) async {
    final logs = await (_bd.select(_bd.journalJeunes)
          ..where((t) => t.type.equals(type)))
        .get();
    return logs.length;
  }

  Future<Map<DateTime, String>> joursJeuneParMoisAvecType(
      int annee, int mois) async {
    final debut = DateTime(annee, mois);
    final fin = DateTime(annee, mois + 1);

    final logs = await (_bd.select(_bd.journalJeunes)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(debut) &
              t.date.isSmallerThanValue(fin)))
        .get();

    final resultat = <DateTime, String>{};
    for (final log in logs) {
      resultat[_jourDe(log.date)] = log.type;
    }
    return resultat;
  }

  // ---------- statistiques

  Future<int> serieActuelle() async {
    var serie = 0;
    var jour = DateTime.now();

    while (true) {
      final jourDebut = _jourDe(jour);
      final comptage = await (_bd.select(_bd.journalPrieres)
            ..where((t) =>
                t.date.equals(jourDebut) & t.accomplie.equals(true)))
          .get();

      if (comptage.length == 5) {
        serie++;
        jour = jour.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return serie;
  }

  Future<void> effacerToutesDonnees() async {
    await _bd.delete(_bd.journalPrieres).go();
    await _bd.delete(_bd.journalJeunes).go();
    await _bd.delete(_bd.reglages).go();
  }

  DateTime _jourDe(DateTime dt) => DateTime(dt.year, dt.month, dt.day);
}
