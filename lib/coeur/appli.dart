import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

late final Localisation localisation;
final calculPriere = CalculPriere();

Future<void> ouvrirServices() async {
  localisation = Localisation();
}
