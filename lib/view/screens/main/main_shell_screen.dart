import 'package:flutter/material.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';
import 'package:nga/view/components/common/app_bottom_nav_bar.dart';
import 'package:nga/view/screens/home/home_screen.dart';
import 'package:nga/viewmodels/main_shell_viewmodel.dart';
import 'package:provider/provider.dart';

/// Root app shell holding the persistent [AppBottomNavBar] and preserving each
/// tab's scroll and widget state via [IndexedStack].
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  static const List<AppBottomNavItem> _navItems = [
    AppBottomNavItem(
      label: AppStrings.navHome,
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    AppBottomNavItem(
      label: AppStrings.navCategories,
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
    ),
    AppBottomNavItem(
      label: AppStrings.navMarketplace,
      icon: Icons.storefront_outlined,
      activeIcon: Icons.storefront_rounded,
    ),
    AppBottomNavItem(
      label: AppStrings.navBooking,
      icon: Icons.calendar_month_outlined,
      activeIcon: Icons.calendar_month_rounded,
    ),
    AppBottomNavItem(
      label: AppStrings.navProfile,
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final shellViewModel = context.watch<MainShellViewModel>();

    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: IndexedStack(
        index: shellViewModel.currentIndex,
        children: const [
          HomeScreen(),
          _ComingSoonTabView(
            title: AppStrings.navCategories,
            icon: Icons.grid_view_rounded,
          ),
          _ComingSoonTabView(
            title: AppStrings.navMarketplace,
            icon: Icons.storefront_rounded,
          ),
          _ComingSoonTabView(
            title: AppStrings.navBooking,
            icon: Icons.calendar_month_rounded,
          ),
          _ComingSoonTabView(
            title: AppStrings.navProfile,
            icon: Icons.person_rounded,
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNavBar(
        items: _navItems,
        currentIndex: shellViewModel.currentIndex,
        onTap: shellViewModel.selectIndex,
      ),
    );
  }
}

class _ComingSoonTabView extends StatelessWidget {
  final String title;
  final IconData icon;

  const _ComingSoonTabView({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: AppSizes.placeholderIconSize,
                color: AppColors.navInactive,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(title, style: AppTextStyles.sectionTitle),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                AppStrings.comingSoon,
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
