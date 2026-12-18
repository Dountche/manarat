import 'dart:convert';

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:manarat/coeur/bd/base.dart';

/// Version du format d'export : à incrémenter si la structure change.
const versionExport = 1;

/// Réglages jamais exportés : la position (coordonnées, lieu, mode) reste
/// sur le téléphone.
bool reglageExportable(String cle) => !cle.startsWith('position_');

String _jour(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Toutes les données de l'utilisateur, en JSON lisible.
Future<Map<String, Object?>> construireExport({
  required BaseDonnees bd,
  required String versionApp,
  required DateTime maintenant,
}) async {
  final prieres =
      await (bd.select(bd.journalPrieres)..orderBy([
            (t) => OrderingTerm(expression: t.date),
            (t) => OrderingTerm(expression: t.clePriere),
          ]))
          .get();
  final jeunes = await (bd.select(
    bd.journalJeunes,
  )..orderBy([(t) => OrderingTerm(expression: t.date)])).get();
  final tasbih =
      await (bd.select(bd.journalTasbih)..orderBy([
            (t) => OrderingTerm(expression: t.date),
            (t) => OrderingTerm(expression: t.phraseId),
          ]))
          .get();
  final reglages = await (bd.select(
    bd.reglages,
  )..orderBy([(t) => OrderingTerm(expression: t.cle)])).get();

  return {
    'version_export': versionExport,
    'date_export': maintenant.toIso8601String(),
    'version_app': versionApp,
    'journal_prieres': [
      for (final p in prieres)
        {
          'date': _jour(p.date),
          'priere': p.clePriere,
          'accomplie': p.accomplie,
          'validee_a': p.valideeA?.toIso8601String(),
        },
    ],
    'journal_jeunes': [
      for (final j in jeunes) {'date': _jour(j.date), 'type': j.type},
    ],
    'journal_tasbih': [
      for (final t in tasbih)
        {'date': _jour(t.date), 'phrase': t.phraseId, 'nombre': t.nombre},
    ],
    'reglages': {
      for (final r in reglages)
        if (reglageExportable(r.cle)) r.cle: r.valeur,
    },
  };
}

String exportEnJson(Map<String, Object?> export) =>
    const JsonEncoder.withIndent('  ').convert(export);

String nomFichierExport(DateTime maintenant) =>
    'manarat-export-${_jour(maintenant)}.json';
