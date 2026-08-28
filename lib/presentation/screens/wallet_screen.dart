import 'package:flutter/material.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/payment_card_entity.dart';
import 'package:laza_app/presentation/controllers/order_controller.dart';
import 'package:laza_app/presentation/controllers/card_controller.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet / Orders'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Cards', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SamsungInteractive(
                  onTap: () => Navigator.pushNamed(context, '/add-card'),
                  child: const Text('Add New', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 15),
            ValueListenableBuilder<List<PaymentCardEntity>>(
              valueListenable: CardController.instance.cards,
              builder: (context, cards, child) {
                if (cards.isEmpty) {
                  return SamsungInteractive(
                    onTap: () => Navigator.pushNamed(context, '/add-card'),
                    child: Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppColors.grey.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.grey.withValues(alpha: 0.2), style: BorderStyle.solid),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_card, size: 40, color: AppColors.grey),
                          SizedBox(height: 10),
                          Text('Add your first card', style: TextStyle(color: AppColors.grey)),
                        ],
                      ),
                    ),
                  );
                }
                
                return SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cards.length,
                    itemBuilder: (context, index) {
                      final card = cards[index];
                      return Container(
                        width: MediaQuery.of(context).size.width - 48,
                        margin: const EdgeInsets.only(right: 15),
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: index % 2 == 0 
                              ? [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)]
                              : [AppColors.black, AppColors.black.withValues(alpha: 0.8)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Balance', style: TextStyle(color: Colors.white70, fontSize: 14)),
                                Text(card.cardType, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '\$${card.balance.toStringAsFixed(2)}', 
                              style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)
                            ),
                            const Spacer(),
                            Text(
                              card.maskedNumber, 
                              style: const TextStyle(color: Colors.white, fontSize: 16, letterSpacing: 2)
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  card.cardOwner.toUpperCase(),
                                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                                ),
                                SamsungInteractive(
                                  onTap: () => CardController.instance.removeCard(card.id),
                                  child: const Icon(Icons.delete_outline, color: Colors.white70, size: 18),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            const Text('Purchased Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            ValueListenableBuilder<List<Product>>(
              valueListenable: OrderController.instance.purchasedProducts,
              builder: (context, products, child) {
                if (products.isEmpty) {
                  return const Center(child: Padding(
                    padding: EdgeInsets.only(top: 50),
                    child: Text('No orders yet'),
                  ));
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(product.image, width: 60, height: 60, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                                const SizedBox(height: 5),
                                Text(product.price, style: const TextStyle(color: AppColors.grey, fontSize: 11)),
                              ],
                            ),
                          ),
                          const Text('Delivered', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
