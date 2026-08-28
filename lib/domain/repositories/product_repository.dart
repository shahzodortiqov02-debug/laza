import 'package:laza_app/domain/entities/product.dart';

abstract class ProductRepository {
  /// Returns list of available products.
  Future<List<Product>> getAllProducts();

  /// Optional: future methods like getProductById, search, etc.
}
