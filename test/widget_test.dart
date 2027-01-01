import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/main.dart';

void main() {
  testWidgets(
    'App renders MainShellScreen with bottom nav and preserves Home state across tabs',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Home content loaded via HomeViewModel
      expect(find.text(AppStrings.welcomeBack), findsOneWidget);
      expect(find.text(AppStrings.bestDealsTitle), findsOneWidget);
      expect(find.text('Organic Broccoli'), findsOneWidget);

      // All 5 bottom nav labels visible
      expect(find.text(AppStrings.navHome), findsOneWidget);
      expect(find.text(AppStrings.navCategories), findsOneWidget);
      expect(find.text(AppStrings.navMarketplace), findsOneWidget);
      expect(find.text(AppStrings.navBooking), findsOneWidget);
      expect(find.text(AppStrings.navProfile), findsOneWidget);

      // Increment quantity on Home
      await tester.tap(find.byKey(const ValueKey('product-qty-increase')).first);
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      // Switch to Categories and back to Home; quantity state is preserved
      await tester.tap(find.text(AppStrings.navCategories));
      await tester.pump();
      expect(find.text(AppStrings.comingSoon), findsOneWidget);

      await tester.tap(find.text(AppStrings.navHome));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
    },
  );
}
