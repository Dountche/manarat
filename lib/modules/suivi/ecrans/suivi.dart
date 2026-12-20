import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/donnees/evenements_hegiriens.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/suivi/services/depot_suivi.dart';

class EcranSuivi extends StatelessWidget {
  const EcranSuivi({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(
          s.suiviPrieresEtJeune,
          maxLines: 2,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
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
  static const _jeuneAucun = '';

  late int _anneeAffichee;
  late int _moisAffiche;
  late DateTime _jourSelectionne;

  Map<DateTime, int> _comptes = const {};

  /// Prières accomplies autour d'aujourd'hui (± 7 jours), pour « Cette semaine ».
  Map<DateTime, int> _comptesSemaine = const {};
  Map<DateTime, String> _jeunes = const {};
  Map<String, bool> _prieresDuJour = const {};
  String? _jeuneDuJour;
  int _prieresAujourdhui = 0;
  int _serie = 0;
  int _ramadanFait = 0;
  int _longueurRamadan = 30;
  int _surerogatoires = 0;
  int _aRattraper = 0;
  bool _charge = false;
  int _jeton = 0;

  DateTime get _aujourdhui {
    final maintenant = serviceHoraires.horloge();
    return DateTime(maintenant.year, maintenant.month, maintenant.day);
  }

  @override
  void initState() {
    super.initState();
    final aujourdhui = _aujourdhui;
    final hijri = HijriCalendar.fromDate(aujourdhui);
    _anneeAffichee = hijri.hYear;
    _moisAffiche = hijri.hMonth;
    _jourSelectionne = aujourdhui;
    _charger();
  }

  List<DateTime> get _joursDuMois {
    final hijri = HijriCalendar();
    final nombre = hijri.getDaysInMonth(_anneeAffichee, _moisAffiche);
    return [
      for (var jour = 1; jour <= nombre; jour++)
        _jourCivil(hijri.hijriToGregorian(_anneeAffichee, _moisAffiche, jour)),
    ];
  }

  Future<void> _charger() async {
    final jeton = ++_jeton;
    final aujourdhui = _aujourdhui;
    final jours = _joursDuMois;
    final debut = jours.first;
    final fin = _lendemain(jours.last);

    final comptes = await depotSuivi.compteurPrieresEntre(debut, fin);
    final comptesSemaine = await depotSuivi.compteurPrieresEntre(
      DateTime(aujourdhui.year, aujourdhui.month, aujourdhui.day - 7),
      DateTime(aujourdhui.year, aujourdhui.month, aujourdhui.day + 7),
    );
    final jeunes = await depotSuivi.jeunesEntre(debut, fin);
    final prieresDuJour = await depotSuivi.prieresParJour(_jourSelectionne);
    final jeuneDuJour = (await depotSuivi.jeunesEntre(
      _jourSelectionne,
      _lendemain(_jourSelectionne),
    )).values.firstOrNull;
    final prieresAujourdhui = (await depotSuivi.prieresParJour(aujourdhui))
        .values
        .where((accomplie) => accomplie)
        .length;
    final serie = await depotSuivi.serieActuelle(aujourdhui: aujourdhui);
    final ramadanFait = await depotSuivi.compteurRamadanFait(
      aujourdhui: aujourdhui,
      decalageRamadan: reglages.decalageRamadan,
    );
    final longueurRamadan = depotSuivi.longueurRamadan(
      aujourdhui: aujourdhui,
      decalageRamadan: reglages.decalageRamadan,
    );
    final surerogatoires = await depotSuivi.compteurJeuneParType(
      'surerogatoire',
    );
    final aRattraper = await depotSuivi.aRattraper(
      aujourdhui: aujourdhui,
      datePremierLancement: reglages.datePremierLancement,
      decalageRamadan: reglages.decalageRamadan,
    );

    if (!mounted || jeton != _jeton) return;
    setState(() {
      _comptes = comptes;
      _comptesSemaine = comptesSemaine;
      _jeunes = jeunes;
      _prieresDuJour = prieresDuJour;
      _jeuneDuJour = jeuneDuJour;
      _prieresAujourdhui = prieresAujourdhui;
      _serie = serie;
      _ramadanFait = ramadanFait;
      _longueurRamadan = longueurRamadan;
      _surerogatoires = surerogatoires;
      _aRattraper = aRattraper;
      _charge = true;
    });
  }

  void _changerMois(int delta) {
    var mois = _moisAffiche + delta;
    var annee = _anneeAffichee;
    if (mois > 12) {
      mois = 1;
      annee++;
    } else if (mois < 1) {
      mois = 12;
      annee--;
    }
    // Tables Umm al-Qura du paquet hijri : 1356 → 1500.
    if (annee < 1357 || annee > 1499) return;
    setState(() {
      _moisAffiche = mois;
      _anneeAffichee = annee;
    });
    _charger();
  }

  void _selectionner(DateTime jour) {
    setState(() => _jourSelectionne = jour);
    _charger();
  }

  /// Jamais une prière future : aujourd'hui, seulement une fois son heure
  /// arrivée ; hier et avant, libre.
  bool _peutCocher(String cle) {
    final aujourdhui = _aujourdhui;
    if (_jourSelectionne.isBefore(aujourdhui)) return true;
    if (_jourSelectionne.isAfter(aujourdhui)) return false;
    final horaires = serviceHoraires.horaires;
    if (horaires == null) return false;
    final heure = horaires.obligatoires.firstWhere((p) => p.cle == cle).heure;
    return !serviceHoraires.horloge().isBefore(heure);
  }

  Future<void> _basculerPriere(String cle) async {
    if (!_peutCocher(cle)) return;
    await depotSuivi.basculerPriere(_jourSelectionne, cle);
    await _charger();
  }

  Future<void> _ouvrirFeuilleJeune() async {
    final s = S.of(context);
    final jour = _jourSelectionne;
    if (jour.isAfter(_aujourdhui)) return;
    final hijri = HijriCalendar.fromDate(jour);
    final actuel = _jeuneDuJour;
    final options = DepotSuivi.estJourRamadan(jour, reglages.decalageRamadan)
        ? [('ramadan', s.jeuneOui)]
        : [
            ('surerogatoire', s.jeuneSurerogatoire),
            ('rattrapage', s.jeuneRattrapage),
          ];

    final choix = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (contexteFeuille) {
        final theme = Theme.of(contexteFeuille);
        final couleurs = theme.extension<CouleursManarat>()!;
        Widget option(String valeur, String libelle, bool selectionnee) =>
            ListTile(
              title: Text(libelle),
              selected: selectionnee,
              selectedColor: theme.colorScheme.primary,
              trailing: selectionnee
                  ? Icone(
                      Icones.check,
                      size: 20,
                      color: theme.colorScheme.primary,
                    )
                  : null,
              onTap: () => Navigator.of(contexteFeuille).pop(valeur),
            );
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 2),
                child: Text(
                  s.jeuneQuestion,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
                child: Text(
                  '${hijri.hDay} ${nomMoisHegirien(s, hijri.hMonth)} · ${formaterDateGregorienne(s, jour)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
                ),
              ),
              for (final (valeur, libelle) in options)
                option(valeur, libelle, actuel == valeur),
              option(_jeuneAucun, s.jeuneNon, actuel == null),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (choix == null || !mounted) return;
    await depotSuivi.definirJeune(jour, choix == _jeuneAucun ? null : choix);
    await _charger();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    if (!_charge) return const Center(child: CircularProgressIndicator());

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        _bandeStatistiques(s, theme, couleurs),
        const SizedBox(height: 16),
        _calendrier(s, theme, couleurs),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: serviceHoraires,
          builder: (context, _) => _prieresDuJourCarte(s, theme, couleurs),
        ),
        const SizedBox(height: 16),
        _carteJeune(s, theme, couleurs),
        ..._evenements(s, theme, couleurs),
        const SizedBox(height: 16),
        _carteSemaine(s, theme, couleurs),
        const SizedBox(height: 16),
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
        const SizedBox(height: 8),
      ],
    );
  }

