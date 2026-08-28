import 'product.dart';

class CartItemEntity {
  final Product product;
  int quantity;

  CartItemEntity({required this.product, this.quantity = 1});
}
