import 'package:flutter/material.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';
import 'package:nga/models/product.dart';
import 'package:nga/view/components/common/product_card.dart';
import 'package:nga/view/components/common/section_header.dart';

/// Reusable horizontal product section with header, loading, error, and empty
/// states. Configure it differently for Best Deals vs Fresh from Farm without
/// duplicating layout code.
class ProductCarouselSection extends StatelessWidget {
  final String title;
  final Widget? trailingTitleWidget;
  final String actionText;
  final VoidCallback? onActionTap;
  final List<Product> products;
  final Map<String, int> quantities;
  final String Function(double price) priceFormatter;
  final double carouselHeight;
  final AlignmentGeometry imageAlignment;
  final bool showDiscountBadge;
  final bool centerContent;
  final TextStyle? priceStyle;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final String emptyMessage;
  final void Function(Product product, int quantity)? onQuantityChanged;
  final ValueChanged<Product>? onProductTap;

  const ProductCarouselSection({
    super.key,
    required this.title,
    required this.products,
    required this.quantities,
    required this.priceFormatter,
    this.trailingTitleWidget,
    this.actionText = AppStrings.viewAll,
    this.onActionTap,
    this.carouselHeight = AppSizes.dealCarouselHeight,
    this.imageAlignment = AppDefaults.productImageAlignment,
    this.showDiscountBadge = true,
    this.centerContent = false,
    this.priceStyle,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
    this.emptyMessage = AppStrings.noItemsAvailable,
    this.onQuantityChanged,
    this.onProductTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          trailingTitleWidget: trailingTitleWidget,
          actionText: actionText,
          onActionTap: onActionTap,
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: carouselHeight,
          child: _buildBody(),
        ),
      ],
    );
  }

  Widget _buildBody() {
    if (isLoading && products.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (errorMessage != null && products.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(errorMessage!, style: AppTextStyles.caption),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacing.xs),
              TextButton(
                onPressed: onRetry,
                child: const Text(AppStrings.retry),
              ),
            ],
          ],
        ),
      );
    }
    if (products.isEmpty) {
      return Center(child: Text(emptyMessage, style: AppTextStyles.caption));
    }

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: products.length,
      separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          title: product.name,
          priceText: priceFormatter(product.price),
          badgeText: showDiscountBadge ? product.discountBadgeText : null,
          imageUrl: product.imageUrl,
          assetPath: product.assetPath,
          quantity: quantities[product.id] ?? 0,
          height: carouselHeight,
          imageAlignment: imageAlignment,
          contentAlignment: centerContent
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          textAlign: centerContent ? TextAlign.center : TextAlign.start,
          priceStyle: priceStyle,
          onTap: onProductTap != null ? () => onProductTap!(product) : null,
          onQuantityChanged: onQuantityChanged != null
              ? (qty) => onQuantityChanged!(product, qty)
              : null,
        );
      },
    );
  }
}
