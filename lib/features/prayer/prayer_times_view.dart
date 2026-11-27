import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:manarat/core/theme/app_colors.dart';
import 'package:manarat/core/ui/app_icon.dart';
import 'package:manarat/features/prayer/prayer_service.dart';
import 'package:manarat/l10n/app_localizations.dart';

class PrayerTimesView extends StatefulWidget {
  const PrayerTimesView({super.key});

  @override
  State<PrayerTimesView> createState() => _PrayerTimesViewState();
}

class _PrayerTimesViewState extends State<PrayerTimesView> {
  final PrayerService _service = PrayerService();
  late PrayerTimeResult _times;
  late double _qiblaDirection;
  late Timer _timer;

  final double _latitude = 5.3600;
  final double _longitude = -4.0083;
  final String _locationName = 'Abidjan, Côte d\'Ivoire';

  PrayerMethod _method = PrayerMethod.muslimWorldLeague;
  AsrSchool _school = AsrSchool.standard;

  @override
  void initState() {
    super.initState();
    _recalculate();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  void _recalculate() {
    _times = _service.calculate(
      latitude: _latitude,
      longitude: _longitude,
      date: DateTime.now(),
      method: _method,
      asrSchool: _school,
    );
    _qiblaDirection = _service.qiblaDirection(
      latitude: _latitude,
      longitude: _longitude,
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<ManaraColors>()!;
    final now = DateTime.now();
    final nextPrayer = _times.nextPrayer(now);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        _buildCountdownCard(s, theme, nextPrayer, now),
        const SizedBox(height: 16),
        _buildPrayerTimesCard(s, theme, colors, nextPrayer, now),
        const SizedBox(height: 8),
        _buildLocationRow(s, theme, colors),
        const SizedBox(height: 24),
        _buildQiblaSection(s, theme, colors),
        const SizedBox(height: 24),
        _buildSettingsCard(s, theme, colors),
      ],
    );
  }

