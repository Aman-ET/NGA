import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/view/components/common/quantity_stepper.dart';

void main() {
  group('QuantityStepper Tests', () {
    testWidgets('Calls onChanged when increasing and decreasing', (
      tester,
    ) async {
      int latest = 2;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: QuantityStepper(
              quantity: 2,
              decreaseKey: const ValueKey('dec'),
              increaseKey: const ValueKey('inc'),
              onChanged: (value) => latest = value,
            ),
          ),
        ),
      );

      await tester.tap(find.byKey(const ValueKey('inc')));
      expect(latest, 3);

      await tester.tap(find.byKey(const ValueKey('dec')));
      expect(latest, 1);
    });

    testWidgets('Disables decrease at minQuantity and increase at maxQuantity', (
      tester,
    ) async {
      int? changed;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: QuantityStepper(
              quantity: 1,
              minQuantity: 1,
              maxQuantity: 1,
              decreaseKey: const ValueKey('dec'),
              increaseKey: const ValueKey('inc'),
              onChanged: (value) => changed = value,
            ),
          ),
        ),
      );

      await tester.tap(find.byKey(const ValueKey('dec')));
      await tester.tap(find.byKey(const ValueKey('inc')));
      expect(changed, isNull);
    });
  });
}
