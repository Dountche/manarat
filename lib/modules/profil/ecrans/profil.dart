import 'dart:convert';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/ui/ligne_carte.dart';
import 'package:manarat/modules/profil/services/export_donnees.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';

/// « Mon profil » : carte du haut, raccourcis, puis données (export, effacement).
class EcranProfil extends StatelessWidget {
  const EcranProfil({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final chevron = const Icone(Icones.chevronRight, size: 16);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.profilTitre),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        children: [
          const _CarteProfil(),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                // Maquette : niveau d'arabe, badges et favoris arrivent avec
                // les cours et le Coran ; grisés d'ici là, comme à l'Accueil.
                _LigneBientot(titre: s.profilNiveauArabe),
                const Divider(),
                _LigneBientot(titre: s.profilBadges),
                const Divider(),
                _LigneBientot(titre: s.profilFavoris),
                const Divider(),
                LigneCarte(
                  titre: s.profilSuivi,
                  fin: chevron,
                  auToucher: () => context.push('/profil/suivi'),
                ),
                const Divider(),
                LigneCarte(
                  titre: s.profilPlanLecture,
                  fin: chevron,
                  auToucher: () => context.push('/profil/plan-lecture'),
                ),
                const Divider(),
                LigneCarte(
                  titre: s.profilFaq,
                  fin: chevron,
                  auToucher: () => context.push('/profil/faq'),
                ),
                const Divider(),
                LigneCarte(
                  titre: s.reglages,
                  fin: chevron,
                  auToucher: () => context.push('/profil/reglages'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                LigneCarte(
                  titre: s.profilExporterDonnees,
                  fin: chevron,
                  auToucher: () => _exporter(context),
                ),
                const Divider(),
                LigneCarte(
                  titre: s.profilEffacerDonnees,
                  couleurTitre: couleurs.terracotta,
                  fin: Icone(
                    Icones.chevronRight,
                    size: 16,
                    color: couleurs.terracotta,
                  ),
                  auToucher: () => _confirmerEffacement(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Carte du haut de la maquette : avatar, prénom local (ou « Invité »), série.
class _CarteProfil extends StatelessWidget {
  const _CarteProfil();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final surCarte = couleurs.surGradientHero;

    return ListenableBuilder(
      listenable: Listenable.merge([reglages, depotSuivi.modifications]),
      builder: (context, _) {
        final prenom = reglages.prenom;
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: couleurs.gradientHero,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              ExcludeSemantics(
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: surCarte.withValues(alpha: 0.2),
                  child: Icone(Icones.user, size: 28, color: surCarte),
                ),
              ),
              const SizedBox(height: 4),
              Semantics(
                button: true,
                hint: s.profilModifierPrenom,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => _modifierPrenom(context),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: 48,
                      minWidth: 48,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Center(
                        widthFactor: 1,
                        child: Text(
                          prenom.isEmpty ? s.profilInvite : prenom,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontFamily: 'Fraunces',
                            fontWeight: FontWeight.w700,
                            color: surCarte,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              FutureBuilder<int>(
                future: depotSuivi.serieActuelle(),
                builder: (context, instantane) {
                  final serie = instantane.data ?? 0;
                  return Text(
                    serie == 0 ? s.profilSerieZero : s.profilSerie(serie),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: surCarte,
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              Text(
                s.profilDonneesLocales,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(color: surCarte),
              ),
            ],
          ),
        );
      },
    );
  }
}

Future<void> _modifierPrenom(BuildContext context) async {
  final s = S.of(context);
  final controleur = TextEditingController(text: reglages.prenom);
  final resultat = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(s.profilPrenomTitre),
      content: TextField(
        controller: controleur,
        autofocus: true,
        maxLength: DepotReglages.longueurMaxPrenom,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          helperText: s.profilPrenomAide,
          helperMaxLines: 3,
        ),
        onSubmitted: (valeur) => Navigator.of(ctx).pop(valeur),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(s.annuler),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(controleur.text),
          child: Text(s.enregistrer),
        ),
      ],
    ),
  );
  controleur.dispose();
  if (resultat != null) await reglages.changerPrenom(resultat);
}

Future<void> _exporter(BuildContext context) async {
  final s = S.of(context);
  final messager = ScaffoldMessenger.of(context);
  try {
    final infos = await PackageInfo.fromPlatform();
    final maintenant = DateTime.now();
    final export = await construireExport(
      bd: bd,
      versionApp: '${infos.version}+${infos.buildNumber}',
      maintenant: maintenant,
    );
    final nom = nomFichierExport(maintenant);
    await SharePlus.instance.share(
      ShareParams(
        subject: s.profilExportSujet,
        files: [
          XFile.fromData(
            utf8.encode(exportEnJson(export)),
            mimeType: 'application/json',
            name: nom,
          ),
        ],
        fileNameOverrides: [nom],
      ),
    );
  } catch (e) {
    debugPrint('Export : $e');
    messager.showSnackBar(SnackBar(content: Text(s.profilExportErreur)));
  }
}

Future<void> _confirmerEffacement(BuildContext context) async {
  final s = S.of(context);
  final couleurs = Theme.of(context).extension<CouleursManarat>()!;
  final confirme = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(s.profilEffacerDonnees),
      content: SingleChildScrollView(child: Text(s.profilEffacerConfirmation)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(s.annuler),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: TextButton.styleFrom(foregroundColor: couleurs.terracotta),
          child: Text(s.profilEffacerBouton),
        ),
      ],
    ),
  );
  if (confirme != true || !context.mounted) return;
  final messager = ScaffoldMessenger.of(context);
  await effacerDonneesLocales();
  messager.showSnackBar(SnackBar(content: Text(s.profilEffacerFait)));
}

/// Efface journaux, réglages (dont le prénom et la position) et notifications
/// programmées ; la date de premier lancement repart d'aujourd'hui.
Future<void> effacerDonneesLocales() async {
  await serviceNotifications.annulerToutes();
  await depotSuivi.effacerToutesDonnees();
  await reglages.charger();
  await serviceTasbih.charger();
  localisation.reinitialiser();
}

/// Ligne prévue par la maquette mais pas encore disponible : grisée,
/// rien ne se passe au toucher, « Bientôt » annoncé.
class _LigneBientot extends StatelessWidget {
  const _LigneBientot({required this.titre});

  final String titre;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Semantics(
      enabled: false,
      label: '$titre, ${s.bientotDisponible}',
      excludeSemantics: true,
      child: LigneCarte(
        titre: titre,
        couleurTitre: couleurs.texteSecondaire,
        fin: Text(
          s.bientot,
          style: theme.textTheme.labelSmall?.copyWith(
            color: couleurs.texteSecondaire,
          ),
        ),
      ),
    );
  }
}
