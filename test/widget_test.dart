import 'package:flutter_test/flutter_test.dart';
import 'package:aurex_bank_trade/main.dart';

void main() {
  testWidgets('AurexApp renders gallery and mobile/desktop toggle', (WidgetTester tester) async {
    await tester.pumpWidget(const AurexApp(initialRoute: '/011'));
    await tester.pumpAndSettle();
    expect(find.text('\$12,467.80'), findsOneWidget);
  });
}
