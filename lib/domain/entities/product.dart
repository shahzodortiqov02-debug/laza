import 'package:laza_app/domain/entities/review_entity.dart';

enum ProductCategory { men, women, unisex }

class Product {
  final String name;
  final String price; 
  final String image;
  final String brand;
  final String description;
  final List<String> images;
  final ProductCategory category;
  final List<ReviewEntity> reviews;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.brand,
    this.description = 'A premium quality item designed for comfort and style. Perfect for daily wear or athletic activities.',
    required this.images,
    this.category = ProductCategory.unisex,
    this.reviews = const [],
  });
}
