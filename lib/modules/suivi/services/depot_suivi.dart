import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:manarat/coeur/bd/base.dart';

class DepotSuivi {
  DepotSuivi(this._bd, {DateTime Function()? horloge})
    : _horloge = horloge ?? DateTime.now;

  final BaseDonnees _bd;
  final DateTime Function() _horloge;

  /// Incrémenté à chaque écriture : les widgets d'écran d'accueil s'y abonnent.
  final modifications = ValueNotifier<int>(0);

  // ---------- journal des prières

  Future<void> basculerPriere(DateTime date, String clePriere) async {
    final jour = _jourDe(date);
    final existant =
        await (_bd.select(_bd.journalPrieres)..where(
              (t) => t.date.equals(jour) & t.clePriere.equals(clePriere),
            ))
            .getSingleOrNull();

    if (existant != null && existant.accomplie) {
      await (_bd.delete(
        _bd.journalPrieres,
      )..where((t) => t.id.equals(existant.id))).go();
    } else if (existant != null) {
      await (_bd.update(
        _bd.journalPrieres,
      )..where((t) => t.id.equals(existant.id))).write(
        JournalPrieresCompanion(
          accomplie: const Value(true),
          valideeA: Value(_horloge()),
        ),
      );
    } else {
      await _bd
          .into(_bd.journalPrieres)
          .insert(
            JournalPrieresCompanion.insert(
              date: jour,
              clePriere: clePriere,
              accomplie: const Value(true),
              valideeA: Value(_horloge()),
            ),
          );
    }
    modifications.value++;
  }

  Future<Map<String, bool>> prieresParJour(DateTime date) async {
    final jour = _jourDe(date);
    final lignes = await (_bd.select(
      _bd.journalPrieres,
    )..where((t) => t.date.equals(jour))).get();
    return {for (final l in lignes) l.clePriere: l.accomplie};
  }

  /// Nombre de prières accomplies par jour, sur [debut, fin).
  Future<Map<DateTime, int>> compteurPrieresEntre(
    DateTime debut,
    DateTime fin,
  ) async {
    final lignes =
        await (_bd.select(_bd.journalPrieres)..where(
              (t) =>
                  t.date.isBiggerOrEqualValue(_jourDe(debut)) &
                  t.date.isSmallerThanValue(_jourDe(fin)) &
                  t.accomplie.equals(true),
            ))
            .get();
    final compteur = <DateTime, int>{};
    for (final l in lignes) {
      final jour = _jourDe(l.date);
      compteur[jour] = (compteur[jour] ?? 0) + 1;
    }
    return compteur;
  }

  Future<Map<DateTime, int>> compteurPrieresParMois(int annee, int mois) =>
      compteurPrieresEntre(DateTime(annee, mois), DateTime(annee, mois + 1));

  /// Jours consécutifs à 5/5. La journée en cours ne casse pas la série tant
  /// qu'elle n'est pas terminée.
  Future<int> serieActuelle({DateTime? aujourdhui}) async {
    final lignes = await (_bd.select(
      _bd.journalPrieres,
    )..where((t) => t.accomplie.equals(true))).get();
    final compteur = <DateTime, int>{};
    for (final l in lignes) {
      final jour = _jourDe(l.date);
      compteur[jour] = (compteur[jour] ?? 0) + 1;
    }

    var jour = _jourDe(aujourdhui ?? _horloge());
    if ((compteur[jour] ?? 0) < 5) jour = _veille(jour);
    var serie = 0;
    while ((compteur[jour] ?? 0) >= 5) {
      serie++;
      jour = _veille(jour);
    }
    return serie;
  }

  // ---------- journal des jeûnes

  Future<void> basculerJeune(DateTime date, String type) async {
    final jour = _jourDe(date);
    final existant =
        await (_bd.select(_bd.journalJeunes)
              ..where((t) => t.date.equals(jour) & t.type.equals(type)))
            .getSingleOrNull();

    if (existant != null) {
      await (_bd.delete(
        _bd.journalJeunes,
      )..where((t) => t.id.equals(existant.id))).go();
    } else {
      await _bd
          .into(_bd.journalJeunes)
          .insert(JournalJeunesCompanion.insert(date: jour, type: type));
    }
    modifications.value++;
  }

  /// Un seul type par jour ; `null` = non jeûné.
  Future<void> definirJeune(DateTime date, String? type) async {
    final jour = _jourDe(date);
    await (_bd.delete(
      _bd.journalJeunes,
    )..where((t) => t.date.equals(jour))).go();
    if (type != null) {
      await _bd
          .into(_bd.journalJeunes)
          .insert(JournalJeunesCompanion.insert(date: jour, type: type));
    }
    modifications.value++;
  }

  /// Type de jeûne par jour, sur [debut, fin).
  Future<Map<DateTime, String>> jeunesEntre(
    DateTime debut,
    DateTime fin,
  ) async {
    final lignes =
        await (_bd.select(_bd.journalJeunes)..where(
              (t) =>
                  t.date.isBiggerOrEqualValue(_jourDe(debut)) &
                  t.date.isSmallerThanValue(_jourDe(fin)),
            ))
            .get();
    return {for (final l in lignes) _jourDe(l.date): l.type};
  }

