import 'package:flutter/material.dart';
import 'package:laza_app/domain/entities/cart_item.dart';
import 'package:laza_app/domain/entities/product.dart';

abstract class CartRepository {
  ValueNotifier<List<CartItemEntity>> get items;

  Future<void> loadCart();
  Future<void> addToCart(CartItemEntity item);
  Future<void> addProductToCart(Product product);
  Future<void> removeFromCart(CartItemEntity item);
  Future<void> incrementQuantity(CartItemEntity item);
  Future<void> decrementQuantity(CartItemEntity item);
  Future<void> clearCart();

  double get subtotal;
}
