import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class ServiceNotifications {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialise = false;

  Future<void> initialiser() async {
    if (_initialise) return;

    tz.initializeTimeZones();

    const initAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: initAndroid,
      iOS: initIOS,
    );

    try {
      await _plugin.initialize(initSettings);
      _initialise = true;
    } catch (e) {
      debugPrint('Notifications non disponibles sur cette plateforme: $e');
    }
  }

  Future<void> planifierPrieres({
    required ResultatHoraires horaires,
    required int rappelAvantMinutes,
  }) async {
    if (!_initialise) return;

    await _plugin.cancelAll();

    final maintenant = DateTime.now();
    final prieres = horaires.obligatoires;

    for (var i = 0; i < prieres.length; i++) {
      final priere = prieres[i];
      if (!reglages.notifPriere(priere.cle)) continue;

      var heure = priere.heure;
      if (rappelAvantMinutes > 0) {
        heure = heure.subtract(Duration(minutes: rappelAvantMinutes));
      }

      if (heure.isBefore(maintenant)) continue;

      await _planifierUne(
        id: i,
        titre: _titrePriere(priere.cle),
        corps: _formaterHeure(priere.heure),
        heure: heure,
      );
    }
  }

  Future<void> _planifierUne({
    required int id,
    required String titre,
    required String corps,
    required DateTime heure,
  }) async {
    final tzHeure = tz.TZDateTime.from(heure, tz.local);

    const detailsAndroid = AndroidNotificationDetails(
      'priere_adhan',
      'Horaires de prière',
      channelDescription: 'Notifications pour les horaires de prière',
      importance: Importance.high,
      priority: Priority.high,
    );

    const details = NotificationDetails(android: detailsAndroid);

    try {
      await _plugin.zonedSchedule(
        id,
        titre,
        corps,
        tzHeure,
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      debugPrint('Erreur planification notification: $e');
    }
  }

  Future<void> annulerToutes() async {
    if (!_initialise) return;
    await _plugin.cancelAll();
  }

  String _titrePriere(String cle) {
    return switch (cle) {
      'fajr' => 'Fajr',
      'dhuhr' => 'Dhuhr',
      'asr' => 'Asr',
      'maghrib' => 'Maghrib',
      'isha' => 'Isha',
      _ => cle,
    };
  }

  String _formaterHeure(DateTime h) {
    return '${h.hour.toString().padLeft(2, '0')}:${h.minute.toString().padLeft(2, '0')}';
  }
}
