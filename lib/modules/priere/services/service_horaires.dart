import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

class ServiceHoraires extends ChangeNotifier with WidgetsBindingObserver {
  ResultatHoraires? _horaires;
  HorairePriere? _prochaine;
  HorairePriere? _precedente;
  Duration? _compteARebours;
  Timer? _timerCompteARebours;
  DateTime Function() horloge;

  ServiceHoraires({DateTime Function()? horloge})
      : horloge = horloge ?? DateTime.now;

  ResultatHoraires? get horaires => _horaires;
  HorairePriere? get prochaine => _prochaine;
  HorairePriere? get precedente => _precedente;
  Duration? get compteARebours => _compteARebours;

  void demarrer() {
    localisation.addListener(_surChangement);
    reglages.addListener(_surChangement);
    WidgetsBinding.instance.addObserver(this);
    _recalculer();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _recalculer();
    }
  }

  void _surChangement() {
    _recalculer();
  }

  void _recalculer() {
    final pos = localisation.position;
    if (pos == null) {
      _horaires = null;
      _prochaine = null;
      _precedente = null;
      _compteARebours = null;
      _arreterTimer();
      notifyListeners();
      return;
    }

    final maintenant = horloge();
    _horaires = calculPriere.calculer(
      latitude: pos.latitude,
      longitude: pos.longitude,
      date: maintenant,
      methode: reglages.methodeCalcul,
      ecoleAsr: reglages.ecoleAsr,
      ajustements: reglages.ajustements,
    );

    _prochaine = _horaires!.prochainePriere(maintenant);
    _precedente = _horaires!.precedentePriere(maintenant);
    _majCompteARebours();
    _demarrerTimer();

    serviceNotifications.planifierPrieres(
      horaires: _horaires!,
      rappelAvantMinutes: reglages.rappelAvantMinutes,
    );

    notifyListeners();
  }

  void _majCompteARebours() {
    if (_prochaine == null) {
      _compteARebours = null;
      return;
    }
    final diff = _prochaine!.heure.difference(horloge());
    _compteARebours = diff.isNegative ? Duration.zero : diff;
  }

  void _demarrerTimer() {
    _arreterTimer();
    _timerCompteARebours = Timer.periodic(const Duration(seconds: 1), (_) {
      final maintenant = horloge();
      if (_prochaine != null && maintenant.isAfter(_prochaine!.heure)) {
        _recalculer();
        return;
      }
      _majCompteARebours();
      notifyListeners();
    });
  }

  void _arreterTimer() {
    _timerCompteARebours?.cancel();
    _timerCompteARebours = null;
  }

  @override
  void dispose() {
    _arreterTimer();
    localisation.removeListener(_surChangement);
    reglages.removeListener(_surChangement);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
