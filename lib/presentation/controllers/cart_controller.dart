import 'package:flutter/material.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/core/locator.dart';
import 'package:laza_app/domain/entities/cart_item.dart';

class CartController {
  CartController._internal();
  static final CartController instance = CartController._internal();

  // Expose repository's notifier
  ValueNotifier<List<CartItemEntity>> get items => Locator.cartRepository.items;

  void addToCart(Product product) {
    Locator.addToCartUseCase.call(product);
  }

  void removeFromCart(CartItemEntity item) {
    Locator.cartRepository.removeFromCart(item);
  }

  void incrementQuantity(CartItemEntity item) {
    Locator.cartRepository.incrementQuantity(item);
  }

  void decrementQuantity(CartItemEntity item) {
    Locator.cartRepository.decrementQuantity(item);
  }

  void clearCart() {
    Locator.cartRepository.clearCart();
  }

  double get subtotal => Locator.cartRepository.subtotal;
}
