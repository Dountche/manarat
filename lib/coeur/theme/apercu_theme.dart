import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'couleurs.dart';
import 'theme.dart';
import '../ui/icone.dart';

class ApercuTheme extends StatefulWidget {
  const ApercuTheme({super.key});

  @override
  State<ApercuTheme> createState() => _ApercuThemeState();
}

class _ApercuThemeState extends State<ApercuTheme> {
  ChoixTheme _choix = ChoixTheme.clair;
  bool _rtl = false;
  int _navIndex = 0;

  ThemeData get _theme => switch (_choix) {
        ChoixTheme.clair || ChoixTheme.systeme => ThemeManarat.clair,
        ChoixTheme.sombre => ThemeManarat.sombre,
        ChoixTheme.lecture => ThemeManarat.lecture,
      };

  @override
  Widget build(BuildContext context) {
    // Accessible uniquement en debug
    if (!kDebugMode) {
      return const Scaffold(body: Center(child: Text('Non disponible')));
    }

    return Theme(
      data: _theme,
      child: Directionality(
        textDirection: _rtl ? TextDirection.rtl : TextDirection.ltr,
        child: Builder(builder: (context) {
          final theme = Theme.of(context);
          final ext = theme.extension<CouleursManarat>()!;
          final text = theme.textTheme;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Manārat — Aperçu du thème'),
              actions: [
                IconButton(
                  icon: Icone(_rtl ? Icones.chevronRight : Icones.chevronLeft, size: 24),
                  onPressed: () => setState(() => _rtl = !_rtl),
                  tooltip: _rtl ? 'Passer en LTR' : 'Passer en RTL',
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _section('Thème'),
                SegmentedButton<ChoixTheme>(
                  segments: const [
                    ButtonSegment(value: ChoixTheme.clair, label: Text('Clair')),
                    ButtonSegment(value: ChoixTheme.sombre, label: Text('Sombre')),
                    ButtonSegment(value: ChoixTheme.lecture, label: Text('Lecture')),
                  ],
                  selected: {_choix},
                  onSelectionChanged: (s) => setState(() => _choix = s.first),
                ),
                const SizedBox(height: 24),

                _section('Palette'),
                _paletteRow(context, ext),
                const SizedBox(height: 24),

                _section('Typographie'),
                Text('Display Large', style: text.displayLarge),
                Text('Headline Medium', style: text.headlineMedium),
                Text('Title Large', style: text.titleLarge),
                Text('Body Medium — Plus Jakarta Sans, le texte courant de l\'interface.', style: text.bodyMedium),
                Text('Body Small — 12 sp minimum', style: text.bodySmall),
                Text('Label Large', style: text.labelLarge),
                const SizedBox(height: 8),
                Text(
                  'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 24,
                    height: 2,
                  ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                _section('Boutons'),
                FilledButton(onPressed: () {}, child: const Text('FilledButton')),
                const SizedBox(height: 8),
                ElevatedButton(onPressed: () {}, child: const Text('ElevatedButton')),
                const SizedBox(height: 8),
                OutlinedButton(onPressed: () {}, child: const Text('OutlinedButton')),
                const SizedBox(height: 8),
                TextButton(onPressed: () {}, child: const Text('TextButton')),
                const SizedBox(height: 24),

                _section('Icônes'),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    Icones.navHome, Icones.navQuran, Icones.navPrayer,
                    Icones.navDua, Icones.navLearn, Icones.mosque,
                    Icones.kaaba, Icones.tasbih, Icones.mushaf,
                    Icones.mihrab, Icones.qibla, Icones.calendarHijri,
                    Icones.prayerFajr, Icones.chevronRight, Icones.search,
                    Icones.settings, Icones.bookmark, Icones.share,
                  ].map((icon) => Icone(icon, size: 28)).toList(),
                ),
                const SizedBox(height: 24),

                _section('Carte'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Prochaine prière', style: text.labelMedium?.copyWith(color: ext.texteSecondaire)),
                        const SizedBox(height: 4),
                        Text('Asr · 15:38', style: text.headlineSmall),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(value: 0.65),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                _section('Chips'),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(label: const Text('Sourate'), selected: true, onSelected: (_) {}),
                    FilterChip(label: const Text('Juz'), selected: false, onSelected: (_) {}),
                    FilterChip(label: const Text('Page'), selected: false, onSelected: (_) {}),
                  ],
                ),
                const SizedBox(height: 24),

                _section('Accents (or & terre cuite)'),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: ext.gold,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text('Or', style: text.labelLarge?.copyWith(color: ext.onGold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: ext.terracotta,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text('Terre cuite', style: text.labelLarge?.copyWith(color: ext.onTerracotta)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Texte or : accent progression', style: text.bodyMedium?.copyWith(color: ext.texteOr)),
                Text('Texte de marque', style: text.bodyMedium?.copyWith(color: ext.texteMarque)),
                const SizedBox(height: 24),

                _section('SnackBar & Dialog'),
                Row(
                  children: [
                    FilledButton(
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Verset ajouté aux favoris')),
                      ),
                      child: const Text('SnackBar'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () => showDialog(
                        context: context,
                        builder: (_) => Theme(
                          data: _theme,
                          child: AlertDialog(
                            title: const Text('Supprimer la note ?'),
                            content: const Text('Cette action est irréversible.'),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
                              FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Supprimer')),
                            ],
                          ),
                        ),
                      ),
                      child: const Text('Dialog'),
                    ),
                  ],
                ),
                const SizedBox(height: 100),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _navIndex,
              onDestinationSelected: (i) => setState(() => _navIndex = i),
              destinations: [
                NavigationDestination(icon: Icone(Icones.navHome), label: 'Accueil'),
                NavigationDestination(icon: Icone(Icones.navQuran), label: 'Coran'),
                NavigationDestination(icon: Icone(Icones.navPrayer), label: 'Prière'),
                NavigationDestination(icon: Icone(Icones.navDua), label: 'Du\'a'),
                NavigationDestination(icon: Icone(Icones.navLearn), label: 'Apprendre'),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      );

  Widget _paletteRow(BuildContext context, CouleursManarat ext) {
    final cs = Theme.of(context).colorScheme;
    final swatches = <(String, Color, Color)>[
      ('primary', cs.primary, cs.onPrimary),
      ('primaryCont.', cs.primaryContainer, cs.onPrimaryContainer),
      ('surface', cs.surface, cs.onSurface),
      ('surfaceHaut', ext.surfaceHaut, cs.onSurface),
      ('gold', ext.gold, ext.onGold),
      ('terracotta', ext.terracotta, ext.onTerracotta),
      ('error', cs.error, cs.onError),
      ('outline', cs.outline, cs.onSurface),
    ];

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: swatches.map((s) {
        return Container(
          width: 80,
          height: 60,
          decoration: BoxDecoration(
            color: s.$2,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: cs.outline.withAlpha(60)),
          ),
          alignment: Alignment.center,
          child: Text(
            s.$1,
            style: TextStyle(color: s.$3, fontSize: 9, fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
        );
      }).toList(),
    );
  }
}
