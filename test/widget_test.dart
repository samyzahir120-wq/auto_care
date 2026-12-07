import 'package:flutter_test/flutter_test.dart';
import 'package:auto_care/main.dart';

void main() {
  testWidgets('Test de la page accueil Auto Care',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AutoCareApp());

    expect(find.text('Auto Care'), findsOneWidget);
    expect(find.text('Bienvenue !'), findsOneWidget);
    expect(
      find.text('Gérez facilement vos véhicules.'),
      findsOneWidget,
    );
  });
}