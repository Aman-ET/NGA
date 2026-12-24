import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/view/components/common/section_header.dart';

void main() {
  group('SectionHeader Tests', () {
    testWidgets('Displays title, trailing widget, and handles action tap', (
      tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SectionHeader(
              title: 'Best Deals',
              trailingTitleWidget: const Text('🔥'),
              actionText: 'View all',
              onActionTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Best Deals'), findsOneWidget);
      expect(find.text('🔥'), findsOneWidget);
      expect(find.text('View all'), findsOneWidget);

      await tester.tap(find.text('View all'));
      expect(tapped, isTrue);
    });
  });
}
