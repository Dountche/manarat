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

/// Série proposée par défaut : les trois premières phrases, 33 fois chacune.
const serieParDefaut = [
  EtapeTasbih('subhanallah', 33),
  EtapeTasbih('alhamdulillah', 33),
  EtapeTasbih('allahu_akbar', 33),
];

/// Une étape de la série : une phrase et son objectif (null = libre).
@immutable
class EtapeTasbih {
  const EtapeTasbih(this.phraseId, this.objectif);

  final String phraseId;
  final int? objectif;

  EtapeTasbih avecObjectif(int? o) => EtapeTasbih(phraseId, o);

  String encoder() => '$phraseId:${objectif ?? phraseLibre}';

  static EtapeTasbih? decoder(String texte) {
    final i = texte.lastIndexOf(':');
    if (i <= 0) return null;
    final o = texte.substring(i + 1);
    return EtapeTasbih(
      texte.substring(0, i),
      o == phraseLibre ? null : int.tryParse(o),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is EtapeTasbih &&
      other.phraseId == phraseId &&
      other.objectif == objectif;

  @override
  int get hashCode => Object.hash(phraseId, objectif);
}

/// Ce qu'a produit un toucher sur le grand cercle.
enum ToucherTasbih {
  /// Un comptage de plus.
  compte,

  /// Le comptage vient d'atteindre l'objectif de l'étape.
  objectifAtteint,

  /// Le cercle était doré : passage à l'étape suivante, compteur à zéro.
  etapeSuivante,

  /// Fin de la dernière étape : la série recommence au début.
  serieTerminee,
}

/// Compteur de tasbih en série : état en cours mémorisé dans les réglages,
/// nombres du jour dans `journal_tasbih`. Les écritures sont groupées.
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
  List<EtapeTasbih> _serie = serieParDefaut;
  int _etape = 0;
  int _seriesTerminees = 0;
  bool _vibration = true;
  bool _son = true;
  bool _ecranAllume = false;

  /// Nombres déjà en base pour la phrase courante.
  int _aujourdhuiEnBase = 0;
  int _totalEnBase = 0;

  /// Écarts pas encore écrits, par (jour, phrase).
  final Map<(DateTime, String), int> _enAttente = {};

  /// Jour de chaque comptage récent de l'étape, pour annuler au bon jour.
  final List<DateTime> _joursRecents = [];
  Timer? _minuterie;
  Future<void> _file = Future.value();

  int get compteur => _compteur;
  List<EtapeTasbih> get serie => List.unmodifiable(_serie);
  int get etape => _etape;
  EtapeTasbih get etapeCourante => _serie[_etape];
  int? get objectif => etapeCourante.objectif;
  String get phraseId => etapeCourante.phraseId;
  bool get vibration => _vibration;
  bool get son => _son;
  bool get ecranAllume => _ecranAllume;

  /// Nombre de séries menées jusqu'au bout depuis la dernière remise à zéro.
  int get seriesTerminees => _seriesTerminees;

  /// Vrai quand l'étape a atteint son objectif : le cercle est doré et le
  /// prochain toucher passe à l'étape suivante.
  bool get objectifAtteint => objectif != null && _compteur >= objectif!;

  int get aujourdhui =>
      _aujourdhuiEnBase + (_enAttente[(_jour(_horloge()), phraseId)] ?? 0);

  int get total {
    var attente = 0;
    for (final MapEntry(key: (_, phrase), value: n) in _enAttente.entries) {
      if (phrase == phraseId) attente += n;
    }
    return _totalEnBase + attente;
  }

  Future<void> charger() async {
    final lignes = await (_bd.select(
      _bd.reglages,
    )..where((t) => t.cle.like('tasbih_%'))).get();
    final m = {for (final l in lignes) l.cle: l.valeur};
    _compteur = int.tryParse(m['tasbih_compteur'] ?? '') ?? 0;
    final serie = [
      for (final e in (m['tasbih_serie'] ?? '').split(','))
        ?EtapeTasbih.decoder(e),
    ];
    if (serie.isNotEmpty) {
      _serie = serie;
      _etape = (int.tryParse(m['tasbih_etape'] ?? '') ?? 0).clamp(
        0,
        serie.length - 1,
      );
    } else {
      // Ancien format (une phrase, un objectif) : on garde phrase, objectif
      // et compteur en les plaçant dans la série par défaut.
      final ancienne = m['tasbih_phrase'];
      final o = m['tasbih_objectif'];
      final objectifAncien = o == null ? 33 : int.tryParse(o);
      _serie = [for (final e in serieParDefaut) e.avecObjectif(objectifAncien)];
      _etape = 0;
      if (ancienne != null) {
        final i = _serie.indexWhere((e) => e.phraseId == ancienne);
        if (i >= 0) {
          _etape = i;
        } else {
          _serie = [EtapeTasbih(ancienne, objectifAncien)];
        }
      }
    }
    _seriesTerminees = int.tryParse(m['tasbih_series_terminees'] ?? '') ?? 0;
    _vibration = m['tasbih_vibration'] != 'false';
    _son = m['tasbih_son'] != 'false';
    _ecranAllume = m['tasbih_ecran_allume'] == 'true';
    await _relireNombres();
    notifyListeners();
  }

  /// Un toucher sur le cercle : compte, ou passe à l'étape suivante si
  /// l'objectif de l'étape est déjà atteint.
  ToucherTasbih toucher() {
    if (objectifAtteint) {
      final derniere = _etape == _serie.length - 1;
      if (derniere) _seriesTerminees++;
      unawaited(_allerA(derniere ? 0 : _etape + 1));
      return derniere
          ? ToucherTasbih.serieTerminee
          : ToucherTasbih.etapeSuivante;
    }
    _compteur++;
    final jour = _jour(_horloge());
    _ajouter(jour, phraseId, 1);
    _joursRecents.add(jour);
    if (_joursRecents.length > 200) _joursRecents.removeAt(0);
    _planifier();
    notifyListeners();
    return objectifAtteint
        ? ToucherTasbih.objectifAtteint
        : ToucherTasbih.compte;
  }

  /// Annule le dernier comptage (compteur et journal du jour concerné).
  void annuler() {
    if (_compteur == 0) return;
    _compteur--;
    final jour = _joursRecents.isNotEmpty
        ? _joursRecents.removeLast()
        : _jour(_horloge());
    final dejaCompte = _aujourdhuiEnBase + (_enAttente[(jour, phraseId)] ?? 0);
    if (jour != _jour(_horloge()) || dejaCompte > 0) {
      _ajouter(jour, phraseId, -1);
    }
    _planifier();
    notifyListeners();
  }

  /// Revient au début de la série, compteur à zéro ; le journal est gardé.
  void remettreAZero() {
    _compteur = 0;
    _seriesTerminees = 0;
    _joursRecents.clear();
    if (_etape != 0) {
      unawaited(_allerA(0));
      return;
    }
    _planifier();
    notifyListeners();
  }

  /// Saut manuel vers une étape (défilement des phrases) : compteur à zéro.
  Future<void> allerA(int index) async {
    if (index == _etape || index < 0 || index >= _serie.length) return;
    await _allerA(index);
  }

  Future<void> _allerA(int index) async {
    await enregistrer();
    _etape = index;
    _compteur = 0;
    _joursRecents.clear();
    await _relireNombres();
    _planifier();
    notifyListeners();
  }

  /// Nouvelle série (phrases dans l'ordre donné) ; chaque étape reprend
  /// l'objectif de l'étape en cours.
  Future<void> definirSerie(List<String> phrases) async {
    if (phrases.isEmpty) return;
    final nouvelle = [for (final p in phrases) EtapeTasbih(p, objectif)];
    if (listEquals(nouvelle, _serie)) return;
    await enregistrer();
    _serie = nouvelle;
    _seriesTerminees = 0;
    _etape = 0;
    _compteur = 0;
    _joursRecents.clear();
    await _relireNombres();
    _planifier();
    notifyListeners();
  }

  /// Objectif de l'étape en cours et de toutes les suivantes. Renvoie vrai
  /// si le compteur atteint déjà le nouvel objectif (à signaler comme un
  /// objectif atteint en comptant).
  bool choisirObjectif(int? objectif) {
    final avant = objectifAtteint;
    _serie = [
      for (var i = 0; i < _serie.length; i++)
        i < _etape ? _serie[i] : _serie[i].avecObjectif(objectif),
    ];
    _planifier();
    notifyListeners();
    return !avant && objectifAtteint;
  }

  void changerVibration(bool valeur) {
    _vibration = valeur;
    _planifier();
    notifyListeners();
  }

  void changerSon(bool valeur) {
    _son = valeur;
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
        if (phrase == phraseId) {
          _totalEnBase += n;
          if (jour == aujourdhui) _aujourdhuiEnBase += n;
        }
      }
      for (final (cle, valeur) in [
        ('tasbih_compteur', '$_compteur'),
        ('tasbih_serie', _serie.map((e) => e.encoder()).join(',')),
        ('tasbih_etape', '$_etape'),
        ('tasbih_series_terminees', '$_seriesTerminees'),
        ('tasbih_vibration', '$_vibration'),
        ('tasbih_son', '$_son'),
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
              ..where(t.phraseId.equals(phraseId)))
            .map((r) => r.read(somme) ?? 0)
            .getSingle();
    final jour =
        await (_bd.select(t)..where(
              (l) =>
                  l.phraseId.equals(phraseId) &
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
