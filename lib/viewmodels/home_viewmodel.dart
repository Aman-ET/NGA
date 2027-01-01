import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/models/product.dart';
import 'package:nga/repositories/product_repository.dart';

/// MVVM ViewModel for [HomeScreen].
///
/// Owns all data loading, error/retry state, and product quantity state so
/// UI widgets stay pure, reusable, and free of hardcoded data or business logic.
class HomeViewModel extends ChangeNotifier {
  final ProductRepository _repository;

  HomeViewModel({required ProductRepository repository})
      : _repository = repository;

  List<Product> _bestDeals = const [];
  List<Product> _farmProducts = const [];
  final Map<String, int> _quantities = {};

  bool _isLoading = false;
  String? _errorMessage;
  bool _isDisposed = false;

  UnmodifiableListView<Product> get bestDeals =>
      UnmodifiableListView(_bestDeals);

  UnmodifiableListView<Product> get farmProducts =>
      UnmodifiableListView(_farmProducts);

  UnmodifiableMapView<String, int> get quantities =>
      UnmodifiableMapView(_quantities);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  int get totalCartItems =>
      _quantities.values.fold(0, (sum, count) => sum + count);

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  /// Loads all home screen product sections in parallel from [_repository].
  Future<void> loadHomeData() async {
    _isLoading = true;
    _errorMessage = null;
    _safeNotify();

    try {
      final results = await Future.wait<List<Product>>([
        _repository.getBestDeals(),
        _repository.getFarmProducts(),
      ]);

      _bestDeals = results[0];
      _farmProducts = results[1];
    } catch (error, stackTrace) {
      debugPrint('HomeViewModel.loadHomeData failed: $error\n$stackTrace');
      _errorMessage = AppStrings.productsLoadError;
    } finally {
      _isLoading = false;
      _safeNotify();
    }
  }

  /// Retries loading home data after an error.
  Future<void> retry() => loadHomeData();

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
