import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

class VueHoraires extends StatefulWidget {
  const VueHoraires({super.key});

  @override
  State<VueHoraires> createState() => _VueHorairesState();
}

class _VueHorairesState extends State<VueHoraires> {
  ResultatHoraires? _horaires;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    localisation.addListener(_recalculer);
    reglages.addListener(_recalculer);
    _recalculer();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    localisation.removeListener(_recalculer);
    reglages.removeListener(_recalculer);
    _timer.cancel();
    super.dispose();
  }

  void _recalculer() {
    final pos = localisation.position;
    if (pos == null) return;
    setState(() {
      _horaires = calculPriere.calculer(
        latitude: pos.latitude,
        longitude: pos.longitude,
        date: DateTime.now(),
        methode: reglages.methodeCalcul,
        ecoleAsr: reglages.ecoleAsr,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final prochaine = _horaires?.prochainePriere(DateTime.now());

    return ListenableBuilder(
      listenable: localisation,
      builder: (context, _) {
        if (!localisation.disponible && !localisation.chargement) {
          localisation.localiserAuto();
        }

        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            _CarteCompteARebours(
              horaires: _horaires,
              prochaine: prochaine,
              s: s,
              couleurs: couleurs,
              theme: theme,
              auToucher: () => context.push('/priere/calendrier'),
            ),
            const SizedBox(height: 16),
            _ListeHoraires(
              horaires: _horaires,
              prochaine: prochaine,
              s: s,
              theme: theme,
              couleurs: couleurs,
            ),
            const SizedBox(height: 8),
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
    required this.horaires,
    required this.prochaine,
    required this.s,
    required this.couleurs,
    required this.theme,
    required this.auToucher,
  });

  final ResultatHoraires? horaires;
  final HorairePriere? prochaine;
  final S s;
  final CouleursManarat couleurs;
  final ThemeData theme;
  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    if (prochaine == null) {
      return GestureDetector(
        onTap: auToucher,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          decoration: BoxDecoration(
            gradient: couleurs.gradientHero,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              s.priereToutesPassees,
              style: theme.textTheme.titleMedium?.copyWith(
                color: couleurs.surGradientHero,
              ),
            ),
          ),
        ),
      );
    }

    final maintenant = DateTime.now();
    final diff = prochaine!.heure.difference(maintenant);
    final heures = diff.inHours;
    final minutes = diff.inMinutes.remainder(60).abs();
    final compteARebours = heures > 0
        ? s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'))
        : s.priereCompteAReboursM(minutes.clamp(1, 59));

    return GestureDetector(
      onTap: auToucher,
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
            Text(
              s.priereProchaineDans(_nomPriere(s, prochaine!.cle)),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: couleurs.surGradientHero.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              compteARebours,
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
                  _formaterHeure(prochaine!.heure),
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
          ],
        ),
      ),
    );
  }
}

class _ListeHoraires extends StatelessWidget {
  const _ListeHoraires({
    required this.horaires,
    required this.prochaine,
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final ResultatHoraires? horaires;
  final HorairePriere? prochaine;
  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    if (horaires == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: CircularProgressIndicator(color: theme.colorScheme.primary),
          ),
        ),
      );
    }

    final maintenant = DateTime.now();

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: horaires!.toutesAvecChourouq.map((entree) {
            final estChourouq = entree.cle == 'chourouq';
            final estProchaine = prochaine?.cle == entree.cle;
            final estPassee =
                entree.heure.isBefore(maintenant) && !estProchaine;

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
                      fontWeight:
                          estProchaine ? FontWeight.w700 : FontWeight.w400,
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
