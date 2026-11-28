import 'package:flutter/foundation.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

class DepotReglages extends ChangeNotifier {
  final BaseDonnees _bd;

  ChoixTheme _theme = ChoixTheme.systeme;
  String _langue = 'fr';
  double _echelleTexte = 1.0;
  bool _contrasteEleve = false;

  MethodeCalcul _methodeCalcul = MethodeCalcul.ligueIslamiqueMondiale;
  EcoleAsr _ecoleAsr = EcoleAsr.standard;
  int _rappelAvantMinutes = 0;
  final Map<String, bool> _notifPrieres = {
    'fajr': true,
    'dhuhr': true,
    'asr': true,
    'maghrib': true,
    'isha': true,
  };

  ChoixTheme get theme => _theme;
  String get langue => _langue;
  double get echelleTexte => _echelleTexte;
  bool get contrasteEleve => _contrasteEleve;

  MethodeCalcul get methodeCalcul => _methodeCalcul;
  EcoleAsr get ecoleAsr => _ecoleAsr;
  int get rappelAvantMinutes => _rappelAvantMinutes;
  bool notifPriere(String cle) => _notifPrieres[cle] ?? true;

  DepotReglages(this._bd);

  Future<void> charger() async {
    final lignes = await _bd.select(_bd.reglages).get();
    final map = {for (final l in lignes) l.cle: l.valeur};

    _theme = ChoixTheme.values.firstWhere(
      (c) => c.name == map['theme'],
      orElse: () => ChoixTheme.systeme,
    );
    _langue = map['langue'] ?? 'fr';
    _echelleTexte = double.tryParse(map['echelle_texte'] ?? '') ?? 1.0;
    _contrasteEleve = map['contraste_eleve'] == 'true';

    _methodeCalcul = MethodeCalcul.values.firstWhere(
      (m) => m.name == map['methode_calcul'],
      orElse: () => MethodeCalcul.ligueIslamiqueMondiale,
    );
    _ecoleAsr = EcoleAsr.values.firstWhere(
      (e) => e.name == map['ecole_asr'],
      orElse: () => EcoleAsr.standard,
    );
    _rappelAvantMinutes = int.tryParse(map['rappel_avant'] ?? '') ?? 0;
    for (final cle in ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha']) {
      _notifPrieres[cle] = map['notif_$cle'] != 'false';
    }
  }

  Future<void> changerTheme(ChoixTheme valeur) async {
    _theme = valeur;
    await _ecrire('theme', valeur.name);
    notifyListeners();
  }

  Future<void> changerLangue(String code) async {
    _langue = code;
    await _ecrire('langue', code);
    notifyListeners();
  }

  Future<void> changerEchelleTexte(double valeur) async {
    _echelleTexte = valeur;
    await _ecrire('echelle_texte', valeur.toString());
    notifyListeners();
  }

  Future<void> changerContrasteEleve(bool valeur) async {
    _contrasteEleve = valeur;
    await _ecrire('contraste_eleve', valeur.toString());
    notifyListeners();
  }

  Future<void> changerMethodeCalcul(MethodeCalcul valeur) async {
    _methodeCalcul = valeur;
    await _ecrire('methode_calcul', valeur.name);
    notifyListeners();
  }

  Future<void> changerEcoleAsr(EcoleAsr valeur) async {
    _ecoleAsr = valeur;
    await _ecrire('ecole_asr', valeur.name);
    notifyListeners();
  }

  Future<void> changerRappelAvant(int minutes) async {
    _rappelAvantMinutes = minutes;
    await _ecrire('rappel_avant', minutes.toString());
    notifyListeners();
  }

  Future<void> changerNotifPriere(String cle, bool actif) async {
    _notifPrieres[cle] = actif;
    await _ecrire('notif_$cle', actif.toString());
    notifyListeners();
  }

  Future<void> _ecrire(String cle, String valeur) async {
    await _bd.into(_bd.reglages).insertOnConflictUpdate(
          ReglagesCompanion.insert(cle: cle, valeur: valeur),
        );
  }
}
