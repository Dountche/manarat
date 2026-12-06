import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:geolocator/geolocator.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/modules/accueil/services/villes.dart';

enum ModeLocalisation { auto, manuel }

enum EtatLocalisation {
  jamaisDemandee,
  recherche,
  disponible,
  refusee,
  refuseeDefinitivement,
  gpsCoupe,
  echec,
}

enum PermissionPosition { accordee, refusee, refuseeDefinitivement }

class Coordonnees {
  const Coordonnees(this.latitude, this.longitude);

  final double latitude;
  final double longitude;
}

class DonneesPosition {
  const DonneesPosition({
    required this.latitude,
    required this.longitude,
    required this.mode,
    required this.dateFix,
  });

  final double latitude;
  final double longitude;
  final ModeLocalisation mode;
  final DateTime dateFix;
}

/// Accès à la position de l'appareil, injectable pour les tests.
abstract class SourcePosition {
  Future<bool> serviceActif();
  Future<PermissionPosition> verifierPermission();
  Future<PermissionPosition> demanderPermission();

  /// Vrai si l'utilisateur n'a accordé que la position approximative
  /// (Android 12+, iOS 14+) : la commune peut alors être inexacte.
  Future<bool> precisionReduite();
  Future<Coordonnees?> positionActuelle(Duration delai);
  Future<Coordonnees?> dernierePositionConnue();
  Future<void> ouvrirReglagesAppli();
  Future<void> ouvrirReglagesLocalisation();
}

class SourcePositionGeolocator implements SourcePosition {
  GeolocatorPlatform get _geo => GeolocatorPlatform.instance;

  @override
  Future<bool> serviceActif() => _geo.isLocationServiceEnabled();

  @override
  Future<PermissionPosition> verifierPermission() async =>
      _convertir(await _geo.checkPermission());

  @override
  Future<PermissionPosition> demanderPermission() async =>
      _convertir(await _geo.requestPermission());

  @override
  Future<bool> precisionReduite() async =>
      await _geo.getLocationAccuracy() == LocationAccuracyStatus.reduced;

  @override
  Future<Coordonnees?> positionActuelle(Duration delai) async {
    try {
      final p = await _geo.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: delai,
        ),
      );
      return Coordonnees(p.latitude, p.longitude);
    } on TimeoutException {
      return null;
    }
  }

  @override
  Future<Coordonnees?> dernierePositionConnue() async {
    final p = await _geo.getLastKnownPosition();
    return p == null ? null : Coordonnees(p.latitude, p.longitude);
  }

  @override
  Future<void> ouvrirReglagesAppli() => _geo.openAppSettings();

  @override
  Future<void> ouvrirReglagesLocalisation() => _geo.openLocationSettings();

  PermissionPosition _convertir(LocationPermission permission) {
    return switch (permission) {
      LocationPermission.always ||
      LocationPermission.whileInUse =>
        PermissionPosition.accordee,
      LocationPermission.deniedForever =>
        PermissionPosition.refuseeDefinitivement,
      LocationPermission.denied ||
      LocationPermission.unableToDetermine =>
        PermissionPosition.refusee,
    };
  }
}

/// Source de vérité de la position : automatique (GPS, au premier plan
/// uniquement) ou ville choisie à la main. Persistée dans `reglages`.
class Localisation extends ChangeNotifier with WidgetsBindingObserver {
  Localisation({
    required this._source,
    required this._reglages,
    DateTime Function()? horloge,
  }) : _horloge = horloge ?? DateTime.now;

  static const delaiRecherche = Duration(seconds: 15);
  static const agePositionAActualiser = Duration(minutes: 30);

  static const _cleLatitude = 'position_lat';
  static const _cleLongitude = 'position_lon';
  static const _cleMode = 'position_mode';
  static const _cleDate = 'position_date';
  static const _cleLieuChoisi = 'position_lieu';
  static const _cleDejaDemandee = 'localisation_demandee';

  final SourcePosition _source;
  final DepotReglages _reglages;
  final DateTime Function() _horloge;

