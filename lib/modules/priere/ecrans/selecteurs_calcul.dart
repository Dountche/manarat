import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';

Future<void> choisirMethodeCalcul(BuildContext context) {
  final s = S.of(context);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (contexteFeuille) {
      final theme = Theme.of(contexteFeuille);
      return DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (_, controleurDefilement) {
          return Column(
            children: [
              _Titre(texte: s.priereMethodeCalcul),
              Expanded(
                child: ListView(
                  controller: controleurDefilement,
                  children: [
                    for (final methode in MethodeCalcul.values)
                      _Option(
                        libelle: nomMethode(s, methode),
                        selectionnee: reglages.methodeCalcul == methode,
                        couleur: theme.colorScheme.primary,
                        auToucher: () {
                          reglages.changerMethodeCalcul(methode);
                          Navigator.of(contexteFeuille).pop();
                        },
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

Future<void> choisirEcoleAsr(BuildContext context) {
  final s = S.of(context);
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (contexteFeuille) {
      final theme = Theme.of(contexteFeuille);
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Titre(texte: s.priereEcoleAsr),
            _Option(
              libelle: s.priereEcoleStandardDetail,
              selectionnee: reglages.ecoleAsr == EcoleAsr.standard,
              couleur: theme.colorScheme.primary,
              auToucher: () {
                reglages.changerEcoleAsr(EcoleAsr.standard);
                Navigator.of(contexteFeuille).pop();
              },
            ),
            _Option(
              libelle: s.priereEcoleHanafi,
              selectionnee: reglages.ecoleAsr == EcoleAsr.hanafi,
              couleur: theme.colorScheme.primary,
              auToucher: () {
                reglages.changerEcoleAsr(EcoleAsr.hanafi);
                Navigator.of(contexteFeuille).pop();
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}

class _Titre extends StatelessWidget {
  const _Titre({required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        texte,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.libelle,
    required this.selectionnee,
    required this.couleur,
    required this.auToucher,
  });

  final String libelle;
  final bool selectionnee;
  final Color couleur;
  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(libelle),
      selected: selectionnee,
      selectedColor: couleur,
      trailing: selectionnee ? Icone(Icones.check, size: 20, color: couleur) : null,
      onTap: auToucher,
    );
  }
}
