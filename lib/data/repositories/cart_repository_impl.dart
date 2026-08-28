import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:laza_app/domain/entities/cart_item.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/domain/repositories/cart_repository.dart';
import 'package:laza_app/core/locator.dart';

class CartRepositoryImpl implements CartRepository {
  static const String _storageKey = 'saved_cart_items';
  
  final ValueNotifier<List<CartItemEntity>> _items = ValueNotifier<List<CartItemEntity>>([]);

  @override
  ValueNotifier<List<CartItemEntity>> get items => _items;

  @override
  Future<void> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> encoded = prefs.getStringList(_storageKey) ?? [];
      
      if (encoded.isNotEmpty) {
        final allProducts = await Locator.productRepository.getAllProducts();
        final List<CartItemEntity> loaded = [];
        
        for (final entry in encoded) {
          final parts = entry.split('|');
          if (parts.length == 2) {
            final name = parts[0];
            final quantity = int.tryParse(parts[1]) ?? 1;
            
            final product = allProducts.firstWhere(
              (p) => p.name == name,
              orElse: () => allProducts.first,
            );
            loaded.add(CartItemEntity(product: product, quantity: quantity));
          }
        }
        _items.value = loaded;
      }
    } catch (e) {
      debugPrint('Error loading cart: $e');
    }
  }

  @override
  Future<void> addProductToCart(Product product) async {
    final current = List<CartItemEntity>.from(_items.value);
    final index = current.indexWhere((i) => i.product.name == product.name);
    if (index >= 0) {
      current[index].quantity += 1;
    } else {
      current.add(CartItemEntity(product: product));
    }
    _items.value = current;
    await _saveToPrefs();
  }

  @override
  Future<void> addToCart(CartItemEntity item) async {
    final current = List<CartItemEntity>.from(_items.value);
    current.add(item);
    _items.value = current;
    await _saveToPrefs();
  }

  @override
  Future<void> clearCart() async {
    _items.value = [];
    await _saveToPrefs();
  }

  @override
  double get subtotal {
    return _items.value.fold(0.0, (sum, item) {
      final price = double.tryParse(item.product.price.replaceAll('\$', '')) ?? 0.0;
      return sum + price * item.quantity;
    });
  }

  @override
  Future<void> decrementQuantity(CartItemEntity item) async {
    final current = List<CartItemEntity>.from(_items.value);
    final index = current.indexWhere((i) => i.product.name == item.product.name);
    if (index >= 0 && current[index].quantity > 1) {
      current[index].quantity -= 1;
      _items.value = current;
      await _saveToPrefs();
    }
  }

  @override
  Future<void> incrementQuantity(CartItemEntity item) async {
    final current = List<CartItemEntity>.from(_items.value);
    final index = current.indexWhere((i) => i.product.name == item.product.name);
    if (index >= 0) {
      current[index].quantity += 1;
      _items.value = current;
      await _saveToPrefs();
    }
  }

  @override
  Future<void> removeFromCart(CartItemEntity item) async {
    final current = List<CartItemEntity>.from(_items.value);
    current.removeWhere((i) => i.product.name == item.product.name);
    _items.value = current;
    await _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = _items.value.map((i) => '${i.product.name}|${i.quantity}').toList();
      await prefs.setStringList(_storageKey, encoded);
    } catch (e) {
      debugPrint('Error saving cart: $e');
    }
  }
}
