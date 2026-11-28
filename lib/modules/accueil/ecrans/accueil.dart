import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/etat_bientot_disponible.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  ResultatHoraires? _horaires;
  Timer? _minuteur;

  @override
  void initState() {
    super.initState();
    localisation.addListener(_surChangementPosition);
    _calculerHoraires();
    _demarrerMinuteur();
  }

  @override
  void dispose() {
    localisation.removeListener(_surChangementPosition);
    _minuteur?.cancel();
    super.dispose();
  }

  void _surChangementPosition() {
    _calculerHoraires();
  }

  void _calculerHoraires() {
    final pos = localisation.position;
    if (pos == null) return;
    setState(() {
      _horaires = calculPriere.calculer(
        latitude: pos.latitude,
        longitude: pos.longitude,
        date: DateTime.now(),
      );
    });
  }

  void _demarrerMinuteur() {
    final maintenant = DateTime.now();
    final prochaineMinute = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day,
      maintenant.hour,
      maintenant.minute + 1,
    );
    final delai = prochaineMinute.difference(maintenant);

    _minuteur = Timer(delai, () {
      _calculerHoraires();
      _minuteur = Timer.periodic(const Duration(minutes: 1), (_) {
        _calculerHoraires();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: localisation,
          builder: (context, _) {
            if (!localisation.disponible && !localisation.chargement) {
              localisation.localiserAuto();
            }

            return ListView(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
              children: [
                _Entete(s: s, couleurs: couleurs, theme: theme),
                const SizedBox(height: 12),
                _CarteHero(
                  horaires: _horaires,
                  s: s,
                  couleurs: couleurs,
                  theme: theme,
                  auToucher: () => context.go('/priere'),
                ),
                const SizedBox(height: 12),
                _GrilleRaccourcis(s: s, couleurs: couleurs, theme: theme),
                const SizedBox(height: 12),
                CarteBientotDisponible(
                  titre: s.accueilHadithDuJour,
                  sousTitre: 'Bukhârî & Muslim',
                ),
                const SizedBox(height: 8),
                CarteBientotDisponible(
                  titre: '${s.accueilReprendre} : La purification',
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Entete extends StatelessWidget {
  const _Entete({required this.s, required this.couleurs, required this.theme});

  final S s;
  final CouleursManarat couleurs;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            s.accueilSalutation,
            style: theme.textTheme.titleMedium,
          ),
        ),
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            onPressed: () {
              // TODO(Step 2) : route /profil
            },
            icon: CircleAvatar(
              radius: 20,
              backgroundColor: couleurs.surfaceHaut,
              child: Icone(Icones.navHome, size: 20, color: couleurs.texteSecondaire),
            ),
            tooltip: s.profil,
          ),
        ),
      ],
    );
  }
}

class _CarteHero extends StatelessWidget {
  const _CarteHero({
    required this.horaires,
    required this.s,
    required this.couleurs,
    required this.theme,
    required this.auToucher,
  });

  final ResultatHoraires? horaires;
  final S s;
  final CouleursManarat couleurs;
  final ThemeData theme;
  final VoidCallback auToucher;

  String _nomPriere(String cle) {
    switch (cle) {
      case 'fajr': return s.priereFajr;
      case 'dhuhr': return s.priereDhuhr;
      case 'asr': return s.priereAsr;
      case 'maghrib': return s.priereMaghrib;
      case 'isha': return s.priereIsha;
      default: return cle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final maintenant = DateTime.now();
    final prochaine = horaires?.prochainePriere(maintenant);

    final heureTexte = prochaine != null
        ? '${prochaine.heure.hour.toString().padLeft(2, '0')}:${prochaine.heure.minute.toString().padLeft(2, '0')}'
        : '--:--';

    final nomTexte = prochaine != null ? _nomPriere(prochaine.cle) : '';

    String compteARebours = '';
    if (prochaine != null) {
      final diff = prochaine.heure.difference(maintenant);
      final heures = diff.inHours;
      final minutes = diff.inMinutes.remainder(60).abs();
      if (heures > 0) {
        compteARebours = s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'));
      } else {
        compteARebours = s.priereCompteAReboursM(minutes.clamp(1, 59));
      }
    }

    return GestureDetector(
      onTap: auToucher,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: couleurs.gradientHero,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.accueilProchainePriere,
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.surGradientHero.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$nomTexte · $heureTexte',
              style: TextStyle(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w700,
                fontSize: 22,
                color: couleurs.surGradientHero,
              ),
            ),
            const SizedBox(height: 4),
            if (compteARebours.isNotEmpty)
              Text(
                'dans $compteARebours',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.surGradientHero.withValues(alpha: 0.8),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GrilleRaccourcis extends StatelessWidget {
  const _GrilleRaccourcis({required this.s, required this.couleurs, required this.theme});

  final S s;
  final CouleursManarat couleurs;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final raccourcis = [
      _DonneesRaccourci(Icones.navQuran, s.navCoran, () => context.go('/coran')),
      _DonneesRaccourci(Icones.tasbih, 'Tasbih', () => context.go('/dua')),
      _DonneesRaccourci(Icones.qibla, s.priereQibla, () => context.go('/priere')),
      _DonneesRaccourci(Icones.dua, s.navDua, () => context.go('/dua')),
      _DonneesRaccourci(Icones.courses, s.apprendreCours, () => context.go('/apprendre')),
      _DonneesRaccourci(Icones.discover, s.apprendreDecouvrir, () {}),
    ];

    return GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 6,
      crossAxisSpacing: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: raccourcis.map((r) => _TuileRaccourci(donnees: r, couleurs: couleurs, theme: theme)).toList(),
    );
  }
}

class _DonneesRaccourci {
  final Icones icone;
  final String libelle;
  final VoidCallback auToucher;

  const _DonneesRaccourci(this.icone, this.libelle, this.auToucher);
}

class _TuileRaccourci extends StatelessWidget {
  const _TuileRaccourci({required this.donnees, required this.couleurs, required this.theme});

  final _DonneesRaccourci donnees;
  final CouleursManarat couleurs;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: couleurs.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: donnees.auToucher,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icone(donnees.icone, size: 24),
            const SizedBox(height: 6),
            Text(
              donnees.libelle,
              style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
