import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/api_constants.dart';
import '../../data/datasources/product_remote_datasource.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/product_detail_entity.dart';
import '../../domain/repositories/product_repository.dart';

String _errorMessage(Object e) =>
    e is ApiException ? e.message : e.toString();

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl();
});

/// State for paginated product list: items, loading, error, hasMore.
class ProductListState {
  const ProductListState({
    this.items = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.hasMore = true,
    this.page = 1,
  });

  final List<ProductEntity> items;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final bool hasMore;
  final int page;

  ProductListState copyWith({
    List<ProductEntity>? items,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool? hasMore,
    int? page,
  }) {
    return ProductListState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}

final productListNotifierProvider =
    StateNotifierProvider<ProductListNotifier, ProductListState>((ref) {
  final repo = ref.watch(productRepositoryProvider);
  return ProductListNotifier(repo);
});

class ProductListNotifier extends StateNotifier<ProductListState> {
  ProductListNotifier(this._repository) : super(const ProductListState());

  final ProductRepository _repository;
  bool _isLoadingPage = false;

  Future<void> loadFirstPage() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: null, page: 1);
    try {
      final result = await _repository.getProducts(
        page: 1,
        limit: ApiConstants.defaultPageSize,
      );
      state = state.copyWith(
        items: result.items,
        isLoading: false,
        hasMore: result.hasMore,
        page: result.page,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: _errorMessage(e),
      );
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoadingMore || !state.hasMore || _isLoadingPage) return;
    _isLoadingPage = true;
    final nextPage = state.page + 1;
    state = state.copyWith(isLoadingMore: true, error: null);
    try {
      final result = await _repository.getProducts(
        page: nextPage,
        limit: ApiConstants.defaultPageSize,
      );
      state = state.copyWith(
        items: [...state.items, ...result.items],
        isLoadingMore: false,
        hasMore: result.hasMore,
        page: result.page,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingMore: false,
        error: _errorMessage(e),
      );
    } finally {
      _isLoadingPage = false;
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

/// Detail state: data, loading, error.
class ProductDetailState {
  const ProductDetailState({
    this.product,
    this.isLoading = false,
    this.error,
  });

  final ProductDetailEntity? product;
  final bool isLoading;
  final String? error;

  ProductDetailState copyWith({
    ProductDetailEntity? product,
    bool? isLoading,
    String? error,
  }) {
    return ProductDetailState(
      product: product ?? this.product,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

final productDetailNotifierProvider =
    StateNotifierProvider.family<ProductDetailNotifier, ProductDetailState, int>(
        (ref, productId) {
  final repo = ref.watch(productRepositoryProvider);
  return ProductDetailNotifier(repo, productId);
});

class ProductDetailNotifier extends StateNotifier<ProductDetailState> {
  ProductDetailNotifier(this._repository, this.productId)
      : super(const ProductDetailState()) {
    load();
  }

  final ProductRepository _repository;
  final int productId;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final product = await _repository.getProductDetail(productId);
      state = state.copyWith(product: product, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: _errorMessage(e),
      );
    }
  }
}
