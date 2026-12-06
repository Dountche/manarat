import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranApprendre extends StatelessWidget {
  const EcranApprendre({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return Scaffold(
      appBar: AppBar(title: Text(s.navApprendre)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icone(Icones.navLearn, size: 64, color: couleurs.gold),
              const SizedBox(height: 16),
              Text(s.navApprendre, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                s.bientotDisponible,
                style: theme.textTheme.bodyMedium?.copyWith(color: couleurs.texteSecondaire),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
