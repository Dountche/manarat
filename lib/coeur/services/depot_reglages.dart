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
  int _decalageRamadan = 0;
  bool _dateChangeMaghrib = false;
  String _prenom = '';
  DateTime _datePremierLancement = DateTime(2000);
  String _sonAdhan = 'systeme';

  String get sonAdhan => _sonAdhan;
  int get decalageRamadan => _decalageRamadan;
  bool get dateChangeMaghrib => _dateChangeMaghrib;

  /// Prénom local, facultatif : reste sur le téléphone, jamais envoyé.
  String get prenom => _prenom;
  DateTime get datePremierLancement => _datePremierLancement;

  final Map<String, int> _ajustements = {
    'fajr': 0,
    'dhuhr': 0,
    'asr': 0,
    'maghrib': 0,
    'isha': 0,
  };

  ChoixTheme get theme => _theme;
  String get langue => _langue;
  double get echelleTexte => _echelleTexte;
  bool get contrasteEleve => _contrasteEleve;

  MethodeCalcul get methodeCalcul => _methodeCalcul;
  EcoleAsr get ecoleAsr => _ecoleAsr;
  int get rappelAvantMinutes => _rappelAvantMinutes;
  bool notifPriere(String cle) => _notifPrieres[cle] ?? true;
  bool get auMoinsUneNotifActive => _notifPrieres.values.any((v) => v);
  Map<String, int> get ajustements => Map.unmodifiable(_ajustements);
  int ajustement(String cle) => _ajustements[cle] ?? 0;

  DepotReglages(this._bd, {String Function()? langueSysteme})
      : _langueSysteme = langueSysteme ?? _langueDuTelephone;

  final String Function() _langueSysteme;

  static const languesPrisesEnCharge = ['fr', 'en', 'ar'];

  /// Taille du texte : trois pas, jamais sous 1,0 (plancher de 12 sp).
  static const echellesTexte = [1.0, 1.15, 1.3];

  static String _langueDuTelephone() =>
      PlatformDispatcher.instance.locale.languageCode;

  /// Ramène une valeur (ancien curseur 0,8–1,4 compris) au pas le plus proche.
  static double echelleProche(double valeur) {
    var meilleure = echellesTexte.first;
    for (final pas in echellesTexte) {
      if ((pas - valeur).abs() < (meilleure - valeur).abs()) meilleure = pas;
    }
    return meilleure;
  }

  Future<void> charger() async {
    final lignes = await _bd.select(_bd.reglages).get();
    final map = {for (final l in lignes) l.cle: l.valeur};

    _theme = ChoixTheme.values.firstWhere(
      (c) => c.name == map['theme'],
      orElse: () => ChoixTheme.systeme,
    );
    final systeme = _langueSysteme();
    _langue = map['langue'] ??
        (languesPrisesEnCharge.contains(systeme) ? systeme : 'fr');
    _echelleTexte =
        echelleProche(double.tryParse(map['echelle_texte'] ?? '') ?? 1.0);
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
      _ajustements[cle] = int.tryParse(map['ajust_$cle'] ?? '') ?? 0;
    }
    _decalageRamadan = int.tryParse(map['decalage_ramadan'] ?? '') ?? 0;
    _dateChangeMaghrib = map['date_change_maghrib'] == 'true';
    _sonAdhan = map['son_adhan'] ?? 'systeme';
    _prenom = map['prenom'] ?? '';

    final dateLancementStr = map['date_premier_lancement'];
    if (dateLancementStr != null) {
      final p = DateTime.tryParse(dateLancementStr);
      _datePremierLancement = p != null
          ? DateTime(p.year, p.month, p.day)
          : DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    } else {
      final n = DateTime.now();
      _datePremierLancement = DateTime(n.year, n.month, n.day);
      await _ecrire('date_premier_lancement', _datePremierLancement.toIso8601String());
    }
  }

  static const longueurMaxPrenom = 40;

  Future<void> changerPrenom(String valeur) async {
    var propre = valeur.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (propre.length > longueurMaxPrenom) propre = propre.substring(0, longueurMaxPrenom);
    _prenom = propre;
    await _ecrire('prenom', propre);
    notifyListeners();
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
    _echelleTexte = echelleProche(valeur);
    await _ecrire('echelle_texte', _echelleTexte.toString());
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

  Future<void> changerDecalageRamadan(int jours) async {
    _decalageRamadan = jours;
    await _ecrire('decalage_ramadan', jours.toString());
    notifyListeners();
  }

  Future<void> changerDateChangeMaghrib(bool valeur) async {
    _dateChangeMaghrib = valeur;
    await _ecrire('date_change_maghrib', valeur.toString());
    notifyListeners();
  }

  Future<void> changerSonAdhan(String id) async {
    _sonAdhan = id;
    await _ecrire('son_adhan', id);
    notifyListeners();
  }

  Future<void> changerAjustement(String cle, int minutes) async {
    _ajustements[cle] = minutes;
    await _ecrire('ajust_$cle', minutes.toString());
    notifyListeners();
  }

  Future<String?> lireValeur(String cle) async {
    final lignes = await (_bd.select(_bd.reglages)
          ..where((r) => r.cle.equals(cle)))
        .get();
    return lignes.isEmpty ? null : lignes.first.valeur;
  }

  Future<void> ecrireValeur(String cle, String valeur) async {
    await _ecrire(cle, valeur);
  }

  Future<void> _ecrire(String cle, String valeur) async {
    await _bd.into(_bd.reglages).insertOnConflictUpdate(
          ReglagesCompanion.insert(cle: cle, valeur: valeur),
        );
  }
}
