import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';

/// Réglages du calendrier hégirien, partagés par Réglages adhan et Paramètres.
class CarteCalendrierHegirien extends StatelessWidget {
  const CarteCalendrierHegirien({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: reglages,
        builder: (context, _) => _contenu(context),
      );

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final decalage = reglages.decalageRamadan;
    return Card(
      child: Column(
        children: [
          ListTile(
            title: Text(s.jeuneDecalageRamadan),
            subtitle: Text(
              decalage == 0
                  ? '±0'
                  : '${decalage > 0 ? '+' : ''}${s.jeuneDecalageJour(decalage)}',
              style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
            ),
            trailing: CompteurPasAPas(
              couleur: couleurs.texteSecondaire,
              style: theme.textTheme.bodyMedium,
              infobulleMoins: s.ajustementMoins,
              infobullePlus: s.ajustementPlus,
              auMoins: decalage > -1
                  ? () => reglages.changerDecalageRamadan(decalage - 1)
                  : null,
              auPlus: decalage < 1
                  ? () => reglages.changerDecalageRamadan(decalage + 1)
                  : null,
            ),
          ),
          const Divider(),
          SwitchListTile(
            title: Text(
              reglages.dateChangeMaghrib
                  ? s.calendrierChangeDateMaghrib
                  : s.calendrierChangeDateMinuit,
            ),
            value: reglages.dateChangeMaghrib,
            onChanged: reglages.changerDateChangeMaghrib,
          ),
        ],
      ),
    );
  }
}

/// Boutons − / + (cibles de 48 dp), avec la valeur entre les deux ou ailleurs.
class CompteurPasAPas extends StatelessWidget {
  const CompteurPasAPas({
    super.key,
    this.valeur,
    required this.couleur,
    required this.style,
    required this.infobulleMoins,
    required this.infobullePlus,
    required this.auMoins,
    required this.auPlus,
  });

  /// Null : la valeur est affichée ailleurs (sous-titre).
  final String? valeur;
  final Color couleur;
  final TextStyle? style;
  final String infobulleMoins;
  final String infobullePlus;
  final VoidCallback? auMoins;
  final VoidCallback? auPlus;

  @override
  Widget build(BuildContext context) {
    final texte = valeur;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: infobulleMoins,
          onPressed: auMoins,
          icon: Text('−', style: style?.copyWith(fontSize: 22, height: 1)),
        ),
        if (texte != null)
          SizedBox(
            width: 64,
            child: Text(
              texte,
              textAlign: TextAlign.center,
              style: style?.copyWith(color: couleur),
            ),
          ),
        IconButton(
          tooltip: infobullePlus,
          onPressed: auPlus,
          icon: Text('+', style: style?.copyWith(fontSize: 22, height: 1)),
        ),
      ],
    );
  }
}
