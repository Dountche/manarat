import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:manarat/modules/priere/services/boussole.dart';

/// Cap vrai du téléphone, lissé, partagé par l'écran Qibla et la carte de
/// l'onglet Prière. Ne lit le capteur qu'entre [demarrer] et [arreter].
class SuiviBoussole extends ChangeNotifier with WidgetsBindingObserver {
  SuiviBoussole({Stream<CompassEvent>? Function()? flux})
      : _flux = flux ?? (() => FlutterCompass.events);

  final Stream<CompassEvent>? Function() _flux;
  final _lissage = LissageCirculaire();
  StreamSubscription<CompassEvent>? _abonnement;
  Timer? _surveillance;

  bool _actif = false;
  double? _cap;
  double? _precision;
  bool _indisponible = false;
  double _declinaison = 0;
  (double, double)? _positionDeclinaison;
  int _secondesSansEvenement = 0;
  bool _aRecuDesDonnees = false;
  int _relancesSansDonnees = 0;

  double? get cap => _cap;
  double? get precision => _precision;
  bool get indisponible => _indisponible;
  bool get enDirect => !_indisponible && _cap != null;
  FiabiliteBoussole get fiabilite => fiabiliteBoussole(_precision);

  /// Android donne un cap magnétique : la déclinaison du lieu est ajoutée.
  void definirPosition(double latitude, double longitude) {
    final cle = (latitude, longitude);
    if (_positionDeclinaison == cle) return;
    _positionDeclinaison = cle;
    declinaisonMagnetique(latitude, longitude).then((declinaison) {
      _declinaison = declinaison;
    });
  }

  void demarrer() {
    if (_actif) return;
    _actif = true;
    _lissage.reinitialiser();
    _relancesSansDonnees = 0;
    WidgetsBinding.instance.addObserver(this);
    _ecouter();
    _surveillance =
        Timer.periodic(const Duration(seconds: 1), (_) => _surveillerFlux());
  }

  void arreter() {
    if (!_actif) return;
    _actif = false;
    WidgetsBinding.instance.removeObserver(this);
    _surveillance?.cancel();
    _surveillance = null;
    _abonnement?.cancel();
    _abonnement = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_actif) return;
    if (state == AppLifecycleState.resumed) {
      _lissage.reinitialiser();
      _relancer();
    } else if (state == AppLifecycleState.paused) {
      _abonnement?.cancel();
      _abonnement = null;
    }
  }

  void _ecouter() {
    _secondesSansEvenement = 0;
    final flux = _flux();
    if (flux == null) {
      _indisponible = true;
      notifyListeners();
      return;
    }
    _abonnement = flux.listen(
      _surEvenement,
      onError: (Object erreur) {
        debugPrint('Boussole : $erreur');
        _indisponible = true;
        notifyListeners();
      },
    );
  }

  void _relancer() {
    _abonnement?.cancel();
    _abonnement = null;
    _ecouter();
  }

  /// Chaque seconde. La flèche ne doit jamais se figer : flux muet, on se
  /// réabonne ; aucun cap reçu malgré une relance, direction statique.
  void _surveillerFlux() {
    _secondesSansEvenement++;
    if (!_aRecuDesDonnees) {
      if (_secondesSansEvenement < 4) return;
      if (_relancesSansDonnees < 1) {
        _relancesSansDonnees++;
        _relancer();
      } else if (!_indisponible) {
        _indisponible = true;
        notifyListeners();
      }
    } else if (_secondesSansEvenement >= 6) {
      _relancer();
    }
  }

  void _surEvenement(CompassEvent evenement) {
    final brut = evenement.heading;
    if (brut == null || brut.isNaN) return;
    // iOS envoie un cap vrai, négatif quand il est invalide.
    if (defaultTargetPlatform == TargetPlatform.iOS && brut < 0) return;

    _cap = _lissage.ajouter(normaliserDegres(brut + _declinaison));
    _precision = evenement.accuracy;
    _secondesSansEvenement = 0;
    _aRecuDesDonnees = true;
    _relancesSansDonnees = 0;
    _indisponible = false;
    notifyListeners();
  }

  @override
  void dispose() {
    arreter();
    super.dispose();
  }
}
