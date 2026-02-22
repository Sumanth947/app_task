import 'package:equatable/equatable.dart';

/// Domain entity for full product detail.
class ProductDetailEntity extends Equatable {
  const ProductDetailEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.rating,
    required this.brand,
    required this.sku,
    this.thumbnail,
    this.images = const [],
  });

  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final double rating;
  final String brand;
  final String sku;
  final String? thumbnail;
  final List<String> images;

  @override
  List<Object?> get props => [id, title, description, price, category, rating, brand, sku, thumbnail, images];
}