  DonneesPosition? _position;
  LieuProche? _lieu;
  EtatLocalisation _etat = EtatLocalisation.jamaisDemandee;
  ModeLocalisation _mode = ModeLocalisation.auto;
  bool _dejaDemandee = false;
  bool _precisionReduite = false;
  Future<void>? _operation;
  bool _observe = false;

  DonneesPosition? get position => _position;
  LieuProche? get lieu => _lieu;
  EtatLocalisation get etat => _etat;
  ModeLocalisation get mode => _mode;
  bool get precisionReduite => _precisionReduite;
  bool get chargement => _etat == EtatLocalisation.recherche;
  bool get disponible => _position != null;

  Future<void> restaurer() async {
    final lat = double.tryParse(await _reglages.lireValeur(_cleLatitude) ?? '');
    final lon = double.tryParse(await _reglages.lireValeur(_cleLongitude) ?? '');
    final date = DateTime.tryParse(await _reglages.lireValeur(_cleDate) ?? '');
    _mode = await _reglages.lireValeur(_cleMode) == ModeLocalisation.manuel.name
        ? ModeLocalisation.manuel
        : ModeLocalisation.auto;
    _dejaDemandee = await _reglages.lireValeur(_cleDejaDemandee) == 'true';

    if (lat != null && lon != null) {
      _position = DonneesPosition(
        latitude: lat,
        longitude: lon,
        mode: _mode,
        dateFix: date ?? DateTime.fromMillisecondsSinceEpoch(0),
      );
      final choisi = _mode == ModeLocalisation.manuel
          ? _lieuParCle(await _reglages.lireValeur(_cleLieuChoisi))
          : null;
      _lieu = choisi != null ? LieuProche(choisi, 0) : lieuLePlusProche(lat, lon);
      _etat = EtatLocalisation.disponible;
    }
    notifyListeners();
  }

  void observerCycleDeVie() {
    if (_observe) return;
    WidgetsBinding.instance.addObserver(this);
    _observe = true;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(verifierAuRetour());
  }

  /// Au démarrage : jamais de boîte de dialogue, seulement si l'autorisation
  /// existe déjà.
  Future<void> verifierSansDemander() => _executer(_verifierSansDemander);

  /// Après un passage par les réglages du téléphone, ou si la position date.
  Future<void> verifierAuRetour() async {
    if (_operation != null || _mode == ModeLocalisation.manuel) return;
    final enErreur = switch (_etat) {
      EtatLocalisation.refusee ||
      EtatLocalisation.refuseeDefinitivement ||
      EtatLocalisation.gpsCoupe ||
      EtatLocalisation.echec =>
        true,
      _ => false,
    };
    final perimee = _position != null &&
        _horloge().difference(_position!.dateFix) > agePositionAActualiser;
    if (enErreur || perimee) await verifierSansDemander();
  }

  /// Action de l'utilisateur (« Autoriser », « Réessayer », « Utiliser ma
  /// position ») : affiche la demande du système si nécessaire, y compris
  /// pour passer d'une position approximative à une position précise.
  Future<void> demanderEtLocaliser() => _executer(() async {
        await _changerMode(ModeLocalisation.auto);
        var permission = await _source.verifierPermission();
        final aPreciser = permission == PermissionPosition.accordee &&
            (await _sansErreur(_source.precisionReduite) ?? false);
        if (permission != PermissionPosition.accordee || aPreciser) {
          permission = await _source.demanderPermission();
          _dejaDemandee = true;
          await _reglages.ecrireValeur(_cleDejaDemandee, 'true');
        }
        if (_appliquerRefus(permission)) return;
        await _localiser();
      });

  /// Le lieu choisi est affiché tel quel (« Abidjan » reste « Abidjan »).
  Future<void> choisirVille(Ville ville) async {
    await _changerMode(ModeLocalisation.manuel);
    await _definirPosition(Coordonnees(ville.latitude, ville.longitude), choisi: ville);
  }

  Future<void> ouvrirReglagesAppli() => _source.ouvrirReglagesAppli();

  Future<void> ouvrirReglagesLocalisation() =>
      _source.ouvrirReglagesLocalisation();

