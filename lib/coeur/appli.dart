import 'dart:async';

import 'package:flutter/services.dart' show rootBundle;

import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/service_horaires.dart';
import 'package:manarat/modules/priere/services/service_notifications.dart';
import 'package:manarat/modules/dua/services/service_tasbih.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';
import 'package:manarat/modules/widgets/services/service_widgets.dart';

late BaseDonnees bd;
late DepotReglages reglages;
late DepotSuivi depotSuivi;
late Localisation localisation;
final calculPriere = CalculPriere();
final serviceNotifications = ServiceNotifications();
late ServiceHoraires serviceHoraires;
late ServiceWidgets serviceWidgets;
late ServiceTasbih serviceTasbih;
List<PhraseTasbih> phrasesTasbih = const [];

Future<void> ouvrirServices({
  BaseDonnees? bdTest,
  SourcePosition? sourcePosition,
  String Function()? langueSysteme,
}) async {
  bd = bdTest ?? BaseDonnees();
  reglages = DepotReglages(bd, langueSysteme: langueSysteme);
  await reglages.charger();
  depotSuivi = DepotSuivi(bd);
  serviceTasbih = ServiceTasbih(bd);
  await serviceTasbih.charger();
  phrasesTasbih = lirePhrasesTasbih(
    // Lu une seule fois au démarrage : inutile de le garder en cache.
    await rootBundle.loadString('assets/content/tasbih.json', cache: false),
  );
  localisation = Localisation(
    source: sourcePosition ?? SourcePositionGeolocator(),
    reglages: reglages,
  );
  await localisation.restaurer();
  localisation.observerCycleDeVie();
  await serviceNotifications.initialiser();
  serviceHoraires = ServiceHoraires();
  serviceHoraires.demarrer();
  serviceWidgets = ServiceWidgets()..demarrer();
  // Sans boîte de dialogue : ne fait quelque chose que si l'accès est déjà accordé.
  unawaited(localisation.verifierSansDemander());
}
