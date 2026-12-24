import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/models/product.dart';
import 'package:nga/view/components/common/product_carousel_section.dart';

void main() {
  group('ProductCarouselSection Tests', () {
    const sampleProducts = [
      Product(
        id: '1',
        name: 'Organic Broccoli',
        price: 2.99,
        discountPercentage: 30,
      ),
      Product(
        id: '2',
        name: 'Almond Milk',
        price: 3.49,
      ),
    ];

    testWidgets('Renders deals with discount badges and forwards events', (
      tester,
    ) async {
      Product? tappedProduct;
      int? updatedQty;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductCarouselSection(
              title: 'Best Deals',
              products: sampleProducts,
              quantities: const {'1': 2},
              priceFormatter: (price) => '\$${price.toStringAsFixed(2)}',
              showDiscountBadge: true,
              onProductTap: (product) => tappedProduct = product,
              onQuantityChanged: (_, qty) => updatedQty = qty,
            ),
          ),
        ),
      );

      expect(find.text('Best Deals'), findsOneWidget);
      expect(find.text('-30%'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.text('Organic Broccoli'));
      expect(tappedProduct?.id, '1');

      await tester.tap(find.byKey(const ValueKey('product-qty-increase')).first);
      expect(updatedQty, 3);
    });

    testWidgets('Shows loading, empty, and error states', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductCarouselSection(
              title: 'Best Deals',
              products: const [],
              quantities: const {},
              priceFormatter: (p) => '\$$p',
              isLoading: true,
            ),
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductCarouselSection(
              title: 'Best Deals',
              products: const [],
              quantities: const {},
              priceFormatter: (p) => '\$$p',
              emptyMessage: 'Nothing here',
            ),
          ),
        ),
      );
      expect(find.text('Nothing here'), findsOneWidget);

      bool retried = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductCarouselSection(
              title: 'Best Deals',
              products: const [],
              quantities: const {},
              priceFormatter: (p) => '\$$p',
              errorMessage: 'Failed to load',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );
      expect(find.text('Failed to load'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      expect(retried, isTrue);
    });
  });
}
