import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/service_horaires.dart';
import 'package:manarat/modules/priere/services/service_notifications.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

late BaseDonnees bd;
late DepotReglages reglages;
late DepotSuivi depotSuivi;
late Localisation localisation;
final calculPriere = CalculPriere();
final serviceNotifications = ServiceNotifications();
late ServiceHoraires serviceHoraires;

Future<void> ouvrirServices({BaseDonnees? bdTest}) async {
  bd = bdTest ?? BaseDonnees();
  reglages = DepotReglages(bd);
  await reglages.charger();
  depotSuivi = DepotSuivi(bd);
  localisation = Localisation();
  await localisation.restaurerPosition(reglages);
  await serviceNotifications.initialiser();
  serviceHoraires = ServiceHoraires();
  serviceHoraires.demarrer();
}
