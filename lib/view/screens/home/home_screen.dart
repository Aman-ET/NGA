import 'package:flutter/material.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';
import 'package:nga/core/utils/currency_formatter.dart';
import 'package:nga/view/components/common/product_carousel_section.dart';
import 'package:nga/view/widgets/home/home_header.dart';
import 'package:nga/viewmodels/home_viewmodel.dart';
import 'package:provider/provider.dart';

/// Pure MVVM View for the Home screen.
///
/// Contains zero hardcoded product data, zero local `setState`, and zero
/// formatting logic — everything flows from [HomeViewModel] and reusable
/// components under `lib/view/components/common/`.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: viewModel.loadHomeData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: AppSpacing.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeHeader(
                  userName: AppStrings.defaultUserName,
                  onProfileTap: () {
                    debugPrint('Profile tapped');
                  },
                ),
                const SizedBox(height: AppSpacing.xl),

                // Best Deals — powered by HomeViewModel + reusable carousel
                ProductCarouselSection(
                  title: AppStrings.bestDealsTitle,
                  trailingTitleWidget: const Text(
                    AppStrings.bestDealsEmoji,
                    style: AppTextStyles.sectionEmoji,
                  ),
                  actionText: AppStrings.viewAll,
                  products: viewModel.bestDeals,
                  quantities: viewModel.quantities,
                  priceFormatter: CurrencyFormatter.format,
                  carouselHeight: AppSizes.dealCarouselHeight,
                  showDiscountBadge: true,
                  centerContent: false,
                  priceStyle: AppTextStyles.pricePrimary,
                  isLoading: viewModel.isLoading,
                  errorMessage: viewModel.errorMessage,
                  onRetry: viewModel.retry,
                  onActionTap: () => debugPrint('Best Deals View all tapped'),
                  onProductTap: (product) =>
                      debugPrint('Product tapped: ${product.name}'),
                  onQuantityChanged: viewModel.updateQuantity,
                ),
                const SizedBox(height: AppSpacing.xl),

                // Fresh from Farm — exact same reusable carousel, different config
                ProductCarouselSection(
                  title: AppStrings.freshFromFarmTitle,
                  trailingTitleWidget: const Text(
                    AppStrings.freshFromFarmEmoji,
                    style: AppTextStyles.sectionEmoji,
                  ),
                  actionText: AppStrings.more,
                  products: viewModel.farmProducts,
                  quantities: viewModel.quantities,
                  priceFormatter: CurrencyFormatter.format,
                  carouselHeight: AppSizes.farmCarouselHeight,
                  showDiscountBadge: false,
                  centerContent: true,
                  priceStyle: AppTextStyles.priceMuted,
                  isLoading: viewModel.isLoading,
                  errorMessage: viewModel.errorMessage,
                  onRetry: viewModel.retry,
                  onActionTap: () => debugPrint('Fresh from Farm More tapped'),
                  onProductTap: (product) =>
                      debugPrint('Farm product tapped: ${product.name}'),
                  onQuantityChanged: viewModel.updateQuantity,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
