import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:manarat/core/db/app_database.dart';
import 'package:manarat/core/theme/app_colors.dart';
import 'package:manarat/features/prayer/tracking_repository.dart';
import 'package:manarat/l10n/app_localizations.dart';

class PrayerTrackingView extends StatefulWidget {
  const PrayerTrackingView({super.key});

  @override
  State<PrayerTrackingView> createState() => _PrayerTrackingViewState();
}

class _PrayerTrackingViewState extends State<PrayerTrackingView> {
  late final AppDatabase _db;
  late final TrackingRepository _repo;

  late HijriCalendar _currentHijri;
  late int _displayYear;
  late int _displayMonth;
  DateTime _selectedDay = DateTime.now();

  Map<DateTime, int> _prayerCounts = {};
  Set<DateTime> _fastDays = {};
  Map<String, bool> _todayPrayers = {};
  int _streak = 0;
  bool _todayFasted = false;

  static const _prayerKeys = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];

  @override
  void initState() {
    super.initState();
    HijriCalendar.setLocal('ar');
    _db = AppDatabase();
    _repo = TrackingRepository(_db);
    _currentHijri = HijriCalendar.now();
    _displayYear = _currentHijri.hYear;
    _displayMonth = _currentHijri.hMonth;
    _loadData();
  }

  @override
  void dispose() {
    _db.close();
    super.dispose();
  }

  Future<void> _loadData() async {
    final gregDays = _getGregorianDaysForHijriMonth(_displayYear, _displayMonth);
    if (gregDays.isEmpty) return;

    final firstGreg = gregDays.first;
    final lastGreg = gregDays.last;

    final counts = <DateTime, int>{};
    final fasts = <DateTime>{};

    for (var month = firstGreg.month; month <= lastGreg.month + (lastGreg.year > firstGreg.year ? 12 : 0); month++) {
      final y = firstGreg.year + (month > 12 ? 1 : 0);
      final m = month > 12 ? month - 12 : month;
      final mc = await _repo.getPrayerCountsForMonth(y, m);
      counts.addAll(mc);
      final fc = await _repo.getFastDaysForMonth(y, m);
      fasts.addAll(fc);
    }

    final today = await _repo.getPrayersForDay(_selectedDay);
    final streak = await _repo.getCurrentStreak();
    final dayKey = DateTime(_selectedDay.year, _selectedDay.month, _selectedDay.day);

    if (mounted) {
      setState(() {
        _prayerCounts = counts;
        _fastDays = fasts;
        _todayPrayers = today;
        _streak = streak;
        _todayFasted = fasts.contains(dayKey);
      });
    }
  }

  List<DateTime> _getGregorianDaysForHijriMonth(int hYear, int hMonth) {
    final hijri = HijriCalendar();
    hijri.hYear = hYear;
    hijri.hMonth = hMonth;
    hijri.hDay = 1;
    final daysInMonth = hijri.getDaysInMonth(hYear, hMonth);

    final days = <DateTime>[];
    for (var d = 1; d <= daysInMonth; d++) {
      final greg = hijri.hijriToGregorian(hYear, hMonth, d);
      days.add(DateTime(greg.year, greg.month, greg.day));
    }
    return days;
  }

  Future<void> _togglePrayer(String key) async {
    await _repo.togglePrayer(_selectedDay, key);
    await _loadData();
  }

  Future<void> _toggleFast() async {
    await _repo.toggleFast(_selectedDay, 'voluntary');
    await _loadData();
  }

  void _changeMonth(int delta) {
    var m = _displayMonth + delta;
    var y = _displayYear;
    if (m > 12) {
      m = 1;
      y++;
    } else if (m < 1) {
      m = 12;
      y--;
    }
    setState(() {
      _displayMonth = m;
      _displayYear = y;
    });
    _loadData();
  }

  void _selectDay(DateTime day) {
    setState(() {
      _selectedDay = day;
    });
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<ManaraColors>()!;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        _buildStatsStrip(s, theme, colors),
        const SizedBox(height: 16),
        _buildHijriCalendar(theme, colors),
        const SizedBox(height: 16),
        _buildDayPrayers(s, theme, colors),
        const SizedBox(height: 16),
        _buildFastingToggle(s, theme, colors),
      ],
    );
  }

  Widget _buildStatsStrip(S s, ThemeData theme, ManaraColors colors) {
    final todayCount = _todayPrayers.values.where((v) => v).length;
    final monthTotal = _prayerCounts.values.fold<int>(0, (a, b) => a + b);
    final hijri = HijriCalendar();
    final daysInMonth = hijri.getDaysInMonth(_displayYear, _displayMonth);
    final monthMax = daysInMonth * 5;
    final fastCount = _fastDays.length;

    return SizedBox(
      height: 72,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _StatChip(
            label: s.trackingToday,
            value: '$todayCount / 5',
            color: theme.colorScheme.primary,
            theme: theme,
          ),
          const SizedBox(width: 10),
          _StatChip(
            label: _hijriMonthName(_displayMonth),
            value: '$monthTotal / $monthMax',
            color: colors.gold,
            theme: theme,
          ),
          const SizedBox(width: 10),
          _StatChip(
            label: s.trackingStreak,
            value: s.trackingDays(_streak),
            color: colors.terracotta,
            theme: theme,
          ),
          const SizedBox(width: 10),
          _StatChip(
            label: s.trackingFasting,
            value: s.trackingDays(fastCount),
            color: theme.colorScheme.primary,
            theme: theme,
          ),
        ],
      ),
    );
  }

  Widget _buildHijriCalendar(ThemeData theme, ManaraColors colors) {
    final hijri = HijriCalendar();
    final daysInMonth = hijri.getDaysInMonth(_displayYear, _displayMonth);
    final firstGreg = hijri.hijriToGregorian(_displayYear, _displayMonth, 1);
    final startWeekday = firstGreg.weekday;

    final now = DateTime.now();
    final todayKey = DateTime(now.year, now.month, now.day);
    final todayHijri = HijriCalendar.fromDate(now);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => _changeMonth(-1),
                  icon: const Icon(Icons.chevron_left),
                  iconSize: 20,
                ),
                Column(
                  children: [
                    Text(
                      '${_hijriMonthName(_displayMonth)} $_displayYear',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      _gregRangeLabel(hijri, daysInMonth),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => _changeMonth(1),
                  icon: const Icon(Icons.chevron_right),
                  iconSize: 20,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: ['L', 'M', 'M', 'J', 'V', 'S', 'D']
                  .map((d) => Expanded(
                        child: Center(
                          child: Text(
                            d,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 4),
            ..._buildCalendarRows(
              theme, colors, hijri, daysInMonth, startWeekday,
              todayKey, todayHijri,
            ),
          ],
        ),
      ),
    );
  }

  String _gregRangeLabel(HijriCalendar hijri, int daysInMonth) {
    final first = hijri.hijriToGregorian(_displayYear, _displayMonth, 1);
    final last = hijri.hijriToGregorian(_displayYear, _displayMonth, daysInMonth);
    final months = ['', 'Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Jun',
        'Jul', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc'];
    if (first.month == last.month) {
      return '${first.day}-${last.day} ${months[first.month]} ${first.year}';
    }
    return '${first.day} ${months[first.month]} - ${last.day} ${months[last.month]} ${last.year}';
  }

  List<Widget> _buildCalendarRows(
    ThemeData theme,
    ManaraColors colors,
    HijriCalendar hijri,
    int daysInMonth,
    int startWeekday,
    DateTime todayKey,
    HijriCalendar todayHijri,
  ) {
    final rows = <Widget>[];
    final offset = (startWeekday - 1 + 7) % 7;
    var dayNum = 1;

    for (var row = 0; row < 6 && dayNum <= daysInMonth; row++) {
      final cells = <Widget>[];
      for (var col = 0; col < 7; col++) {
        if ((row == 0 && col < offset) || dayNum > daysInMonth) {
          cells.add(const Expanded(child: SizedBox(height: 44)));
          continue;
        }

        final greg = hijri.hijriToGregorian(_displayYear, _displayMonth, dayNum);
        final dayKey = DateTime(greg.year, greg.month, greg.day);
        final count = _prayerCounts[dayKey] ?? 0;
        final fasted = _fastDays.contains(dayKey);
        final isToday = todayHijri.hYear == _displayYear &&
            todayHijri.hMonth == _displayMonth &&
            todayHijri.hDay == dayNum;
        final isSelected = dayKey ==
            DateTime(_selectedDay.year, _selectedDay.month, _selectedDay.day);
        final d = dayNum;

        Color bgColor;
        if (count == 5) {
          bgColor = theme.colorScheme.primary.withAlpha(180);
        } else if (count >= 3) {
          bgColor = theme.colorScheme.primary.withAlpha(80);
        } else if (count >= 1) {
          bgColor = theme.colorScheme.primary.withAlpha(35);
        } else {
          bgColor = Colors.transparent;
        }

        cells.add(Expanded(
          child: GestureDetector(
            onTap: () => _selectDay(greg),
            child: Container(
              height: 44,
              margin: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(8),
                border: isSelected
                    ? Border.all(color: theme.colorScheme.primary, width: 2)
                    : isToday
                        ? Border.all(color: colors.gold, width: 1.5)
                        : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$d',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                      color: count == 5
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  if (fasted)
                    Container(
                      width: 5,
                      height: 5,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        color: colors.gold,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ));
        dayNum++;
      }
      rows.add(Row(children: cells));
    }
    return rows;
  }

  Widget _buildDayPrayers(S s, ThemeData theme, ManaraColors colors) {
    final now = DateTime.now();
    final isToday = _selectedDay.day == now.day &&
        _selectedDay.month == now.month &&
        _selectedDay.year == now.year;
    final selectedHijri = HijriCalendar.fromDate(_selectedDay);
    final dayLabel = isToday
        ? s.trackingToday
        : '${selectedHijri.hDay} ${_hijriMonthName(selectedHijri.hMonth)}';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$dayLabel — ${s.prayerTimes}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _prayerKeys.map((key) {
                final done = _todayPrayers[key] ?? false;
                return _PrayerCheckButton(
                  label: _shortLabel(key),
                  done: done,
                  onTap: () => _togglePrayer(key),
                  theme: theme,
                  colors: colors,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFastingToggle(S s, ThemeData theme, ManaraColors colors) {
    return Card(
      child: InkWell(
        onTap: _toggleFast,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _todayFasted
                      ? colors.gold
                      : colors.textSecondary.withAlpha(50),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _todayFasted ? Icons.check : Icons.wb_sunny_outlined,
                  size: 20,
                  color: _todayFasted ? colors.onGold : colors.textSecondary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.trackingFasting,
                        style: theme.textTheme.titleSmall),
                    Text(
                      _todayFasted ? s.trackingFastRecorded : s.trackingFastTap,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.textSecondary,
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

  String _shortLabel(String key) {
    switch (key) {
      case 'fajr':
        return 'F';
      case 'dhuhr':
        return 'D';
      case 'asr':
        return 'A';
      case 'maghrib':
        return 'M';
      case 'isha':
        return 'I';
      default:
        return key[0].toUpperCase();
    }
  }

  String _hijriMonthName(int month) {
    const names = [
      '',
      'Mouharram',
      'Safar',
      'Rabiʿ al-Awwal',
      'Rabiʿ ath-Thani',
      'Joumada al-Oula',
      'Joumada ath-Thania',
      'Rajab',
      'Chaʿbane',
      'Ramadan',
      'Chawwal',
      'Dhoul Qi\'da',
      'Dhoul Hijja',
    ];
    return names[month];
  }
}

class _PrayerCheckButton extends StatelessWidget {
  const _PrayerCheckButton({
    required this.label,
    required this.done,
    required this.onTap,
    required this.theme,
    required this.colors,
  });

  final String label;
  final bool done;
  final VoidCallback onTap;
  final ThemeData theme;
  final ManaraColors colors;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: done
              ? theme.colorScheme.primary
              : colors.textSecondary.withAlpha(30),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: done
              ? Icon(Icons.check, size: 20,
                  color: theme.colorScheme.onPrimary)
              : Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
    required this.theme,
  });

  final String label;
  final String value;
  final Color color;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withAlpha(60)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: color.withAlpha(180),
            ),
          ),
        ],
      ),
    );
  }
}
