import 'package:flutter/material.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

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
        listenable: reglages,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              _sectionTitre(theme, s.priereNotifParPriere),
              const SizedBox(height: 8),
              _carteNotifPrieres(s, theme, couleurs),
              const SizedBox(height: 20),
              _sectionTitre(theme, s.priereRappelAvant),
              const SizedBox(height: 8),
              _carteRappelAvant(s, theme, couleurs, context),
              const SizedBox(height: 20),
              _sectionTitre(theme, s.priereMethodeCalcul),
              const SizedBox(height: 8),
              _carteMethode(s, theme, couleurs, context),
              const SizedBox(height: 20),
              _sectionTitre(theme, s.priereEcoleAsr),
              const SizedBox(height: 8),
              _carteEcole(s, theme, couleurs, context),
              const SizedBox(height: 20),
              _sectionTitre(theme, s.priereAjustements),
              const SizedBox(height: 8),
              _carteAjustements(s, theme, couleurs),
              const SizedBox(height: 20),
              _sectionTitre(theme, s.priereCalendrier),
              const SizedBox(height: 8),
              _carteCalendrier(s, theme, couleurs),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionTitre(ThemeData theme, String titre) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Text(
        titre,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _carteNotifPrieres(S s, ThemeData theme, CouleursManarat couleurs) {
    final prieres = [
      ('fajr', s.priereFajr, Icones.prayerFajr),
      ('dhuhr', s.priereDhuhr, Icones.prayerDhuhr),
      ('asr', s.priereAsr, Icones.prayerAsr),
      ('maghrib', s.priereMaghrib, Icones.prayerMaghrib),
      ('isha', s.priereIsha, Icones.prayerIsha),
    ];

    return Card(
      child: Column(
        children: prieres.map((p) {
          final (cle, nom, icone) = p;
          final actif = reglages.notifPriere(cle);
          return SwitchListTile(
            secondary: Icone(icone, size: 20),
            title: Text(nom),
            value: actif,
            onChanged: (val) => reglages.changerNotifPriere(cle, val),
          );
        }).toList(),
      ),
    );
  }

  Widget _carteRappelAvant(
    S s,
    ThemeData theme,
    CouleursManarat couleurs,
    BuildContext context,
  ) {
    final minutes = reglages.rappelAvantMinutes;
    final libelle =
        minutes > 0 ? s.priereRappelMinutes(minutes) : s.priereAucunRappel;

    return Card(
      child: ListTile(
        leading: Icone(Icones.bell, size: 20),
        title: Text(s.priereRappelAvant),
        trailing: Text(
          libelle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: couleurs.texteSecondaire,
          ),
        ),
        onTap: () => _montrerChoixRappel(context, s, theme),
      ),
    );
  }

  void _montrerChoixRappel(BuildContext context, S s, ThemeData theme) {
    final options = [0, 5, 10, 15, 20, 30];

    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.priereRappelAvant,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ...options.map((m) {
                final estActif = reglages.rappelAvantMinutes == m;
                return ListTile(
                  title: Text(
                    m == 0 ? s.priereAucunRappel : s.priereRappelMinutes(m),
                  ),
                  trailing: estActif
                      ? Icon(Icons.check, color: theme.colorScheme.primary)
                      : null,
                  onTap: () {
                    reglages.changerRappelAvant(m);
                    Navigator.pop(ctx);
                  },
                );
              }),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _carteMethode(
    S s,
    ThemeData theme,
    CouleursManarat couleurs,
    BuildContext context,
  ) {
    return Card(
      child: ListTile(
        leading: Icone(Icones.settings, size: 20),
        title: Text(s.priereMethodeCalcul),
        trailing: Text(
          _nomMethode(reglages.methodeCalcul),
          style: theme.textTheme.bodySmall?.copyWith(
            color: couleurs.texteSecondaire,
          ),
        ),
        onTap: () => _montrerChoixMethode(context, s, theme),
      ),
    );
  }

  void _montrerChoixMethode(BuildContext context, S s, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          expand: false,
          builder: (_, scrollCtrl) {
            return SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      s.priereMethodeCalcul,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      controller: scrollCtrl,
                      children: MethodeCalcul.values.map((m) {
                        final estActif = reglages.methodeCalcul == m;
                        return ListTile(
                          title: Text(_nomMethode(m)),
                          trailing: estActif
                              ? Icon(Icons.check,
                                  color: theme.colorScheme.primary)
                              : null,
                          onTap: () {
                            reglages.changerMethodeCalcul(m);
                            Navigator.pop(ctx);
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _carteEcole(
    S s,
    ThemeData theme,
    CouleursManarat couleurs,
    BuildContext context,
  ) {
    return Card(
      child: ListTile(
        leading: Icone(Icones.mihrab, size: 20),
        title: Text(s.priereEcoleAsr),
        trailing: Text(
          reglages.ecoleAsr == EcoleAsr.standard
              ? s.priereEcoleStandard
              : s.priereEcoleHanafi,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: couleurs.texteSecondaire,
          ),
        ),
        onTap: () => _montrerChoixEcole(context, s, theme),
      ),
    );
  }

  void _montrerChoixEcole(BuildContext context, S s, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.priereEcoleAsr,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ListTile(
                title:
                    Text('${s.priereEcoleStandard} (Shafi\'i, Maliki, Hanbali)'),
                trailing: reglages.ecoleAsr == EcoleAsr.standard
                    ? Icon(Icons.check, color: theme.colorScheme.primary)
                    : null,
                onTap: () {
                  reglages.changerEcoleAsr(EcoleAsr.standard);
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                title: Text(s.priereEcoleHanafi),
                trailing: reglages.ecoleAsr == EcoleAsr.hanafi
                    ? Icon(Icons.check, color: theme.colorScheme.primary)
                    : null,
                onTap: () {
                  reglages.changerEcoleAsr(EcoleAsr.hanafi);
                  Navigator.pop(ctx);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _carteAjustements(S s, ThemeData theme, CouleursManarat couleurs) {
    final prieres = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
    final noms = {
      'fajr': s.priereFajr,
      'dhuhr': s.priereDhuhr,
      'asr': s.priereAsr,
      'maghrib': s.priereMaghrib,
      'isha': s.priereIsha,
    };

    return Card(
      child: Column(
        children: prieres.map((cle) {
          final val = reglages.ajustement(cle);
          final libelle = val == 0
              ? '±0'
              : val > 0
                  ? '+$val min'
                  : '$val min';
          return ListTile(
            title: Text(noms[cle] ?? cle),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, size: 18),
                  onPressed: () => reglages.changerAjustement(cle, val - 1),
                ),
                SizedBox(
                  width: 56,
                  child: Text(
                    libelle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: couleurs.texteSecondaire,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 18),
                  onPressed: () => reglages.changerAjustement(cle, val + 1),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _carteCalendrier(S s, ThemeData theme, CouleursManarat couleurs) {
    final decalage = reglages.decalageRamadan;
    final libelleDecalage = decalage == 0
        ? '±0'
        : decalage > 0
            ? '+${s.jeuneDecalageJour(decalage)}'
            : s.jeuneDecalageJour(decalage);
    final maghrib = reglages.dateChangeMaghrib;

    return Card(
      child: Column(
        children: [
          ListTile(
            title: Text(s.jeuneDecalageRamadan),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, size: 18),
                  onPressed: decalage > -1
                      ? () => reglages.changerDecalageRamadan(decalage - 1)
                      : null,
                ),
                SizedBox(
                  width: 56,
                  child: Text(
                    libelleDecalage,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: couleurs.texteSecondaire,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 18),
                  onPressed: decalage < 1
                      ? () => reglages.changerDecalageRamadan(decalage + 1)
                      : null,
                ),
              ],
            ),
          ),
          SwitchListTile(
            title: Text(
              maghrib
                  ? s.calendrierChangeDateMaghrib
                  : s.calendrierChangeDateMinuit,
            ),
            value: maghrib,
            onChanged: (val) => reglages.changerDateChangeMaghrib(val),
          ),
        ],
      ),
    );
  }

  String _nomMethode(MethodeCalcul m) {
    return switch (m) {
      MethodeCalcul.ligueIslamiqueMondiale => 'Ligue islamique mondiale',
      MethodeCalcul.egypte => 'Autorité égyptienne',
      MethodeCalcul.karachi => 'Université de Karachi',
      MethodeCalcul.ummAlQura => 'Umm al-Qura (La Mecque)',
      MethodeCalcul.dubai => 'Dubai',
      MethodeCalcul.qatar => 'Qatar',
      MethodeCalcul.koweit => 'Koweït',
      MethodeCalcul.moonsightingCommittee => 'Moonsighting Committee',
      MethodeCalcul.singapour => 'Singapour',
      MethodeCalcul.turquie => 'Turquie (Diyanet)',
      MethodeCalcul.teheran => 'Institut géophysique de Téhéran',
      MethodeCalcul.ameriqueNord => 'ISNA (Amérique du Nord)',
    };
  }
}
