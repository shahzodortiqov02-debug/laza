import 'package:flutter/material.dart';
import 'package:laza_app/presentation/controllers/cart_controller.dart';
import 'package:laza_app/presentation/controllers/order_controller.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.storefront, size: 64),
              const SizedBox(height: 16),
              const Text(
                'Payment method',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'You will pay at the store location.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(
          onPressed: _onConfirm,
          child: const Text('Confirm Order'),
        ),
      ),
    );
  }

  void _onConfirm() {
    final cartItems = CartController.instance.items.value;
    final products = cartItems.map((e) => e.product).toList();
    OrderController.instance.addPurchasedProducts(products);
    CartController.instance.clearCart();
    Navigator.pushNamed(context, '/order-confirmed');
  }
}
