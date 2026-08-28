import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';
import '../../domain/entities/cart_item.dart';
import 'package:laza_app/presentation/controllers/cart_controller.dart';

class CartScreen extends StatelessWidget {
  final bool isTab;
  const CartScreen({super.key, this.isTab = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isTab ? null : AppBar(
        leading: SamsungInteractive(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.all(12.0),
            child: Icon(Icons.arrow_back),
          ),
        ),
        title: const Text('Cart', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ValueListenableBuilder<List<CartItemEntity>>(
        valueListenable: CartController.instance.items,
        builder: (context, items, child) {
          if (items.isEmpty) {
            return const Center(child: Text('Your cart is empty', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.grey)));
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return _buildCartItem(context, items[index])
                        .animate()
                        .fadeIn(delay: (index * 100).ms)
                        .slideY(begin: 0.1, curve: Curves.easeOutQuad);
                  },
                ),
              ),
              _buildCheckoutSection(context, items).animate().fadeIn(delay: 300.ms),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, CartItemEntity item) {
    final colorScheme = Theme.of(context).colorScheme;
    return SamsungInteractive(
      onTap: () {}, // Navigate to product details if needed
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(item.product.image, width: 90, height: 90, fit: BoxFit.cover),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Text(item.product.price, style: const TextStyle(color: AppColors.grey, fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildQtyBtn(Icons.expand_more, () => CartController.instance.decrementQuantity(item)),
                      const SizedBox(width: 15),
                      Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                      const SizedBox(width: 15),
                      _buildQtyBtn(Icons.expand_less, () => CartController.instance.incrementQuantity(item)),
                      const Spacer(),
                      SamsungInteractive(
                        onTap: () => CartController.instance.removeFromCart(item),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(Icons.delete_outline, color: AppColors.grey, size: 22),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return SamsungInteractive(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.grey.withValues(alpha: 0.3), width: 1.5),
        ),
        child: Icon(icon, size: 18, color: AppColors.grey),
      ),
    );
  }

  Widget _buildCheckoutSection(BuildContext context, List<CartItemEntity> items) {

    final subtotal = items.fold(0.0, (sum, item) {
      final price = double.parse(item.product.price.replaceAll('\$', '').replaceAll(',', ''));
      return sum + (price * item.quantity);
    });
    const shipping = 10.0;
    final total = subtotal + shipping;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal', style: TextStyle(color: AppColors.grey)),
              Text('\$${subtotal.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shipping cost', style: TextStyle(color: AppColors.grey)),
              Text('\$10.00', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontSize: 16)),
              Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 30),
          SamsungButton(
            onTap: () => Navigator.pushNamed(context, '/address'),
            label: 'Checkout',
          ),
        ],
      ),
    );
  }
}
