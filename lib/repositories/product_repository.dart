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
/// All temporary URLs use clean, light/white-background studio photography.
/// Replace with API responses later inside an `ApiProductRepository` class.
class MockProductRepository implements ProductRepository {
  const MockProductRepository();

  static const List<Product> _bestDeals = [
    Product(
      id: '101',
      name: 'Organic Broccoli',
      price: 2.99,
      discountPercentage: 30,
      imageUrl:
          'https://images.unsplash.com/photo-1459411621453-7b03977f4bfc?w=500&auto=format&fit=crop&q=80',
    ),
    Product(
      id: '102',
      name: 'Almond Milk',
      price: 3.49,
      discountPercentage: 20,
      imageUrl: 'https://pngimg.com/uploads/milk/milk_PNG12709.png',
    ),
    Product(
      id: '103',
      name: 'Fresh Apples',
      price: 4.99,
      discountPercentage: 40,
      imageUrl: 'https://pngimg.com/uploads/apple/apple_PNG12509.png',
    ),
  ];

  static const List<Product> _farmProducts = [
    Product(
      id: '201',
      name: 'Heirloom Tomatoes',
      price: 3.99,
      imageUrl: 'https://pngimg.com/uploads/tomato/tomato_PNG12518.png',
    ),
    Product(
      id: '202',
      name: 'Kale & Spinach',
      price: 2.49,
      imageUrl:
          'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=500&auto=format&fit=crop&q=80',
    ),
    Product(
      id: '203',
      name: 'Raw Honey',
      price: 5.99,
      imageUrl:
          'https://plus.unsplash.com/premium_photo-1664273586932-ab870d61f7e9?w=500&auto=format&fit=crop&q=80',
    ),
  ];

  @override
  Future<List<Product>> getProducts() async => [..._bestDeals, ..._farmProducts];

  @override
  Future<List<Product>> getBestDeals() async => _bestDeals;

  @override
  Future<List<Product>> getFarmProducts() async => _farmProducts;
}
