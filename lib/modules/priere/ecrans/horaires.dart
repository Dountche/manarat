import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:geolocator/geolocator.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:manarat/modules/priere/ecrans/calendrier_hegirien.dart';

class VueHoraires extends StatefulWidget {
  const VueHoraires({super.key});

  @override
  State<VueHoraires> createState() => _VueHorairesState();
}

class _VueHorairesState extends State<VueHoraires> {
  @override
  void initState() {
    super.initState();
    if (localisation.etat == EtatLocalisation.jamaisDemandee) {
      localisation.localiserAuto(reglages: reglages);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return ListenableBuilder(
      listenable: Listenable.merge([serviceHoraires, localisation]),
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            _CarteCompteARebours(s: s, couleurs: couleurs, theme: theme),
            const SizedBox(height: 16),
            _EtatLocalisationBandeau(s: s, theme: theme, couleurs: couleurs),
            _ListeHoraires(s: s, theme: theme, couleurs: couleurs),
            const SizedBox(height: 8),
            _LigneNotifications(s: s, theme: theme, couleurs: couleurs),
            const SizedBox(height: 4),
            _LigneLieu(
              s: s,
              theme: theme,
              couleurs: couleurs,
              auToucherReglages: () => context.push('/priere/reglages-adhan'),
            ),
          ],
        );
      },
    );
  }
}

class _CarteCompteARebours extends StatelessWidget {
  const _CarteCompteARebours({
    required this.s,
    required this.couleurs,
    required this.theme,
  });

  final S s;
  final CouleursManarat couleurs;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final prochaine = serviceHoraires.prochaine;
    final compteARebours = serviceHoraires.compteARebours;

    String texteCompteARebours = '';
    if (compteARebours != null) {
      final heures = compteARebours.inHours;
      final minutes = compteARebours.inMinutes.remainder(60).abs();
      if (heures > 0) {
        texteCompteARebours = s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'));
      } else {
        texteCompteARebours = s.priereCompteAReboursM(minutes.clamp(1, 59));
      }
    }

    final maintenant = DateTime.now();
    final hijri = HijriCalendar.fromDate(maintenant);
    final dateHijri = '${hijri.hDay} ${nomMoisHijri(hijri.hMonth)} ${hijri.hYear}';
    final dateGreg = '${maintenant.day}/${maintenant.month}/${maintenant.year}';

