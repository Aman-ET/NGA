import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';

/// Reusable section heading with optional trailing icon/emoji and action link.
/// Used by Popular Categories, Best Deals, Fresh from Farm, etc.
class SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailingTitleWidget;
  final String? actionText;
  final IconData? actionIcon;
  final bool underlineAction;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.trailingTitleWidget,
    this.actionText,
    this.actionIcon,
    this.underlineAction = true,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              if (trailingTitleWidget != null) ...[
                const SizedBox(width: AppSpacing.xs + AppSpacing.xxs),
                trailingTitleWidget!,
              ],
            ],
          ),
        ),
        if (actionText != null && onActionTap != null)
          InkWell(
            onTap: onActionTap,
            borderRadius: AppRadius.badgeBorder,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    actionText!,
                    style: AppTextStyles.actionLink.copyWith(
                      decoration: underlineAction
                          ? TextDecoration.underline
                          : TextDecoration.none,
                      decorationColor: AppColors.primary,
                    ),
                  ),
                  if (actionIcon != null) ...[
                    const SizedBox(width: AppSpacing.xxs),
                    Icon(
                      actionIcon,
                      size: AppSizes.actionIconSize,
                      color: AppColors.primary,
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
