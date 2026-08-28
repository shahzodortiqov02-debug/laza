import '../entities/product.dart';
import 'package:laza_app/domain/repositories/cart_repository.dart';

class AddToCartUseCase {
  final CartRepository repository;
  AddToCartUseCase(this.repository);

  Future<void> call(Product product) async {
    await repository.addProductToCart(product);
  }
}
