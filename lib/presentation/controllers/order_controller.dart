import 'package:flutter/material.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/core/locator.dart';

class OrderController {
  OrderController._internal();
  static final OrderController instance = OrderController._internal();

  ValueNotifier<List<Product>> get purchasedProducts => Locator.orderRepository.purchasedProducts;

  void addPurchasedProducts(List<Product> products) {
    Locator.orderRepository.addPurchasedProducts(products);
  }
}
