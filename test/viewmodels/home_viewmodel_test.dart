import 'package:flutter_test/flutter_test.dart';
import 'package:nga/models/product.dart';
import 'package:nga/repositories/product_repository.dart';
import 'package:nga/viewmodels/home_viewmodel.dart';

class _FakeProductRepository implements ProductRepository {
  bool shouldThrow;
  final List<Product> deals;
  final List<Product> farm;

  _FakeProductRepository({
    this.shouldThrow = false,
    this.deals = const [],
    this.farm = const [],
  });

  @override
  Future<List<Product>> getBestDeals() async {
    if (shouldThrow) throw Exception('Network error');
    return deals;
  }

  @override
  Future<List<Product>> getFarmProducts() async {
    if (shouldThrow) throw Exception('Network error');
    return farm;
  }

  @override
  Future<List<Product>> getProducts() async => [...deals, ...farm];
}

void main() {
  const sampleDeal = Product(
    id: '101',
    name: 'Organic Broccoli',
    price: 2.99,
    discountPercentage: 30,
  );
  const sampleFarm = Product(
    id: '201',
    name: 'Heirloom Tomatoes',
    price: 3.99,
  );

  group('HomeViewModel Tests', () {
    test('loadHomeData populates bestDeals and farmProducts', () async {
      final vm = HomeViewModel(
        repository: _FakeProductRepository(
          deals: const [sampleDeal],
          farm: const [sampleFarm],
        ),
      );

      await vm.loadHomeData();

      expect(vm.isLoading, isFalse);
      expect(vm.errorMessage, isNull);
      expect(vm.bestDeals, [sampleDeal]);
      expect(vm.farmProducts, [sampleFarm]);
    });

    test('loadHomeData sets errorMessage on failure and recovers on retry',
        () async {
      final repo = _FakeProductRepository(
        shouldThrow: true,
        deals: const [sampleDeal],
        farm: const [sampleFarm],
      );
      final vm = HomeViewModel(repository: repo);

      await vm.loadHomeData();
      expect(vm.isLoading, isFalse);
      expect(vm.errorMessage, isNotNull);
      expect(vm.bestDeals, isEmpty);

      repo.shouldThrow = false;
      await vm.retry();
      expect(vm.errorMessage, isNull);
      expect(vm.bestDeals, [sampleDeal]);
      expect(vm.farmProducts, [sampleFarm]);
    });

    test('updateQuantity clamps negatives, removes zeros, and totals cart',
        () async {
      final vm = HomeViewModel(repository: _FakeProductRepository());
      int notifyCount = 0;
      vm.addListener(() => notifyCount++);

      vm.updateQuantity(sampleDeal, 2);
      expect(vm.quantityOf(sampleDeal.id), 2);
      expect(vm.totalCartItems, 2);
      expect(notifyCount, 1);

      // Same quantity should not trigger extra rebuilds
      vm.updateQuantity(sampleDeal, 2);
      expect(notifyCount, 1);

      vm.updateQuantity(sampleFarm, 3);
      expect(vm.totalCartItems, 5);
      expect(notifyCount, 2);

      // Negative clamps to 0 and removes key
      vm.updateQuantity(sampleDeal, -4);
      expect(vm.quantityOf(sampleDeal.id), 0);
      expect(vm.quantities.containsKey(sampleDeal.id), isFalse);
      expect(vm.totalCartItems, 3);
    });

    test('dispose prevents notifyListeners crash after async completion',
        () async {
      final vm = HomeViewModel(
        repository: _FakeProductRepository(deals: const [sampleDeal]),
      );
      final future = vm.loadHomeData();
      vm.dispose();
      await expectLater(future, completes);
    });
  });
}
