import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';

enum ModeLocalisation { auto, manuel }

enum EtatLocalisation {
  jamaisDemandee,
  recherche,
  disponible,
  refusee,
  refuseeDefinitivement,
  gpsCoup,
  echec,
}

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
  EtatLocalisation _etat = EtatLocalisation.jamaisDemandee;
  String? _erreur;

  DonneesPosition? get position => _position;
  EtatLocalisation get etat => _etat;
  String? get erreur => _erreur;
  bool get disponible => _position != null;
  bool get chargement => _etat == EtatLocalisation.recherche;

  Future<void> restaurerPosition(DepotReglages reglages) async {
    final lat = double.tryParse(await reglages.lireValeur('position_lat') ?? '');
    final lon = double.tryParse(await reglages.lireValeur('position_lon') ?? '');
    final nom = await reglages.lireValeur('position_nom');
    if (lat != null && lon != null) {
      _position = DonneesPosition(
        latitude: lat,
        longitude: lon,
        nomAffiche: nom ?? '${lat.toStringAsFixed(2)}, ${lon.toStringAsFixed(2)}',
        mode: ModeLocalisation.auto,
        dateFix: DateTime.now(),
      );
      _etat = EtatLocalisation.disponible;
      notifyListeners();
    }
  }

  Future<void> _persisterPosition(DepotReglages reglages) async {
    if (_position == null) return;
    await reglages.ecrireValeur('position_lat', _position!.latitude.toString());
    await reglages.ecrireValeur('position_lon', _position!.longitude.toString());
    await reglages.ecrireValeur('position_nom', _position!.nomAffiche);
  }

  void definirManuellement({
    required double latitude,
    required double longitude,
    String? nom,
    DepotReglages? reglages,
  }) {
    _position = DonneesPosition(
      latitude: latitude,
      longitude: longitude,
      nomAffiche: nom ?? '${latitude.toStringAsFixed(2)}, ${longitude.toStringAsFixed(2)}',
      mode: ModeLocalisation.manuel,
      dateFix: DateTime.now(),
    );
    _etat = EtatLocalisation.disponible;
    _erreur = null;
    if (reglages != null) _persisterPosition(reglages);
    notifyListeners();
  }

  Future<void> localiserAuto({DepotReglages? reglages}) async {
    if (_etat == EtatLocalisation.recherche) return;

    _etat = EtatLocalisation.recherche;
    _erreur = null;
    notifyListeners();

    try {
      final serviceActif = await GeolocatorPlatform.instance.isLocationServiceEnabled();
      if (!serviceActif) {
        _etat = EtatLocalisation.gpsCoup;
        _erreur = 'GPS désactivé';
        notifyListeners();
        return;
      }

      var permission = await GeolocatorPlatform.instance.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await GeolocatorPlatform.instance.requestPermission();
        if (permission == LocationPermission.denied) {
          _etat = EtatLocalisation.refusee;
          _erreur = 'Permission refusée';
          notifyListeners();
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        _etat = EtatLocalisation.refuseeDefinitivement;
        _erreur = 'Permission bloquée définitivement';
        notifyListeners();
        return;
      }

      // Dernière position connue (instantané, peut être null au tout premier lancement)
      final derniere = await GeolocatorPlatform.instance.getLastKnownPosition();
      if (derniere != null && _position == null) {
        _position = DonneesPosition(
          latitude: derniere.latitude,
          longitude: derniere.longitude,
          nomAffiche: '${derniere.latitude.toStringAsFixed(2)}, ${derniere.longitude.toStringAsFixed(2)}',
          mode: ModeLocalisation.auto,
          dateFix: DateTime.now(),
        );
        _etat = EtatLocalisation.disponible;
        notifyListeners();
      }

      // Position fraîche (GPS)
      final pos = await GeolocatorPlatform.instance.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 30),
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
      _etat = EtatLocalisation.disponible;
      _erreur = null;
      if (reglages != null) await _persisterPosition(reglages);
    } catch (e) {
      if (_position != null) {
        _etat = EtatLocalisation.disponible;
        _erreur = null;
      } else {
        _etat = EtatLocalisation.echec;
        _erreur = e.toString();
      }
    }
    notifyListeners();
  }
}
