import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';
import 'package:nga/models/product.dart';
import 'package:nga/view/components/common/product_carousel_section.dart';
import 'package:nga/view/widgets/home/home_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Temporary local state until HomeViewModel + Provider are added in Step 2.
  final Map<String, int> _quantities = {};

  static const List<Product> _demoBestDeals = [
    Product(
      id: '101',
      name: 'Organic Broccoli',
      price: 2.99,
      discountPercentage: 30,
      assetPath: 'assets/images/broccoli.png',
    ),
    Product(
      id: '102',
      name: 'Almond Milk',
      price: 3.49,
      discountPercentage: 20,
      assetPath: 'assets/images/almond_milk.png',
    ),
    Product(
      id: '103',
      name: 'Fresh Apples',
      price: 4.99,
      discountPercentage: 40,
      assetPath: 'assets/images/apple.png',
    ),
  ];

  static const List<Product> _demoFarmProducts = [
    Product(
      id: '201',
      name: 'Heirloom Tomatoes',
      price: 3.99,
    ),
    Product(
      id: '202',
      name: 'Kale & Spinach',
      price: 2.49,
    ),
    Product(
      id: '203',
      name: 'Raw Honey',
      price: 5.99,
    ),
  ];

  void _updateQuantity(Product product, int quantity) {
    setState(() {
      _quantities[product.id] = quantity;
    });
  }

  String _formatPrice(double price) => '\$${price.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                userName: 'Cameron Williamson',
                onProfileTap: () {
                  debugPrint('Profile tapped');
                },
              ),
              const SizedBox(height: AppSpacing.xl),

              // Reused carousel: Best Deals (badge + left-aligned + primary price)
              ProductCarouselSection(
                title: 'Best Deals',
                trailingTitleWidget: const Text('🔥', style: TextStyle(fontSize: 18)),
                actionText: 'View all',
                products: _demoBestDeals,
                quantities: _quantities,
                priceFormatter: _formatPrice,
                carouselHeight: AppSizes.dealCarouselHeight,
                showDiscountBadge: true,
                centerContent: false,
                priceStyle: AppTextStyles.pricePrimary,
                onActionTap: () => debugPrint('Best Deals View all tapped'),
                onProductTap: (product) =>
                    debugPrint('Product tapped: ${product.name}'),
                onQuantityChanged: _updateQuantity,
              ),
              const SizedBox(height: AppSpacing.xl),

              // Exact same reusable carousel: Fresh from Farm (no badge + centered)
              ProductCarouselSection(
                title: 'Fresh from Farm',
                trailingTitleWidget: const Text('💗', style: TextStyle(fontSize: 18)),
                actionText: 'More',
                products: _demoFarmProducts,
                quantities: _quantities,
                priceFormatter: _formatPrice,
                carouselHeight: AppSizes.farmCarouselHeight,
                showDiscountBadge: false,
                centerContent: true,
                priceStyle: AppTextStyles.priceMuted,
                onActionTap: () => debugPrint('Fresh from Farm More tapped'),
                onProductTap: (product) =>
                    debugPrint('Farm product tapped: ${product.name}'),
                onQuantityChanged: _updateQuantity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
