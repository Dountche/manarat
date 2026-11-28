import 'package:flutter_test/flutter_test.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await ouvrirServices();
    await tester.pumpWidget(const AppManarat());
    await tester.pump();
    expect(find.text('Accueil'), findsWidgets);
  });
}
