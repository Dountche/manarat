import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/theme/theme.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranParametres extends StatelessWidget {
  const EcranParametres({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.reglages),
      ),
      body: ListenableBuilder(
        listenable: reglages,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
            children: [
              Card(
                child: Column(
                  children: [
                    // ---------- langue
                    ListTile(
                      title: Text(s.reglagesLangue, style: theme.textTheme.bodyMedium),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _PiluleLangue('FR', reglages.langue == 'fr', () => reglages.changerLangue('fr'), theme),
                          const SizedBox(width: 4),
                          _PiluleLangue('EN', reglages.langue == 'en', () => reglages.changerLangue('en'), theme),
                          const SizedBox(width: 4),
                          _PiluleLangue('AR', reglages.langue == 'ar', () => reglages.changerLangue('ar'), theme),
                        ],
                      ),
                    ),
                    const Divider(),

                    // ---------- thème
                    ListTile(
                      title: Text(s.reglagesTheme, style: theme.textTheme.bodyMedium),
                      trailing: Text(
                        _libelleTheme(reglages.theme, s),
                        style: theme.textTheme.bodyMedium?.copyWith(color: couleurs.texteSecondaire),
                      ),
                      onTap: () => _montrerChoixTheme(context, s),
                    ),
                    const Divider(),

                    // ---------- taille du texte
                    ListTile(
                      title: Text(s.reglagesTailleTexte, style: theme.textTheme.bodyMedium),
                      subtitle: Slider(
                        value: reglages.echelleTexte,
                        min: 0.8,
                        max: 1.4,
                        divisions: 6,
                        label: '${(reglages.echelleTexte * 100).round()}%',
                        onChanged: (v) => reglages.changerEchelleTexte(v),
                      ),
                    ),
                    const Divider(),

                    // ---------- notifications
                    ListTile(
                      title: Text(s.reglagesNotifications, style: theme.textTheme.bodyMedium),
                      trailing: const Icone(Icones.chevronRight, size: 16),
                      onTap: () {},
                    ),
                    const Divider(),

                    // ---------- contraste élevé
                    SwitchListTile(
                      title: Text(s.reglagesContrasteEleve, style: theme.textTheme.bodyMedium),
                      value: reglages.contrasteEleve,
                      onChanged: (v) => reglages.changerContrasteEleve(v),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ---------- à propos
              Card(
                child: ListTile(
                  title: Text(s.reglagesAPropos, style: theme.textTheme.bodyMedium),
                  subtitle: Text(
                    s.reglagesAProposSousTitre,
                    style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
                  ),
                  trailing: const Icone(Icones.chevronRight, size: 16),
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: s.nomApp,
                    applicationVersion: '1.0.0-alpha',
                    applicationLegalese: 'Open source · Gratuit · Sans pub',
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _libelleTheme(ChoixTheme choix, S s) {
    switch (choix) {
      case ChoixTheme.systeme:
        return s.themeSysteme;
      case ChoixTheme.clair:
        return s.themeClair;
      case ChoixTheme.sombre:
        return s.themeSombre;
      case ChoixTheme.lecture:
        return s.themeLecture;
    }
  }

  void _montrerChoixTheme(BuildContext context, S s) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Text(s.reglagesTheme, style: Theme.of(ctx).textTheme.titleMedium),
              const SizedBox(height: 8),
              for (final choix in ChoixTheme.values)
                ListTile(
                  title: Text(_libelleTheme(choix, s)),
                  trailing: reglages.theme == choix
                      ? Icone(Icones.check, size: 20, color: Theme.of(ctx).colorScheme.primary)
                      : null,
                  onTap: () {
                    reglages.changerTheme(choix);
                    Navigator.pop(ctx);
                  },
                ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }
}

class _PiluleLangue extends StatelessWidget {
  const _PiluleLangue(this.code, this.actif, this.auToucher, this.theme);

  final String code;
  final bool actif;
  final VoidCallback auToucher;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: auToucher,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: actif ? theme.colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(99),
          border: actif ? null : Border.all(color: theme.colorScheme.outline),
        ),
        child: Text(
          code,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: actif ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
