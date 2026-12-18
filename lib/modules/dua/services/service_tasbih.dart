import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:manarat/coeur/bd/base.dart';

/// Phrase de dhikr, lue dans `assets/content/tasbih.json` (statut brouillon).
class PhraseTasbih {
  const PhraseTasbih({
    required this.id,
    required this.arabe,
    required this.francais,
    required this.translitteration,
  });

  factory PhraseTasbih.depuisJson(Map<String, Object?> j) => PhraseTasbih(
    id: j['id']! as String,
    arabe: j['arabe']! as String,
    francais: j['francais']! as String,
    translitteration: j['translitteration']! as String,
  );

  final String id;
  final String arabe;
  final String francais;
  final String translitteration;
}

List<PhraseTasbih> lirePhrasesTasbih(String json) {
  final doc = jsonDecode(json) as Map<String, Object?>;
  return [
    for (final p in doc['phrases']! as List)
      PhraseTasbih.depuisJson(p as Map<String, Object?>),
  ];
}

/// Identifiant du mode « libre » (comptage sans phrase).
const phraseLibre = 'libre';
const objectifsTasbih = [33, 99, 100];

/// Compteur de tasbih : état en cours mémorisé dans les réglages, nombres
/// du jour dans `journal_tasbih`. Les écritures sont groupées.
class ServiceTasbih extends ChangeNotifier {
  ServiceTasbih(
    this._bd, {
    DateTime Function()? horloge,
    this.delaiEcriture = const Duration(milliseconds: 500),
  }) : _horloge = horloge ?? DateTime.now;

  final BaseDonnees _bd;
  final DateTime Function() _horloge;
  final Duration delaiEcriture;

  int _compteur = 0;
  int? _objectif = 33;
  String _phraseId = 'subhanallah';
  bool _vibration = true;
  bool _ecranAllume = false;

  /// Nombres déjà en base pour la phrase courante.
  int _aujourdhuiEnBase = 0;
  int _totalEnBase = 0;

  /// Écarts pas encore écrits, par (jour, phrase).
  final Map<(DateTime, String), int> _enAttente = {};

  /// Jour de chaque comptage récent, pour annuler au bon jour.
  final List<DateTime> _joursRecents = [];
  Timer? _minuterie;
  Future<void> _file = Future.value();

  int get compteur => _compteur;
  int? get objectif => _objectif;
  String get phraseId => _phraseId;
  bool get vibration => _vibration;
  bool get ecranAllume => _ecranAllume;

  /// Tours complets de l'objectif (0 en mode sans objectif).
  int get tours => _objectif == null ? 0 : _compteur ~/ _objectif!;

  /// Vrai juste après avoir atteint l'objectif (33, 66, 99…).
  bool get objectifAtteint =>
      _objectif != null && _compteur > 0 && _compteur % _objectif! == 0;

  int get aujourdhui =>
      _aujourdhuiEnBase + (_enAttente[(_jour(_horloge()), _phraseId)] ?? 0);

  int get total {
    var attente = 0;
    for (final MapEntry(key: (_, phrase), value: n) in _enAttente.entries) {
      if (phrase == _phraseId) attente += n;
    }
    return _totalEnBase + attente;
  }

  Future<void> charger() async {
    final lignes = await (_bd.select(
      _bd.reglages,
    )..where((t) => t.cle.like('tasbih_%'))).get();
    final m = {for (final l in lignes) l.cle: l.valeur};
    _compteur = int.tryParse(m['tasbih_compteur'] ?? '') ?? 0;
    final objectif = m['tasbih_objectif'];
    _objectif = objectif == null ? 33 : int.tryParse(objectif);
    _phraseId = m['tasbih_phrase'] ?? 'subhanallah';
    _vibration = m['tasbih_vibration'] != 'false';
    _ecranAllume = m['tasbih_ecran_allume'] == 'true';
    await _relireNombres();
    notifyListeners();
  }

  /// Un comptage. Renvoie vrai si l'objectif vient d'être atteint.
  bool compter() {
    _compteur++;
    final jour = _jour(_horloge());
    _ajouter(jour, _phraseId, 1);
    _joursRecents.add(jour);
    if (_joursRecents.length > 200) _joursRecents.removeAt(0);
    _planifier();
    notifyListeners();
    return objectifAtteint;
  }

  /// Annule le dernier comptage (compteur et journal du jour concerné).
  void annuler() {
    if (_compteur == 0) return;
    _compteur--;
    final jour = _joursRecents.isNotEmpty
        ? _joursRecents.removeLast()
        : _jour(_horloge());
    final dejaCompte = _aujourdhuiEnBase + (_enAttente[(jour, _phraseId)] ?? 0);
    if (jour != _jour(_horloge()) || dejaCompte > 0) {
      _ajouter(jour, _phraseId, -1);
    }
    _planifier();
    notifyListeners();
  }

