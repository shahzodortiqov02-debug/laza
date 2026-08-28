import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:laza_app/presentation/theme/app_icons.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/theme/app_image.dart';
import 'package:laza_app/presentation/screens/cart_screen.dart';
import 'package:laza_app/presentation/screens/wallet_screen.dart';
import 'package:laza_app/presentation/screens/wishlist_screen.dart';
import 'package:laza_app/presentation/widgets/app_drawer.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/presentation/controllers/wishlist_controller.dart';
import 'package:laza_app/presentation/controllers/product_list_controller.dart';
import 'package:laza_app/presentation/controllers/navigation_controller.dart';
import 'package:laza_app/presentation/controllers/voice_controller.dart';
import 'package:laza_app/presentation/widgets/custom_tab_bar.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:laza_app/providers/language_provider.dart';
import 'package:laza_app/l10n/app_localizations.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _selectedBrand = 'All';

  List<Product> _filteredProducts = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    ProductListController.instance.loadProducts();
    _filteredProducts = ProductListController.instance.products.value;
    ProductListController.instance.products.addListener(_onProductsChanged);
    ProductListController.instance.selectedCategory.addListener(_onProductsChanged);
  }

  void _onProductsChanged() {
    if (mounted) {
      setState(() {
        _filterProducts(_searchController.text);
      });
    }
  }

  void _filterProducts(String query) {
    setState(() {
      final all = ProductListController.instance.products.value;
      final category = ProductListController.instance.selectedCategory.value;
      
      _filteredProducts = all.where((product) {
        final matchesSearch = product.name.toLowerCase().contains(query.toLowerCase());
        final matchesBrand = _selectedBrand == 'All' || product.brand == _selectedBrand;
        
        bool matchesCategory = true;
        if (category != null && category != ProductCategory.unisex) {
          matchesCategory = product.category == category || product.category == ProductCategory.unisex;
        }
        
        return matchesSearch && matchesBrand && matchesCategory;
      }).toList();
    });
  }

  void _selectBrand(String brand) {
    setState(() {
      if (_selectedBrand == brand) {
        _selectedBrand = 'All';
      } else {
        _selectedBrand = brand;
      }
      _filterProducts(_searchController.text);
    });
  }

  void _onVoiceResult(String words) {
    setState(() {
      _searchController.text = words;
      _filterProducts(words);
    });
  }

  @override
  void dispose() {
    ProductListController.instance.products.removeListener(_onProductsChanged);
    ProductListController.instance.selectedCategory.removeListener(_onProductsChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final languageCode = context.watch<LanguageProvider>().languageCode;

    String translate(String key) {
      return AppLocalizations.translate(key, languageCode);
    }

    return ValueListenableBuilder<int>(
      valueListenable: NavigationController.instance.selectedIndex,
      builder: (context, selectedIndex, child) {
        return Scaffold(
          key: _scaffoldKey,
          drawer: const AppDrawer(),
          appBar: selectedIndex == 0
              ? AppBar(
                  leading: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.menu, size: 20, color: AppColors.black),
                      onPressed: () {
                        _scaffoldKey.currentState?.openDrawer();
                      },
                    ),
                  ),
                  actions: [
                    Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.shopping_bag_outlined,
                            size: 20, color: AppColors.black),
                        onPressed: () {
                          NavigationController.instance.setSelectedIndex(2);
                        },
                      ),
                    ),
                  ],
                )
              : null,
          body: IndexedStack(
            index: selectedIndex,
            children: [
              _buildHomeContent(theme, colorScheme, translate),
              const WishlistScreen(),
              const CartScreen(isTab: true),
              const WalletScreen(),
            ],
          ),
          bottomNavigationBar: CustomLazaTabBar(
            selectedIndex: selectedIndex,
            onTabSelected: (index) {
              NavigationController.instance.setSelectedIndex(index);
            },
            items: [
              LazaTabItem(icon: Icons.home_outlined, label: translate('home')),
              LazaTabItem(icon: Icons.favorite_border, label: translate('wishlist')),
              LazaTabItem(icon: Icons.shopping_bag_outlined, label: translate('bag')),
              LazaTabItem(icon: Icons.wallet_outlined, label: translate('wallet')),
            ],
          ),
        );
      },
    );
  }


  Widget _buildHomeContent(ThemeData theme, ColorScheme colorScheme, String Function(String) translate) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Text(translate('hello'), style: theme.textTheme.headlineLarge),
          Text(translate('welcome_to_laza'), style: theme.textTheme.bodyMedium),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _filterProducts,
                    decoration: InputDecoration(
                      hintText: translate('search'),
                      hintStyle: const TextStyle(color: AppColors.grey),
                      prefixIconConstraints: const BoxConstraints(minWidth: 40),
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 15, right: 10),
                        child: Icon(Icons.search, color: AppColors.grey, size: 25),
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              ValueListenableBuilder<bool>(
                valueListenable: VoiceController.instance.isListening,
                builder: (context, isListening, child) {
                  return GestureDetector(
                    onTap: () async {
                      if (isListening) {
                        VoiceController.instance.stopListening();
                      } else {
                        try {
                          await VoiceController.instance.startListening(_onVoiceResult);
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Voice search not available on this device')),
                            );
                          }
                        }
                      }
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: isListening ? Colors.red : AppColors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        isListening ? Icons.stop : Icons.mic_none, 
                        color: Colors.white
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildCategoryToggle(translate),
          const SizedBox(height: 25),
          _buildSectionHeader(translate('choose_brand'), translate),
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildBrandItem(context, 'Adidas', AppIcons.adidas),
                _buildBrandItem(context, 'Nike', AppIcons.nike),
                _buildBrandItem(context, 'Fila', AppIcons.fila),
                _buildBrandItem(context, 'Puma', AppIcons.puma),
              ],
            ),
          ),
          const SizedBox(height: 25),
          _buildSectionHeader(translate('new_arrival'), translate),
          const SizedBox(height: 15),
          _filteredProducts.isEmpty
              ? const Padding(
                  padding: EdgeInsets.only(top: 50),
                  child: Center(
                    child: Text('No products found for this category'),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    return _buildProductCard(context, _filteredProducts[index], index);
                  },
                ),
        ],
      ),
    );
  }

  Widget _buildCategoryToggle(String Function(String) translate) {
    return ValueListenableBuilder<ProductCategory?>(
      valueListenable: ProductListController.instance.selectedCategory,
      builder: (context, selectedCategory, child) {
        return Row(
          children: [
            Expanded(child: _buildCategoryTab(translate('men'), ProductCategory.men, selectedCategory == ProductCategory.men)),
            const SizedBox(width: 10),
            Expanded(child: _buildCategoryTab(translate('women'), ProductCategory.women, selectedCategory == ProductCategory.women)),
          ],
        );
      },
    );
  }

  Widget _buildCategoryTab(String label, ProductCategory category, bool isSelected) {
    return SamsungInteractive(
      onTap: () => ProductListController.instance.setCategory(category),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.grey,
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String Function(String) translate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(translate('view_all'), style: const TextStyle(color: AppColors.grey, fontSize: 13)),
      ],
    );
  }

  Widget _buildBrandItem(BuildContext context, String name, String iconPath) {
    final isSelected = _selectedBrand == name;
    final theme = Theme.of(context);
    
    return SamsungInteractive(
      onTap: () => _selectBrand(name),
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withValues(alpha: 0.2) : theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: SizedBox(
                width: 25,
                height: 25,
                child: Center(
                  child: AppIcons.svg(
                    iconPath, 
                    size: 20, 
                    color: isSelected ? Colors.white : theme.colorScheme.onSurface
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              name, 
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : null,
              )
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product, int index) {
    return SamsungInteractive(
      onTap: () => Navigator.pushNamed(
        context, 
        '/product-details',
        arguments: product,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Hero(
                      tag: '${product.brand}_${product.name}',
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        filterQuality: FilterQuality.high,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            AppImages.person,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            filterQuality: FilterQuality.high,
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: ValueListenableBuilder<List<Product>>(
                    valueListenable: WishlistController.instance.favorites,
                      builder: (context, favorites, child) {
                      final isFavorite = WishlistController.instance.isFavorite(product);
                        return SamsungInteractive(
                        onTap: () => WishlistController.instance.toggleFavorite(product),
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border, 
                            color: isFavorite ? Colors.red : AppColors.grey.withValues(alpha: 0.5),
                            size: 20,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(product.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.grey), maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  product.price, 
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Row(
                children: [
                  Icon(Icons.star, color: Colors.orange, size: 14),
                  SizedBox(width: 4),
                  Text('4.8', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 50).ms).slideY(begin: 0.1, curve: Curves.easeOutQuad);
  }
}
