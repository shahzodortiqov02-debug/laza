import 'package:flutter/material.dart';
import 'package:laza_app/core/locator.dart';
import 'package:laza_app/domain/entities/product.dart';

class ProductListController {
  ProductListController._internal();
  static final ProductListController instance = ProductListController._internal();

  final ValueNotifier<List<Product>> products = ValueNotifier<List<Product>>([]);
  final ValueNotifier<bool> loading = ValueNotifier<bool>(false);
  
  // New: Global category filter
  final ValueNotifier<ProductCategory?> selectedCategory = ValueNotifier<ProductCategory?>(null);

  Future<void> loadProducts() async {
    loading.value = true;
    try {
      final list = await Locator.productRepository.getAllProducts();
      products.value = list;
    } finally {
      loading.value = false;
    }
  }

  void setCategory(ProductCategory category) {
    selectedCategory.value = category;
  }
}
