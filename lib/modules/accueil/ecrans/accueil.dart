import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/accueil/ecrans/localisation_ui.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          children: [
            const _Entete(),
            const SizedBox(height: 20),
            const _CarteProchainePriere(),
            const SizedBox(height: 20),
            const _GrilleRaccourcis(),
            const SizedBox(height: 20),
            const _CarteHadith(),
          ],
        ),
      ),
    );
  }
}

class _Entete extends StatelessWidget {
  const _Entete();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Row(
      children: [
        Expanded(
          child: Text(
            s.accueilSalutation,
            style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        IconButton(
          onPressed: () => context.push('/profil'),
          tooltip: s.profil,
          icon: CircleAvatar(
            radius: 20,
            backgroundColor: couleurs.surfaceHaut,
            child: Icone(Icones.user, size: 20, color: couleurs.texteSecondaire),
          ),
        ),
      ],
    );
  }
}

class _CarteProchainePriere extends StatelessWidget {
  const _CarteProchainePriere();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([serviceHoraires, localisation]),
        builder: (context, _) => _contenu(context),
      );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final prochaine = serviceHoraires.prochaine;
    final compteARebours = serviceHoraires.compteARebours;
    final sansPosition = localisation.position == null;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: couleurs.gradientHero,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: sansPosition ? null : () => context.go('/priere'),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  s.accueilProchainePriere,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: couleurs.surGradientHero.withAlpha(200),
                  ),
                ),
                const SizedBox(height: 4),
                if (sansPosition)
                  const ContenuLocalisation(surGradient: true)
                else if (prochaine != null && compteARebours != null) ...[
                  Text(
                    '${nomPriere(s, prochaine.cle)} · ${formaterHeure(prochaine.heure)}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: couleurs.surGradientHero,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formaterCompteARebours(s, compteARebours),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: couleurs.surGradientHero.withAlpha(200),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GrilleRaccourcis extends StatelessWidget {
  const _GrilleRaccourcis();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final raccourcis = [
      (Icones.mushaf, s.navCoran, null),
      (Icones.tasbih, s.duaTasbih, null),
      (Icones.qibla, s.priereQibla, () => context.push('/qibla')),
      (Icones.dua, s.navDua, null),
      (Icones.courses, s.apprendreCours, null),
      (Icones.discover, s.apprendreDecouvrir, null),
    ];

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        for (final (icone, libelle, action) in raccourcis)
          _TuileRaccourci(icone: icone, libelle: libelle, auToucher: action),
      ],
    );
  }
}

/// Sans action : l'écran n'est pas prêt, la tuile est désactivée et le dit.
class _TuileRaccourci extends StatelessWidget {
  const _TuileRaccourci({
    required this.icone,
    required this.libelle,
    required this.auToucher,
  });

  final Icones icone;
  final String libelle;
  final VoidCallback? auToucher;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final actif = auToucher != null;

    return Semantics(
      button: true,
      enabled: actif,
      label: actif ? libelle : '$libelle, ${s.bientotDisponible}',
      excludeSemantics: true,
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: couleurs.surfaceHaut),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: auToucher,
          child: Opacity(
            opacity: actif ? 1 : 0.5,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icone(icone, size: 28, color: theme.colorScheme.primary),
                  const SizedBox(height: 8),
                  Text(
                    libelle,
                    style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (!actif)
                    Text(
                      s.bientot,
                      style: theme.textTheme.labelSmall?.copyWith(color: couleurs.texteSecondaire),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CarteHadith extends StatelessWidget {
  const _CarteHadith();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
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
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              s.hadithNiyyahIntro,
              style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              s.hadithNiyyahTexte,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              s.hadithNiyyahSource,
              style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
            ),
          ],
        ),
      ),
    );
  }
}
