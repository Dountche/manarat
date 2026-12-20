import 'dart:async';

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/dua/services/service_tasbih.dart';

const _canalEcran = MethodChannel('manarat/ecran');

/// « Garder l'écran allumé » : Android seulement (aucun paquet ajouté).
bool get ecranAllumePossible =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

/// Bip court à l'objectif : tonalité synthétisée par Android, son système ailleurs.
Future<void> _bip() async {
  if (!ecranAllumePossible) {
    await SystemSound.play(SystemSoundType.alert);
    return;
  }
  try {
    await _canalEcran.invokeMethod<void>('bip');
  } on MissingPluginException {
    // Tests : pas de code natif.
  }
}

Future<void> _garderEcranAllume(bool actif) async {
  if (!ecranAllumePossible) return;
  try {
    await _canalEcran.invokeMethod<void>('garderAllume', actif);
  } on MissingPluginException {
    // Tests : pas de code natif.
  }
}

/// Maquette « Tasbih » : série de dhikr, grand bouton de comptage, objectif.
class EcranTasbih extends StatefulWidget {
  const EcranTasbih({super.key});

  @override
  State<EcranTasbih> createState() => _EcranTasbihState();
}

class _EcranTasbihState extends State<EcranTasbih> with WidgetsBindingObserver {
  late final PageController _pages = PageController(
    initialPage: serviceTasbih.etape,
  );

