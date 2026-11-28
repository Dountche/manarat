import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    final service = CalculPriere();
    final maintenant = DateTime.now();
    // TODO(Step 1) : remplacer par le service Localisation
    final horaires = service.calculer(
      latitude: 5.3600,
      longitude: -4.0083,
      date: maintenant,
    );
    final prochaine = horaires.prochainePriere(maintenant);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          children: [
            _construireEntete(s, theme, couleurs),
            const SizedBox(height: 20),
            _construireCartePriere(s, theme, couleurs, prochaine, maintenant, service),
            const SizedBox(height: 20),
            _construireGrilleRaccourcis(s, theme, couleurs, context),
            const SizedBox(height: 20),
            _construireCarteHadith(s, theme, couleurs),
          ],
        ),
      ),
    );
  }

  Widget _construireEntete(S s, ThemeData theme, CouleursManarat couleurs) {
    return Row(
      children: [
        Expanded(
          child: Text(
            s.accueilSalutation,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        CircleAvatar(
          radius: 20,
          backgroundColor: couleurs.surfaceHaut,
          child: Icone(Icones.user, size: 20,
              color: couleurs.texteSecondaire),
        ),
      ],
    );
  }

  Widget _construireCartePriere(
    S s,
    ThemeData theme,
    CouleursManarat couleurs,
    HorairePriere? prochaine,
    DateTime maintenant,
    CalculPriere service,
  ) {
    String libelle;
    String heureStr;
    String compteARebours;

    if (prochaine != null) {
      final diff = prochaine.heure.difference(maintenant);
      final heures = diff.inHours;
      final minutes = diff.inMinutes.remainder(60);
      libelle = _libellePriere(s, prochaine.cle);
      heureStr =
          '${prochaine.heure.hour.toString().padLeft(2, '0')}:${prochaine.heure.minute.toString().padLeft(2, '0')}';
      compteARebours = heures > 0
          ? s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'))
          : s.priereCompteAReboursM(minutes);
    } else {
      final demain = maintenant.add(const Duration(days: 1));
      // TODO(Step 1) : remplacer par le service Localisation
      final horairesDemain = service.calculer(
        latitude: 5.3600,
        longitude: -4.0083,
        date: demain,
      );
      final fajr = horairesDemain.obligatoires.first;
      libelle = _libellePriere(s, fajr.cle);
      heureStr =
          '${fajr.heure.hour.toString().padLeft(2, '0')}:${fajr.heure.minute.toString().padLeft(2, '0')}';
      final diff = fajr.heure.difference(maintenant);
      final heures = diff.inHours;
      final minutes = diff.inMinutes.remainder(60);
      compteARebours = heures > 0
          ? s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'))
          : s.priereCompteAReboursM(minutes);
    }

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              s.accueilProchainePriere,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$libelle · $heureStr',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              compteARebours,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construireGrilleRaccourcis(
    S s,
    ThemeData theme,
    CouleursManarat couleurs,
    BuildContext context,
  ) {
    final raccourcis = [
      _Raccourci(Icones.mushaf, s.navCoran, () => _allerOnglet(context, 1)),
      _Raccourci(Icones.tasbih, s.duaTasbih, () => _allerOnglet(context, 3)),
      _Raccourci(Icones.qibla, s.priereQibla, () => _allerOnglet(context, 2)),
      _Raccourci(Icones.dua, s.navDua, () => _allerOnglet(context, 3)),
      _Raccourci(Icones.courses, s.apprendreCours, () => _allerOnglet(context, 4)),
      _Raccourci(Icones.discover, s.apprendreDecouvrir, () => _allerOnglet(context, 4)),
    ];

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: raccourcis.map((rc) {
        return InkWell(
          onTap: rc.auToucher,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: couleurs.surfaceHaut,
                width: 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icone(rc.icone, size: 28, color: theme.colorScheme.primary),
                const SizedBox(height: 8),
                Text(
                  rc.libelle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _construireCarteHadith(S s, ThemeData theme, CouleursManarat couleurs) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icone(Icones.mushaf, size: 18, color: couleurs.gold),
                const SizedBox(width: 8),
                Text(
                  s.accueilHadithDuJour,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Le Prophète ﷺ a dit :',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '« Les actes ne valent que par les intentions, et chaque '
              'homme n\'aura que ce qu\'il a eu réellement l\'intention '
              'de faire. »',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Rapporté par Al-Bukhârî & Muslim — Livre des Révélations, '
              'hadith n°1',
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.texteSecondaire,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _allerOnglet(BuildContext context, int index) {
    final shell = StatefulNavigationShell.maybeOf(context);
    shell?.goBranch(index);
  }

  String _libellePriere(S s, String cle) {
    switch (cle) {
      case 'fajr':
        return s.priereFajr;
      case 'dhuhr':
        return s.priereDhuhr;
      case 'asr':
        return s.priereAsr;
      case 'maghrib':
        return s.priereMaghrib;
      case 'isha':
        return s.priereIsha;
      default:
        return cle;
    }
  }
}

class _Raccourci {
  final Icones icone;
  final String libelle;
  final VoidCallback auToucher;

  const _Raccourci(this.icone, this.libelle, this.auToucher);
}
