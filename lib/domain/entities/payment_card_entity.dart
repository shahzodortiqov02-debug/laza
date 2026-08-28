class PaymentCardEntity {
  final String id;
  final String cardOwner;
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final String cardType; 
  final double balance; // Added balance field

  PaymentCardEntity({
    required this.id,
    required this.cardOwner,
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
    required this.cardType,
    this.balance = 0.0,
  });

  String get maskedNumber {
    if (cardNumber.length < 4) return cardNumber;
    return '**** **** **** ${cardNumber.substring(cardNumber.length - 4)}';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cardOwner': cardOwner,
      'cardNumber': cardNumber,
      'expiryDate': expiryDate,
      'cvv': cvv,
      'cardType': cardType,
      'balance': balance,
    };
  }

  factory PaymentCardEntity.fromMap(Map<String, dynamic> map) {
    return PaymentCardEntity(
      id: map['id'] ?? '',
      cardOwner: map['cardOwner'] ?? '',
      cardNumber: map['cardNumber'] ?? '',
      expiryDate: map['expiryDate'] ?? '',
      cvv: map['cvv'] ?? '',
      cardType: map['cardType'] ?? '',
      balance: (map['balance'] ?? 0.0).toDouble(),
    );
  }
}
