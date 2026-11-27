import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_theme.dart';
import '../../core/ui/app_icon.dart';

class ThemePreviewPage extends StatefulWidget {
  const ThemePreviewPage({super.key});

  @override
  State<ThemePreviewPage> createState() => _ThemePreviewPageState();
}

class _ThemePreviewPageState extends State<ThemePreviewPage> {
  AppThemeChoice _choice = AppThemeChoice.light;
  bool _rtl = false;
  int _navIndex = 0;

  ThemeData get _theme => switch (_choice) {
        AppThemeChoice.light || AppThemeChoice.system => AppTheme.light,
        AppThemeChoice.dark => AppTheme.dark,
        AppThemeChoice.reading => AppTheme.reading,
      };

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _theme,
      child: Directionality(
        textDirection: _rtl ? TextDirection.rtl : TextDirection.ltr,
        child: Builder(builder: (context) {
          final theme = Theme.of(context);
          final ext = theme.extension<ManaraColors>()!;
          final text = theme.textTheme;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Manâra — Aperçu du thème'),
              actions: [
                IconButton(
                  icon: Icon(_rtl ? Icons.format_textdirection_l_to_r : Icons.format_textdirection_r_to_l),
                  onPressed: () => setState(() => _rtl = !_rtl),
                  tooltip: _rtl ? 'Passer en LTR' : 'Passer en RTL',
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Theme selector
                _section('Thème'),
                SegmentedButton<AppThemeChoice>(
                  segments: const [
                    ButtonSegment(value: AppThemeChoice.light, label: Text('Clair')),
                    ButtonSegment(value: AppThemeChoice.dark, label: Text('Sombre')),
                    ButtonSegment(value: AppThemeChoice.reading, label: Text('Lecture')),
                  ],
                  selected: {_choice},
                  onSelectionChanged: (s) => setState(() => _choice = s.first),
                ),
                const SizedBox(height: 24),

                // Palette
                _section('Palette'),
                _paletteRow(context, ext),
                const SizedBox(height: 24),

                // Typography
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

                // Buttons
                _section('Boutons'),
                FilledButton(onPressed: () {}, child: const Text('FilledButton')),
                const SizedBox(height: 8),
                ElevatedButton(onPressed: () {}, child: const Text('ElevatedButton')),
                const SizedBox(height: 8),
                OutlinedButton(onPressed: () {}, child: const Text('OutlinedButton')),
                const SizedBox(height: 8),
                TextButton(onPressed: () {}, child: const Text('TextButton')),
                const SizedBox(height: 24),

                // Icons (AppIcon)
                _section('Icônes (AppIcon)'),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    AppIcons.navHome,
                    AppIcons.navQuran,
                    AppIcons.navPrayer,
                    AppIcons.navDua,
                    AppIcons.navLearn,
                    AppIcons.mosque,
                    AppIcons.kaaba,
                    AppIcons.tasbih,
                    AppIcons.mushaf,
                    AppIcons.mihrab,
                    AppIcons.qibla,
                    AppIcons.calendarHijri,
                    AppIcons.prayerFajr,
                    AppIcons.chevronRight,
                    AppIcons.search,
                    AppIcons.settings,
                    AppIcons.bookmark,
                    AppIcons.share,
                  ].map((icon) => AppIcon(icon, size: 28)).toList(),
                ),
                const SizedBox(height: 24),

                // Cards
                _section('Carte'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Prochaine prière', style: text.labelMedium?.copyWith(color: ext.textSecondary)),
                        const SizedBox(height: 4),
                        Text('Asr · 15:38', style: text.headlineSmall),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(value: 0.65),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Chips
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

                // Input
                _section('Champ de texte'),
                const TextField(decoration: InputDecoration(labelText: 'Rechercher un verset…', prefixIcon: Icon(Icons.search))),
                const SizedBox(height: 24),

                // ListTile
                _section('ListTile'),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: AppIcon(AppIcons.navQuran, size: 24),
                        title: const Text('Al-Fâtiha'),
                        subtitle: const Text('7 versets'),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                      const Divider(),
                      ListTile(
                        leading: AppIcon(AppIcons.navQuran, size: 24),
                        title: const Text('Al-Baqara'),
                        subtitle: const Text('286 versets'),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Switch & Slider
                _section('Switch & Slider'),
                SwitchListTile(
                  title: const Text('Mode sombre'),
                  value: _choice == AppThemeChoice.dark,
                  onChanged: (v) => setState(() => _choice = v ? AppThemeChoice.dark : AppThemeChoice.light),
                ),
                Slider(value: 0.5, onChanged: (_) {}),
                const SizedBox(height: 24),

                // Gold / Terracotta accents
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
                Text('Texte or : accent progression', style: text.bodyMedium?.copyWith(color: ext.goldText)),
                Text('Texte primaire de marque', style: text.bodyMedium?.copyWith(color: ext.primaryText)),
                const SizedBox(height: 24),

                // Snackbar / Dialog demo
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
                NavigationDestination(icon: AppIcon(AppIcons.navHome), label: 'Accueil'),
                NavigationDestination(icon: AppIcon(AppIcons.navQuran), label: 'Coran'),
                NavigationDestination(icon: AppIcon(AppIcons.navPrayer), label: 'Prière'),
                NavigationDestination(icon: AppIcon(AppIcons.navDua), label: 'Du\'a'),
                NavigationDestination(icon: AppIcon(AppIcons.navLearn), label: 'Apprendre'),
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

  Widget _paletteRow(BuildContext context, ManaraColors ext) {
    final cs = Theme.of(context).colorScheme;
    final swatches = <(String, Color, Color)>[
      ('primary', cs.primary, cs.onPrimary),
      ('primaryCont.', cs.primaryContainer, cs.onPrimaryContainer),
      ('surface', cs.surface, cs.onSurface),
      ('surfaceHigh', ext.surfaceHigh, cs.onSurface),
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
