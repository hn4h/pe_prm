import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../repositories/product_repository.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final cartViewModelProvider =
    StateNotifierProvider<CartViewModel, AsyncValue<List<Product>>>((ref) {
  final repository = ref.read(productRepositoryProvider);
  return CartViewModel(repository);
});

class CartViewModel extends StateNotifier<AsyncValue<List<Product>>> {
  final ProductRepository _repository;

  CartViewModel(this._repository) : super(const AsyncValue.loading()) {
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      state = const AsyncValue.loading();
      final products = await _repository.getAllProducts();
      state = AsyncValue.data(products);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await _repository.updateProduct(product);
      await loadProducts();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await _repository.deleteProduct(id);
      await loadProducts();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> incrementQuantity(Product product) async {
    final updated = product.copyWith(quantity: product.quantity + 1);
    await updateProduct(updated);
  }

  Future<void> decrementQuantity(Product product) async {
    if (product.quantity <= 1) return;
    final updated = product.copyWith(quantity: product.quantity - 1);
    await updateProduct(updated);
  }
}

final subtotalProvider = Provider<double>((ref) {
  final productsAsync = ref.watch(cartViewModelProvider);
  return productsAsync.whenOrNull(
        data: (products) =>
            products.fold<double>(0, (sum, p) => sum + p.subtotal),
      ) ??
      0;
});

final discountProvider = Provider<double>((ref) {
  final productsAsync = ref.watch(cartViewModelProvider);
  return productsAsync.whenOrNull(
        data: (products) =>
            products.fold<double>(0, (sum, p) => sum + p.discount),
      ) ??
      0;
});

final totalProvider = Provider<double>((ref) {
  return ref.watch(subtotalProvider) - ref.watch(discountProvider);
});
