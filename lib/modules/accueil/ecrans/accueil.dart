import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/etat_bientot_disponible.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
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
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([serviceHoraires, localisation]),
          builder: (context, _) {
            return ListView(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
              children: [
                _Entete(s: s, couleurs: couleurs, theme: theme),
                const SizedBox(height: 12),
                _CarteHero(s: s, couleurs: couleurs, theme: theme),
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
            onPressed: () => context.push('/profil'),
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

    final heureTexte = prochaine != null
        ? '${prochaine.heure.hour.toString().padLeft(2, '0')}:${prochaine.heure.minute.toString().padLeft(2, '0')}'
        : '--:--';

    final nomTexte = prochaine != null ? _nomPriere(s, prochaine.cle) : '';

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

    return GestureDetector(
      onTap: () => context.go('/priere'),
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
            if (texteCompteARebours.isNotEmpty)
              Text(
                'dans $texteCompteARebours',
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
      _DonneesRaccourci(Icones.qibla, s.priereQibla, () => context.push('/qibla')),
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