  Future<Set<DateTime>> joursJeuneParMois(int annee, int mois) async =>
      (await joursJeuneParMoisAvecType(annee, mois)).keys.toSet();

  Future<Map<DateTime, String>> joursJeuneParMoisAvecType(
    int annee,
    int mois,
  ) => jeunesEntre(DateTime(annee, mois), DateTime(annee, mois + 1));

  Future<int> compteurJeuneParType(String type) async {
    final lignes = await (_bd.select(
      _bd.journalJeunes,
    )..where((t) => t.type.equals(type))).get();
    return lignes.length;
  }

  // ---------- Ramadan (mois hégirien 9, décalé de ±1 jour selon l'observation)

  /// Bornes grégoriennes [debut, fin) du Ramadan de l'année hégirienne donnée.
  static ({DateTime debut, DateTime fin, int longueur}) infoRamadanAnnee(
    int anneeHegirienne,
    int decalage,
  ) {
    final h = HijriCalendar();
    final longueur = h.getDaysInMonth(anneeHegirienne, 9);
    final premier = h.hijriToGregorian(anneeHegirienne, 9, 1);
    final dernier = HijriCalendar().hijriToGregorian(
      anneeHegirienne,
      9,
      longueur,
    );
    return (
      debut: DateTime(premier.year, premier.month, premier.day + decalage),
      fin: DateTime(dernier.year, dernier.month, dernier.day + 1 + decalage),
      longueur: longueur,
    );
  }

  /// Ramadan en cours ou, à défaut, le plus récent.
  static ({DateTime debut, DateTime fin, int longueur}) infoRamadan(
    DateTime pourDate,
    int decalage,
  ) {
    final jour = DateTime(pourDate.year, pourDate.month, pourDate.day);
    final annee = HijriCalendar.fromDate(jour).hYear;
    final cetteAnnee = infoRamadanAnnee(annee, decalage);
    return jour.isBefore(cetteAnnee.debut)
        ? infoRamadanAnnee(annee - 1, decalage)
        : cetteAnnee;
  }

  static bool estJourRamadan(DateTime date, int decalage) {
    final jour = DateTime(date.year, date.month, date.day);
    final info = infoRamadan(jour, decalage);
    return !jour.isBefore(info.debut) && jour.isBefore(info.fin);
  }

  Future<Set<DateTime>> _joursJeunesDansPeriode(
    DateTime debut,
    DateTime fin,
  ) async => (await jeunesEntre(debut, fin)).keys.toSet();

  Future<int> joursManquesRamadan({
    required DateTime aujourdhui,
    required DateTime datePremierLancement,
    required int decalageRamadan,
  }) async {
    final info = infoRamadan(aujourdhui, decalageRamadan);

    if (!info.debut.isBefore(aujourdhui)) return 0;
    if (!info.fin.isAfter(datePremierLancement)) return 0;

    final joursJeunes = await _joursJeunesDansPeriode(info.debut, info.fin);

    var manques = 0;
    var jour = info.debut;
    while (jour.isBefore(info.fin)) {
      if (!jour.isBefore(datePremierLancement) &&
          jour.isBefore(aujourdhui) &&
          !joursJeunes.contains(jour)) {
        manques++;
      }
      jour = DateTime(jour.year, jour.month, jour.day + 1);
    }
    return manques;
  }

  /// Règle : à rattraper = jours de Ramadan passés non jeûnés (depuis
  /// l'installation) − jours de rattrapage enregistrés, jamais négatif.
  Future<int> aRattraper({
    required DateTime aujourdhui,
    required DateTime datePremierLancement,
    required int decalageRamadan,
  }) async {
    final manques = await joursManquesRamadan(
      aujourdhui: aujourdhui,
      datePremierLancement: datePremierLancement,
      decalageRamadan: decalageRamadan,
    );
    final rattrapages = await compteurJeuneParType('rattrapage');
    return (manques - rattrapages).clamp(0, 999);
  }

  Future<int> compteurRamadanFait({
    required DateTime aujourdhui,
    required int decalageRamadan,
  }) async {
    final info = infoRamadan(aujourdhui, decalageRamadan);
    if (!info.debut.isBefore(aujourdhui)) return 0;
    final joursJeunes = await _joursJeunesDansPeriode(info.debut, info.fin);
    return joursJeunes.length;
  }

  int longueurRamadan({
    required DateTime aujourdhui,
    required int decalageRamadan,
  }) => infoRamadan(aujourdhui, decalageRamadan).longueur;

  Future<void> effacerToutesDonnees() async {
    await _bd.delete(_bd.journalPrieres).go();
    await _bd.delete(_bd.journalJeunes).go();
    await _bd.delete(_bd.journalTasbih).go();
    await _bd.delete(_bd.reglages).go();
    modifications.value++;
  }

  DateTime _jourDe(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  DateTime _veille(DateTime jour) =>
      DateTime(jour.year, jour.month, jour.day - 1);
}
