import 'package:nga/models/product.dart';

/// Contract for loading product data.
/// Implement this with an API client (e.g. `ApiProductRepository`) later
/// without changing ViewModels or UI widgets.
abstract interface class ProductRepository {
  Future<List<Product>> getProducts();
  Future<List<Product>> getBestDeals();
  Future<List<Product>> getFarmProducts();
}

/// Temporary in-memory repository used until the backend API is connected.
class MockProductRepository implements ProductRepository {
  const MockProductRepository();

  static const List<Product> _bestDeals = [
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

  static const List<Product> _farmProducts = [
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

  @override
  Future<List<Product>> getProducts() async => [..._bestDeals, ..._farmProducts];

  @override
  Future<List<Product>> getBestDeals() async => _bestDeals;

  @override
  Future<List<Product>> getFarmProducts() async => _farmProducts;
}
