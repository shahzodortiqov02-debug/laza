import 'package:laza_app/domain/entities/payment_card_entity.dart';
import 'package:flutter/foundation.dart';

abstract class CardRepository {
  ValueNotifier<List<PaymentCardEntity>> get cards;
  Future<void> addCard(PaymentCardEntity card);
  Future<void> removeCard(String cardId);
  Future<void> loadCards();
}
