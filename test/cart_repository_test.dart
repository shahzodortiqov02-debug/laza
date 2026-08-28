import 'package:flutter_test/flutter_test.dart';
import 'package:laza_app/data/repositories/cart_repository_impl.dart';
import 'package:laza_app/domain/entities/cart_item.dart';
import 'package:laza_app/domain/entities/product.dart';

void main() {
  late CartRepositoryImpl repository;
  late Product product;
  late CartItemEntity item;

  setUp(() {
    repository = CartRepositoryImpl();
    product = Product(
      name: 'Test Product',
      price: '\$10.0',
      image: '',
      brand: 'Nike',
      images: [],
    );
    item = CartItemEntity(product: product, quantity: 2);
  });

  test('adds a product to the cart and updates the subtotal', () {
    repository.addProductToCart(product);

    expect(repository.items.value, hasLength(1));
    expect(repository.items.value.first.quantity, 1);
    expect(repository.subtotal, 10.0);
  });

  test('increments and decrements the quantity for an existing item', () {
    repository.addProductToCart(product);
    repository.incrementQuantity(repository.items.value.first);

    expect(repository.items.value.first.quantity, 2);

    repository.decrementQuantity(repository.items.value.first);

    expect(repository.items.value.first.quantity, 1);
  });

  test('removes items and clears the cart', () {
    repository.addToCart(item);
    repository.removeFromCart(item);

    expect(repository.items.value, isEmpty);

    repository.addToCart(item);
    repository.clearCart();

    expect(repository.items.value, isEmpty);
  });
}
