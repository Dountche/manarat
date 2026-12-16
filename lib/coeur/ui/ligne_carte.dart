import 'package:material_ui/material_ui.dart';

/// Ligne de la maquette : titre à gauche, valeur à droite ; la valeur passe
/// sous le titre si le texte agrandi ne laisse plus la place.
class LigneCarte extends StatelessWidget {
  const LigneCarte({
    super.key,
    required this.titre,
    this.fin,
    this.dessous,
    this.auToucher,
    this.couleurTitre,
  });

  final String titre;
  final Widget? fin;
  final Widget? dessous;
  final VoidCallback? auToucher;
  final Color? couleurTitre;

  @override
  Widget build(BuildContext context) {
    final fin = this.fin;
    final dessous = this.dessous;
    return InkWell(
      onTap: auToucher,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 4,
                children: [
                  Text(
                    titre,
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: couleurTitre),
                  ),
                  ?fin,
                ],
              ),
              if (dessous != null) ...[const SizedBox(height: 2), dessous],
            ],
          ),
        ),
      ),
    );
  }
}
