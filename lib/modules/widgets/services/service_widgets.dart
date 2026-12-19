import 'dart:async';
import 'dart:convert';

import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';

/// Nombre de jours d'avance transmis aux widgets : ils restent justes une
/// semaine sans que l'appli soit ouverte.
const joursWidgets = 7;

/// Données d'un jour pour les widgets d'écran d'accueil.
class JourWidget {
  const JourWidget({
    required this.date,
    required this.prieresFaites,
    this.horaires,
    this.jeune,
  });

  final DateTime date;
  final ResultatHoraires? horaires;
  final Map<String, bool> prieresFaites;
  final String? jeune;
}

/// Construit le contenu JSON lu par les widgets Android. Tous les textes
/// sont déjà traduits : le code natif ne fait qu'afficher.
Map<String, Object?> construireDonneesWidgets({
  required S s,
  required List<JourWidget> jours,
  required bool changeAuMaghrib,
  String? lieu,
}) {
  String typeJeune(String type) => switch (type) {
    'ramadan' => s.jeuneRamadan,
    'rattrapage' => s.jeuneRattrapage,
    _ => s.jeuneSurerogatoire,
  };
  String hijri(DateTime jour) {
    final h = dateHegirienne(jour);
    return formaterDateHegirienne(s, h);
  }

  String? hijriArabe(DateTime jour) => s.localeName == 'ar'
      ? null
      : nomMoisHegirienArabe(dateHegirienne(jour).hMonth);

  return {
    'version': 1,
    'langue': s.localeName,
    'rtl': s.localeName == 'ar',
    'lieu': lieu,
    'libelles': {
      'prochaine': s.widgetProchainePriere,
      'dans': s.widgetDans,
      'sansPosition': s.widgetSansPosition,
      'aOuvrir': s.widgetAOuvrir,
      'prieres': s.widgetPrieres,
      'jeune': s.widgetJeune,
      'pasDeJeune': s.widgetPasDeJeune,
    },
    'jours': [
      for (final j in jours)
        () {
          final lendemain = DateTime(j.date.year, j.date.month, j.date.day + 1);
          final maghrib = j.horaires?.maghrib;
          final soir = changeAuMaghrib && maghrib != null;
          return {
            'date': _dateIso(j.date),
            'gregorien': formaterDateGregorienne(s, j.date),
            'hijri': hijri(j.date),
            'hijriArabe': hijriArabe(j.date),
            // Après le Maghrib, si le réglage l'indique, la date hégirienne avance.
            'maghrib': soir ? maghrib.millisecondsSinceEpoch : null,
            'hijriSoir': soir ? hijri(lendemain) : null,
            'hijriArabeSoir': soir ? hijriArabe(lendemain) : null,
            'prieres': [
              for (final p
                  in j.horaires?.obligatoires ?? const <HorairePriere>[])
                {
                  'cle': p.cle,
                  'nom': nomPriere(s, p.cle),
                  'abrev': abreviationPriere(s, p.cle),
                  // Widget de suivi : nom de la prière accomplie (Soubh).
                  'abrevSuivi': abreviationPriereSuivi(s, p.cle),
                  'heure': formaterHeure(p.heure),
                  'instant': p.heure.millisecondsSinceEpoch,
                  'faite': j.prieresFaites[p.cle] ?? false,
                  'description': (j.prieresFaites[p.cle] ?? false)
                      ? s.widgetPriereFaite(nomPriereSuivi(s, p.cle))
                      : s.widgetPriereNonFaite(nomPriereSuivi(s, p.cle)),
                },
            ],
            'jeune': j.jeune == null ? null : typeJeune(j.jeune!),
          };
        }(),
    ],
  };
}

