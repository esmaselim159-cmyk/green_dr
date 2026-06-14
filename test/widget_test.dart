import 'package:flutter_test/flutter_test.dart';
import 'package:green_dr/main.dart';

void main() {

  testWidgets('GreenDr app load test', (WidgetTester tester) async {
// Inflates the widget tree and triggers the initial frame of the application
    await tester.pumpWidget(const MyApp());
// Assert: Verifies that exactly one instance of MyApp exists in the widget tree
     expect(find.byType(MyApp), findsOneWidget);
  });
}