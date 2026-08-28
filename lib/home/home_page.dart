import 'package:flutter/material.dart';
import '../theme/app_icons.dart';
import '../theme/app_colors.dart';
import '../theme/app_image.dart';
import '../screens/cart_screen.dart';
import '../screens/wallet_screen.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  String _selectedBrand = 'All';

  final List<Map<String, String>> _allProducts = [
    {'name': 'Nike Sportswear Club Fleece', 'price': '\$99', 'image': AppImages.nike1, 'brand': 'Nike'},
    {'name': 'Trail Running Jacket Nike Windrunner', 'price': '\$99', 'image': AppImages.nike2, 'brand': 'Nike'},
    {'name': 'Training Top Nike SportClash', 'price': '\$99', 'image': AppImages.nike3, 'brand': 'Nike'},
    {'name': 'Trail Running Jacket Nike Windrunner', 'price': '\$99', 'image': AppImages.nike4, 'brand': 'Nike'},
    {'name': 'Adidas Essentials Hoodie', 'price': '\$85', 'image': AppImages.adidas1, 'brand': 'Adidas'},
    {'name': 'Adidas Performance Tee', 'price': '\$45', 'image': AppImages.adidas1, 'brand': 'Adidas'},
    {'name': 'Puma Classic Tracksuit', 'price': '\$120', 'image': AppImages.puma1, 'brand': 'Puma'},
    {'name': 'Fila Heritage Jacket', 'price': '\$110', 'image': AppImages.fila1, 'brand': 'Fila'},
  ];

  List<Map<String, String>> _filteredProducts = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredProducts = _allProducts;
  }

  void _filterProducts(String query) {
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final matchesSearch = product['name']!.toLowerCase().contains(query.toLowerCase());
        final matchesBrand = _selectedBrand == 'All' || product['brand'] == _selectedBrand;
        return matchesSearch && matchesBrand;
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppDrawer(),
      appBar: _selectedIndex == 0 ? AppBar(
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.menu, size: 20),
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
              icon: const Icon(Icons.shopping_bag_outlined, size: 20),
              onPressed: () {
                setState(() {
                  _selectedIndex = 2; // Go to Bag tab
                });
              },
            ),
          ),
        ],
      ) : null,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeContent(theme, colorScheme),
          const Center(child: Text('Wishlist Page')),
          const CartScreen(isTab: true),
          const WalletScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home, color: AppColors.primary),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite, color: AppColors.primary),
              label: 'Wishlist'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              activeIcon: Icon(Icons.shopping_bag, color: AppColors.primary),
              label: 'Bag'),
          BottomNavigationBarItem(
              icon: Icon(Icons.wallet_outlined),
              activeIcon: Icon(Icons.account_balance_wallet, color: AppColors.primary),
              label: 'Wallet'),
        ],
      ),
    );
  }

  Widget _buildHomeContent(ThemeData theme, ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Text('Hello', style: theme.textTheme.headlineLarge),
          Text('Welcome to Laza.', style: theme.textTheme.bodyMedium),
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
                      hintText: 'Search...',
                      hintStyle: const TextStyle(color: AppColors.grey),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: AppIcons.svg(AppIcons.search,
                            color: AppColors.grey, size: 20),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.mic_none, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 25),
          _buildSectionHeader('Choose Brand'),
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildBrandItem(
                  context,
                  'Adidas',
                  AppIcons.svg(AppIcons.adidas, size: 20),
                ),
                _buildBrandItem(
                  context,
                  'Nike',
                  AppIcons.svg(AppIcons.nike, size: 20),
                ),
                _buildBrandItem(
                  context,
                  'Fila',
                  AppIcons.svg(AppIcons.fila, size: 20),
                ),
                _buildBrandItem(
                  context,
                  'Puma',
                  AppIcons.svg(AppIcons.puma, size: 20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          _buildSectionHeader('New Arrival'),
          const SizedBox(height: 15),
          _filteredProducts.isEmpty
              ? const Padding(
                  padding: EdgeInsets.only(top: 50),
                  child: Center(
                    child: Text('No products found'),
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
                    return _buildProductCard(
                      context,
                      _filteredProducts[index]['name']!,
                      _filteredProducts[index]['price']!,
                      _filteredProducts[index]['image']!,
                    );
                  },
                ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('View All',
            style: TextStyle(color: AppColors.grey, fontSize: 13)),
      ],
    );
  }

  Widget _buildBrandItem(BuildContext context, String name, Widget icon) {
    final isSelected = _selectedBrand == name;
    return GestureDetector(
      onTap: () => _selectBrand(name),
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withValues(alpha: 0.2) : Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SizedBox(
                width: 25,
                height: 25,
                child: Center(child: icon),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              name, 
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : null,
              )
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
      BuildContext context, String name, String price, String imagePath) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/product-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Icon(Icons.favorite_border,
                        color: AppColors.grey.withValues(alpha: 0.5)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(name,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 5),
          Text(price,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
