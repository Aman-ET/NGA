import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';
import 'package:nga/view/components/common/app_image.dart';
import 'package:nga/view/components/common/quantity_stepper.dart';

/// Reusable product card for Best Deals, Fresh from Farm, search, and listings.
///
/// Uses [AppImage] so callers can pass either [imageUrl] (API) or [assetPath]
/// (local asset) with zero duplication.
///
/// When [height] is provided (e.g. inside a fixed-height horizontal carousel),
/// the quantity stepper is pinned to the bottom. When [height] is null, the
/// card wraps its content naturally without throwing unbounded layout errors.
class ProductCard extends StatelessWidget {
  final String title;
  final String priceText;
  final String? badgeText;
  final Color? badgeBackgroundColor;
  final Color? badgeTextColor;
  final String? imageUrl;
  final String? assetPath;
  final int quantity;
  final int? maxQuantity;
  final double width;
  final double? height;
  final AlignmentGeometry imageAlignment;
  final CrossAxisAlignment contentAlignment;
  final TextAlign textAlign;
  final TextStyle? priceStyle;
  final ValueChanged<int>? onQuantityChanged;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.title,
    required this.priceText,
    this.badgeText,
    this.badgeBackgroundColor,
    this.badgeTextColor,
    this.imageUrl,
    this.assetPath,
    this.quantity = 0,
    this.maxQuantity,
    this.width = AppSizes.productCardWidth,
    this.height,
    this.imageAlignment = AppDefaults.productImageAlignment,
    this.contentAlignment = CrossAxisAlignment.start,
    this.textAlign = TextAlign.start,
    this.priceStyle,
    this.onQuantityChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasBadge = badgeText != null && badgeText!.trim().isNotEmpty;

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: AppColors.cardBackground,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
          side: BorderSide(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              mainAxisSize: height != null ? MainAxisSize.max : MainAxisSize.min,
              crossAxisAlignment: contentAlignment,
              children: [
                if (hasBadge) ...[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: AppSpacing.badgePadding,
                      decoration: BoxDecoration(
                        color:
                            badgeBackgroundColor ?? AppColors.badgeBackground,
                        borderRadius: AppRadius.badgeBorder,
                      ),
                      child: Text(
                        badgeText!,
                        style: AppTextStyles.badge.copyWith(
                          color: badgeTextColor ?? AppColors.badgeText,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
                AppImage(
                  imageUrl: imageUrl,
                  assetPath: assetPath,
                  height: AppSizes.productImageHeight,
                  width: double.infinity,
                  alignment: imageAlignment,
                  borderRadius: AppRadius.badgeBorder,
                  fallbackIcon: Icons.eco,
                  fallbackColor: AppColors.primary,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: textAlign,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  priceText,
                  textAlign: textAlign,
                  style: priceStyle ?? AppTextStyles.pricePrimary,
                ),
                if (height != null)
                  const Spacer()
                else
                  const SizedBox(height: AppSpacing.sm),
                QuantityStepper(
                  quantity: quantity,
                  maxQuantity: maxQuantity,
                  onChanged: onQuantityChanged,
                  decreaseKey: const ValueKey('product-qty-decrease'),
                  increaseKey: const ValueKey('product-qty-increase'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
