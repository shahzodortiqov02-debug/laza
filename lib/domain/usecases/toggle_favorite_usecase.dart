import '../entities/product.dart';
import 'package:laza_app/domain/repositories/wishlist_repository.dart';

class ToggleFavoriteUseCase {
  final WishlistRepository repository;
  ToggleFavoriteUseCase(this.repository);

  Future<void> call(Product product) async {
    await repository.toggleFavorite(product);
  }
}
