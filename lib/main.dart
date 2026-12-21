import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/app/routeur.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/modules/a_propos/ecrans/credits.dart'
    show enregistrerLicencesPolices;
import 'package:manarat/modules/demarrage/ecrans/ecran_lancement.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Bord à bord : l'appli dessine sous les barres système, transparentes.
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  enregistrerLicencesPolices();
  await ouvrirServices();
  runApp(const AppManarat());
  // Un widget d'écran d'accueil touché ouvre l'écran correspondant.
  void ouvrirRouteDemandee() {
    final route = serviceWidgets.routeDemandee.value;
    if (route == null) return;
    serviceWidgets.routeDemandee.value = null;
    routeur.go(route);
  }

  serviceWidgets.routeDemandee.addListener(ouvrirRouteDemandee);
  ouvrirRouteDemandee();
}

class AppManarat extends StatelessWidget {
  const AppManarat({super.key, this.animerLancement = true});

  /// Écran de lancement animé au démarrage (faux dans certains tests).
  final bool animerLancement;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: reglages,
      builder: (context, _) {
        final choix = reglages.theme;

        // Contraste renforcé : réglage de l'appli ou du téléphone.
        final contraste =
            reglages.contrasteEleve || MediaQuery.highContrastOf(context);
        final clair = contraste
            ? ThemeManarat.clairContraste
            : ThemeManarat.clair;
        final sombre = contraste
            ? ThemeManarat.sombreContraste
            : ThemeManarat.sombre;
        final lecture = contraste
            ? ThemeManarat.lectureContraste
            : ThemeManarat.lecture;

        final (
          ThemeMode modeTheme,
          ThemeData themeClair,
          ThemeData themeSombre,
        ) = switch (choix) {
          ChoixTheme.systeme => (ThemeMode.system, clair, sombre),
          ChoixTheme.clair => (ThemeMode.light, clair, sombre),
          ChoixTheme.sombre => (ThemeMode.dark, clair, sombre),
          ChoixTheme.lecture => (ThemeMode.light, lecture, sombre),
        };

        // Taille choisie × taille du téléphone, plafonnée à 2,0 au total.
        final echelleSysteme = MediaQuery.textScalerOf(context).scale(1);
        final echelle = (echelleSysteme * reglages.echelleTexte).clamp(
          1.0,
          2.0,
        );

        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(echelle)),
          child: MaterialApp.router(
            title: 'Manārat',
            debugShowCheckedModeBanner: false,
            theme: themeClair,
            darkTheme: themeSombre,
            themeMode: modeTheme,
            routerConfig: routeur,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.supportedLocales,
            locale: Locale(reglages.langue),
            builder: (context, enfant) => AnnotatedRegion<SystemUiOverlayStyle>(
              value: ThemeManarat.barresSysteme(Theme.of(context).brightness),
              child: LancementAnime(
                actif: animerLancement,
                child: enfant ?? const SizedBox.shrink(),
              ),
            ),
          ),
        );
      },
    );
  }
}
