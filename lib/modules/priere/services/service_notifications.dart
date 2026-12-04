import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/priere/services/planning_notifications.dart';
import 'package:manarat/modules/priere/services/sons_adhan.dart';
import 'package:timezone/timezone.dart' as tz;

class ServiceNotifications extends ChangeNotifier {
  static const _idCanalRappel = 'rappel_priere_v1';
  static const _idNotificationTest = 9999;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _disponible = false;
  bool _autorisees = false;
  bool _alarmesExactes = false;
  List<NotificationPlanifiee> _planning = const [];
  DateTime? _dateProgrammation;

  /// Faux sur le web, le bureau et dans les tests.
  bool get disponible => _disponible;
  bool get autorisees => _autorisees;

  /// Toujours vrai sur iOS ; sur Android, « Alarmes et rappels » accordé.
  bool get alarmesExactes => _alarmesExactes;
  List<NotificationPlanifiee> get planning => _planning;
  DateTime? get dateProgrammation => _dateProgrammation;

  bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  AndroidFlutterLocalNotificationsPlugin? get _pluginAndroid =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  IOSFlutterLocalNotificationsPlugin? get _pluginIos =>
      _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();

  Future<void> initialiser() async {
    if (_disponible || kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }
    const parametres = InitializationSettings(
      android: AndroidInitializationSettings('ic_stat_manara'),
      // La permission iOS est demandée en contexte, jamais au lancement.
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    try {
      await _plugin.initialize(parametres);
      _disponible = true;
      await rafraichirEtat();
    } catch (e) {
      debugPrint('Notifications non disponibles sur cette plateforme : $e');
    }
  }

  Future<void> rafraichirEtat() async {
    if (!_disponible) return;
    try {
      if (_android) {
        _autorisees = await _pluginAndroid?.areNotificationsEnabled() ?? false;
        _alarmesExactes =
            await _pluginAndroid?.canScheduleExactNotifications() ?? false;
      } else {
        final options = await _pluginIos?.checkPermissions();
        _autorisees = options?.isEnabled ?? false;
        _alarmesExactes = true;
      }
    } catch (e) {
      debugPrint('État des notifications illisible : $e');
    }
    notifyListeners();
  }

  Future<bool> demanderAutorisation() async {
    if (!_disponible) return false;
    try {
      if (_android) {
        await _pluginAndroid?.requestNotificationsPermission();
      } else {
        await _pluginIos?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
      }
    } catch (e) {
      debugPrint('Demande de permission de notification impossible : $e');
    }
    await rafraichirEtat();
    return _autorisees;
  }

  /// Ouvre l'écran système « Alarmes et rappels » (Android 12+).
  Future<void> demanderAlarmesExactes() async {
    if (!_disponible || !_android) return;
    try {
      await _pluginAndroid?.requestExactAlarmsPermission();
    } catch (e) {
      debugPrint('Demande d\'alarmes exactes impossible : $e');
    }
    await rafraichirEtat();
  }

  Future<void> programmer({
    required List<NotificationPlanifiee> planning,
    required String langue,
    required SonAdhan son,
  }) async {
    _planning = planning;
    if (!_disponible) {
      notifyListeners();
      return;
    }
    final s = lookupS(Locale(langue));
    final mode = _alarmesExactes
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    try {
      await _plugin.cancelAll();
      await _creerCanaux(s, son);
      for (final notification in planning) {
        final nom = nomPriere(s, notification.clePriere);
        final heure = formaterHeure(notification.heurePriere);
        final estRappel = notification.type == TypeNotification.rappel;
        final minutes =
            notification.heurePriere.difference(notification.instant).inMinutes;
        await _plugin.zonedSchedule(
          notification.id,
          estRappel ? s.notifTitreRappel(nom, minutes) : s.notifTitreAdhan(nom, heure),
          estRappel ? s.notifCorpsRappel(heure) : s.notifCorpsAdhan,
          tz.TZDateTime.from(notification.instant, tz.UTC),
          _details(s, son, notification.type),
          androidScheduleMode: mode,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: notification.instant.toIso8601String(),
        );
      }
      _dateProgrammation = DateTime.now();
    } catch (e) {
      debugPrint('Programmation des notifications impossible : $e');
    }
    notifyListeners();
  }

  Future<void> annulerToutes() async {
    _planning = const [];
    if (_disponible) await _plugin.cancelAll();
    notifyListeners();
  }

  /// Aperçu du son choisi, immédiat.
  Future<void> envoyerTest({required String langue, required SonAdhan son}) async {
    if (!_disponible) return;
    final s = lookupS(Locale(langue));
    try {
      await _creerCanaux(s, son);
      await _plugin.show(
        _idNotificationTest,
        s.notifTestTitre,
        s.notifTestCorps,
        _details(s, son, TypeNotification.adhan),
      );
    } catch (e) {
      debugPrint('Notification de test impossible : $e');
    }
  }

  Future<int> nombreEnAttente() async {
    if (!_disponible) return 0;
    try {
      return (await _plugin.pendingNotificationRequests()).length;
    } catch (e) {
      return 0;
    }
  }

  Future<void> _creerCanaux(S s, SonAdhan son) async {
    final android = _pluginAndroid;
    if (android == null) return;
    await android.createNotificationChannel(AndroidNotificationChannel(
      son.idCanal,
      s.notifCanalAdhan(nomSonAdhan(s, son)),
      description: s.notifCanalAdhanDescription,
      importance: Importance.high,
      playSound: !son.vibrationSeule,
      sound: son.fichier == null
          ? null
          : RawResourceAndroidNotificationSound(son.fichier),
    ));
    await android.createNotificationChannel(AndroidNotificationChannel(
      _idCanalRappel,
      s.notifCanalRappel,
      description: s.notifCanalRappelDescription,
      importance: Importance.high,
    ));
  }

  NotificationDetails _details(S s, SonAdhan son, TypeNotification type) {
    if (type == TypeNotification.rappel) {
      return NotificationDetails(
        android: AndroidNotificationDetails(
          _idCanalRappel,
          s.notifCanalRappel,
          channelDescription: s.notifCanalRappelDescription,
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
        ),
        iOS: const DarwinNotificationDetails(),
      );
    }
    return NotificationDetails(
      android: AndroidNotificationDetails(
        son.idCanal,
        s.notifCanalAdhan(nomSonAdhan(s, son)),
        channelDescription: s.notifCanalAdhanDescription,
        importance: Importance.high,
        priority: Priority.high,
        playSound: !son.vibrationSeule,
        sound: son.fichier == null
            ? null
            : RawResourceAndroidNotificationSound(son.fichier),
        category: AndroidNotificationCategory.reminder,
      ),
      iOS: DarwinNotificationDetails(
        presentSound: !son.vibrationSeule,
        sound: son.fichier == null ? null : '${son.fichier}.caf',
      ),
    );
  }
}
