import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/ui/ligne_carte.dart';
import 'package:manarat/modules/a_propos/donnees/credits.dart';

/// Ajoute les licences OFL des polices à la page des licences.
void enregistrerLicencesPolices() {
  LicenseRegistry.addLicense(() async* {
    for (final (police, fichier) in [
      ('Fraunces', 'OFL-Fraunces.txt'),
      ('Plus Jakarta Sans', 'OFL-PlusJakartaSans.txt'),
      ('Noto Sans Arabic', 'OFL-NotoSansArabic.txt'),
      ('Amiri', 'OFL-Amiri.txt'),
    ]) {
      final texte = await rootBundle.loadString(
        'assets/fonts/licences/$fichier',
      );
      yield LicenseEntryWithLineBreaks([police], texte);
    }
  });
}

/// « Crédits & licences » : même liste que LICENSES.md.
class EcranCredits extends StatelessWidget {
  const EcranCredits({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    Widget section(String titre, String role, {String? note}) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Semantics(
              header: true,
              child: Text(
                titre,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final c in credits.where((c) => c.role == role))
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: MergeSemantics(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.nom,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${c.licence} · ${c.auteurs}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: couleurs.texteSecondaire,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (note != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        note,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: couleurs.texteSecondaire,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.aProposCredits),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        children: [
          section(s.creditsPolices, 'police'),
          section(s.creditsIcones, 'icones', note: s.creditsIconesPerso),
          section(s.creditsCalcul, 'calcul'),
          section(s.creditsCalendrier, 'calendrier'),
          Card(
            child: LigneCarte(
              titre: s.creditsLicencesPaquets,
              dessous: Text(
                s.creditsLicencesPaquetsDetail,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              fin: const Icone(Icones.chevronRight, size: 16),
              auToucher: () =>
                  showLicensePage(context: context, applicationName: s.nomApp),
            ),
          ),
        ],
      ),
    );
  }
}
