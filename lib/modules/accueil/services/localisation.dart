import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

enum ModeLocalisation { auto, manuel }

class DonneesPosition {
  final double latitude;
  final double longitude;
  final String nomAffiche;
  final ModeLocalisation mode;
  final DateTime dateFix;

  const DonneesPosition({
    required this.latitude,
    required this.longitude,
    required this.nomAffiche,
    required this.mode,
    required this.dateFix,
  });
}

class Localisation extends ChangeNotifier {
  DonneesPosition? _position;
  bool _chargement = false;
  String? _erreur;

  DonneesPosition? get position => _position;
  bool get chargement => _chargement;
  String? get erreur => _erreur;
  bool get disponible => _position != null;

  /// Définir manuellement une position (fallback ou choix utilisateur).
  void definirManuellement({
    required double latitude,
    required double longitude,
    String? nom,
  }) {
    _position = DonneesPosition(
      latitude: latitude,
      longitude: longitude,
      nomAffiche: nom ?? '${latitude.toStringAsFixed(2)}, ${longitude.toStringAsFixed(2)}',
      mode: ModeLocalisation.manuel,
      dateFix: DateTime.now(),
    );
    _erreur = null;
    notifyListeners();
  }

  /// Demander la position GPS automatique.
  Future<void> localiserAuto() async {
    _chargement = true;
    _erreur = null;
    notifyListeners();

    try {
      final serviceActif = await GeolocatorPlatform.instance.isLocationServiceEnabled();
      if (!serviceActif) {
        throw 'La localisation du téléphone est éteinte : active-la dans les réglages rapides.';
      }

      var permission = await GeolocatorPlatform.instance.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await GeolocatorPlatform.instance.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'La permission de localisation a été refusée. Réessaie ou entre ta ville manuellement.';
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw 'La localisation est bloquée définitivement. Ouvre les réglages de l\'app pour l\'autoriser, ou entre ta ville manuellement.';
      }

      final pos = await GeolocatorPlatform.instance.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 15),
        ),
      );

      String nomAffiche = '${pos.latitude.toStringAsFixed(2)}, ${pos.longitude.toStringAsFixed(2)}';
      try {
        final placemarks = await Geocoding().placemarkFromCoordinates(pos.latitude, pos.longitude);
        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          final parties = <String>[
            if (p.locality != null && p.locality!.isNotEmpty) p.locality!,
            if (p.country != null && p.country!.isNotEmpty) p.country!,
          ];
          if (parties.isNotEmpty) nomAffiche = parties.join(', ');
        }
      } catch (_) {}


      _position = DonneesPosition(
        latitude: pos.latitude,
        longitude: pos.longitude,
        nomAffiche: nomAffiche,
        mode: ModeLocalisation.auto,
        dateFix: DateTime.now(),
      );
      _erreur = null;
    } catch (e) {
      _erreur = e.toString();
    } finally {
      _chargement = false;
      notifyListeners();
    }
  }
}
