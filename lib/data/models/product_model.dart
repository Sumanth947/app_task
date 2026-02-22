import '../../domain/entities/product_entity.dart';

/// Data model for product (list item). Parses API response.
class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.category,
    required super.rating,
    required super.brand,
    required super.sku,
    super.thumbnail,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: _parseDouble(json['price']),
      category: json['category'] as String? ?? '',
      rating: _parseDouble(json['rating']),
      brand: json['brand'] as String? ?? '',
      sku: json['sku'] as String? ?? '${json['id']}',
      thumbnail: json['thumbnail'] as String?,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  ProductEntity toEntity() => ProductEntity(
        id: id,
        title: title,
        description: description,
        price: price,
        category: category,
        rating: rating,
        brand: brand,
        sku: sku,
        thumbnail: thumbnail,
      );
}
