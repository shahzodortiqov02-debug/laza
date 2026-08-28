import 'package:flutter/foundation.dart';
import 'package:laza_app/domain/entities/product.dart';

abstract class OrderRepository {
  ValueNotifier<List<Product>> get purchasedProducts;
  void addPurchasedProducts(List<Product> products);
}
