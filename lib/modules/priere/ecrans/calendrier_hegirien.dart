import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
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
  late HijriCalendar _moisAffiche;
  late HijriCalendar _aujourdhui;

  @override
  void initState() {
    super.initState();
    _aujourdhui = HijriCalendar.now();
    _moisAffiche = HijriCalendar()
      ..hYear = _aujourdhui.hYear
      ..hMonth = _aujourdhui.hMonth
      ..hDay = 1;
  }

  void _moisPrecedent() {
    setState(() {
      var mois = _moisAffiche.hMonth - 1;
      var annee = _moisAffiche.hYear;
      if (mois < 1) {
        mois = 12;
        annee--;
      }
      _moisAffiche = HijriCalendar()
        ..hYear = annee
        ..hMonth = mois
        ..hDay = 1;
    });
  }

  void _moisSuivant() {
    setState(() {
      var mois = _moisAffiche.hMonth + 1;
      var annee = _moisAffiche.hYear;
      if (mois > 12) {
        mois = 1;
        annee++;
      }
      _moisAffiche = HijriCalendar()
        ..hYear = annee
        ..hMonth = mois
        ..hDay = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    final evenements = _evenementsDuMois(s, _moisAffiche.hMonth);
    final joursEvenements =
        evenements.map((e) => e.jour).toSet();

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
    final nomMois = _nomMoisHijri(_moisAffiche.hMonth);
    return Row(
      children: [
        IconButton(
          onPressed: _moisPrecedent,
          icon: Icone(Icones.chevronLeft, size: 20),
        ),
        Expanded(
          child: Text(
            '$nomMois ${_moisAffiche.hYear}',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        IconButton(
          onPressed: _moisSuivant,
          icon: Icone(Icones.chevronRight, size: 20),
        ),
      ],
    );
  }

  Widget _grilleMois(
    ThemeData theme,
    CouleursManarat couleurs,
    Set<int> joursEvenements,
  ) {
    final nombreJours = HijriCalendar()
      ..hYear = _moisAffiche.hYear
      ..hMonth = _moisAffiche.hMonth
      ..hDay = 1;
    final total = nombreJours.lengthOfMonth;

    final premierJour = HijriCalendar()
      ..hYear = _moisAffiche.hYear
      ..hMonth = _moisAffiche.hMonth
      ..hDay = 1;
    final dateGreg = premierJour.hijriToGregorian(
      premierJour.hYear,
      premierJour.hMonth,
      1,
    );
    final jourSemaine = dateGreg.weekday % 7;

    final estMoisActuel = _moisAffiche.hMonth == _aujourdhui.hMonth &&
        _moisAffiche.hYear == _aujourdhui.hYear;

    final libelles = ['D', 'L', 'M', 'M', 'J', 'V', 'S'];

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

                return Expanded(
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: estAujourdhui
                          ? theme.colorScheme.primary
                          : Colors.transparent,
                      border: estEvenement && !estAujourdhui
                          ? Border.all(color: couleurs.gold, width: 2)
                          : null,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$jour',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: estAujourdhui
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                        fontWeight: estAujourdhui || estEvenement
                            ? FontWeight.w700
                            : FontWeight.w400,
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
          '${e.jour} ${_nomMoisHijri(_moisAffiche.hMonth)} ${_moisAffiche.hYear}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: couleurs.texteSecondaire,
          ),
        ),
      ),
    );
  }

  List<_Evenement> _evenementsDuMois(S s, int mois) {
    return switch (mois) {
      1 => [_Evenement(1, s.priereEvenementMawlid.replaceAll(' (brouillon)', ''), estBrouillon: true)],
      3 => [_Evenement(12, s.priereEvenementMawlid, estBrouillon: true)],
      9 => [_Evenement(1, s.priereEvenementRamadan, estBrouillon: true)],
      10 => [_Evenement(1, s.priereEvenementAidFitr, estBrouillon: true)],
      12 => [
          _Evenement(10, s.priereEvenementAidAdha, estBrouillon: true),
        ],
      _ => [],
    };
  }

  String _nomMoisHijri(int mois) {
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
    return noms[mois - 1];
  }
}

class _Evenement {
  final int jour;
  final String nom;
  final bool estBrouillon;

  const _Evenement(this.jour, this.nom, {this.estBrouillon = false});
}
