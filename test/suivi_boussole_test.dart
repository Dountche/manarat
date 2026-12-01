import 'dart:async';

import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/modules/priere/services/boussole.dart';
import 'package:manarat/modules/priere/services/suivi_boussole.dart';

void main() {
  CompassEvent evenement(double cap, [double precision = 15]) =>
      CompassEvent.fromList([cap, cap, precision]);

  testWidgets('le capteur n\'est lu qu\'entre démarrer et arrêter', (tester) async {
    final flux = StreamController<CompassEvent>.broadcast();
    final boussole = SuiviBoussole(flux: () => flux.stream);
    expect(flux.hasListener, isFalse);

    boussole.demarrer();
    expect(flux.hasListener, isTrue);
    flux.add(evenement(30));
    await tester.pump();
    expect(boussole.enDirect, isTrue);
    expect(boussole.cap, closeTo(30, 1e-6));

    boussole.arreter();
    expect(flux.hasListener, isFalse);
    flux.add(evenement(90));
    await tester.pump();
    expect(boussole.cap, closeTo(30, 1e-6));

    boussole.dispose();
    await flux.close();
  });

  testWidgets('cap absent : ignoré', (tester) async {
    final flux = StreamController<CompassEvent>.broadcast();
    final boussole = SuiviBoussole(flux: () => flux.stream)..demarrer();
    flux.add(CompassEvent.fromList(null));
    await tester.pump();
    expect(boussole.enDirect, isFalse);
    boussole.dispose();
    await flux.close();
  });

  testWidgets('aucun cap : une relance, puis direction statique', (tester) async {
    var abonnements = 0;
    final flux = StreamController<CompassEvent>.broadcast(onListen: () => abonnements++);
    final boussole = SuiviBoussole(flux: () => flux.stream)..demarrer();

    await tester.pump(const Duration(seconds: 5));
    expect(abonnements, 2);
    expect(boussole.indisponible, isFalse);

    await tester.pump(const Duration(seconds: 4));
    expect(boussole.indisponible, isTrue);

    boussole.dispose();
    await flux.close();
  });

  testWidgets('flux figé après des données : réabonnement, jamais « indisponible »', (tester) async {
    var abonnements = 0;
    final flux = StreamController<CompassEvent>.broadcast(onListen: () => abonnements++);
    final boussole = SuiviBoussole(flux: () => flux.stream)..demarrer();
    flux.add(evenement(10));
    await tester.pump();

    await tester.pump(const Duration(seconds: 7));
    expect(abonnements, 2);
    expect(boussole.indisponible, isFalse);
    expect(boussole.enDirect, isTrue);

    boussole.dispose();
    await flux.close();
  });

  testWidgets('précision du capteur → fiabilité', (tester) async {
    final flux = StreamController<CompassEvent>.broadcast();
    final boussole = SuiviBoussole(flux: () => flux.stream)..demarrer();
    flux.add(evenement(10, 45));
    await tester.pump();
    expect(boussole.fiabilite, FiabiliteBoussole.faible);
    boussole.dispose();
    await flux.close();
  });
}
