import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranCalendrierHegirien extends StatefulWidget {
  const EcranCalendrierHegirien({super.key});

  @override
  State<EcranCalendrierHegirien> createState() =>
      _EcranCalendrierHegirienState();
}

class _EcranCalendrierHegirienState extends State<EcranCalendrierHegirien> {
  late int _anneeAffichee;
  late int _moisAffiche;
  late HijriCalendar _aujourdhui;
  Map<DateTime, String> _joursJeunes = {};

  @override
  void initState() {
    super.initState();
    _aujourdhui = HijriCalendar.now();
    _anneeAffichee = _aujourdhui.hYear;
    _moisAffiche = _aujourdhui.hMonth;
    _chargerJeunes();
  }

  Future<void> _chargerJeunes() async {
    final gregDebut = HijriCalendar().hijriToGregorian(
      _anneeAffichee,
      _moisAffiche,
      1,
    );
    final jours = await depotSuivi.joursJeuneParMoisAvecType(
      gregDebut.year,
      gregDebut.month,
    );
    if (mounted) {
      setState(() {
        _joursJeunes = jours;
      });
    }
  }

  void _moisPrecedent() {
    setState(() {
      _moisAffiche--;
      if (_moisAffiche < 1) {
        _moisAffiche = 12;
        _anneeAffichee--;
      }
    });
    _chargerJeunes();
  }

  void _moisSuivant() {
    setState(() {
      _moisAffiche++;
      if (_moisAffiche > 12) {
        _moisAffiche = 1;
        _anneeAffichee++;
      }
    });
    _chargerJeunes();
  }

  DateTime _gregPourJourHijri(int jour) {
    return HijriCalendar().hijriToGregorian(
      _anneeAffichee,
      _moisAffiche,
      jour,
    );
  }

  bool _estFutur(int jour) {
    final dateGreg = _gregPourJourHijri(jour);
    final maintenant = DateTime.now();
    return dateGreg.isAfter(DateTime(maintenant.year, maintenant.month, maintenant.day));
  }

