import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:nga/core/utils/async_state.dart';
import 'package:nga/models/product.dart';
import 'package:nga/repositories/product_repository.dart';
import 'package:nga/viewmodels/home_viewmodel.dart';

class _FakeProductRepository implements ProductRepository {
  bool throwFarm;
  final List<Product> deals;
  final List<Product> farm;
  Completer<List<Product>>? dealsCompleter;
  Completer<List<Product>>? farmCompleter;

  _FakeProductRepository({
    this.throwFarm = false,
    this.deals = const [],
    this.farm = const [],
    this.dealsCompleter,
    this.farmCompleter,
  });

  @override
  Future<List<Product>> getBestDeals() async {
    if (dealsCompleter != null) return dealsCompleter!.future;
    return deals;
  }

  @override
  Future<List<Product>> getFarmProducts() async {
    if (farmCompleter != null) return farmCompleter!.future;
    if (throwFarm) throw Exception('Farm error');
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

  group('AsyncSectionState Tests', () {
    test('loading and error preserve existing items; data clears error', () {
      const initial = AsyncSectionState<Product>();
      final loaded = initial.data(const [sampleDeal]);
      expect(loaded.items, [sampleDeal]);
      expect(loaded.isLoading, isFalse);
      expect(loaded.errorMessage, isNull);

      final refreshing = loaded.loading();
      expect(refreshing.items, [sampleDeal]);
      expect(refreshing.isLoading, isTrue);

      final failed = refreshing.error('Boom');
      expect(failed.items, [sampleDeal]);
      expect(failed.isLoading, isFalse);
      expect(failed.errorMessage, 'Boom');
    });
  });

  group('HomeViewModel Tests', () {
    test('loadHomeData renders faster section before slower section completes',
        () async {
      final dealsCompleter = Completer<List<Product>>();
      final farmCompleter = Completer<List<Product>>();
      final vm = HomeViewModel(
        repository: _FakeProductRepository(
          dealsCompleter: dealsCompleter,
          farmCompleter: farmCompleter,
        ),
      );

      final future = vm.loadHomeData();
      expect(vm.isBestDealsLoading, isTrue);
      expect(vm.isFarmProductsLoading, isTrue);

      // Deals finishes first — available immediately while Farm is still loading
      dealsCompleter.complete(const [sampleDeal]);
      await Future<void>.delayed(Duration.zero);
      expect(vm.isBestDealsLoading, isFalse);
      expect(vm.bestDeals, [sampleDeal]);
      expect(vm.isFarmProductsLoading, isTrue);

      farmCompleter.complete(const [sampleFarm]);
      await future;
      expect(vm.isFarmProductsLoading, isFalse);
      expect(vm.farmProducts, [sampleFarm]);
    });

    test('Failure in one section does not block the other and retries cleanly',
        () async {
      final repo = _FakeProductRepository(
        throwFarm: true,
        deals: const [sampleDeal],
        farm: const [sampleFarm],
      );
      final vm = HomeViewModel(repository: repo);

      await vm.loadHomeData();

      // Best Deals succeeded even though Farm failed
      expect(vm.bestDeals, [sampleDeal]);
      expect(vm.bestDealsError, isNull);
      expect(vm.isBestDealsLoading, isFalse);

      // Only Farm shows error
      expect(vm.farmProducts, isEmpty);
      expect(vm.farmProductsError, isNotNull);
      expect(vm.isFarmProductsLoading, isFalse);

      // Retry only Farm section
      repo.throwFarm = false;
      await vm.loadFarmProducts();
      expect(vm.farmProductsError, isNull);
      expect(vm.farmProducts, [sampleFarm]);
    });

    test('updateQuantity clamps negatives, removes zeros, and totals cart',
        () {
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
