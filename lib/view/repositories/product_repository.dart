
import 'package:nga/view/models/product.dart';

class ProductRepository {

  Future<List<Product>> getProducts() async {

    // Temporary dummy data.
    // Later replace with company API.

    return const [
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
  }
}
