import 'package:flutter/foundation.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  @override
  final ValueNotifier<List<Product>> purchasedProducts = ValueNotifier([]);

  @override
  void addPurchasedProducts(List<Product> products) {
    final current = List<Product>.from(purchasedProducts.value);
    current.addAll(products);
    purchasedProducts.value = current;
  }
}
