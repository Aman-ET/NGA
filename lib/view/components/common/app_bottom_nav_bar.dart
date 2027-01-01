import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';

/// Configuration model for a single item in [AppBottomNavBar].
class AppBottomNavItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const AppBottomNavItem({
    required this.label,
    required this.icon,
    IconData? activeIcon,
  }) : activeIcon = activeIcon ?? icon;
}

/// Reusable bottom navigation bar matching the app design system:
/// white surface, thin top border, no pill indicator, and always-visible labels.
class AppBottomNavBar extends StatelessWidget {
  final List<AppBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  }) : assert(items.length >= 2, 'Provide at least 2 navigation items');

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        border: Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Material(
        color: AppColors.transparent,
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: AppSizes.bottomNavHeight,
            child: Row(
              children: List.generate(items.length, (index) {
                return Expanded(
                  child: _NavBarItemButton(
                    item: items[index],
                    isSelected: index == currentIndex,
                    onTap: () => onTap(index),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarItemButton extends StatelessWidget {
  final AppBottomNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItemButton({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.navInactive;
    final labelStyle = isSelected
        ? AppTextStyles.navLabelActive
        : AppTextStyles.navLabelInactive;

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? item.activeIcon : item.icon,
              size: AppSizes.bottomNavIconSize,
              color: color,
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: labelStyle,
            ),
          ],
        ),
      ),
    );
  }
}
