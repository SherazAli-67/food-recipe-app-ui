import 'package:flutter_test/flutter_test.dart';
import 'package:food_recipe_app_ui/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Alena Sabyan'), findsOneWidget);
  });
}