  /// Remet le compteur à zéro ; le journal (aujourd'hui, total) est gardé.
  void remettreAZero() {
    _compteur = 0;
    _joursRecents.clear();
    _planifier();
    notifyListeners();
  }

  Future<void> choisirPhrase(String id) async {
    if (id == _phraseId) return;
    await enregistrer();
    _phraseId = id;
    _compteur = 0;
    _joursRecents.clear();
    await _relireNombres();
    _planifier();
    notifyListeners();
  }

  void choisirObjectif(int? objectif) {
    _objectif = objectif;
    _planifier();
    notifyListeners();
  }

  void changerVibration(bool valeur) {
    _vibration = valeur;
    _planifier();
    notifyListeners();
  }

  void changerEcranAllume(bool valeur) {
    _ecranAllume = valeur;
    _planifier();
    notifyListeners();
  }

  void _ajouter(DateTime jour, String phrase, int n) {
    final cle = (jour, phrase);
    _enAttente[cle] = (_enAttente[cle] ?? 0) + n;
  }

  void _planifier() {
    _minuterie?.cancel();
    _minuterie = Timer(delaiEcriture, () => unawaited(enregistrer()));
  }

  /// Écrit l'état et les écarts en attente (appelé aussi à la mise en pause).
  Future<void> enregistrer() {
    _minuterie?.cancel();
    _file = _file
        .then((_) => _ecrire())
        .catchError((Object e) => debugPrint('Tasbih : $e'));
    return _file;
  }

  Future<void> _ecrire() async {
    final ecarts = Map.of(_enAttente);
    _enAttente.clear();
    final aujourdhui = _jour(_horloge());
    await _bd.transaction(() async {
      for (final MapEntry(key: (jour, phrase), value: n) in ecarts.entries) {
        if (n == 0) continue;
        await _bd
            .into(_bd.journalTasbih)
            .insert(
              JournalTasbihCompanion.insert(
                date: jour,
                phraseId: phrase,
                nombre: Value(n < 0 ? 0 : n),
              ),
              onConflict: DoUpdate(
                // Jamais sous zéro ; n est un entier calculé ici, pas une saisie.
                (ancien) => JournalTasbihCompanion.custom(
                  nombre: CustomExpression<int>(
                    'MAX("journal_tasbih"."nombre" + $n, 0)',
                  ),
                ),
                target: [_bd.journalTasbih.date, _bd.journalTasbih.phraseId],
              ),
            );
        if (phrase == _phraseId) {
          _totalEnBase += n;
          if (jour == aujourdhui) _aujourdhuiEnBase += n;
        }
      }
      for (final (cle, valeur) in [
        ('tasbih_compteur', '$_compteur'),
        ('tasbih_objectif', _objectif?.toString() ?? 'libre'),
        ('tasbih_phrase', _phraseId),
        ('tasbih_vibration', '$_vibration'),
        ('tasbih_ecran_allume', '$_ecranAllume'),
      ]) {
        await _bd
            .into(_bd.reglages)
            .insertOnConflictUpdate(
              ReglagesCompanion.insert(cle: cle, valeur: valeur),
            );
      }
    });
    // Les nombres en base ne descendent jamais sous zéro.
    if (_totalEnBase < 0) _totalEnBase = 0;
    if (_aujourdhuiEnBase < 0) _aujourdhuiEnBase = 0;
  }

  Future<void> _relireNombres() async {
    final t = _bd.journalTasbih;
    final somme = t.nombre.sum();
    final total =
        await (_bd.selectOnly(t)
              ..addColumns([somme])
              ..where(t.phraseId.equals(_phraseId)))
            .map((r) => r.read(somme) ?? 0)
            .getSingle();
    final jour =
        await (_bd.select(t)..where(
              (l) =>
                  l.phraseId.equals(_phraseId) &
                  l.date.equals(_jour(_horloge())),
            ))
            .getSingleOrNull();
    _totalEnBase = total;
    _aujourdhuiEnBase = jour?.nombre ?? 0;
  }

  /// Total par jour, toutes phrases confondues, sur [debut, fin).
  Future<Map<DateTime, int>> totauxParJour(DateTime debut, DateTime fin) async {
    await enregistrer();
    final lignes =
        await (_bd.select(_bd.journalTasbih)..where(
              (l) =>
                  l.date.isBiggerOrEqualValue(_jour(debut)) &
                  l.date.isSmallerThanValue(_jour(fin)),
            ))
            .get();
    final r = <DateTime, int>{};
    for (final l in lignes) {
      r[l.date] = (r[l.date] ?? 0) + l.nombre;
    }
    return r;
  }

  DateTime _jour(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  void dispose() {
    _minuterie?.cancel();
    super.dispose();
  }
}
