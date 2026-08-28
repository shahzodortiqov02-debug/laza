import 'package:flutter/material.dart';
import 'package:laza_app/core/locator.dart';
import 'package:laza_app/domain/entities/payment_card_entity.dart';

class CardController {
  CardController._internal();
  static final CardController instance = CardController._internal();

  ValueNotifier<List<PaymentCardEntity>> get cards => Locator.cardRepository.cards;

  void addCard(PaymentCardEntity card) {
    Locator.cardRepository.addCard(card);
  }

  void removeCard(String cardId) {
    Locator.cardRepository.removeCard(cardId);
  }
}
