import 'package:flutter/material.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  int _selectedType = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Add New Card'),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildTypeItem(0, Icons.credit_card),
                        _buildTypeItem(1, Icons.paypal),
                        _buildTypeItem(2, Icons.account_balance),
                      ],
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
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Add Card'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeItem(int index, IconData icon) {
    final colorScheme = Theme.of(context).colorScheme;
    bool isSelected = _selectedType == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedType = index),
      child: Container(
        width: (MediaQuery.of(context).size.width - 78) / 3,
        height: 50,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF7043).withValues(alpha: 0.1) : colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: isSelected ? Border.all(color: const Color(0xFFFF7043)) : null,
        ),
        child: Icon(icon, color: isSelected ? const Color(0xFFFF7043) : colorScheme.onSurface),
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
