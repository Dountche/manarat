import 'package:drift/drift.dart';
import 'package:manarat/core/db/app_database.dart';

class TrackingRepository {
  final AppDatabase _db;

  TrackingRepository(this._db);

  // --- Prayer logs ---

  Future<void> togglePrayer(DateTime date, String prayerKey) async {
    final dayStart = _dayOf(date);
    final existing = await (_db.select(_db.prayerLogs)
          ..where((t) =>
              t.date.equals(dayStart) & t.prayerKey.equals(prayerKey)))
        .getSingleOrNull();

    if (existing != null) {
      if (existing.completed) {
        await (_db.delete(_db.prayerLogs)
              ..where((t) => t.id.equals(existing.id)))
            .go();
      } else {
        await (_db.update(_db.prayerLogs)
              ..where((t) => t.id.equals(existing.id)))
            .write(const PrayerLogsCompanion(completed: Value(true)));
      }
    } else {
      await _db.into(_db.prayerLogs).insert(PrayerLogsCompanion.insert(
            date: dayStart,
            prayerKey: prayerKey,
            completed: const Value(true),
          ));
    }
  }

  Future<Map<String, bool>> getPrayersForDay(DateTime date) async {
    final dayStart = _dayOf(date);
    final logs = await (_db.select(_db.prayerLogs)
          ..where((t) => t.date.equals(dayStart)))
        .get();

    final result = <String, bool>{};
    for (final log in logs) {
      result[log.prayerKey] = log.completed;
    }
    return result;
  }

  Future<Map<DateTime, int>> getPrayerCountsForMonth(
      int year, int month) async {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);

    final logs = await (_db.select(_db.prayerLogs)
          ..where(
              (t) => t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end) & t.completed.equals(true)))
        .get();

    final counts = <DateTime, int>{};
    for (final log in logs) {
      final day = _dayOf(log.date);
      counts[day] = (counts[day] ?? 0) + 1;
    }
    return counts;
  }

  // --- Fast logs ---

  Future<void> toggleFast(DateTime date, String type) async {
    final dayStart = _dayOf(date);
    final existing = await (_db.select(_db.fastLogs)
          ..where(
              (t) => t.date.equals(dayStart) & t.type.equals(type)))
        .getSingleOrNull();

    if (existing != null) {
      await (_db.delete(_db.fastLogs)
            ..where((t) => t.id.equals(existing.id)))
          .go();
    } else {
      await _db.into(_db.fastLogs).insert(FastLogsCompanion.insert(
            date: dayStart,
            type: type,
          ));
    }
  }

  Future<Set<DateTime>> getFastDaysForMonth(int year, int month) async {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);

    final logs = await (_db.select(_db.fastLogs)
          ..where(
              (t) => t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end)))
        .get();

    return logs.map((l) => _dayOf(l.date)).toSet();
  }

  // --- Stats ---

  Future<int> getCurrentStreak() async {
    var streak = 0;
    var day = DateTime.now();

    while (true) {
      final dayStart = _dayOf(day);
      final count = await (_db.select(_db.prayerLogs)
            ..where((t) =>
                t.date.equals(dayStart) & t.completed.equals(true)))
          .get();

      if (count.length == 5) {
        streak++;
        day = day.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  DateTime _dayOf(DateTime dt) => DateTime(dt.year, dt.month, dt.day);
}
