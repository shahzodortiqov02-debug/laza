import 'package:laza_app/domain/repositories/product_repository.dart';
import 'package:laza_app/data/repositories/product_repository_impl.dart';
import 'package:laza_app/domain/repositories/cart_repository.dart';
import 'package:laza_app/data/repositories/cart_repository_impl.dart';
import 'package:laza_app/domain/repositories/wishlist_repository.dart';
import 'package:laza_app/data/repositories/wishlist_repository_impl.dart';
import 'package:laza_app/domain/repositories/auth_repository.dart';
import 'package:laza_app/data/repositories/auth_repository_impl.dart';
import 'package:laza_app/domain/repositories/card_repository.dart';
import 'package:laza_app/data/repositories/card_repository_impl.dart';
import 'package:laza_app/domain/repositories/order_repository.dart';
import 'package:laza_app/data/repositories/order_repository_impl.dart';

import 'package:laza_app/domain/usecases/add_to_cart_usecase.dart';
import 'package:laza_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:laza_app/presentation/controllers/review_controller.dart';

class Locator {
  static late ProductRepository productRepository;
  static late CartRepository cartRepository;
  static late WishlistRepository wishlistRepository;
  static late AuthRepository authRepository;
  static late CardRepository cardRepository;
  static late OrderRepository orderRepository;

  static late AddToCartUseCase addToCartUseCase;
  static late ToggleFavoriteUseCase toggleFavoriteUseCase;

  static void setup() {
    productRepository = ProductRepositoryImpl();
    cartRepository = CartRepositoryImpl();
    wishlistRepository = WishlistRepositoryImpl();
    authRepository = AuthRepositoryImpl();
    cardRepository = CardRepositoryImpl();
    orderRepository = OrderRepositoryImpl();

    addToCartUseCase = AddToCartUseCase(cartRepository);
    toggleFavoriteUseCase = ToggleFavoriteUseCase(wishlistRepository);
    
    // Asynchronously load data from persistent storage
    _loadInitialData();
  }

  static Future<void> _loadInitialData() async {
    await cardRepository.loadCards();
    await wishlistRepository.loadFavorites();
    await cartRepository.loadCart();
    // Use controller directly for simplicity in this demo architecture
    await ReviewController.instance.loadReviews();
  }
}
