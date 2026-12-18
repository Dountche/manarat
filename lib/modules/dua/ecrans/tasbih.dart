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

Future<void> _garderEcranAllume(bool actif) async {
  if (!ecranAllumePossible) return;
  try {
    await _canalEcran.invokeMethod<void>('garderAllume', actif);
  } on MissingPluginException {
    // Tests : pas de code natif.
  }
}

/// Maquette « Tasbih » : phrase, grand bouton de comptage, objectif.
class EcranTasbih extends StatefulWidget {
  const EcranTasbih({super.key});

  @override
  State<EcranTasbih> createState() => _EcranTasbihState();
}

class _EcranTasbihState extends State<EcranTasbih> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    serviceTasbih.addListener(_ecranSelonReglage);
    _ecranSelonReglage();
  }

  void _ecranSelonReglage() =>
      unawaited(_garderEcranAllume(serviceTasbih.ecranAllume));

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
    serviceTasbih.removeListener(_ecranSelonReglage);
    unawaited(_garderEcranAllume(false));
    unawaited(serviceTasbih.enregistrer());
    super.dispose();
  }

  void _compter(S s) {
    final atteint = serviceTasbih.compter();
    if (serviceTasbih.vibration) {
      unawaited(
        atteint
            ? HapticFeedback.heavyImpact()
            : HapticFeedback.selectionClick(),
      );
    }
    // Une annonce à l'objectif seulement, jamais à chaque comptage.
    if (atteint) {
      unawaited(
        SemanticsService.sendAnnouncement(
          View.of(context),
          s.tasbihObjectifAtteint(serviceTasbih.compteur),
          Directionality.of(context),
        ),
      );
    }
  }

  Future<void> _remettreAZero(S s) async {
    if (serviceTasbih.compteur > 0) {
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
    serviceTasbih.remettreAZero();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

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
          return ListView(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            children: [
              _CartePhrase(auToucher: () => _choisirPhrase(context)),
              const SizedBox(height: 16),
              Center(child: _BoutonCompter(auToucher: () => _compter(s))),
              const SizedBox(height: 12),
              Text(
                objectif == null
                    ? s.tasbihSansObjectif
                    : s.tasbihObjectif(objectif),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              if (t.tours > 0)
                Text(
                  s.tasbihTours(t.tours),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: couleurs.texteOr,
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
                      onSelected: (_) => t.choisirObjectif(o),
                    ),
                  ChoiceChip(
                    label: Text(s.tasbihLibre),
                    selected: objectif == null,
                    onSelected: (_) => t.choisirObjectif(null),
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

  Future<void> _choisirPhrase(BuildContext context) async {
    final s = S.of(context);
    final choix = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 16, bottom: 8),
              child: Text(
                s.tasbihChoisirPhrase,
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            for (final p in phrasesTasbih)
              ListTile(
                selected: serviceTasbih.phraseId == p.id,
                title: Text(
                  p.arabe,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontFamily: 'Amiri', fontSize: 22),
                ),
                subtitle: Text('${p.francais} · ${p.translitteration}'),
                onTap: () => Navigator.of(ctx).pop(p.id),
              ),
            ListTile(
              selected: serviceTasbih.phraseId == phraseLibre,
              title: Text(s.tasbihPhraseLibre),
              onTap: () => Navigator.of(ctx).pop(phraseLibre),
            ),
          ],
        ),
      ),
    );
    if (choix != null) await serviceTasbih.choisirPhrase(choix);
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

/// Phrase en arabe, traduction et translittération (contenu en brouillon).
class _CartePhrase extends StatelessWidget {
  const _CartePhrase({required this.auToucher});

  final VoidCallback auToucher;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final phrase = phrasesTasbih
        .where((p) => p.id == serviceTasbih.phraseId)
        .firstOrNull;

    return Semantics(
      button: true,
      hint: s.tasbihChoisirPhrase,
      child: InkWell(
        onTap: auToucher,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Column(
            children: [
              if (phrase == null)
                Text(
                  s.tasbihPhraseLibre,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                )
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
                Text(
                  phrase.francais,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
                Text(
                  phrase.translitteration,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: couleurs.texteSecondaire,
                  ),
                ),
              ],
              ExcludeSemantics(
                child: Icone(
                  Icones.chevronDown,
                  size: 18,
                  color: couleurs.texteSecondaire,
                ),
              ),
            ],
          ),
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
      label: s.tasbihCompter(n),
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
