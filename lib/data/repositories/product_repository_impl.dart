import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/domain/repositories/product_repository.dart';
import 'package:laza_app/presentation/theme/app_image.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return [
      // ==========================================
      // NIKE - MEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Nike Sportswear Club Fleece',
        price: '\$99',
        image: AppImages.nike1,
        brand: 'Nike',
        category: ProductCategory.men,
        images: [AppImages.nike1, AppImages.nike2, AppImages.nike3, AppImages.nike4, AppImages.nike5, AppImages.nike6],
      ),
      Product(
        name: 'Nike Air Max Jacket',
        price: '\$110',
        image: AppImages.nike4,
        brand: 'Nike',
        category: ProductCategory.men,
        images: [AppImages.nike4, AppImages.nike1, AppImages.nike2, AppImages.nike3, AppImages.nike5, AppImages.nike6],
      ),
      Product(
        name: 'Nike Tech Pack Hoodie',
        price: '\$150',
        image: AppImages.nike5,
        brand: 'Nike',
        category: ProductCategory.men,
        images: [AppImages.nike5, AppImages.nike6, AppImages.nike1, AppImages.nike2, AppImages.nike3, AppImages.nike4],
      ),
      Product(
        name: 'Nike Windrunner Trail',
        price: '\$95',
        image: AppImages.nike2,
        brand: 'Nike',
        category: ProductCategory.men,
        images: [AppImages.nike2, AppImages.nike3, AppImages.nike4, AppImages.nike5, AppImages.nike6, AppImages.nike1],
      ),

      // ==========================================
      // NIKE - WOMEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Nike Women\'s Air Max',
        price: '\$120',
        image: AppImages.nikeW1,
        brand: 'Nike',
        category: ProductCategory.women,
        images: [AppImages.nikeW1, AppImages.nikeW2, AppImages.nikeW3, AppImages.nikeW4],
      ),
      Product(
        name: 'Nike Women\'s Training Hoody',
        price: '\$85',
        image: AppImages.nikeW2,
        brand: 'Nike',
        category: ProductCategory.women,
        images: [AppImages.nikeW2, AppImages.nikeW1, AppImages.nikeW3, AppImages.nikeW4],
      ),
      Product(
        name: 'Nike React Flyknit Women',
        price: '\$130',
        image: AppImages.nikeW3,
        brand: 'Nike',
        category: ProductCategory.women,
        images: [AppImages.nikeW3, AppImages.nikeW1, AppImages.nikeW2, AppImages.nikeW4],
      ),
      Product(
        name: 'Nike Women\'s Sport Pant',
        price: '\$70',
        image: AppImages.nikeW4,
        brand: 'Nike',
        category: ProductCategory.women,
        images: [AppImages.nikeW4, AppImages.nikeW1, AppImages.nikeW2, AppImages.nikeW3],
      ),

      // ==========================================
      // ADIDAS - MEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Adidas Essentials Hoodie',
        price: '\$85',
        image: AppImages.adidas1,
        brand: 'Adidas',
        category: ProductCategory.men,
        images: [AppImages.adidas1, AppImages.adidas2, AppImages.adidas3, AppImages.adidas4],
      ),
      Product(
        name: 'Adidas Performance Jacket',
        price: '\$95',
        image: AppImages.adidas2,
        brand: 'Adidas',
        category: ProductCategory.men,
        images: [AppImages.adidas2, AppImages.adidas3, AppImages.adidas4, AppImages.adidas1],
      ),
      Product(
        name: 'Adidas Training 3-Stripes',
        price: '\$45',
        image: AppImages.adidas3,
        brand: 'Adidas',
        category: ProductCategory.men,
        images: [AppImages.adidas3, AppImages.adidas4, AppImages.adidas1, AppImages.adidas2],
      ),
      Product(
        name: 'Adidas Heritage Jersey',
        price: '\$60',
        image: AppImages.adidas4,
        brand: 'Adidas',
        category: ProductCategory.men,
        images: [AppImages.adidas4, AppImages.adidas1, AppImages.adidas2, AppImages.adidas3],
      ),

      // ==========================================
      // ADIDAS - WOMEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Adidas Women\'s Originals',
        price: '\$80',
        image: AppImages.adidasW1,
        brand: 'Adidas',
        category: ProductCategory.women,
        images: [AppImages.adidasW1, AppImages.adidasW2, AppImages.adidasW3, AppImages.adidasW4],
      ),
      Product(
        name: 'Adidas W Sport Tee',
        price: '\$40',
        image: AppImages.adidasW2,
        brand: 'Adidas',
        category: ProductCategory.women,
        images: [AppImages.adidasW2, AppImages.adidasW1, AppImages.adidasW3, AppImages.adidasW4],
      ),
      Product(
        name: 'Adidas W Leggings',
        price: '\$55',
        image: AppImages.adidasW4,
        brand: 'Adidas',
        category: ProductCategory.women,
        images: [AppImages.adidasW4, AppImages.adidasW1, AppImages.adidasW2, AppImages.adidasW3],
      ),
      Product(
        name: 'Adidas Women\'s Court Jacket',
        price: '\$75',
        image: AppImages.adidasW3,
        brand: 'Adidas',
        category: ProductCategory.women,
        images: [AppImages.adidasW3, AppImages.adidasW1, AppImages.adidasW2, AppImages.adidasW4],
      ),

      // ==========================================
      // FILA - MEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Fila Sport komplekt',
        price: '\$1000',
        image: AppImages.fila1,
        brand: 'Fila',
        category: ProductCategory.men,
        images: [AppImages.fila1, AppImages.fila2, AppImages.fila3, AppImages.fila4],
      ),
      Product(
        name: 'Fila Heritage Jacket',
        price: '\$95',
        image: AppImages.fila2,
        brand: 'Fila',
        category: ProductCategory.men,
        images: [AppImages.fila2, AppImages.fila3, AppImages.fila4, AppImages.fila1],
      ),
      Product(
        name: 'Fila Training Set',
        price: '\$90',
        image: AppImages.fila3,
        brand: 'Fila',
        category: ProductCategory.men,
        images: [AppImages.fila3, AppImages.fila4, AppImages.fila1, AppImages.fila2],
      ),
      Product(
        name: 'Fila Court Hoodie',
        price: '\$80',
        image: AppImages.fila4,
        brand: 'Fila',
        category: ProductCategory.men,
        images: [AppImages.fila4, AppImages.fila1, AppImages.fila2, AppImages.fila3],
      ),

      // ==========================================
      // FILA - WOMEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Fila Women\'s Tracksuit',
        price: '\$120',
        image: AppImages.filaW1,
        brand: 'Fila',
        category: ProductCategory.women,
        images: [AppImages.filaW1, AppImages.filaW2, AppImages.filaW3, AppImages.filaW4],
      ),
      Product(
        name: 'Fila W Heritage Tee',
        price: '\$35',
        image: AppImages.filaW2,
        brand: 'Fila',
        category: ProductCategory.women,
        images: [AppImages.filaW2, AppImages.filaW1, AppImages.filaW3, AppImages.filaW4],
      ),
      Product(
        name: 'Fila Women\'s Joggers',
        price: '\$60',
        image: AppImages.filaW3,
        brand: 'Fila',
        category: ProductCategory.women,
        images: [AppImages.filaW3, AppImages.filaW1, AppImages.filaW2, AppImages.filaW4],
      ),
      Product(
        name: 'Fila W Disruptor Top',
        price: '\$45',
        image: AppImages.filaW4,
        brand: 'Fila',
        category: ProductCategory.women,
        images: [AppImages.filaW4, AppImages.filaW1, AppImages.filaW2, AppImages.filaW3],
      ),

      // ==========================================
      // PUMA - MEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Puma Classic Tracksuit',
        price: '\$120',
        image: AppImages.puma2,
        brand: 'Puma',
        category: ProductCategory.men,
        images: [AppImages.puma2, AppImages.puma3, AppImages.puma4, AppImages.puma1],
      ),
      Product(
        name: 'Puma Training Jacket',
        price: '\$85',
        image: AppImages.puma3,
        brand: 'Puma',
        category: ProductCategory.men,
        images: [AppImages.puma3, AppImages.puma2, AppImages.puma4, AppImages.puma1],
      ),
      Product(
        name: 'Puma Essentials Hoodie',
        price: '\$75',
        image: AppImages.puma1,
        brand: 'Puma',
        category: ProductCategory.men,
        images: [AppImages.puma1, AppImages.puma2, AppImages.puma3, AppImages.puma4],
      ),
      Product(
        name: 'Puma Court Jacket',
        price: '\$90',
        image: AppImages.puma4,
        brand: 'Puma',
        category: ProductCategory.men,
        images: [AppImages.puma4, AppImages.puma1, AppImages.puma2, AppImages.puma3],
      ),

      // ==========================================
      // PUMA - WOMEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Puma Women\'s Training',
        price: '\$80',
        image: AppImages.pumaW1,
        brand: 'Puma',
        category: ProductCategory.women,
        images: [AppImages.pumaW1, AppImages.pumaW2, AppImages.pumaW3, AppImages.pumaW4],
      ),
      Product(
        name: 'Puma W Sport Shorts',
        price: '\$40',
        image: AppImages.pumaW2,
        brand: 'Puma',
        category: ProductCategory.women,
        images: [AppImages.pumaW2, AppImages.pumaW1, AppImages.pumaW3, AppImages.pumaW4],
      ),
      Product(
        name: 'Puma Women\'s Logo Tee',
        price: '\$35',
        image: AppImages.pumaW3,
        brand: 'Puma',
        category: ProductCategory.women,
        images: [AppImages.pumaW3, AppImages.pumaW1, AppImages.pumaW2, AppImages.pumaW4],
      ),
      Product(
        name: 'Puma W Essential Hoodie',
        price: '\$75',
        image: AppImages.pumaW4,
        brand: 'Puma',
        category: ProductCategory.women,
        images: [AppImages.pumaW4, AppImages.pumaW1, AppImages.pumaW2, AppImages.pumaW3],
      ),

      // ==========================================
      // W BRAND - WOMEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'W Oversized Hoodie',
        price: '\$88',
        image: AppImages.nikeW1,
        brand: 'W',
        category: ProductCategory.women,
        images: [AppImages.nikeW1, AppImages.nikeW2, AppImages.nikeW3, AppImages.nikeW4],
      ),
      Product(
        name: 'W Sport Jacket',
        price: '\$92',
        image: AppImages.adidasW1,
        brand: 'W',
        category: ProductCategory.women,
        images: [AppImages.adidasW1, AppImages.adidasW2, AppImages.adidasW4, AppImages.adidasW1],
      ),
      Product(
        name: 'W Relaxed Joggers',
        price: '\$64',
        image: AppImages.filaW3,
        brand: 'W',
        category: ProductCategory.women,
        images: [AppImages.filaW1, AppImages.filaW2, AppImages.filaW3, AppImages.filaW4],
      ),
      Product(
        name: 'W Essentials Tee',
        price: '\$48',
        image: AppImages.pumaW4,
        brand: 'W',
        category: ProductCategory.women,
        images: [AppImages.pumaW1, AppImages.pumaW2, AppImages.pumaW3, AppImages.pumaW4],
      ),

      // ==========================================
      // BLUE - WOMEN (4 ITEMS)
      // ==========================================
      Product(
        name: 'Blue Soft Hoodie',
        price: '\$86',
        image: AppImages.adidasW1,
        brand: 'Blue',
        category: ProductCategory.women,
        images: [AppImages.adidasW1, AppImages.adidasW2, AppImages.adidasW4, AppImages.adidasW1],
      ),
      Product(
        name: 'Blue Sport Jacket',
        price: '\$94',
        image: AppImages.nikeW2,
        brand: 'Blue',
        category: ProductCategory.women,
        images: [AppImages.nikeW1, AppImages.nikeW2, AppImages.nikeW3, AppImages.nikeW4],
      ),
      Product(
        name: 'Blue Relaxed Pants',
        price: '\$68',
        image: AppImages.filaW3,
        brand: 'Blue',
        category: ProductCategory.women,
        images: [AppImages.filaW1, AppImages.filaW2, AppImages.filaW3, AppImages.filaW4],
      ),
      Product(
        name: 'Blue Basics Tee',
        price: '\$44',
        image: AppImages.pumaW4,
        brand: 'Blue',
        category: ProductCategory.women,
        images: [AppImages.pumaW1, AppImages.pumaW2, AppImages.pumaW3, AppImages.pumaW4],
      ),
    ];
  }
}
