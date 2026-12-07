import 'package:flutter_test/flutter_test.dart';
import 'package:auto_care/main.dart';

void main() {
  testWidgets('Test accueil Auto Care', (WidgetTester tester) async {
    await tester.pumpWidget(const AutoCareApp());

    expect(find.text('Bonjour Samy'), findsOneWidget);
    expect(find.text('Honda Civic 2009'), findsOneWidget);
    expect(find.text('Actions rapides'), findsOneWidget);
  });
}