import 'package:flutter_test/flutter_test.dart';

import 'package:manarat/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const AppManarat());
    await tester.pumpAndSettle();
    expect(find.text('Accueil'), findsWidgets);
  });
}
