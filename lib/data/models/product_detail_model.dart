import '../../domain/entities/product_detail_entity.dart';

/// Data model for product detail. Parses API response.
class ProductDetailModel extends ProductDetailEntity {
  const ProductDetailModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.category,
    required super.rating,
    required super.brand,
    required super.sku,
    super.thumbnail,
    super.images,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) {
    final imagesRaw = json['images'];
    final images = imagesRaw is List
        ? (imagesRaw).map((e) => e.toString()).toList()
        : <String>[];

    return ProductDetailModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: _parseDouble(json['price']),
      category: json['category'] as String? ?? '',
      rating: _parseDouble(json['rating']),
      brand: json['brand'] as String? ?? '',
      sku: json['sku'] as String? ?? '${json['id']}',
      thumbnail: json['thumbnail'] as String?,
      images: images,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  ProductDetailEntity toEntity() => ProductDetailEntity(
        id: id,
        title: title,
        description: description,
        price: price,
        category: category,
        rating: rating,
        brand: brand,
        sku: sku,
        thumbnail: thumbnail,
        images: images,
      );
}
