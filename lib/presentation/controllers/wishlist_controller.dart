import 'package:flutter/material.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/core/locator.dart';

class WishlistController {
  WishlistController._internal();
  static final WishlistController instance = WishlistController._internal();

  ValueNotifier<List<Product>> get favorites => Locator.wishlistRepository.favorites;

  void toggleFavorite(Product product) {
    Locator.toggleFavoriteUseCase.call(product);
  }

  bool isFavorite(Product product) => Locator.wishlistRepository.isFavorite(product);
}
