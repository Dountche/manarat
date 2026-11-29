import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranSuivi extends StatefulWidget {
  const EcranSuivi({super.key});

  @override
  State<EcranSuivi> createState() => _EcranSuiviState();
}

class _EcranSuiviState extends State<EcranSuivi> {
  Map<String, bool> _prieresJour = {};
  Map<DateTime, int> _semaine = {};
  int _ramadanFait = 0;
  int _surerogatoireFait = 0;
  int _rattrapageFait = 0;
  bool _chargement = true;

  static const _clesPrieres = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
  static const _abreviations = ['F', 'D', 'A', 'M', 'I'];

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final maintenant = DateTime.now();
    final jour = DateTime(maintenant.year, maintenant.month, maintenant.day);

    final prieres = await depotSuivi.prieresParJour(jour);

    final semaine = <DateTime, int>{};
    for (var i = 6; i >= 0; i--) {
      final d = jour.subtract(Duration(days: i));
      final compteur = await depotSuivi.prieresParJour(d);
      semaine[d] = compteur.values.where((v) => v).length;
    }

    final ramadan = await depotSuivi.compteurJeuneParType('ramadan');
    final surerogatoire = await depotSuivi.compteurJeuneParType('surerogatoire');
    final rattrapage = await depotSuivi.compteurJeuneParType('rattrapage');

    if (mounted) {
      setState(() {
        _prieresJour = prieres;
        _semaine = semaine;
        _ramadanFait = ramadan;
        _surerogatoireFait = surerogatoire;
        _rattrapageFait = rattrapage;
        _chargement = false;
      });
    }
  }

  Future<void> _basculerPriere(String cle) async {
    final maintenant = DateTime.now();
    await depotSuivi.basculerPriere(maintenant, cle);
    await _charger();
  }

  // Règle : « à rattraper » = 30 jours de Ramadan − jours Ramadan jeûnés − jours rattrapage faits.
  // Minimum 0 (pas de dette négative).
  int get _aRattraper => (30 - _ramadanFait - _rattrapageFait).clamp(0, 30);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final theme = Theme.of(context);
    final fait = _prieresJour.values.where((v) => v).length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.profilSuivi),
      ),
      body: _chargement
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.suiviPrieresDuJour,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(5, (i) {
                            final cle = _clesPrieres[i];
                            final accomplie = _prieresJour[cle] == true;
                            return Semantics(
                              label: _nomCompletPriere(s, cle),
                              child: _ChipPriere(
                                lettre: _abreviations[i],
                                accomplie: accomplie,
                                couleurs: couleurs,
                                auToucher: () => _basculerPriere(cle),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            s.suiviPrieresSur(fait, 5),
                            style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.suiviJeune,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        _LigneJeune(
                          label: s.suiviJeuneRamadan,
                          valeur: '$_ramadanFait / 30',
                          theme: theme,
                          couleurs: couleurs,
                        ),
                        _LigneJeune(
                          label: s.suiviJeuneSurerogatoires,
                          valeur: '$_surerogatoireFait',
                          theme: theme,
                          couleurs: couleurs,
                        ),
                        _LigneJeune(
                          label: s.jeuneARattraper,
                          valeur: '$_aRattraper',
                          theme: theme,
                          couleurs: couleurs,
                          derniere: true,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.suiviCetteSemaine,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 70,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: _semaine.entries.map((e) {
                              final hauteur = e.value / 5;
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 3),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.primary,
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
                                    ),
                                    height: 70 * hauteur.clamp(0.05, 1.0),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  String _nomCompletPriere(S s, String cle) {
    return switch (cle) {
      'fajr' => s.priereFajr,
      'dhuhr' => s.priereDhuhr,
      'asr' => s.priereAsr,
      'maghrib' => s.priereMaghrib,
      'isha' => s.priereIsha,
      _ => cle,
    };
  }
}

class _ChipPriere extends StatelessWidget {
  const _ChipPriere({
    required this.lettre,
    required this.accomplie,
    required this.couleurs,
    required this.auToucher,
  });

  final String lettre;
  final bool accomplie;
  final CouleursManarat couleurs;
  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    final couleurFond = accomplie ? Theme.of(context).colorScheme.primary : Colors.transparent;
    final couleurTexte = accomplie ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).colorScheme.primary;
    final bordure = accomplie ? BorderSide.none : BorderSide(color: Theme.of(context).colorScheme.primary, width: 2);

    return GestureDetector(
      onTap: auToucher,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: couleurFond,
          border: Border.fromBorderSide(bordure),
        ),
        alignment: Alignment.center,
        child: Text(
          lettre,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: couleurTexte,
          ),
        ),
      ),
    );
  }
}

class _LigneJeune extends StatelessWidget {
  const _LigneJeune({
    required this.label,
    required this.valeur,
    required this.theme,
    required this.couleurs,
    this.derniere = false,
  });

  final String label;
  final String valeur;
  final ThemeData theme;
  final CouleursManarat couleurs;
  final bool derniere;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: derniere
          ? null
          : BoxDecoration(border: Border(bottom: BorderSide(color: theme.dividerColor))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          Text(valeur, style: theme.textTheme.bodyMedium?.copyWith(color: couleurs.texteSecondaire)),
        ],
      ),
    );
  }
}
