import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/domain/repositories/wishlist_repository.dart';
import 'package:laza_app/core/locator.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  static const String _storageKey = 'saved_wishlist_names';
  
  final ValueNotifier<List<Product>> _favorites = ValueNotifier<List<Product>>([]);

  @override
  ValueNotifier<List<Product>> get favorites => _favorites;

  @override
  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> names = prefs.getStringList(_storageKey) ?? [];
      
      if (names.isNotEmpty) {
        final allProducts = await Locator.productRepository.getAllProducts();
        final List<Product> loaded = [];
        
        for (final name in names) {
          final product = allProducts.firstWhere(
            (p) => p.name == name,
            orElse: () => allProducts.first, // fallback
          );
          loaded.add(product);
        }
        _favorites.value = loaded;
      }
    } catch (e) {
      debugPrint('Error loading wishlist: $e');
    }
  }

  @override
  Future<void> toggleFavorite(Product product) async {
    final current = List<Product>.from(_favorites.value);
    if (isFavorite(product)) {
      current.removeWhere((p) => p.name == product.name);
    } else {
      current.add(product);
    }
    _favorites.value = current;
    await _saveToPrefs();
  }

  @override
  bool isFavorite(Product product) {
    return _favorites.value.any((p) => p.name == product.name);
  }

  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final names = _favorites.value.map((p) => p.name).toList();
      await prefs.setStringList(_storageKey, names);
    } catch (e) {
      debugPrint('Error saving wishlist: $e');
    }
  }
}
