import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/app/routeur.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/coeur/appli.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ouvrirServices();
  runApp(const AppManarat());
}

class AppManarat extends StatelessWidget {
  const AppManarat({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: reglages,
      builder: (context, _) {
        final choix = reglages.theme;

        final ThemeMode modeTheme;
        final ThemeData? themeClairEffectif;
        final ThemeData? themeSombreEffectif;

        switch (choix) {
          case ChoixTheme.systeme:
            modeTheme = ThemeMode.system;
            themeClairEffectif = ThemeManarat.clair;
            themeSombreEffectif = ThemeManarat.sombre;
          case ChoixTheme.clair:
            modeTheme = ThemeMode.light;
            themeClairEffectif = ThemeManarat.clair;
            themeSombreEffectif = null;
          case ChoixTheme.sombre:
            modeTheme = ThemeMode.dark;
            themeClairEffectif = null;
            themeSombreEffectif = ThemeManarat.sombre;
          case ChoixTheme.lecture:
            modeTheme = ThemeMode.light;
            themeClairEffectif = ThemeManarat.lecture;
            themeSombreEffectif = null;
        }

        // Taille choisie × taille du téléphone, plafonnée à 2,0 au total.
        final echelleSysteme = MediaQuery.textScalerOf(context).scale(1);
        final echelle = (echelleSysteme * reglages.echelleTexte).clamp(1.0, 2.0);

        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(echelle),
          ),
          child: MaterialApp.router(
            title: 'Manārat',
            debugShowCheckedModeBanner: false,
            theme: themeClairEffectif ?? ThemeManarat.clair,
            darkTheme: themeSombreEffectif ?? ThemeManarat.sombre,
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
          ),
        );
      },
    );
  }
}