    return GestureDetector(
      onTap: () => context.push('/priere/calendrier'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: couleurs.gradientHero,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (prochaine != null) ...[
              Text(
                s.priereProchaineDans(_nomPriere(s, prochaine.cle)),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.surGradientHero.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                texteCompteARebours,
                style: const TextStyle(
                  fontFamily: 'Fraunces',
                  fontWeight: FontWeight.w700,
                  fontSize: 32,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    _formaterHeure(prochaine.heure),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: couleurs.surGradientHero.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icone(
                    Icones.calendarHijri,
                    size: 16,
                    color: couleurs.surGradientHero.withValues(alpha: 0.6),
                  ),
                ],
              ),
            ] else ...[
              if (localisation.chargement)
                Row(
                  children: [
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: couleurs.surGradientHero,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      s.priereLocalisationAuto,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: couleurs.surGradientHero,
                      ),
                    ),
                  ],
                )
              else
                Text(
                  s.priereLocalisationAuto,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: couleurs.surGradientHero,
                  ),
                ),
            ],
            const SizedBox(height: 8),
            Text(
              '$dateGreg · $dateHijri',
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.surGradientHero.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EtatLocalisationBandeau extends StatelessWidget {
  const _EtatLocalisationBandeau({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    final etat = localisation.etat;
    if (etat == EtatLocalisation.disponible ||
        etat == EtatLocalisation.jamaisDemandee) {
      return const SizedBox.shrink();
    }

    String message;
    IconData icone;
    VoidCallback action;

    switch (etat) {
      case EtatLocalisation.recherche:
        return const SizedBox.shrink();
      case EtatLocalisation.refusee:
        message = 'Permission de localisation refusée';
        icone = Icons.location_off;
        action = () => localisation.localiserAuto(reglages: reglages);
      case EtatLocalisation.refuseeDefinitivement:
        message = 'Localisation bloquée — ouvre les réglages';
        icone = Icons.settings;
        action = () => GeolocatorPlatform.instance.openAppSettings();
      case EtatLocalisation.gpsCoup:
        message = 'GPS désactivé — active-le dans les réglages rapides';
        icone = Icons.gps_off;
        action = () => GeolocatorPlatform.instance.openLocationSettings();
      case EtatLocalisation.echec:
        message = 'Échec de localisation';
        icone = Icons.error_outline;
        action = () => localisation.localiserAuto(reglages: reglages);
      default:
        return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: couleurs.terracotta.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: action,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(icone, size: 20, color: couleurs.terracotta),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: couleurs.terracotta,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: couleurs.terracotta),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ListeHoraires extends StatelessWidget {
  const _ListeHoraires({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    final horaires = serviceHoraires.horaires;
    if (horaires == null) {
      if (localisation.chargement) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: CircularProgressIndicator(color: theme.colorScheme.primary),
            ),
          ),
        );
      }
      return const SizedBox.shrink();
    }

    final prochaine = serviceHoraires.prochaine;
    final maintenant = serviceHoraires.horloge();

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: horaires.toutesAvecChourouq.map((entree) {
            final estChourouq = entree.cle == 'chourouq';
            final estProchaine = prochaine?.cle == entree.cle;
            final estPassee = entree.heure.isBefore(maintenant) && !estProchaine;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  if (!estChourouq)
                    _iconeParPriere(entree.cle, estProchaine, estPassee),
                  if (estChourouq) const SizedBox(width: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          estChourouq
                              ? s.priereChourouqNote
                              : _nomPriere(s, entree.cle),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: estChourouq
                                ? couleurs.texteSecondaire
                                : estProchaine
                                    ? theme.colorScheme.primary
                                    : estPassee
                                        ? couleurs.texteSecondaire
                                        : theme.colorScheme.onSurface,
                            fontWeight: estProchaine
                                ? FontWeight.w700
                                : FontWeight.w400,
                            fontStyle: estChourouq
                                ? FontStyle.italic
                                : FontStyle.normal,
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
                    _formaterHeure(entree.heure),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: estChourouq
                          ? couleurs.texteSecondaire
                          : estProchaine
                              ? theme.colorScheme.primary
                              : estPassee
                                  ? couleurs.texteSecondaire
                                  : theme.colorScheme.onSurface,
                      fontWeight: estProchaine ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _iconeParPriere(String cle, bool actif, bool passe) {
    final icone = switch (cle) {
      'fajr' => Icones.prayerFajr,
      'dhuhr' => Icones.prayerDhuhr,
      'asr' => Icones.prayerAsr,
      'maghrib' => Icones.prayerMaghrib,
      'isha' => Icones.prayerIsha,
      _ => Icones.navPrayer,
    };
    return Icone(
      icone,
      size: 20,
      color: actif
          ? theme.colorScheme.primary
          : passe
              ? couleurs.texteSecondaire
              : theme.colorScheme.onSurface.withValues(alpha: 0.7),
    );
  }
}

class _LigneNotifications extends StatelessWidget {
  const _LigneNotifications({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    final actives = reglages.auMoinsUneNotifActive;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Row(
        children: [
          Icone(Icones.bell, size: 16, color: couleurs.texteSecondaire),
          const SizedBox(width: 6),
          Text(
            actives
                ? s.priereNotificationsActives
                : s.priereNotificationsDesactivees,
            style: theme.textTheme.bodySmall?.copyWith(
              color: couleurs.texteSecondaire,
            ),
          ),
        ],
      ),
    );
  }
}

class _LigneLieu extends StatelessWidget {
  const _LigneLieu({
    required this.s,
    required this.theme,
    required this.couleurs,
    required this.auToucherReglages,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;
  final VoidCallback auToucherReglages;

  @override
  Widget build(BuildContext context) {
    final pos = localisation.position;
    final nomLieu = pos?.nomAffiche ?? '…';

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Row(
        children: [
          Icone(Icones.location, size: 16, color: couleurs.texteSecondaire),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              nomLieu,
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.texteSecondaire,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '·',
            style: theme.textTheme.bodySmall?.copyWith(
              color: couleurs.texteSecondaire,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: auToucherReglages,
            child: Text(
              s.priereReglages,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _nomPriere(S s, String cle) {
  return switch (cle) {
    'fajr' => s.priereFajr,
    'dhuhr' => s.priereDhuhr,
    'asr' => s.priereAsr,
    'maghrib' => s.priereMaghrib,
    'isha' => s.priereIsha,
    _ => cle,
  };
}

String _formaterHeure(DateTime heure) {
  return '${heure.hour.toString().padLeft(2, '0')}:${heure.minute.toString().padLeft(2, '0')}';
}