  /// Maquette « Cette semaine » : une barre par jour, hauteur = prières
  /// accomplies sur 5. Les jours à venir restent vides.
  Widget _carteSemaine(S s, ThemeData theme, CouleursManarat couleurs) {
    final aujourdhui = _aujourdhui;
    // Premier jour de la semaine selon la langue (lundi en français).
    final premier = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    final decalage = (aujourdhui.weekday % 7 - premier) % 7;
    final debut = DateTime(
      aujourdhui.year,
      aujourdhui.month,
      aujourdhui.day - decalage,
    );
    final jours = [
      for (var i = 0; i < 7; i++)
        DateTime(debut.year, debut.month, debut.day + i),
    ];
    final lettre = DateFormat('EEEEE', s.localeName);
    final nomJour = DateFormat('EEEE', s.localeName);
    final hauteur = MediaQuery.textScalerOf(context).scale(80);

    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.suiviCetteSemaine,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final jour in jours)
                  Expanded(
                    child: Semantics(
                      label: s.suiviBarreJour(
                        nomJour.format(jour),
                        _comptesSemaine[jour] ?? 0,
                      ),
                      excludeSemantics: true,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          children: [
                            SizedBox(
                              height: hauteur,
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: FractionallySizedBox(
                                  heightFactor: jour.isAfter(aujourdhui)
                                      ? 0
                                      : ((_comptesSemaine[jour] ?? 0) / 5)
                                            .clamp(0.04, 1),
                                  widthFactor: 1,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: jour == aujourdhui
                                          ? couleurs.texteOr
                                          : theme.colorScheme.primary,
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(6),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              lettre.format(jour),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: couleurs.texteSecondaire,
                                fontWeight: jour == aujourdhui
                                    ? FontWeight.w700
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bandeStatistiques(S s, ThemeData theme, CouleursManarat couleurs) {
    final totalMois = _comptes.values.fold<int>(0, (a, b) => a + b);
    final maxMois = _joursDuMois.length * 5;
    final puces = [
      _PuceStat(
        libelle: s.suiviAujourdhui,
        valeur: s.suiviPrieresSur(_prieresAujourdhui, 5),
        couleur: theme.colorScheme.primary,
      ),
      _PuceStat(
        libelle: nomMoisHegirien(s, _moisAffiche),
        valeur: s.suiviPrieresSur(totalMois, maxMois),
        couleur: couleurs.texteOr,
      ),
      _PuceStat(
        libelle: s.suiviSerie,
        valeur: s.suiviJours(_serie),
        couleur: couleurs.terracotta,
      ),
      _PuceStat(
        libelle: s.suiviJeune,
        valeur: s.suiviJours(_jeunes.length),
        couleur: theme.colorScheme.primary,
      ),
      _PuceStat(
        libelle: s.suiviJeuneRamadan,
        valeur: s.suiviPrieresSur(_ramadanFait, _longueurRamadan),
        couleur: couleurs.texteOr,
      ),
      _PuceStat(
        libelle: s.suiviJeuneSurerogatoires,
        valeur: '$_surerogatoires',
        couleur: theme.colorScheme.primary,
      ),
      _PuceStat(
        libelle: s.jeuneARattraper,
        valeur: '$_aRattraper',
        couleur: couleurs.terracotta,
      ),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < puces.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              puces[i],
            ],
          ],
        ),
      ),
    );
  }

  Widget _calendrier(S s, ThemeData theme, CouleursManarat couleurs) {
    final jours = _joursDuMois;
    final materiel = MaterialLocalizations.of(context);
    final premierJour = materiel.firstDayOfWeekIndex;
    final decalage = (jours.first.weekday % 7 - premierJour + 7) % 7;
    final etiquettes = [
      for (var i = 0; i < 7; i++)
        materiel.narrowWeekdays[(premierJour + i) % 7],
    ];
    final formatJour = DateFormat('d MMM', s.localeName);
    final plage =
        '${formatJour.format(jours.first)} – ${formatJour.format(jours.last)} ${jours.last.year}';
    final joursEvenements = {
      for (final e in evenementsDuMois(_moisAffiche)) e.jour,
    };
    final aujourdhui = _aujourdhui;

    final cellules = <Widget>[
      for (var i = 0; i < decalage; i++)
        const Expanded(child: SizedBox(height: 48)),
      for (var i = 0; i < jours.length; i++)
        _cellule(
          s: s,
          theme: theme,
          couleurs: couleurs,
          numero: i + 1,
          jour: jours[i],
          aujourdhui: aujourdhui,
          evenement: joursEvenements.contains(i + 1),
        ),
    ];
    while (cellules.length % 7 != 0) {
      cellules.add(const Expanded(child: SizedBox(height: 48)));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => _changerMois(-1),
                  tooltip: s.priereMoisPrecedent,
                  icon: const Icone(Icones.chevronLeft, size: 20),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '${nomMoisHegirien(s, _moisAffiche)} $_anneeAffichee',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (s.localeName != 'ar')
                        Text(
                          nomMoisHegirienArabe(_moisAffiche),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontFamily: 'Amiri',
                            fontFamilyFallback: const ['NotoSansArabic'],
                            color: couleurs.texteOr,
                            height: 1.3,
                          ),
                        ),
                      Text(
                        plage,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: couleurs.texteSecondaire,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _changerMois(1),
                  tooltip: s.priereMoisSuivant,
                  icon: const Icone(Icones.chevronRight, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (final etiquette in etiquettes)
                  Expanded(
                    child: Center(
                      child: ExcludeSemantics(
                        child: Text(
                          etiquette,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: couleurs.texteSecondaire,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            for (var ligne = 0; ligne < cellules.length ~/ 7; ligne++)
              Row(children: cellules.sublist(ligne * 7, ligne * 7 + 7)),
          ],
        ),
      ),
    );
  }

  Widget _cellule({
    required S s,
    required ThemeData theme,
    required CouleursManarat couleurs,
    required int numero,
    required DateTime jour,
    required DateTime aujourdhui,
    required bool evenement,
  }) {
    final compte = _comptes[jour] ?? 0;
    final jeune = _jeunes[jour];
    final estAujourdhui = jour == aujourdhui;
    final estSelectionne = jour == _jourSelectionne;
    final estFutur = jour.isAfter(aujourdhui);
    final primaire = theme.colorScheme.primary;
    final fond = compte >= 5
        ? primaire.withAlpha(180)
        : compte >= 3
        ? primaire.withAlpha(80)
        : compte >= 1
        ? primaire.withAlpha(35)
        : null;
    final couleurNumero = compte >= 5
        ? theme.colorScheme.onPrimary
        : evenement
        ? couleurs.texteOr
        : estFutur
        ? couleurs.texteSecondaire.withAlpha(150)
        : theme.colorScheme.onSurface;

    return Expanded(
      child: Semantics(
        button: true,
        selected: estSelectionne,
        label:
            '$numero ${nomMoisHegirien(s, _moisAffiche)}, ${formaterDateGregorienne(s, jour)}',
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: Material(
            color: fond ?? theme.colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: estSelectionne
                  ? BorderSide(color: primaire, width: 2)
                  : estAujourdhui
                  ? BorderSide(color: couleurs.gold, width: 1.5)
                  : BorderSide.none,
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _selectionner(jour),
              // Au moins 48 dp ; plus haut si le texte est agrandi.
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$numero',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: estAujourdhui || evenement
                            ? FontWeight.w700
                            : FontWeight.w400,
                        color: couleurNumero,
                      ),
                    ),
                    if (jeune != null)
                      Container(
                        width: 5,
                        height: 5,
                        margin: const EdgeInsets.only(top: 2),
                        decoration: BoxDecoration(
                          color: couleurs.gold,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _prieresDuJourCarte(S s, ThemeData theme, CouleursManarat couleurs) {
    final aujourdhui = _aujourdhui;
    final estAujourdhui = _jourSelectionne == aujourdhui;
    final hijri = HijriCalendar.fromDate(_jourSelectionne);
    final libelleJour = estAujourdhui
        ? s.suiviAujourdhui
        : '${hijri.hDay} ${nomMoisHegirien(s, hijri.hMonth)}';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$libelleJour — ${s.priereHoraires}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final cle in clesPrieres)
                  _BoutonPriere(
                    lettre: abreviationPriereSuivi(s, cle),
                    nom: nomPriereSuivi(s, cle),
                    accomplie: _prieresDuJour[cle] == true,
                    actif: _peutCocher(cle),
                    infobulle: _peutCocher(cle)
                        ? nomPriereSuivi(s, cle)
                        : s.suiviPriereFuture,
                    auToucher: () => _basculerPriere(cle),
                  ),
              ],
            ),
            if (estAujourdhui && serviceHoraires.horaires == null) ...[
              const SizedBox(height: 10),
              Text(
                s.suiviPositionRequise,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _carteJeune(S s, ThemeData theme, CouleursManarat couleurs) {
    final estFutur = _jourSelectionne.isAfter(_aujourdhui);
    final jeune = _jeuneDuJour;
    final sousTitre = estFutur
        ? s.suiviJourAVenir
        : jeune != null
        ? '${s.suiviJeuneEnregistre} · ${_nomTypeJeune(s, jeune)}'
        : s.suiviToucherPourMarquer;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: estFutur ? null : _ouvrirFeuilleJeune,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: jeune != null
                      ? couleurs.gold
                      : couleurs.texteSecondaire.withAlpha(50),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Icone(
                  jeune != null ? Icones.check : Icones.prayerChourouq,
                  size: 20,
                  color: jeune != null
                      ? couleurs.onGold
                      : couleurs.texteSecondaire,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.suiviJeune, style: theme.textTheme.titleSmall),
                    Text(
                      sousTitre,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: couleurs.texteSecondaire,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _evenements(S s, ThemeData theme, CouleursManarat couleurs) {
    final evenements = evenementsDuMois(_moisAffiche);
    if (evenements.isEmpty) return const [];
    final hijri = HijriCalendar();
    return [
      const SizedBox(height: 20),
      Row(
        children: [
          Text(
            s.suiviEvenementsMois,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: couleurs.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              s.contenuBrouillon,
              style: theme.textTheme.labelSmall?.copyWith(
                color: couleurs.texteOr,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      for (final evenement in evenements)
        Card(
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
                '${evenement.jour}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: couleurs.texteOr,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            title: Text(nomEvenement(s, evenement.cle)),
            subtitle: Text(
              formaterDateGregorienne(
                s,
                _jourCivil(
                  hijri.hijriToGregorian(
                    _anneeAffichee,
                    evenement.mois,
                    evenement.jour,
                  ),
                ),
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.texteSecondaire,
              ),
            ),
          ),
        ),
    ];
  }

  String _nomTypeJeune(S s, String type) => switch (type) {
    'ramadan' => s.jeuneRamadan,
    'rattrapage' => s.jeuneRattrapage,
    _ => s.jeuneSurerogatoire,
  };

  DateTime _jourCivil(DateTime d) => DateTime(d.year, d.month, d.day);

  DateTime _lendemain(DateTime d) => DateTime(d.year, d.month, d.day + 1);
}

class _PuceStat extends StatelessWidget {
  const _PuceStat({
    required this.libelle,
    required this.valeur,
    required this.couleur,
  });

  final String libelle;
  final String valeur;
  final Color couleur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: '$libelle : $valeur',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: couleur.withAlpha(25),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: couleur.withAlpha(60)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              valeur,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: couleur,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              libelle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleur.withAlpha(200),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoutonPriere extends StatelessWidget {
  const _BoutonPriere({
    required this.lettre,
    required this.nom,
    required this.accomplie,
    required this.actif,
    required this.infobulle,
    required this.auToucher,
  });

  final String lettre;
  final String nom;
  final bool accomplie;
  final bool actif;
  final String infobulle;
  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Semantics(
      label: nom,
      button: true,
      checked: accomplie,
      enabled: actif,
      excludeSemantics: true,
      child: Tooltip(
        message: infobulle,
        child: Opacity(
          opacity: actif || accomplie ? 1 : 0.45,
          child: Material(
            color: accomplie
                ? theme.colorScheme.primary
                : couleurs.texteSecondaire.withAlpha(30),
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: actif ? auToucher : null,
              child: SizedBox.square(
                dimension: 48,
                child: Center(
                  child: accomplie
                      ? Icone(
                          Icones.check,
                          size: 20,
                          color: theme.colorScheme.onPrimary,
                        )
                      : Text(
                          lettre,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: couleurs.texteSecondaire,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
