import '../../domain/entities/product_detail_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';
import '../models/product_model.dart';

/// Implementation of [ProductRepository] using remote API.
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({ProductRemoteDataSource? remote})
      : _remote = remote ?? ProductRemoteDataSource();

  final ProductRemoteDataSource _remote;

  @override
  Future<PaginatedProducts> getProducts({
    required int page,
    required int limit,
  }) async {
    final data = await _remote.getProducts(page: page, limit: limit);
    final list = data['products'] as List<dynamic>? ?? [];
    final items = list
        .map((e) => (e as Map<String, dynamic>))
        .map((e) => ProductModel.fromJson(e).toEntity())
        .toList();
    return PaginatedProducts(
      items: items,
      total: data['total'] as int? ?? 0,
      page: page,
      limit: data['limit'] as int? ?? limit,
    );
  }

  @override
  Future<ProductDetailEntity> getProductDetail(int id) async {
    final model = await _remote.getProductDetail(id);
    return model.toEntity();
  }
}
