import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/priere/services/planning_notifications.dart';
import 'package:manarat/modules/priere/services/sons_adhan.dart';

/// Source de vérité unique des horaires : l'Accueil et l'onglet Prière lisent
/// ce service, aucun écran ne recalcule de son côté.
class ServiceHoraires extends ChangeNotifier with WidgetsBindingObserver {
  ServiceHoraires({DateTime Function()? horloge})
      : horloge = horloge ?? DateTime.now;

  final DateTime Function() horloge;

  ResultatHoraires? _horaires;
  HorairePriere? _prochaine;
  HorairePriere? _precedente;
  Duration? _compteARebours;
  DateTime? _jourCalcule;
  Timer? _minuterieSeconde;

  String? _signatureNotifications;
  Timer? _minuterieNotifications;
  Future<void> _fileNotifications = Future.value();

  ResultatHoraires? get horaires => _horaires;
  HorairePriere? get prochaine => _prochaine;
  HorairePriere? get precedente => _precedente;
  Duration? get compteARebours => _compteARebours;

  void demarrer() {
    localisation.addListener(_recalculer);
    reglages.addListener(_recalculer);
    WidgetsBinding.instance.addObserver(this);
    _recalculer();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _recalculer();
    // Permission ou « Alarmes et rappels » ont pu changer dans les réglages.
    unawaited(serviceNotifications.rafraichirEtat().then((_) => _demanderReprogrammation()));
  }

  /// Après une demande de permission de notification.
  void forcerReprogrammation() {
    _signatureNotifications = null;
    _demanderReprogrammation();
  }

  void _recalculer() {
    final position = localisation.position;
    if (position == null) {
      _horaires = null;
      _prochaine = null;
      _precedente = null;
      _compteARebours = null;
      _jourCalcule = null;
      _arreterMinuterie();
      notifyListeners();
      _demanderReprogrammation();
      return;
    }

    final maintenant = horloge();
    _horaires = calculPriere.calculer(
      latitude: position.latitude,
      longitude: position.longitude,
      date: maintenant,
      methode: reglages.methodeCalcul,
      ecoleAsr: reglages.ecoleAsr,
      ajustements: reglages.ajustements,
    );
    _jourCalcule = _jour(maintenant);
    _prochaine = _horaires!.prochainePriere(maintenant);
    _precedente = _horaires!.precedentePriere(maintenant);
    _majCompteARebours(maintenant);
    _demarrerMinuterie();
    notifyListeners();
    _demanderReprogrammation();
  }

  void _majCompteARebours(DateTime maintenant) {
    final prochaine = _prochaine;
    if (prochaine == null) {
      _compteARebours = null;
      return;
    }
    final reste = prochaine.heure.difference(maintenant);
    _compteARebours = reste.isNegative ? Duration.zero : reste;
  }

  void _demarrerMinuterie() {
    if (_minuterieSeconde != null) return;
    _minuterieSeconde = Timer.periodic(const Duration(seconds: 1), (_) {
      final maintenant = horloge();
      final prochaine = _prochaine;
      if ((prochaine != null && !maintenant.isBefore(prochaine.heure)) ||
          _jour(maintenant) != _jourCalcule) {
        _recalculer();
        return;
      }
      _majCompteARebours(maintenant);
      notifyListeners();
    });
  }

  void _arreterMinuterie() {
    _minuterieSeconde?.cancel();
    _minuterieSeconde = null;
  }

  void _demanderReprogrammation() {
    _minuterieNotifications?.cancel();
    _minuterieNotifications = Timer(const Duration(milliseconds: 400), () {
      _fileNotifications = _fileNotifications
          .then((_) => _reprogrammerSiNecessaire())
          .catchError((Object e) => debugPrint('Notifications : $e'));
    });
  }

  /// Reprogramme la fenêtre glissante seulement si une donnée d'entrée a
  /// changé (position, calcul, réglages, autorisations, jour).
  Future<void> _reprogrammerSiNecessaire() async {
    final position = localisation.position;
    if (position == null) {
      if (_signatureNotifications != null) {
        _signatureNotifications = null;
        await serviceNotifications.annulerToutes();
      }
      return;
    }
    final maintenant = horloge();
    final signature = [
      position.latitude.toStringAsFixed(3),
      position.longitude.toStringAsFixed(3),
      reglages.methodeCalcul.name,
      reglages.ecoleAsr.name,
      for (final cle in clesPrieres)
        '$cle:${reglages.ajustement(cle)}:${reglages.notifPriere(cle)}',
      reglages.rappelAvantMinutes,
      reglages.sonAdhan,
      reglages.langue,
      serviceNotifications.autorisees,
      serviceNotifications.alarmesExactes,
      _jour(maintenant).toIso8601String(),
    ].join('|');
    if (signature == _signatureNotifications) return;
    _signatureNotifications = signature;

    final planning = genererPlanning(
      maintenant: maintenant,
      horairesDuJour: (jour) => calculPriere.calculer(
        latitude: position.latitude,
        longitude: position.longitude,
        date: jour,
        methode: reglages.methodeCalcul,
        ecoleAsr: reglages.ecoleAsr,
        ajustements: reglages.ajustements,
      ),
      notificationActive: reglages.notifPriere,
      rappelAvantMinutes: reglages.rappelAvantMinutes,
    );
    await serviceNotifications.programmer(
      planning: planning,
      langue: reglages.langue,
      son: sonAdhanParId(reglages.sonAdhan),
    );
  }

  DateTime _jour(DateTime instant) =>
      DateTime(instant.year, instant.month, instant.day);

  @override
  void dispose() {
    _arreterMinuterie();
    _minuterieNotifications?.cancel();
    localisation.removeListener(_recalculer);
    reglages.removeListener(_recalculer);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
