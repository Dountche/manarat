// GÉNÉRÉ par build.py — ne pas éditer à la main.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Catalogue des icônes Manâra (SVG, trait 2px, grille 24).
enum AppIcons {
  arabic('arabic'),
  audio('audio'),
  bell('bell'),
  bookmark('bookmark'),
  calendar('calendar'),
  calendarHijri('calendar_hijri'),
  check('check'),
  checkCircle('check_circle'),
  chevronDown('chevron_down'),
  chevronLeft('chevron_left', directional: true),
  chevronRight('chevron_right', directional: true),
  clock('clock'),
  close('close'),
  cloudDownload('cloud_download'),
  copy('copy'),
  courses('courses'),
  discover('discover'),
  download('download'),
  dua('dua'),
  errorCircle('error_circle'),
  eye('eye'),
  favorite('favorite'),
  file('file'),
  goal('goal'),
  headphones('headphones'),
  history('history'),
  info('info'),
  kaaba('kaaba'),
  location('location'),
  lock('lock'),
  logout('logout'),
  manara('manara'),
  menu('menu'),
  mihrab('mihrab'),
  more('more'),
  mosque('mosque'),
  mushaf('mushaf'),
  navBack('nav_back', directional: true),
  navDua('nav_dua'),
  navHome('nav_home'),
  navLearn('nav_learn'),
  navPrayer('nav_prayer'),
  navQuran('nav_quran'),
  notes('notes'),
  offline('offline'),
  pause('pause'),
  play('play'),
  prayerAsr('prayer_asr'),
  prayerChourouq('prayer_chourouq'),
  prayerDhuhr('prayer_dhuhr'),
  prayerFajr('prayer_fajr'),
  prayerIsha('prayer_isha'),
  prayerMaghrib('prayer_maghrib'),
  progress('progress'),
  qibla('qibla'),
  quiz('quiz'),
  refresh('refresh'),
  repeat('repeat'),
  report('report'),
  rubElHizb('rub_el_hizb'),
  search('search'),
  settings('settings'),
  share('share'),
  shield('shield'),
  skipNext('skip_next', directional: true),
  skipPrev('skip_prev', directional: true),
  star('star'),
  streak('streak'),
  tasbih('tasbih'),
  textSize('text_size'),
  theme('theme'),
  trophy('trophy'),
  user('user'),
  video('video'),
  volume('volume');

  const AppIcons(this.assetName, {this.directional = false});

  /// Nom du fichier dans assets/icons/ (sans extension).
  final String assetName;

  /// Vrai si l'icône doit être inversée en mode droite-à-gauche (flèches, chevrons).
  final bool directional;
}

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size = 24,
    this.color,
    this.semanticLabel,
  });

  final AppIcons icon;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    Widget w = SvgPicture.asset(
      'assets/icons/${icon.assetName}.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
    );
    if (icon.directional && Directionality.of(context) == TextDirection.rtl) {
      w = Transform.flip(flipX: true, child: w);
    }
    return w;
  }
}