  /// Vrai pendant un défilement lancé par le code (passage automatique).
  bool _defilementAuto = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    serviceTasbih.addListener(_suivreService);
    _ecranSelonReglage();
  }

  void _ecranSelonReglage() =>
      unawaited(_garderEcranAllume(serviceTasbih.ecranAllume));

  void _suivreService() {
    _ecranSelonReglage();
    if (!_pages.hasClients) return;
    final cible = serviceTasbih.etape;
    if ((_pages.page ?? cible.toDouble()).round() == cible) return;
    // Défilement visible vers le dhikr suivant (pas un simple saut).
    _defilementAuto = true;
    unawaited(
      _pages
          .animateToPage(
            cible,
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOutCubic,
          )
          .whenComplete(() => _defilementAuto = false),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState etat) {
    // Écriture immédiate à la mise en pause : rien de perdu si Android ferme l'appli.
    if (etat == AppLifecycleState.paused ||
        etat == AppLifecycleState.inactive) {
      unawaited(serviceTasbih.enregistrer());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    serviceTasbih.removeListener(_suivreService);
    _pages.dispose();
    unawaited(_garderEcranAllume(false));
    unawaited(serviceTasbih.enregistrer());
    super.dispose();
  }

  void _toucher(S s) {
    final t = serviceTasbih;
    final r = t.toucher();
    if (r == ToucherTasbih.objectifAtteint) {
      _signalerObjectif(s);
    } else if (t.vibration) {
      unawaited(HapticFeedback.selectionClick());
    }
  }

  /// Cercle doré : vibration forte, bip, annonce (jamais à chaque comptage).
  void _signalerObjectif(S s) {
    final t = serviceTasbih;
    if (t.vibration) unawaited(HapticFeedback.heavyImpact());
    if (t.son) unawaited(_bip());
    unawaited(
      SemanticsService.sendAnnouncement(
        View.of(context),
        s.tasbihObjectifAtteint(t.compteur),
        Directionality.of(context),
      ),
    );
  }

  void _choisirObjectif(S s, int? objectif) {
    if (serviceTasbih.choisirObjectif(objectif)) _signalerObjectif(s);
  }

  Future<void> _remettreAZero(S s) async {
    final t = serviceTasbih;
    if (t.compteur > 0 || t.etape > 0) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(s.tasbihRemettreAZero),
          content: Text(s.tasbihRemettreConfirmation),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(s.annuler),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(s.tasbihRemettreAZero),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    t.remettreAZero();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final hauteurPhrase = MediaQuery.textScalerOf(context).scale(150);

    return Scaffold(
      appBar: AppBar(
        leading: context.canPop()
            ? IconButton(
                onPressed: () => context.pop(),
                icon: const Icone(Icones.chevronLeft, size: 24),
                tooltip: s.precedent,
              )
            : null,
        title: Text(s.duaTasbih),
        actions: [
          IconButton(
            onPressed: () => _reglages(context),
            icon: const Icone(Icones.settings, size: 22),
            tooltip: s.tasbihReglages,
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: serviceTasbih,
        builder: (context, _) {
          final t = serviceTasbih;
          final objectif = t.objectif;
          final derniere = t.etape == t.serie.length - 1;
          return ListView(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            children: [
              Semantics(
                hint: s.tasbihDefilerAide,
                child: SizedBox(
                  height: hauteurPhrase,
                  child: PageView.builder(
                    controller: _pages,
                    scrollDirection: Axis.vertical,
                    itemCount: t.serie.length,
                    onPageChanged: (i) {
                      // Défilement à la main : sauter ou revenir sur un dhikr.
                      if (!_defilementAuto) unawaited(t.allerA(i));
                    },
                    itemBuilder: (context, i) => _PagePhrase(etape: t.serie[i]),
                  ),
                ),
              ),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 4,
                children: [
                  if (t.serie.length > 1)
                    Text(
                      s.tasbihEtape(t.etape + 1, t.serie.length),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: couleurs.texteSecondaire,
                      ),
                    ),
                  TextButton.icon(
                    onPressed: () => _choisirSerie(context),
                    icon: const Icone(Icones.chevronDown, size: 16),
                    label: Text(s.tasbihChoisirSerie),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Center(child: _BoutonCompter(auToucher: () => _toucher(s))),
              const SizedBox(height: 12),
              Text(
                t.objectifAtteint
                    ? (derniere
                          ? s.tasbihToucherRecommencer
                          : s.tasbihToucherSuivant)
                    : objectif == null
                    ? s.tasbihSansObjectif
                    : s.tasbihObjectif(objectif),
                textAlign: TextAlign.center,
                style: t.objectifAtteint
                    ? theme.textTheme.titleSmall?.copyWith(
                        color: couleurs.texteOr,
                      )
                    : theme.textTheme.bodyMedium?.copyWith(
                        color: couleurs.texteSecondaire,
                      ),
              ),
              if (t.seriesTerminees > 0)
                Text(
                  s.tasbihSeriesTerminees(t.seriesTerminees),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
                ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final o in objectifsTasbih)
                    ChoiceChip(
                      label: Text('$o'),
                      selected: objectif == o,
                      onSelected: (_) => _choisirObjectif(s, o),
                    ),
                  ChoiceChip(
                    label: Text(s.tasbihLibre),
                    selected: objectif == null,
                    onSelected: (_) => _choisirObjectif(s, null),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  TextButton(
                    onPressed: t.compteur > 0 ? t.annuler : null,
                    child: Text(s.tasbihAnnuler),
                  ),
                  OutlinedButton(
                    onPressed: () => _remettreAZero(s),
                    child: Text(s.tasbihRemettreAZero),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _Statistique(
                          libelle: s.tasbihAujourdhui,
                          valeur: t.aujourdhui,
                        ),
                      ),
                      Expanded(
                        child: _Statistique(
                          libelle: s.tasbihTotal,
                          valeur: t.total,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _choisirSerie(BuildContext context) async {
    final actuels = {for (final e in serviceTasbih.serie) e.phraseId};
    final choix = await showModalBottomSheet<List<String>>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => _FeuilleSerie(selection: actuels),
    );
    if (choix != null && choix.isNotEmpty) {
      await serviceTasbih.definirSerie(choix);
    }
  }

  Future<void> _reglages(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => ListenableBuilder(
      listenable: serviceTasbih,
      builder: (ctx, _) {
        final s = S.of(ctx);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: Text(s.tasbihVibration),
                value: serviceTasbih.vibration,
                onChanged: serviceTasbih.changerVibration,
              ),
              SwitchListTile(
                title: Text(s.tasbihSon),
                value: serviceTasbih.son,
                onChanged: serviceTasbih.changerSon,
              ),
              if (ecranAllumePossible)
                SwitchListTile(
                  title: Text(s.tasbihEcranAllume),
                  value: serviceTasbih.ecranAllume,
                  onChanged: serviceTasbih.changerEcranAllume,
                ),
            ],
          ),
        );
      },
    ),
  );
}

/// Feuille de choix de la série : un ou plusieurs dhikr, dans l'ordre de la liste.
class _FeuilleSerie extends StatefulWidget {
  const _FeuilleSerie({required this.selection});

  final Set<String> selection;

  @override
  State<_FeuilleSerie> createState() => _FeuilleSerieState();
}

class _FeuilleSerieState extends State<_FeuilleSerie> {
  late final Set<String> _coches = {...widget.selection};

  void _basculer(String id, bool coche) => setState(() {
    if (id == phraseLibre) {
      // Le mode libre se compte seul.
      _coches
        ..clear()
        ..addAll(coche ? [phraseLibre] : []);
      return;
    }
    _coches.remove(phraseLibre);
    coche ? _coches.add(id) : _coches.remove(id);
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final ordre = [
      for (final p in phrasesTasbih)
        if (_coches.contains(p.id)) p.id,
      if (_coches.contains(phraseLibre)) phraseLibre,
    ];
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
            child: Text(
              s.tasbihChoisirSerie,
              style: theme.textTheme.titleMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 8),
            child: Text(
              s.tasbihChoisirSerieAide,
              style: theme.textTheme.bodySmall,
            ),
          ),
          for (final p in phrasesTasbih)
            CheckboxListTile(
              value: _coches.contains(p.id),
              onChanged: (v) => _basculer(p.id, v ?? false),
              title: Text(
                p.arabe,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontFamily: 'Amiri', fontSize: 22),
              ),
              subtitle: Text('${p.francais} · ${p.translitteration}'),
            ),
          CheckboxListTile(
            value: _coches.contains(phraseLibre),
            onChanged: (v) => _basculer(phraseLibre, v ?? false),
            title: Text(s.tasbihPhraseLibre),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: ordre.isEmpty
                  ? null
                  : () => Navigator.of(context).pop(ordre),
              child: Text(s.tasbihValider),
            ),
          ),
        ],
      ),
    );
  }
}

/// Une phrase de la série : arabe, traduction, translittération (brouillon).
class _PagePhrase extends StatelessWidget {
  const _PagePhrase({required this.etape});

  final EtapeTasbih etape;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final phrase = phrasesTasbih
        .where((p) => p.id == etape.phraseId)
        .firstOrNull;

    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (phrase == null)
              Text(s.tasbihPhraseLibre, style: theme.textTheme.titleLarge)
            else ...[
              Text(
                phrase.arabe,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontFamily: 'Amiri',
                  fontFamilyFallback: const ['NotoSansArabic'],
                  fontSize: 34,
                  height: 1.8,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(phrase.francais, style: theme.textTheme.titleMedium),
              Text(
                phrase.translitteration,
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
}

/// Grand cercle de la maquette : toute la surface compte.
class _BoutonCompter extends StatelessWidget {
  const _BoutonCompter({required this.auToucher});

  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final atteint = serviceTasbih.objectifAtteint;
    final n = serviceTasbih.compteur;

    return Semantics(
      button: true,
      label: atteint ? s.tasbihCompterSuivant(n) : s.tasbihCompter(n),
      excludeSemantics: true,
      onTap: auToucher,
      child: GestureDetector(
        // Aucun double-tap écouté : chaque tap compte immédiatement.
        onTap: auToucher,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: atteint ? null : couleurs.gradientHero,
            color: atteint ? couleurs.gold : null,
            border: Border.all(color: couleurs.gold, width: atteint ? 8 : 5),
          ),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                '$n',
                style: TextStyle(
                  fontFamily: 'Fraunces',
                  fontWeight: FontWeight.w700,
                  fontSize: 56,
                  color: atteint ? couleurs.onGold : couleurs.surGradientHero,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Statistique extends StatelessWidget {
  const _Statistique({required this.libelle, required this.valeur});

  final String libelle;
  final int valeur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return MergeSemantics(
      child: Column(
        children: [
          Text(
            '$valeur',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            libelle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: couleurs.texteSecondaire,
            ),
          ),
        ],
      ),
    );
  }
}
