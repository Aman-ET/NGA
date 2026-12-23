
import 'package:flutter/foundation.dart';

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
  })  : assert(price >= 0),
        assert(imageUrl == null || assetPath == null),
        assert(
        discountPercentage == null ||
            (discountPercentage >= 0 &&
                discountPercentage <= 100),
        );
}
