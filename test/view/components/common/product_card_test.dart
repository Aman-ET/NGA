import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/view/components/common/product_card.dart';

void main() {
  group('ProductCard Tests', () {
    testWidgets('Displays product info and badge when provided', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ProductCard(
              title: 'Organic Broccoli',
              priceText: '\$2.99',
              badgeText: '-30%',
            ),
          ),
        ),
      );

      expect(find.text('Organic Broccoli'), findsOneWidget);
      expect(find.text('\$2.99'), findsOneWidget);
      expect(find.text('-30%'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('Hides badge when badgeText is null', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ProductCard(
              title: 'Heirloom Tomatoes',
              priceText: '\$3.99',
            ),
          ),
        ),
      );

      expect(find.text('-30%'), findsNothing);
      expect(find.text('Heirloom Tomatoes'), findsOneWidget);
    });

    testWidgets('Works safely inside an unbounded vertical ListView', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(
              children: const [
                ProductCard(
                  title: 'Standalone Card',
                  priceText: '\$1.99',
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Standalone Card'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Triggers onTap and quantity callbacks', (tester) async {
      bool cardTapped = false;
      int quantity = 1;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductCard(
              title: 'Almond Milk',
              priceText: '\$3.49',
              badgeText: '-20%',
              quantity: quantity,
              onTap: () => cardTapped = true,
              onQuantityChanged: (value) => quantity = value,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Almond Milk'));
      expect(cardTapped, isTrue);

      await tester.tap(find.byKey(const ValueKey('product-qty-increase')));
      expect(quantity, 2);

      await tester.tap(find.byKey(const ValueKey('product-qty-decrease')));
      expect(quantity, 0);
    });
  });
}
