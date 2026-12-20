import 'dart:async';
import 'dart:convert';

import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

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

/// Mois hégirien affiché par le widget de suivi (comme le calendrier du Suivi).
class CalendrierWidget {
  const CalendrierWidget({
    required this.annee,
    required this.mois,
    required this.jours,
    required this.comptes,
    required this.jeunes,
    required this.aujourdhui,
    required this.premierJourSemaine,
    required this.entetes,
    required this.decalageRamadan,
  });

  final int annee;
  final int mois;

  /// Jours civils du mois hégirien, du 1er au dernier.
  final List<DateTime> jours;
  final Map<DateTime, int> comptes;
  final Map<DateTime, String> jeunes;
  final DateTime aujourdhui;

  /// 0 = dimanche (convention de MaterialLocalizations).
  final int premierJourSemaine;

  /// Sept initiales, dans l'ordre d'affichage.
  final List<String> entetes;
  final int decalageRamadan;
}

/// Construit le contenu JSON lu par les widgets Android. Tous les textes
/// sont déjà traduits : le code natif ne fait qu'afficher.
Map<String, Object?> construireDonneesWidgets({
  required S s,
  required List<JourWidget> jours,
  required bool changeAuMaghrib,
  String? lieu,
  List<CalendrierWidget> calendriers = const [],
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
      'fermer': s.fermer,
    },
    'jeune': {
      'question': s.jeuneQuestion,
      'ramadan': [
        ['ramadan', s.jeuneOui],
      ],
      'autres': [
        ['surerogatoire', s.jeuneSurerogatoire],
        ['rattrapage', s.jeuneRattrapage],
      ],
      'non': s.jeuneNon,
      'libelles': {
        'ramadan': s.jeuneRamadan,
        'surerogatoire': s.jeuneSurerogatoire,
        'rattrapage': s.jeuneRattrapage,
      },
    },
    // Mois en cours et suivant : le widget passe seul au mois suivant.
    'calendriers': [
      for (final c in calendriers) _calendrierJson(s, c, typeJeune),
    ],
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

Map<String, Object?> _calendrierJson(
  S s,
  CalendrierWidget c,
  String Function(String) typeJeune,
) {
  final premier = c.jours.first;
  final formatJour = DateFormat('d MMM', s.localeName);
  return {
    'titre': '${nomMoisHegirien(s, c.mois)} ${c.annee}',
    'arabe': s.localeName == 'ar' ? null : nomMoisHegirienArabe(c.mois),
    // Comme l'en-tête du calendrier de l'appli : « 10 déc. – 8 janv. 2027 ».
    'periode':
        '${formatJour.format(premier)} – ${formatJour.format(c.jours.last)} ${c.jours.last.year}',
    'entetes': c.entetes,
    // Cases vides avant le 1er du mois.
    'debut': (premier.weekday % 7 - c.premierJourSemaine + 7) % 7,
    'cases': [
      for (var i = 0; i < c.jours.length; i++)
        () {
          final jour = c.jours[i];
          final fait = c.comptes[jour] ?? 0;
          final jeune = c.jeunes[jour];
          return {
            'numero': i + 1,
            'date': _dateIso(jour),
            // En-tête du widget quand cette date est touchée.
            'hijri': '${i + 1} ${nomMoisHegirien(s, c.mois)} ${c.annee}',
            'gregorien': formaterDateGregorienne(s, jour),
            'prieres': fait,
            'jeune': jeune,
            'futur': jour.isAfter(c.aujourdhui),
            'aujourdhui': jour == c.aujourdhui,
            'ramadan': DepotSuivi.estJourRamadan(jour, c.decalageRamadan),
            'description': [
              '${i + 1} ${nomMoisHegirien(s, c.mois)}',
              formaterDateGregorienne(s, jour),
              s.suiviPrieresSur(fait, 5),
              ?(jeune == null ? null : typeJeune(jeune)),
            ].join(', '),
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

  AppLifecycleListener? _cycle;

  void demarrer() {
    // Coches faites depuis le widget, appli fermée : appliquées au retour.
    _cycle = AppLifecycleListener(
      onResume: () => unawaited(appliquerActions()),
    );
    unawaited(appliquerActions());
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
    final materiel = await GlobalMaterialLocalizations.delegate.load(
      Locale(reglages.langue),
    );
    final premierJour = materiel.firstDayOfWeekIndex;
    final entetes = [
      for (var i = 0; i < 7; i++)
        materiel.narrowWeekdays[(premierJour + i) % 7],
    ];
    final hijri = HijriCalendar.fromDate(aujourdhui);
    final calendriers = <CalendrierWidget>[];
    // Trois mois avant, le mois en cours, trois après : le widget navigue
    // seul entre eux (flèches), et passe au mois suivant sans l'appli.
    for (final (annee, mois) in [
      for (var d = -3; d <= 3; d++)
        () {
          final rang = hijri.hYear * 12 + hijri.hMonth - 1 + d;
          return (rang ~/ 12, rang % 12 + 1);
        }(),
    ]) {
      // Tables Umm al-Qura du paquet hijri : 1356 → 1500.
      if (annee < 1357 || annee > 1499) continue;
      final outil = HijriCalendar();
      final joursMois = [
        for (var n = 1; n <= outil.getDaysInMonth(annee, mois); n++)
          () {
            final g = outil.hijriToGregorian(annee, mois, n);
            return DateTime(g.year, g.month, g.day);
          }(),
      ];
      final finMois = DateTime(
        joursMois.last.year,
        joursMois.last.month,
        joursMois.last.day + 1,
      );
      calendriers.add(
        CalendrierWidget(
          annee: annee,
          mois: mois,
          jours: joursMois,
          comptes: await depotSuivi.compteurPrieresEntre(
            joursMois.first,
            finMois,
          ),
          jeunes: await depotSuivi.jeunesEntre(joursMois.first, finMois),
          aujourdhui: aujourdhui,
          premierJourSemaine: premierJour,
          entetes: entetes,
          decalageRamadan: reglages.decalageRamadan,
        ),
      );
    }
    final donnees = jsonEncode(
      construireDonneesWidgets(
        s: s,
        jours: jours,
        calendriers: calendriers,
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

  /// Prières cochées et jeûnes notés depuis le widget de suivi : le code
  /// natif les garde en file, l'appli les inscrit dans la base.
  Future<void> appliquerActions() async {
    String? json;
    try {
      json = await _canal.invokeMethod<String>('lireActions');
    } on MissingPluginException {
      return;
    } on PlatformException catch (e) {
      debugPrint('Widgets : $e');
      return;
    }
    if (json == null || json.isEmpty) return;
    await appliquerActionsWidget(json);
  }

  void dispose() {
    _cycle?.dispose();
    _minuterie?.cancel();
    serviceHoraires.removeListener(_horairesChanges);
    reglages.removeListener(_demander);
    depotSuivi.modifications.removeListener(_demander);
  }
}

/// Inscrit dans la base les actions faites depuis le widget (valeurs
/// absolues : rejouer une action ne change rien).
Future<void> appliquerActionsWidget(String json) async {
  final actions = jsonDecode(json) as List;
  for (final a in actions.cast<Map<String, Object?>>()) {
    final date = DateTime.tryParse(a['date'] as String? ?? '');
    if (date == null) continue;
    final jour = DateTime(date.year, date.month, date.day);
    switch (a['type']) {
      case 'priere':
        final cle = a['cle'] as String?;
        final valeur = a['valeur'] == true;
        if (cle == null || !clesPrieres.contains(cle)) continue;
        final actuel = (await depotSuivi.prieresParJour(jour))[cle] ?? false;
        if (actuel != valeur) await depotSuivi.basculerPriere(jour, cle);
      case 'jeune':
        final type = a['valeur'] as String?;
        const types = ['ramadan', 'surerogatoire', 'rattrapage'];
        if (type != null && !types.contains(type)) continue;
        await depotSuivi.definirJeune(jour, type);
    }
  }
}
