import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/modules/priere/ecrans/horaires.dart';
import 'package:manarat/modules/suivi/ecrans/suivi.dart';

class EcranPriere extends StatelessWidget {
  const EcranPriere({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.navPriere),
          bottom: TabBar(
            tabs: [
              Tab(text: s.priereHoraires),
              Tab(text: s.suiviTitre),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            VueHoraires(),
            VueSuivi(),
          ],
        ),
      ),
    );
  }
}
