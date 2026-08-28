import 'package:flutter/material.dart';
import 'package:laza_app/domain/entities/product.dart';

abstract class WishlistRepository {
  ValueNotifier<List<Product>> get favorites;

  Future<void> loadFavorites();
  Future<void> toggleFavorite(Product product);
  bool isFavorite(Product product);
}
