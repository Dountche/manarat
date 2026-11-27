import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/core/theme/app_colors.dart';
import 'package:manarat/core/ui/app_icon.dart';
import 'package:manarat/features/prayer/prayer_service.dart';
import 'package:manarat/l10n/app_localizations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<ManaraColors>()!;

    final service = PrayerService();
    final now = DateTime.now();
    final times = service.calculate(
      latitude: 5.3600,
      longitude: -4.0083,
      date: now,
    );
    final nextPrayer = times.nextPrayer(now);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          children: [
            _buildHeader(s, theme, colors),
            const SizedBox(height: 20),
            _buildNextPrayerCard(s, theme, colors, nextPrayer, now),
            const SizedBox(height: 20),
            _buildShortcutsGrid(s, theme, colors, context),
            const SizedBox(height: 20),
            _buildHadithCard(s, theme, colors),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(S s, ThemeData theme, ManaraColors colors) {
    return Row(
      children: [
        Expanded(
          child: Text(
            s.homeGreeting,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        CircleAvatar(
          radius: 20,
          backgroundColor: colors.surfaceHigh,
          child: AppIcon(AppIcons.user, size: 20,
              color: colors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildNextPrayerCard(
    S s,
    ThemeData theme,
    ManaraColors colors,
    PrayerTimeEntry? nextPrayer,
    DateTime now,
  ) {
    String label;
    String timeStr;
    String countdown;

    if (nextPrayer != null) {
      final diff = nextPrayer.time.difference(now);
      final hours = diff.inHours;
      final minutes = diff.inMinutes.remainder(60);
      label = _prayerLabel(s, nextPrayer.key);
      timeStr =
          '${nextPrayer.time.hour.toString().padLeft(2, '0')}:${nextPrayer.time.minute.toString().padLeft(2, '0')}';
      countdown = hours > 0
          ? s.prayerCountdownH(hours, minutes.toString().padLeft(2, '0'))
          : s.prayerCountdownM(minutes);
    } else {
      final tomorrow = now.add(const Duration(days: 1));
      final tomorrowTimes = PrayerService().calculate(
        latitude: 5.3600,
        longitude: -4.0083,
        date: tomorrow,
      );
      final fajr = tomorrowTimes.obligatory.first;
      label = _prayerLabel(s, fajr.key);
      timeStr =
          '${fajr.time.hour.toString().padLeft(2, '0')}:${fajr.time.minute.toString().padLeft(2, '0')}';
      final diff = fajr.time.difference(now);
      final hours = diff.inHours;
      final minutes = diff.inMinutes.remainder(60);
      countdown = hours > 0
          ? s.prayerCountdownH(hours, minutes.toString().padLeft(2, '0'))
          : s.prayerCountdownM(minutes);
    }

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              s.homeNextPrayer,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$label · $timeStr',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              countdown,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShortcutsGrid(
    S s,
    ThemeData theme,
    ManaraColors colors,
    BuildContext context,
  ) {
    final shortcuts = [
      _Shortcut(AppIcons.mushaf, s.navQuran, () => _goTab(context, 1)),
      _Shortcut(AppIcons.tasbih, s.duaTasbih, () => _goTab(context, 3)),
      _Shortcut(AppIcons.qibla, s.prayerQibla, () => _goTab(context, 2)),
      _Shortcut(AppIcons.dua, s.navDua, () => _goTab(context, 3)),
      _Shortcut(AppIcons.courses, s.learnCourses, () => _goTab(context, 4)),
      _Shortcut(AppIcons.discover, s.learnDiscover, () => _goTab(context, 4)),
    ];

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: shortcuts.map((sc) {
        return InkWell(
          onTap: sc.onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: colors.surfaceHigh,
                width: 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(sc.icon, size: 28, color: theme.colorScheme.primary),
                const SizedBox(height: 8),
                Text(
                  sc.label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHadithCard(S s, ThemeData theme, ManaraColors colors) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppIcon(AppIcons.mushaf, size: 18, color: colors.gold),
                const SizedBox(width: 8),
                Text(
                  s.homeHadithOfDay,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Le Prophète ﷺ a dit :',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '« Les actes ne valent que par les intentions, et chaque '
              'homme n\'aura que ce qu\'il a eu réellement l\'intention '
              'de faire. »',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Rapporté par Al-Bukhârî & Muslim — Livre des Révélations, '
              'hadith n°1',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goTab(BuildContext context, int index) {
    final shell = StatefulNavigationShell.maybeOf(context);
    shell?.goBranch(index);
  }

  String _prayerLabel(S s, String key) {
    switch (key) {
      case 'fajr':
        return s.prayerFajr;
      case 'dhuhr':
        return s.prayerDhuhr;
      case 'asr':
        return s.prayerAsr;
      case 'maghrib':
        return s.prayerMaghrib;
      case 'isha':
        return s.prayerIsha;
      default:
        return key;
    }
  }
}

class _Shortcut {
  final AppIcons icon;
  final String label;
  final VoidCallback onTap;

  const _Shortcut(this.icon, this.label, this.onTap);
}
