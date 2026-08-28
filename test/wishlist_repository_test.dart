import 'package:flutter_test/flutter_test.dart';
import 'package:laza_app/data/repositories/wishlist_repository_impl.dart';
import 'package:laza_app/domain/entities/product.dart';

void main() {
  late WishlistRepositoryImpl repository;
  late Product product;

  setUp(() {
    repository = WishlistRepositoryImpl();
    product = Product(
      name: 'Test Product',
      price: '\$10.0',
      image: '',
      brand: 'Nike',
      images: [],
    );
  });

  test('toggles favorite status for a product', () {
    expect(repository.isFavorite(product), isFalse);

    repository.toggleFavorite(product);
    expect(repository.isFavorite(product), isTrue);
    expect(repository.favorites.value, hasLength(1));

    repository.toggleFavorite(product);
    expect(repository.isFavorite(product), isFalse);
    expect(repository.favorites.value, isEmpty);
  });
}