  Future<void> _ouvrirFeuilleJeune(int jour) async {
    if (_estFutur(jour)) return;

    final s = S.of(context);
    final dateGreg = _gregPourJourHijri(jour);
    final jourNorm = DateTime(dateGreg.year, dateGreg.month, dateGreg.day);
    final typeExistant = _joursJeunes[jourNorm];

    final estRamadan = _moisAffiche == 9;

    final resultat = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) {
        final theme = Theme.of(ctx);
        final couleurs = theme.extension<CouleursManarat>()!;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${s.jeuneQuestion} — $jour ${nomMoisHijri(_moisAffiche)}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                if (estRamadan) ...[
                  _ChoixJeune(
                    label: s.jeuneOui,
                    valeur: 'ramadan',
                    selectionne: typeExistant == 'ramadan',
                    couleurs: couleurs,
                    theme: theme,
                  ),
                  if (typeExistant != null)
                    _ChoixJeune(
                      label: s.jeuneNon,
                      valeur: 'supprimer',
                      selectionne: false,
                      couleurs: couleurs,
                      theme: theme,
                      estSuppression: true,
                    ),
                ] else ...[
                  _ChoixJeune(
                    label: s.jeuneSurerogatoire,
                    valeur: 'surerogatoire',
                    selectionne: typeExistant == 'surerogatoire',
                    couleurs: couleurs,
                    theme: theme,
                  ),
                  _ChoixJeune(
                    label: s.jeuneRattrapage,
                    valeur: 'rattrapage',
                    selectionne: typeExistant == 'rattrapage',
                    couleurs: couleurs,
                    theme: theme,
                  ),
                  if (typeExistant != null) ...[
                    const Divider(),
                    _ChoixJeune(
                      label: s.jeuneSupprimer,
                      valeur: 'supprimer',
                      selectionne: false,
                      couleurs: couleurs,
                      theme: theme,
                      estSuppression: true,
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );

    if (resultat == null || !mounted) return;

    if (resultat == 'supprimer') {
      if (typeExistant != null) {
        await depotSuivi.basculerJeune(jourNorm, typeExistant);
      }
    } else {
      if (typeExistant != null) {
        await depotSuivi.basculerJeune(jourNorm, typeExistant);
      }
      await depotSuivi.basculerJeune(jourNorm, resultat);
    }
    await _chargerJeunes();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    final evenements = _evenementsDuMois(s, _moisAffiche);
    final joursEvenements = evenements.map((e) => e.jour).toSet();

    return Scaffold(
      appBar: AppBar(title: Text(s.priereCalendrier)),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          _enTeteMois(theme, couleurs),
          const SizedBox(height: 12),
          _grilleMois(theme, couleurs, joursEvenements),
          const SizedBox(height: 16),
          if (evenements.isNotEmpty) ...[
            Text(
              s.priereCalendrier,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ...evenements.map(
              (e) => _tuileEvenement(theme, couleurs, e),
            ),
            const SizedBox(height: 16),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              s.priereCalendrierNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.texteSecondaire,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _enTeteMois(ThemeData theme, CouleursManarat couleurs) {
    final nom = nomMoisHijri(_moisAffiche);
    final gregDebut = _gregPourJourHijri(1);
    final gregDateStr = '${gregDebut.day}/${gregDebut.month}/${gregDebut.year}';

    return Row(
      children: [
        IconButton(
          onPressed: _moisPrecedent,
          icon: const Icone(Icones.chevronLeft, size: 20),
        ),
        Expanded(
          child: Column(
            children: [
              Text(
                '$nom $_anneeAffichee',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                gregDateStr,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: _moisSuivant,
          icon: const Icone(Icones.chevronRight, size: 20),
        ),
      ],
    );
  }

  Widget _grilleMois(
    ThemeData theme,
    CouleursManarat couleurs,
    Set<int> joursEvenements,
  ) {
    final hijri = HijriCalendar();
    final total = hijri.getDaysInMonth(_anneeAffichee, _moisAffiche);

    final dateGreg = hijri.hijriToGregorian(_anneeAffichee, _moisAffiche, 1);
    final jourSemaine = dateGreg.weekday % 7;

    final estMoisActuel = _moisAffiche == _aujourdhui.hMonth &&
        _anneeAffichee == _aujourdhui.hYear;

    const libelles = ['D', 'L', 'M', 'M', 'J', 'V', 'S'];

    return Column(
      children: [
        Row(
          children: libelles
              .map((j) => Expanded(
                    child: Center(
                      child: Text(
                        j,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: couleurs.texteSecondaire,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ))
              .toList(),
        ),
        const SizedBox(height: 4),
        ...List.generate(
          ((total + jourSemaine) / 7).ceil(),
          (semaine) {
            return Row(
              children: List.generate(7, (col) {
                final index = semaine * 7 + col - jourSemaine;
                final jour = index + 1;
                if (jour < 1 || jour > total) {
                  return const Expanded(child: SizedBox(height: 40));
                }

                final estAujourdhui = estMoisActuel && jour == _aujourdhui.hDay;
                final estEvenement = joursEvenements.contains(jour);
                final gregJour = _gregPourJourHijri(jour);
                final jourNorm = DateTime(gregJour.year, gregJour.month, gregJour.day);
                final typeJeune = _joursJeunes[jourNorm];
                final estJeune = typeJeune != null;
                final futur = _estFutur(jour);

                return Expanded(
                  child: GestureDetector(
                    onTap: futur ? null : () => _ouvrirFeuilleJeune(jour),
                    child: Container(
                      height: 40,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: estAujourdhui
                            ? theme.colorScheme.primary
                            : estJeune
                                ? couleurs.gold.withValues(alpha: 0.2)
                                : Colors.transparent,
                        border: estEvenement && !estAujourdhui
                            ? Border.all(color: couleurs.gold, width: 2)
                            : null,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$jour',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: estAujourdhui
                                  ? theme.colorScheme.onPrimary
                                  : futur
                                      ? couleurs.texteSecondaire.withValues(alpha: 0.5)
                                      : theme.colorScheme.onSurface,
                              fontWeight: estAujourdhui || estEvenement
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                          if (estJeune)
                            Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: estAujourdhui
                                    ? theme.colorScheme.onPrimary
                                    : couleurs.gold,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }

  Widget _tuileEvenement(
    ThemeData theme,
    CouleursManarat couleurs,
    _Evenement e,
  ) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: couleurs.gold.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            '${e.jour}',
            style: theme.textTheme.labelLarge?.copyWith(
              color: couleurs.gold,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        title: Text(e.nom),
        subtitle: Text(
          '${e.jour} ${nomMoisHijri(_moisAffiche)} $_anneeAffichee',
          style: theme.textTheme.bodySmall?.copyWith(
            color: couleurs.texteSecondaire,
          ),
        ),
      ),
    );
  }

  List<_Evenement> _evenementsDuMois(S s, int mois) {
    return switch (mois) {
      1 => [
          _Evenement(1, s.priereEvenementMawlid.replaceAll(' (brouillon)', ''),
              estBrouillon: true),
          _Evenement(10, s.priereEvenementAchoura, estBrouillon: true),
        ],
      3 => [
          _Evenement(12, s.priereEvenementMawlid, estBrouillon: true),
        ],
      9 => [
          _Evenement(1, s.priereEvenementRamadan, estBrouillon: true),
        ],
      10 => [
          _Evenement(1, s.priereEvenementAidFitr, estBrouillon: true),
        ],
      12 => [
          _Evenement(10, s.priereEvenementAidAdha, estBrouillon: true),
        ],
      _ => [],
    };
  }
}

class _ChoixJeune extends StatelessWidget {
  const _ChoixJeune({
    required this.label,
    required this.valeur,
    required this.selectionne,
    required this.couleurs,
    required this.theme,
    this.estSuppression = false,
  });

  final String label;
  final String valeur;
  final bool selectionne;
  final CouleursManarat couleurs;
  final ThemeData theme;
  final bool estSuppression;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: estSuppression ? couleurs.terracotta : null,
          fontWeight: selectionne ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
      trailing: selectionne
          ? Icon(Icons.check_circle, color: theme.colorScheme.primary)
          : null,
      onTap: () => Navigator.of(context).pop(valeur),
    );
  }
}

class _Evenement {
  final int jour;
  final String nom;
  final bool estBrouillon;

  const _Evenement(this.jour, this.nom, {this.estBrouillon = false});
}

String nomMoisHijri(int mois) {
  const noms = [
    'Muharram',
    'Safar',
    'Rabi\' al-Awwal',
    'Rabi\' al-Thani',
    'Jumada al-Ula',
    'Jumada al-Thani',
    'Rajab',
    'Sha\'ban',
    'Ramadan',
    'Shawwal',
    'Dhul Qi\'dah',
    'Dhul Hijjah',
  ];
  return (mois >= 1 && mois <= 12) ? noms[mois - 1] : '';
}
