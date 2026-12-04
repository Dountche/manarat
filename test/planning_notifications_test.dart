import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/modules/priere/services/planning_notifications.dart';

void main() {
  final calcul = CalculPriere();
  ResultatHoraires abidjan(DateTime jour) =>
      calcul.calculer(latitude: 5.35, longitude: -4.01, date: jour);

  List<NotificationPlanifiee> generer(
    DateTime maintenant, {
    int rappel = 0,
    bool Function(String)? active,
  }) =>
      genererPlanning(
        maintenant: maintenant,
        horairesDuJour: abidjan,
        notificationActive: active ?? (_) => true,
        rappelAvantMinutes: rappel,
      );

  test('6 jours × 5 prières, sans rappel : 30 adhans', () {
    final planning = generer(DateTime(2026, 12, 1, 0, 30));
    expect(planning.length, 30);
    expect(planning.every((n) => n.type == TypeNotification.adhan), isTrue);
  });

  test('heure exacte de chaque prière', () {
    final jour = DateTime(2026, 12, 1);
    final planning = generer(DateTime(2026, 12, 1, 0, 30));
    final horaires = abidjan(jour);
    expect(planning.first.clePriere, 'fajr');
    expect(planning.first.instant, horaires.fajr);
    expect(planning[4].clePriere, 'isha');
    expect(planning[4].instant, horaires.isha);
  });

  test('rappel avant : un rappel par prière, exactement N minutes avant', () {
    final planning = generer(DateTime(2026, 12, 1, 0, 30), rappel: 10);
    final rappels = planning.where((n) => n.type == TypeNotification.rappel).toList();
    expect(rappels.length, 30);
    for (final r in rappels) {
      expect(r.heurePriere.difference(r.instant), const Duration(minutes: 10));
    }
  });

  test('ordre chronologique strict', () {
    final planning = generer(DateTime(2026, 12, 1, 0, 30), rappel: 15);
    for (var i = 1; i < planning.length; i++) {
      expect(planning[i].instant.isAfter(planning[i - 1].instant), isTrue);
    }
  });

  test('fenêtre glissante : rien dans le passé', () {
    final horaires = abidjan(DateTime(2026, 12, 1));
    final maintenant = horaires.dhuhr.add(const Duration(minutes: 1));
    final planning = generer(maintenant);
    expect(planning.every((n) => n.instant.isAfter(maintenant)), isTrue);
    // Il reste Asr, Maghrib, Isha aujourd'hui, puis 5 jours complets.
    expect(planning.length, 3 + 5 * 5);
    expect(planning.first.clePriere, 'asr');
  });

  test('après Isha : la première notification est le Fajr du lendemain', () {
    final horaires = abidjan(DateTime(2026, 12, 1));
    final planning = generer(horaires.isha.add(const Duration(minutes: 1)));
    expect(planning.first.clePriere, 'fajr');
    expect(planning.first.instant.day, 2);
  });

  test('rappel déjà passé mais prière à venir : seul l\'adhan reste', () {
    final horaires = abidjan(DateTime(2026, 12, 1));
    final maintenant = horaires.asr.subtract(const Duration(minutes: 5));
    final planning = generer(maintenant, rappel: 10);
    expect(planning.first.clePriere, 'asr');
    expect(planning.first.type, TypeNotification.adhan);
  });

  test('changement de mois et d\'année : jours consécutifs sans trou', () {
    final planning = generer(DateTime(2026, 12, 30, 0, 30));
    final fajrs = planning.where((n) => n.clePriere == 'fajr').map((n) => n.instant).toList();
    expect(fajrs.map((d) => '${d.month}/${d.day}').toList(),
        ['12/30', '12/31', '1/1', '1/2', '1/3', '1/4']);
    expect(fajrs.last.year, 2027);
  });

  test('prière désactivée : jamais programmée', () {
    final planning = generer(
      DateTime(2026, 12, 1, 0, 30),
      active: (cle) => cle != 'asr',
    );
    expect(planning.where((n) => n.clePriere == 'asr'), isEmpty);
    expect(planning.length, 24);
  });

  test('identifiants uniques', () {
    final planning = generer(DateTime(2026, 12, 1, 0, 30), rappel: 30);
    expect(planning.map((n) => n.id).toSet().length, planning.length);
  });

  test('jamais plus de 64 notifications en attente (limite iOS)', () {
    final planning = generer(DateTime(2026, 12, 1, 0, 0, 1), rappel: 30);
    expect(planning.length, lessThanOrEqualTo(64));
  });
}