String _dateIso(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Tient les widgets d'écran d'accueil à jour : position, horaires, langue,
/// réglages et suivi. N'envoie rien si le contenu n'a pas changé.
class ServiceWidgets {
  ServiceWidgets({MethodChannel? canal, DateTime Function()? horloge})
    : _canal = canal ?? const MethodChannel('manarat/widgets'),
      _horloge = horloge ?? DateTime.now;

  final MethodChannel _canal;
  final DateTime Function() _horloge;

  /// Route demandée par un widget touché (ex. `/priere`), consommée par le routeur.
  final routeDemandee = ValueNotifier<String?>(null);

  Timer? _minuterie;
  String? _dernierEnvoi;
  Object? _derniersHoraires;
  Future<void> _file = Future.value();

  void demarrer() {
    serviceHoraires.addListener(_horairesChanges);
    reglages.addListener(_demander);
    depotSuivi.modifications.addListener(_demander);
    _canal.setMethodCallHandler((appel) async {
      if (appel.method == 'ouvrir' && appel.arguments is String) {
        routeDemandee.value = appel.arguments as String;
      }
      return null;
    });
    unawaited(_lireRouteInitiale());
    _demander();
  }

  Future<void> _lireRouteInitiale() async {
    try {
      final route = await _canal.invokeMethod<String>('routeInitiale');
      if (route != null) routeDemandee.value = route;
    } on MissingPluginException {
      // Hors Android (tests, iOS) : pas de widget.
    } on PlatformException catch (e) {
      debugPrint('Widgets : $e');
    }
  }

  // Le service des horaires notifie chaque seconde (compte à rebours) :
  // on ne réagit qu'à un nouveau calcul.
  void _horairesChanges() {
    if (identical(serviceHoraires.horaires, _derniersHoraires)) return;
    _derniersHoraires = serviceHoraires.horaires;
    _demander();
  }

  void _demander() {
    _minuterie?.cancel();
    _minuterie = Timer(const Duration(milliseconds: 500), () {
      _file = _file
          .then((_) => _envoyer())
          .catchError((Object e) => debugPrint('Widgets : $e'));
    });
  }

  Future<void> _envoyer() async {
    final maintenant = _horloge();
    final aujourdhui = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day,
    );
    final fin = DateTime(
      aujourdhui.year,
      aujourdhui.month,
      aujourdhui.day + joursWidgets,
    );
    final position = localisation.position;
    final faites = await depotSuivi.prieresParJour(aujourdhui);
    final jeunes = await depotSuivi.jeunesEntre(aujourdhui, fin);

    // L'envoi peut précéder l'affichage de l'appli : données de date chargées ici.
    await initializeDateFormatting(reglages.langue);
    final s = lookupS(Locale(reglages.langue));
    final jours = [
      for (var i = 0; i < joursWidgets; i++)
        () {
          final jour = DateTime(
            aujourdhui.year,
            aujourdhui.month,
            aujourdhui.day + i,
          );
          return JourWidget(
            date: jour,
            horaires: position == null
                ? null
                : calculPriere.calculer(
                    latitude: position.latitude,
                    longitude: position.longitude,
                    date: jour,
                    methode: reglages.methodeCalcul,
                    ecoleAsr: reglages.ecoleAsr,
                    ajustements: reglages.ajustements,
                  ),
            prieresFaites: i == 0 ? faites : const {},
            jeune: jeunes[jour],
          );
        }(),
    ];
    final donnees = jsonEncode(
      construireDonneesWidgets(
        s: s,
        jours: jours,
        changeAuMaghrib: reglages.dateChangeMaghrib,
        lieu: position == null
            ? null
            : libelleLieu(s, position, localisation.lieu),
      ),
    );
    if (donnees == _dernierEnvoi) return;
    try {
      await _canal.invokeMethod<void>('mettreAJour', donnees);
      _dernierEnvoi = donnees;
    } on MissingPluginException {
      _dernierEnvoi = donnees;
    }
  }

  void dispose() {
    _minuterie?.cancel();
    serviceHoraires.removeListener(_horairesChanges);
    reglages.removeListener(_demander);
    depotSuivi.modifications.removeListener(_demander);
  }
}
