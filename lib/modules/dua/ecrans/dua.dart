import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/ui/ligne_carte.dart';

/// Onglet Du'a : Tasbih actif, invocations à venir (seul « bientôt » prévu).
class EcranDua extends StatelessWidget {
  const EcranDua({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final secondaire = theme.textTheme.bodySmall?.copyWith(
      color: couleurs.texteSecondaire,
    );

    return Scaffold(
      appBar: AppBar(title: Text(s.navDua)),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        children: [
          Card(
            child: Column(
              children: [
                LigneCarte(
                  titre: s.duaTasbih,
                  dessous: Text(s.duaTasbihDetail, style: secondaire),
                  fin: const Icone(Icones.chevronRight, size: 16),
                  auToucher: () => context.go('/dua/tasbih'),
                ),
                const Divider(),
                LigneCarte(
                  titre: s.duaInvocations,
                  couleurTitre: couleurs.texteSecondaire,
                  dessous: Text(s.bientotDisponible, style: secondaire),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
