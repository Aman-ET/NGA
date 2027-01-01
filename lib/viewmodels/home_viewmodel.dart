import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/core/utils/async_state.dart';
import 'package:nga/models/product.dart';
import 'package:nga/repositories/product_repository.dart';

/// MVVM ViewModel for [HomeScreen].
///
/// Uses **independent parallel async loading** so every section fetches at
/// the same time, renders as soon as its own API finishes, and isolates errors
/// with its own retry action.
class HomeViewModel extends ChangeNotifier {
  final ProductRepository _repository;

  HomeViewModel({required ProductRepository repository})
      : _repository = repository;

  AsyncSectionState<Product> _bestDealsState = const AsyncSectionState();
  AsyncSectionState<Product> _farmProductsState = const AsyncSectionState();
  final Map<String, int> _quantities = {};
  bool _isDisposed = false;

  // Best Deals section state
  UnmodifiableListView<Product> get bestDeals =>
      _bestDealsState.unmodifiableItems;
  bool get isBestDealsLoading => _bestDealsState.isLoading;
  String? get bestDealsError => _bestDealsState.errorMessage;

  // Fresh from Farm section state
  UnmodifiableListView<Product> get farmProducts =>
      _farmProductsState.unmodifiableItems;
  bool get isFarmProductsLoading => _farmProductsState.isLoading;
  String? get farmProductsError => _farmProductsState.errorMessage;

  // Shared cart quantity state
  UnmodifiableMapView<String, int> get quantities =>
      UnmodifiableMapView(_quantities);

  int get totalCartItems =>
      _quantities.values.fold(0, (sum, count) => sum + count);

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  /// Fires all independent Home section requests in parallel.
  Future<void> loadHomeData() => Future.wait([
        loadBestDeals(),
        loadFarmProducts(),
      ]);

  /// Loads only the Best Deals section asynchronously.
  Future<void> loadBestDeals() async {
    _bestDealsState = _bestDealsState.loading();
    _safeNotify();

    try {
      final items = await _repository.getBestDeals();
      _bestDealsState = _bestDealsState.data(items);
    } catch (error, stackTrace) {
      debugPrint('HomeViewModel.loadBestDeals failed: $error\n$stackTrace');
      _bestDealsState = _bestDealsState.error(AppStrings.productsLoadError);
    } finally {
      _safeNotify();
    }
  }

  /// Loads only the Fresh from Farm section asynchronously.
  Future<void> loadFarmProducts() async {
    _farmProductsState = _farmProductsState.loading();
    _safeNotify();

    try {
      final items = await _repository.getFarmProducts();
      _farmProductsState = _farmProductsState.data(items);
    } catch (error, stackTrace) {
      debugPrint('HomeViewModel.loadFarmProducts failed: $error\n$stackTrace');
      _farmProductsState = _farmProductsState.error(
        AppStrings.productsLoadError,
      );
    } finally {
      _safeNotify();
    }
  }

  /// Updates cart quantity for [product]. Negative values clamp to 0 and
  /// zero entries are removed to keep the map compact.
  void updateQuantity(Product product, int quantity) {
    final normalized = quantity < 0 ? 0 : quantity;
    final current = _quantities[product.id] ?? 0;
    if (normalized == current) return;

    if (normalized == 0) {
      _quantities.remove(product.id);
    } else {
      _quantities[product.id] = normalized;
    }
    _safeNotify();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
