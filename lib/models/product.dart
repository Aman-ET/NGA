import 'package:flutter/foundation.dart';

/// Immutable product domain model supporting both API URL images ([imageUrl])
/// and local bundled assets ([assetPath]).
@immutable
class Product {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;
  final String? assetPath;
  final int? discountPercentage;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.assetPath,
    this.discountPercentage,
  }) : assert(price >= 0, 'Price must be non-negative'),
       assert(
         imageUrl == null || assetPath == null,
         'Provide either imageUrl or assetPath, not both',
       ),
       assert(
         discountPercentage == null ||
             (discountPercentage >= 0 && discountPercentage <= 100),
         'discountPercentage must be between 0 and 100',
       );

  bool get hasDiscount =>
      discountPercentage != null && discountPercentage! > 0;

  String? get discountBadgeText =>
      hasDiscount ? '-$discountPercentage%' : null;
}
