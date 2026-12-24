import 'package:flutter_test/flutter_test.dart';
import 'package:nga/main.dart';

void main() {
  testWidgets('App renders HomeScreen with header and reusable sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Cameron Williamson'), findsOneWidget);
    expect(find.text('Best Deals'), findsOneWidget);
    expect(find.text('Fresh from Farm'), findsOneWidget);
    expect(find.text('Organic Broccoli'), findsOneWidget);
    expect(find.text('Heirloom Tomatoes'), findsOneWidget);
  });
}
