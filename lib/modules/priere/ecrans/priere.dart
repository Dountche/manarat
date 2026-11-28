import 'package:flutter/material.dart';
import 'package:manarat/modules/priere/ecrans/horaires.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';

class EcranPriere extends StatelessWidget {
  const EcranPriere({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.navPriere),
      ),
      body: const VueHoraires(),
    );
  }
}
