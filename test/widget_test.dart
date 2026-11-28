import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/bd/base.dart';
import 'package:manarat/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await ouvrirServices(bdTest: BaseDonnees.pourTest(NativeDatabase.memory()));
    await tester.pumpWidget(const AppManarat());
    await tester.pump();
    expect(find.text('Accueil'), findsWidgets);
  });
}
