import '../entities/product_detail_entity.dart';
import '../entities/product_entity.dart';

/// Result of a paginated products fetch.
class PaginatedProducts {
  const PaginatedProducts({
    required this.items,
    required this.total,
    required this.page,
    required this.limit,
  });

  final List<ProductEntity> items;
  final int total;
  final int page;
  final int limit;

  bool get hasMore => page * limit < total;
  int get nextPage => page + 1;
}

/// Repository contract for product data.
abstract class ProductRepository {
  /// Fetches a page of products. [page] is 1-based, [limit] is page size.
  Future<PaginatedProducts> getProducts({required int page, required int limit});

  /// Fetches full detail for a product by [id].
  Future<ProductDetailEntity> getProductDetail(int id);
}
