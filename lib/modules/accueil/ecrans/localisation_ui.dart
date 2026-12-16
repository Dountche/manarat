import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/accueil/services/villes.dart';

/// Explication puis action, selon l'état de la localisation, quand aucune
/// position n'est encore connue. Chaque état a un message et une action.
class ContenuLocalisation extends StatelessWidget {
  const ContenuLocalisation({super.key, this.surGradient = false});

  final bool surGradient;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: localisation,
        builder: (context, _) => _contenu(context),
      );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final couleurTexte =
        surGradient ? couleurs.surGradientHero : theme.colorScheme.onSurface;
    final etat = localisation.etat;

    final (String message, String? libelleAction, Future<void> Function()? action) =
        switch (etat) {
      EtatLocalisation.jamaisDemandee || EtatLocalisation.disponible => (
          s.localisationExplication,
          s.localisationAutoriser,
          localisation.demanderEtLocaliser,
        ),
      EtatLocalisation.recherche => (s.localisationRecherche, null, null),
      EtatLocalisation.refusee => (
          s.localisationRefusee,
          s.reessayer,
          localisation.demanderEtLocaliser,
        ),
      EtatLocalisation.refuseeDefinitivement => (
          s.localisationBloquee,
          s.localisationOuvrirReglages,
          localisation.ouvrirReglagesAppli,
        ),
      EtatLocalisation.gpsCoupe => (
          s.localisationGpsCoupe,
          s.localisationActiver,
          localisation.ouvrirReglagesLocalisation,
        ),
      EtatLocalisation.echec => (
          s.localisationEchec,
          s.reessayer,
          localisation.demanderEtLocaliser,
        ),
    };

    return Column(
      children: [
        if (etat == EtatLocalisation.recherche)
          SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: surGradient ? couleurs.surGradientHero : couleurs.gold,
            ),
          )
        else
          Icone(
            Icones.location,
            size: 28,
            color: surGradient ? couleurs.surGradientHero : couleurs.gold,
          ),
        const SizedBox(height: 10),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: couleurTexte, height: 1.4),
        ),
        const SizedBox(height: 14),
        if (libelleAction != null && action != null)
          FilledButton(
            onPressed: action,
            style: surGradient
                ? FilledButton.styleFrom(
                    backgroundColor: couleurs.surGradientHero,
                    foregroundColor: couleurs.gradientHero.colors.first,
                  )
                : null,
            child: Text(libelleAction),
          ),
        TextButton(
          onPressed: () => ouvrirChoixLieu(context),
          style: TextButton.styleFrom(
            foregroundColor:
                surGradient ? couleurs.surGradientHero : theme.colorScheme.primary,
          ),
          child: Text(s.localisationChoisirVille),
        ),
      ],
    );
  }
}

/// Position connue mais non actualisable : on le dit, sans bloquer l'écran.
class BandeauLocalisation extends StatelessWidget {
  const BandeauLocalisation({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: localisation,
        builder: (context, _) => _contenu(context),
      );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    if (localisation.position == null ||
        localisation.mode == ModeLocalisation.manuel) {
      return const SizedBox.shrink();
    }
    final (String? libelle, Future<void> Function()? action) =
        switch (localisation.etat) {
      EtatLocalisation.refusee => (
          s.localisationAutoriser,
          localisation.demanderEtLocaliser,
        ),
      EtatLocalisation.refuseeDefinitivement => (
          s.localisationOuvrirReglages,
          localisation.ouvrirReglagesAppli,
        ),
      EtatLocalisation.gpsCoupe => (
          s.localisationActiver,
          localisation.ouvrirReglagesLocalisation,
        ),
      EtatLocalisation.echec => (s.reessayer, localisation.demanderEtLocaliser),
      _ => (null, null),
    };
    if (libelle == null || action == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: couleurs.gold.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
          child: Row(
            children: [
              Icone(Icones.info, size: 18, color: couleurs.texteOr),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  s.localisationDernierePosition,
                  style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteOr),
                ),
              ),
              TextButton(onPressed: action, child: Text(libelle)),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> ouvrirChoixLieu(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _FeuilleChoixLieu(),
  );
}

class _FeuilleChoixLieu extends StatefulWidget {
  const _FeuilleChoixLieu();

  @override
  State<_FeuilleChoixLieu> createState() => _FeuilleChoixLieuState();
}

class _FeuilleChoixLieuState extends State<_FeuilleChoixLieu> {
  List<Ville> _resultats = rechercherVilles('');

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, controleurDefilement) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 8),
                child: Text(
                  s.localisationTitre,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                leading: Icone(Icones.location, size: 22, color: theme.colorScheme.primary),
                title: Text(
                  s.localisationUtiliserMaPosition,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: localisation.mode == ModeLocalisation.auto &&
                        localisation.precisionReduite
                    ? Text(
                        s.localisationPreciser,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: couleurs.texteSecondaire),
                      )
                    : null,
                onTap: () {
                  Navigator.of(context).pop();
                  localisation.demanderEtLocaliser();
                },
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 8),
                child: TextField(
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: s.localisationRechercherVille,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Icone(Icones.search, size: 20, color: couleurs.texteSecondaire),
                    ),
                  ),
                  onChanged: (requete) =>
                      setState(() => _resultats = rechercherVilles(requete)),
                ),
              ),
              Expanded(
                child: _resultats.isEmpty
                    ? ListView(
                        controller: controleurDefilement,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              s.localisationAucuneVille,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(color: couleurs.texteSecondaire),
                            ),
                          ),
                        ],
                      )
                    : ListView.builder(
                        controller: controleurDefilement,
                        itemCount: _resultats.length,
                        itemBuilder: (context, index) {
                          final ville = _resultats[index];
                          return ListTile(
                            title: Text(ville.nom),
                            subtitle: ville.contexte.isEmpty
                                ? null
                                : Text(
                                    ville.contexte,
                                    style: theme.textTheme.bodySmall
                                        ?.copyWith(color: couleurs.texteSecondaire),
                                  ),
                            onTap: () {
                              localisation.choisirVille(ville);
                              Navigator.of(context).pop();
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