  /// Après « Effacer mes données locales ».
  void reinitialiser() {
    _position = null;
    _lieu = null;
    _mode = ModeLocalisation.auto;
    _dejaDemandee = false;
    _precisionReduite = false;
    _etat = EtatLocalisation.jamaisDemandee;
    notifyListeners();
  }

  Future<void> _verifierSansDemander() async {
    if (_mode == ModeLocalisation.manuel) {
      if (_position != null) _etat = EtatLocalisation.disponible;
      notifyListeners();
      return;
    }
    final permission = await _source.verifierPermission();
    if (permission == PermissionPosition.accordee) {
      await _localiser();
      return;
    }
    _etat = switch (permission) {
      PermissionPosition.refuseeDefinitivement =>
        EtatLocalisation.refuseeDefinitivement,
      _ => _dejaDemandee
          ? EtatLocalisation.refusee
          : EtatLocalisation.jamaisDemandee,
    };
    notifyListeners();
  }

  /// Vrai si la permission n'est pas accordée (l'état est alors mis à jour).
  bool _appliquerRefus(PermissionPosition permission) {
    switch (permission) {
      case PermissionPosition.accordee:
        return false;
      case PermissionPosition.refusee:
        _etat = EtatLocalisation.refusee;
      case PermissionPosition.refuseeDefinitivement:
        _etat = EtatLocalisation.refuseeDefinitivement;
    }
    notifyListeners();
    return true;
  }

  Future<void> _localiser() async {
    if (!await _source.serviceActif()) {
      _etat = EtatLocalisation.gpsCoupe;
      notifyListeners();
      return;
    }
    _etat = EtatLocalisation.recherche;
    _precisionReduite = await _sansErreur(_source.precisionReduite) ?? false;
    notifyListeners();

    final coordonnees = await _sansErreur(() => _source.positionActuelle(delaiRecherche)) ??
        await _sansErreur(_source.dernierePositionConnue);

    // L'utilisateur a choisi une ville pendant la recherche : son choix prime.
    if (_mode == ModeLocalisation.manuel) return;

    if (coordonnees == null) {
      _etat = EtatLocalisation.echec;
      notifyListeners();
      return;
    }
    await _definirPosition(coordonnees);
  }

  Future<void> _definirPosition(Coordonnees c, {Ville? choisi}) async {
    final maintenant = _horloge();
    _position = DonneesPosition(
      latitude: c.latitude,
      longitude: c.longitude,
      mode: _mode,
      dateFix: maintenant,
    );
    _lieu = choisi != null
        ? LieuProche(choisi, 0)
        : lieuLePlusProche(c.latitude, c.longitude);
    _etat = EtatLocalisation.disponible;
    notifyListeners();
    await _reglages.ecrireValeur(_cleLatitude, c.latitude.toString());
    await _reglages.ecrireValeur(_cleLongitude, c.longitude.toString());
    await _reglages.ecrireValeur(_cleDate, maintenant.toIso8601String());
    await _reglages.ecrireValeur(_cleLieuChoisi, choisi == null ? '' : _cle(choisi));
  }

  static String _cle(Ville lieu) =>
      '${lieu.nom}|${lieu.agglomeration ?? ''}|${lieu.pays}';

  static Ville? _lieuParCle(String? cle) {
    if (cle == null || cle.isEmpty) return null;
    for (final lieu in lieuxAuChoix) {
      if (_cle(lieu) == cle) return lieu;
    }
    return null;
  }

  Future<void> _changerMode(ModeLocalisation mode) async {
    if (_mode == mode) return;
    _mode = mode;
    await _reglages.ecrireValeur(_cleMode, mode.name);
  }

  Future<void> _executer(Future<void> Function() action) {
    final enCours = _operation;
    if (enCours != null) return enCours;
    final operation = () async {
      try {
        await action();
      } catch (e) {
        debugPrint('Localisation : $e');
        _etat = EtatLocalisation.echec;
        notifyListeners();
      } finally {
        _operation = null;
      }
    }();
    _operation = operation;
    return operation;
  }

  Future<T?> _sansErreur<T>(Future<T?> Function() action) async {
    try {
      return await action();
    } catch (e) {
      debugPrint('Localisation : $e');
      return null;
    }
  }

  @override
  void dispose() {
    if (_observe) WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
