import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/ui/etat_bientot_disponible.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranPlanLecture extends StatelessWidget {
  const EcranPlanLecture({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.suiviPlanLectureTitre),
      ),
      body: EtatBientotDisponible(
        icone: Icones.navQuran,
        titre: s.suiviPlanLectureTitre,
        sousTitre: s.bientotDisponible,
      ),
    );
  }
}
