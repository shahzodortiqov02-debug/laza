import 'package:flutter/material.dart';
import 'package:laza_app/presentation/controllers/card_controller.dart';
import '../../domain/entities/payment_card_entity.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  int _selectedType = 0;
  final _ownerController = TextEditingController();
  final _numberController = TextEditingController();
  final _expController = TextEditingController();
  final _cvvController = TextEditingController();
  final _balanceController = TextEditingController(text: '1000'); // Default demo balance
  bool _isLoading = false;

  @override
  void dispose() {
    _ownerController.dispose();
    _numberController.dispose();
    _expController.dispose();
    _cvvController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  Future<void> _addCard() async {
    if (_ownerController.text.isEmpty || _numberController.text.isEmpty || 
        _expController.text.isEmpty || _cvvController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final card = PaymentCardEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        cardOwner: _ownerController.text,
        cardNumber: _numberController.text.replaceAll(' ', ''),
        expiryDate: _expController.text,
        cvv: _cvvController.text,
        cardType: _selectedType == 0 ? 'Visa' : _selectedType == 1 ? 'Mastercard' : 'Bank',
        balance: double.tryParse(_balanceController.text) ?? 0.0,
      );

      CardController.instance.addCard(card);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Card added successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding card: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    _buildTextField(context, 'Card Owner', 'Enter name', _ownerController),
                    const SizedBox(height: 20),
                    _buildTextField(context, 'Card Number', 'Enter card number', _numberController, keyboardType: TextInputType.number),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(child: _buildTextField(context, 'EXP', 'MM/YY', _expController)),
                        const SizedBox(width: 15),
                        Expanded(child: _buildTextField(context, 'CVV', '123', _cvvController, keyboardType: TextInputType.number)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(context, 'Initial Balance (\$)', '1000', _balanceController, keyboardType: TextInputType.number),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: _isLoading ? null : _addCard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.black,
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Add Card'),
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

  Widget _buildTextField(BuildContext context, String label, String hint, TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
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
            controller: controller,
            keyboardType: keyboardType,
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
