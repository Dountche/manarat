import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/accueil/ecrans/localisation_ui.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/ecrans/cadran_qibla.dart';
import 'package:manarat/modules/priere/ecrans/selecteurs_calcul.dart';
import 'package:manarat/modules/priere/services/boussole.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/priere/services/suivi_boussole.dart';

/// Chaque carte s'abonne elle-même aux services qu'elle lit : un widget
/// `const` renvoyé par un builder parent ne serait jamais reconstruit.
class VueHoraires extends StatelessWidget {
  const VueHoraires({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: localisation,
      builder: (context, _) {
        final sansPosition = localisation.position == null;
        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            const _CarteCompteARebours(),
            const SizedBox(height: 16),
            if (sansPosition)
              const Card(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 20, 20, 8),
                  child: ContenuLocalisation(),
                ),
              )
            else
              const BandeauLocalisation(),
            const _ListeHoraires(),
            const SizedBox(height: 8),
            const _LigneLieu(),
            const SizedBox(height: 24),
            const _SectionQibla(),
            const SizedBox(height: 24),
            const _CarteReglages(),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }
}

class _CarteCompteARebours extends StatelessWidget {
  const _CarteCompteARebours();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([serviceHoraires, localisation, reglages]),
    builder: (context, _) => _contenu(context),
  );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final surPrimaire = theme.colorScheme.onPrimary;
    final prochaine = serviceHoraires.prochaine;
    final compteARebours = serviceHoraires.compteARebours;
    final maintenant = serviceHoraires.horloge();
    final dateHijri = dateHegirienne(
      maintenant,
      changeAuMaghrib: reglages.dateChangeMaghrib,
      maghrib: serviceHoraires.horaires?.maghrib,
    );
    final ligneDates =
        '${formaterDateGregorienne(s, maintenant)}\n${formaterDateHegirienne(s, dateHijri)}';

    return Card(
      color: theme.colorScheme.primary,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // La date mène au calendrier hégirien de l'onglet Suivi.
        onTap: () => DefaultTabController.maybeOf(context)?.animateTo(1),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Column(
            children: [
              if (prochaine != null && compteARebours != null) ...[
                Text(
                  s.priereProchaineDans(nomPriere(s, prochaine.cle)),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: surPrimaire.withAlpha(200),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  formaterCompteARebours(s, compteARebours),
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: surPrimaire,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ] else if (localisation.chargement)
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: surPrimaire,
                  ),
                )
              else
                Text(
                  s.localisationRequiseHoraires,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: surPrimaire,
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                ligneDates,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: surPrimaire.withAlpha(190),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListeHoraires extends StatelessWidget {
  const _ListeHoraires();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: serviceHoraires,
    builder: (context, _) => _contenu(context),
  );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final horaires = serviceHoraires.horaires;
    final prochaine = serviceHoraires.prochaine;
    final maintenant = serviceHoraires.horloge();

    final lignes = horaires == null
        ? [for (final cle in clesPrieres) (cle, '--:--', false, false)]
        : [
            for (final entree in horaires.obligatoires)
              (
                entree.cle,
                formaterHeure(entree.heure),
                prochaine?.cle == entree.cle &&
                    _memeJour(prochaine!.heure, entree.heure),
                entree.heure.isBefore(maintenant),
              ),
          ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: [
            for (final (cle, heure, estProchaine, estPassee) in lignes)
              // Lu d'un bloc par le lecteur d'écran : « Fajr, 04:56 ».
              MergeSemantics(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                nomPriere(s, cle),
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: _couleur(
                                    theme,
                                    couleurs,
                                    horaires == null,
                                    estProchaine,
                                    estPassee && !estProchaine,
                                  ),
                                  fontWeight: estProchaine
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                ),
                              ),
                            ),
                            if (estProchaine) ...[
                              const SizedBox(width: 6),
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Text(
                        heure,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: _couleur(
                            theme,
                            couleurs,
                            horaires == null,
                            estProchaine,
                            estPassee && !estProchaine,
                          ),
                          fontWeight: estProchaine
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _couleur(
    ThemeData theme,
    CouleursManarat couleurs,
    bool sansDonnees,
    bool estProchaine,
    bool estPassee,
  ) {
    if (estProchaine) return theme.colorScheme.primary;
    if (sansDonnees || estPassee) return couleurs.texteSecondaire;
    return theme.colorScheme.onSurface;
  }

  bool _memeJour(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _LigneLieu extends StatelessWidget {
  const _LigneLieu();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: localisation,
    builder: (context, _) => _contenu(context),
  );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final position = localisation.position;
    final texte = position == null
        ? s.localisationNonDefinie
        : '${libelleLieu(s, position, localisation.lieu)} · ${_libelleMode(s)}';

    return InkWell(
      onTap: () => ouvrirChoixLieu(context),
      borderRadius: BorderRadius.circular(8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 4),
          child: Row(
            children: [
              Icone(Icones.location, size: 16, color: couleurs.texteSecondaire),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  texte,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
                ),
              ),
              if (localisation.chargement && position != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: couleurs.texteSecondaire,
                    ),
                  ),
                ),
              Text(
                s.localisationChanger,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _libelleMode(S s) {
  if (localisation.mode == ModeLocalisation.manuel) {
    return s.localisationModeManuel;
  }
  return localisation.precisionReduite
      ? s.localisationModeApproximatif
      : s.localisationModeAuto;
}

/// Cadran vivant, comme sur l'écran Qibla. Le capteur ne tourne que si la
/// carte est à l'écran : onglet caché, écran par-dessus ou appli en
/// arrière-plan coupent la lecture (TickerMode).
class _SectionQibla extends StatefulWidget {
  const _SectionQibla();

  @override
  State<_SectionQibla> createState() => _SectionQiblaState();
}

class _SectionQiblaState extends State<_SectionQibla> {
  final _boussole = SuiviBoussole();
  final _alignement = DetecteurAlignement();
  ValueListenable<TickerModeData>? _visible;

  @override
  void initState() {
    super.initState();
    localisation.addListener(_mettreAJourActivation);
    _boussole.addListener(_surCap);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.getValuesNotifier(context);
    if (!identical(visible, _visible)) {
      _visible?.removeListener(_mettreAJourActivation);
      _visible = visible..addListener(_mettreAJourActivation);
    }
    _mettreAJourActivation();
  }

  @override
  void dispose() {
    localisation.removeListener(_mettreAJourActivation);
    _visible?.removeListener(_mettreAJourActivation);
    _boussole.removeListener(_surCap);
    _boussole.dispose();
    super.dispose();
  }

  void _mettreAJourActivation() {
    final position = localisation.position;
    if (position != null && (_visible?.value.enabled ?? false)) {
      _boussole.definirPosition(position.latitude, position.longitude);
      _boussole.demarrer();
    } else {
      _boussole.arreter();
    }
  }

  void _surCap() {
    final cap = _boussole.cap;
    final direction = _directionQibla;
    if (_boussole.enDirect && cap != null && direction != null) {
      _alignement.mettreAJour(cap: cap, direction: direction);
    } else {
      _alignement.reinitialiser();
    }
  }

  double? get _directionQibla {
    final position = localisation.position;
    if (position == null) return null;
    return calculPriere.directionQibla(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([localisation, _boussole]),
    builder: (context, _) => _contenu(context),
  );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final direction = _directionQibla;
    final cap = _boussole.cap;
    final enDirect = _boussole.enDirect && cap != null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: direction == null ? null : () => context.push('/qibla'),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                s.priereQibla,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              if (direction == null) ...[
                Icone(
                  Icones.qibla,
                  size: 48,
                  color: couleurs.texteSecondaire.withAlpha(110),
                ),
                const SizedBox(height: 12),
                Text(
                  s.localisationRequiseQibla,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
                ),
              ] else ...[
                Semantics(
                  label: s.priereDirectionQibla(
                    direction.toStringAsFixed(0),
                    directionCardinale(s, direction),
                  ),
                  child: CadranQibla(
                    directionQibla: direction,
                    cap: enDirect ? cap : 0,
                    repereFixe: enDirect,
                    aligne: enDirect && _alignement.aligne,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  s.priereDirectionQibla(
                    direction.toStringAsFixed(0),
                    directionCardinale(s, direction),
                  ),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.qiblaDepuisNord,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.push('/qibla'),
                  icon: Icone(
                    Icones.qibla,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(s.qiblaOuvrirBoussole),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CarteReglages extends StatelessWidget {
  const _CarteReglages();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([reglages, serviceNotifications]),
    builder: (context, _) => _contenu(context),
  );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final styleValeur = theme.textTheme.bodyMedium?.copyWith(
      color: couleurs.texteSecondaire,
    );
    final statutNotifications = !serviceNotifications.disponible
        ? s.notifIndisponibles
        : !serviceNotifications.autorisees
        ? s.notifNonAutorisees
        : reglages.auMoinsUneNotifActive
        ? s.priereNotificationsActives
        : s.priereNotificationsDesactivees;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereMethodeCalcul),
              trailing: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 170),
                child: Text(
                  nomMethode(s, reglages.methodeCalcul),
                  textAlign: TextAlign.end,
                  style: styleValeur,
                ),
              ),
              onTap: () => choisirMethodeCalcul(context),
            ),
            Divider(color: couleurs.texteSecondaire.withAlpha(40), height: 1),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereEcoleAsr),
              trailing: Text(
                nomEcoleAsr(s, reglages.ecoleAsr),
                style: styleValeur,
              ),
              onTap: () => choisirEcoleAsr(context),
            ),
            Divider(color: couleurs.texteSecondaire.withAlpha(40), height: 1),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereReglagesAdhan),
              subtitle: Text(
                statutNotifications,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              trailing: Icone(
                Icones.chevronRight,
                size: 18,
                color: couleurs.texteSecondaire,
              ),
              onTap: () => context.push('/priere/reglages-adhan'),
            ),
          ],
        ),
      ),
    );
  }
}
