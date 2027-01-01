import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/view/components/common/app_bottom_nav_bar.dart';

void main() {
  const sampleItems = [
    AppBottomNavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    AppBottomNavItem(
      label: 'Categories',
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
    ),
    AppBottomNavItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  group('AppBottomNavBar Tests', () {
    testWidgets('Renders all labels and highlights active icon', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: AppBottomNavBar(
              items: sampleItems,
              currentIndex: 0,
              onTap: (_) {},
            ),
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Categories'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);

      final homeIcon = tester.widget<Icon>(find.byIcon(Icons.home_rounded));
      expect(homeIcon.color, AppColors.primary);

      final categoriesIcon = tester.widget<Icon>(
        find.byIcon(Icons.grid_view_outlined),
      );
      expect(categoriesIcon.color, AppColors.navInactive);
    });

    testWidgets('Fires onTap with tapped index', (tester) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: AppBottomNavBar(
              items: sampleItems,
              currentIndex: 0,
              onTap: (index) => tappedIndex = index,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Profile'));
      expect(tappedIndex, 2);
    });
  });
}
