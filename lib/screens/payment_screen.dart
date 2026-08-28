import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _saveCardInfo = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Payment'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Cards PageView placeholder
                    SizedBox(
                      height: 190,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildCreditCard(
                            context,
                            'Mrh Raju',
                            'Visa Classic',
                            '5254 **** **** 7690',
                            '\$3,763.87',
                            const Color(0xFFFF7043),
                          ),
                          const SizedBox(width: 15),
                          _buildCreditCard(
                            context,
                            'Mrh Raju',
                            'Mastercard',
                            '5254 **** **** 7690',
                            '\$3,763.87',
                            const Color(0xFF51595A),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.pushNamed(context, '/add-card'),
                        icon: const Icon(Icons.add_box_outlined, size: 20),
                        label: const Text('Add new card'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    _buildTextField(context, 'Card Owner', 'Mrh Raju'),
                    const SizedBox(height: 20),
                    _buildTextField(context, 'Card Number', '5254 7634 8734 7690'),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(child: _buildTextField(context, 'EXP', '24/24')),
                        const SizedBox(width: 15),
                        Expanded(child: _buildTextField(context, 'CVV', '7763')),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Save card info', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        Switch.adaptive(
                          value: _saveCardInfo,
                          activeTrackColor: Colors.green,
                          onChanged: (v) => setState(() => _saveCardInfo = v),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/order-confirmed'),
                child: const Text('Save Card'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreditCard(BuildContext context, String name, String type, String number, String balance, Color color) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const Text('VISA', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
            ],
          ),
          const Spacer(),
          Text(type, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 5),
          Text(number, style: const TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2)),
          const SizedBox(height: 10),
          Text(balance, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String label, String hint) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.3)),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}
