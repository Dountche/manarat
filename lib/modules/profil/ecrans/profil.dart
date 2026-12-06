import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranProfil extends StatelessWidget {
  const EcranProfil({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final theme = Theme.of(context);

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
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
        children: [
          // ---------- entête invité
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: couleurs.gradientHero,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: couleurs.surGradientHero.withValues(alpha: 0.3),
                  child: Icone(Icones.user, size: 28, color: couleurs.surGradientHero),
                ),
                const SizedBox(height: 8),
                Text(
                  s.profilInvite,
                  style: TextStyle(
                    fontFamily: 'Fraunces',
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: couleurs.surGradientHero,
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: couleurs.surGradientHero.withValues(alpha: 0.5)),
                    foregroundColor: couleurs.surGradientHero,
                  ),
                  child: Text(s.profilCreerCompte),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ---------- navigation
          _Tuile(
            icone: Icones.checkCircle,
            titre: s.profilSuivi,
            auToucher: () => context.push('/profil/suivi'),
          ),
          _Tuile(
            icone: Icones.navQuran,
            titre: s.profilPlanLecture,
            auToucher: () => context.push('/profil/plan-lecture'),
          ),
          _Tuile(
            icone: Icones.settings,
            titre: s.reglages,
            auToucher: () => context.push('/profil/reglages'),
          ),

          const SizedBox(height: 12),

          // ---------- données
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icone(Icones.download, size: 20),
                  title: Text(s.profilExporterDonnees, style: theme.textTheme.bodyMedium),
                  trailing: const Icone(Icones.chevronRight, size: 16),
                  onTap: () {},
                ),
                const Divider(),
                ListTile(
                  leading: Icone(Icones.close, size: 20, color: couleurs.terracotta),
                  title: Text(
                    s.profilEffacerDonnees,
                    style: theme.textTheme.bodyMedium?.copyWith(color: couleurs.terracotta),
                  ),
                  trailing: Icone(Icones.chevronRight, size: 16, color: couleurs.terracotta),
                  onTap: () => _confirmerEffacement(context, s, couleurs),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _confirmerEffacement(BuildContext context, S s, CouleursManarat couleurs) async {
  final confirme = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(s.profilEffacerDonnees),
      content: Text(s.profilEffacerConfirmation),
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

  if (confirme == true && context.mounted) {
    await depotSuivi.effacerToutesDonnees();
    await reglages.charger();
    localisation.reinitialiser();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.profilEffacerDonnees)),
      );
    }
  }
}

class _Tuile extends StatelessWidget {
  const _Tuile({required this.icone, required this.titre, required this.auToucher});

  final Icones icone;
  final String titre;
  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        leading: Icone(icone, size: 20),
        title: Text(titre, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        trailing: const Icone(Icones.chevronRight, size: 16),
        onTap: auToucher,
      ),
    );
  }
}
