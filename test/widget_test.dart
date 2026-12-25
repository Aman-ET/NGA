import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/main.dart';

void main() {
  testWidgets(
    'App loads products via HomeViewModel and updates quantities interactively',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Cameron Williamson'), findsOneWidget);
      expect(find.text('Best Deals'), findsOneWidget);
      expect(find.text('Fresh from Farm'), findsOneWidget);
      expect(find.text('Organic Broccoli'), findsOneWidget);
      expect(find.text('Heirloom Tomatoes'), findsOneWidget);

      // Tap '+' on the first product card and verify ViewModel updates the UI.
      await tester.tap(find.byKey(const ValueKey('product-qty-increase')).first);
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
    },
  );
}
