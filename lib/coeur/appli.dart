import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

late BaseDonnees bd;
late DepotReglages reglages;
late DepotSuivi depotSuivi;
late Localisation localisation;
final calculPriere = CalculPriere();

Future<void> ouvrirServices({BaseDonnees? bdTest}) async {
  bd = bdTest ?? BaseDonnees();
  reglages = DepotReglages(bd);
  await reglages.charger();
  depotSuivi = DepotSuivi(bd);
  localisation = Localisation();
}
