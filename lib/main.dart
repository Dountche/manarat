import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
    return MaterialApp.router(
      title: 'Manārat',
      debugShowCheckedModeBanner: false,
      theme: ThemeManarat.clair,
      darkTheme: ThemeManarat.sombre,
      themeMode: ThemeMode.light,
      routerConfig: routeur,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.supportedLocales,
      locale: const Locale('fr'),
    );
  }
}
