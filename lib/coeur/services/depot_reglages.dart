import 'package:flutter/foundation.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/theme/theme.dart';

class DepotReglages extends ChangeNotifier {
  final BaseDonnees _bd;

  ChoixTheme _theme = ChoixTheme.systeme;
  String _langue = 'fr';
  double _echelleTexte = 1.0;
  bool _contrasteEleve = false;

  ChoixTheme get theme => _theme;
  String get langue => _langue;
  double get echelleTexte => _echelleTexte;
  bool get contrasteEleve => _contrasteEleve;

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

  Future<void> _ecrire(String cle, String valeur) async {
    await _bd.into(_bd.reglages).insertOnConflictUpdate(
          ReglagesCompanion.insert(cle: cle, valeur: valeur),
        );
  }
}