  Widget _buildCountdownCard(
    S s,
    ThemeData theme,
    PrayerTimeEntry? nextPrayer,
    DateTime now,
  ) {
    if (nextPrayer == null) {
      return Card(
        color: theme.colorScheme.primary,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Center(
            child: Text(
              s.prayerAllPassed,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      );
    }

    final diff = nextPrayer.time.difference(now);
    final hours = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);
    final countdown = hours > 0
        ? s.prayerCountdownH(hours, minutes.toString().padLeft(2, '0'))
        : s.prayerCountdownM(minutes);

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          children: [
            Text(
              s.prayerNextIn(_prayerLabel(s, nextPrayer.key)),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              countdown,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrayerTimesCard(
    S s,
    ThemeData theme,
    ManaraColors colors,
    PrayerTimeEntry? nextPrayer,
    DateTime now,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: _times.obligatory.map((entry) {
            final isNext = nextPrayer?.key == entry.key;
            final isPassed = entry.time.isBefore(now) && !isNext;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          _prayerLabel(s, entry.key),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: isNext
                                ? theme.colorScheme.primary
                                : isPassed
                                    ? colors.textSecondary
                                    : theme.colorScheme.onSurface,
                            fontWeight:
                                isNext ? FontWeight.w700 : FontWeight.w400,
                          ),
                        ),
                        if (isNext) ...[
                          const SizedBox(width: 6),
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Text(
                    _formatTime(entry.time),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: isNext
                          ? theme.colorScheme.primary
                          : isPassed
                              ? colors.textSecondary
                              : theme.colorScheme.onSurface,
                      fontWeight: isNext ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildLocationRow(S s, ThemeData theme, ManaraColors colors) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Row(
        children: [
          AppIcon(AppIcons.location, size: 16, color: colors.textSecondary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$_locationName · ${s.prayerLocationAuto}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQiblaSection(S s, ThemeData theme, ManaraColors colors) {
    final deg = _qiblaDirection;
    final direction = _cardinalDirection(deg);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              s.prayerQibla,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 200,
              height: 200,
              child: CustomPaint(
                painter: _QiblaPainter(
                  qiblaAngle: deg,
                  gold: colors.gold,
                  primary: theme.colorScheme.primary,
                  secondary: colors.textSecondary,
                  onSurface: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              s.prayerQiblaDirection(deg.toStringAsFixed(0), direction),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s.prayerQiblaInstruction,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard(S s, ThemeData theme, ManaraColors colors) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.prayerMethodLabel),
              trailing: Text(
                _methodDisplayName(_method),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              onTap: () => _showMethodPicker(s, theme),
            ),
            Divider(color: colors.textSecondary.withAlpha(40), height: 1),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.prayerSchoolLabel),
              trailing: Text(
                _school == AsrSchool.standard
                    ? s.prayerSchoolStandard
                    : s.prayerSchoolHanafi,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              onTap: () => _showSchoolPicker(s, theme),
            ),
          ],
        ),
      ),
    );
  }

  void _showMethodPicker(S s, ThemeData theme) {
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
                      s.prayerMethodLabel,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      controller: scrollCtrl,
                      children: PrayerMethod.values.map((m) {
                        return RadioListTile<PrayerMethod>(
                          value: m,
                          groupValue: _method,
                          title: Text(_methodDisplayName(m)),
                          onChanged: (val) {
                            setState(() {
                              _method = val!;
                              _recalculate();
                            });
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

  void _showSchoolPicker(S s, ThemeData theme) {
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
                  s.prayerSchoolLabel,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              RadioListTile<AsrSchool>(
                value: AsrSchool.standard,
                groupValue: _school,
                title: Text('${s.prayerSchoolStandard} (Shafi\'i, Maliki, Hanbali)'),
                onChanged: (val) {
                  setState(() {
                    _school = val!;
                    _recalculate();
                  });
                  Navigator.pop(ctx);
                },
              ),
              RadioListTile<AsrSchool>(
                value: AsrSchool.hanafi,
                groupValue: _school,
                title: Text(s.prayerSchoolHanafi),
                onChanged: (val) {
                  setState(() {
                    _school = val!;
                    _recalculate();
                  });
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

  String _methodDisplayName(PrayerMethod m) {
    switch (m) {
      case PrayerMethod.muslimWorldLeague:
        return 'Ligue islamique mondiale';
      case PrayerMethod.egyptian:
        return 'Autorité égyptienne';
      case PrayerMethod.karachi:
        return 'Université de Karachi';
      case PrayerMethod.ummAlQura:
        return 'Umm al-Qura (La Mecque)';
      case PrayerMethod.dubai:
        return 'Dubai';
      case PrayerMethod.qatar:
        return 'Qatar';
      case PrayerMethod.kuwait:
        return 'Koweït';
      case PrayerMethod.moonsightingCommittee:
        return 'Moonsighting Committee';
      case PrayerMethod.singapore:
        return 'Singapour';
      case PrayerMethod.turkey:
        return 'Turquie (Diyanet)';
      case PrayerMethod.tehran:
        return 'Institut géophysique de Téhéran';
      case PrayerMethod.northAmerica:
        return 'ISNA (Amérique du Nord)';
    }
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

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  String _cardinalDirection(double degrees) {
    const directions = ['N', 'N-E', 'E', 'S-E', 'S', 'S-O', 'O', 'N-O'];
    final index = ((degrees + 22.5) % 360 / 45).floor();
    return directions[index];
  }
}

class _QiblaPainter extends CustomPainter {
  _QiblaPainter({
    required this.qiblaAngle,
    required this.gold,
    required this.primary,
    required this.secondary,
    required this.onSurface,
  });

  final double qiblaAngle;
  final Color gold;
  final Color primary;
  final Color secondary;
  final Color onSurface;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;

    // Outer circle
    final circlePaint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius, circlePaint);

    // Cardinal direction marks
    final markPaint = Paint()
      ..color = secondary.withAlpha(120)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4 - math.pi / 2;
      final inner = i % 2 == 0 ? radius - 12 : radius - 8;
      final p1 = Offset(
        center.dx + math.cos(angle) * inner,
        center.dy + math.sin(angle) * inner,
      );
      final p2 = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
      canvas.drawLine(p1, p2, markPaint);
    }

    // Cardinal labels
    const labels = ['N', 'E', 'S', 'O'];
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2 - math.pi / 2;
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            color: secondary,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final pos = Offset(
        center.dx + math.cos(angle) * (radius - 22) - tp.width / 2,
        center.dy + math.sin(angle) * (radius - 22) - tp.height / 2,
      );
      tp.paint(canvas, pos);
    }

    // Qibla direction needle
    final qiblaRad = (qiblaAngle - 90) * math.pi / 180;

    // Main needle (gold = qibla direction)
    final needlePaint = Paint()..style = PaintingStyle.fill;
    needlePaint.color = gold;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(qiblaRad);
    final mainPath = Path()
      ..moveTo(0, -radius * 0.7)
      ..lineTo(10, 0)
      ..lineTo(-10, 0)
      ..close();
    canvas.drawPath(mainPath, needlePaint);

    // Back needle (primary green)
    needlePaint.color = primary;
    final backPath = Path()
      ..moveTo(0, radius * 0.7)
      ..lineTo(8, 0)
      ..lineTo(-8, 0)
      ..close();
    canvas.drawPath(backPath, needlePaint);
    canvas.restore();

    // Qibla marker on outer ring
    final markerAngle = qiblaRad;
    final markerPos = Offset(
      center.dx + math.cos(markerAngle) * (radius + 2),
      center.dy + math.sin(markerAngle) * (radius + 2),
    );
    final markerPaint = Paint()..color = gold;
    canvas.drawCircle(markerPos, 6, markerPaint);

    // Kaaba icon indicator (small diamond)
    final kaabaPaint = Paint()..color = onSurface;
    final kaabaPath = Path()
      ..moveTo(markerPos.dx, markerPos.dy - 4)
      ..lineTo(markerPos.dx + 3, markerPos.dy)
      ..lineTo(markerPos.dx, markerPos.dy + 4)
      ..lineTo(markerPos.dx - 3, markerPos.dy)
      ..close();
    canvas.drawPath(kaabaPath, kaabaPaint);

    // Center dot
    canvas.drawCircle(center, 5, Paint()..color = gold);
  }

  @override
  bool shouldRepaint(_QiblaPainter oldDelegate) =>
      qiblaAngle != oldDelegate.qiblaAngle;
}
