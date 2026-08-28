import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_image.dart';

class CartScreen extends StatelessWidget {
  final bool isTab;
  const CartScreen({super.key, this.isTab = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildCartItem(context, "Men's Tie-Dye T-Shirt Nike Sportswear", "\$45", AppImages.nike1),
          const SizedBox(height: 15),
          _buildCartItem(context, "Men's Tie-Dye T-Shirt Nike Sportswear", "\$45", AppImages.nike2),
          const SizedBox(height: 25),
          _buildInfoSection(
            context,
            "Delivery Address",
            "Chhatak, Sunamgonj 12/8AB",
            "Sylhet",
            Icons.location_on_outlined,
          ),
          const SizedBox(height: 15),
          _buildInfoSection(
            context,
            "Payment Method",
            "Visa Classic",
            "**** 7690",
            Icons.credit_card_outlined,
          ),
          const SizedBox(height: 25),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Order Info', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 15),
          _buildOrderRow("Subtotal", "\$110"),
          _buildOrderRow("Shipping cost", "\$10"),
          _buildOrderRow("Total", "\$120", isTotal: true),
          const SizedBox(height: 100),
        ],
      ),
    );

    if (isTab) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Cart'),
          automaticallyImplyLeading: false,
        ),
        body: content,
        bottomSheet: Container(
          padding: const EdgeInsets.all(20),
          color: theme.scaffoldBackgroundColor,
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/payment'),
            child: const Text('Checkout'),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Cart'),
      ),
      body: content,
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        color: theme.scaffoldBackgroundColor,
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/payment'),
          child: const Text('Checkout'),
        ),
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, String title, String price, String imagePath) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text(price, style: const TextStyle(color: AppColors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.keyboard_arrow_down, size: 20, color: AppColors.grey),
                    const SizedBox(width: 8),
                    const Text('1', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    const Icon(Icons.keyboard_arrow_up, size: 20, color: AppColors.grey),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.grey.withValues(alpha: 0.2)),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.delete_outline, size: 18, color: AppColors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context, String title, String line1, String line2, IconData icon) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        if (title == "Delivery Address") {
          Navigator.pushNamed(context, '/address');
        } else if (title == "Payment Method") {
          Navigator.pushNamed(context, '/payment');
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const Icon(Icons.keyboard_arrow_right, color: AppColors.grey),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.primary),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(line1, style: const TextStyle(fontSize: 14)),
                    Text(line2, style: const TextStyle(color: AppColors.grey, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.check_circle, color: Colors.green, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isTotal ? null : AppColors.grey, fontSize: isTotal ? 16 : 14, fontWeight: isTotal ? FontWeight.bold : null)),
          Text(value, style: TextStyle(fontSize: isTotal ? 16 : 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
