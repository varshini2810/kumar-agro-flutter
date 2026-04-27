import 'package:flutter_test/flutter_test.dart';
import 'package:kumar_agro_app/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const KumarAgroApp());

    // Verify the app renders with the welcome text
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
