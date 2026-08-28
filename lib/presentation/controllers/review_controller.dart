import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:laza_app/domain/entities/review_entity.dart';

class ReviewController {
  ReviewController._internal();
  static final ReviewController instance = ReviewController._internal();

  final ValueNotifier<Map<String, List<ReviewEntity>>> productReviews = ValueNotifier({});

  Future<void> loadReviews() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? encoded = prefs.getString('all_product_reviews');
      if (encoded != null) {
        final Map<String, dynamic> decoded = jsonDecode(encoded);
        final Map<String, List<ReviewEntity>> loaded = {};
        
        decoded.forEach((key, value) {
          final List<dynamic> list = value;
          loaded[key] = list.map((item) => ReviewEntity.fromMap(item)).toList();
        });
        
        productReviews.value = loaded;
      }
    } catch (e) {
      debugPrint('Error loading reviews: $e');
    }
  }

  List<ReviewEntity> getReviewsForProduct(String productName) {
    return productReviews.value[productName] ?? [];
  }

  Future<void> addReview(String productName, ReviewEntity review) async {
    final current = Map<String, List<ReviewEntity>>.from(productReviews.value);
    final list = List<ReviewEntity>.from(current[productName] ?? []);
    list.insert(0, review);
    current[productName] = list;
    productReviews.value = current;
    await _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final Map<String, dynamic> toEncode = {};
      productReviews.value.forEach((key, value) {
        toEncode[key] = value.map((r) => r.toMap()).toList();
      });
      await prefs.setString('all_product_reviews', jsonEncode(toEncode));
    } catch (e) {
      debugPrint('Error saving reviews: $e');
    }
  }
}
