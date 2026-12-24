import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';

class HomeHeader extends StatelessWidget {
  // Dynamic user information
  final String userName;

  // Profile click event
  final VoidCallback? onProfileTap;

  const HomeHeader({
    super.key,
    required this.userName,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Welcome text and username
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome Back',
                style: AppTextStyles.displayTitle,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body.copyWith(fontSize: 15),
              ),
            ],
          ),
        ),

        // Profile icon
        InkWell(
          onTap: onProfileTap,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Container(
            height: 42,
            width: 42,
            decoration: const BoxDecoration(
              color: AppColors.primaryTint,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.primary,
              size: 23,
            ),
          ),
        ),
      ],
    );
  }
}
