import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';

/// Plein écran : pour un onglet ou écran entier pas encore implémenté.
class EtatBientotDisponible extends StatelessWidget {
  const EtatBientotDisponible({
    super.key,
    required this.icone,
    required this.titre,
    this.sousTitre,
    this.action,
  });

  final Icones icone;
  final String titre;
  final String? sousTitre;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icone(icone, size: 64, color: couleurs.gold),
            const SizedBox(height: 16),
            Text(
              titre,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            if (sousTitre != null) ...[
              const SizedBox(height: 8),
              Text(
                sousTitre!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: couleurs.texteSecondaire,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: 24),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Carte compacte : pour un emplacement dans un écran (hadith, reprendre…).
class CarteBientotDisponible extends StatelessWidget {
  const CarteBientotDisponible({
    super.key,
    required this.titre,
    this.sousTitre,
  });

  final String titre;
  final String? sousTitre;

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final s = S.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: couleurs.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          if (sousTitre != null) ...[
            const SizedBox(height: 4),
            Text(
              sousTitre!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
            ),
          ],
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: couleurs.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              s.bientotDisponible,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: couleurs.texteOr,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
