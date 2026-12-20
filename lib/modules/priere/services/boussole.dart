import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Ramène un angle dans [0, 360).
double normaliserDegres(double degres) => degres % 360;

/// Écart signé pour aller de [depuis] à [vers], dans (-180, 180] ;
/// positif = tourner vers la droite.
double ecartAngulaire(double depuis, double vers) {
  final ecart = (vers - depuis) % 360;
  return ecart > 180 ? ecart - 360 : ecart;
}

/// Moyenne mobile sur le cercle (sinus et cosinus) : pas de saut 359° → 0°.
class LissageCirculaire {
  LissageCirculaire({this.alpha = 0.2});

  final double alpha;
  double? _sinus;
  double? _cosinus;

  double? get valeur {
    final sinus = _sinus;
    final cosinus = _cosinus;
    if (sinus == null || cosinus == null) return null;
    return normaliserDegres(math.atan2(sinus, cosinus) * 180 / math.pi);
  }

  double ajouter(double degres) {
    final radians = degres * math.pi / 180;
    final sinus = math.sin(radians);
    final cosinus = math.cos(radians);
    _sinus = _sinus == null ? sinus : alpha * sinus + (1 - alpha) * _sinus!;
    _cosinus = _cosinus == null ? cosinus : alpha * cosinus + (1 - alpha) * _cosinus!;
    return valeur!;
  }

  void reinitialiser() {
    _sinus = null;
    _cosinus = null;
  }
}

enum FiabiliteBoussole { haute, moyenne, faible, inconnue }

/// [precisionDegres] : erreur annoncée par le capteur (Android : 15, 30 ou 45 ;
/// iOS : valeur mesurée). Null ou négatif : inconnue ou non fiable.
FiabiliteBoussole fiabiliteBoussole(double? precisionDegres) {
  if (precisionDegres == null || precisionDegres < 0) {
    return FiabiliteBoussole.inconnue;
  }
  if (precisionDegres <= 15) return FiabiliteBoussole.haute;
  if (precisionDegres <= 30) return FiabiliteBoussole.moyenne;
  return FiabiliteBoussole.faible;
}

/// Seuils d'alignement avec hystérésis, pour ne pas vibrer en boucle.
const seuilAlignementDegres = 3.0;
const seuilDesalignementDegres = 5.0;

class DetecteurAlignement {
  bool _aligne = false;

  bool get aligne => _aligne;

  /// Vrai seulement au moment où l'alignement commence (vibration).
  bool mettreAJour({required double cap, required double direction}) {
    final ecart = ecartAngulaire(cap, direction).abs();
    final avant = _aligne;
    _aligne = avant
        ? ecart <= seuilDesalignementDegres
        : ecart <= seuilAlignementDegres;
    return _aligne && !avant;
  }

  void reinitialiser() => _aligne = false;
}

/// Déclinaison magnétique (est positive). Android renvoie un cap magnétique :
/// on la calcule avec le modèle magnétique mondial embarqué dans le système.
/// iOS fournit déjà un cap vrai : 0.
Future<double> declinaisonMagnetique(double latitude, double longitude) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return 0;
  try {
    final declinaison = await const MethodChannel('manarat/boussole')
        .invokeMethod<double>('declinaison', {
      'latitude': latitude,
      'longitude': longitude,
    });
    return declinaison ?? 0;
  } catch (e) {
    debugPrint('Déclinaison magnétique indisponible : $e');
    return 0;
  }
}
