import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/ecrans/selecteurs_calcul.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/priere/services/sons_adhan.dart';

const _optionsRappel = [0, 5, 10, 15, 30];
const _ajustementMax = 30;

/// Demande la permission de notification en contexte ; propose ensuite l'aide
/// « Fiabilité des notifications » (Xiaomi, etc.).
Future<void> autoriserNotifications(BuildContext context) async {
  final s = S.of(context);
  final messager = ScaffoldMessenger.of(context);
  final routeur = GoRouter.of(context);
  final accordee = await serviceNotifications.demanderAutorisation();
  serviceHoraires.forcerReprogrammation();
  messager.hideCurrentSnackBar();
  messager.showSnackBar(
    accordee
        ? SnackBar(
            duration: const Duration(seconds: 8),
            content: Text(s.notifFiabiliteSuggestion),
            action: SnackBarAction(
              label: s.notifFiabiliteVoir,
              onPressed: () => routeur.push('/priere/fiabilite-notifications'),
            ),
          )
        : SnackBar(
            duration: const Duration(seconds: 8),
            content: Text(s.notifRefusees),
            action: SnackBarAction(
              label: s.localisationOuvrirReglages,
              onPressed: localisation.ouvrirReglagesAppli,
            ),
          ),
  );
}

class EcranReglagesAdhan extends StatelessWidget {
  const EcranReglagesAdhan({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return Scaffold(
      appBar: AppBar(title: Text(s.priereReglagesAdhan)),
      body: ListenableBuilder(
        listenable: Listenable.merge([reglages, serviceNotifications]),
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              const _CarteEtatNotifications(),
              const SizedBox(height: 20),
              _Titre(s.notifSonAdhan),
              const _CarteSon(),
              const SizedBox(height: 20),
              _Titre(s.priereNotifParPriere),
              const _CarteNotifPrieres(),
              const SizedBox(height: 20),
              _Titre(s.priereRappelAvant),
              const _CarteRappel(),
              const SizedBox(height: 20),
              _Titre(s.priereCalcul),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icone(Icones.settings, size: 20),
                      title: Text(s.priereMethodeCalcul),
                      subtitle: Text(
                        nomMethode(s, reglages.methodeCalcul),
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: couleurs.texteSecondaire),
                      ),
                      onTap: () => choisirMethodeCalcul(context),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icone(Icones.mihrab, size: 20),
                      title: Text(s.priereEcoleAsr),
                      subtitle: Text(
                        nomEcoleAsr(s, reglages.ecoleAsr),
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: couleurs.texteSecondaire),
                      ),
                      onTap: () => choisirEcoleAsr(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _Titre(s.priereAjustements),
              const _CarteAjustements(),
              const SizedBox(height: 20),
              _Titre(s.priereCalendrier),
              const _CarteCalendrier(),
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                  leading: const Icone(Icones.shield, size: 20),
                  title: Text(s.notifFiabiliteTitre),
                  trailing: const Icone(Icones.chevronRight, size: 18),
                  onTap: () => context.push('/priere/fiabilite-notifications'),
                ),
              ),
              if (kDebugMode)
                Card(
                  child: ListTile(
                    leading: const Icone(Icones.report, size: 20),
                    title: Text(s.notifDiagnostic),
                    trailing: const Icone(Icones.chevronRight, size: 18),
                    onTap: () => context.push('/priere/diagnostic-notifications'),
                  ),
                ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

class _Titre extends StatelessWidget {
  const _Titre(this.texte);

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
      child: Text(
        texte,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Les cartes sont `const` : chacune s'abonne elle-même aux réglages, sinon
/// elle ne serait jamais reconstruite par le builder parent.
Widget _ecouter(Widget Function(BuildContext) construire) => ListenableBuilder(
      listenable: Listenable.merge([reglages, serviceNotifications]),
      builder: (context, _) => construire(context),
    );

class _CarteEtatNotifications extends StatelessWidget {
  const _CarteEtatNotifications();

  @override
  Widget build(BuildContext context) => _ecouter(_contenu);

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    if (!serviceNotifications.disponible) {
      return Card(
        child: ListTile(
          leading: Icone(Icones.info, size: 20, color: couleurs.texteSecondaire),
          title: Text(s.notifIndisponibles),
        ),
      );
    }

    if (!serviceNotifications.autorisees) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icone(Icones.bell, size: 22, color: couleurs.gold),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      s.notifPermissionTitre,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(s.notifPermissionExplication, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => autoriserNotifications(context),
                child: Text(s.notifAutoriser),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icone(Icones.checkCircle, size: 22, color: theme.colorScheme.primary),
            title: Text(
              reglages.auMoinsUneNotifActive
                  ? s.priereNotificationsActives
                  : s.priereNotificationsDesactivees,
            ),
            subtitle: Text(
              serviceNotifications.alarmesExactes ? s.notifModeExact : s.notifModeInexact,
              style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
            ),
          ),
          if (!serviceNotifications.alarmesExactes)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(s.notifAlarmesExactesExplication, style: theme.textTheme.bodySmall),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () async {
                      await serviceNotifications.demanderAlarmesExactes();
                      serviceHoraires.forcerReprogrammation();
                    },
                    child: Text(s.notifAutoriserAlarmes),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _CarteSon extends StatelessWidget {
  const _CarteSon();

  @override
  Widget build(BuildContext context) => _ecouter(_contenu);

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final son = sonAdhanParId(reglages.sonAdhan);

    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icone(Icones.volume, size: 20),
            title: Text(s.notifSonAdhan),
            subtitle: Text(
              nomSonAdhan(s, son),
              style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
            ),
            trailing: const Icone(Icones.chevronRight, size: 18),
            onTap: () => _choisirSon(context),
          ),
          const Divider(),
          ListTile(
            enabled: serviceNotifications.disponible,
            leading: const Icone(Icones.play, size: 20),
            title: Text(s.notifTest),
            onTap: () => serviceNotifications.envoyerTest(
              langue: reglages.langue,
              son: son,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _choisirSon(BuildContext context) {
    final s = S.of(context);
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (contexteFeuille) {
        final theme = Theme.of(contexteFeuille);
        final couleurs = theme.extension<CouleursManarat>()!;
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.notifSonAdhan,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              for (final son in catalogueSonsAdhan)
                ListTile(
                  title: Text(nomSonAdhan(s, son)),
                  selected: reglages.sonAdhan == son.id,
                  selectedColor: theme.colorScheme.primary,
                  trailing: reglages.sonAdhan == son.id
                      ? Icone(Icones.check, size: 20, color: theme.colorScheme.primary)
                      : null,
                  onTap: () {
                    reglages.changerSonAdhan(son.id);
                    Navigator.of(contexteFeuille).pop();
                  },
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Text(
                  s.notifAutresAdhans,
                  style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CarteNotifPrieres extends StatelessWidget {
  const _CarteNotifPrieres();

  @override
  Widget build(BuildContext context) => _ecouter(_contenu);

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final icones = {
      'fajr': Icones.prayerFajr,
      'dhuhr': Icones.prayerDhuhr,
      'asr': Icones.prayerAsr,
      'maghrib': Icones.prayerMaghrib,
      'isha': Icones.prayerIsha,
    };
    return Card(
      child: Column(
        children: [
          for (final cle in clesPrieres)
            SwitchListTile(
              secondary: Icone(icones[cle]!, size: 20),
              title: Text(nomPriere(s, cle)),
              value: reglages.notifPriere(cle),
              onChanged: (actif) async {
                await reglages.changerNotifPriere(cle, actif);
                if (actif &&
                    serviceNotifications.disponible &&
                    !serviceNotifications.autorisees &&
                    context.mounted) {
                  await autoriserNotifications(context);
                }
              },
            ),
        ],
      ),
    );
  }
}

class _CarteRappel extends StatelessWidget {
  const _CarteRappel();

  @override
  Widget build(BuildContext context) => _ecouter(_contenu);

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    String libelle(int minutes) =>
        minutes > 0 ? s.priereRappelMinutes(minutes) : s.priereAucunRappel;

    return Card(
      child: ListTile(
        leading: const Icone(Icones.bell, size: 20),
        title: Text(s.priereRappelAvant),
        subtitle: Text(
          libelle(reglages.rappelAvantMinutes),
          style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
        ),
        trailing: const Icone(Icones.chevronRight, size: 18),
        onTap: () => showModalBottomSheet<void>(
          context: context,
          useSafeArea: true,
          builder: (contexteFeuille) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    s.priereRappelAvant,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                for (final minutes in _optionsRappel)
                  ListTile(
                    title: Text(libelle(minutes)),
                    selected: reglages.rappelAvantMinutes == minutes,
                    selectedColor: theme.colorScheme.primary,
                    trailing: reglages.rappelAvantMinutes == minutes
                        ? Icone(Icones.check, size: 20, color: theme.colorScheme.primary)
                        : null,
                    onTap: () {
                      reglages.changerRappelAvant(minutes);
                      Navigator.of(contexteFeuille).pop();
                    },
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CarteAjustements extends StatelessWidget {
  const _CarteAjustements();

  @override
  Widget build(BuildContext context) => _ecouter(_contenu);

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Card(
      child: Column(
        children: [
          for (final cle in clesPrieres)
            ListTile(
              title: Text(nomPriere(s, cle)),
              trailing: _Compteur(
                valeur: s.priereAjustementValeur(_signe(reglages.ajustement(cle))),
                couleur: couleurs.texteSecondaire,
                style: theme.textTheme.bodyMedium,
                infobulleMoins: s.ajustementMoins,
                infobullePlus: s.ajustementPlus,
                auMoins: reglages.ajustement(cle) > -_ajustementMax
                    ? () => reglages.changerAjustement(cle, reglages.ajustement(cle) - 1)
                    : null,
                auPlus: reglages.ajustement(cle) < _ajustementMax
                    ? () => reglages.changerAjustement(cle, reglages.ajustement(cle) + 1)
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}

class _CarteCalendrier extends StatelessWidget {
  const _CarteCalendrier();

  @override
  Widget build(BuildContext context) => _ecouter(_contenu);

  Widget _contenu(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final decalage = reglages.decalageRamadan;
    return Card(
      child: Column(
        children: [
          ListTile(
            title: Text(s.jeuneDecalageRamadan),
            subtitle: Text(
              decalage == 0
                  ? '±0'
                  : '${decalage > 0 ? '+' : ''}${s.jeuneDecalageJour(decalage)}',
              style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
            ),
            trailing: _Compteur(
              valeur: null,
              couleur: couleurs.texteSecondaire,
              style: theme.textTheme.bodyMedium,
              infobulleMoins: s.ajustementMoins,
              infobullePlus: s.ajustementPlus,
              auMoins: decalage > -1
                  ? () => reglages.changerDecalageRamadan(decalage - 1)
                  : null,
              auPlus: decalage < 1
                  ? () => reglages.changerDecalageRamadan(decalage + 1)
                  : null,
            ),
          ),
          const Divider(),
          SwitchListTile(
            title: Text(
              reglages.dateChangeMaghrib
                  ? s.calendrierChangeDateMaghrib
                  : s.calendrierChangeDateMinuit,
            ),
            value: reglages.dateChangeMaghrib,
            onChanged: reglages.changerDateChangeMaghrib,
          ),
        ],
      ),
    );
  }
}

class _Compteur extends StatelessWidget {
  const _Compteur({
    required this.valeur,
    required this.couleur,
    required this.style,
    required this.infobulleMoins,
    required this.infobullePlus,
    required this.auMoins,
    required this.auPlus,
  });

  /// Null : la valeur est affichée ailleurs (sous-titre).
  final String? valeur;
  final Color couleur;
  final TextStyle? style;
  final String infobulleMoins;
  final String infobullePlus;
  final VoidCallback? auMoins;
  final VoidCallback? auPlus;

  @override
  Widget build(BuildContext context) {
    final texte = valeur;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: infobulleMoins,
          onPressed: auMoins,
          icon: Text('−', style: style?.copyWith(fontSize: 22, height: 1)),
        ),
        if (texte != null)
          SizedBox(
            width: 64,
            child: Text(
              texte,
              textAlign: TextAlign.center,
              style: style?.copyWith(color: couleur),
            ),
          ),
        IconButton(
          tooltip: infobullePlus,
          onPressed: auPlus,
          icon: Text('+', style: style?.copyWith(fontSize: 22, height: 1)),
        ),
      ],
    );
  }
}

String _signe(int minutes) => minutes == 0
    ? '±0'
    : minutes > 0
        ? '+$minutes'
        : '$minutes';
