import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:laza_app/domain/entities/payment_card_entity.dart';
import 'package:laza_app/domain/repositories/card_repository.dart';

class CardRepositoryImpl implements CardRepository {
  static const String _storageKey = 'saved_payment_cards';
  
  @override
  final ValueNotifier<List<PaymentCardEntity>> cards = ValueNotifier([]);

  @override
  Future<void> loadCards() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? cardsJson = prefs.getString(_storageKey);
      
      if (cardsJson != null) {
        final List<dynamic> decoded = jsonDecode(cardsJson);
        cards.value = decoded.map((item) => PaymentCardEntity.fromMap(item)).toList();
      } else {
        // No default card, start empty as requested
        cards.value = [];
        await _saveToPrefs();
      }
    } catch (e) {
      debugPrint('Error loading cards: $e');
    }
  }

  @override
  Future<void> addCard(PaymentCardEntity card) async {
    final current = List<PaymentCardEntity>.from(cards.value);
    current.add(card);
    cards.value = current;
    await _saveToPrefs();
  }

  @override
  Future<void> removeCard(String cardId) async {
    final current = List<PaymentCardEntity>.from(cards.value);
    current.removeWhere((c) => c.id == cardId);
    cards.value = current;
    await _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encoded = jsonEncode(cards.value.map((c) => c.toMap()).toList());
      await prefs.setString(_storageKey, encoded);
    } catch (e) {
      debugPrint('Error saving cards: $e');
    }
  }
}
