import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/services/depot_reglages.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/ecrans/carte_calendrier_hegirien.dart';

/// Maquette « Paramètres » : une carte de 7 lignes, puis (ajout validé) le
/// calendrier hégirien, puis la carte « À propos ».
class EcranParametres extends StatefulWidget {
  const EcranParametres({super.key});

  @override
  State<EcranParametres> createState() => _EcranParametresState();
}

class _EcranParametresState extends State<EcranParametres> {
  @override
  void initState() {
    super.initState();
    serviceNotifications.rafraichirEtat();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final styleValeur = theme.textTheme.bodyMedium?.copyWith(color: couleurs.texteSecondaire);

    return Scaffold(
      appBar: AppBar(title: Text(s.reglages)),
      body: ListenableBuilder(
        listenable: Listenable.merge([reglages, serviceNotifications]),
        builder: (context, _) {
          final contrasteSysteme = MediaQuery.highContrastOf(context);
          final lecteurActif = MediaQuery.accessibleNavigationOf(context);
          return ListView(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
            children: [
              Card(
                child: Column(
                  children: [
                    _Ligne(
                      titre: s.reglagesLangue,
                      fin: const _ChoixLangue(),
                    ),
                    const Divider(),
                    _Ligne(
                      titre: s.reglagesTheme,
                      fin: Text(_libelleTheme(reglages.theme, s), style: styleValeur),
                      auToucher: () => _choisirTheme(context),
                    ),
                    const Divider(),
                    _Ligne(
                      titre: s.reglagesTailleTexte,
                      fin: const _ChoixTaille(),
                      dessous: Text(
                        s.reglagesApercuTexte,
                        style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
                      ),
                    ),
                    const Divider(),
                    _Ligne(
                      titre: s.reglagesNotifications,
                      fin: const Icone(Icones.chevronRight, size: 16),
                      auToucher: () => context.push('/priere/reglages-adhan'),
                      dessous: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          Text(
                            !serviceNotifications.disponible
                                ? s.notifIndisponibles
                                : serviceNotifications.autorisees
                                    ? s.notifAutorisees
                                    : s.notifNonAutorisees,
                            style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
                          ),
                          if (serviceNotifications.disponible && !serviceNotifications.autorisees)
                            TextButton(
                              onPressed: localisation.ouvrirReglagesAppli,
                              child: Text(s.localisationOuvrirReglages),
                            ),
                        ],
                      ),
                    ),
                    const Divider(),
                    _Ligne(
                      titre: s.reglagesTelechargements,
                      fin: const Icone(Icones.chevronRight, size: 16),
                      auToucher: () => context.push('/profil/reglages/telechargements'),
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: Text(s.reglagesContrasteEleve),
                      subtitle: contrasteSysteme
                          ? Text(
                              s.reglagesContrasteSysteme,
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: couleurs.texteSecondaire),
                            )
                          : null,
                      value: reglages.contrasteEleve || contrasteSysteme,
                      onChanged: contrasteSysteme ? null : reglages.changerContrasteEleve,
                    ),
                    const Divider(),
                    _Ligne(
                      titre: s.reglagesLecteurEcran,
                      fin: Text(
                        lecteurActif ? s.reglagesLecteurDetecte : s.reglagesLecteurNonDetecte,
                        style: styleValeur,
                      ),
                      auToucher: () => showDialog<void>(
                        context: context,
                        builder: (contexteDialogue) => AlertDialog(
                          title: Text(s.reglagesLecteurEcran),
                          content: Text(s.reglagesLecteurExplication),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(contexteDialogue).pop(),
                              child: Text(s.fermer),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                child: Text(
                  s.priereCalendrier,
                  style: theme.textTheme.titleSmall?.copyWith(color: couleurs.texteSecondaire),
                ),
              ),
              const CarteCalendrierHegirien(),
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                  title: Text(
                    s.reglagesAPropos,
                    style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    s.reglagesAProposSousTitre,
                    style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
                  ),
                  trailing: const Icone(Icones.chevronRight, size: 16),
                  onTap: () => showLicensePage(context: context, applicationName: s.nomApp),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _libelleTheme(ChoixTheme choix, S s) => switch (choix) {
        ChoixTheme.systeme => s.themeSysteme,
        ChoixTheme.clair => s.themeClair,
        ChoixTheme.sombre => s.themeSombre,
        ChoixTheme.lecture => s.themeLecture,
      };

  void _choisirTheme(BuildContext context) {
    final s = S.of(context);
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (contexteFeuille) {
        final theme = Theme.of(contexteFeuille);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.reglagesTheme,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              for (final choix in ChoixTheme.values)
                ListTile(
                  title: Text(_libelleTheme(choix, s)),
                  selected: reglages.theme == choix,
                  selectedColor: theme.colorScheme.primary,
                  trailing: reglages.theme == choix
                      ? Icone(Icones.check, size: 20, color: theme.colorScheme.primary)
                      : null,
                  onTap: () {
                    reglages.changerTheme(choix);
                    Navigator.of(contexteFeuille).pop();
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }
}

/// « FR · EN · AR » : trois pastilles, cibles de 48 dp.
class _ChoixLangue extends StatelessWidget {
  const _ChoixLangue();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final langues = [
      ('fr', 'FR', s.langueFrancais),
      ('en', 'EN', s.langueAnglais),
      ('ar', 'AR', s.langueArabe),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (code, abreviation, nom) in langues)
          _Pastille(
            texte: abreviation,
            libelle: nom,
            actif: reglages.langue == code,
            auToucher: () => reglages.changerLangue(code),
          ),
      ],
    );
  }
}

/// « A A A » : trois tailles croissantes.
class _ChoixTaille extends StatelessWidget {
  const _ChoixTaille();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final libelles = [s.reglagesTailleNormal, s.reglagesTailleGrand, s.reglagesTailleTresGrand];
    const tailles = [13.0, 16.0, 19.0];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < DepotReglages.echellesTexte.length; i++)
          _Pastille(
            texte: 'A',
            libelle: libelles[i],
            taille: tailles[i],
            actif: reglages.echelleTexte == DepotReglages.echellesTexte[i],
            auToucher: () => reglages.changerEchelleTexte(DepotReglages.echellesTexte[i]),
          ),
      ],
    );
  }
}

class _Pastille extends StatelessWidget {
  const _Pastille({
    required this.texte,
    required this.libelle,
    required this.actif,
    required this.auToucher,
    this.taille = 12,
  });

  final String texte;
  final String libelle;
  final bool actif;
  final VoidCallback auToucher;
  final double taille;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      selected: actif,
      label: libelle,
      excludeSemantics: true,
      child: InkResponse(
        onTap: auToucher,
        radius: 24,
        child: SizedBox(
          width: 44,
          height: 48,
          child: Center(
            child: Container(
              constraints: const BoxConstraints(minWidth: 36, minHeight: 30),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: actif ? theme.colorScheme.primary : null,
                borderRadius: BorderRadius.circular(99),
                border: actif ? null : Border.all(color: theme.colorScheme.outline),
              ),
              child: Text(
                texte,
                // La taille des « A » montre les trois pas : elle ne suit pas le réglage.
                textScaler: TextScaler.noScaling,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontSize: taille,
                  fontWeight: FontWeight.w700,
                  color: actif ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Ligne de la maquette : titre à gauche, valeur à droite ; la valeur passe
/// sous le titre si le texte agrandi ne laisse plus la place.
class _Ligne extends StatelessWidget {
  const _Ligne({required this.titre, this.fin, this.dessous, this.auToucher});

  final String titre;
  final Widget? fin;
  final Widget? dessous;
  final VoidCallback? auToucher;

  @override
  Widget build(BuildContext context) {
    final fin = this.fin;
    final dessous = this.dessous;
    return InkWell(
      onTap: auToucher,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 4,
                children: [
                  Text(titre, style: Theme.of(context).textTheme.bodyLarge),
                  ?fin,
                ],
              ),
              if (dessous != null) ...[const SizedBox(height: 2), dessous],
            ],
          ),
        ),
      ),
    );
  }
}
