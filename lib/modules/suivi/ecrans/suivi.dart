import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranSuivi extends StatelessWidget {
  const EcranSuivi({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.suiviPrieresEtJeune),
      ),
      body: const VueSuivi(),
    );
  }
}

class VueSuivi extends StatefulWidget {
  const VueSuivi({super.key});

  @override
  State<VueSuivi> createState() => _VueSuiviState();
}

class _VueSuiviState extends State<VueSuivi> {
  late DateTime _jourSelectionne;
  Map<String, bool> _prieresJour = {};
  Map<DateTime, int> _semaine = {};
  int _ramadanFait = 0;
  int _longueurRamadan = 30;
  int _surerogatoireFait = 0;
  int _aRattraper = 0;
  int _serie = 0;
  bool _chargement = true;

  static const _clesPrieres = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
  static const _abreviations = ['F', 'D', 'A', 'M', 'I'];
  static const _libellesJours = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _jourSelectionne = DateTime(now.year, now.month, now.day);
    _charger();
  }

  DateTime get _aujourdhui {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  bool get _estAujourdhui => _jourSelectionne == _aujourdhui;

  bool get _estFutur => _jourSelectionne.isAfter(_aujourdhui);

  void _jourPrecedent() {
    setState(() {
      _jourSelectionne = _jourSelectionne.subtract(const Duration(days: 1));
      _chargement = true;
    });
    _charger();
  }

  void _jourSuivant() {
    if (_estAujourdhui || _estFutur) return;
    setState(() {
      _jourSelectionne = _jourSelectionne.add(const Duration(days: 1));
      _chargement = true;
    });
    _charger();
  }

  Future<void> _charger() async {
    final prieres = await depotSuivi.prieresParJour(_jourSelectionne);

    final semaine = <DateTime, int>{};
    for (var i = 6; i >= 0; i--) {
      final d = _jourSelectionne.subtract(Duration(days: i));
      final compteur = await depotSuivi.prieresParJour(d);
      semaine[d] = compteur.values.where((v) => v).length;
    }

    final maintenant = DateTime.now();
    final aujourdhuiNorm = DateTime(maintenant.year, maintenant.month, maintenant.day);

    final ramadanFait = await depotSuivi.compteurRamadanFait(
      aujourdhui: aujourdhuiNorm,
      decalageRamadan: reglages.decalageRamadan,
    );
    final longueurRamadan = depotSuivi.longueurRamadan(
      aujourdhui: aujourdhuiNorm,
      decalageRamadan: reglages.decalageRamadan,
    );
    final surerogatoire = await depotSuivi.compteurJeuneParType('surerogatoire');
    final aRattraper = await depotSuivi.aRattraper(
      aujourdhui: aujourdhuiNorm,
      datePremierLancement: reglages.datePremierLancement,
      decalageRamadan: reglages.decalageRamadan,
    );
    final serie = await depotSuivi.serieActuelle();

    if (mounted) {
      setState(() {
        _prieresJour = prieres;
        _semaine = semaine;
        _ramadanFait = ramadanFait;
        _longueurRamadan = longueurRamadan;
        _surerogatoireFait = surerogatoire;
        _aRattraper = aRattraper;
        _serie = serie;
        _chargement = false;
      });
    }
  }

  bool _prierePeutEtreCochee(String cle) {
    if (!_estAujourdhui) return true;
    final horaires = serviceHoraires.horaires;
    if (horaires == null) return false;
    final maintenant = DateTime.now();
    final heure = switch (cle) {
      'fajr' => horaires.fajr,
      'dhuhr' => horaires.dhuhr,
      'asr' => horaires.asr,
      'maghrib' => horaires.maghrib,
      'isha' => horaires.isha,
      _ => maintenant,
    };
    return !maintenant.isBefore(heure);
  }

  Future<void> _basculerPriere(String cle) async {
    if (!_prierePeutEtreCochee(cle)) return;
    await depotSuivi.basculerPriere(_jourSelectionne, cle);
    await _charger();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final theme = Theme.of(context);
    final fait = _prieresJour.values.where((v) => v).length;

    if (_chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
      children: [
                // Navigation jour
                _navigationJour(theme, couleurs, s),
                const SizedBox(height: 12),

                // Prières du jour
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              s.suiviPrieresDuJour,
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            if (_serie > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: couleurs.gold.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${s.suiviSerie} ${s.suiviSerieJours(_serie)}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: couleurs.gold,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(5, (i) {
                            final cle = _clesPrieres[i];
                            final accomplie = _prieresJour[cle] == true;
                            final peutCocher = _prierePeutEtreCochee(cle);
                            return Semantics(
                              label: _nomCompletPriere(s, cle),
                              child: Tooltip(
                                message: peutCocher
                                    ? _nomCompletPriere(s, cle)
                                    : s.suiviPriereFuture,
                                child: _ChipPriere(
                                  lettre: _abreviations[i],
                                  accomplie: accomplie,
                                  desactive: !peutCocher,
                                  couleurs: couleurs,
                                  auToucher: peutCocher
                                      ? () => _basculerPriere(cle)
                                      : null,
                                ),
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

                // Jeûne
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
                          valeur: '$_ramadanFait / $_longueurRamadan',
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

                // Semaine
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
                          height: 90,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: _semaine.entries.toList().asMap().entries.map((entry) {
                              final e = entry.value;
                              final hauteur = e.value / 5;
                              final jourSemaine = e.key.weekday;
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 3),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.primary,
                                          borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
                                        ),
                                        height: 70 * hauteur.clamp(0.05, 1.0),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        _libellesJours[jourSemaine - 1],
                                        style: theme.textTheme.labelSmall?.copyWith(
                                          color: couleurs.texteSecondaire,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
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
    );
  }

  Widget _navigationJour(ThemeData theme, CouleursManarat couleurs, S s) {
    final estAuj = _estAujourdhui;
    final libelleDate = estAuj
        ? s.suiviAujourdhui
        : '${_jourSelectionne.day}/${_jourSelectionne.month}/${_jourSelectionne.year}';

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: _jourPrecedent,
          icon: const Icone(Icones.chevronLeft, size: 20),
        ),
        Text(
          libelleDate,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        IconButton(
          onPressed: estAuj ? null : _jourSuivant,
          icon: Icone(
            Icones.chevronRight,
            size: 20,
            color: estAuj ? couleurs.texteSecondaire.withValues(alpha: 0.3) : null,
          ),
        ),
      ],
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
    this.desactive = false,
    this.auToucher,
  });

  final String lettre;
  final bool accomplie;
  final bool desactive;
  final CouleursManarat couleurs;
  final VoidCallback? auToucher;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    final Color couleurFond;
    final Color couleurTexte;
    final BorderSide bordure;

    if (desactive && !accomplie) {
      couleurFond = Colors.transparent;
      couleurTexte = couleurs.texteSecondaire.withValues(alpha: 0.4);
      bordure = BorderSide(color: couleurs.texteSecondaire.withValues(alpha: 0.2), width: 2);
    } else if (accomplie) {
      couleurFond = primary;
      couleurTexte = onPrimary;
      bordure = BorderSide.none;
    } else {
      couleurFond = Colors.transparent;
      couleurTexte = primary;
      bordure = BorderSide(color: primary, width: 2);
    }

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
